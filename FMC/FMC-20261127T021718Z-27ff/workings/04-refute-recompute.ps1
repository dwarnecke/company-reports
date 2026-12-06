# FMC Corporation refutation-stage independent recomputation
# Valuation date: 2026-11-26
# Units: USD millions except per-share values and rates
# Inputs are restated from the model-stage driver schedules. All arithmetic is
# [decimal], and discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---- Valuation and opening-balance inputs ----
[decimal]$Treasury10Y = 0.0485
[decimal]$EquityRiskPremium = 0.0441
[decimal]$BaseRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0200
[decimal]$Shares = 156.0
[decimal]$ExcessAssets = 0.0
[decimal]$OpeningDebt = 4177.7
[decimal]$OpeningEquity = 9.5
[decimal]$OpeningNOA = $OpeningDebt + $OpeningEquity
[decimal]$OpeningNWC = 1131.6
[decimal]$OriginalO2ReturnSpread = 0.1000 - $BaseRate

# Reported baseline inputs. TTM = FY2025 + 9M2026 - 9M2025.
$FY2025 = [ordered]@{Revenue=[decimal]3467.4; OperatingIncome=[decimal]-1628.3; NetIncome=[decimal]-2238.9; DA=[decimal]173.6; Capex=[decimal]96.3; SBC=[decimal]24.0; AcquisitionCash=[decimal]2.5; AR=[decimal]228.4; Guarantees=[decimal]-39.8; Advances=[decimal]-1.8; Rebates=[decimal]-58.9; Inventory=[decimal]-156.3; Payables=[decimal]20.1}
$NineMonths2026 = [ordered]@{Revenue=[decimal]1731.6; OperatingIncome=[decimal]-1312.9; NetIncome=[decimal]-2534.8; DA=[decimal]124.0; Capex=[decimal]29.7; SBC=[decimal]18.0; AcquisitionCash=[decimal]0.6; AR=[decimal]193.4; Guarantees=[decimal]5.8; Advances=[decimal]-452.6; Rebates=[decimal]93.8; Inventory=[decimal]-194.3; Payables=[decimal]-60.7}
$NineMonths2025 = [ordered]@{Revenue=[decimal]2384.1; OperatingIncome=[decimal]-211.7; NetIncome=[decimal]-518.1; DA=[decimal]130.5; Capex=[decimal]70.3; SBC=[decimal]17.9; AcquisitionCash=[decimal]2.1; AR=[decimal]-311.6; Guarantees=[decimal]-42.8; Advances=[decimal]-453.8; Rebates=[decimal]342.5; Inventory=[decimal]-146.6; Payables=[decimal]-28.2}

# Distress inputs restated from the model stage.
[decimal]$SecuredDebtAtPar = 1200.0
[decimal]$OtherDebtRecovery = 0.15

# P1 revenue cohorts were independently rebuilt from the 35/92 Q4 bridge and
# 330/365 of the respective 2027 outcome revenue.
[decimal]$Q4Revenue = 1090.0
[decimal]$BridgeQ4 = $Q4Revenue * 35.0 / 92.0
[decimal]$BridgeO1 = $BridgeQ4 + 3400.0 * 330.0 / 365.0
[decimal]$BridgeO2 = $BridgeQ4 + 3550.0 * 330.0 / 365.0
[decimal]$BridgeO3 = $BridgeQ4 + 2950.0 * 330.0 / 365.0

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Channel reset'; Probability=[decimal]0.40
        MatureP1=[decimal]1050.0; NewP1=[decimal]300.0; OtherP1=$BridgeO1-1350.0
        MatureGrowth=[decimal[]]@(0,-0.04,-0.04,-0.03,-0.03,-0.02,-0.02,-0.02,-0.02,-0.02)
        NewGrowth=[decimal[]]@(0,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04)
        OtherGrowth=[decimal[]]@(0,0.04,0.04,0.03,0.03,0.025,0.025,0.025,0.023,0.022)
        Gross=[decimal[]]@(0.405,0.410,0.415,0.420,0.420,0.420,0.420,0.420,0.420,0.420)
        RD=[decimal[]]@(0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        SGA=[decimal[]]@(0.134,0.133,0.133,0.135,0.135,0.135,0.135,0.135,0.135,0.135)
        DA=[decimal[]]@(0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040,0.040)
        Capex=[decimal[]]@(0.030,0.032,0.035,0.037,0.040,0.040,0.040,0.040,0.040,0.040)
        NWC=[decimal[]]@(0.220,0.210,0.200,0.195,0.190,0.190,0.190,0.190,0.190,0.190)
        Tax=[decimal[]]@(0.13,0.14,0.16,0.18,0.20,0.21,0.21,0.21,0.21,0.21)
        Interest=[decimal[]]@(0.067,0.068,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070)
        OtherReinvestment=[decimal[]]@(-216,130,110,100,90,80,80,80,80,80)
        ScheduledBorrowing=[decimal[]]@(-366,-100,-100,-100,-100,0,0,0,0,0)
        LenderShare=[decimal]0.25; OriginalReturnSpread=[decimal]0.0
    },
    [pscustomobject]@{
        Id='O2'; Name='Portfolio renewal'; Probability=[decimal]0.20
        MatureP1=[decimal]1050.0; NewP1=[decimal]375.0; OtherP1=$BridgeO2-1425.0
        MatureGrowth=[decimal[]]@(0,-0.03,-0.03,-0.02,-0.02,-0.01,-0.01,-0.01,-0.01,-0.01)
        NewGrowth=[decimal[]]@(0,0.35,0.30,0.25,0.20,0.18,0.15,0.12,0.10,0.08)
        OtherGrowth=[decimal[]]@(0,0.05,0.05,0.04,0.04,0.03,0.03,0.03,0.025,0.023)
        Gross=[decimal[]]@(0.410,0.420,0.430,0.435,0.440,0.445,0.445,0.445,0.445,0.445)
        RD=[decimal[]]@(0.075,0.075,0.075,0.075,0.074,0.073,0.073,0.073,0.073,0.073)
        SGA=[decimal[]]@(0.130,0.130,0.130,0.128,0.128,0.132,0.132,0.132,0.132,0.132)
        DA=[decimal[]]@(0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040,0.040)
        Capex=[decimal[]]@(0.035,0.040,0.042,0.045,0.045,0.045,0.045,0.045,0.045,0.045)
        NWC=[decimal[]]@(0.220,0.210,0.200,0.190,0.185,0.180,0.180,0.180,0.180,0.180)
        Tax=[decimal[]]@(0.13,0.14,0.15,0.16,0.17,0.18,0.19,0.20,0.21,0.21)
        Interest=[decimal[]]@(0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        OtherReinvestment=[decimal[]]@(-216,130,110,100,90,80,80,80,80,80)
        ScheduledBorrowing=[decimal[]]@(-366,-150,-150,-150,-150,0,0,0,0,0)
        LenderShare=[decimal]0.35; OriginalReturnSpread=$OriginalO2ReturnSpread
    },
    [pscustomobject]@{
        Id='O3'; Name='Generic decline'; Probability=[decimal]0.30
        MatureP1=[decimal]900.0; NewP1=[decimal]250.0; OtherP1=$BridgeO3-1150.0
        MatureGrowth=[decimal[]]@(0,-0.12,-0.10,-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02)
        NewGrowth=[decimal[]]@(0,0.10,0.08,0.06,0.05,0.04,0.03,0.03,0.02,0.02)
        OtherGrowth=[decimal[]]@(0,-0.02,-0.02,-0.01,0,0.01,0.015,0.02,0.02,0.02)
        Gross=[decimal[]]@(0.380,0.370,0.365,0.365,0.370,0.375,0.380,0.380,0.380,0.380)
        RD=[decimal[]]@(0.065,0.063,0.060,0.058,0.057,0.056,0.055,0.055,0.055,0.055)
        SGA=[decimal[]]@(0.150,0.153,0.155,0.155,0.153,0.153,0.150,0.150,0.150,0.150)
        DA=[decimal[]]@(0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040,0.040)
        Capex=[decimal[]]@(0.025,0.025,0.027,0.030,0.032,0.035,0.035,0.035,0.035,0.035)
        NWC=[decimal[]]@(0.250,0.260,0.270,0.270,0.260,0.255,0.250,0.250,0.250,0.250)
        Tax=[decimal[]]@(0.13,0.13,0.14,0.15,0.17,0.19,0.21,0.21,0.21,0.21)
        Interest=[decimal[]]@(0.067,0.072,0.075,0.080,0.080,0.080,0.080,0.080,0.080,0.080)
        OtherReinvestment=[decimal[]]@(-196,160,150,140,130,120,110,100,100,100)
        ScheduledBorrowing=[decimal[]]@(-366,0,0,0,0,0,0,0,0,0)
        LenderShare=[decimal]0.00; OriginalReturnSpread=[decimal]0.0
    }
)

function Get-Value {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [switch]$CorrectTerminalLegacy,
        [switch]$CorrectO2Moat,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$mature = $Outcome.MatureP1
    [decimal]$newActive = $Outcome.NewP1
    [decimal]$otherRevenue = $Outcome.OtherP1
    [decimal]$debt = $OpeningDebt
    [decimal]$priorNWC = $OpeningNWC
    [decimal]$noa = $OpeningNOA
    [decimal]$discountFactor = 1.0
    [decimal]$onePeriodFactor = 1.0 / (1.0 + $DiscountRate)
    [decimal]$pvExplicit = 0.0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $mature *= 1.0 + $Outcome.MatureGrowth[$i]
            $newActive *= 1.0 + $Outcome.NewGrowth[$i]
            $otherRevenue *= 1.0 + $Outcome.OtherGrowth[$i]
        }
        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 5) { $ratioIndex = 4 }

        [decimal]$revenue = $mature + $newActive + $otherRevenue
        [decimal]$da = $revenue * $Outcome.DA[$ratioIndex]
        [decimal]$ebit = $revenue * ($Outcome.Gross[$ratioIndex] - $Outcome.RD[$ratioIndex] - $Outcome.SGA[$ratioIndex] - $Outcome.DA[$ratioIndex])
        [decimal]$interest = $debt * $Outcome.Interest[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0.0
        if ($pretax -gt 0) { $tax = $pretax * $Outcome.Tax[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$capex = $revenue * $Outcome.Capex[$ratioIndex]
        [decimal]$nwc = $revenue * $Outcome.NWC[$ratioIndex]
        [decimal]$wcInvestment = $nwc - $priorNWC
        [decimal]$otherInvestment = $Outcome.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowing = $Outcome.ScheduledBorrowing[$i]
        if ($i -ge 5 -and $netInvestment -gt 0) { $borrowing = $Outcome.LenderShare * $netInvestment }
        if ($NoNewBorrowing -and $borrowing -gt 0) { $borrowing = 0.0 }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $borrowing

        $debt += $borrowing
        $noa += $netInvestment
        [decimal]$equity = $noa - $debt
        [decimal]$balanceCheck = $noa - $debt - $equity
        $discountFactor *= $onePeriodFactor
        $pvExplicit += $ownerCash * $discountFactor
        $rows += [pscustomobject]@{Period=$i+1; Revenue=$revenue; EBIT=$ebit; NetIncome=$netIncome; DA=$da; Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherInvestment; NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCash=$ownerCash; NOA=$noa; Debt=$debt; Equity=$equity; BalanceCheck=$balanceCheck}
        $priorNWC = $nwc
    }

    $last = $rows[9]
    [decimal]$returnSpread = $Outcome.OriginalReturnSpread
    if ($CorrectO2Moat -and $Outcome.Id -eq 'O2') { $returnSpread = 0.0 }
    [decimal]$returnOnNewCapital = $DiscountRate + $returnSpread
    [decimal]$p11Revenue = $last.Revenue * (1.0 + $TerminalGrowth)
    [decimal]$p10EBITMargin = $last.EBIT / $last.Revenue
    [decimal]$p11EBIT = $p11Revenue * $p10EBITMargin
    [decimal]$p11Interest = $last.Debt * $Outcome.Interest[9]
    [decimal]$p11Pretax = $p11EBIT - $p11Interest
    [decimal]$p11Tax = 0.0
    if ($p11Pretax -gt 0) { $p11Tax = $p11Pretax * $Outcome.Tax[9] }
    [decimal]$p11NetIncome = $p11Pretax - $p11Tax
    [decimal]$p11NOPAT = $p11EBIT * (1.0 - $Outcome.Tax[9])
    [decimal]$growthNetInvestment = ($TerminalGrowth / $returnOnNewCapital) * $p11NOPAT
    [decimal]$legacyCash = 0.0
    if ($CorrectTerminalLegacy) { $legacyCash = $Outcome.OtherReinvestment[9] * (1.0 + $TerminalGrowth) }
    [decimal]$totalNetInvestment = $growthNetInvestment + $legacyCash
    [decimal]$p11Borrowing = $Outcome.LenderShare * $totalNetInvestment
    if ($NoNewBorrowing) { $p11Borrowing = 0.0 }
    [decimal]$p11OwnerCash = $p11NetIncome - $totalNetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCash / ($DiscountRate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = $unflooredEquity
    if ($equityValue -lt 0) { $equityValue = 0.0 }

    [pscustomobject]@{
        Id=$Outcome.Id; Rows=$rows; R=$returnOnNewCapital; ReinvestmentShare=$TerminalGrowth/$returnOnNewCapital
        P11NOPAT=$p11NOPAT; GrowthNetInvestment=$growthNetInvestment; LegacyCash=$legacyCash; P11NetInvestment=$totalNetInvestment
        P11Borrowing=$p11Borrowing; P11OwnerCash=$p11OwnerCash; TerminalValue=$terminalValue; PVExplicit=$pvExplicit
        PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredEquity/$Shares; PerShare=$equityValue/$Shares
        MaxBalanceError=($rows | ForEach-Object { if ($_.BalanceCheck -lt 0) { -$_.BalanceCheck } else { $_.BalanceCheck } } | Measure-Object -Maximum).Maximum
    }
}

function N2([decimal]$x) { '{0:N2}' -f $x }
function P2([decimal]$x) { '{0:P2}' -f $x }
function Get-WCInvestment($Period) { -($Period.AR+$Period.Guarantees+$Period.Advances+$Period.Rebates+$Period.Inventory+$Period.Payables) }
function Get-TTM([decimal]$FY,[decimal]$CurrentNine,[decimal]$PriorNine) { $FY+$CurrentNine-$PriorNine }

# Required small known check.
[decimal]$knownFactor = 1.0 / 1.10
if ($knownFactor -lt 0.9090 -or $knownFactor -gt 0.9091) { throw 'Known decimal discount check failed.' }

$TTM = [ordered]@{
    Revenue=Get-TTM $FY2025.Revenue $NineMonths2026.Revenue $NineMonths2025.Revenue
    OperatingIncome=Get-TTM $FY2025.OperatingIncome $NineMonths2026.OperatingIncome $NineMonths2025.OperatingIncome
    NetIncome=Get-TTM $FY2025.NetIncome $NineMonths2026.NetIncome $NineMonths2025.NetIncome
    DA=Get-TTM $FY2025.DA $NineMonths2026.DA $NineMonths2025.DA
    Capex=Get-TTM $FY2025.Capex $NineMonths2026.Capex $NineMonths2025.Capex
    WCInvestment=Get-TTM (Get-WCInvestment $FY2025) (Get-WCInvestment $NineMonths2026) (Get-WCInvestment $NineMonths2025)
    SBC=Get-TTM $FY2025.SBC $NineMonths2026.SBC $NineMonths2025.SBC
    AcquisitionCash=Get-TTM $FY2025.AcquisitionCash $NineMonths2026.AcquisitionCash $NineMonths2025.AcquisitionCash
}
if ($TTM.Revenue -ne 2814.9 -or $TTM.WCInvestment -ne -217.6) { throw 'TTM baseline check failed.' }

$Original = @{}
$AfterR1 = @{}
$Corrected = @{}
$Sensitivities = @{}
$RejectedNoMoatTest = $null
foreach ($o in $Outcomes) {
    $Original[$o.Id] = Get-Value -Outcome $o -DiscountRate $BaseRate
    $AfterR1[$o.Id] = Get-Value -Outcome $o -DiscountRate $BaseRate -CorrectTerminalLegacy
    $Corrected[$o.Id] = Get-Value -Outcome $o -DiscountRate $BaseRate -CorrectTerminalLegacy
    $Sensitivities[$o.Id] = [pscustomobject]@{
        Minus100=Get-Value -Outcome $o -DiscountRate ($BaseRate-0.01) -CorrectTerminalLegacy
        Plus100=Get-Value -Outcome $o -DiscountRate ($BaseRate+0.01) -CorrectTerminalLegacy
        NoBorrow=Get-Value -Outcome $o -DiscountRate $BaseRate -CorrectTerminalLegacy -NoNewBorrowing
        HoldRatios=Get-Value -Outcome $o -DiscountRate $BaseRate -CorrectTerminalLegacy -HoldPreFadeRatios
    }
    if ($o.Id -eq 'O2') { $RejectedNoMoatTest = Get-Value -Outcome $o -DiscountRate $BaseRate -CorrectTerminalLegacy -CorrectO2Moat }
}

[decimal]$probabilitySum = ($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum + 0.10
if ($probabilitySum -ne 1.00) { throw 'Probabilities do not sum to one.' }
[decimal]$originalWeighted = 0.0
[decimal]$afterR1Weighted = 0.0
[decimal]$correctedWeighted = 0.0
foreach ($o in $Outcomes) {
    $originalWeighted += $o.Probability * $Original[$o.Id].PerShare
    $afterR1Weighted += $o.Probability * $AfterR1[$o.Id].PerShare
    $correctedWeighted += $o.Probability * $Corrected[$o.Id].PerShare
}

[decimal]$o4Recovery = $SecuredDebtAtPar + ($OpeningDebt-$SecuredDebtAtPar)*$OtherDebtRecovery
[decimal]$o4Unfloored = ($o4Recovery-$OpeningDebt)/$Shares

Write-Output ('CHECK known one-period 10% factor=' + $knownFactor)
Write-Output ('BASELINE TTM revenue=' + (N2 $TTM.Revenue) + '; operatingIncome=' + (N2 $TTM.OperatingIncome) + '; netIncome=' + (N2 $TTM.NetIncome) + '; DA=' + (N2 $TTM.DA) + '; capex=' + (N2 $TTM.Capex) + '; WCinvestment=' + (N2 $TTM.WCInvestment) + '; SBC=' + (N2 $TTM.SBC) + '; acquisitionCash=' + (N2 $TTM.AcquisitionCash))
Write-Output ('CHECK r=' + (P2 $BaseRate) + '; probability sum=' + (N2 $probabilitySum) + '; O4 unfloored/share=' + (N2 $o4Unfloored))
foreach ($o in $Outcomes) {
    $a=$Original[$o.Id]; $b=$AfterR1[$o.Id]; $c=$Corrected[$o.Id]; $s=$Sensitivities[$o.Id]
    Write-Output ("$($o.Id) ORIGINAL share=$(N2 $a.PerShare) unfloored=$(N2 $a.UnflooredPerShare) PVexplicit=$(N2 $a.PVExplicit) PVterminal=$(N2 $a.PVTerminal) R=$(P2 $a.R) maxBalanceError=$(N2 $a.MaxBalanceError)")
    Write-Output ("$($o.Id) AFTER_R1 share=$(N2 $b.PerShare) unfloored=$(N2 $b.UnflooredPerShare) legacy=$(N2 $b.LegacyCash) terminalNI=$(N2 $b.P11NetInvestment) terminalBorrowing=$(N2 $b.P11Borrowing) terminalOCF=$(N2 $b.P11OwnerCash)")
    Write-Output ("$($o.Id) CORRECTED share=$(N2 $c.PerShare) unfloored=$(N2 $c.UnflooredPerShare) R=$(P2 $c.R) reinvestShare=$(P2 $c.ReinvestmentShare) growthNI=$(N2 $c.GrowthNetInvestment) legacy=$(N2 $c.LegacyCash) totalNI=$(N2 $c.P11NetInvestment) terminalOCF=$(N2 $c.P11OwnerCash)")
    Write-Output ("$($o.Id) SENS minus100=$(N2 $s.Minus100.PerShare) plus100=$(N2 $s.Plus100.PerShare) noBorrow=$(N2 $s.NoBorrow.PerShare) holdRatios=$(N2 $s.HoldRatios.PerShare)")
}
Write-Output ('WEIGHTED original=' + (N2 $originalWeighted) + '; afterR1=' + (N2 $afterR1Weighted) + '; corrected=' + (N2 $correctedWeighted) + '; R1 effect=' + (N2 ($afterR1Weighted-$originalWeighted)) + '; R2 effect=' + (N2 ($correctedWeighted-$afterR1Weighted)))
Write-Output ('REJECTED O2 no-moat test share=' + (N2 $RejectedNoMoatTest.PerShare) + '; retained O2 share=' + (N2 $Corrected['O2'].PerShare))
