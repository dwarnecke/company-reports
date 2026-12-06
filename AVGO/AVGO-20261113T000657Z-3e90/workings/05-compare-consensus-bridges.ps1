# Broadcom (AVGO) compare-stage calculations.
# Units: USD millions except per-share amounts, shares (millions), and ratios.
# Valuation date: 2026-11-12. Consensus inputs are stated at the top and are
# linearly time-rebased from fiscal years ending October 31 to the model's
# rolling periods ending November 12. They remain Street/non-GAAP figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Required decimal arithmetic check.
[decimal]$CompareKnownBeforeLoad = [decimal]9 / [decimal]4
if ($CompareKnownBeforeLoad -ne [decimal]'2.25') { throw 'Decimal arithmetic check failed.' }

# Refute-corrected model state is loaded only for its stated driver arrays,
# independently audited schedules, and equity present values.
$null = . "$PSScriptRoot\04-refute-audit.ps1"
[decimal]$CompareShares = $CorrectedShares
[decimal]$CompareKnown = [decimal]9 / [decimal]4
if ($CompareKnown -ne [decimal]'2.25') { throw 'Post-load decimal arithmetic check failed.' }

# Fresh consensus as of 2026-11-12. Source: Tenet Investing full consensus
# table (Intrinio / Financial Modeling Prep aggregation). EPS is Street basis.
$Consensus = [ordered]@{
    FY27 = [pscustomobject]@{ Revenue=[decimal]'174300'; EPS=[decimal]'19.32'; RevenueAnalysts=36; EPSAnalysts=28 }
    FY28 = [pscustomobject]@{ Revenue=[decimal]'281900'; EPS=[decimal]'30.66'; RevenueAnalysts=39; EPSAnalysts=17 }
    FY29 = [pscustomobject]@{ Revenue=[decimal]'416500'; EPS=[decimal]'47.33'; RevenueAnalysts=5;  EPSAnalysts=3  }
}

function F([decimal]$Value, [int]$Digits = 6) {
    return $Value.ToString("F$Digits", [Globalization.CultureInfo]::InvariantCulture)
}

function Rebase-Annual([decimal]$First, [decimal]$Second, [datetime]$PeriodStart,
                       [datetime]$FiscalBoundary, [datetime]$PeriodEnd) {
    [decimal]$firstDays = ($FiscalBoundary - $PeriodStart).Days
    [decimal]$secondDays = ($PeriodEnd - $FiscalBoundary).Days
    [decimal]$totalDays = ($PeriodEnd - $PeriodStart).Days
    if (($firstDays + $secondDays) -ne $totalDays) { throw 'Day rebase failed.' }
    return [pscustomobject]@{
        Value=(($First * $firstDays) + ($Second * $secondDays)) / $totalDays
        FirstDays=$firstDays; SecondDays=$secondDays; TotalDays=$totalDays
    }
}

$P1Start = [datetime]'2026-11-12'
$P1End = [datetime]'2027-11-12'
$P2End = [datetime]'2028-11-12'
$FY28Start = [datetime]'2027-11-01'
$FY29Start = [datetime]'2028-11-01'

$P1ConsensusRevenue = Rebase-Annual $Consensus.FY27.Revenue $Consensus.FY28.Revenue $P1Start $FY28Start $P1End
$P1ConsensusEPS = Rebase-Annual $Consensus.FY27.EPS $Consensus.FY28.EPS $P1Start $FY28Start $P1End
$P2ConsensusRevenue = Rebase-Annual $Consensus.FY28.Revenue $Consensus.FY29.Revenue $P1End $FY29Start $P2End
$P2ConsensusEPS = Rebase-Annual $Consensus.FY28.EPS $Consensus.FY29.EPS $P1End $FY29Start $P2End
[decimal]$P1ConsensusNI = $P1ConsensusEPS.Value * $CompareShares
[decimal]$P2ConsensusNI = $P2ConsensusEPS.Value * $CompareShares

# Model period-one and period-two series. O5 has a pre-workout P1 receipt and
# no going-concern P2 schedule; its unconditional P2 revenue and net-income
# contribution is therefore set to zero as a model-consistent diagnostic.
$Probabilities = [ordered]@{ O1=[decimal]'0.30'; O2=[decimal]'0.36'; O3=[decimal]'0.21'; O4=[decimal]'0.10'; O5=[decimal]'0.03' }
[decimal]$O5RevenueP1 = [decimal]'90000'
[decimal]$O5NIP1 = [decimal]'-23347.71'

[decimal]$WeightedRevenueP1 = $Probabilities.O5 * $O5RevenueP1
[decimal]$WeightedNIP1 = $Probabilities.O5 * $O5NIP1
[decimal]$WeightedRevenueP2 = 0
[decimal]$WeightedNIP2 = 0
foreach ($id in @('O1','O2','O3','O4')) {
    $WeightedRevenueP1 += $Probabilities[$id] * $AuditResults[$id].Base.Schedule.Rows[0].Revenue
    $WeightedNIP1 += $Probabilities[$id] * $AuditResults[$id].Base.Schedule.Rows[0].NetIncome
    $WeightedRevenueP2 += $Probabilities[$id] * $AuditResults[$id].Base.Schedule.Rows[1].Revenue
    $WeightedNIP2 += $Probabilities[$id] * $AuditResults[$id].Base.Schedule.Rows[1].NetIncome
}
[decimal]$WeightedEPSP1 = $WeightedNIP1 / $CompareShares
[decimal]$WeightedEPSP2 = $WeightedNIP2 / $CompareShares

[decimal]$O2RevenueP1 = $AuditResults.O2.Base.Schedule.Rows[0].Revenue
[decimal]$O2NIP1 = $AuditResults.O2.Base.Schedule.Rows[0].NetIncome
[decimal]$O2EPSP1 = $O2NIP1 / $CompareShares
[decimal]$O2RevenueP2 = $AuditResults.O2.Base.Schedule.Rows[1].Revenue
[decimal]$O2NIP2 = $AuditResults.O2.Base.Schedule.Rows[1].NetIncome
[decimal]$O2EPSP2 = $O2NIP2 / $CompareShares

# Gap split against O2. Share-count basis is exactly zero after rebasing all
# EPS to CompareShares. Other Street-to-GAAP adjustments are not forecast by
# Broadcom or the aggregators, so the residual is explicitly a combined
# margin-and-unquantified-basis amount, not a pure operating-margin estimate.
[decimal]$GapP1 = $P1ConsensusNI - $O2NIP1
[decimal]$ScaleP1 = ($P1ConsensusRevenue.Value - $O2RevenueP1) * ($O2NIP1 / $O2RevenueP1)
[decimal]$BasisP1 = 0
[decimal]$MarginResidualP1 = $GapP1 - $BasisP1 - $ScaleP1
[decimal]$GapP2 = $P2ConsensusNI - $O2NIP2
[decimal]$ScaleP2 = ($P2ConsensusRevenue.Value - $O2RevenueP2) * ($O2NIP2 / $O2RevenueP2)
[decimal]$BasisP2 = 0
[decimal]$MarginResidualP2 = $GapP2 - $BasisP2 - $ScaleP2
if (($BasisP1 + $ScaleP1 + $MarginResidualP1) -ne $GapP1) { throw 'P1 gap does not add.' }
if (($BasisP2 + $ScaleP2 + $MarginResidualP2) -ne $GapP2) { throw 'P2 gap does not add.' }

# Refute-corrected outcome values and weighted value.
$CorrectedValues = [ordered]@{}
[decimal]$WeightedCorrected = 0
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$v = $AuditResults[$id].Base.EquityPV / $CompareShares
    $CorrectedValues[$id] = $v
    $WeightedCorrected += $Probabilities[$id] * $v
}
$CorrectedValues.O5 = [decimal]0

function Rate-Bridge([decimal]$Rate) {
    $values = [ordered]@{}
    [decimal]$weighted = 0
    foreach ($id in @('O1','O2','O3','O4')) {
        $result = Audit-Value $Outcomes[$id] $Rate $false $false $false
        [decimal]$v = $result.EquityPV / $CompareShares
        $values[$id] = $v
        $weighted += $Probabilities[$id] * $v
    }
    $values.O5 = [decimal]0
    return [pscustomobject]@{ Rate=$Rate; Values=$values; Weighted=$weighted; Effect=($weighted-$WeightedCorrected) }
}

$Rate1000 = Rate-Bridge ([decimal]'0.1000')
$Rate1100 = Rate-Bridge ([decimal]'0.1100')
$Rate1140 = Rate-Bridge ([decimal]'0.1140')

function Share-Bridge([decimal]$OutsideShares) {
    $values = [ordered]@{}
    [decimal]$weighted = 0
    foreach ($id in @('O1','O2','O3','O4')) {
        [decimal]$v = $AuditResults[$id].Base.EquityPV / $OutsideShares
        $values[$id] = $v
        $weighted += $Probabilities[$id] * $v
    }
    $values.O5 = [decimal]0
    return [pscustomobject]@{ Shares=$OutsideShares; Values=$values; Weighted=$weighted; Effect=($weighted-$WeightedCorrected) }
}
$EquityNoteShares = Share-Bridge ([decimal]'4853')
$MCHShares = Share-Bridge ([decimal]'4964')

# Anthropic's November 10 prospectus states that Broadcom conditionally agreed
# to purchase approximately $1.0bn of Class N shares upon IPO completion. At
# transaction cost this is a one-for-one exchange of an excess-cash asset for a
# separately valued investment asset; both legs are shown to prevent counting
# it as either free value or a permanent operating outflow.
[decimal]$AnthropicInvestment = [decimal]'1000'
[decimal]$AnthropicCashLegPerShare = -$AnthropicInvestment / $CompareShares
[decimal]$AnthropicAssetLegPerShare = $AnthropicInvestment / $CompareShares
[decimal]$AnthropicNetAtCostPerShare = $AnthropicCashLegPerShare + $AnthropicAssetLegPerShare

# Naive adoption diagnostics for non-applied discrepancies.
# (1) Replace only O2 P1/P2 revenue with the re-based consensus revenue by
# increasing/decreasing AI revenue; every other O2 driver remains unchanged.
[decimal]$SavedO2AI1 = $Outcomes.O2.AI[0]
[decimal]$SavedO2AI2 = $Outcomes.O2.AI[1]
$Outcomes.O2.AI[0] = $P1ConsensusRevenue.Value - $Outcomes.O2.NonAI[0] - $Outcomes.O2.Software[0]
$Outcomes.O2.AI[1] = $P2ConsensusRevenue.Value - $Outcomes.O2.NonAI[1] - $Outcomes.O2.Software[1]
$ConsensusRevenueO2 = Audit-Value $Outcomes.O2 $R $false $false $false
[decimal]$ConsensusRevenueO2Value = $ConsensusRevenueO2.EquityPV / $CompareShares
[decimal]$ConsensusRevenueO2Effect = $ConsensusRevenueO2Value - $CorrectedValues.O2
[decimal]$ConsensusRevenueWeightedEffect = $Probabilities.O2 * $ConsensusRevenueO2Effect
$Outcomes.O2.AI[0] = $SavedO2AI1
$Outcomes.O2.AI[1] = $SavedO2AI2

# (2) Beating The Bull's $3.03/share bear-case support deduction, if naively
# added only to O4 despite the model already carrying impairment cash costs.
[decimal]$OutsideSupportDeductionO4 = [decimal]'-3.03'
[decimal]$OutsideSupportWeightedEffect = $Probabilities.O4 * $OutsideSupportDeductionO4

"KNOWN|9/4=$(F $CompareKnown 2)"
"REBASE|P1|firstDays=$($P1ConsensusRevenue.FirstDays)|secondDays=$($P1ConsensusRevenue.SecondDays)|totalDays=$($P1ConsensusRevenue.TotalDays)"
"REBASE|P2|firstDays=$($P2ConsensusRevenue.FirstDays)|secondDays=$($P2ConsensusRevenue.SecondDays)|totalDays=$($P2ConsensusRevenue.TotalDays)"
"CONSENSUS|Period|Series|Revenue|NetIncome|EPS"
"CONSENSUS|P1|ConsensusAdjusted|$(F $P1ConsensusRevenue.Value)|$(F $P1ConsensusNI)|$(F $P1ConsensusEPS.Value)"
"CONSENSUS|P1|WeightedModel|$(F $WeightedRevenueP1)|$(F $WeightedNIP1)|$(F $WeightedEPSP1)"
"CONSENSUS|P1|O2|$(F $O2RevenueP1)|$(F $O2NIP1)|$(F $O2EPSP1)"
"CONSENSUS|P2|ConsensusAdjusted|$(F $P2ConsensusRevenue.Value)|$(F $P2ConsensusNI)|$(F $P2ConsensusEPS.Value)"
"CONSENSUS|P2|WeightedModel|$(F $WeightedRevenueP2)|$(F $WeightedNIP2)|$(F $WeightedEPSP2)"
"CONSENSUS|P2|O2|$(F $O2RevenueP2)|$(F $O2NIP2)|$(F $O2EPSP2)"
"GAP|Period|Gap|BasisMeasured|Scale|MarginAndUnquantifiedBasisResidual|Check"
"GAP|P1|$(F $GapP1)|$(F $BasisP1)|$(F $ScaleP1)|$(F $MarginResidualP1)|$(F ($BasisP1+$ScaleP1+$MarginResidualP1))"
"GAP|P2|$(F $GapP2)|$(F $BasisP2)|$(F $ScaleP2)|$(F $MarginResidualP2)|$(F ($BasisP2+$ScaleP2+$MarginResidualP2))"
"VALUE|weightedCorrected=$(F $WeightedCorrected)"
foreach ($id in $CorrectedValues.Keys) { "VALUE|$id|$(F $CorrectedValues[$id])" }
foreach ($bridge in @($Rate1000,$Rate1100,$Rate1140)) {
    "RATEBRIDGE|rate=$(F $bridge.Rate 4)|weighted=$(F $bridge.Weighted)|effect=$(F $bridge.Effect)"
    foreach ($id in $bridge.Values.Keys) { "RATEBRIDGEOUTCOME|rate=$(F $bridge.Rate 4)|$id|value=$(F $bridge.Values[$id])|effect=$(F ($bridge.Values[$id]-$CorrectedValues[$id]))" }
}
foreach ($bridge in @($EquityNoteShares,$MCHShares)) {
    "SHAREBRIDGE|shares=$(F $bridge.Shares 3)|weighted=$(F $bridge.Weighted)|effect=$(F $bridge.Effect)"
    foreach ($id in $bridge.Values.Keys) { "SHAREBRIDGEOUTCOME|shares=$(F $bridge.Shares 3)|$id|value=$(F $bridge.Values[$id])|effect=$(F ($bridge.Values[$id]-$CorrectedValues[$id]))" }
}
"DIAGNOSTIC|ConsensusRevenueO2|value=$(F $ConsensusRevenueO2Value)|O2effect=$(F $ConsensusRevenueO2Effect)|weightedEffect=$(F $ConsensusRevenueWeightedEffect)"
"DIAGNOSTIC|OutsideSupportDeduction|O4effect=$(F $OutsideSupportDeductionO4)|weightedEffect=$(F $OutsideSupportWeightedEffect)"
"ANTHROPICINVESTMENT|cashLeg=$(F $AnthropicCashLegPerShare)|assetLeg=$(F $AnthropicAssetLegPerShare)|netAtCost=$(F $AnthropicNetAtCostPerShare)"
