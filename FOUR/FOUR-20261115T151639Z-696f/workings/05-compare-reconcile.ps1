# Shift4 Payments (FOUR) compare-stage reconciliations
# Valuation date: 2026-11-15
# Units: USD millions except rates and per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Prior-stage model, independently recomputed and corrected in the refute stage.
. .\04-refute-recompute.ps1 | Out-Null

# Primary-source cash and interest-income inputs.
[decimal]$Cash2025YE = 964
[decimal]$Cash2026Q1 = 473
[decimal]$Cash2026Q2 = 356
[decimal]$Cash2026Q3 = 1242
[decimal]$InterestIncome9M2026 = 20
[decimal]$OperatingCash = 500

# Trapezoidal average of the four quarter-end cash balances over the nine months.
[decimal]$AverageCash9M = (($Cash2025YE / 2) + $Cash2026Q1 + $Cash2026Q2 + ($Cash2026Q3 / 2)) / 3
[decimal]$ObservedCashYield = $InterestIncome9M2026 / ($AverageCash9M * [decimal]0.75)
[decimal]$OperatingCashInterest = $OperatingCash * $ObservedCashYield

function Add-OperatingCashInterest {
    param([object]$Result, [object]$Case)

    [decimal]$DeltaExplicit = 0
    $AdjustedRows = @()
    for ($p = 1; $p -le 10; $p++) {
        $i = $p - 1
        $row = $Result.Rows[$i]
        [decimal]$OldPBT = $row.EBIT - $row.Interest
        [decimal]$NewPBT = $OldPBT + $OperatingCashInterest
        [decimal]$NewTax = 0
        if ($NewPBT -gt 0) { $NewTax = $NewPBT * $Case.Tax[$i] }
        [decimal]$NewNetIncome = $NewPBT - $NewTax
        [decimal]$NewNCI = 0
        if ($NewNetIncome -gt 0) { $NewNCI = $NewNetIncome * $Case.NCI[$i] }
        [decimal]$NewCommonNI = $NewNetIncome - $NewNCI - (Preferred-Dividend $p)
        [decimal]$DeltaCommonNI = $NewCommonNI - $row.CommonNI
        $DeltaExplicit += $DeltaCommonNI / (Discount-Factor $Hurdle $p)
        $AdjustedRows += [pscustomobject]@{
            Period=$p; Gross=$row.Gross; OriginalCommonNI=$row.CommonNI;
            AdjustedCommonNI=$NewCommonNI; DeltaCommonNI=$DeltaCommonNI;
            InterestExpense=$row.Interest; OperatingCashInterest=$OperatingCashInterest
        }
    }

    $Y10 = $Result.Rows[9]
    [decimal]$TerminalGRLNF = $Y10.GRLNF * (1 + $Case.Growth)
    [decimal]$TerminalDA = $TerminalGRLNF * $Case.DA[9]
    [decimal]$TerminalEBIT = ($TerminalGRLNF * $Case.Margin[9]) - $TerminalDA
    [decimal]$OldTerminalPBT = $TerminalEBIT - ($Y10.Debt * $Case.Interest[9])
    [decimal]$NewTerminalPBT = $OldTerminalPBT + $OperatingCashInterest
    [decimal]$NewTerminalTax = 0
    if ($NewTerminalPBT -gt 0) { $NewTerminalTax = $NewTerminalPBT * $Case.Tax[9] }
    [decimal]$NewTerminalNI = $NewTerminalPBT - $NewTerminalTax
    [decimal]$NewTerminalNCI = 0
    if ($NewTerminalNI -gt 0) { $NewTerminalNCI = $NewTerminalNI * $Case.NCI[9] }
    [decimal]$NewTerminalCommonNI = $NewTerminalNI - $NewTerminalNCI
    [decimal]$DeltaTerminalCommonNI = $NewTerminalCommonNI - $Result.TerminalCommonNI
    [decimal]$DF10 = Discount-Factor $Hurdle 10
    # Operating cash is held at $500m in the model rather than grown with revenue,
    # so its interest stream is a level perpetuity, not a g-growing perpetuity.
    [decimal]$DeltaTerminalPV = ($DeltaTerminalCommonNI / $Hurdle) / $DF10
    [decimal]$NewPVOperations = $Result.PVOperations + $DeltaExplicit + $DeltaTerminalPV
    [decimal]$NewEquity = $NewPVOperations + $ExcessAssets - $TRAClaim - $ContingentClaim
    [decimal]$NewPerShare = $NewEquity / $CorrectedShares
    if ($NewPerShare -lt 0) { $NewPerShare = 0 }

    [pscustomobject]@{
        Case=$Case; Rows=$AdjustedRows; DeltaExplicitPV=$DeltaExplicit;
        DeltaTerminalPV=$DeltaTerminalPV; NewPVOperations=$NewPVOperations;
        NewEquity=$NewEquity; NewPerShare=$NewPerShare;
        OldPerShare=$Result.CorrectedPerShare; PerShareEffect=$NewPerShare-$Result.CorrectedPerShare
    }
}

function Get-AdjustedSet {
    $set = @{}
    foreach ($case in $Cases) {
        $base = Recompute-Case $case
        $set[$case.Id] = Add-OperatingCashInterest $base $case
    }
    return $set
}

function Get-WeightedValue([hashtable]$Set) {
    [decimal]$value = 0
    foreach ($case in $Cases) { $value += $case.Probability * $Set[$case.Id].NewPerShare }
    # O5 remains at the common-equity floor of zero.
    return $value
}

$Adjusted = Get-AdjustedSet
[decimal]$AdjustedWeightedValue = Get-WeightedValue $Adjusted
[decimal]$PriorWeightedValue = 0
foreach ($case in $Cases) { $PriorWeightedValue += $case.Probability * $Adjusted[$case.Id].OldPerShare }

# Consensus inputs from MarketScreener's November 15, 2026 page.
# These are GAAP gross revenue and net income attributable to common, by fiscal year.
[decimal]$ConsensusRevenue2026 = 5043
[decimal]$ConsensusRevenue2027 = 5518
[decimal]$ConsensusRevenue2028 = 6033
[decimal]$ConsensusNI2026 = 106
[decimal]$ConsensusNI2027 = [decimal]165.2
[decimal]$ConsensusNI2028 = 205

# Calendar-day rebase to the run's two twelve-month periods.
[decimal]$P1ConsensusRevenue = ($ConsensusRevenue2026 * 46 / 365) + ($ConsensusRevenue2027 * 319 / 365)
[decimal]$P1ConsensusNI = ($ConsensusNI2026 * 46 / 365) + ($ConsensusNI2027 * 319 / 365)
[decimal]$P2ConsensusRevenue = ($ConsensusRevenue2027 * 46 / 365) + ($ConsensusRevenue2028 * 320 / 366)
[decimal]$P2ConsensusNI = ($ConsensusNI2027 * 46 / 365) + ($ConsensusNI2028 * 320 / 366)
[decimal]$P1ConsensusEPS = $P1ConsensusNI / $CorrectedShares
[decimal]$P2ConsensusEPS = $P2ConsensusNI / $CorrectedShares

# Model series after the applied correction.
[decimal]$P1WeightedRevenue = 0
[decimal]$P2WeightedRevenue = 0
[decimal]$P1WeightedNI = 0
[decimal]$P2WeightedNI = 0
foreach ($case in $Cases) {
    $P1WeightedRevenue += $case.Probability * $Adjusted[$case.Id].Rows[0].Gross
    $P2WeightedRevenue += $case.Probability * $Adjusted[$case.Id].Rows[1].Gross
    $P1WeightedNI += $case.Probability * $Adjusted[$case.Id].Rows[0].AdjustedCommonNI
    $P2WeightedNI += $case.Probability * $Adjusted[$case.Id].Rows[1].AdjustedCommonNI
}
[decimal]$O5Probability = [decimal]0.03
[decimal]$O5Gross = $StartGross * [decimal]0.75
[decimal]$O5P1NI = (($StartGRLNF * [decimal]0.75 * [decimal]0.12) - ($StartGRLNF * [decimal]0.75 * [decimal]0.22) - ($OpeningDebt * [decimal]0.065) - 61) + $OperatingCashInterest
[decimal]$O5P2NI = (($StartGRLNF * [decimal]0.75 * [decimal]0.10) - ($StartGRLNF * [decimal]0.75 * [decimal]0.20) - ($OpeningDebt * [decimal]0.070) - 29) + $OperatingCashInterest
$P1WeightedRevenue += $O5Probability * $O5Gross
$P2WeightedRevenue += $O5Probability * $O5Gross
$P1WeightedNI += $O5Probability * $O5P1NI
$P2WeightedNI += $O5Probability * $O5P2NI
[decimal]$P1WeightedEPS = $P1WeightedNI / $CorrectedShares
[decimal]$P2WeightedEPS = $P2WeightedNI / $CorrectedShares

$O2Adjusted = $Adjusted['O2']
[decimal]$O2P1Revenue = $O2Adjusted.Rows[0].Gross
[decimal]$O2P2Revenue = $O2Adjusted.Rows[1].Gross
[decimal]$O2P1NI = $O2Adjusted.Rows[0].AdjustedCommonNI
[decimal]$O2P2NI = $O2Adjusted.Rows[1].AdjustedCommonNI
[decimal]$O2P1EPS = $O2P1NI / $CorrectedShares
[decimal]$O2P2EPS = $O2P2NI / $CorrectedShares

# Gap decomposition: consensus common NI minus O2 common NI.
# Basis is the supported difference in forecast net non-operating financing lines,
# after O2's tax and NCI rates. Scale is the revenue gap at O2's common-net margin.
[decimal]$ConsensusEBIT2026 = 410
[decimal]$ConsensusEBIT2027 = 536
[decimal]$ConsensusEBIT2028 = [decimal]608.5
[decimal]$ConsensusInterest2026 = [decimal]284.9
[decimal]$ConsensusInterest2027 = [decimal]308.6
[decimal]$ConsensusInterest2028 = [decimal]290.3
[decimal]$ConsensusEBT2026 = [decimal]140.2
[decimal]$ConsensusEBT2027 = [decimal]236.4
[decimal]$ConsensusEBT2028 = [decimal]310.9
[decimal]$ConsensusOther2026 = $ConsensusEBT2026 - $ConsensusEBIT2026 + $ConsensusInterest2026
[decimal]$ConsensusOther2027 = $ConsensusEBT2027 - $ConsensusEBIT2027 + $ConsensusInterest2027
[decimal]$ConsensusOther2028 = $ConsensusEBT2028 - $ConsensusEBIT2028 + $ConsensusInterest2028
[decimal]$P1ConsensusInterest = ($ConsensusInterest2026 * 46 / 365) + ($ConsensusInterest2027 * 319 / 365)
[decimal]$P2ConsensusInterest = ($ConsensusInterest2027 * 46 / 365) + ($ConsensusInterest2028 * 320 / 366)
[decimal]$P1ConsensusOther = ($ConsensusOther2026 * 46 / 365) + ($ConsensusOther2027 * 319 / 365)
[decimal]$P2ConsensusOther = ($ConsensusOther2027 * 46 / 365) + ($ConsensusOther2028 * 320 / 366)
[decimal]$P1ConsensusNetNonOperating = $P1ConsensusOther - $P1ConsensusInterest
[decimal]$P2ConsensusNetNonOperating = $P2ConsensusOther - $P2ConsensusInterest
[decimal]$P1O2NetNonOperating = $OperatingCashInterest - $O2Adjusted.Rows[0].InterestExpense
[decimal]$P2O2NetNonOperating = $OperatingCashInterest - $O2Adjusted.Rows[1].InterestExpense
[decimal]$P1Basis = ($P1ConsensusNetNonOperating - $P1O2NetNonOperating) * (1 - [decimal]0.26) * (1 - [decimal]0.02)
[decimal]$P2Basis = ($P2ConsensusNetNonOperating - $P2O2NetNonOperating) * (1 - [decimal]0.26) * (1 - [decimal]0.02)
[decimal]$P1Scale = ($P1ConsensusRevenue - $O2P1Revenue) * ($O2P1NI / $O2P1Revenue)
[decimal]$P2Scale = ($P2ConsensusRevenue - $O2P2Revenue) * ($O2P2NI / $O2P2Revenue)
[decimal]$P1Gap = $P1ConsensusNI - $O2P1NI
[decimal]$P2Gap = $P2ConsensusNI - $O2P2NI
[decimal]$P1Margin = $P1Gap - $P1Basis - $P1Scale
[decimal]$P2Margin = $P2Gap - $P2Basis - $P2Scale

# Diagnostic bridges toward outside methods. These are never applied.
[decimal]$SavedHurdle = $Hurdle
$Hurdle = [decimal]0.11
$At11 = Get-AdjustedSet
[decimal]$WeightedAt11 = Get-WeightedValue $At11
$Hurdle = [decimal]0.09
$At9 = Get-AdjustedSet
[decimal]$WeightedAt9 = Get-WeightedValue $At9
$Hurdle = $SavedHurdle

$SavedGrowth = @{}
foreach ($case in $Cases) { $SavedGrowth[$case.Id] = $case.Growth; $case.Growth = [decimal]0.025 }
$At25Growth = Get-AdjustedSet
[decimal]$WeightedAt25Growth = Get-WeightedValue $At25Growth
foreach ($case in $Cases) { $case.Growth = $SavedGrowth[$case.Id] }

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal arithmetic test failed' }
if ([decimal][math]::Abs([double](($P1Basis + $P1Scale + $P1Margin) - $P1Gap)) -gt [decimal]0.000001) { throw 'P1 gap does not add' }
if ([decimal][math]::Abs([double](($P2Basis + $P2Scale + $P2Margin) - $P2Gap)) -gt [decimal]0.000001) { throw 'P2 gap does not add' }

Write-Output "DECIMAL_TEST=$([decimal]1.10 * [decimal]1.10)"
Write-Output ("CASH: average9m={0}; interest9m={1}; yield={2}; operating_cash={3}; annual_interest={4}" -f $AverageCash9M,$InterestIncome9M2026,$ObservedCashYield,$OperatingCash,$OperatingCashInterest)
foreach ($case in $Cases) {
    $a=$Adjusted[$case.Id]
    Write-Output ("VALUE {0}: prior={1}; corrected={2}; effect={3}; explicit_pv_effect={4}; terminal_pv_effect={5}; p1_ni={6}; p2_ni={7}" -f $case.Id,$a.OldPerShare,$a.NewPerShare,$a.PerShareEffect,$a.DeltaExplicitPV,$a.DeltaTerminalPV,$a.Rows[0].AdjustedCommonNI,$a.Rows[1].AdjustedCommonNI)
}
Write-Output ("WEIGHTED_VALUE: prior={0}; corrected={1}; effect={2}" -f $PriorWeightedValue,$AdjustedWeightedValue,($AdjustedWeightedValue-$PriorWeightedValue))
Write-Output ("CONSENSUS P1: revenue={0}; ni={1}; eps={2}" -f $P1ConsensusRevenue,$P1ConsensusNI,$P1ConsensusEPS)
Write-Output ("CONSENSUS P2: revenue={0}; ni={1}; eps={2}" -f $P2ConsensusRevenue,$P2ConsensusNI,$P2ConsensusEPS)
Write-Output ("WEIGHTED P1: revenue={0}; ni={1}; eps={2}" -f $P1WeightedRevenue,$P1WeightedNI,$P1WeightedEPS)
Write-Output ("WEIGHTED P2: revenue={0}; ni={1}; eps={2}" -f $P2WeightedRevenue,$P2WeightedNI,$P2WeightedEPS)
Write-Output ("O2 P1: revenue={0}; ni={1}; eps={2}" -f $O2P1Revenue,$O2P1NI,$O2P1EPS)
Write-Output ("O2 P2: revenue={0}; ni={1}; eps={2}" -f $O2P2Revenue,$O2P2NI,$O2P2EPS)
Write-Output ("GAP P1: gap={0}; basis={1}; scale={2}; margin={3}; check={4}" -f $P1Gap,$P1Basis,$P1Scale,$P1Margin,($P1Basis+$P1Scale+$P1Margin))
Write-Output ("GAP P2: gap={0}; basis={1}; scale={2}; margin={3}; check={4}" -f $P2Gap,$P2Basis,$P2Scale,$P2Margin,($P2Basis+$P2Scale+$P2Margin))
Write-Output ("BRIDGES: base={0}; rate11={1}; effect11={2}; rate9={3}; effect9={4}; terminal_g2.5={5}; effect_g2.5={6}" -f $AdjustedWeightedValue,$WeightedAt11,($WeightedAt11-$AdjustedWeightedValue),$WeightedAt9,($WeightedAt9-$AdjustedWeightedValue),$WeightedAt25Growth,($WeightedAt25Growth-$AdjustedWeightedValue))
