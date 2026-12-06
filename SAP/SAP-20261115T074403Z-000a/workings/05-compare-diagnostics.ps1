$ErrorActionPreference = 'Stop'

# SAP compare-stage calculations.
# EUR millions except ratios and EUR per ordinary share/ADR (1 ADR represents 1 ordinary share).
# Model inputs and outcome schedules are independently reconstructed in the refute script.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

''
'COMPARE-STAGE KNOWN DECIMAL TEST'
$knownCompare = [decimal]1 / [decimal]8
'1 / 8 = {0}' -f $knownCompare
if ($knownCompare -ne [decimal]0.125) { throw 'Compare decimal arithmetic test failed.' }

# Applied finding C1: O1 had FY2027 growth of 10.0% after a 10.6% FY2026 proxy,
# contradicting SAP's primary-source direction that 2027 total-revenue growth accelerates.
# Consensus is not used to choose the rate. 11.0% is the smallest rounded acceleration
# consistent with the company's directional statement.
$o1CorrectedOutcome = $outcomes[0].PSObject.Copy()
$o1CorrectedOutcome.FY27Growth = [decimal]0.11
$o1CorrectedModel = Build-Outcome $o1CorrectedOutcome $correctedDebt
Assert-Model $o1CorrectedModel
$o1CorrectedValue = Value-Outcome $o1CorrectedModel
$compareFinal = [ordered]@{}
foreach ($o in $outcomes) {
    if ($o.ID -eq 'O1') {
        $compareFinal[$o.ID] = [pscustomobject]@{Model=$o1CorrectedModel;Value=$o1CorrectedValue}
    } else {
        $compareFinal[$o.ID] = $final[$o.ID]
    }
}
$wCompare = [decimal]0
foreach ($o in $outcomes) { $wCompare += $o.Probability * $compareFinal[$o.ID].Value.PerShare }

''
'APPLIED C1 O1 FY2027 DIRECTIONAL CORRECTION'
'O1 FY2027 growth: 10.0% -> 11.0%'
'O1 value: {0:N6} -> {1:N6}; effect {2:N6}' -f $final.O1.Value.PerShare,$o1CorrectedValue.PerShare,($o1CorrectedValue.PerShare-$final.O1.Value.PerShare)
'Weighted value: {0:N6} -> {1:N6}; effect {2:N6}' -f $wFinal,$wCompare,($wCompare-$wFinal)
''
'CORRECTED O1 REPLACEMENT SCHEDULE'
'P End Revenue OpMargin NI DA Capex WC Other NetBorrow OwnerCash CloseIC CloseDebt'
foreach ($row in $o1CorrectedModel.Rows) {
    '{0,2} {1} {2,11:N3} {3,9:P4} {4,10:N3} {5,9:N3} {6,9:N3} {7,9:N3} {8,9:N3} {9,10:N3} {10,11:N3} {11,11:N3} {12,10:N3}' -f $row.P,$row.End,$row.Revenue,$row.OpMargin,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.NetBorrowing,$row.OwnerCash,$row.CloseIC,$row.CloseDebt
}
$o1ct = $o1CorrectedModel.Terminal
'Terminal Revenue={0:N3}; NI={1:N3}; DA={2:N3}; Capex={3:N3}; WC={4:N3}; Other={5:N3}; NetBorrow={6:N3}; OwnerCash={7:N3}; RI={8:P6}; g/RI={9:P6}' -f $o1ct.Revenue,$o1ct.NI,$o1ct.DA,$o1ct.Capex,$o1ct.WC,$o1ct.Other,$o1ct.NetBorrowing,$o1ct.OwnerCash,$o1ct.ReinvestmentRate,$o1ct.ImpliedReturn
'PV forecast={0:N3}; TV at P10={1:N3}; PV terminal={2:N3}; equity={3:N3}; per share={4:N6}' -f $o1CorrectedValue.PVForecast,$o1CorrectedValue.TV,$o1CorrectedValue.PVTerminal,$o1CorrectedValue.Equity,$o1CorrectedValue.PerShare

# External consensus inputs available at the valuation date.
# MarketScreener (retrieved 2026-11-15): projected income statement, EURm.
$msQ4Revenue2026 = [decimal]10764
$msFY2027Revenue = [decimal]45310
$msFY2028Revenue = [decimal]50880
$msQ4NetIncome2026 = [decimal]2180
$msFY2027NetIncome = [decimal]9488
$msFY2028NetIncome = [decimal]11185

# SAP-hosted Visible Alpha medians, update 2026-11-10, used as a revenue cross-check.
$sapFY2026Revenue = [decimal]40454
$sapFY2027Revenue = [decimal]45226
$sapFY2028Revenue = [decimal]50513
$sapFY2026NonIfrsBasicEps = [decimal]7.12
$sapFY2027NonIfrsBasicEps = [decimal]8.39
$sapFY2028NonIfrsBasicEps = [decimal]9.77

$p1Q4Fraction = [decimal]46 / [decimal]92
$p1FY2027Fraction = [decimal]319 / [decimal]365
$p2FY2027Fraction = [decimal]46 / [decimal]365
$p2FY2028Fraction = [decimal]320 / [decimal]366
$sapQ4Revenue2026 = $sapFY2026Revenue - [decimal]29703

$consensus = [ordered]@{
    P1 = [pscustomobject]@{
        Revenue = $sapQ4Revenue2026 * $p1Q4Fraction + $sapFY2027Revenue * $p1FY2027Fraction
        PublishedNI = $msQ4NetIncome2026 * $p1Q4Fraction + $msFY2027NetIncome * $p1FY2027Fraction
    }
    P2 = [pscustomobject]@{
        Revenue = $sapFY2027Revenue * $p2FY2027Fraction + $sapFY2028Revenue * $p2FY2028Fraction
        PublishedNI = $msFY2027NetIncome * $p2FY2027Fraction + $msFY2028NetIncome * $p2FY2028Fraction
    }
}
foreach ($key in $consensus.Keys) {
    # MarketScreener's historical 'net income' matches SAP profit after tax, including NCI.
    # Align it to the run's common-income basis with the run's 0.2%-of-revenue NCI assumption.
    $consensus[$key] | Add-Member -NotePropertyName NCIAdjustment -NotePropertyValue ($consensus[$key].Revenue * $nciRevenueRatio)
    $consensus[$key] | Add-Member -NotePropertyName NI -NotePropertyValue ($consensus[$key].PublishedNI - $consensus[$key].Revenue * $nciRevenueRatio)
    $consensus[$key] | Add-Member -NotePropertyName EPS -NotePropertyValue ($consensus[$key].NI / $shares)
}

function Get-ModelPeriodSummary {
    param([int]$Period)
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    foreach ($o in $outcomes) {
        $row = $compareFinal[$o.ID].Model.Rows[$Period - 1]
        $weightedRevenue += $o.Probability * $row.Revenue
        $weightedNI += $o.Probability * $row.NI
    }
    [pscustomobject]@{Revenue=$weightedRevenue;NI=$weightedNI;EPS=$weightedNI/$shares}
}

$weightedP1 = Get-ModelPeriodSummary 1
$weightedP2 = Get-ModelPeriodSummary 2
$o1P1 = $compareFinal.O1.Model.Rows[0]
$o1P2 = $compareFinal.O1.Model.Rows[1]

''
'CONSENSUS ALIGNMENT'
'Period Series Revenue NetIncome EPS'
foreach ($period in @('P1','P2')) {
    $c = $consensus[$period]
    $w = if ($period -eq 'P1') { $weightedP1 } else { $weightedP2 }
    $o = if ($period -eq 'P1') { $o1P1 } else { $o1P2 }
    '{0} Consensus-ext {1,12:N3} {2,12:N3} {3,9:N6}' -f $period,$c.Revenue,$c.NI,$c.EPS
    '{0} Weighted     {1,12:N3} {2,12:N3} {3,9:N6}' -f $period,$w.Revenue,$w.NI,$w.EPS
    '{0} O1           {1,12:N3} {2,12:N3} {3,9:N6}' -f $period,$o.Revenue,$o.NI,($o.NI/$shares)
}

# Split aligned consensus minus O1 net income into scale and residual margin.
# The NCI and share-count bases are already aligned before this split; future equity-security
# gains and their IFRS tax effects cannot be quantified from company guidance.
function Get-GapSplit {
    param([pscustomobject]$ConsensusRow,[pscustomobject]$ModelRow)
    $gap = $ConsensusRow.NI - $ModelRow.NI
    $scale = ($ConsensusRow.Revenue - $ModelRow.Revenue) * ($ModelRow.NI / $ModelRow.Revenue)
    $marginResidual = $gap - $scale
    [pscustomobject]@{Gap=$gap;Basis=[decimal]0;Scale=$scale;Margin=$marginResidual;Check=$scale+$marginResidual-$gap}
}
$gapP1 = Get-GapSplit $consensus.P1 $o1P1
$gapP2 = Get-GapSplit $consensus.P2 $o1P2

''
'NET-INCOME GAP SPLIT (ALIGNED CONSENSUS COMMON MINUS O1)'
'Period Gap ComputableBasis Scale MarginResidual Check NCIAlignmentBeforeGap'
'P1 {0,12:N3} {1,15:N3} {2,12:N3} {3,14:N3} {4,12:N9} {5,21:N3}' -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.Check,$consensus.P1.NCIAdjustment
'P2 {0,12:N3} {1,15:N3} {2,12:N3} {3,14:N3} {4,12:N9} {5,21:N3}' -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.Check,$consensus.P2.NCIAdjustment
if ([math]::Abs([double]$gapP1.Check) -gt 0.000000001 -or [math]::Abs([double]$gapP2.Check) -gt 0.000000001) { throw 'Gap split failed.' }

# C1 effect estimate: replace only periods 1-2 common net income with the external
# profit-after-tax forecast less each outcome's modeled NCI; hold every other cash-flow item fixed.
''
'C1 TWO-PERIOD NET-INCOME-ONLY EFFECT'
'ID EffectPerShare'
$c1Weighted = [decimal]0
foreach ($o in $outcomes) {
    $m = $compareFinal[$o.ID].Model
    $c1 = (($consensus.P1.NI - $m.Rows[0].NI) / (1 + $r) +
           ($consensus.P2.NI - $m.Rows[1].NI) / ((1 + $r) * (1 + $r))) / $shares
    $c1Weighted += $o.Probability * $c1
    '{0} {1,12:N6}' -f $o.ID,$c1
}
'Weighted {0:N6}' -f $c1Weighted

# FinanceCharts convention diagnostic: change only the discount rate from 9.56% to 7%.
$financeChartsRate = [decimal]0.07
''
'FINANCECHARTS RATE-ONLY BRIDGE'
'ID ValueAt9.56 ValueAt7 Effect'
$fcWeightedValue = [decimal]0
$fcWeightedEffect = [decimal]0
foreach ($o in $outcomes) {
    $at7 = Value-Outcome $compareFinal[$o.ID].Model $financeChartsRate
    $effect = $at7.PerShare - $compareFinal[$o.ID].Value.PerShare
    $fcWeightedValue += $o.Probability * $at7.PerShare
    $fcWeightedEffect += $o.Probability * $effect
    '{0} {1,12:N6} {2,12:N6} {3,12:N6}' -f $o.ID,$compareFinal[$o.ID].Value.PerShare,$at7.PerShare,$effect
}
'Weighted {0,12:N6} {1,12:N6} {2,12:N6}' -f $wCompare,$fcWeightedValue,$fcWeightedEffect

# Morningstar Stage III diagnostic: change only terminal RONIC to the run's r at
# year 10, leaving the explicit cash flows and FCFE financing convention unchanged.
# This is not a recreation of Morningstar's undisclosed SAP WACC or wide-moat Stage II fade.
function Value-WithTerminalReturnAtHurdle {
    param([pscustomobject]$Model)
    $t = $Model.Terminal
    $normalizedNetInvestment = $t.NOPAT * $Model.Outcome.G / $r
    $normalizedOther = $normalizedNetInvestment - $t.Capex + $t.DA - $t.WC
    $normalizedNetBorrowing = $Model.L * $normalizedNetInvestment
    $normalizedOwnerCash = $t.NI + $t.DA - $t.Capex - $t.WC - $normalizedOther + $normalizedNetBorrowing
    $factor = [decimal]1
    $pvForecast = [decimal]0
    foreach ($row in $Model.Rows) {
        $factor *= (1 + $r)
        $pvForecast += $row.OwnerCash / $factor
    }
    $tv = $normalizedOwnerCash / ($r - $Model.Outcome.G)
    $equity = $pvForecast + $tv / $factor + $excessAssets
    if ($equity -lt 0) { $equity = [decimal]0 }
    [pscustomobject]@{PerShare=$equity/$shares;OwnerCash=$normalizedOwnerCash;NetInvestment=$normalizedNetInvestment}
}

''
'MORNINGSTAR STAGE-III RONIC-ONLY BRIDGE'
'ID RunValue RONICequalsR Effect TerminalOwnerCash'
$msWeightedValue = [decimal]0
$msWeightedEffect = [decimal]0
foreach ($o in $outcomes) {
    $normalized = Value-WithTerminalReturnAtHurdle $compareFinal[$o.ID].Model
    $effect = $normalized.PerShare - $compareFinal[$o.ID].Value.PerShare
    $msWeightedValue += $o.Probability * $normalized.PerShare
    $msWeightedEffect += $o.Probability * $effect
    '{0} {1,12:N6} {2,12:N6} {3,12:N6} {4,18:N3}' -f $o.ID,$compareFinal[$o.ID].Value.PerShare,$normalized.PerShare,$effect,$normalized.OwnerCash
}
'Weighted {0,12:N6} {1,12:N6} {2,12:N6}' -f $wCompare,$msWeightedValue,$msWeightedEffect

''
'SAP-HOSTED REVENUE CROSS-CHECK VERSUS MARKETSCREENER'
'FY2026 difference = {0:N3}' -f ([decimal]40452 - $sapFY2026Revenue)
'FY2027 difference = {0:N3}' -f ($msFY2027Revenue - $sapFY2027Revenue)
'FY2028 difference = {0:N3}' -f ($msFY2028Revenue - $sapFY2028Revenue)
