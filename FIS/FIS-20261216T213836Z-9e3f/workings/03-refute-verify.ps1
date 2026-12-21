$ErrorActionPreference = 'Stop'
$par = [decimal]'.0484'
$erp = [decimal]'.0462'
$rate = $par + $erp
$growth = [decimal]'.0275'
$loanShare = [decimal]20769 / 37009
$shareCount = [decimal]'516.470244'
$openingClaimBridge = [decimal]13 + 196 - 125 - 93
$tax = [decimal]'.25'
$annualGoodwillSaving = [decimal]5600 * [decimal]'.21' / 15
$rounding = [MidpointRounding]::AwayFromZero
$caseKeys = 'A','B','C','D','E'
$afterPrintedRounding = [decimal[]]@(74.08,106.03,22.99,30.52,0)
$afterAccrual = [decimal[]]@(74.02,105.88,22.87,30.40,0)
$afterFinancing = [decimal[]]@(74.02,105.88,22.62,30.40,0)
$expected = [decimal[]]@(74.22,106.07,22.81,30.60,0)
$caseNames = 'Incumbent Renewal','Platform Consolidation','Modular Displacement','Operational Rupture','Creditor Restructuring'
$caseProbabilities = [decimal[]]@(.60,.20,.15,.04,.01)

$json = @'
[
  {"name":"Incumbent Renewal","probability":0.60,"fair_value":74.22},
  {"name":"Platform Consolidation","probability":0.20,"fair_value":106.07},
  {"name":"Modular Displacement","probability":0.15,"fair_value":22.81},
  {"name":"Operational Rupture","probability":0.04,"fair_value":30.60},
  {"name":"Creditor Restructuring","probability":0.01,"fair_value":0.00}
]
'@
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne 5) { throw 'Wrong JSON array size' }
$actualWeighted = [decimal]0
$totalProbability = [decimal]0
$schedules = @{}
$df1 = [decimal]1 / (1 + $rate)
for ($index=0; $index -lt $caseKeys.Count; $index++) {
    $id = $caseKeys[$index]
    $item = $decoded[$index]
    $prob = [decimal]$item.probability
    $quoted = [decimal]$item.fair_value
    if ((($item.PSObject.Properties.Name | Sort-Object) -join ',') -ne 'fair_value,name,probability' -or
        $item.name -ne $caseNames[$index] -or $prob -ne $caseProbabilities[$index] -or $quoted -ne $expected[$index]) {
        throw "JSON does not match the table for $id."
    }
    $step = if ($prob -lt [decimal]'.10') { [decimal]'.01' } else { [decimal]'.05' }
    if ($prob % $step -ne 0) { throw "Wrong probability step for $id." }
    $actualWeighted += $prob * $quoted
    $totalProbability += $prob
    if ($id -eq 'E') {
        $estate = [decimal]14800 + 209 - 18500 - 650 - 125 - 3
        $unfloored = $estate * $df1 * $df1 * $df1 / $shareCount
        if ([Math]::Max([decimal]0,$unfloored) -ne $quoted) { throw 'E recovery mismatch.' }
        continue
    }
    $schedules[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    if ($schedules[$id].Count -ne 10) { throw "Incorrect horizon in $id." }
    $partialPv = [decimal]0
    $discount = [decimal]1
    foreach ($row in $schedules[$id]) {
        $discount *= $df1
        $owner = [decimal]$row.NormalNet + [decimal]$row.Da - [decimal]$row.Capex - [decimal]$row.WcFlow - [decimal]$row.OtherInvestment + [decimal]$row.Borrow
        $liabsPlusEquity = [decimal]$row.Debt + [decimal]$row.Equity + [decimal]2675
        if ([Math]::Abs($owner - [decimal]$row.FCF) -gt [decimal]'.00000001' -or
            [Math]::Abs($liabsPlusEquity - [decimal]$row.Assets) -gt [decimal]'.00000001' -or
            [Math]::Abs($owner * $discount - [decimal]$row.PVOwner) -gt [decimal]'.00000001') {
            throw "Failed $id period $($row.P)."
        }
        $partialPv += $owner * $discount
    }
    $last = $schedules[$id][-1]
    $rNew = if ($id -in 'A','B') {[decimal]'.12'} else {$rate}
    $nopat = [decimal]$last.Ebit * (1+$growth) * (1-$tax)
    $fwdInvestment = $growth * $nopat / $rNew
    $openDebt = [decimal]$last.Debt
    $interestRate = [decimal]$last.Coupon
    $net = $nopat - $openDebt * $interestRate * (1-$tax) - 3
    $regularDraw = $loanShare * $fwdInvestment
    $tv = ($net - $fwdInvestment + $regularDraw) / ($rate - $growth)
    $tenthYearShield = [decimal]0
    $terminalDiscount = [decimal]1
    for ($t=1; $t -le 4; $t++) {
        $terminalDiscount *= $df1
        $tenthYearShield += $terminalDiscount * $annualGoodwillSaving
    }
    $tenthYearShield += $terminalDiscount * $df1 * $annualGoodwillSaving * [decimal]15 / (31*12)
    $financeAdjustment = [decimal]0
    if ($id -eq 'C') {
        $ceiling = [decimal]'3.3' * [decimal]$last.EbitdaFunding * (1+$growth)
        $cashBudget = $net - $fwdInvestment + $annualGoodwillSaving - [decimal]810*(1+$growth)
        $allowed = -[Math]::Min($openDebt-$ceiling,$cashBudget)
        $debtDifference = $regularDraw-$allowed
        $year12Capacity = $ceiling*(1+$growth) - ($openDebt+$allowed)
        if ($year12Capacity -lt $regularDraw*(1+$growth) -or $ceiling*$growth -lt $regularDraw) { throw 'C funding transition is longer than one year.' }
        $saving = $debtDifference*$interestRate*(1-$tax)
        $financeAdjustment = (-$debtDifference + $saving/$rate) * $df1
    }
    $value = ($partialPv + ($tv + $tenthYearShield + $financeAdjustment) * $discount + $openingClaimBridge) / $shareCount
    if ([Math]::Round($value,2,$rounding) -ne $quoted) { throw "Value mismatch for $id." }
    '{0} | Explicit PV {1:N3} | Terminal PV and bridges {2:N3} | Raw {3:N6} | Rounded {4:N2}' -f $id,$partialPv,(($tv+$tenthYearShield+$financeAdjustment)*$discount),$value,$quoted
}

if ([Math]::Abs($totalProbability-1) -gt [decimal]'.000000001' -or [Math]::Round($actualWeighted,2,$rounding) -ne [decimal]'70.39') { throw 'Weighted valuation failed.' }
'Verified probabilities {0:P0}; weighted exact from printed inputs {1:N6}; report {2:N2}.' -f $totalProbability,$actualWeighted,([Math]::Round($actualWeighted,2,$rounding))
'Change log'
for ($index=0; $index -lt $caseKeys.Count; $index++) {
    $id = $caseKeys[$index]
    if ($afterPrintedRounding[$index] -ne $afterAccrual[$index]) {'F2 | {0} | {1:P0} | {2:N2} -> {3:N2}' -f $id,$caseProbabilities[$index],$afterPrintedRounding[$index],$afterAccrual[$index]}
    if ($afterAccrual[$index] -ne $afterFinancing[$index]) {'F3 | {0} | {1:P0} | {2:N2} -> {3:N2}' -f $id,$caseProbabilities[$index],$afterAccrual[$index],$afterFinancing[$index]}
    if ($afterFinancing[$index] -ne $expected[$index]) {'F4 | {0} | {1:P0} | {2:N2} -> {3:N2}' -f $id,$caseProbabilities[$index],$afterFinancing[$index],$expected[$index]}
}
'Corrected schedule. Cells show WC / Interest / Cash tax / Debt change / Owner cash / Debt / Common equity.'
for ($j=0; $j -lt 10; $j++) {
    $cells = foreach ($id in 'A','B','C','D') {
        $row = $schedules[$id][$j]
        '{0:F0} / {1:F0} / {2:F0} / {3:F0} / {4:F0} / {5:F0} / {6:F0}' -f [decimal]$row.WcFlow,[decimal]$row.Interest,[decimal]$row.CashTax,[decimal]$row.Borrow,[decimal]$row.FCF,[decimal]$row.Debt,[decimal]$row.Equity
    }
    '{0} | {1}' -f ($j+1),($cells -join ' | ')
}
