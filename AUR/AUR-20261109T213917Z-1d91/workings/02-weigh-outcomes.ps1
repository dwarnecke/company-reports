# Aurora Innovation (AUR) — Stage 02 Weigh calculations
# Valuation date and all monetary inputs are stated here so later stages can
# change an assumption and rerun the arithmetic. Dollar figures are millions.

$valuationDate = [datetime]'2026-11-09'

# Probability judgments set directly from the evidence; they are not rescaled.
$probabilities = [ordered]@{
    O1_DaaS_Platform   = [decimal]'0.28'
    O2_Hybrid_Operator = [decimal]'0.37'
    O3_Tech_Retreat    = [decimal]'0.25'
    O4_Capital_Failure = [decimal]'0.10'
}
$probabilityTolerance = [decimal]'0.000000001'

# Management's September 2026 unit and FY2030 targets.
$taasPricePerMile = [decimal]'2.00'
$taasMilesPerYear = [decimal]'200000'
$daasPricePerMile = [decimal]'0.85'
$daasMilesPerYear = [decimal]'250000'
$targetRevenue2030 = [decimal]'5000'
$targetGrossMargin = [decimal]'0.60'
$targetSgaRevenue = [decimal]'0.07'
$targetRevenuePerRndDollar = [decimal]'7'
$targetCapexRevenueMaximum = [decimal]'0.01'
$targetTrucks2030 = [decimal]'30000'

# Latest execution and liquidity facts.
$investorDayRevenueLow2026 = [decimal]'14'
$investorDayRevenueHigh2026 = [decimal]'16'
$q3RevenueGuidance2026 = [decimal]'9'
$liquiditySeptember2026 = [decimal]'1034'
$ttmOwnerCashUse = [decimal]'984'
$mouTruckCount = [decimal]'1000'

# Illustrative period-10 central owner-cash bridges. These are judgments for
# sizing mechanisms, not DCF schedules. Owner cash = normalized net income +
# D&A - capex - working-capital investment - other reinvestment + net borrowing.
$ownerCashBridges = @(
    [pscustomobject]@{
        ID='O1'; Revenue=[decimal]'6500'; NetIncomeMargin=[decimal]'0.24'
        DAMargin=[decimal]'0.02'; CapexMargin=[decimal]'0.01'
        WorkingCapitalMargin=[decimal]'0.02'; OtherReinvestmentMargin=[decimal]'0'
        NetBorrowingMargin=[decimal]'0'
    },
    [pscustomobject]@{
        ID='O2'; Revenue=[decimal]'1800'; NetIncomeMargin=[decimal]'0.08'
        DAMargin=[decimal]'0.04'; CapexMargin=[decimal]'0.04'
        WorkingCapitalMargin=[decimal]'0.01'; OtherReinvestmentMargin=[decimal]'0'
        NetBorrowingMargin=[decimal]'0'
    },
    [pscustomobject]@{
        ID='O3'; Revenue=[decimal]'50'; NetIncomeMargin=[decimal]'-0.10'
        DAMargin=[decimal]'0.05'; CapexMargin=[decimal]'0.02'
        WorkingCapitalMargin=[decimal]'0'; OtherReinvestmentMargin=[decimal]'0'
        NetBorrowingMargin=[decimal]'0'
    }
)

# Required arithmetic sanity check.
$sanity = [decimal]'1.1' + [decimal]'2.2'
if ($sanity -ne [decimal]'3.3') { throw "Decimal arithmetic sanity check failed." }

$probabilitySum = [decimal]'0'
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
$probabilityDifference = [math]::Abs([double]($probabilitySum - [decimal]'1'))
if ($probabilityDifference -gt [double]$probabilityTolerance) {
    throw "Probabilities do not sum to one within tolerance."
}

$taasRevenuePerTruck = $taasPricePerMile * $taasMilesPerYear
$daasRevenuePerTruck = $daasPricePerMile * $daasMilesPerYear
$targetRnd = $targetRevenue2030 / $targetRevenuePerRndDollar
$targetGrossProfit = $targetRevenue2030 * $targetGrossMargin
$targetSga = $targetRevenue2030 * $targetSgaRevenue
$targetOperatingProfit = $targetGrossProfit - $targetRnd - $targetSga
$targetOperatingMargin = $targetOperatingProfit / $targetRevenue2030
$investorDayRevenueMidpoint2026 = ($investorDayRevenueLow2026 + $investorDayRevenueHigh2026) / [decimal]'2'
$guidanceReduction = $investorDayRevenueMidpoint2026 - $q3RevenueGuidance2026
$guidanceReductionPercent = $guidanceReduction / $investorDayRevenueMidpoint2026
$fullUtilizationRevenue2030 = ($targetTrucks2030 * $daasRevenuePerTruck) / [decimal]'1000000'
$fullUtilizationTargetGap = $fullUtilizationRevenue2030 - $targetRevenue2030
$mouAnnualRevenueAtTargetUtilization = ($mouTruckCount * $daasRevenuePerTruck) / [decimal]'1000000'
$liquidityMonthsAtTtmOwnerCashUse = $liquiditySeptember2026 / ($ttmOwnerCashUse / [decimal]'12')

Write-Output "Decimal sanity: 1.1 + 2.2 = $sanity"
Write-Output "Valuation date: $($valuationDate.ToString('yyyy-MM-dd'))"
Write-Output "Forecast periods:"
for ($period = 1; $period -le 10; $period++) {
    $start = $valuationDate.AddYears($period - 1)
    $end = $valuationDate.AddYears($period)
    Write-Output ("P{0}: {1} to {2}" -f $period, $start.ToString('yyyy-MM-dd'), $end.ToString('yyyy-MM-dd'))
}

Write-Output ""
Write-Output "Probabilities (direct judgments, not rescaled):"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:P2}" -f $entry.Key, $entry.Value)
}
Write-Output ("Sum: {0} | absolute difference from 1: {1}" -f $probabilitySum, $probabilityDifference)

Write-Output ""
Write-Output "Management-target mechanics:"
Write-Output ('TaaS annual revenue per utilized truck: ${0:N0}' -f $taasRevenuePerTruck)
Write-Output ('DaaS annual revenue per utilized truck: ${0:N0}' -f $daasRevenuePerTruck)
Write-Output ('FY2030 target revenue (millions): ${0:N1}' -f $targetRevenue2030)
Write-Output ('Target gross profit (millions): ${0:N1}' -f $targetGrossProfit)
Write-Output ('Target implied R&D (millions): ${0:N3}' -f $targetRnd)
Write-Output ('Target SG&A (millions): ${0:N1}' -f $targetSga)
Write-Output ('Target implied operating profit before unmodeled items (millions): ${0:N3}' -f $targetOperatingProfit)
Write-Output ("Target implied operating margin before unmodeled items: {0:P4}" -f $targetOperatingMargin)
Write-Output ('Target capex ceiling (millions): <${0:N1}' -f ($targetRevenue2030 * $targetCapexRevenueMaximum))
Write-Output ('30,000 DaaS trucks at $0.85/mile and 250,000 miles (millions): ${0:N1}' -f $fullUtilizationRevenue2030)
Write-Output ('Mechanical excess over the $5.0bn target (millions): ${0:N1}' -f $fullUtilizationTargetGap)
Write-Output ('1,000 MOU trucks at target utilization (annual, millions): ${0:N2}' -f $mouAnnualRevenueAtTargetUtilization)

Write-Output ""
Write-Output "Execution and liquidity checks:"
Write-Output ('2026 revenue guidance midpoint at Investor Day (millions): ${0:N1}' -f $investorDayRevenueMidpoint2026)
Write-Output ('Latest 2026 revenue guidance (millions): ${0:N1}' -f $q3RevenueGuidance2026)
Write-Output ('Guidance reduction from midpoint (millions): ${0:N1}; percent: {1:P2}' -f $guidanceReduction, $guidanceReductionPercent)
Write-Output ('September liquidity / TTM owner-cash use: {0:N2} months (mechanical, not a forecast)' -f $liquidityMonthsAtTtmOwnerCashUse)

Write-Output ""
Write-Output "Illustrative P10 central owner-cash bridges (millions):"
foreach ($bridge in $ownerCashBridges) {
    $netIncome = $bridge.Revenue * $bridge.NetIncomeMargin
    $da = $bridge.Revenue * $bridge.DAMargin
    $capex = $bridge.Revenue * $bridge.CapexMargin
    $workingCapital = $bridge.Revenue * $bridge.WorkingCapitalMargin
    $otherReinvestment = $bridge.Revenue * $bridge.OtherReinvestmentMargin
    $netBorrowing = $bridge.Revenue * $bridge.NetBorrowingMargin
    $ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing
    $ownerCashMargin = if ($bridge.Revenue -ne 0) { $ownerCash / $bridge.Revenue } else { [decimal]'0' }
    Write-Output ('{0}: revenue=${1:N1}; NI=${2:N1}; D&A=${3:N1}; capex=${4:N1}; WC investment=${5:N1}; other reinvestment=${6:N1}; net borrowing=${7:N1}; owner cash=${8:N1}; margin={9:P2}' -f $bridge.ID, $bridge.Revenue, $netIncome, $da, $capex, $workingCapital, $otherReinvestment, $netBorrowing, $ownerCash, $ownerCashMargin)
}
