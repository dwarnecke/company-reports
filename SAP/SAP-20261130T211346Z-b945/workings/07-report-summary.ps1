$ErrorActionPreference = 'Stop'

$fx = [decimal]'1.0894'
$treasuryParYield = [decimal]'.0493'
$impliedEquityPremium = [decimal]'.0441'
$companyRefinancingRate = [decimal]'.04'
$equityCashFlowAllowance = [decimal]'.05'
$marketRateIncrement = [decimal]'.005'
$groupRevenueEurM = [decimal]36800
$cases = @(
    @{ Name='Core Cloud Migration'; Probability=[decimal]'.65'; Value=[decimal]'192.49' }
    @{ Name='Suite Standardization'; Probability=[decimal]'.20'; Value=[decimal]'237.09' }
    @{ Name='Independent Maintenance'; Probability=[decimal]'.10'; Value=[decimal]'120.13' }
    @{ Name='ERP Displacement'; Probability=[decimal]'.04'; Value=[decimal]'69.84' }
    @{ Name='Financial Restructuring'; Probability=[decimal]'.01'; Value=[decimal]'0.00' }
)
$segments = @(
    @{ Name='Applications, Technology & Support'; Fy25=32847; Fy24=30248; Ebit=13345 }
    @{ Name='Core Services'; Fy25=3953; Fy24=3927; Ebit=432 }
)
$unallocatedEurM = [decimal](-4160)
$baseline = [ordered]@{
    Revenue = 39387,36800,34176,31207
    Cloud = 24521,21023,17141,13664
    CloudErpSuite = 21523,18119,14165,10626
    Support = 9898,10525,11290,11496
    Licenses = 847,990,1399,1764
    Services = 4121,4262,4346,4283
    IfrsEbit = 10654,9617,4665,5799
    EBITBeforeIdentifiedCharges = 11089,10007,7798,6169
    ContinuingPretax = 11310,10270,4764,5341
    ReportedGroupNet = 8154,7326,3150,5964
    ContinuingGroupNet = 8154,7326,3150,3600
    ReportedParentNet = 8040,7161,3124,6139
    DAndA = 1279,1311,1280,1373
    CashCapex = 701,739,797,785
    WorkingCapitalInvestment = 195,675,-593,17
    StockBasedCompensationExpense = 1543,1695,2385,2220
    CashShareBasedPayments = 566,817,1282,1091
    ResearchExpense = 7109,6633,6514,6324
    AcquisitionCash = 1831,702,1114,1168
    OperatingCash = 9883,9156,5207,6134
    AssetSales = 96,121,122,99
    LeasePrincipal = 277,299,310,332
    SapDefinedFreeCashFlow = 9002,8239,4222,5116
}
$leverage = [decimal]'.26382848034'
# November 30, 2026 NYSE SAP USD historical daily close as captured from BotHub FiRe.
$closeUsd = [decimal]'207.14'
$sensitivities = [ordered]@{
    'Core Cloud Migration' = [decimal[]](225.69,167.85,185.70,185.22)
    'Suite Standardization' = [decimal[]](284.21,203.03,227.26,214.70)
    'Independent Maintenance' = [decimal[]](137.58,106.89,116.02,114.58)
    'ERP Displacement' = [decimal[]](77.12,64.06,67.78,60.94)
    'Financial Restructuring' = [decimal[]](0,0,0,0)
}

if ([decimal]100 * $fx -ne [decimal]'108.94') { throw 'Known currency check failed.' }
[decimal]$totalProbability = 0
[decimal]$weightedValue = 0
'Outcome | Probability | USD per ADR for display'
foreach ($case in $cases) {
    $totalProbability += $case.Probability
    $weightedValue += $case.Probability * $case.Value
    $digits = 0
    if ($case.Value -lt 5) { $digits = 2 }
    '{0} | {1:F2} | {2}' -f $case.Name,$case.Probability,
        ([Math]::Round($case.Value,$digits,[MidpointRounding]::AwayFromZero).ToString("F$digits"))
}
if ($totalProbability -ne 1 -or $weightedValue -ne [decimal]'187.3431') {
    throw 'Outcome values do not match the reviewed valuation.'
}
$marketRate = [Math]::Round(($companyRefinancingRate + $equityCashFlowAllowance) / $marketRateIncrement,
    0, [MidpointRounding]::AwayFromZero) * $marketRateIncrement
'Weighted value USD per ADR {0:F4} | display {1:F0} | discount rate {2:P2} | market rate {3:P1} | debt share {4:P1}' -f
    $weightedValue,$weightedValue,($treasuryParYield + $impliedEquityPremium),$marketRate,$leverage
'November 30, 2026 NYSE ADR close USD {0:F2} | display {1:F0}' -f $closeUsd,$closeUsd

'Segment | FY25 revenue share | Revenue growth | Operating income USD bn | Margin'
foreach ($segment in $segments) {
    '{0} | {1:P1} | {2:P1} | {3:F2} | {4:P1}' -f $segment.Name,([decimal]$segment.Fy25/$groupRevenueEurM),
        ([decimal]$segment.Fy25/$segment.Fy24-1),([decimal]$segment.Ebit*$fx/1000),
        ([decimal]$segment.Ebit/$segment.Fy25)
}
'Unallocated operating income USD bn {0:F2}' -f ($unallocatedEurM*$fx/1000)

'Baseline in USD bn | TTM | FY25 | FY24 | FY23'
foreach ($line in $baseline.GetEnumerator()) {
    $values = foreach ($value in $line.Value) { '{0:F2}' -f ([decimal]$value * $fx / 1000) }
    '{0} | {1}' -f $line.Key,($values -join ' | ')
}

'Outcome sensitivities in USD per ADR | Discount minus 100 bp | Discount plus 100 bp | No new borrowing | Pre-fade ratios'
foreach ($line in $sensitivities.GetEnumerator()) {
    $displayValues = foreach ($value in $line.Value) {
        if ($value -lt 5) { '{0:F2}' -f $value }
        else { '{0:F0}' -f $value }
    }
    '{0} | {1}' -f $line.Key,($displayValues -join ' | ')
}

