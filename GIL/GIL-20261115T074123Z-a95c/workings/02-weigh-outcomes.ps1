Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Gildan Activewear (GIL) Stage 02 / Weigh calculation record.
# All monetary amounts are USD millions unless stated otherwise.
# Sourced anchors (inputs only; outcome bridge assumptions are labeled judgments below).
$guideRevenueLow = [decimal]5400
$guideRevenueHigh = [decimal]5500
$guideAdjustedEpsLow = [decimal]3.70
$guideAdjustedEpsHigh = [decimal]3.80
$q3DilutedShares = [decimal]185.223
$proForma2025Revenue = [decimal]6089
$ttmRevenue = [decimal]5293.560
$ttmDepreciationAmortization = [decimal]221.501
$q3GrossReceivables = [decimal]1023.380
$q3ReceivablesServicedUnderPurchaseAgreements = [decimal]875.900
$fullRunRateSynergy = [decimal]250
$postHaaAccountingDebt = [decimal]3480.813
$committedRevolver = [decimal]1600
$commercialPaperSupportedByRevolver = [decimal]390.593
$lettersOfCreditCommittedAgainstRevolver = [decimal]27.4

function Get-Percent([decimal]$Numerator, [decimal]$Denominator) {
    return ($Numerator / $Denominator) * [decimal]100
}

$guideRevenueMid = ($guideRevenueLow + $guideRevenueHigh) / [decimal]2
$guideAdjustedEpsMid = ($guideAdjustedEpsLow + $guideAdjustedEpsHigh) / [decimal]2
$impliedAdjustedNetIncome = $guideAdjustedEpsMid * $q3DilutedShares
$impliedAdjustedNetIncomeMargin = Get-Percent $impliedAdjustedNetIncome $guideRevenueMid
$ttmDaMargin = Get-Percent $ttmDepreciationAmortization $ttmRevenue
$proFormaBaseChange = (($guideRevenueMid / $proForma2025Revenue) - [decimal]1) * [decimal]100
$synergyAsPercentOfGuideRevenue = Get-Percent $fullRunRateSynergy $guideRevenueMid
$receivablesProgramShare = Get-Percent $q3ReceivablesServicedUnderPurchaseAgreements $q3GrossReceivables
$guideFcfLowMargin = Get-Percent ([decimal]700) $guideRevenueMid
$guideFcfHighMargin = Get-Percent ([decimal]750) $guideRevenueMid
$postHaaDebtToGuideRevenue = Get-Percent $postHaaAccountingDebt $guideRevenueMid
$estimatedAvailableRevolverAtQ3 = $committedRevolver - $commercialPaperSupportedByRevolver - $lettersOfCreditCommittedAgainstRevolver

# Owner cash margin = normalized common net-income margin + D&A margin - capex margin
#                     - working-capital investment margin - other reinvestment margin
#                     + net-borrowing margin.
# These are central sizing judgments for the later model, not forecasts or sourced facts.
$bridges = @(
    [pscustomobject]@{ ID='O1'; Phase='2027 deleveraging'; NI=[decimal]13.0; DA=[decimal]4.0; Capex=[decimal]4.0; WC=[decimal]1.0; Other=[decimal]1.0; NetBorrowing=[decimal]-3.0 },
    [pscustomobject]@{ ID='O1'; Phase='normalized'; NI=[decimal]14.0; DA=[decimal]4.0; Capex=[decimal]4.0; WC=[decimal]1.0; Other=[decimal]0.5; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O2'; Phase='2027 deleveraging'; NI=[decimal]11.0; DA=[decimal]4.0; Capex=[decimal]3.5; WC=[decimal]0.5; Other=[decimal]0.5; NetBorrowing=[decimal]-1.0 },
    [pscustomobject]@{ ID='O2'; Phase='normalized'; NI=[decimal]11.0; DA=[decimal]4.0; Capex=[decimal]3.5; WC=[decimal]0.5; Other=[decimal]0.5; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O3'; Phase='normalized lower base'; NI=[decimal]7.0; DA=[decimal]4.0; Capex=[decimal]3.0; WC=[decimal]0.0; Other=[decimal]1.0; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O4'; Phase='repair years'; NI=[decimal]2.0; DA=[decimal]4.0; Capex=[decimal]3.0; WC=[decimal]1.5; Other=[decimal]2.0; NetBorrowing=[decimal]1.5 },
    [pscustomobject]@{ ID='O4'; Phase='post-repair'; NI=[decimal]6.0; DA=[decimal]4.0; Capex=[decimal]3.5; WC=[decimal]0.5; Other=[decimal]1.0; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O5'; Phase='remediation years'; NI=[decimal]-2.0; DA=[decimal]4.0; Capex=[decimal]2.5; WC=[decimal]4.0; Other=[decimal]2.0; NetBorrowing=[decimal]2.0 },
    [pscustomobject]@{ ID='O5'; Phase='post-remediation'; NI=[decimal]5.0; DA=[decimal]4.0; Capex=[decimal]3.0; WC=[decimal]0.5; Other=[decimal]1.0; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O6'; Phase='distress illustration'; NI=[decimal]-8.0; DA=[decimal]4.0; Capex=[decimal]1.5; WC=[decimal]4.0; Other=[decimal]4.0; NetBorrowing=[decimal]0.0 }
)

$bridgeOutput = foreach ($b in $bridges) {
    $preBorrowing = $b.NI + $b.DA - $b.Capex - $b.WC - $b.Other
    $ownerCash = $preBorrowing + $b.NetBorrowing
    [pscustomobject]@{
        ID = $b.ID
        Phase = $b.Phase
        NetIncomePct = $b.NI
        DandAPct = $b.DA
        CapexPct = $b.Capex
        WorkingCapitalInvestmentPct = $b.WC
        OtherReinvestmentPct = $b.Other
        PreNetBorrowingOwnerCashPct = $preBorrowing
        NetBorrowingPct = $b.NetBorrowing
        EquityOwnerCashPct = $ownerCash
    }
}

$probabilities = @(
    [pscustomobject]@{ ID='O1'; Name='Platform conversion'; Probability=[decimal]0.22 },
    [pscustomobject]@{ ID='O2'; Name='Cost-led plateau'; Probability=[decimal]0.39 },
    [pscustomobject]@{ ID='O3'; Name='Channel contraction'; Probability=[decimal]0.18 },
    [pscustomobject]@{ ID='O4'; Name='Integration fracture'; Probability=[decimal]0.11 },
    [pscustomobject]@{ ID='O5'; Name='Control remediation'; Probability=[decimal]0.07 },
    [pscustomobject]@{ ID='O6'; Name='Creditor restructuring'; Probability=[decimal]0.03 }
)
$probabilitySum = [decimal]0
foreach ($p in $probabilities) { $probabilitySum += $p.Probability }
if ($probabilitySum -ne [decimal]1) {
    throw "Outcome probabilities do not sum exactly to 1. Sum=$probabilitySum"
}

'SOURCED / DERIVED ANCHORS'
[pscustomobject]@{
    GuideRevenueMid = $guideRevenueMid
    ImpliedAdjustedNetIncome = $impliedAdjustedNetIncome
    ImpliedAdjustedNetIncomeMarginPct = [math]::Round($impliedAdjustedNetIncomeMargin, 4)
    TtmDaMarginPct = [math]::Round($ttmDaMargin, 4)
    GuideMidVsProForma2025RevenuePct = [math]::Round($proFormaBaseChange, 4)
    FullSynergyAsPctOfGuideRevenue = [math]::Round($synergyAsPercentOfGuideRevenue, 4)
    ReceivablesProgramsAsPctOfGrossReceivables = [math]::Round($receivablesProgramShare, 4)
    GuideFcfMarginRangePct = ('{0:N4} to {1:N4}' -f $guideFcfLowMargin, $guideFcfHighMargin)
    PostHaaAccountingDebt = $postHaaAccountingDebt
    PostHaaDebtAsPctOfGuideRevenue = [math]::Round($postHaaDebtToGuideRevenue, 4)
    CommittedRevolver = $committedRevolver
    EstimatedAvailableRevolverAtQ3 = $estimatedAvailableRevolverAtQ3
} | Format-List

'OWNER-CASH BRIDGES (PERCENT OF REVENUE; JUDGMENTS)'
'ID|Phase|NI|D&A|Capex|WC investment|Other reinvestment|Pre-net-borrowing owner cash|Net borrowing|Equity owner cash'
foreach ($b in $bridgeOutput) {
    '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}' -f $b.ID, $b.Phase, $b.NetIncomePct, $b.DandAPct, $b.CapexPct, $b.WorkingCapitalInvestmentPct, $b.OtherReinvestmentPct, $b.PreNetBorrowingOwnerCashPct, $b.NetBorrowingPct, $b.EquityOwnerCashPct
}

'OUTCOME PROBABILITIES'
$probabilities | Format-Table -AutoSize
"Probability sum: $probabilitySum"
