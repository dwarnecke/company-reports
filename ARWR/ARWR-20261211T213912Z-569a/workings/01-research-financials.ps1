$years = @('FY2026', 'FY2025', 'FY2024')
$revenue = @([decimal]450.817, [decimal]829.448, [decimal]3.551)
$ebit = @([decimal]-707.171, [decimal]98.346, [decimal]-601.080)
$interestExpense = @([decimal]93.708, [decimal]89.361, [decimal]32.352)
$researchExpense = @([decimal]739.144, [decimal]607.159, [decimal]505.870)
$receivables = @([decimal]-3.285, [decimal]-56.967, [decimal]0)
$inventory = @([decimal]-9.075, [decimal]0, [decimal]0)
$prepaids = @([decimal]-57.104, [decimal]-9.939, [decimal]-1.664)
$payables = @([decimal]12.475, [decimal]6.286, [decimal]-5.536)
$accruals = @([decimal]17.294, [decimal]41.497, [decimal]32.117)
$deferredRevenue = @([decimal]110.586, [decimal]2.399, [decimal]-0.866)
$operatingLeases = @([decimal]-4.538, [decimal]-4.605, [decimal]2.240)
$other = @([decimal]-5.457, [decimal]3.094, [decimal]-1.200)
$productRevenue = [decimal]6.603
$productCost = [decimal]1.799
$redemploFebruarySyringeWac = [decimal]15000
$februaryDosesPerYear = [decimal]4
$septemberCumulativePrescriptions = [decimal]950
$incrementalPrescriptionsAtNovemberReport = [decimal]300
$voucher = [decimal]215
$operatingCashFlow2026 = [decimal]-271.949
$propertyCapex2026 = [decimal]11.995
$identifiedFY26DealCash = @([decimal]200, [decimal]200, [decimal]50, [decimal]25)
$consolidatedCashAndRestricted = [decimal]62.735
$investments = [decimal]1130.248
$vIeCash = [decimal]33.457
$restricted = [decimal]4.2
$newTermLoan = [decimal]400
$notePrincipal = [decimal]700
$refinancePayoff = [decimal]404.4
$refinanceFeeRate = [decimal]0.02
$minimumLiquidity = [decimal]125
$termRateFloor = [decimal]0.065
$basicShares = [decimal]141368004
$warrants2024 = [decimal]917441
$warrants2026 = [decimal]1550387
$rsus = [decimal]5756615
$disclosedPostYearEndRsus = [decimal]196885
$options = [decimal]754965
$optionStrike = [decimal]33.94
$grossNoteShares = [decimal]8039080
$lastYearEndBasicShares = [decimal]124376000

$check = [decimal]100
foreach ($period in 1..2) { $check /= [decimal]1.25 }
if ($check -ne [decimal]64) { throw 'Decimal arithmetic check failed.' }

$rows = for ($index = 0; $index -lt $years.Count; $index++) {
    $coreCashEffect = $receivables[$index] + $inventory[$index] + $prepaids[$index] + $payables[$index] + $accruals[$index]
    $allCashEffect = $coreCashEffect + $deferredRevenue[$index] + $operatingLeases[$index] + $other[$index]
    [pscustomobject]@{
        Year = $years[$index]
        CoreWorkingCapitalInvestmentM = -$coreCashEffect
        AllOperatingAssetAndLiabilityInvestmentM = -$allCashEffect
        EBITToReportedInterest = [decimal]::Round($ebit[$index] / $interestExpense[$index], 2)
    }
}
$rows | Format-Table -AutoSize
$refinanceCashChange = $newTermLoan - $refinancePayoff - $newTermLoan * $refinanceFeeRate
$parentLiquidity = $consolidatedCashAndRestricted + $investments - $vIeCash - $restricted
$fullEquityAwards = $basicShares + $warrants2024 + $warrants2026 + $rsus + $disclosedPostYearEndRsus + $options
$dealCashSum = [decimal]0
foreach ($receipt in $identifiedFY26DealCash) { $dealCashSum += $receipt }
[pscustomobject]@{
    VoucherAdjustedFY26EBITM = $ebit[0] + $voucher
    FY26CashUseAfterCapexBeforeVoucherM = -$operatingCashFlow2026 + $propertyCapex2026
    FY26CashUseAfterCapexAndVoucherM = -$operatingCashFlow2026 + $propertyCapex2026 + $voucher
    FY26OperatingCashUseExcludingListedDealReceiptsM = -$operatingCashFlow2026 + $dealCashSum
    FY26ReportedProductGrossMarginPct = [decimal]::Round(($productRevenue - $productCost) / $productRevenue * 100, 2)
    FebruaryRedemploAnnualWac = $redemploFebruarySyringeWac * $februaryDosesPerYear
    CumulativeRxAsOfNovemberReport = $septemberCumulativePrescriptions + $incrementalPrescriptionsAtNovemberReport
    ThreeYearResearchExpenseM = $researchExpense[0] + $researchExpense[1] + $researchExpense[2]
    FY26RevenueChangePct = [decimal]::Round(($revenue[0] / $revenue[1] - 1) * 100, 2)
    ConsolidatedLiquidityAtSeptemberM = $consolidatedCashAndRestricted + $investments
    EstimatedParentLiquidityAtSeptemberM = $parentLiquidity
    RefinanceCashChangeM = $refinanceCashChange
    ParentLiquidityAfterRefinanceOnlyM = $parentLiquidity + $refinanceCashChange
    IndicativeHeadroomAfterRefinanceOnlyM = $parentLiquidity + $refinanceCashChange - $minimumLiquidity
    AnnualCashInterestAtTermSOFRFloorM = $newTermLoan * $termRateFloor
    PostRefinanceFundedDebtPrincipalM = $newTermLoan + $notePrincipal
    BasicWithPrefundedWarrants = $basicShares + $warrants2024 + $warrants2026
    GrossDilutedBeforeNotes = $fullEquityAwards
    AggregateOptionExerciseProceedsM = [decimal]::Round($options * $optionStrike / 1000000, 3)
    GrossDilutedIfNotesShareSettledBeforeHedge = $fullEquityAwards + $grossNoteShares
    BasicShareChangeFromFY24Pct = [decimal]::Round(($basicShares / $lastYearEndBasicShares - 1) * 100, 2)
} | Format-List
