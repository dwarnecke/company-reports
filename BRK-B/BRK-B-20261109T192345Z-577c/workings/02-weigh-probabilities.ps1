$ErrorActionPreference = 'Stop'

# Berkshire Hathaway weigh-stage calculations.
# Dollar inputs are USD millions unless otherwise stated.

# Required arithmetic sanity check.
$known = ([decimal]2 + [decimal]3) * [decimal]4
if ($known -ne [decimal]20) { throw "Decimal arithmetic sanity check failed." }

# Research-stage trailing-twelve-month owner-cash inputs.
$revenue = [decimal]395362
$netIncome = [decimal]77084
$depreciationAmortization = [decimal]14242
$capitalExpenditures = [decimal]22339
$workingCapitalInvestment = [decimal]1530
$netBorrowing = [decimal]2478
$afterTaxInvestmentGains = [decimal]34345
$afterTaxOccidentalImpairment = [decimal]4500
$afterTaxGoodwillImpairments = [decimal]1555
$afterTaxForeignExchangeGain = [decimal]849

$unnormalizedOwnerCash = $netIncome + $depreciationAmortization - $capitalExpenditures - $workingCapitalInvestment + $netBorrowing
$identifiedNormalizedOwnerCash = $unnormalizedOwnerCash - $afterTaxInvestmentGains + $afterTaxOccidentalImpairment + $afterTaxGoodwillImpairments - $afterTaxForeignExchangeGain
$identifiedNormalizedOwnerCashBeforeNetBorrowing = $identifiedNormalizedOwnerCash - $netBorrowing
$ownerCashMargin = $identifiedNormalizedOwnerCash / $revenue
$ownerCashMarginBeforeNetBorrowing = $identifiedNormalizedOwnerCashBeforeNetBorrowing / $revenue

# Current liquidity proxy and thresholds carried from the research stage.
$unrestrictedCashAndTreasuryBillsNet = [decimal]356935
$minimumOperatingBalanceJudgment = [decimal]150000
$excessLiquidAssetProxy = $unrestrictedCashAndTreasuryBillsNet - $minimumOperatingBalanceJudgment
$transformativeUseFraction = [decimal]0.50
$transformativeUseThreshold = $excessLiquidAssetProxy * $transformativeUseFraction

# Current evidence checks for capital deployment and balance-sheet resilience.
$insuranceOtherNetCashTreasuryBills = [decimal]352300
$berkshireParentDebt = [decimal]20400
$nineMonthAcquisitionCashUse = [decimal]16205
$nineMonthRepurchases = [decimal]14400
$oxyChemPurchasePrice = [decimal]9400
$oxyChemNineMonthPretaxEarnings = [decimal]192
$parentLiquidityToDebt = $insuranceOtherNetCashTreasuryBills / $berkshireParentDebt
$currentAcquisitionUseOfThreshold = $nineMonthAcquisitionCashUse / $transformativeUseThreshold
$currentRepurchasesOfThreshold = $nineMonthRepurchases / $transformativeUseThreshold
$oxyChemNineMonthPretaxYield = $oxyChemNineMonthPretaxEarnings / $oxyChemPurchasePrice
$oxyChemAnnualizedPretaxYield = $oxyChemNineMonthPretaxYield * ([decimal]12 / [decimal]9)

# BNSF modernization test: close one-half of the 2025 operating-ratio gap to UP.
$bnsf2025OperatingRatio = [decimal]65.5
$up2025OperatingRatio = [decimal]59.8
$bnsfHalfGapOperatingRatio = $bnsf2025OperatingRatio - (($bnsf2025OperatingRatio - $up2025OperatingRatio) / [decimal]2)
$bnsfNineMonthRevenue = [decimal]19391
$bnsfNineMonthOperatingExpense = [decimal]12591
$bnsfNineMonthOperatingRatio = $bnsfNineMonthOperatingExpense / $bnsfNineMonthRevenue

# Unconditional subjective probabilities. These are evidence judgments, not frequencies.
$probabilities = [ordered]@{
    'O0 Group fracture' = [decimal]0.005
    'O1 Insurance contraction' = [decimal]0.065
    'O2 Utility retrenchment' = [decimal]0.075
    'O3 Acquisition overreach' = [decimal]0.060
    'O4 Acquisition expansion' = [decimal]0.110
    'O5 Share retirement' = [decimal]0.110
    'O6 Operating modernization' = [decimal]0.120
    'O7 Liquidity reserve' = [decimal]0.180
    'O8 Decentralized continuity' = [decimal]0.275
}

$probabilitySum = [decimal]0
foreach ($value in $probabilities.Values) { $probabilitySum += $value }
$probabilityDifference = $probabilitySum - [decimal]1
if ([math]::Abs([double]$probabilityDifference) -gt 0.000000001) {
    throw "Probabilities do not sum to one within 1e-9."
}

# Named twelve-month periods from the valuation date. The anniversary is the test date.
$valuationDate = [datetime]'2026-11-09'
$periods = foreach ($periodNumber in 1..10) {
    $start = $valuationDate.AddYears($periodNumber - 1)
    $testDate = $valuationDate.AddYears($periodNumber)
    $lastIncludedDate = $testDate.AddDays(-1)
    [pscustomobject]@{
        Period = "P$periodNumber"
        Start = $start.ToString('yyyy-MM-dd')
        LastIncluded = $lastIncludedDate.ToString('yyyy-MM-dd')
        TestDate = $testDate.ToString('yyyy-MM-dd')
    }
}

Write-Output "Decimal sanity check: (2 + 3) * 4 = $known"
Write-Output "Unnormalized TTM owner cash: $unnormalizedOwnerCash"
Write-Output "Identified-adjustment normalized TTM owner cash: $identifiedNormalizedOwnerCash"
Write-Output "Identified-adjustment normalized TTM owner cash before net borrowing: $identifiedNormalizedOwnerCashBeforeNetBorrowing"
Write-Output ("Identified-adjustment owner-cash margin: {0:N6}%" -f ($ownerCashMargin * [decimal]100))
Write-Output ("Identified-adjustment owner-cash margin before net borrowing: {0:N6}%" -f ($ownerCashMarginBeforeNetBorrowing * [decimal]100))
Write-Output "Excess-liquid-asset proxy: $excessLiquidAssetProxy"
Write-Output ("Transformative capital-use threshold ({0:P0}): {1}" -f $transformativeUseFraction, $transformativeUseThreshold)
Write-Output ("Insurance/other net cash and Treasury bills / Berkshire parent debt: {0:N3}x" -f $parentLiquidityToDebt)
Write-Output ("9M acquisition cash use / transformative threshold: {0:N3}%" -f ($currentAcquisitionUseOfThreshold * [decimal]100))
Write-Output ("9M repurchases / transformative threshold: {0:N3}%" -f ($currentRepurchasesOfThreshold * [decimal]100))
Write-Output ("OxyChem 9M reported pretax earnings / purchase price: {0:N3}%" -f ($oxyChemNineMonthPretaxYield * [decimal]100))
Write-Output ("OxyChem mechanically annualized pretax yield: {0:N3}%" -f ($oxyChemAnnualizedPretaxYield * [decimal]100))
Write-Output ("BNSF half-gap operating-ratio test: {0:N3}%" -f $bnsfHalfGapOperatingRatio)
Write-Output ("BNSF 9M 2026 operating ratio: {0:N3}%" -f ($bnsfNineMonthOperatingRatio * [decimal]100))
Write-Output "Probability table:"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("  {0}: {1:N3}%" -f $entry.Key, ($entry.Value * [decimal]100))
}
Write-Output ("Probability sum: {0:N12}" -f $probabilitySum)
Write-Output ("Difference from one: {0:N12}" -f $probabilityDifference)
Write-Output "Forecast periods:"
$periods | Format-Table -AutoSize | Out-String | Write-Output
