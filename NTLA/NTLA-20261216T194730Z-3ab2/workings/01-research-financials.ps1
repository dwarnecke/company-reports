$annual = [ordered]@{
    'Collaboration revenue' = @(67671, 57877, 36275)
    'Product revenue' = @(0, 0, 0)
    'Operating income' = @(-440990, -534263, -515291)
    'Net income' = @(-412694, -519021, -481192)
    'R&D expense' = @(388861, 466311, 435069)
    'G&A expense' = @(119800, 125829, 116497)
    'D&A' = @(9767, 10285, 8976)
    'Cash capex' = @(1129, 5778, 13985)
    'Cash acquisitions separately reported' = @(0, 0, 0)
    'Noncash Rewrite acquisition consideration' = @(0, 0, 24126)
    'SBC' = @(80219, 154273, 134050)
    'Operating cash flow' = @(-394736, -348880, -394086)
}
$interim = @{
    'Collaboration revenue' = @(29870, 44654)
    'Product revenue' = @(0, 0)
    'Operating income' = @(-335617, -342280)
    'Net income' = @(-330350, -316908)
    'R&D expense' = @(246678, 300209)
    'G&A expense' = @(118809, 86725)
    'D&A' = @(6207, 7387)
    'Cash capex' = @(2776, 1003)
    'Cash acquisitions separately reported' = @(0, 0)
    'Noncash Rewrite acquisition consideration' = @(0, 0)
    'SBC' = @(45950, 63480)
    'Operating cash flow' = @(-285889, -325451)
}
$workingCapital = [ordered]@{
    FY2025 = @(-951, -26352, 5987, -5271, -28111)
    FY2024 = @(27939, 5184, 6800, -10383, -22076)
    FY2023 = @(-32688, -27168, 2522, 6024, -2778)
    YTD2026 = @(1969, -11188, -9167, -3093, -7290)
    YTD2025 = @(-2533, -17662, -972, -14298, -14131)
}
$cashAndSecurities = @(156098, 318012, 140697)
$debtFace = [decimal]75000
$debtFloorPct = [decimal]0.0915
$actualInterestExpense = [decimal]611
$recentCommon = [decimal]140358512
$quarterEndCommon = [decimal]140253812
$rsus = [decimal]6298156
$options = [decimal]5700490
$postQuarterRsus = @(44450, 199822, 12900, 29250)
$postQuarterOptions = [decimal]275061
$commonFY2023 = [decimal]92997158
$commonFY2025 = [decimal]116317060
$followOnShares = @(16744187, 2511628)
$followOnNet = [decimal]194580000

function Get-Ltm([decimal]$year, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $year + $currentYtd - $priorYtd
}

function Get-WorkingCapitalInvestment($entries, [bool]$includeDeferred) {
    $cashFlow = [decimal]$entries[0] + [decimal]$entries[1] + [decimal]$entries[2] + [decimal]$entries[3]
    if ($includeDeferred) { $cashFlow += [decimal]$entries[4] }
    return -$cashFlow
}

if ((Get-Ltm 100 80 75) -ne 105 -or ([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Known arithmetic check failed.'
}
'Known check passed. All money inputs in USD thousands. Interim order is 9M26 then 9M25.'
foreach ($includeDeferred in @($false, $true)) {
    $label = 'Working-capital investment before deferred revenue'
    if ($includeDeferred) { $label = 'Working-capital investment including deferred revenue' }
    $annual[$label] = @(
        (Get-WorkingCapitalInvestment $workingCapital.FY2025 $includeDeferred),
        (Get-WorkingCapitalInvestment $workingCapital.FY2024 $includeDeferred),
        (Get-WorkingCapitalInvestment $workingCapital.FY2023 $includeDeferred)
    )
    $interim[$label] = @(
        (Get-WorkingCapitalInvestment $workingCapital.YTD2026 $includeDeferred),
        (Get-WorkingCapitalInvestment $workingCapital.YTD2025 $includeDeferred)
    )
}

'| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
'|---|---:|---:|---:|---:|'
foreach ($label in $annual.Keys) {
    $fy = $annual[$label]
    $ytd = $interim[$label]
    $ltm = Get-Ltm $fy[0] $ytd[0] $ytd[1]
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} |' -f $label, ($ltm / 1000), ([decimal]$fy[0] / 1000), ([decimal]$fy[1] / 1000), ([decimal]$fy[2] / 1000)
}
$liquid = [decimal]$cashAndSecurities[0] + [decimal]$cashAndSecurities[1] + [decimal]$cashAndSecurities[2]
$ltmOperatingIncome = Get-Ltm $annual['Operating income'][0] $interim['Operating income'][0] $interim['Operating income'][1]
'Cash and securities {0:N3}m, less drawn debt face {1:N3}m.' -f ($liquid / 1000), (($liquid - $debtFace) / 1000)
'Basic {0:N0}, including unvested RSUs {1:N0}, gross including all options {2:N0}.' -f $recentCommon, ($recentCommon + $rsus), ($recentCommon + $rsus + $options)
$knownRsus = $rsus + [decimal]$postQuarterRsus[0] + [decimal]$postQuarterRsus[1] + [decimal]$postQuarterRsus[2] + [decimal]$postQuarterRsus[3]
'September common plus disclosed RSUs through December {0:N0}, gross including known options {1:N0}.' -f ($quarterEndCommon + $knownRsus), ($quarterEndCommon + $knownRsus + $options + $postQuarterOptions)
'Common shares rose {0:P1} from FY23 and {1:P1} from FY25 to latest cover count.' -f (($recentCommon / $commonFY2023) - 1), (($recentCommon / $commonFY2025) - 1)
$sharesSold = [decimal]$followOnShares[0] + [decimal]$followOnShares[1]
'April financing issued {0:N0} shares at net proceeds per share of {1:C2}.' -f $sharesSold, ($followOnNet / $sharesSold)
'Annualized floor cash coupon {0:N3}m and LTM operating income / floor coupon {1:N1}x, compared with {2:N1}x using reported interest.' -f (($debtFace * $debtFloorPct) / 1000), ($ltmOperatingIncome / ($debtFace * $debtFloorPct)), ($ltmOperatingIncome / $actualInterestExpense)
