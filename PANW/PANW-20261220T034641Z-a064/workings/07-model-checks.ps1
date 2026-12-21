$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '04-model-inputs.ps1')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '05-model-value.csv')
$discountRate = [double]($inputs.Treasury + $inputs.ERP)
$tolerance = 0.00000001
$scenariosChecked = 0
$yearsChecked = 0
$weighted = 0.0
$probability = 0.0
foreach($valuation in $values) {
    $caseID = $valuation.ID
    $weighted += [double]$valuation.Price * [double]$valuation.Probability
    $probability += [double]$valuation.Probability
    if ($caseID -eq 'F') {
        if ([double]$valuation.Price -ne 0) { throw 'Restructuring case equity floor failed.' }
        continue
    }
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "05-model-$caseID.csv")
    $case = $scenarios[$caseID]
    if ($rows.Count -ne $case.Horizon) { throw "Schedule length mismatch for $caseID" }
    if ([datetime]$rows[0].End -ne $inputs.ValueDate.AddYears(1)) { throw "Fiscal bridge ends on wrong date for $caseID" }
    if ([math]::Abs([double]$rows[-1].Growth - $inputs.TerminalGrowth) -gt .02) { throw "Terminal growth not reached for $caseID" }
    if ([double]$valuation.Minus100 -lt [double]$valuation.Price -or [double]$valuation.Plus100 -gt [double]$valuation.Price) { throw "Discount rate sensitivity out of sequence for $caseID" }
    foreach($row in $rows) {
        $balance = [double]$row.OpAssets-[double]$row.OpLiabilities-[double]$row.Debt-[double]$row.Equity
        $ni = [double]$row.EBIT-[double]$row.Interest-[double]$row.NormalizedTax
        $investment = [double]$row.Capex-[double]$row.DA+[double]$row.WCInvestment+[double]$row.OtherInvestment
        $ownerCF = $ni-$investment+[double]$row.NetBorrow
        $pv = $ownerCF/[math]::Pow(1+$discountRate,[int]$row.Period)
        if ([math]::Abs($balance) -gt $tolerance -or [math]::Abs($pv-[double]$row.PV) -gt $tolerance) { throw "Cash flow or balance sheet mismatch for $caseID period $($row.Period)" }
        $yearsChecked++
    }
    $scenariosChecked++
}
if ([math]::Abs($probability-1) -gt $tolerance) { throw 'Scenario probabilities do not add to one.' }
'Verified {0} going-concern scenarios, {1} annual cash flows and operating balance sheets, and the restructuring floor.' -f $scenariosChecked,$yearsChecked
'Probability sum {0:N2}. Weighted value per share ${1:N2}.' -f $probability,$weighted

$document = @('# Valuation checks and summary','',"Probability-weighted value per share: $('{0:N2}' -f $weighted) USD.",'',
    '| ID | Name | Probability | Per share | Minus 100 bp | Plus 100 bp | No new borrowing | Peak margin and ratios |',
    '|---|---|---:|---:|---:|---:|---:|---:|')
foreach($v in $values) {
    $document += '| {0} | {1} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} |' -f $v.ID,$v.Name,[double]$v.Probability,[double]$v.Price,[double]$v.Minus100,[double]$v.Plus100,[double]$v.NoBorrow,[double]$v.HoldPeak
}
$document | Set-Content -LiteralPath (Join-Path $PSScriptRoot '07-model-results.md') -Encoding UTF8
