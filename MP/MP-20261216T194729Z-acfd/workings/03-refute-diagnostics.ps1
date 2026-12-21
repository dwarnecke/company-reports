$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$shares = [decimal]180.420821
$quarterSales = @{'2026Q4'=[decimal]120.3; '2027Q4'=[decimal]195.7}
$quarterIncome = @{'2026Q4'=[decimal](-29.71); '2027Q4'=[decimal]27.08}
$fySales = @{2027=[decimal]666.6; 2028=[decimal]951.4}
$fyIncome = @{2027=[decimal]6.119; 2028=[decimal]147.2}
$size = [ordered]@{A=@(1130.5,1352.5); B=@(906.4,1072.5); C=@(1412.9,1697.5); D=@(1185,2022); E=@(595.6,778); F=@(728.5,920.5)}
$analystDCF = [decimal]14.13
$analystRollRate = [decimal]0.1302
$terminalGrowth = [decimal]0.0225
$annual = Import-Csv (Join-Path $root '03-refute-annual.csv')
$terms = Import-Csv (Join-Path $root '03-refute-terminal.csv')
$values = Import-Csv (Join-Path $root '03-refute-values.csv')
$stages = Import-Csv (Join-Path $root '03-refute-sequence.csv')
$fmt2 = '0.00;−0.00;0.00'
$fmt1 = '0.0;−0.0;0.0'
$fmt0 = '0;−0;0'
$c = [Globalization.CultureInfo]::InvariantCulture
function Fmt($amount,$format) { ([decimal]$amount).ToString($format,$c) }
if ((([decimal]30+[decimal]70)/[decimal]100)-ne 1) { throw 'Decimal test fails' }
$markdown = [System.Collections.Generic.List[string]]::new()
function Append([string]$line) { $markdown.Add($line) }

Append '### Changed operating schedules'
Append ''
Append '| ID/P | Materials / Magnetics | EBIT | Interest / tax / common NI | Capex / DD&A / ΔWC / other | Δ debt | Owner CF | PP&E / WC / other assets | End debt / common book |'
Append '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $annual) {
    $columns = @(
        ($row.ID+'/'+$row.P)
        ((Fmt $row.Materials $fmt0)+' / '+(Fmt $row.Magnetics $fmt0))
        (Fmt $row.EBIT $fmt0)
        ((Fmt $row.Interest $fmt0)+' / '+(Fmt $row.Taxes $fmt0)+' / '+(Fmt $row.NICommon $fmt0))
        ((Fmt $row.Capex $fmt0)+' / '+(Fmt $row.DDA $fmt0)+' / '+(Fmt $row.DeltaWC $fmt0)+' / '+(Fmt $row.OtherSpend $fmt0))
        (Fmt $row.Borrowing $fmt0)
        (Fmt $row.OwnerCF $fmt0)
        ((Fmt $row.PPE $fmt0)+' / '+(Fmt $row.WC $fmt0)+' / '+(Fmt $row.OtherOperating $fmt0))
        ((Fmt $row.Debt $fmt0)+' / '+(Fmt $row.CommonBook $fmt0))
    )
    Append ('| '+($columns -join ' | ')+' |')
}
Append ''
Append '| ID | P11 sales | EBIT | NOPAT | R | Net inv. | DD&A / capex / ΔWC | Net borrowing | Common NI | Owner CF | Forecast PV / terminal PV / 10X tail PV | Raw value/share |'
Append '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($t in $terms) {
    $v = $values | Where-Object ID -eq $t.ID
    if ([math]::Abs([decimal]$t.NetInvestment-$terminalGrowth/[decimal]$t.R*[decimal]$t.NOPAT) -gt [decimal]0.000001) { throw 'Terminal check failed' }
    $columns = @($t.ID;(Fmt $t.Revenue $fmt1);(Fmt $t.EBIT $fmt1);(Fmt $t.NOPAT $fmt1);((Fmt ([decimal]$t.R*100) $fmt2)+'%');(Fmt $t.NetInvestment $fmt1);((Fmt $t.DDA $fmt1)+' / '+(Fmt $t.Capex $fmt1)+' / '+(Fmt $t.DeltaWC $fmt1));(Fmt $t.NetBorrowing $fmt1);(Fmt $t.NI $fmt1);(Fmt $t.OwnerCF $fmt1);((Fmt $v.ForecastPV $fmt1)+' / '+(Fmt $v.TerminalPV $fmt1)+' / '+(Fmt $v.RunOffPV $fmt1));(Fmt $v.Raw $fmt2))
    Append ('| '+($columns -join ' | ')+' |')
}
Append ''
Append '| ID | P5 size → forecast | P10 size → forecast | P10 vs size | P10 operating / merchant margin | P10 growth | P11 normalized margin |'
Append '|---|---:|---:|---:|---:|---:|---:|'
foreach ($id in $size.Keys) {
    $p5 = $annual | Where-Object { $_.ID -eq $id -and $_.P -eq '5' }
    $p10 = $annual | Where-Object { $_.ID -eq $id -and $_.P -eq '10' }
    $terminal = $terms | Where-Object ID -eq $id
    $growth = [decimal]$p10.Growth*100
    $diff = ([decimal]$p10.Revenue/[decimal]$size[$id][1]-1)*100
    if ([math]::Abs($diff) -gt 25 -or [math]::Abs([decimal]$p5.Revenue/[decimal]$size[$id][0]-1) -gt [decimal]0.25) { throw "Investigate size mismatch $id" }
    Append ('| {0} | {1:N0} → {2:N0} | {3:N0} → {4:N0} | {5:N1}% | {6:N1}% / {7:N1}% | {8:N1}% | {9:N1}% |' -f $id,[decimal]$size[$id][0],[decimal]$p5.Revenue,[decimal]$size[$id][1],[decimal]$p10.Revenue,$diff,([decimal]$p10.Margin*100),([decimal]$p10.MerchantEBIT/[decimal]$p10.Revenue*100),$growth,([decimal]$terminal.EBIT/[decimal]$terminal.Revenue*100))
}
Append ''

$q4Tail = [decimal]15/92
$leapTail = [decimal]15/366
$rawRevenue = @{
    1=$fySales[2027]+($quarterSales['2026Q4']-$quarterSales['2027Q4'])*$q4Tail
    2=$fySales[2028]*(1-$leapTail)+$quarterSales['2027Q4']*$q4Tail
}
$rawIncome = @{
    1=$fyIncome[2027]+($quarterIncome['2026Q4']-$quarterIncome['2027Q4'])*$q4Tail
    2=$fyIncome[2028]*(1-$leapTail)+$quarterIncome['2027Q4']*$q4Tail
}
Append '### Consensus'
Append ''
Append '| Period | Series | Revenue | Net income | EPS on fixed shares |'
Append '|---|---|---:|---:|---:|'
$gapRows = foreach ($p in 1,2) {
    $coverage = [decimal]0
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    $weightedPref = [decimal]0
    foreach ($row in ($annual | Where-Object P -eq $p)) {
        $prob = [decimal]($values | Where-Object ID -eq $row.ID).Prob
        $coverage += $prob
        $weightedSales += $prob*[decimal]$row.Revenue
        $weightedIncome += $prob*[decimal]$row.NICommon
        $weightedPref += $prob*[decimal]$row.PreferredCharge
    }
    $a = $annual | Where-Object { $_.ID -eq 'A' -and $_.P -eq $p }
    $pref = [decimal]$a.PreferredCharge
    $numbers = @(
        @{Label='MarketScreener consolidated, date-aligned'; Revenue=$rawRevenue[$p]; Income=$rawIncome[$p]}
        @{Label='Consensus after model preferred charge'; Revenue=$rawRevenue[$p]; Income=$rawIncome[$p]-$pref}
        @{Label='Model probability-weighted, conditional on forecast paths'; Revenue=$weightedSales/$coverage; Income=$weightedIncome/$coverage}
        @{Label='A, Managed Diversification'; Revenue=[decimal]$a.Revenue; Income=[decimal]$a.NICommon}
    )
    foreach ($number in $numbers) {
        Append ('| {0} | {1} | {2} | {3} | {4} |' -f $p,$number.Label,(Fmt $number.Revenue $fmt2),(Fmt $number.Income $fmt2),(Fmt ($number.Income/$shares) $fmt2))
    }
    $gap = $rawIncome[$p]-[decimal]$a.NICommon
    $scale = ($rawRevenue[$p]-[decimal]$a.Revenue)*([decimal]$a.NICommon/[decimal]$a.Revenue)
    [pscustomobject]@{Period=$p; Gap=$gap; Pref=$pref; Scale=$scale; Unallocated=$gap-$pref-$scale; RevenueDifference=$rawRevenue[$p]-[decimal]$a.Revenue; Covered=$coverage; PartialSales=$weightedSales; PartialIncome=$weightedIncome}
}
Append ''
Append '| Period | Net income gap | Basis | Scale | Margin |'
Append '|---|---:|---|---:|---|'
foreach ($gapRow in $gapRows) {
    Append ('| {0} | {1} | +{2} preferred; full basis not computable | {3} | Not computable; residual including unidentified basis {4} |' -f $gapRow.Period,(Fmt $gapRow.Gap $fmt2),(Fmt $gapRow.Pref $fmt2),(Fmt $gapRow.Scale $fmt2),(Fmt $gapRow.Unallocated $fmt2))
}
Append ''

Append '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
Append '|---|---:|---:|---:|---:|'
foreach ($v in $values) {
    if ($v.ID -eq 'G') { continue }
    Append ('| {0} | {1} | {2} | {3} | {4} |' -f $v.ID,(Fmt $v.Minus100 $fmt2),(Fmt $v.Plus100 $fmt2),(Fmt $v.NoBorrow $fmt2),(Fmt $v.Freeze $fmt2))
}
Append ''
Append '| ID | Name | Probability | Per-share value |'
Append '|---|---|---:|---:|'
$jsonRecords = [System.Collections.Generic.List[string]]::new()
$reweighted = [decimal]0
$probabilities = [decimal]0
foreach ($v in $values) {
    $p = [decimal]$v.Prob
    $fair = [decimal]::Round([decimal]$v.Base,2)
    if ($p -ge [decimal]0.10 -and $p%[decimal]0.05 -ne 0) { throw 'Probability interval failed' }
    if ($p % [decimal]0.01 -ne 0) { throw 'Probability interval failed' }
    $reweighted += $p*$fair
    $probabilities += $p
    Append ('| {0} | {1} | {2} | ${3} |' -f $v.ID,$v.Name,(Fmt $p $fmt2),(Fmt $fair $fmt2))
    $jsonRecords.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $v.Name -Compress),(Fmt $p $fmt2),(Fmt $fair $fmt2)))
}
if ([math]::Abs($probabilities-1) -gt [decimal]0.000000001) { throw 'Probability total failed' }
Append ''
Append ('**Weighted fair value ${0} per share.**' -f (Fmt $reweighted $fmt2))
Append ''
Append '| Finding | ID | Probability before → after | Value before → after |'
Append '|---|---|---:|---:|'
foreach ($s in 1..5) {
    $stage = 'F'+$s
    $priorStage = 'F'+($s-1)
    if ($s -eq 1) { $priorStage = 'Prior' }
    foreach ($v in $values) {
        $old = $stages | Where-Object { $_.Stage -eq $priorStage -and $_.ID -eq $v.ID }
        $new = $stages | Where-Object { $_.Stage -eq $stage -and $_.ID -eq $v.ID }
        if ([decimal]$old.Raw -ne [decimal]$new.Raw) {
            $extra = ''
            if ((Fmt $old.Value $fmt2) -eq (Fmt $new.Value $fmt2)) {
                $extra = ' (raw '+(Fmt $old.Raw $fmt2)+' → '+(Fmt $new.Raw $fmt2)+')'
            }
            Append ('| {0} | {1} | {2} → {2} | ${3} → ${4}{5} |' -f $stage,$v.ID,(Fmt $v.Prob $fmt2),(Fmt $old.Value $fmt2),(Fmt $new.Value $fmt2),$extra)
        }
    }
}
Append ''
$json = "[`n"+($jsonRecords -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $values.Count) { throw 'JSON size mismatch' }
for ($i=0;$i -lt $parsed.Count;$i++) {
    $item = $parsed[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON shape mismatch' }
    if ($item.name -cne $values[$i].Name -or [decimal]$item.probability -ne [decimal]$values[$i].Prob -or [decimal]$item.fair_value -ne [decimal]::Round([decimal]$values[$i].Base,2)) { throw 'JSON value mismatch' }
}
Append '```json'
Append $json
Append '```'
$markdown | Set-Content -LiteralPath (Join-Path $root '03-refute-tables.md') -Encoding UTF8
$gapRows | Format-List
$weighted = Import-Csv (Join-Path $root '03-refute-weighted.csv')
for ($i=1;$i -lt $weighted.Count;$i++) { '{0} effect {1:N5}' -f $weighted[$i].Stage,([decimal]$weighted[$i].Weighted-[decimal]$weighted[$i-1].Weighted) }
'Penmark date-only roll {0:N2}' -f ($analystDCF*(1+$analystRollRate*12/365))
'Weighted recomputed from printed values {0}, probabilities {1}' -f $reweighted,$probabilities


