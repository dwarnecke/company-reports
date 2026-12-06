# Independent refutation audit of the NBIS model.
# Valuation date: 2026-11-24. USD millions except per-share values.
# All valuation arithmetic is [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs: reported and common
# -----------------------------
[decimal]$Treasury10Y = 0.0491d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$R = $Treasury10Y + $EquityRiskPremium
[decimal]$G = 0.0404d
[decimal]$TaxRate = 0.258d

[decimal]$ModelShares = 323.387949d
[decimal]$November18RsuGrant = 0.010795d
[decimal]$CorrectedShares = $ModelShares + $November18RsuGrant

[decimal]$ReportedCash = 7425.6d
[decimal]$OctoberOperatingAdvance = 230.6d
[decimal]$AdjustedCash = $ReportedCash - $OctoberOperatingAdvance
[decimal]$MinimumOperatingCash = 1500.0d
[decimal]$Investments = 1603.9d
[decimal]$ExcessAssets = $AdjustedCash - $MinimumOperatingCash + $Investments
[decimal]$Debt = 14162.8d
[decimal]$Equity = 12298.2d
[decimal]$SeptemberExcessAssets = $ReportedCash - $MinimumOperatingCash + $Investments
[decimal]$SeptemberInvestedCapital = $Debt + $Equity - $SeptemberExcessAssets
[decimal]$L = $Debt / $SeptemberInvestedCapital
[decimal]$OpeningInvestedCapital = $Debt + $Equity - $ExcessAssets
[decimal]$OpeningNowc = -5869.9d
[decimal]$OpeningFixedCapital = $OpeningInvestedCapital - $OpeningNowc
[decimal]$OpeningNol = 140.6d

# TTM recomputation: FY2025 + 9M26 - 9M25.
$TtmInputs = [ordered]@{
    Revenue = [decimal[]]@(529.8d, 1962.1d, 302.1d)
    Ebit = [decimal[]]@(-611.7d, -253.5d, -361.7d)
    NetIncomeContinuing = [decimal[]]@(9.8d, 393.3d, 278.6d)
    Da = [decimal[]]@(417.9d, 826.4d, 223.3d)
    Capex = [decimal[]]@(4066.0d, 15430.7d, 2010.0d)
    Sbc = [decimal[]]@(83.2d, 196.5d, 58.3d)
}
[decimal[]]$WcFy25 = @(-714.6d,-17.8d,-29.0d,1565.8d,-339.2d,-101.8d)
[decimal[]]$Wc9m26 = @(-3333.9d,-119.0d,-116.4d,7829.0d,-842.3d,-32.8d)
[decimal[]]$Wc9m25 = @(-81.8d,-5.9d,-54.4d,-0.7d,-172.3d,-109.0d)

# Period 1 is 2026-11-25 through 2027-11-24. The model prorated revenue but not capex.
[decimal]$Fy26CapexGuidance = 27000.0d
[decimal]$NineMonth26Capex = 15430.7d
[decimal]$Fy27CapexGuidanceMid = 42500.0d
[decimal]$RemainingFy26Capex = ($Fy26CapexGuidance - $NineMonth26Capex) * 37d / 92d
[decimal]$Period1Fy27Capex = $Fy27CapexGuidanceMid * 328d / 365d
[decimal]$CorrectedPeriod1Capex = $RemainingFy26Capex + $Period1Fy27Capex

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated platform'; Probability=0.30d
        AiP1=11650.0d; AiGrowth=[decimal[]]@(0d,0.40d,0.28d,0.20d,0.15d,0.11d,0.08d,0.065d,0.055d,0.05d)
        AvrideP1=25.0d; AvrideGrowth=[decimal[]]@(0d,0.50d,0.40d,0.30d,0.25d,0.20d,0.15d,0.10d,0.08d,0.06d)
        TripleTenP1=50.0d; TripleTenGrowth=[decimal[]]@(0d,0.10d,0.10d,0.08d,0.07d,0.06d,0.05d,0.05d,0.04d,0.04d)
        Elimination=0.005d
        Margin=[decimal[]]@(-0.02d,0.04d,0.10d,0.15d,0.19d,0.21d,0.22d,0.22d,0.22d,0.22d)
        Da=[decimal[]]@(0.36d,0.32d,0.28d,0.24d,0.21d,0.19d,0.18d,0.17d,0.165d,0.16d)
        Capex=[decimal[]]@(3.643d,1.50d,0.90d,0.60d,0.45d,0.35d,0.28d,0.24d,0.21d,0.19d)
        Nowc=[decimal[]]@(-0.90d,-0.75d,-0.58d,-0.43d,-0.32d,-0.23d,-0.17d,-0.13d,-0.10d,-0.08d)
        Other=[decimal[]]@(0.020d,0.020d,0.020d,0.020d,0.015d,0.015d,0.012d,0.010d,0.010d,0.010d)
        Interest=0.055d; TerminalR=0.15d; DurableMoat=$true; GuidanceCapex=$true
    },
    [pscustomobject]@{
        Id='O2'; Name='Capacity supplier'; Probability=0.45d
        AiP1=11000.0d; AiGrowth=[decimal[]]@(0d,0.30d,0.20d,0.14d,0.10d,0.08d,0.065d,0.055d,0.048d,0.045d)
        AvrideP1=20.0d; AvrideGrowth=[decimal[]]@(0d,0.40d,0.30d,0.25d,0.20d,0.15d,0.10d,0.08d,0.06d,0.04d)
        TripleTenP1=45.0d; TripleTenGrowth=[decimal[]]@(0d,0.05d,0.05d,0.05d,0.04d,0.04d,0.04d,0.03d,0.03d,0.03d)
        Elimination=0.005d
        Margin=[decimal[]]@(-0.05d,0.00d,0.04d,0.07d,0.09d,0.095d,0.09d,0.085d,0.08d,0.08d)
        Da=[decimal[]]@(0.38d,0.36d,0.33d,0.30d,0.28d,0.27d,0.26d,0.255d,0.25d,0.245d)
        Capex=[decimal[]]@(3.860d,1.50d,0.90d,0.60d,0.45d,0.35d,0.28d,0.24d,0.22d,0.21d)
        Nowc=[decimal[]]@(-0.90d,-0.75d,-0.58d,-0.43d,-0.32d,-0.23d,-0.16d,-0.11d,-0.07d,-0.05d)
        Other=[decimal[]]@(0.005d,0.005d,0.005d,0d,0d,0d,0d,0d,0d,0d)
        Interest=0.060d; TerminalR=$R; DurableMoat=$false; GuidanceCapex=$true
    },
    [pscustomobject]@{
        Id='O3'; Name='Buildout stumble'; Probability=0.20d
        AiP1=6500.0d; AiGrowth=[decimal[]]@(0d,-0.10d,0.05d,0.08d,0.07d,0.06d,0.05d,0.045d,0.04d,0.035d)
        AvrideP1=10.0d; AvrideGrowth=[decimal[]]@(0d,0d,0.05d,0.05d,0.05d,0.05d,0.05d,0.04d,0.04d,0.04d)
        TripleTenP1=35.0d; TripleTenGrowth=[decimal[]]@(0d,0d,0d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d)
        Elimination=0.005d
        Margin=[decimal[]]@(-0.25d,-0.30d,-0.15d,-0.05d,0d,0.02d,0.03d,0.03d,0.03d,0.03d)
        Da=[decimal[]]@(0.50d,0.55d,0.50d,0.45d,0.40d,0.36d,0.33d,0.31d,0.30d,0.29d)
        Capex=[decimal[]]@(3.455d,0.80d,0.50d,0.40d,0.35d,0.32d,0.30d,0.28d,0.26d,0.25d)
        Nowc=[decimal[]]@(-0.50d,-0.30d,-0.15d,-0.08d,-0.02d,0.01d,0.03d,0.04d,0.05d,0.05d)
        Other=[decimal[]]@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        Interest=0.080d; TerminalR=$R; DurableMoat=$false; GuidanceCapex=$false
    }
)

function Get-SumDecimal {
    param([decimal[]]$Values)
    [decimal]$Total = 0d
    foreach ($Value in $Values) { $Total += $Value }
    return $Total
}

function Get-Tax {
    param([decimal]$Pretax, [decimal]$Nol)
    [decimal]$Tax = 0d
    [decimal]$ClosingNol = $Nol
    if ($Pretax -lt 0d) {
        $ClosingNol += -$Pretax
    }
    elseif ($Pretax -gt 0d) {
        [decimal]$Limit = $Pretax
        if ($Pretax -gt 1d) { $Limit = 1d + 0.5d * ($Pretax - 1d) }
        [decimal]$Offset = $Limit
        if ($Nol -lt $Limit) { $Offset = $Nol }
        [decimal]$Taxable = $Pretax - $Offset
        $Tax = $Taxable * $TaxRate
        $ClosingNol -= $Offset
    }
    return [pscustomobject]@{ Tax=$Tax; Nol=$ClosingNol }
}

function Get-Value {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate = $R,
        [decimal]$ShareCount = $CorrectedShares,
        [switch]$CorrectCapexTiming,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )
    [decimal]$Ai = $Outcome.AiP1
    [decimal]$Avride = $Outcome.AvrideP1
    [decimal]$TripleTen = $Outcome.TripleTenP1
    [decimal]$OpeningDebt = $Debt
    [decimal]$PriorNowc = $OpeningNowc
    [decimal]$FixedCapital = $OpeningFixedCapital
    [decimal]$Nol = $OpeningNol
    [decimal]$PvForecast = 0d
    [decimal]$DiscountFactor = 1d
    [decimal]$DiscountStep = 1d / (1d + $Rate)
    [decimal]$MaxBalanceError = 0d
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $Ai *= 1d + $Outcome.AiGrowth[$i]
            $Avride *= 1d + $Outcome.AvrideGrowth[$i]
            $TripleTen *= 1d + $Outcome.TripleTenGrowth[$i]
        }
        [decimal]$Revenue = ($Ai + $Avride + $TripleTen) * (1d - $Outcome.Elimination)
        [decimal]$Margin = $Outcome.Margin[$i]
        [decimal]$DaRatio = $Outcome.Da[$i]
        [decimal]$CapexRatio = $Outcome.Capex[$i]
        [decimal]$NowcRatio = $Outcome.Nowc[$i]
        if ($HoldPreFadeRatios -and $i -gt 3) {
            $Margin = $Outcome.Margin[3]
            $DaRatio = $Outcome.Da[3]
            $CapexRatio = $Outcome.Capex[3]
            $NowcRatio = $Outcome.Nowc[3]
        }
        [decimal]$Ebit = $Revenue * $Margin
        [decimal]$Da = $Revenue * $DaRatio
        [decimal]$Interest = $OpeningDebt * $Outcome.Interest
        [decimal]$Pretax = $Ebit - $Interest
        $TaxResult = Get-Tax -Pretax $Pretax -Nol $Nol
        [decimal]$Tax = $TaxResult.Tax
        $Nol = $TaxResult.Nol
        [decimal]$NetIncome = $Pretax - $Tax

        [decimal]$Capex = $Revenue * $CapexRatio
        if ($CorrectCapexTiming -and $Outcome.GuidanceCapex -and $i -eq 0) {
            $Capex = $CorrectedPeriod1Capex
        }
        [decimal]$Nowc = $Revenue * $NowcRatio
        [decimal]$WcInvestment = $Nowc - $PriorNowc
        [decimal]$OtherReinvestment = $Revenue * $Outcome.Other[$i]
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = 0d
        if (-not $NoNewBorrowing) { $NetBorrowing = $L * $NetInvestment }
        if ($OpeningDebt + $NetBorrowing -lt 0d) { $NetBorrowing = -$OpeningDebt }
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WcInvestment - $OtherReinvestment + $NetBorrowing

        [decimal]$ClosingDebt = $OpeningDebt + $NetBorrowing
        $FixedCapital += $Capex - $Da + $OtherReinvestment
        [decimal]$InvestedCapital = $FixedCapital + $Nowc
        [decimal]$OwnersCapital = $InvestedCapital - $ClosingDebt
        [decimal]$BalanceError = $InvestedCapital - $ClosingDebt - $OwnersCapital
        if ($BalanceError -lt 0d) { $BalanceError = -$BalanceError }
        if ($BalanceError -gt $MaxBalanceError) { $MaxBalanceError = $BalanceError }

        $DiscountFactor *= $DiscountStep
        [decimal]$Pv = $OwnerCashFlow * $DiscountFactor
        $PvForecast += $Pv
        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; Ebit=$Ebit; Da=$Da; Interest=$Interest; Tax=$Tax
            NetIncome=$NetIncome; Capex=$Capex; Nowc=$Nowc; WcInvestment=$WcInvestment
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; Debt=$ClosingDebt
            InvestedCapital=$InvestedCapital; OwnersCapital=$OwnersCapital; BalanceError=$BalanceError
            DiscountFactor=$DiscountFactor; Pv=$Pv
        }
        $OpeningDebt = $ClosingDebt
        $PriorNowc = $Nowc
    }

    $Last = $Rows[-1]
    [decimal]$P11Revenue = $Last.Revenue * (1d + $G)
    [decimal]$P11Ebit = $P11Revenue * $Last.Ebit / $Last.Revenue
    [decimal]$P11Nopat = $P11Ebit * (1d - $TaxRate)
    [decimal]$TerminalR = $Outcome.TerminalR
    if (-not $Outcome.DurableMoat) { $TerminalR = $Rate }
    [decimal]$P11NetInvestment = ($G / $TerminalR) * $P11Nopat
    [decimal]$P11Pretax = $P11Ebit - $Last.Debt * $Outcome.Interest
    [decimal]$P11Tax = 0d
    if ($P11Pretax -gt 0d) { $P11Tax = $P11Pretax * $TaxRate }
    [decimal]$P11NetIncome = $P11Pretax - $P11Tax
    [decimal]$P11Borrowing = 0d
    if (-not $NoNewBorrowing) { $P11Borrowing = $L * $P11NetInvestment }
    [decimal]$P11OwnerCashFlow = $P11NetIncome - $P11NetInvestment + $P11Borrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($Rate - $G)
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactor
    [decimal]$UnflooredEquity = $PvForecast + $PvTerminal + $ExcessAssets
    [decimal]$EquityValue = $UnflooredEquity
    if ($EquityValue -lt 0d) { $EquityValue = 0d }
    [decimal]$TerminalIdentityError = $P11NetInvestment - (($G / $TerminalR) * $P11Nopat)
    if ($TerminalIdentityError -lt 0d) { $TerminalIdentityError = -$TerminalIdentityError }

    return [pscustomobject]@{
        Id=$Outcome.Id; Rows=$Rows; PvForecast=$PvForecast; PvTerminal=$PvTerminal
        TerminalValue=$TerminalValue; P11Nopat=$P11Nopat; P11NetInvestment=$P11NetInvestment
        P11OwnerCashFlow=$P11OwnerCashFlow; TerminalR=$TerminalR
        UnflooredEquity=$UnflooredEquity; Equity=$EquityValue
        UnflooredPerShare=$UnflooredEquity/$ShareCount; PerShare=$EquityValue/$ShareCount
        MaxBalanceError=$MaxBalanceError; TerminalIdentityError=$TerminalIdentityError
    }
}

# Known repeated-multiplication check.
[decimal]$KnownFactor = 1d
[decimal]$KnownStep = 1d / 1.10d
$KnownFactor *= $KnownStep
$KnownFactor *= $KnownStep
[decimal]$KnownPv = 100d * $KnownFactor
if ($KnownPv -ne 82.64462809917355371900826446d) { throw "Known PV check failed: $KnownPv" }

# Recompute trailing baseline.
$Ttm = [ordered]@{}
foreach ($Key in $TtmInputs.Keys) {
    $Values = $TtmInputs[$Key]
    $Ttm[$Key] = $Values[0] + $Values[1] - $Values[2]
}
[decimal]$WcFy25Sum = Get-SumDecimal $WcFy25
[decimal]$Wc9m26Sum = Get-SumDecimal $Wc9m26
[decimal]$Wc9m25Sum = Get-SumDecimal $Wc9m25
[decimal]$TtmWcInvestment = -($WcFy25Sum + $Wc9m26Sum - $Wc9m25Sum)

$Modeled = @{}
$CapexCorrectedOldShares = @{}
$Corrected = @{}
$Sensitivities = @{}
foreach ($Outcome in $Outcomes) {
    $Modeled[$Outcome.Id] = Get-Value -Outcome $Outcome -ShareCount $ModelShares
    $CapexCorrectedOldShares[$Outcome.Id] = Get-Value -Outcome $Outcome -ShareCount $ModelShares -CorrectCapexTiming
    $Corrected[$Outcome.Id] = Get-Value -Outcome $Outcome -ShareCount $CorrectedShares -CorrectCapexTiming
    $Sensitivities[$Outcome.Id] = [pscustomobject]@{
        Minus100=(Get-Value -Outcome $Outcome -Rate ($R - 0.01d) -ShareCount $CorrectedShares -CorrectCapexTiming).PerShare
        Plus100=(Get-Value -Outcome $Outcome -Rate ($R + 0.01d) -ShareCount $CorrectedShares -CorrectCapexTiming).PerShare
        NoBorrow=(Get-Value -Outcome $Outcome -ShareCount $CorrectedShares -CorrectCapexTiming -NoNewBorrowing).PerShare
        HoldRatios=(Get-Value -Outcome $Outcome -ShareCount $CorrectedShares -CorrectCapexTiming -HoldPreFadeRatios).PerShare
    }
}

# O4 recovery recomputation.
[decimal]$Recovery = $AdjustedCash + 1215.5d*0.80d + 4039.9d*0.70d + 843.4d*0.25d +
    19341.9d*0.35d + 2134.3d*0d + 1603.9d*0.60d + 687.6d*0d + (1412.5d+$OctoberOperatingAdvance)*0.20d
[decimal]$Claims = 16478.0d + 779.0d + 68.4d + 9409.2d + 1768.8d + 228.7d + 1500.0d
[decimal]$UnflooredRecovery = $Recovery - $Claims
[decimal]$RecoveryEquity = $UnflooredRecovery
if ($RecoveryEquity -lt 0d) { $RecoveryEquity = 0d }
[decimal]$RecoveryPerShare = $RecoveryEquity / $CorrectedShares

[decimal]$Probability = 0.05d
[decimal]$ModeledWeighted = 0d
[decimal]$CapexCorrectedWeighted = 0d
[decimal]$CorrectedWeighted = 0d
foreach ($Outcome in $Outcomes) {
    $Probability += $Outcome.Probability
    $ModeledWeighted += $Outcome.Probability * $Modeled[$Outcome.Id].PerShare
    $CapexCorrectedWeighted += $Outcome.Probability * $CapexCorrectedOldShares[$Outcome.Id].PerShare
    $CorrectedWeighted += $Outcome.Probability * $Corrected[$Outcome.Id].PerShare
}
$CorrectedWeighted += 0.05d * $RecoveryPerShare

"KNOWN|PV100-2Y-10pct={0:N14}" -f $KnownPv
"TTM|Revenue={0:N1}|EBIT={1:N1}|NI continuing={2:N1}|D&A={3:N1}|Capex={4:N1}|WC investment={5:N1}|SBC={6:N1}" -f $Ttm.Revenue,$Ttm.Ebit,$Ttm.NetIncomeContinuing,$Ttm.Da,$Ttm.Capex,$TtmWcInvestment,$Ttm.Sbc
"CHECKS|r={0:P4}|probability={1:N2}|model shares={2:N6}|corrected shares={3:N6}|P1 capex bridge={4:N3}|remaining FY26={5:N3}|FY27 portion={6:N3}" -f $R,$Probability,$ModelShares,$CorrectedShares,$CorrectedPeriod1Capex,$RemainingFy26Capex,$Period1Fy27Capex

foreach ($Outcome in $Outcomes) {
    $M = $Modeled[$Outcome.Id]
    $R1 = $CapexCorrectedOldShares[$Outcome.Id]
    $C = $Corrected[$Outcome.Id]
    "VALUE|{0}|modeled={1:N6}|modeled unfloored={2:N6}|after R1={3:N6}|after R1 unfloored={4:N6}|corrected={5:N6}|corrected unfloored={6:N6}|PV forecast={7:N3}|PV terminal={8:N3}|P1 capex={9:N3}|P1 owner CF={10:N3}|max BS error={11:N12}|terminal identity error={12:N12}" -f $Outcome.Id,$M.PerShare,$M.UnflooredPerShare,$R1.PerShare,$R1.UnflooredPerShare,$C.PerShare,$C.UnflooredPerShare,$C.PvForecast,$C.PvTerminal,$C.Rows[0].Capex,$C.Rows[0].OwnerCashFlow,$C.MaxBalanceError,$C.TerminalIdentityError
    $S = $Sensitivities[$Outcome.Id]
    "SENS|{0}|minus100={1:N6}|plus100={2:N6}|no borrow={3:N6}|hold P4={4:N6}" -f $Outcome.Id,$S.Minus100,$S.Plus100,$S.NoBorrow,$S.HoldRatios
}

"RECOVERY|gross={0:N3}|claims={1:N3}|unfloored={2:N3}|unfloored per share={3:N6}|floored per share={4:N6}" -f $Recovery,$Claims,$UnflooredRecovery,($UnflooredRecovery/$CorrectedShares),$RecoveryPerShare
"WEIGHTED|modeled={0:N6}|after R1={1:N6}|corrected={2:N6}|R1 effect={3:N6}|R2 effect={4:N6}" -f $ModeledWeighted,$CapexCorrectedWeighted,$CorrectedWeighted,($CapexCorrectedWeighted-$ModeledWeighted),($CorrectedWeighted-$CapexCorrectedWeighted)
