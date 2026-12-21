$ErrorActionPreference = 'Stop'
# Consensus amounts in USD millions. MarketScreener December 18 snapshot, projected income statement.
$rev27q4 = 1644; $rev28 = @(1728,1824,1946,2032); $rev29 = @(2136,2249,2396,2571)
$ni27q4 = 53.74; $ni28 = @(40.33,63.15,84.11,116.2); $ni29 = @(96.3,146.1,152.2,375.6)
$ni28Total = 338.3; $lastStub = 43/92; $firstStub = 49/92
$r = .096; $g = .035; $noteRate = .06; $tax = .24
$targetDiluted = 1264.97124185
$steps = @('Old','AfterLease','AfterHedge','AfterStockPay','AfterESPP','New')
$source = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$going = @($source | Where-Object Id -ne 'F')
$baseShares = [double]$source[0].ClosingShares
$sharesTotal = ($source | ForEach-Object { [decimal]$_.P } | Measure-Object -Sum).Sum
if ($sharesTotal -ne 1) { throw "Probabilities sum to $sharesTotal" }
$headers = '| ID | Name | Probability | Per-share value |', '|---|---|---:|---:|'
$outcomes = [System.Collections.Generic.List[string]]::new(); $outcomes.AddRange([string[]]$headers)
$log = [System.Collections.Generic.List[string]]::new()
$log.Add('| Finding | ID | Probability before to after | Value before to after |')
$log.Add('|---|---|---|---:|')
$json = [System.Collections.Generic.List[string]]::new(); $json.Add('[')
$weights = [ordered]@{}; $diagnosticPV = 0.0; $maxError = 0.0; $forPrint = 0.0; $oldPrint = 0.0
foreach ($step in $steps) { $weights[$step] = 0.0 }
$sens = [System.Collections.Generic.List[string]]::new()
$sens.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$sens.Add('|---|---:|---:|---:|---:|')
$work = [System.Collections.Generic.List[string]]::new()
$work.Add('| Outcome | Modeled value | Your recomputed value |'); $work.Add('|---|---:|---:|')
foreach ($branch in $source) {
    $key = $branch.Id
    $prior = ($model | Where-Object Id -eq $key).Base
    if ([math]::Abs([double]$prior-[double]$branch.Old) -gt 1e-8) { throw "Archived model reproduction failed for $key" }
    $p = [decimal]$branch.P
    $dollars = [decimal]('{0:F2}' -f [decimal]$branch.New)
    $forPrint += $p*$dollars
    $oldPrint += $p*[decimal]('{0:F2}' -f [decimal]$branch.Old)
    $outcomes.Add(('| {0} | {1} | {2:F2} | ${3:F2} |' -f $key,$branch.Name,$p,$dollars))
    $work.Add(('| {0} | ${1:F2} | ${2:F2} |' -f $key,[decimal]$branch.Old,$dollars))
    $comma = if ($key -eq 'F') { '' } else { ',' }
    $jsonRow = '  {"name": ' + (ConvertTo-Json -InputObject $branch.Name -Compress) +
        ', "probability": ' + $p.ToString([cultureinfo]::InvariantCulture) +
        ', "fair_value": ' + $dollars.ToString('F2',[cultureinfo]::InvariantCulture) + '}' + $comma
    $json.Add($jsonRow)
    if ($key -ne 'F') {
        $sens.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $key,[decimal]$branch.Down,[decimal]$branch.Up,[decimal]$branch.NoDebt,[decimal]$branch.Peak))
        for ($i=1;$i -lt $steps.Count;$i++) {
            $previous = [double]$branch.($steps[$i-1]); $next = [double]$branch.($steps[$i])
            if ([math]::Abs($next-$previous) -gt 1e-8) { $log.Add(('| F{0} | {1} | {2:F2} to {2:F2} | {3:F4} to {4:F4} |' -f $i,$key,$p,$previous,$next)) }
        }
        $ownership = if ($branch.Close -eq 'True') { $baseShares/$targetDiluted } else { 1.0 }
        $debtGap = [double]$branch.TerminalBorrow/$g-[double]$branch.TerminalDebt
        $diagnosticPV += -$p*$ownership*(1000/$baseShares)*$noteRate*(1-$tax)*$debtGap*
            (1/($r-$g)-1/$r)/[math]::Pow(1+$r,[int]$branch.Horizon)
    } else {
        $sens.Add('| F | 0.00 | 0.00 | 0.00 | 0.00 |')
    }
    foreach ($step in $steps) { $weights[$step] += $p*[double]$branch.$step }
}
$json.Add(']')
if ([math]::Round($forPrint,2) -ne [math]::Round($weights.New,2)) { throw 'Rounded table and precise valuation differ at the cent.' }
$readback = ($json -join "`n") | ConvertFrom-Json
$readbackTotal = ($readback | ForEach-Object { [decimal]$_.probability*[decimal]$_.fair_value } | Measure-Object -Sum).Sum
if ([math]::Abs($readbackTotal-$forPrint) -gt 1e-8) { throw 'JSON value does not match table.' }
$inventory = [System.Collections.Generic.List[string]]::new()
foreach ($branch in $going) {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$($branch.Id).csv")
    if ($rows.Count -ne [int]$branch.Horizon) { throw 'Schedule horizon mismatch.' }
    $inventory.Add("### $($branch.Id) $($branch.Name)")
    $inventory.Add('')
    $inventory.Add(('| P | Sub / service / ZS / cross / AI | Sales | EBIT / margin | Int. / tax / NI | SBC / cap. pay | Capex / D&A | dWC / other | Invest. / borrow | Owner cash | Assets / op. liab. | Debt / equity |'))
    $inventory.Add('|---:|---|---:|---|---|---|---|---|---|---:|---|---|')
    foreach ($line in $rows) {
        $maxError = [math]::Max($maxError,[math]::Abs([double]$line.Assets-[double]$line.Liab-[double]$line.Debt-[double]$line.Equity))
        $inventory.Add(('| {0} | {1:F2}/{2:F2}/{3:F2}/{4:F2}/{5:F2} | {6:F2} | {7:F2}/{8:P1} | {9:F2}/{10:F2}/{11:F2} | {12:F2}/{13:F2} | {14:F2}/{15:F2} | {16:F2}/{17:F2} | {18:F2}/{19:F2} | {20:F2} | {21:F2}/{22:F2} | {23:F2}/{24:F2} |' -f
            $line.Year,[double]$line.Sub,[double]$line.Services,[double]$line.ZS,[double]$line.Cross,[double]$line.AI,
            [double]$line.Revenue,[double]$line.EBIT,[double]$line.Margin,[double]$line.Interest,[double]$line.Tax,[double]$line.NI,
            [double]$line.SBC,[double]$line.CapitalizedPay,[double]$line.Capex,[double]$line.DA,[double]$line.DWC,[double]$line.Other,
            [double]$line.Investment,[double]$line.Borrow,[double]$line.Owner,[double]$line.Assets,[double]$line.Liab,[double]$line.Debt,[double]$line.Equity))
    }
    $inventory.Add('')
}
if ($maxError -gt 1e-8) { throw 'A printed-source annual balance fails.' }
$consensus = [System.Collections.Generic.List[string]]::new()
$consensus.Add('| Period | Series | Revenue, $bn | Net income to legacy, $bn | EPS, $ |'); $consensus.Add('|---|---|---:|---:|---:|')
$sum28 = ($ni28 | Measure-Object -Sum).Sum
$scale28 = $ni28Total/$sum28
$consSales = @(
    ($rev27q4*$lastStub+$rev28[0]+$rev28[1]+$rev28[2]+$rev28[3]*$firstStub),
    ($rev28[3]*$lastStub+$rev29[0]+$rev29[1]+$rev29[2]+$rev29[3]*$firstStub)
)
$consNI = @(
    ($ni27q4*$lastStub+$scale28*($ni28[0]+$ni28[1]+$ni28[2]+$ni28[3]*$firstStub)),
    ($scale28*$ni28[3]*$lastStub+$ni29[0]+$ni29[1]+$ni29[2]+$ni29[3]*$firstStub)
)
$goingP = ($going | ForEach-Object { [double]$_.P } | Measure-Object -Sum).Sum
foreach ($period in 1,2) {
    $salesField = "P$period"; $incomeField = "P${period}NI"
    $avgSales = ($going | ForEach-Object { [double]$_.P*[double]$_.$salesField } | Measure-Object -Sum).Sum/$goingP
    $avgNI = ($going | ForEach-Object { [double]$_.P*[double]$_.$incomeField } | Measure-Object -Sum).Sum/$goingP
    $i = $period-1
    foreach ($pair in @(@('Consensus',($consSales[$i]/1000),($consNI[$i]/1000)), @('Weighted, going concerns',$avgSales,$avgNI),
            @('A, most likely',[double]$going[0].$salesField,[double]$going[0].$incomeField))) {
        $consensus.Add(('| P{0} | {1} | {2:F3} | {3:F3} | {4:F3} |' -f $period,$pair[0],$pair[1],$pair[2],($pair[2]*1000/$baseShares)))
    }
}
$inventory | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$outcomes | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.md') -Encoding UTF8
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$consensus | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
$log | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.md') -Encoding UTF8
$sens | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.md') -Encoding UTF8
$work | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-workings.md') -Encoding UTF8
$log; $sens; $work; $consensus; $outcomes; $json
$weights
1..($steps.Count-1) | ForEach-Object { 'F{0}: {1:+0.00000;-0.00000}' -f $_,($weights[$steps[$_]]-$weights[$steps[$_-1]]) }
'Printed old = {0:F6}, printed final = {1:F6}, full final = {2:F6}, exact-debt diagnostic = {3:F6}, max balance error = {4:e3}' -f $oldPrint,$forPrint,$weights.New,$diagnosticPV,$maxError
