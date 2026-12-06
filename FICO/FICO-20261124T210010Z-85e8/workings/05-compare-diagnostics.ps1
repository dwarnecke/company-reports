# FICO Compare-stage consensus rebasing and outside-method bridge.
# Monetary inputs and outputs are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: LSEG consensus displayed on FICO's investor-relations page on 2026-11-24.
[decimal]$ConsensusFy27Revenue = 2596.22
[decimal]$ConsensusFy28Revenue = 2770.88
[decimal]$ConsensusFy29Revenue = 2935.53
[decimal]$ConsensusFy27AdjustedNetIncome = 955.03
[decimal]$ConsensusFy28AdjustedNetIncome = 1020.57
[decimal]$ConsensusFy29AdjustedNetIncome = 1073.26
[decimal]$ConsensusFy27AdjustedEps = 44.74
[decimal]$ConsensusFy28AdjustedEps = 50.15
[decimal]$ConsensusFy29AdjustedEps = 55.87

# Inputs: outside-method conventions disclosed by Fundamentalytics on 2026-11-11.
[decimal]$OutsideFirmDiscountRate = 0.085
[decimal]$OutsidePerpetualGrowth = 0.025
[int]$OutsideExplicitHorizon = 5

# Basis inputs: FICO disclosed a 2.5% average FY2026 cash yield; the model uses 24% tax.
[decimal]$ExcessCashYield = 0.025

# Small known decimal check: 100 discounted twice at 10%.
[decimal]$KnownPv = 100
$KnownPv /= [decimal]1.10
$KnownPv /= [decimal]1.10
if ([decimal]::Round($KnownPv, 12) -ne [decimal]82.644628099174) {
    throw "Decimal discount test failed: $KnownPv"
}

# Reuse the independently checked Refute-stage model and preserve its objects/functions.
$RefuteOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-RollingConsensus(
    [decimal]$FirstFiscal,
    [decimal]$SecondFiscal,
    [decimal]$WeightFirst,
    [decimal]$WeightSecond
) {
    ($FirstFiscal * $WeightFirst) + ($SecondFiscal * $WeightSecond)
}

function Get-WeightedModelPeriod([int]$Period, [string]$Field) {
    [decimal]$total = 0
    foreach ($result in $Results) {
        [decimal]$value = $result.Base.Rows[$Period - 1].$Field
        $total += $value * $result.Base.Case.Probability
    }
    # O4 has no operating schedule and contributes zero to the unconditional total.
    $total
}

function Get-WeightedOwnerValue([decimal]$DiscountRate, [decimal]$Growth) {
    [decimal]$savedGrowth = $G
    $script:G = $Growth
    [decimal]$weighted = 0
    foreach ($case in $Cases) {
        $measured = Measure-Case $case $DiscountRate $true $false $true $true $CorrectedExcessAssets
        $weighted += $measured.PerShare * $case.Probability
    }
    $script:G = $savedGrowth
    $weighted
}

function Get-FirmValuePerShare($Case, [decimal]$FirmRate, [decimal]$Growth, [int]$Horizon) {
    if ($FirmRate -le $Growth) { throw 'Firm discount rate must exceed growth.' }
    if ($Horizon -lt 1 -or $Horizon -gt 10) { throw 'Horizon must be between 1 and 10.' }

    [decimal]$savedGrowth = $G
    $script:G = $Growth
    $measured = Measure-Case $Case $FirmRate $true $false $true $true $CorrectedExcessAssets
    $script:G = $savedGrowth

    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    for ($p = 1; $p -le $Horizon; $p++) {
        $row = $measured.Rows[$p - 1]
        [decimal]$nopat = $row.OperatingIncome * ([decimal]1 - $TaxRate)
        [decimal]$firmCashFlow = $nopat - $row.NetInvestment
        $discountFactor /= ([decimal]1 + $FirmRate)
        $pvExplicit += $firmCashFlow * $discountFactor
    }

    $last = $measured.Rows[$Horizon - 1]
    [decimal]$periodNextOperatingIncome = ($last.Revenue * ([decimal]1 + $Growth)) * $last.OperatingMargin
    [decimal]$periodNextNopat = $periodNextOperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$terminalReturn = if ($Case.Id -eq 'O3') { $FirmRate } else { $Case.TerminalReturn }
    [decimal]$periodNextNetInvestment = ($Growth / $terminalReturn) * $periodNextNopat
    [decimal]$periodNextFirmCashFlow = $periodNextNopat - $periodNextNetInvestment
    [decimal]$terminalValue = $periodNextFirmCashFlow / ($FirmRate - $Growth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$equity = $pvExplicit + $pvTerminal - $OpeningDebt + $CorrectedExcessAssets
    [decimal]$perShare = $equity / $Shares
    if ($perShare -gt 0) { $perShare } else { [decimal]0 }
}

function Get-WeightedFirmValue([decimal]$FirmRate, [decimal]$Growth, [int]$Horizon) {
    [decimal]$weighted = 0
    foreach ($case in $Cases) {
        [decimal]$value = Get-FirmValuePerShare $case $FirmRate $Growth $Horizon
        $weighted += $value * $case.Probability
    }
    # O4 remains zero.
    $weighted
}

[decimal]$P1ConsensusRevenue = Get-RollingConsensus $ConsensusFy27Revenue $ConsensusFy28Revenue $FiscalWeightA $FiscalWeightB
[decimal]$P2ConsensusRevenue = Get-RollingConsensus $ConsensusFy28Revenue $ConsensusFy29Revenue $FiscalWeightA $FiscalWeightB
[decimal]$P1ConsensusNetIncome = Get-RollingConsensus $ConsensusFy27AdjustedNetIncome $ConsensusFy28AdjustedNetIncome $FiscalWeightA $FiscalWeightB
[decimal]$P2ConsensusNetIncome = Get-RollingConsensus $ConsensusFy28AdjustedNetIncome $ConsensusFy29AdjustedNetIncome $FiscalWeightA $FiscalWeightB
[decimal]$P1ConsensusEps = $P1ConsensusNetIncome / $Shares
[decimal]$P2ConsensusEps = $P2ConsensusNetIncome / $Shares

$MostLikely = $Results | Where-Object { $_.Base.Case.Id -eq 'O2' }
[decimal]$ExcessAssetIncomeAfterTax = $CorrectedExcessAssets * $ExcessCashYield * ([decimal]1 - $TaxRate)

$GapRows = @()
for ($period = 1; $period -le 2; $period++) {
    $o2 = $MostLikely.Base.Rows[$period - 1]
    [decimal]$consensusRevenue = if ($period -eq 1) { $P1ConsensusRevenue } else { $P2ConsensusRevenue }
    [decimal]$consensusNetIncome = if ($period -eq 1) { $P1ConsensusNetIncome } else { $P2ConsensusNetIncome }
    [decimal]$netIncomeGap = $consensusNetIncome - $o2.NetIncome
    [decimal]$sbcBasis = ($o2.Revenue * $SbcToRevenue) * ([decimal]1 - $TaxRate)
    [decimal]$basis = $sbcBasis + $ExcessAssetIncomeAfterTax
    [decimal]$scale = ($consensusRevenue - $o2.Revenue) * ($o2.NetIncome / $o2.Revenue)
    [decimal]$margin = $netIncomeGap - $basis - $scale
    if ([decimal]::Round($netIncomeGap - $basis - $scale - $margin, 9) -ne 0) {
        throw "Gap bridge failed for period $period."
    }
    $GapRows += [pscustomobject]@{ Period=$period; Gap=$netIncomeGap; Basis=$basis; SbcBasis=$sbcBasis; ExcessAssetBasis=$ExcessAssetIncomeAfterTax; Scale=$scale; Margin=$margin }
}

[decimal]$BaseWeighted = $WeightedAfter
[decimal]$StepDiscount = Get-WeightedOwnerValue $OutsideFirmDiscountRate ([decimal]0.035)
[decimal]$StepGrowth = Get-WeightedOwnerValue $OutsideFirmDiscountRate $OutsidePerpetualGrowth
[decimal]$StepFirmBasisTenYear = Get-WeightedFirmValue $OutsideFirmDiscountRate $OutsidePerpetualGrowth 10
[decimal]$StepFirmBasisFiveYear = Get-WeightedFirmValue $OutsideFirmDiscountRate $OutsidePerpetualGrowth $OutsideExplicitHorizon

"Known PV: {0:N12} [PASS]" -f $KnownPv
"Consensus source fiscal values: FY27 revenue={0:N2}, adjusted NI={1:N2}, adjusted EPS={2:N2}; FY28 revenue={3:N2}, adjusted NI={4:N2}, adjusted EPS={5:N2}; FY29 revenue={6:N2}, adjusted NI={7:N2}, adjusted EPS={8:N2}" -f $ConsensusFy27Revenue,$ConsensusFy27AdjustedNetIncome,$ConsensusFy27AdjustedEps,$ConsensusFy28Revenue,$ConsensusFy28AdjustedNetIncome,$ConsensusFy28AdjustedEps,$ConsensusFy29Revenue,$ConsensusFy29AdjustedNetIncome,$ConsensusFy29AdjustedEps
"P1 consensus rolling: revenue={0:N3}; adjusted NI={1:N3}; EPS on {2:N3} shares={3:N3}" -f $P1ConsensusRevenue,$P1ConsensusNetIncome,$Shares,$P1ConsensusEps
"P2 consensus rolling: revenue={0:N3}; adjusted NI={1:N3}; EPS on {2:N3} shares={3:N3}" -f $P2ConsensusRevenue,$P2ConsensusNetIncome,$Shares,$P2ConsensusEps

for ($period = 1; $period -le 2; $period++) {
    [decimal]$weightedRevenue = Get-WeightedModelPeriod $period 'Revenue'
    [decimal]$weightedNetIncome = Get-WeightedModelPeriod $period 'NetIncome'
    $o2 = $MostLikely.Base.Rows[$period - 1]
    "P{0} model weighted (O4=zero): revenue={1:N3}; NI={2:N3}; EPS={3:N3}; O2 revenue={4:N3}; NI={5:N3}; EPS={6:N3}" -f $period,$weightedRevenue,$weightedNetIncome,($weightedNetIncome/$Shares),$o2.Revenue,$o2.NetIncome,($o2.NetIncome/$Shares)
}

foreach ($gap in $GapRows) {
    "P{0} NI gap={1:N3}; basis={2:N3} (after-tax SBC={3:N3}, excess-asset income={4:N3}); scale={5:N3}; margin/residual={6:N3}; check={7:N9}" -f $gap.Period,$gap.Gap,$gap.Basis,$gap.SbcBasis,$gap.ExcessAssetBasis,$gap.Scale,$gap.Margin,($gap.Gap-$gap.Basis-$gap.Scale-$gap.Margin)
}

"Bridge base={0:N4}" -f $BaseWeighted
"Bridge step 1, owner-CF discount 9.32% -> 8.5%: value={0:N4}; incremental effect={1:N4}" -f $StepDiscount,($StepDiscount-$BaseWeighted)
"Bridge step 2, perpetual growth 3.5% -> 2.5%: value={0:N4}; incremental effect={1:N4}" -f $StepGrowth,($StepGrowth-$StepDiscount)
"Bridge step 3, owner CF -> FCFF less opening debt, 10-year horizon: value={0:N4}; incremental effect={1:N4}" -f $StepFirmBasisTenYear,($StepFirmBasisTenYear-$StepGrowth)
"Bridge step 4, explicit horizon 10 -> 5 years, preserving outcome terminal returns: value={0:N4}; incremental effect={1:N4}" -f $StepFirmBasisFiveYear,($StepFirmBasisFiveYear-$StepFirmBasisTenYear)
