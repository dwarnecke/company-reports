# INTU Stage 5 comparison calculations.
# USD millions except EPS and per-share values. The corrected Stage 4 model is
# reused so that outside comparisons are made against the post-refute schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ((([decimal]2 + [decimal]3) * [decimal]4 / [decimal]2) -ne 10) { throw 'Decimal test failed' }
"Known decimal test=$((([decimal]2 + [decimal]3) * [decimal]4 / [decimal]2))"

# Outside forecast inputs: QDD Research consensus table retrieved 2026-11-09.
# Revenue is USD millions. EPS is normalized/adjusted, as demonstrated by the
# source's FY2026 actual EPS of $24.27 rather than GAAP EPS of $16.46.
$ConsensusFiscal = [ordered]@{
    FY27 = @{ Revenue = [decimal]23430; EPS = [decimal]23.70 }
    FY28 = @{ Revenue = [decimal]25557; EPS = [decimal]27.10 }
    FY29 = @{ Revenue = [decimal]28004; EPS = [decimal]30.59 }
}

# Primary-source basis inputs. FY27 is Intuit's stated non-GAAP-to-GAAP EPS
# adjustment. FY28/FY29 are the 10-K's acquired-intangible amortization schedule,
# tax-effected at Intuit's 24% long-run non-GAAP tax rate.
[decimal]$FY27AdjustedEPSBasis = 2.76
[decimal]$FY28AcquiredAmortization = 613
[decimal]$FY29AcquiredAmortization = 593

# Outside valuation-method inputs: KJ Equity Research, 2026-09-12.
[decimal]$OutsideWACC = 0.0885
[decimal]$OutsideTerminalGrowth = 0.025
[decimal]$OutsideShares = 283
[decimal]$OutsideNetCash = 205

# Dot-source the independent Stage 4 model. Its printed checks are suppressed,
# but its explicit inputs, RunCase function, corrected schedules, and variables
# remain in this script's scope.
$null = . .\04-refute-recompute.ps1

function Rebase-Fiscal([decimal]$First, [decimal]$Second, [decimal]$ReplacementFraction) {
    $First * (1 - $ReplacementFraction) + $Second * $ReplacementFraction
}

function Value-AtRate($Model, $Case, [decimal]$Rate) {
    [decimal]$pv = 0
    [decimal]$factor = 1
    foreach ($row in $Model.Rows) {
        $factor *= 1 + $Rate
        $pv += $row.Owner / $factor
    }
    [decimal]$tv = $Model.TerminalCore / ($Rate - $Case.G) + $AfterTaxOperatingCashIncome / $Rate
    ($pv + $tv / (Power (1 + $Rate) 10) + $CorrectedExcess) / $Shares
}

function Value-AtTerminalGrowth($Model, $Case, [decimal]$Growth) {
    [decimal]$pv = 0
    [decimal]$factor = 1
    foreach ($row in $Model.Rows) {
        $factor *= 1 + $R
        $pv += $row.Owner / $factor
    }
    $last = $Model.Rows[9]
    [decimal]$termRevenue = $last.Revenue * (1 + $Growth)
    [decimal]$termNI = ($termRevenue * $Case.OM[9] - $last.Debt * $InterestRates[9]) * (1 - $TaxRate)
    [decimal]$termDA = $termRevenue * $Case.DA[9]
    [decimal]$termCapex = $termRevenue * $Case.CX[9]
    [decimal]$termWC = $termRevenue * $Case.WC[9]
    [decimal]$termOther = $termRevenue * $Case.OI[9]
    [decimal]$termNetInvestment = $termCapex - $termDA + $termWC + $termOther
    [decimal]$termBorrowing = $CorrectedL * $termNetInvestment
    [decimal]$termCore = $termNI + $termDA - $termCapex - $termWC - $termOther + $termBorrowing
    [decimal]$tv = $termCore / ($R - $Growth) + $AfterTaxOperatingCashIncome / $R
    ($pv + $tv / (Power (1 + $R) 10) + $CorrectedExcess) / $Shares
}

function Value-AtFiveYearHorizon($Model, $Case) {
    [decimal]$pv = 0
    [decimal]$factor = 1
    for ($i = 0; $i -lt 5; $i++) {
        $factor *= 1 + $R
        $pv += $Model.Rows[$i].Owner / $factor
    }
    $last = $Model.Rows[4]
    [decimal]$termRevenue = $last.Revenue * (1 + $Case.G)
    [decimal]$termNI = ($termRevenue * $Case.OM[4] - $last.Debt * $InterestRates[9]) * (1 - $TaxRate)
    [decimal]$termDA = $termRevenue * $Case.DA[4]
    [decimal]$termCapex = $termRevenue * $Case.CX[4]
    [decimal]$termWC = $termRevenue * $Case.WC[4]
    [decimal]$termOther = $termRevenue * $Case.OI[4]
    [decimal]$termNetInvestment = $termCapex - $termDA + $termWC + $termOther
    [decimal]$termBorrowing = $CorrectedL * $termNetInvestment
    [decimal]$termCore = $termNI + $termDA - $termCapex - $termWC - $termOther + $termBorrowing
    [decimal]$tv = $termCore / ($R - $Case.G) + $AfterTaxOperatingCashIncome / $R
    ($pv + $tv / (Power (1 + $R) 5) + $CorrectedExcess) / $Shares
}

# Corrected model period 1 and 2 values, including the distress path.
[decimal]$D1Revenue = $FY27RevenueMid * (1 + $ElapsedShare * ([decimal]-0.10))
[decimal]$D1NI = ($D1Revenue * [decimal]0.27 - $OpeningCorporateDebt * [decimal]0.0466) * (1 - $TaxRate) + $AfterTaxOperatingCashIncome
[decimal]$D2Revenue = $D1Revenue * [decimal]0.70
[decimal]$D2NI = $D2Revenue * ([decimal]-0.15) - $OpeningCorporateDebt * [decimal]0.070

$ModelPeriods = [ordered]@{}
foreach ($p in 1..2) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    foreach ($id in @('A','C','M','E')) {
        $weightedRevenue += $Cases[$id].P * $Corrected[$id].Rows[$p - 1].Revenue
        $weightedNI += $Cases[$id].P * $Corrected[$id].Rows[$p - 1].NI
    }
    if ($p -eq 1) {
        $weightedRevenue += [decimal]0.005 * $D1Revenue
        $weightedNI += [decimal]0.005 * $D1NI
    } else {
        $weightedRevenue += [decimal]0.005 * $D2Revenue
        $weightedNI += [decimal]0.005 * $D2NI
    }
    $ModelPeriods["P$p"] = @{
        WeightedRevenue = $weightedRevenue
        WeightedNI = $weightedNI
        CRevenue = $Corrected.C.Rows[$p - 1].Revenue
        CNI = $Corrected.C.Rows[$p - 1].NI
    }
}

[decimal]$P1ConsensusRevenue = Rebase-Fiscal $ConsensusFiscal.FY27.Revenue $ConsensusFiscal.FY28.Revenue $ElapsedShare
[decimal]$P2ConsensusRevenue = Rebase-Fiscal $ConsensusFiscal.FY28.Revenue $ConsensusFiscal.FY29.Revenue $ElapsedShare
[decimal]$P1ConsensusEPS = Rebase-Fiscal $ConsensusFiscal.FY27.EPS $ConsensusFiscal.FY28.EPS $ElapsedShare
[decimal]$P2ConsensusEPS = Rebase-Fiscal $ConsensusFiscal.FY28.EPS $ConsensusFiscal.FY29.EPS $ElapsedShare
[decimal]$P1ConsensusNI = $P1ConsensusEPS * $Shares
[decimal]$P2ConsensusNI = $P2ConsensusEPS * $Shares

[decimal]$FY27BasisNI = $FY27AdjustedEPSBasis * $Shares
[decimal]$FY28BasisNI = $FY28AcquiredAmortization * (1 - $TaxRate)
[decimal]$FY29BasisNI = $FY29AcquiredAmortization * (1 - $TaxRate)
[decimal]$P1Basis = Rebase-Fiscal $FY27BasisNI $FY28BasisNI $ElapsedShare
[decimal]$P2Basis = Rebase-Fiscal $FY28BasisNI $FY29BasisNI $ElapsedShare

$Gaps = [ordered]@{}
foreach ($p in 1..2) {
    [decimal]$consensusRevenue = if ($p -eq 1) { $P1ConsensusRevenue } else { $P2ConsensusRevenue }
    [decimal]$consensusNI = if ($p -eq 1) { $P1ConsensusNI } else { $P2ConsensusNI }
    [decimal]$basis = if ($p -eq 1) { $P1Basis } else { $P2Basis }
    [decimal]$gap = $consensusNI - $ModelPeriods["P$p"].CNI
    [decimal]$cNetMargin = $ModelPeriods["P$p"].CNI / $ModelPeriods["P$p"].CRevenue
    [decimal]$scale = ($consensusRevenue - $ModelPeriods["P$p"].CRevenue) * $cNetMargin
    [decimal]$margin = $gap - $basis - $scale
    $Gaps["P$p"] = @{ Gap = $gap; Basis = $basis; Scale = $scale; Margin = $margin; CNetMargin = $cNetMargin }
    if (($basis + $scale + $margin) -ne $gap) { throw "Gap bridge failed for P$p" }
}

# One-convention-at-a-time diagnostics toward the outside DCF method.
$Bridge = [ordered]@{}
foreach ($label in @('WACC','TerminalGrowth','FiveYearHorizon','Shares','NetCash')) { $Bridge[$label] = [decimal]0 }
foreach ($id in @('A','C','M','E')) {
    [decimal]$p = $Cases[$id].P
    $Bridge.WACC += $p * ((Value-AtRate $Corrected[$id] $Cases[$id] $OutsideWACC) - $Corrected[$id].Value)
    $Bridge.TerminalGrowth += $p * ((Value-AtTerminalGrowth $Corrected[$id] $Cases[$id] $OutsideTerminalGrowth) - $Corrected[$id].Value)
    $Bridge.FiveYearHorizon += $p * ((Value-AtFiveYearHorizon $Corrected[$id] $Cases[$id]) - $Corrected[$id].Value)
    $Bridge.Shares += $p * (($Corrected[$id].Value * $Shares / $OutsideShares) - $Corrected[$id].Value)
    $Bridge.NetCash += $p * (($OutsideNetCash - $CorrectedExcess) / $Shares)
}

[decimal]$BaseWeighted = 0
foreach ($id in @('A','C','M','E')) { $BaseWeighted += $Cases[$id].P * $Corrected[$id].Value }

"Inputs: replacement_fraction=$ElapsedShare shares=$Shares r=$R base_weighted=$BaseWeighted"
"Consensus fiscal: FY27 revenue=$($ConsensusFiscal.FY27.Revenue) EPS=$($ConsensusFiscal.FY27.EPS); FY28 revenue=$($ConsensusFiscal.FY28.Revenue) EPS=$($ConsensusFiscal.FY28.EPS); FY29 revenue=$($ConsensusFiscal.FY29.Revenue) EPS=$($ConsensusFiscal.FY29.EPS)"
foreach ($p in 1..2) {
    [decimal]$cr = if ($p -eq 1) { $P1ConsensusRevenue } else { $P2ConsensusRevenue }
    [decimal]$ce = if ($p -eq 1) { $P1ConsensusEPS } else { $P2ConsensusEPS }
    [decimal]$cn = if ($p -eq 1) { $P1ConsensusNI } else { $P2ConsensusNI }
    "P$p consensus revenue=$cr NI=$cn EPS=$ce"
    "P$p weighted revenue=$($ModelPeriods["P$p"].WeightedRevenue) NI=$($ModelPeriods["P$p"].WeightedNI) EPS=$($ModelPeriods["P$p"].WeightedNI/$Shares)"
    "P$p C revenue=$($ModelPeriods["P$p"].CRevenue) NI=$($ModelPeriods["P$p"].CNI) EPS=$($ModelPeriods["P$p"].CNI/$Shares)"
    "P$p gap=$($Gaps["P$p"].Gap) basis=$($Gaps["P$p"].Basis) scale=$($Gaps["P$p"].Scale) margin=$($Gaps["P$p"].Margin) C_net_margin=$($Gaps["P$p"].CNetMargin)"
}
"Basis fiscal: FY27=$FY27BasisNI FY28=$FY28BasisNI FY29=$FY29BasisNI"
"Bridge effects from corrected weighted value: WACC=$($Bridge.WACC) TerminalGrowth=$($Bridge.TerminalGrowth) FiveYearHorizon=$($Bridge.FiveYearHorizon) Shares=$($Bridge.Shares) NetCash=$($Bridge.NetCash)"
"Bridge resulting values: WACC=$($BaseWeighted+$Bridge.WACC) TerminalGrowth=$($BaseWeighted+$Bridge.TerminalGrowth) FiveYearHorizon=$($BaseWeighted+$Bridge.FiveYearHorizon) Shares=$($BaseWeighted+$Bridge.Shares) NetCash=$($BaseWeighted+$Bridge.NetCash)"
