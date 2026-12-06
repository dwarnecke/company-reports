# Anthropic (proposed Nasdaq: ANT) weigh-stage calculations
# All monetary inputs are USD millions unless otherwise stated.
# Primary source: Anthropic, PBC Form S-1/A No. 2 filed 2026-11-10.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Test decimal arithmetic before every material calculation.
[decimal]$decimalTest = [decimal]1 + ([decimal]2 / [decimal]4)
if ($decimalTest -ne [decimal]1.5) { throw 'Decimal arithmetic test failed' }
Write-Output ("Decimal test: 1 + 2 / 4 = {0}" -f $decimalTest)

# TTM owner-cash-flow starting bridge at 2026-09-30.
# Net income is normalized only for noncash fair-value changes in convertible
# instruments and partner-financing arrangements. SBC and recurring charitable
# matching remain expenses and are not added back.
[decimal]$ttmRevenue = 35282
[decimal]$gaapNetIncome = -120897
[decimal]$fairValueExpense = 108525
[decimal]$partnerFinancingMark = 10277
[decimal]$normalizedNetIncome = $gaapNetIncome + $fairValueExpense + $partnerFinancingMark
[decimal]$depreciationAndAmortization = 266
[decimal]$cashCapex = 945
[decimal]$financeLeaseAssets = 1759
[decimal]$increaseInUnpaidPPE = 353
[decimal]$expandedCapex = $cashCapex + $financeLeaseAssets + $increaseInUnpaidPPE
[decimal]$workingCapitalInvestment = -1333
[decimal]$otherReinvestment = 1958
[decimal]$newFinanceLeaseBorrowing = 1759
[decimal]$financeLeasePrincipalRepayment = 88
[decimal]$netBorrowing = $newFinanceLeaseBorrowing - $financeLeasePrincipalRepayment
[decimal]$ownerCashFlow = $normalizedNetIncome + $depreciationAndAmortization - $expandedCapex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
[decimal]$ownerCashMargin = [decimal]100 * $ownerCashFlow / $ttmRevenue

Write-Output ''
Write-Output 'TTM owner-cash starting bridge:'
Write-Output ("Normalized net income: {0} + {1} + {2} = {3}" -f $gaapNetIncome,$fairValueExpense,$partnerFinancingMark,$normalizedNetIncome)
Write-Output ("Expanded capex: {0} + {1} + {2} = {3}" -f $cashCapex,$financeLeaseAssets,$increaseInUnpaidPPE,$expandedCapex)
Write-Output ("Net borrowing: {0} - {1} = {2}" -f $newFinanceLeaseBorrowing,$financeLeasePrincipalRepayment,$netBorrowing)
Write-Output ("Owner cash flow: {0} + {1} - {2} - ({3}) - {4} + {5} = {6}" -f $normalizedNetIncome,$depreciationAndAmortization,$expandedCapex,$workingCapitalInvestment,$otherReinvestment,$netBorrowing,$ownerCashFlow)
Write-Output ("Owner-cash margin: {0} / {1} = {2:N4}%" -f $ownerCashFlow,$ttmRevenue,$ownerCashMargin)

# Quarterly growth and compute-economics evidence.
[decimal]$q4_2025Revenue = 2040
[decimal]$q1_2026Revenue = 4731
[decimal]$q2_2026Revenue = 11555
[decimal]$q3_2026Revenue = 16956
[decimal]$septemberRunRateRevenue = 71000
[decimal]$octoberRunRateRevenue = 81000
[decimal]$q2RevenuePerCompute = 2.08
[decimal]$q3RevenuePerCompute = 1.72

Write-Output ''
Write-Output 'Sequential revenue evidence:'
Write-Output ("Q1 2026 growth: {0:N2}%" -f ([decimal]100*($q1_2026Revenue/$q4_2025Revenue-[decimal]1)))
Write-Output ("Q2 2026 growth: {0:N2}%" -f ([decimal]100*($q2_2026Revenue/$q1_2026Revenue-[decimal]1)))
Write-Output ("Q3 2026 growth: {0:N2}%" -f ([decimal]100*($q3_2026Revenue/$q2_2026Revenue-[decimal]1)))
Write-Output ("October run-rate increase from September: {0:N2}%" -f ([decimal]100*($octoberRunRateRevenue/$septemberRunRateRevenue-[decimal]1)))

# Contracted capacity burden. The average is directional because the filing says
# when commitments are expected to be incurred but does not provide a ratable
# annual schedule for the full $451.6bn through 2030.
[decimal]$totalCommittedSpend = 900900
[decimal]$committedThrough2030 = 451600
[decimal]$commitmentsNext12Months = 70700
[decimal]$terminableOrContingent = 186200
[decimal]$unfixedEstimatedLow = 150000
[decimal]$unfixedEstimatedHigh = 175000
[decimal]$yearsFromSep2026ThroughDec2030 = [decimal]4.25
[decimal]$directionalAnnualCommitment = $committedThrough2030 / $yearsFromSep2026ThroughDec2030
[decimal]$revenueAtQ2Efficiency = $directionalAnnualCommitment * $q2RevenuePerCompute
[decimal]$revenueAtQ3Efficiency = $directionalAnnualCommitment * $q3RevenuePerCompute

Write-Output ''
Write-Output 'Compute-commitment scale:'
Write-Output ("Commitments not expressly identified as terminable/contingent: {0} - {1} = {2}" -f $totalCommittedSpend,$terminableOrContingent,($totalCommittedSpend-$terminableOrContingent))
Write-Output ("Directional annual spend through 2030: {0} / {1} years = {2:N2}" -f $committedThrough2030,$yearsFromSep2026ThroughDec2030,$directionalAnnualCommitment)
Write-Output ("Revenue supported at Q2 revenue/compute of {0}x: {1:N2}" -f $q2RevenuePerCompute,$revenueAtQ2Efficiency)
Write-Output ("Revenue supported at Q3 revenue/compute of {0}x: {1:N2}" -f $q3RevenuePerCompute,$revenueAtQ3Efficiency)
Write-Output ("Additional compute payments without a fixed commitment: {0} to {1}" -f $unfixedEstimatedLow,$unfixedEstimatedHigh)

# Outcome anchors are judgments for the next model stage, not company guidance.
# Year 1 is FY2027, Year 4 is FY2030, and Year 10 is FY2036.
$outcomes = @(
    [ordered]@{ ID='O1'; Name='Agent Standard'; Probability=[decimal]0.30; Revenue2027=[decimal]120000; Revenue2030=[decimal]320000; Revenue2036=[decimal]650000; OCFMargin2027=[decimal]2; OCFMargin2030=[decimal]18; OCFMargin2036=[decimal]24 },
    [ordered]@{ ID='O2'; Name='Multi-Model Utility'; Probability=[decimal]0.45; Revenue2027=[decimal]100000; Revenue2030=[decimal]220000; Revenue2036=[decimal]360000; OCFMargin2027=[decimal]-4; OCFMargin2030=[decimal]6; OCFMargin2036=[decimal]10 },
    [ordered]@{ ID='O3'; Name='Capacity Overhang'; Probability=[decimal]0.20; Revenue2027=[decimal]80000; Revenue2030=[decimal]115000; Revenue2036=[decimal]140000; OCFMargin2027=[decimal]-25; OCFMargin2030=[decimal]-15; OCFMargin2036=[decimal]2 },
    [ordered]@{ ID='O4'; Name='Funding Restructuring'; Probability=[decimal]0.05; Revenue2027=[decimal]70000; Revenue2030='n/a'; Revenue2036='n/a'; OCFMargin2027=[decimal]-35; OCFMargin2030='n/a'; OCFMargin2036='n/a' }
)

[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) { $probabilitySum += [decimal]$outcome.Probability }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities sum to $probabilitySum, not 1"
}

Write-Output ''
Write-Output ("Probability sum: {0}" -f $probabilitySum)
Write-Output 'Outcome anchors (judgments; USD millions and owner-cash margins):'
foreach ($outcome in $outcomes) {
    Write-Output ("{0} {1}: P={2}; revenue 2027/2030/2036={3}/{4}/{5}; OCF margins={6}%/{7}%/{8}%" -f
        $outcome.ID,$outcome.Name,$outcome.Probability,$outcome.Revenue2027,$outcome.Revenue2030,$outcome.Revenue2036,$outcome.OCFMargin2027,$outcome.OCFMargin2030,$outcome.OCFMargin2036)
    if ($outcome.ID -ne 'O4') {
        [decimal]$commitmentCoverage2030 = [decimal]$outcome.Revenue2030 / $directionalAnnualCommitment
        [double]$growth2027To2030 = [math]::Pow(([double]$outcome.Revenue2030 / [double]$outcome.Revenue2027), ([double]1 / [double]3)) - [double]1
        [double]$growth2030To2036 = [math]::Pow(([double]$outcome.Revenue2036 / [double]$outcome.Revenue2030), ([double]1 / [double]6)) - [double]1
        Write-Output ("  FY2030 revenue/directional commitment spend={0:N2}x; implied revenue CAGR 2027-30={1:N2}%; 2030-36={2:N2}%" -f
            $commitmentCoverage2030,([double]100*$growth2027To2030),([double]100*$growth2030To2036))
    }
}
