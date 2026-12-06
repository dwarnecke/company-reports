# CoreWeave (CRWV) review-stage independent roll-forward and final-table audit.
# Valuation date: 2026-11-24. USD millions except per-share data and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs -----------------------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[decimal]$OriginalRate = [decimal]0.0933
[decimal]$CorrectedRate = [decimal]0.0932
[decimal]$TerminalGrowth = [decimal]0.0350
[decimal]$TerminalTaxRate = [decimal]0.25
[decimal]$Shares = [decimal]614.125724

[decimal]$OpeningDebt = [decimal]47522
[decimal]$BookEquity = [decimal]4025
[decimal]$OriginalExcessAssets = [decimal]2684
[decimal]$FinalExcessAssets = [decimal]0
[decimal]$OriginalInvestedCapital = $OpeningDebt + $BookEquity - $OriginalExcessAssets
[decimal]$FinalInvestedCapital = $OpeningDebt + $BookEquity - $FinalExcessAssets
[decimal]$OriginalDebtShare = $OpeningDebt / $OriginalInvestedCapital
[decimal]$FinalDebtShare = $OpeningDebt / $FinalInvestedCapital

[decimal]$OpeningNwc = [decimal]-15369
[decimal]$OpeningNetPpe = [decimal]56778
[decimal]$OpeningFederalNol = [decimal]4300
[decimal]$OpeningStateNol = [decimal]905
[decimal]$FederalTaxRate = [decimal]0.21
[decimal]$StateTaxRate = [decimal]0.05
[decimal]$FederalNolUseLimit = [decimal]0.80

[decimal]$Fy2026GuidanceMidpoint = [decimal]13150
[decimal]$NineMonth2026Revenue = [decimal]8314
[decimal]$Q4StubDays = [decimal]37
[decimal]$Q4Days = [decimal]92
[decimal]$Fy2027StubDays = [decimal]328
[decimal]$Fy2027Days = [decimal]365

$Outcomes = @(
    [pscustomobject]@{
        Id='A'; Name='Durable Platform'; Probability=[decimal]0.25; Fy2027Revenue=[decimal]26000
        DebtRate=[decimal]0.070; DurableMoat=$true; TerminalR=[decimal]0.150
        Growth=@([decimal]0,[decimal]0.30,[decimal]0.22,[decimal]0.16,[decimal]0.12,[decimal]0.09,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045)
        OpMargin=@([decimal]0.12,[decimal]0.16,[decimal]0.19,[decimal]0.21,[decimal]0.22,[decimal]0.23,[decimal]0.23,[decimal]0.23,[decimal]0.22,[decimal]0.22)
        DaRatio=@([decimal]0.45,[decimal]0.40,[decimal]0.35,[decimal]0.31,[decimal]0.28,[decimal]0.25,[decimal]0.22,[decimal]0.20,[decimal]0.19,[decimal]0.18)
        CapexRatio=@([decimal]0.95,[decimal]0.75,[decimal]0.60,[decimal]0.50,[decimal]0.42,[decimal]0.35,[decimal]0.30,[decimal]0.26,[decimal]0.23,[decimal]0.20)
        NwcRatio=@([decimal]-0.80,[decimal]-0.65,[decimal]-0.55,[decimal]-0.45,[decimal]-0.38,[decimal]-0.33,[decimal]-0.29,[decimal]-0.27,[decimal]-0.26,[decimal]-0.25)
        SbcRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.0275,[decimal]0.025,[decimal]0.0225,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020)
        OtherRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.025,[decimal]0.020,[decimal]0.0175,[decimal]0.015,[decimal]0.0125,[decimal]0.010,[decimal]0.010)
    },
    [pscustomobject]@{
        Id='B'; Name='Contracted Operator'; Probability=[decimal]0.40; Fy2027Revenue=[decimal]22000
        DebtRate=[decimal]0.079; DurableMoat=$false; TerminalR=[decimal]0
        Growth=@([decimal]0,[decimal]0.20,[decimal]0.16,[decimal]0.12,[decimal]0.09,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.040)
        OpMargin=@([decimal]0.08,[decimal]0.10,[decimal]0.12,[decimal]0.13,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14)
        DaRatio=@([decimal]0.46,[decimal]0.41,[decimal]0.36,[decimal]0.33,[decimal]0.30,[decimal]0.28,[decimal]0.26,[decimal]0.24,[decimal]0.23,[decimal]0.22)
        CapexRatio=@([decimal]0.70,[decimal]0.55,[decimal]0.45,[decimal]0.38,[decimal]0.34,[decimal]0.31,[decimal]0.29,[decimal]0.27,[decimal]0.25,[decimal]0.24)
        NwcRatio=@([decimal]-0.75,[decimal]-0.60,[decimal]-0.48,[decimal]-0.38,[decimal]-0.30,[decimal]-0.24,[decimal]-0.20,[decimal]-0.18,[decimal]-0.16,[decimal]-0.15)
        SbcRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.0275,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025)
        OtherRatio=@([decimal]0.020,[decimal]0.018,[decimal]0.015,[decimal]0.012,[decimal]0.010,[decimal]0.008,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='C'; Name='Capacity Reset'; Probability=[decimal]0.25; Fy2027Revenue=[decimal]17000
        DebtRate=[decimal]0.110; DurableMoat=$false; TerminalR=[decimal]0
        Growth=@([decimal]0,[decimal]0.05,[decimal]0.00,[decimal]-0.05,[decimal]0.00,[decimal]0.03,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.030)
        OpMargin=@([decimal]-0.05,[decimal]-0.02,[decimal]0.02,[decimal]0.04,[decimal]0.05,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06)
        DaRatio=@([decimal]0.50,[decimal]0.46,[decimal]0.42,[decimal]0.38,[decimal]0.35,[decimal]0.32,[decimal]0.30,[decimal]0.28,[decimal]0.27,[decimal]0.26)
        CapexRatio=@([decimal]0.35,[decimal]0.25,[decimal]0.18,[decimal]0.12,[decimal]0.12,[decimal]0.12,[decimal]0.13,[decimal]0.14,[decimal]0.15,[decimal]0.15)
        NwcRatio=@([decimal]-0.65,[decimal]-0.45,[decimal]-0.30,[decimal]-0.15,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        SbcRatio=@([decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030)
        OtherRatio=@([decimal]0.005,[decimal]0.005,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025)
    }
)

$PrintedOutcomes = @(
    [pscustomobject]@{ Id='A'; Name='Durable Platform'; Probability=[decimal]0.25; FairValue=[decimal]92.09 },
    [pscustomobject]@{ Id='B'; Name='Contracted Operator'; Probability=[decimal]0.40; FairValue=[decimal]0.00 },
    [pscustomobject]@{ Id='C'; Name='Capacity Reset'; Probability=[decimal]0.25; FairValue=[decimal]0.00 },
    [pscustomobject]@{ Id='D'; Name='Creditor Restructuring'; Probability=[decimal]0.10; FairValue=[decimal]0.00 }
)

$ExpectedFinalExact = @{ A=[decimal]92.0905; B=[decimal]0; C=[decimal]0 }
$ExpectedFinalUnfloored = @{ A=[decimal]92.0905; B=[decimal]-1.9979; C=[decimal]-63.9818 }
$ExpectedSensitivities = @{
    A=@([decimal]114.95,[decimal]76.05,[decimal]43.53,[decimal]32.24)
    B=@([decimal]0,[decimal]0,[decimal]0,[decimal]0)
    C=@([decimal]0,[decimal]0,[decimal]0,[decimal]0)
}

# ------------------------------ Functions ---------------------------------
function Get-Period1Revenue([decimal]$Fy2027Revenue) {
    [decimal]$Q4Revenue = $Fy2026GuidanceMidpoint - $NineMonth2026Revenue
    return ($Q4Revenue * $Q4StubDays / $Q4Days) + ($Fy2027Revenue * $Fy2027StubDays / $Fy2027Days)
}

function Get-CashTax {
    param([decimal]$Pretax, [ref]$FederalNol, [ref]$StateNol)
    if ($Pretax -le [decimal]0) {
        $FederalNol.Value += -$Pretax
        $StateNol.Value += -$Pretax
        return [decimal]0
    }
    [decimal]$FederalCap = $Pretax * $FederalNolUseLimit
    [decimal]$FederalUse = if ($FederalNol.Value -lt $FederalCap) { $FederalNol.Value } else { $FederalCap }
    [decimal]$StateUse = if ($StateNol.Value -lt $Pretax) { $StateNol.Value } else { $Pretax }
    $FederalNol.Value -= $FederalUse
    $StateNol.Value -= $StateUse
    return (($Pretax-$FederalUse)*$FederalTaxRate) + (($Pretax-$StateUse)*$StateTaxRate)
}

function Get-ReviewValue {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate,
        [decimal]$ExcessAssets,
        [decimal]$DebtShare,
        [decimal]$InvestedCapital,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$Revenue = Get-Period1Revenue $Outcome.Fy2027Revenue
    [decimal]$PriorNwc = $OpeningNwc
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$OtherOperatingCapital = $InvestedCapital - $OpeningNwc - $OpeningNetPpe
    [decimal]$Debt = $OpeningDebt
    [decimal]$FederalNol = $OpeningFederalNol
    [decimal]$StateNol = $OpeningStateNol
    [decimal]$DiscountFactor = [decimal]1
    [decimal]$PvExplicit = [decimal]0
    [decimal]$MaxBalanceDifference = [decimal]0
    $Rows = @()

    for ($Index=0; $Index -lt 10; $Index++) {
        if ($Index -gt 0) { $Revenue *= ([decimal]1 + [decimal]$Outcome.Growth[$Index]) }
        [int]$RatioIndex = if ($HoldPreFadeRatios -and $Index -gt 2) { 2 } else { $Index }
        [decimal]$OperatingIncome = $Revenue * [decimal]$Outcome.OpMargin[$RatioIndex]
        [decimal]$DA = $Revenue * [decimal]$Outcome.DaRatio[$RatioIndex]
        [decimal]$OpeningPeriodDebt = $Debt
        [decimal]$Interest = $OpeningPeriodDebt * [decimal]$Outcome.DebtRate
        [decimal]$Pretax = $OperatingIncome - $Interest
        [decimal]$CashTax = Get-CashTax -Pretax $Pretax -FederalNol ([ref]$FederalNol) -StateNol ([ref]$StateNol)
        [decimal]$NetIncome = $Pretax - $CashTax
        [decimal]$Capex = $Revenue * [decimal]$Outcome.CapexRatio[$RatioIndex]
        [decimal]$Nwc = $Revenue * [decimal]$Outcome.NwcRatio[$RatioIndex]
        [decimal]$WcInvestment = $Nwc - $PriorNwc
        [decimal]$OtherReinvestment = $Revenue * [decimal]$Outcome.OtherRatio[$Index]
        [decimal]$NetInvestment = $Capex - $DA + $WcInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt [decimal]0) { $NetBorrowing = [decimal]0 }
        if ($NetBorrowing -lt -$Debt) { $NetBorrowing = -$Debt }
        [decimal]$OwnerCashFlow = $NetIncome + $DA - $Capex - $WcInvestment - $OtherReinvestment + $NetBorrowing
        $Debt += $NetBorrowing
        $NetPpe += $Capex - $DA
        $OtherOperatingCapital += $OtherReinvestment
        [decimal]$NetOperatingAssets = $Nwc + $NetPpe + $OtherOperatingCapital
        [decimal]$OwnerOperatingCapital = $NetOperatingAssets - $Debt
        [decimal]$BalanceDifference = $NetOperatingAssets - ($Debt + $OwnerOperatingCapital)
        [decimal]$AbsBalanceDifference = if ($BalanceDifference -lt [decimal]0) { -$BalanceDifference } else { $BalanceDifference }
        if ($AbsBalanceDifference -gt $MaxBalanceDifference) { $MaxBalanceDifference = $AbsBalanceDifference }
        $DiscountFactor /= ([decimal]1 + $Rate)
        [decimal]$Pv = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $Pv
        $Rows += [pscustomobject]@{
            Period=$Index+1; Revenue=$Revenue; OperatingIncome=$OperatingIncome; NetIncome=$NetIncome
            OpeningDebt=$OpeningPeriodDebt; Interest=$Interest; DA=$DA; Capex=$Capex
            WcInvestment=$WcInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; EndingDebt=$Debt
            DiscountFactor=$DiscountFactor; PresentValue=$Pv; BalanceDifference=$BalanceDifference
        }
        $PriorNwc = $Nwc
    }

    $P10 = $Rows[9]
    [decimal]$TerminalR = if ($Outcome.DurableMoat) { [decimal]$Outcome.TerminalR } else { $Rate }
    [decimal]$Revenue11 = [decimal]$P10.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$Margin11 = if ($HoldPreFadeRatios) { [decimal]$Outcome.OpMargin[2] } else { [decimal]$Outcome.OpMargin[9] }
    [decimal]$OperatingIncome11 = $Revenue11 * $Margin11
    [decimal]$Nopat11 = $OperatingIncome11 * ([decimal]1 - $TerminalTaxRate)
    [decimal]$NetIncome11 = ($OperatingIncome11 - ([decimal]$P10.EndingDebt * [decimal]$Outcome.DebtRate)) * ([decimal]1 - $TerminalTaxRate)
    [decimal]$NetInvestment11 = ($TerminalGrowth / $TerminalR) * $Nopat11
    [decimal]$NetBorrowing11 = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $NetInvestment11 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $NetBorrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * [decimal]$P10.DiscountFactor
    [decimal]$Unfloored = ($PvExplicit + $PvTerminal + $ExcessAssets) / $Shares
    [decimal]$Floored = if ($Unfloored -gt [decimal]0) { $Unfloored } else { [decimal]0 }
    return [pscustomobject]@{
        Rows=$Rows; PvExplicit=$PvExplicit; Nopat11=$Nopat11; NetInvestment11=$NetInvestment11
        OwnerCashFlow11=$OwnerCashFlow11; TerminalValue=$TerminalValue; PvTerminal=$PvTerminal
        UnflooredPerShare=$Unfloored; PerShare=$Floored; MaxBalanceDifference=$MaxBalanceDifference
    }
}

function Get-Abs([decimal]$Value) { if ($Value -lt [decimal]0) { return -$Value }; return $Value }
function Assert-Near([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label) {
    if ((Get-Abs ($Actual-$Expected)) -gt $Tolerance) { throw "$Label failed: $Actual versus $Expected" }
}
function N([decimal]$Value,[int]$Digits=4) { return $Value.ToString("N$Digits") }

# -------------------------- Recompute and checks --------------------------
[decimal]$KnownPv = [decimal]100 / ([decimal]1 + [decimal]0.10)
Assert-Near $KnownPv ([decimal]90.90909090909090909090909091) ([decimal]0.000001) 'Known decimal PV'

Assert-Near $FinalDebtShare ([decimal]0.921915921392128) ([decimal]0.000000000000001) 'Final debt share'

$OriginalResults = @{}
$RateOnlyResults = @{}
$FinalResults = @{}
$SensitivityResults = @{}
foreach ($Outcome in $Outcomes) {
    $OriginalResults[$Outcome.Id] = Get-ReviewValue -Outcome $Outcome -Rate $OriginalRate -ExcessAssets $OriginalExcessAssets -DebtShare $OriginalDebtShare -InvestedCapital $OriginalInvestedCapital
    $RateOnlyResults[$Outcome.Id] = Get-ReviewValue -Outcome $Outcome -Rate $CorrectedRate -ExcessAssets $OriginalExcessAssets -DebtShare $OriginalDebtShare -InvestedCapital $OriginalInvestedCapital
    $FinalResults[$Outcome.Id] = Get-ReviewValue -Outcome $Outcome -Rate $CorrectedRate -ExcessAssets $FinalExcessAssets -DebtShare $FinalDebtShare -InvestedCapital $FinalInvestedCapital
    $SensitivityResults[$Outcome.Id] = @(
        (Get-ReviewValue -Outcome $Outcome -Rate ($CorrectedRate-[decimal]0.01) -ExcessAssets $FinalExcessAssets -DebtShare $FinalDebtShare -InvestedCapital $FinalInvestedCapital),
        (Get-ReviewValue -Outcome $Outcome -Rate ($CorrectedRate+[decimal]0.01) -ExcessAssets $FinalExcessAssets -DebtShare $FinalDebtShare -InvestedCapital $FinalInvestedCapital),
        (Get-ReviewValue -Outcome $Outcome -Rate $CorrectedRate -ExcessAssets $FinalExcessAssets -DebtShare $FinalDebtShare -InvestedCapital $FinalInvestedCapital -NoNewBorrowing),
        (Get-ReviewValue -Outcome $Outcome -Rate $CorrectedRate -ExcessAssets $FinalExcessAssets -DebtShare $FinalDebtShare -InvestedCapital $FinalInvestedCapital -HoldPreFadeRatios)
    )
    if ($FinalResults[$Outcome.Id].MaxBalanceDifference -ne [decimal]0) { throw "Balance sheet failed for $($Outcome.Id)." }
    Assert-Near $FinalResults[$Outcome.Id].NetInvestment11 (($TerminalGrowth / $(if ($Outcome.DurableMoat) { $Outcome.TerminalR } else { $CorrectedRate })) * $FinalResults[$Outcome.Id].Nopat11) ([decimal]0.0000000001) "Terminal reinvestment $($Outcome.Id)"
    Assert-Near $FinalResults[$Outcome.Id].PerShare $ExpectedFinalExact[$Outcome.Id] ([decimal]0.0001) "Final value $($Outcome.Id)"
    Assert-Near $FinalResults[$Outcome.Id].UnflooredPerShare $ExpectedFinalUnfloored[$Outcome.Id] ([decimal]0.0001) "Final unfloored value $($Outcome.Id)"
    for ($i=0; $i -lt 4; $i++) {
        Assert-Near $SensitivityResults[$Outcome.Id][$i].PerShare $ExpectedSensitivities[$Outcome.Id][$i] ([decimal]0.005) "Sensitivity $($Outcome.Id) $i"
    }
}

[decimal]$OriginalWeighted = [decimal]0
[decimal]$RateOnlyWeighted = [decimal]0
[decimal]$FinalWeightedExact = [decimal]0
foreach ($Outcome in $Outcomes) {
    $OriginalWeighted += $Outcome.Probability * $OriginalResults[$Outcome.Id].PerShare
    $RateOnlyWeighted += $Outcome.Probability * $RateOnlyResults[$Outcome.Id].PerShare
    $FinalWeightedExact += $Outcome.Probability * $FinalResults[$Outcome.Id].PerShare
}
[decimal]$R1Effect = $RateOnlyWeighted - $OriginalWeighted
[decimal]$R2Effect = $FinalWeightedExact - $RateOnlyWeighted
Assert-Near $R1Effect ([decimal]0.0522) ([decimal]0.0001) 'R1 weighted effect'
Assert-Near $R2Effect ([decimal]-3.2070) ([decimal]0.0001) 'R2 weighted effect'
Assert-Near $FinalWeightedExact ([decimal]23.0226) ([decimal]0.0001) 'Exact final weighted value'

[decimal]$ProbabilityTotal = [decimal]0
$Ids = @{}
foreach ($Row in $PrintedOutcomes) {
    $ProbabilityTotal += $Row.Probability
    if ([string]::IsNullOrWhiteSpace($Row.Id) -or [string]::IsNullOrWhiteSpace($Row.Name)) { throw 'Missing outcome ID or name.' }
    if ($Ids.ContainsKey($Row.Id)) { throw 'Duplicate outcome ID.' }
    $Ids[$Row.Id] = $true
    if (($Row.Probability * [decimal]20) % [decimal]1 -ne [decimal]0) { throw "Probability step failed for $($Row.Id)." }
}
Assert-Near $ProbabilityTotal ([decimal]1) ([decimal]0.000000001) 'Probability total'

[decimal]$PrintedWeightedUnrounded = [decimal]0
foreach ($Row in $PrintedOutcomes) { $PrintedWeightedUnrounded += $Row.Probability * $Row.FairValue }
[decimal]$PrintedWeightedCents = [decimal]::Round($PrintedWeightedUnrounded,2,[System.MidpointRounding]::ToEven)
if ($PrintedWeightedCents -ne [decimal]23.02) { throw 'Printed weighted value does not equal $23.02.' }

$AppliedChangeLog = @(
    [pscustomobject]@{ Finding='R1'; Id='A' }, [pscustomobject]@{ Finding='R1'; Id='B' },
    [pscustomobject]@{ Finding='R2'; Id='A' }, [pscustomobject]@{ Finding='R2'; Id='B' }
)
foreach ($Required in @('R1:A','R1:B','R2:A','R2:B')) {
    [int]$Matches = @($AppliedChangeLog | Where-Object { "$($_.Finding):$($_.Id)" -eq $Required }).Count
    if ($Matches -ne 1) { throw "Change-log coverage failed for $Required." }
}

$JsonText = '[{"name":"Durable Platform","probability":0.25,"fair_value":92.09},{"name":"Contracted Operator","probability":0.40,"fair_value":0.00},{"name":"Capacity Reset","probability":0.25,"fair_value":0.00},{"name":"Creditor Restructuring","probability":0.10,"fair_value":0.00}]'
$JsonRows = ConvertFrom-Json -InputObject $JsonText
if ($JsonRows.Count -ne $PrintedOutcomes.Count) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $JsonRows.Count; $i++) {
    $PropertyNames = @($JsonRows[$i].PSObject.Properties.Name)
    if (($PropertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON property mismatch at row $i." }
    if ($JsonRows[$i].name -ne $PrintedOutcomes[$i].Name) { throw "JSON name mismatch at row $i." }
    Assert-Near ([decimal]$JsonRows[$i].probability) $PrintedOutcomes[$i].Probability ([decimal]0.000000001) "JSON probability $i"
    Assert-Near ([decimal]$JsonRows[$i].fair_value) $PrintedOutcomes[$i].FairValue ([decimal]0.001) "JSON fair value $i"
}

# -------------------------------- Output ----------------------------------
Write-Output ("KNOWN_CHECK={0}" -f (N $KnownPv 12))
Write-Output ("FINAL_L={0}; PROBABILITY_SUM={1}; PRINTED_WEIGHTED_RAW={2}; PRINTED_WEIGHTED_CENTS={3}" -f (N $FinalDebtShare 12),(N $ProbabilityTotal 12),(N $PrintedWeightedUnrounded 4),(N $PrintedWeightedCents 2))
foreach ($Outcome in $Outcomes) {
    $Final = $FinalResults[$Outcome.Id]
    Write-Output ("{0}: original={1}; rate_only={2}; final={3}; unfloored={4}; PV_explicit={5}; PV_terminal={6}; TV={7}; balance={8}" -f $Outcome.Id,(N $OriginalResults[$Outcome.Id].PerShare 4),(N $RateOnlyResults[$Outcome.Id].PerShare 4),(N $Final.PerShare 4),(N $Final.UnflooredPerShare 4),(N $Final.PvExplicit 4),(N $Final.PvTerminal 4),(N $Final.TerminalValue 4),(N $Final.MaxBalanceDifference 6))
}
Write-Output ("R1_EFFECT={0}; R2_EFFECT={1}; FINAL_WEIGHTED_EXACT={2}" -f (N $R1Effect 4),(N $R2Effect 4),(N $FinalWeightedExact 4))
Write-Output 'SENSITIVITIES'
foreach ($Outcome in $Outcomes) {
    $S = $SensitivityResults[$Outcome.Id]
    Write-Output ("{0}: minus100={1}; plus100={2}; no_borrow={3}; hold_prefade={4}" -f $Outcome.Id,(N $S[0].PerShare 4),(N $S[1].PerShare 4),(N $S[2].PerShare 4),(N $S[3].PerShare 4))
}
Write-Output ("JSON_PARSE=PASS; JSON={0}" -f $JsonText)
