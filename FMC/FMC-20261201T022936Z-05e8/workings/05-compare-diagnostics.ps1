# FMC comparison at the November 30, 2026 cutoff. Amounts are USD millions except EPS and shares.
# Outside inputs are used only by the diagnostic calculations below.
$decemberShare = [decimal] .40
$stockSharesFiled = [decimal] 155.558399
$octoberDividendPayable = [decimal] 12.6
$marketScreener = @{
    AnnualRevenue = [decimal[]] @(3459,3635)
    AnnualNetIncome = [decimal[]] @(103.8,172.5)
    Q4Revenue = [decimal[]] @(1047,1093)
    Q4NetIncome = [decimal[]] @(78.32,107)
    Q1ToQ3Revenue2028 = [decimal[]] @(766.5,908.3,880.5)
    AnnualEbit = [decimal[]] @(450.2,540.1)
    AnnualEbt = [decimal[]] @(96.82,219.8)
    AnnualInterest = [decimal[]] @(271.4,258.3)
}
$fintel = @{
    AnnualRevenue = [decimal[]] @(3496,3656)
    AnnualEps = [decimal[]] @(.98,1.41)
    Q4Revenue = [decimal[]] @(1045,1170,1199)
    Q4Eps = [decimal[]] @(.41,1.12,1.50)
}
$fundamentalytics = @{
    FirmRate = [decimal] .085; TerminalGrowth = [decimal] .025
    ExplicitPeriods = 10; HistoricalDilutedShares = [decimal] 127
}
$simplyWallSt = @{
    ExplicitPeriods = 10; RiskFree = [decimal] .0391; EquityPremium = [decimal] .0442
    LeveredBeta = [decimal] 2; TerminalGrowth = [decimal] .0391
    PublishedCashFlowPv = [decimal] 877.7; PublishedTerminalPv = [decimal] 617.4
    PublishedPerShare = [decimal] 9.61
}
$gls = @{
    CapRate = [decimal] .10; DividendRate = [decimal] .10; DividendGrowth = [decimal] .03
    LastQuarterDividend = [decimal] .08; PublishedCapValue = [decimal] 111.38
    PublishedDdmValue = [decimal] 4.71
}

# Reuse the corrected operating schedules, dates, weights and year-end discount factors.
$null = . (Join-Path $PSScriptRoot '04-refute-audit.ps1')
$compareIds = @('A','B','C')
Assert-Near $octoberDividendPayable $opening.OctoberDividend 'Cash paid and dividend released'
# The declared dividend had already reduced September equity and sat in accrued liabilities.
# The forecast starts after payment. Cash was already removed; release the accrued payable.
$oldOpeningCommon = $opening.Common - $opening.OctoberDividend - $excessCash
$compareOpeningCommon = $opening.Common - $excessCash
$oldOpeningNetAssets = $opening.Debt + $opening.Nci + $oldOpeningCommon
$compareOpeningNetAssets = $oldOpeningNetAssets + $octoberDividendPayable
Assert-Near $compareOpeningNetAssets ($opening.Debt + $opening.Nci + $compareOpeningCommon) 'Opening balance after dividend settlement'
function Get-CompareOperating([string] $Id, [decimal] $Rate, [switch] $NoBorrow, [switch] $Freeze) {
    $result = Rebuild-Operating $Id $Rate -CorrectPermit -UseDebtFaceAtExit -NoBorrow:$NoBorrow -Freeze:$Freeze
    foreach ($row in $result.Rows) {
        # Other net operating assets are flat, and their level never enters cash uses or the debt sweep.
        $row.Assets += $octoberDividendPayable
        $row.Capital += $octoberDividendPayable
        $row.Difference = $row.Assets - $row.Capital
        Assert-Near $row.Assets $row.Capital "$Id period $($row.P) after dividend settlement"
    }
    $result
}
$compareCases = @{}
foreach ($caseId in $compareIds) {
    $compareCases[$caseId] = Get-CompareOperating $caseId $rate
    [pscustomobject] @{
        ID = $caseId; Corrected = $compareCases[$caseId].Corrected
        Down100 = (Get-CompareOperating $caseId ($rate - $rateShock)).Corrected
        Up100 = (Get-CompareOperating $caseId ($rate + $rateShock)).Corrected
        NoNewBorrowing = (Get-CompareOperating $caseId $rate -NoBorrow).Corrected
        Freeze = (Get-CompareOperating $caseId $rate -Freeze).Corrected
    } | Format-List | Out-String
}
$compareBase = $weightedNew

function Move-YearEnd([decimal] $FiscalYear, [decimal] $PriorQ4, [decimal] $CurrentQ4) {
    $FiscalYear + $decemberShare * ($PriorQ4 - $CurrentQ4)
}

Assert-Near (Move-YearEnd 100 25 30) 98 'Known calendar rebase'
Assert-Near $compareBase (Add-Amounts @(
    foreach ($caseId in $compareIds) { $probabilities[$caseId] * $compareCases[$caseId].Corrected }
)) 'Corrected weighted equity value'

$msQ42028 = $marketScreener.AnnualRevenue[1] - (Add-Amounts $marketScreener.Q1ToQ3Revenue2028)
$msRevenue = [decimal[]] @(
    (Move-YearEnd $marketScreener.AnnualRevenue[0] $marketScreener.Q4Revenue[0] $marketScreener.Q4Revenue[1])
    (Move-YearEnd $marketScreener.AnnualRevenue[1] $marketScreener.Q4Revenue[1] $msQ42028)
)
$msNetIncome = Move-YearEnd $marketScreener.AnnualNetIncome[0] $marketScreener.Q4NetIncome[0] $marketScreener.Q4NetIncome[1]
$goingConcernWeight = Add-Amounts @($probabilities.A,$probabilities.B,$probabilities.C)

for ($yearIndex = 0; $yearIndex -lt 2; $yearIndex++) {
    $caseB = $compareCases.B.Rows[$yearIndex]
    $operatingRevenue = Add-Amounts @(foreach ($caseId in $compareIds) {
        $probabilities[$caseId] * $compareCases[$caseId].Rows[$yearIndex].Revenue
    })
    $operatingNet = Add-Amounts @(foreach ($caseId in $compareIds) {
        $probabilities[$caseId] * $compareCases[$caseId].Rows[$yearIndex].NetIncome
    })
    $fintelRevenue = Move-YearEnd $fintel.AnnualRevenue[$yearIndex] $fintel.Q4Revenue[$yearIndex] $fintel.Q4Revenue[$yearIndex + 1]
    $fintelEps = Move-YearEnd $fintel.AnnualEps[$yearIndex] $fintel.Q4Eps[$yearIndex] $fintel.Q4Eps[$yearIndex + 1]
    $fintelEquivalent = $fintelEps * $shares
    $bNetMargin = $caseB.NetIncome / $caseB.Revenue
    $fintelScale = ($fintelRevenue - $caseB.Revenue) * $bNetMargin
    $fintelGap = $fintelEquivalent - $caseB.NetIncome
    $displayMsNet = $null
    $displayMsEps = $null
    $msGap = $null
    $msRemainder = $null
    $msScale = ($msRevenue[$yearIndex] - $caseB.Revenue) * $bNetMargin
    if ($yearIndex -eq 0) {
        $displayMsNet = $msNetIncome
        $displayMsEps = $msNetIncome / $shares
        $msGap = $msNetIncome - $caseB.NetIncome
        $msRemainder = $msGap - $msScale
    }
    [pscustomobject] @{
        End = $caseB.End; BRevenue = $caseB.Revenue; BNetIncome = $caseB.NetIncome
        BEps = $caseB.NetIncome / $shares; BNetMargin = $bNetMargin
        GoingConcernWeight = $goingConcernWeight; ABCWeightedRevenue = $operatingRevenue
        ABCWeightedNetIncome = $operatingNet; ABCWeightedEps = $operatingNet / $shares
        ConditionalRevenue = $operatingRevenue / $goingConcernWeight
        ConditionalNetIncome = $operatingNet / $goingConcernWeight
        ConditionalEps = $operatingNet / ($goingConcernWeight * $shares)
        MarketScreenerRevenue = $msRevenue[$yearIndex]; MarketScreenerNetIncome = $displayMsNet
        MarketScreenerEps = $displayMsEps; MarketScreenerGap = $msGap
        MarketScreenerScale = $msScale; MarketScreenerBasisPlusMargin = $msRemainder
        UnexplainedFiscalEbtDifference = $marketScreener.AnnualEbit[$yearIndex] - $marketScreener.AnnualInterest[$yearIndex] - $marketScreener.AnnualEbt[$yearIndex]
        FintelRevenue = $fintelRevenue; FintelEarningsEquivalent = $fintelEquivalent; FintelEps = $fintelEps
        FintelGap = $fintelGap; FintelScale = $fintelScale; FintelBasisPlusMargin = $fintelGap - $fintelScale
    } | Format-List | Out-String
}

function Get-StandaloneDiagnostic(
    [string] $Id, [decimal] $DiscountRate, [int] $Years = 10, $OverrideGrowth,
    [switch] $FirmCash, [switch] $AllCash, [switch] $ExcludeExcessCash
) {
    $case = $compareCases[$Id]
    $drivers = $scenarios[$Id]
    $growth = $drivers.LongGrowth
    if ($null -ne $OverrideGrowth) { $growth = [decimal] $OverrideGrowth }
    $last = $case.Rows[$Years - 1]
    $matureTax = $drivers.Tax[$Years - 1] / 100
    $nopat = $last.Ebit * (1 + $growth) * (1 - $matureTax)
    # Hold the audited marginal return at its baseline level to isolate a change in discounting.
    $investment = $growth / $rate * $nopat
    $terminalCash = $nopat - $investment
    [decimal] $interestRoll = 0
    if (!$FirmCash) {
        $afterTaxCoupon = $drivers.Coupon[$Years - 1] / 100 * (1 - $matureTax)
        $draw = $financingShare * $investment
        $terminalCash += $draw - $last.Debt * $afterTaxCoupon - $last.Revenue * (1 + $growth) * $common.NciRate
        $interestRoll = $afterTaxCoupon * ($growth * $last.Debt - $draw) / ($DiscountRate * ($DiscountRate - $growth))
    }
    $permitAfterHorizon = $pocatelloAnnualFee * (1 - (Get-Factor $DiscountRate ($pocatelloPayments - $Years))) / $DiscountRate
    [decimal] $otherLegacyAfterHorizon = 0
    for ($p = $Years + 1; $p -le 10; $p++) {
        $i = $p - 1
        $legacyCash = $common.EnvironmentalCash[$i] * (1 - $pocatelloReserve / $opening.Environmental) +
            $drivers.Restructuring[$i] + $drivers.CortevaUse[$i]
        $otherLegacyAfterHorizon += $legacyCash * (Get-Factor $DiscountRate ($p - $Years))
    }
    $terminal = $terminalCash / ($DiscountRate - $growth) + $interestRoll - $permitAfterHorizon - $otherLegacyAfterHorizon
    $equity = $excessCash
    if ($AllCash) { $equity = $opening.Cash - $opening.OctoberDividend }
    if ($ExcludeExcessCash) { $equity = [decimal] 0 }
    if ($FirmCash) { $equity -= $openingDebtFace + $opening.Nci }
    foreach ($row in $case.Rows[0..($Years - 1)]) {
        $cash = $row.Owner
        if ($FirmCash) {
            $tax = $drivers.Tax[$row.P - 1] / 100
            $cash = $row.Ebit * (1 - $tax) - $row.CashUses
            if ($row.P -eq 1) { $cash += $common.SaleProceeds }
        }
        $equity += $cash * (Get-Factor $DiscountRate $row.P)
    }
    $equity += $terminal * (Get-Factor $DiscountRate $Years)
    [math]::Max([decimal] 0,$equity)
}

function Get-WeightedDiagnostic(
    [decimal] $DiscountRate, [int] $Years = 10, $OverrideGrowth, [decimal] $Denominator = $shares,
    [switch] $FirmCash, [switch] $AllCash, [switch] $ExcludeExcessCash
) {
    $standalone = Add-Amounts @(foreach ($caseId in @('A','B')) {
        $equity = Get-StandaloneDiagnostic $caseId $DiscountRate $Years $OverrideGrowth -FirmCash:$FirmCash -AllCash:$AllCash -ExcludeExcessCash:$ExcludeExcessCash
        $probabilities[$caseId] * $equity
    })
    # M&A and restructuring retain their audited cash payoffs and timing.
    ($standalone + $probabilities.C * $compareCases.C.Corrected * $shares) / $Denominator
}

Assert-Near (Get-WeightedDiagnostic $rate) $compareBase 'Unchanged bridge matches Refute'
$firmAtBase = Get-WeightedDiagnostic $rate -FirmCash
$firmAtVendorRate = Get-WeightedDiagnostic $fundamentalytics.FirmRate -FirmCash
$firmAtVendorGrowth = Get-WeightedDiagnostic $fundamentalytics.FirmRate $fundamentalytics.ExplicitPeriods $fundamentalytics.TerminalGrowth -FirmCash
$firmWithAllCash = Get-WeightedDiagnostic $fundamentalytics.FirmRate $fundamentalytics.ExplicitPeriods $fundamentalytics.TerminalGrowth -FirmCash -AllCash
$firmWithHistoricalShares = Get-WeightedDiagnostic $fundamentalytics.FirmRate $fundamentalytics.ExplicitPeriods $fundamentalytics.TerminalGrowth $fundamentalytics.HistoricalDilutedShares -FirmCash -AllCash
$swsHorizon = Get-WeightedDiagnostic $rate $simplyWallSt.ExplicitPeriods
$swsBasic = Get-WeightedDiagnostic $rate $simplyWallSt.ExplicitPeriods -Denominator $stockSharesFiled
$swsGrowth = Get-WeightedDiagnostic $rate $simplyWallSt.ExplicitPeriods $simplyWallSt.TerminalGrowth $stockSharesFiled
$swsDiscount = $simplyWallSt.RiskFree + $simplyWallSt.LeveredBeta * $simplyWallSt.EquityPremium
$swsRate = Get-WeightedDiagnostic $swsDiscount $simplyWallSt.ExplicitPeriods $simplyWallSt.TerminalGrowth $stockSharesFiled
$swsWithoutCash = Get-WeightedDiagnostic $swsDiscount $simplyWallSt.ExplicitPeriods $simplyWallSt.TerminalGrowth $stockSharesFiled -ExcludeExcessCash
$swsReportedEquity = $simplyWallSt.PublishedCashFlowPv + $simplyWallSt.PublishedTerminalPv
Assert-Near ([math]::Round($swsReportedEquity / $stockSharesFiled, 2)) $simplyWallSt.PublishedPerShare 'SWS published PV and filed basic shares'
$gaapTotalCfo = $ttm.ContinuingCfo + $ttm.DiscontinuedCfo
$gaapTotalFcf = $gaapTotalCfo - $ttm.Capex
$capProxy = $ttm.CfoLessCapex / ($shares * $gls.CapRate)
$capCeiling = $ttm.ContinuingCfo / ($shares * $gls.CapRate)
$dividendProxy = 4 * $gls.LastQuarterDividend * (1 + $gls.DividendGrowth) / ($gls.DividendRate - $gls.DividendGrowth)
$glsProxy = ($capProxy + $dividendProxy) / 2
Assert-Near ([math]::Round($dividendProxy,2)) $gls.PublishedDdmValue 'Published GLS dividend arithmetic'

[pscustomobject] @{
    Base = $compareBase; MorningstarFirmBasisDelta = $firmAtBase - $compareBase
    OpeningNetAssetsBefore = $oldOpeningNetAssets; OpeningNetAssetsAfter = $compareOpeningNetAssets
    OpeningCommonBefore = $oldOpeningCommon; OpeningCommonAfter = $compareOpeningCommon
    FundamentalyticsFirmBasis = $firmAtBase; FundamentalyticsRateDelta = $firmAtVendorRate - $firmAtBase
    FundamentalyticsAfterRate = $firmAtVendorRate; FundamentalyticsGrowthDelta = $firmAtVendorGrowth - $firmAtVendorRate
    FundamentalyticsAfterGrowth = $firmAtVendorGrowth; FundamentalyticsCashDelta = $firmWithAllCash - $firmAtVendorGrowth
    FundamentalyticsAfterCash = $firmWithAllCash; FundamentalyticsSharesDelta = $firmWithHistoricalShares - $firmWithAllCash
    FundamentalyticsAfterShares = $firmWithHistoricalShares
    SimplyWallStHorizonDelta = $swsHorizon - $compareBase; SimplyWallStBasicShareDelta = $swsBasic - $swsHorizon
    SimplyWallStGrowth = $simplyWallSt.TerminalGrowth; SimplyWallStGrowthDelta = $swsGrowth - $swsBasic
    SimplyWallStDiscount = $swsDiscount; SimplyWallStRateDelta = $swsRate - $swsGrowth
    SimplyWallStAfterRate = $swsRate; SimplyWallStExcessCashDelta = $swsWithoutCash - $swsRate
    SimplyWallStAfterExcessCash = $swsWithoutCash
    TotalCfo = $gaapTotalCfo; TotalCfoLessCapex = $gaapTotalFcf
    GlsCapProxy = $capProxy; GlsCapProxyDelta = $capProxy - $compareBase; GlsCapCeiling = $capCeiling
    GlsDividendProxy = $dividendProxy; GlsDividendProxyDelta = $dividendProxy - $compareBase
    GlsCombinedProxy = $glsProxy; GlsCombineStep = $glsProxy - $capProxy
    GlsCapQuotedCashRequired = $gls.PublishedCapValue * $shares * $gls.CapRate
} | Format-List | Out-String
