$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Adient plc research-stage calculations. All monetary inputs are USD millions.
# Source: Adient plc FY2026 Form 10-K, filed 2026-11-13, unless noted.
# Inputs are kept together so later stages can change and rerun them.

$Years = 2026, 2025, 2024

$Revenue = @{ 2026 = [decimal]15168; 2025 = [decimal]14535; 2024 = [decimal]14688 }
$ReportedEbit = @{ 2026 = [decimal]375; 2025 = [decimal]115; 2024 = [decimal]343 }
$ReportedPretax = @{ 2026 = [decimal]180; 2025 = [decimal]-88; 2024 = [decimal]133 }
$TaxExpense = @{ 2026 = [decimal]115; 2025 = [decimal]103; 2024 = [decimal]32 }
$NoncontrollingIncome = @{ 2026 = [decimal]82; 2025 = [decimal]90; 2024 = [decimal]83 }
$NetIncomeAdient = @{ 2026 = [decimal]-17; 2025 = [decimal]-281; 2024 = [decimal]18 }

$Depreciation = @{ 2026 = [decimal]286; 2025 = [decimal]279; 2024 = [decimal]285 }
$IntangibleAmortization = @{ 2026 = [decimal]47; 2025 = [decimal]46; 2024 = [decimal]47 }
$CapitalExpenditure = @{ 2026 = [decimal]311; 2025 = [decimal]245; 2024 = [decimal]266 }
$StockCompensation = @{ 2026 = [decimal]34; 2025 = [decimal]32; 2024 = [decimal]31 }
$CashFromOperations = @{ 2026 = [decimal]533; 2025 = [decimal]449; 2024 = [decimal]543 }
$DividendsToNoncontrollingInterests = @{ 2026 = [decimal]92; 2025 = [decimal]90; 2024 = [decimal]72 }

# Cash-flow-statement changes. A positive number is a source of cash.
$ReceivablesChange = @{ 2026 = [decimal]-140; 2025 = [decimal]31; 2024 = [decimal]12 }
$InventoryChange = @{ 2026 = [decimal]-4; 2025 = [decimal]75; 2024 = [decimal]93 }
$OtherAssetsChange = @{ 2026 = [decimal]180; 2025 = [decimal]-121; 2024 = [decimal]-57 }
$PayablesAndAccrualsChange = @{ 2026 = [decimal]47; 2025 = [decimal]-69; 2024 = [decimal]90 }

# Gross cash reinvestment other than capex: business acquisitions, affiliate
# investments, and purchases of noncontrolling interests. No separately
# disclosed bought-intangible or capitalized-software cash outlay.
$BusinessAcquisitions = @{ 2026 = [decimal]11; 2025 = [decimal]0; 2024 = [decimal]0 }
$AffiliateInvestments = @{ 2026 = [decimal]6; 2025 = [decimal]3; 2024 = [decimal]0 }
$NoncontrollingInterestPurchases = @{ 2026 = [decimal]0; 2025 = [decimal]28; 2024 = [decimal]0 }

# Items removed in the research-stage normalization judgment.
$RestructuringAndImpairment = @{ 2026 = [decimal]108; 2025 = [decimal]392; 2024 = [decimal]168 }
$RestructuringRelated = @{ 2026 = [decimal]30; 2025 = [decimal]11; 2024 = [decimal]0 }
# Gains are negative adjustments; losses are positive adjustments.
$DisposalLossGain = @{ 2026 = [decimal]0; 2025 = [decimal]-4; 2024 = [decimal]7 }
$OtherUnusualExpenseGain = @{ 2026 = [decimal]4; 2025 = [decimal]9; 2024 = [decimal]-2 }

$SegmentRevenue2026 = [ordered]@{
    Americas = [decimal]7369
    EMEA = [decimal]4742
    Asia = [decimal]3148
    CorporateAndEliminations = [decimal]-91
}
$SegmentAdjustedEbitda2026 = [ordered]@{
    Americas = [decimal]399
    EMEA = [decimal]125
    Asia = [decimal]450
    CorporateAndEliminations = [decimal]-90
}

$GrossSegmentSales2026 = [decimal]15259
$Materials2026 = [decimal]9892
$LaborAndOverhead2026 = [decimal]3956
$AdminEngineeringAllocated2026 = [decimal]520
$EquityIncome2026 = [decimal]83
$PreCorporateSegmentAdjustedEbitda2026 = [decimal]974
$ConsolidatedAdjustedEbitda2026 = [decimal]884

# Share-count proxy inputs. The quote is the latest primary-market quote found
# as of the valuation date, not an official closing auction price.
$BasicSharesAt2026YearEnd = [decimal]74.790776
$UnvestedRsuCount = [decimal]2.356719
$UnvestedPsuCount = [decimal]1.715552
$UnrecognizedAwardCompensation = [decimal]39
$LatestQuotePerShare = [decimal]15.22

# Debt and cash: September 30 balance sheet, then the disclosed November 2026
# $25 million note redemption. Scheduled principal excludes $5 million of
# other borrowings/leases.
$CashAt2026YearEnd = [decimal]886
$ScheduledPrincipalAt2026YearEnd = [decimal]2378
$OtherBorrowingsAndLeases = [decimal]5
$NovemberNoteRedemption = [decimal]25
$NovemberRedemptionPremium = [decimal]1

# Small known-calculation check required by the common policy.
$Known = ([decimal]3 / [decimal]4) * [decimal]100
if ($Known -ne [decimal]75) { throw "Decimal arithmetic check failed: $Known" }
Write-Output "Decimal check: 3 / 4 * 100 = $Known (expected 75)"

Write-Output "`nAnnual baseline calculations (USD millions):"
foreach ($Year in $Years) {
    $Da = $Depreciation[$Year] + $IntangibleAmortization[$Year]
    $FreeCashFlow = $CashFromOperations[$Year] - $CapitalExpenditure[$Year]
    $TradeWorkingCapitalInvestment = -(
        $ReceivablesChange[$Year] +
        $InventoryChange[$Year] +
        $PayablesAndAccrualsChange[$Year]
    )
    $BroadOperatingWorkingCapitalInvestment = $TradeWorkingCapitalInvestment - $OtherAssetsChange[$Year]
    $OtherReinvestment = (
        $BusinessAcquisitions[$Year] +
        $AffiliateInvestments[$Year] +
        $NoncontrollingInterestPurchases[$Year]
    )
    $NormalizationAdjustment = (
        $RestructuringAndImpairment[$Year] +
        $RestructuringRelated[$Year] +
        $DisposalLossGain[$Year] +
        $OtherUnusualExpenseGain[$Year]
    )
    $NormalizedEbit = $ReportedEbit[$Year] + $NormalizationAdjustment
    $NormalizedPretax = $ReportedPretax[$Year] + $NormalizationAdjustment
    $NormalizedNetIncomeAdient = $NormalizedPretax - $TaxExpense[$Year] - $NoncontrollingIncome[$Year]

    $FreeCashFlowAfterNciDividends = $FreeCashFlow - $DividendsToNoncontrollingInterests[$Year]

    Write-Output ("FY{0}: D&A={1}; FCF={2}; FCF after NCI dividends={3}; trade-WC investment={4}; broad operating-WC investment={5}; other reinvestment={6}; normalization adjustment={7}; normalized EBIT={8}; normalized NI attributable={9}" -f $Year, $Da, $FreeCashFlow, $FreeCashFlowAfterNciDividends, $TradeWorkingCapitalInvestment, $BroadOperatingWorkingCapitalInvestment, $OtherReinvestment, $NormalizationAdjustment, $NormalizedEbit, $NormalizedNetIncomeAdient)
}

Write-Output "`nFY2026 segment margins:"
foreach ($Segment in 'Americas', 'EMEA', 'Asia') {
    $Margin = ($SegmentAdjustedEbitda2026[$Segment] / $SegmentRevenue2026[$Segment]) * [decimal]100
    Write-Output ("{0}: adjusted EBITDA margin={1:N2}%" -f $Segment, $Margin)
}
$AsiaExEquityMargin = (($SegmentAdjustedEbitda2026['Asia'] - [decimal]66) / $SegmentRevenue2026['Asia']) * [decimal]100
$ConsolidatedAdjustedEbitdaMargin = ($ConsolidatedAdjustedEbitda2026 / $Revenue[2026]) * [decimal]100
Write-Output ("Asia adjusted EBITDA less disclosed equity income: margin={0:N2}%" -f $AsiaExEquityMargin)
Write-Output ("Consolidated adjusted EBITDA margin={0:N2}%" -f $ConsolidatedAdjustedEbitdaMargin)

Write-Output "`nFY2026 pre-corporate cost structure per 100 dollars of gross segment sales:"
Write-Output ("Materials={0:N2}; labor and overhead={1:N2}; admin/engineering/allocated={2:N2}; equity-income benefit={3:N2}; adjusted EBITDA={4:N2}" -f (($Materials2026 / $GrossSegmentSales2026) * [decimal]100), (($LaborAndOverhead2026 / $GrossSegmentSales2026) * [decimal]100), (($AdminEngineeringAllocated2026 / $GrossSegmentSales2026) * [decimal]100), (($EquityIncome2026 / $GrossSegmentSales2026) * [decimal]100), (($PreCorporateSegmentAdjustedEbitda2026 / $GrossSegmentSales2026) * [decimal]100))

$TotalUnvestedAwards = $UnvestedRsuCount + $UnvestedPsuCount
$AssumedTreasuryShares = $UnrecognizedAwardCompensation / $LatestQuotePerShare
$IncrementalAwardShares = $TotalUnvestedAwards - $AssumedTreasuryShares
$DilutedShareProxy = $BasicSharesAt2026YearEnd + $IncrementalAwardShares
$FullAwardCeiling = $BasicSharesAt2026YearEnd + $TotalUnvestedAwards
Write-Output "`nShare-count proxy (millions):"
Write-Output ("Basic={0:N6}; awards={1:N6}; assumed treasury shares={2:N6}; incremental={3:N6}; diluted proxy={4:N6}; full-award ceiling={5:N6}" -f $BasicSharesAt2026YearEnd, $TotalUnvestedAwards, $AssumedTreasuryShares, $IncrementalAwardShares, $DilutedShareProxy, $FullAwardCeiling)

$ProFormaPrincipal = $ScheduledPrincipalAt2026YearEnd - $NovemberNoteRedemption + $OtherBorrowingsAndLeases
$ProFormaCash = $CashAt2026YearEnd - $NovemberNoteRedemption - $NovemberRedemptionPremium
$ProFormaNetDebt = $ProFormaPrincipal - $ProFormaCash
$Maturity2031AfterRedemption = [decimal]1539 - $NovemberNoteRedemption
Write-Output "`nDebt bridge (USD millions):"
Write-Output ("Pro forma principal incl. other borrowings/leases={0}; pro forma cash={1}; net debt={2}; scheduled 2031 maturity after redemption={3}" -f $ProFormaPrincipal, $ProFormaCash, $ProFormaNetDebt, $Maturity2031AfterRedemption)

$Plan2026GrossSavings = [decimal]80
$Plan2026NetPercent = [decimal]20
$Plan2025GrossSavings = [decimal]70
$Plan2025NetPercent = [decimal]45
Write-Output "`nRestructuring net-savings checks (USD millions):"
Write-Output ("FY2026 plan: {0}; FY2025 plan: {1}" -f (($Plan2026GrossSavings * $Plan2026NetPercent) / [decimal]100), (($Plan2025GrossSavings * $Plan2025NetPercent) / [decimal]100))
