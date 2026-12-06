$fiscal2025 = [ordered]@{Revenue=54774; EBIT=12908; ConsolidatedNI=5766; ParentNI=4987; DA=8711; Capex=11659; CapexAccrualChange=586; ARCash=-416; PrepaidOtherCash=-517; PayablesOtherCash=280; SBC=673; CoxAcquisitionCash=0; OtherInvestingOutflow=547; NetInterest=5042; AdjustedEBITDA=22708; CFO=16077}
$fiscal2024 = [ordered]@{Revenue=55085; EBIT=13118; ConsolidatedNI=5853; ParentNI=5083; DA=8673; Capex=11269; CapexAccrualChange=1096; ARCash=-129; PrepaidOtherCash=-609; PayablesOtherCash=-310; SBC=651; CoxAcquisitionCash=0; OtherInvestingOutflow=481; NetInterest=5229; AdjustedEBITDA=22569; CFO=14430}
$fiscal2023 = [ordered]@{Revenue=54607; EBIT=12559; ConsolidatedNI=5261; ParentNI=4557; DA=8696; Capex=11115; CapexAccrualChange=172; ARCash=-44; PrepaidOtherCash=-572; PayablesOtherCash=169; SBC=692; CoxAcquisitionCash=0; OtherInvestingOutflow=184; NetInterest=5188; AdjustedEBITDA=21894; CFO=14433}
$nineMonths2026 = @{Revenue=42045; EBIT=2745; ConsolidatedNI=188; ParentNI=58; DA=7029; Capex=8753; CapexAccrualChange=-488; ARCash=-216; PrepaidOtherCash=-284; PayablesOtherCash=706; SBC=518; CoxAcquisitionCash=4158; OtherInvestingOutflow=312; NetInterest=3873; AdjustedEBITDA=17029; CFO=12256}
$nineMonths2025 = @{Revenue=41173; EBIT=9647; ConsolidatedNI=4220; ParentNI=3655; DA=6517; Capex=8324; CapexAccrualChange=239; ARCash=-334; PrepaidOtherCash=-355; PayablesOtherCash=446; SBC=530; CoxAcquisitionCash=0; OtherInvestingOutflow=497; NetInterest=3772; AdjustedEBITDA=17017; CFO=12316}
$impairment = [decimal]6326
$fixedMaturities = @(0, 2000, 5874, 6903, 6550, 73557)
$floatingMaturities = @(75, 305, 642, 280, 10038, 2350)
$closingShares = [decimal]114454220
$advanceNewhouseUnits = [decimal]15511283
$coxCommonUnits = [decimal]33600000
$employeePlanProxy = [decimal]1217542
$preferredFaceMillions = [decimal]6000
$conversionPrice = [decimal]'477.41'
$preferredDividendRate = [decimal]'0.06875'
$buybacks = @(@(2023,3127,7879962), @(2024,1157,3709465), @(2025,5033,16067725), @('9M26',1820,8424447))
$combinedYtdRevenue = [decimal]49720
$combinedQuarterEbitda = [decimal]6587
$combinedQuarterRevenue = [decimal]16505
$investedCapital2024 = [decimal]1799 + [decimal]92134 + [decimal]19707 - [decimal]459
$investedCapital2025 = [decimal]750 + [decimal]94006 + [decimal]20519 - [decimal]477
$normalizedTaxRate = [decimal]'0.25'
$resInternetQuarterRevenue = [decimal]7097
$resMobileQuarterRevenue = [decimal]1158
$resInternetQuarterEndpointsMillions = @([decimal]'32.517', [decimal]'32.289')
$resMobileQuarterEndpointsMillions = @([decimal]'12.503', [decimal]'12.992')
$videoYearEndpointsMillions = @([decimal]'12.892', [decimal]'12.605')
$programmingFY25 = [decimal]8822
$cumulativeBuybacksMillions = [decimal]188.1
$cumulativeBuybackSpendingMillions = [decimal]80600
$coxPurchaseConsideration = [decimal]15197
$coxDebtAssumedAtFairValue = [decimal]10165
$coxCashAcquired = [decimal]66

$testFactor = [decimal]'1.10' * [decimal]'1.10'
if ([decimal]121 / $testFactor -ne [decimal]100) { throw 'Decimal calculation check failed' }

$trailing = [ordered]@{}
foreach ($line in $fiscal2025.Keys) {
    $trailing[$line] = [decimal]$fiscal2025[$line] + [decimal]$nineMonths2026[$line] - [decimal]$nineMonths2025[$line]
}
foreach ($period in @($trailing, $fiscal2025, $fiscal2024, $fiscal2023)) {
    $period.NetWorkingCapitalInvestment = -([decimal]$period.ARCash + [decimal]$period.PrepaidOtherCash + [decimal]$period.PayablesOtherCash)
    $period.CashCapex = [decimal]$period.Capex - [decimal]$period.CapexAccrualChange
    $period.FreeCashFlow = [decimal]$period.CFO - [decimal]$period.CashCapex
}
foreach ($line in $trailing.Keys) {
    '{0}: {1} | {2} | {3} | {4}' -f $line, $trailing[$line], $fiscal2025[$line], $fiscal2024[$line], $fiscal2023[$line]
}
'LTM EBIT plus impairment: {0}' -f ($trailing.EBIT + $impairment)
'LTM EBIT / net interest: {0:N2}; plus impairment: {1:N2}; adjusted EBITDA / net interest: {2:N2}' -f ($trailing.EBIT / $trailing.NetInterest), (($trailing.EBIT + $impairment) / $trailing.NetInterest), ($trailing.AdjustedEBITDA / $trailing.NetInterest)
$maturityTotal = [decimal]0
$maturityLabels = 2026, 2027, 2028, 2029, 2030, 'Thereafter'
for ($period = 0; $period -lt $fixedMaturities.Count; $period++) {
    $maturityPrincipal = [decimal]$fixedMaturities[$period] + [decimal]$floatingMaturities[$period]
    $maturityTotal += $maturityPrincipal
    'Maturities {0}: {1:N0}' -f $maturityLabels[$period], $maturityPrincipal
}
'Total maturity principal: {0:N0}' -f $maturityTotal
'Basic Class A plus employee-plan dilution proxy: {0:N0}' -f ($closingShares + $employeePlanProxy)
'Common-equivalent units after employee proxy: {0:N0}' -f ($closingShares + $employeePlanProxy + $advanceNewhouseUnits + $coxCommonUnits)
'Fully as converted including Cox preferred: {0:N0}' -f ($closingShares + $employeePlanProxy + $advanceNewhouseUnits + $coxCommonUnits + ($preferredFaceMillions * [decimal]1000000 / $conversionPrice))
'Annual Cox preferred dividends (USD millions): {0:N1}' -f ($preferredFaceMillions * $preferredDividendRate)
foreach ($buyback in $buybacks) {
    'Buyback price {0}: ${1:N2}' -f $buyback[0], ([decimal]$buyback[1] * [decimal]1000000 / [decimal]$buyback[2])
}
'Combined annualized nine-month revenue (USD millions): {0:N0}' -f ($combinedYtdRevenue * [decimal]4 / [decimal]3)
'Combined third-quarter adjusted EBITDA margin: {0:P1}' -f ($combinedQuarterEbitda / $combinedQuarterRevenue)
'FY2025 book return on average capital: {0:P2}' -f ([decimal]$fiscal2025.EBIT * ([decimal]1 - $normalizedTaxRate) / (($investedCapital2024 + $investedCapital2025) / [decimal]2))
'PF Q3 monthly residential internet yield proxy: ${0:N2}' -f ($resInternetQuarterRevenue / (($resInternetQuarterEndpointsMillions[0] + $resInternetQuarterEndpointsMillions[1]) / [decimal]2) / [decimal]3)
'PF Q3 monthly residential mobile yield proxy: ${0:N2}' -f ($resMobileQuarterRevenue / (($resMobileQuarterEndpointsMillions[0] + $resMobileQuarterEndpointsMillions[1]) / [decimal]2) / [decimal]3)
'FY2025 monthly programming per total video account proxy: ${0:N2}' -f ($programmingFY25 / (($videoYearEndpointsMillions[0] + $videoYearEndpointsMillions[1]) / [decimal]2) / [decimal]12)
'Buybacks since inception approximate average per share or unit: ${0:N2}' -f ($cumulativeBuybackSpendingMillions / $cumulativeBuybacksMillions)
'Cox close consideration plus assumed debt fair value less acquired cash (USD millions): {0:N0}' -f ($coxPurchaseConsideration + $coxDebtAssumedAtFairValue - $coxCashAcquired)
