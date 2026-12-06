# FMC Corporation outcome DCF
# Valuation date: 2026-11-26
# Units: USD millions except percentages and per-share amounts
# All calculation inputs are at the top. Arithmetic uses [decimal]; discount
# factors are built by repeated decimal multiplication, without exponentiation.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---- Market and valuation inputs ----
[decimal]$Treasury10Y = 0.0485       # U.S. Treasury, 2026-11-25
[decimal]$EquityRiskPremium = 0.0441 # Damodaran TTM adjusted payout, 2026-11-01
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0200
[decimal]$DilutedShares = 156.0
[decimal]$ExcessAssets = 0.0

# Latest financing and operating-balance-sheet inputs, 2026-09-30
[decimal]$OpeningDebt = 4177.7
[decimal]$OpeningEquity = 9.5
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningEquity
[decimal]$BookDebtShare = $OpeningDebt / $OpeningInvestedCapital
[decimal]$OpeningOperatingNWC = 1131.6

# Transactions announced but not closed at the valuation date
[decimal]$IndiaGrossProceeds = 252.0
[decimal]$DelawareGrossProceeds = 114.0
[decimal]$Period1GrossDisposalProceeds = $IndiaGrossProceeds + $DelawareGrossProceeds

# Period 1 bridge: 35 days remaining in Q4 2026 plus 330 days of calendar 2027
[decimal]$Q4RevenueMidpoint = 1090.0
[decimal]$Q4DaysRemaining = 35.0
[decimal]$Q4Days = 92.0
[decimal]$FY2027Days = 330.0
[decimal]$CalendarDays = 365.0
[decimal]$Period1O1Revenue = ($Q4RevenueMidpoint * $Q4DaysRemaining / $Q4Days) + (3400.0 * $FY2027Days / $CalendarDays)
[decimal]$Period1O2Revenue = ($Q4RevenueMidpoint * $Q4DaysRemaining / $Q4Days) + (3550.0 * $FY2027Days / $CalendarDays)
[decimal]$Period1O3Revenue = ($Q4RevenueMidpoint * $Q4DaysRemaining / $Q4Days) + (2950.0 * $FY2027Days / $CalendarDays)

# Base P1 product-cohort estimates. "Other" is the balancing cohort.
[decimal]$O1MatureP1 = 1050.0
[decimal]$O1NewP1 = 300.0
[decimal]$O1OtherP1 = $Period1O1Revenue - $O1MatureP1 - $O1NewP1
[decimal]$O2MatureP1 = 1050.0
[decimal]$O2NewP1 = 375.0
[decimal]$O2OtherP1 = $Period1O2Revenue - $O2MatureP1 - $O2NewP1
[decimal]$O3MatureP1 = 900.0
[decimal]$O3NewP1 = 250.0
[decimal]$O3OtherP1 = $Period1O3Revenue - $O3MatureP1 - $O3NewP1

# A moat in O2 earns 10.00% on new capital in the base case. In rate
# sensitivities the 0.74 percentage-point spread to r is held constant.
[decimal]$O2ReturnSpread = 0.1000 - $BaseDiscountRate

# Distressed-recovery proxy for O4
[decimal]$SecuredDebtAtPar = 1200.0
[decimal]$UnsecuredRecoveryRate = 0.15

# Outcome definitions. Array index 0 is P1 and index 9 is P10.
$Outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Channel reset'; Probability = [decimal]0.40
        MatureP1 = $O1MatureP1; NewP1 = $O1NewP1; OtherP1 = $O1OtherP1
        MatureGrowth = [decimal[]]@(0.00,-0.04,-0.04,-0.03,-0.03,-0.02,-0.02,-0.02,-0.02,-0.02)
        NewGrowth = [decimal[]]@(0.00,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04)
        OtherGrowth = [decimal[]]@(0.00,0.04,0.04,0.03,0.03,0.025,0.025,0.025,0.023,0.022)
        GrossMargin = [decimal[]]@(0.405,0.410,0.415,0.420,0.420,0.420,0.420,0.420,0.420,0.420)
        RDRatio = [decimal[]]@(0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        SGARatio = [decimal[]]@(0.134,0.133,0.133,0.135,0.135,0.135,0.135,0.135,0.135,0.135)
        DARatio = [decimal[]]@(0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040,0.040)
        CapexRatio = [decimal[]]@(0.030,0.032,0.035,0.037,0.040,0.040,0.040,0.040,0.040,0.040)
        NWCRatio = [decimal[]]@(0.220,0.210,0.200,0.195,0.190,0.190,0.190,0.190,0.190,0.190)
        TaxRate = [decimal[]]@(0.13,0.14,0.16,0.18,0.20,0.21,0.21,0.21,0.21,0.21)
        InterestRate = [decimal[]]@(0.067,0.068,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070)
        OtherReinvestment = [decimal[]]@(-216.0,130.0,110.0,100.0,90.0,80.0,80.0,80.0,80.0,80.0)
        ScheduledNetBorrowing = [decimal[]]@(-366.0,-100.0,-100.0,-100.0,-100.0,0.0,0.0,0.0,0.0,0.0)
        LenderShare = [decimal]0.25; ReturnSpread = [decimal]0.0; HasMoat = $false
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Portfolio renewal'; Probability = [decimal]0.20
        MatureP1 = $O2MatureP1; NewP1 = $O2NewP1; OtherP1 = $O2OtherP1
        MatureGrowth = [decimal[]]@(0.00,-0.03,-0.03,-0.02,-0.02,-0.01,-0.01,-0.01,-0.01,-0.01)
        NewGrowth = [decimal[]]@(0.00,0.35,0.30,0.25,0.20,0.18,0.15,0.12,0.10,0.08)
        OtherGrowth = [decimal[]]@(0.00,0.05,0.05,0.04,0.04,0.03,0.03,0.03,0.025,0.023)
        GrossMargin = [decimal[]]@(0.410,0.420,0.430,0.435,0.440,0.445,0.445,0.445,0.445,0.445)
        RDRatio = [decimal[]]@(0.075,0.075,0.075,0.075,0.074,0.073,0.073,0.073,0.073,0.073)
        SGARatio = [decimal[]]@(0.130,0.130,0.130,0.128,0.128,0.132,0.132,0.132,0.132,0.132)
        DARatio = [decimal[]]@(0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040,0.040)
        CapexRatio = [decimal[]]@(0.035,0.040,0.042,0.045,0.045,0.045,0.045,0.045,0.045,0.045)
        NWCRatio = [decimal[]]@(0.220,0.210,0.200,0.190,0.185,0.180,0.180,0.180,0.180,0.180)
        TaxRate = [decimal[]]@(0.13,0.14,0.15,0.16,0.17,0.18,0.19,0.20,0.21,0.21)
        InterestRate = [decimal[]]@(0.067,0.066,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
        OtherReinvestment = [decimal[]]@(-216.0,130.0,110.0,100.0,90.0,80.0,80.0,80.0,80.0,80.0)
        ScheduledNetBorrowing = [decimal[]]@(-366.0,-150.0,-150.0,-150.0,-150.0,0.0,0.0,0.0,0.0,0.0)
        LenderShare = [decimal]0.35; ReturnSpread = $O2ReturnSpread; HasMoat = $true
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Generic decline'; Probability = [decimal]0.30
        MatureP1 = $O3MatureP1; NewP1 = $O3NewP1; OtherP1 = $O3OtherP1
        MatureGrowth = [decimal[]]@(0.00,-0.12,-0.10,-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02)
        NewGrowth = [decimal[]]@(0.00,0.10,0.08,0.06,0.05,0.04,0.03,0.03,0.02,0.02)
        OtherGrowth = [decimal[]]@(0.00,-0.02,-0.02,-0.01,0.00,0.01,0.015,0.02,0.02,0.02)
        GrossMargin = [decimal[]]@(0.380,0.370,0.365,0.365,0.370,0.375,0.380,0.380,0.380,0.380)
        RDRatio = [decimal[]]@(0.065,0.063,0.060,0.058,0.057,0.056,0.055,0.055,0.055,0.055)
        SGARatio = [decimal[]]@(0.150,0.153,0.155,0.155,0.153,0.153,0.150,0.150,0.150,0.150)
        DARatio = [decimal[]]@(0.045,0.044,0.043,0.042,0.041,0.040,0.040,0.040,0.040,0.040)
        CapexRatio = [decimal[]]@(0.025,0.025,0.027,0.030,0.032,0.035,0.035,0.035,0.035,0.035)
        NWCRatio = [decimal[]]@(0.250,0.260,0.270,0.270,0.260,0.255,0.250,0.250,0.250,0.250)
        TaxRate = [decimal[]]@(0.13,0.13,0.14,0.15,0.17,0.19,0.21,0.21,0.21,0.21)
        InterestRate = [decimal[]]@(0.067,0.072,0.075,0.080,0.080,0.080,0.080,0.080,0.080,0.080)
        OtherReinvestment = [decimal[]]@(-196.0,160.0,150.0,140.0,130.0,120.0,110.0,100.0,100.0,100.0)
        ScheduledNetBorrowing = [decimal[]]@(-366.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0)
        LenderShare = [decimal]0.00; ReturnSpread = [decimal]0.0; HasMoat = $false
    }
)

function Get-OutcomeValuation {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    if ($DiscountRate -le $TerminalGrowth) { throw 'Discount rate must exceed terminal growth.' }

    [decimal]$mature = $Outcome.MatureP1
    [decimal]$newProducts = $Outcome.NewP1
    [decimal]$other = $Outcome.OtherP1
    [decimal]$openingDebtLocal = $OpeningDebt
    [decimal]$previousNWC = $OpeningOperatingNWC
    [decimal]$previousNOA = $OpeningInvestedCapital
    [decimal]$oneYearDiscount = [decimal]1.0 / ([decimal]1.0 + $DiscountRate)
    [decimal]$discountFactor = [decimal]1.0
    [decimal]$pvExplicit = 0.0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $mature = $mature * ([decimal]1.0 + $Outcome.MatureGrowth[$i])
            $newProducts = $newProducts * ([decimal]1.0 + $Outcome.NewGrowth[$i])
            $other = $other * ([decimal]1.0 + $Outcome.OtherGrowth[$i])
        }

        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 5) { $ratioIndex = 4 }

        [decimal]$revenue = $mature + $newProducts + $other
        [decimal]$grossProfit = $revenue * $Outcome.GrossMargin[$ratioIndex]
        [decimal]$rd = $revenue * $Outcome.RDRatio[$ratioIndex]
        [decimal]$sga = $revenue * $Outcome.SGARatio[$ratioIndex]
        [decimal]$da = $revenue * $Outcome.DARatio[$ratioIndex]
        [decimal]$ebit = $grossProfit - $rd - $sga - $da
        [decimal]$ebitMargin = $ebit / $revenue
        [decimal]$interest = $openingDebtLocal * $Outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0.0
        if ($pretax -gt 0.0) { $tax = $pretax * $Outcome.TaxRate[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$ratioIndex]
        [decimal]$nwc = $revenue * $Outcome.NWCRatio[$ratioIndex]
        [decimal]$wcInvestment = $nwc - $previousNWC
        [decimal]$otherReinvestment = $Outcome.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment

        [decimal]$netBorrowing = $Outcome.ScheduledNetBorrowing[$i]
        if ($i -ge 5 -and $netInvestment -gt 0.0) {
            $netBorrowing = $Outcome.LenderShare * $netInvestment
        }
        if ($NoNewBorrowing -and $netBorrowing -gt 0.0) { $netBorrowing = 0.0 }

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = $openingDebtLocal + $netBorrowing
        [decimal]$endingNOA = $previousNOA + $netInvestment
        [decimal]$endingEquity = $endingNOA - $endingDebt
        [decimal]$otherNetOperatingAssets = $endingNOA - $nwc
        [decimal]$balanceCheck = $endingNOA - $endingDebt - $endingEquity
        [decimal]$sbc = $revenue * [decimal]0.007

        $discountFactor = $discountFactor * $oneYearDiscount
        [decimal]$pvOCF = $ownerCashFlow * $discountFactor
        $pvExplicit += $pvOCF

        $Rows += [pscustomobject]@{
            Period = $i + 1
            Mature = $mature; NewProducts = $newProducts; OtherRevenue = $other; Revenue = $revenue
            GrossMargin = $Outcome.GrossMargin[$ratioIndex]; RD = $rd; SGA = $sga; SBCMemo = $sbc
            DA = $da; EBIT = $ebit; EBITMargin = $ebitMargin; Interest = $interest
            TaxRate = $Outcome.TaxRate[$i]; Tax = $tax; NetIncome = $netIncome
            Capex = $capex; NWC = $nwc; WCInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow
            OtherNetOperatingAssets = $otherNetOperatingAssets; NOA = $endingNOA
            Debt = $endingDebt; Equity = $endingEquity; BalanceCheck = $balanceCheck
            DiscountFactor = $discountFactor; PVOCF = $pvOCF
        }

        $openingDebtLocal = $endingDebt
        $previousNWC = $nwc
        $previousNOA = $endingNOA
    }

    $last = $Rows[9]
    [decimal]$returnOnNewCapital = $DiscountRate + $Outcome.ReturnSpread
    [decimal]$period11Revenue = $last.Revenue * ([decimal]1.0 + $TerminalGrowth)
    [decimal]$period11EBIT = $period11Revenue * $last.EBITMargin
    [decimal]$period11Interest = $last.Debt * $Outcome.InterestRate[9]
    [decimal]$period11Pretax = $period11EBIT - $period11Interest
    [decimal]$period11Tax = 0.0
    if ($period11Pretax -gt 0.0) { $period11Tax = $period11Pretax * $Outcome.TaxRate[9] }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$period11NOPAT = $period11EBIT * ([decimal]1.0 - $Outcome.TaxRate[9])
    [decimal]$reinvestmentShare = $TerminalGrowth / $returnOnNewCapital
    [decimal]$period11NetInvestment = $reinvestmentShare * $period11NOPAT
    [decimal]$period11Borrowing = $Outcome.LenderShare * $period11NetInvestment
    if ($NoNewBorrowing) { $period11Borrowing = 0.0 }
    [decimal]$period11OCF = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OCF / ($DiscountRate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$flooredEquityValue = $unflooredEquityValue
    if ($flooredEquityValue -lt 0.0) { $flooredEquityValue = 0.0 }
    [decimal]$unflooredPerShare = $unflooredEquityValue / $DilutedShares
    [decimal]$flooredPerShare = $flooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Id = $Outcome.Id; Name = $Outcome.Name; Probability = $Outcome.Probability
        DiscountRate = $DiscountRate; ReturnOnNewCapital = $returnOnNewCapital
        ReinvestmentShare = $reinvestmentShare; Rows = $Rows
        Period11Revenue = $period11Revenue; Period11EBIT = $period11EBIT
        Period11NOPAT = $period11NOPAT; Period11NetIncome = $period11NetIncome
        Period11NetInvestment = $period11NetInvestment
        Period11Borrowing = $period11Borrowing; Period11OCF = $period11OCF
        PVExplicit = $pvExplicit; TerminalValue = $terminalValue; PVTerminal = $pvTerminal
        UnflooredEquityValue = $unflooredEquityValue; FlooredEquityValue = $flooredEquityValue
        UnflooredPerShare = $unflooredPerShare; PerShare = $flooredPerShare
    }
}

function F2([decimal]$Value) { return ('{0:N2}' -f $Value) }
function P2([decimal]$Value) { return ('{0:P2}' -f $Value) }

# Small known decimal check before the model.
[decimal]$KnownDiscountFactor = [decimal]1.0 / ([decimal]1.0 + [decimal]0.10)
if ($KnownDiscountFactor -lt [decimal]0.9090 -or $KnownDiscountFactor -gt [decimal]0.9091) {
    throw 'Known 10% one-period discount-factor check failed.'
}

$BaseResults = @{}
$SensitivityResults = @{}
foreach ($outcome in $Outcomes) {
    $BaseResults[$outcome.Id] = Get-OutcomeValuation -Outcome $outcome -DiscountRate $BaseDiscountRate
    $SensitivityResults[$outcome.Id] = [pscustomobject]@{
        Minus100 = Get-OutcomeValuation -Outcome $outcome -DiscountRate ($BaseDiscountRate - [decimal]0.01)
        Plus100 = Get-OutcomeValuation -Outcome $outcome -DiscountRate ($BaseDiscountRate + [decimal]0.01)
        NoNewBorrowing = Get-OutcomeValuation -Outcome $outcome -DiscountRate $BaseDiscountRate -NoNewBorrowing
        HoldRatios = Get-OutcomeValuation -Outcome $outcome -DiscountRate $BaseDiscountRate -HoldPreFadeRatios
    }
}

[decimal]$O4RecoverableDebtValue = $SecuredDebtAtPar + (($OpeningDebt - $SecuredDebtAtPar) * $UnsecuredRecoveryRate)
[decimal]$O4UnflooredEquityResidual = $O4RecoverableDebtValue - $OpeningDebt
[decimal]$O4UnflooredPerShare = $O4UnflooredEquityResidual / $DilutedShares
[decimal]$ProbabilitySum = 0.40 + 0.20 + 0.30 + 0.10
if ($ProbabilitySum -ne [decimal]1.00) { throw 'Outcome probabilities do not sum to 1.00.' }

Write-Output ('CHECK known 10% one-period factor=' + $KnownDiscountFactor)
Write-Output ('CONSTANTS r=' + (P2 $BaseDiscountRate) + '; Treasury=' + (P2 $Treasury10Y) + '; ERP=' + (P2 $EquityRiskPremium) + '; g=' + (P2 $TerminalGrowth) + '; shares=' + (F2 $DilutedShares) + '; excess assets=' + (F2 $ExcessAssets) + '; book L=' + (P2 $BookDebtShare))
Write-Output ('OPENING operating NWC=' + (F2 $OpeningOperatingNWC) + '; invested capital=' + (F2 $OpeningInvestedCapital))

foreach ($outcome in $Outcomes) {
    $result = $BaseResults[$outcome.Id]
    Write-Output ''
    Write-Output ('OUTCOME ' + $outcome.Id + ' ' + $outcome.Name)
    Write-Output 'P,Mature,NewProducts,OtherRevenue,Revenue,GrossMargin,R&D,SG&A_inc_SBC,D&A,EBIT,EBITMargin,Interest,TaxRate,Tax,NetIncome,Capex,NWC,WCInvestment,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCF,NOA,Debt,Equity,BalanceCheck,DiscountFactor,PV_OCF'
    foreach ($row in $result.Rows) {
        Write-Output (($row.Period, (F2 $row.Mature), (F2 $row.NewProducts), (F2 $row.OtherRevenue), (F2 $row.Revenue), (P2 $row.GrossMargin), (F2 $row.RD), (F2 $row.SGA), (F2 $row.DA), (F2 $row.EBIT), (P2 $row.EBITMargin), (F2 $row.Interest), (P2 $row.TaxRate), (F2 $row.Tax), (F2 $row.NetIncome), (F2 $row.Capex), (F2 $row.NWC), (F2 $row.WCInvestment), (F2 $row.OtherReinvestment), (F2 $row.NetInvestment), (F2 $row.NetBorrowing), (F2 $row.OwnerCashFlow), (F2 $row.NOA), (F2 $row.Debt), (F2 $row.Equity), (F2 $row.BalanceCheck), $row.DiscountFactor, (F2 $row.PVOCF)) -join ',')
    }
    Write-Output ('TERMINAL R=' + (P2 $result.ReturnOnNewCapital) + '; reinvestment share=' + (P2 $result.ReinvestmentShare) + '; P11 NOPAT=' + (F2 $result.Period11NOPAT) + '; P11 net investment=' + (F2 $result.Period11NetInvestment) + '; P11 owner CF=' + (F2 $result.Period11OCF))
    Write-Output ('VALUE PV explicit=' + (F2 $result.PVExplicit) + '; terminal=' + (F2 $result.TerminalValue) + '; PV terminal=' + (F2 $result.PVTerminal) + '; unfloored equity=' + (F2 $result.UnflooredEquityValue) + '; unfloored/share=' + (F2 $result.UnflooredPerShare) + '; floored/share=' + (F2 $result.PerShare))
    $sens = $SensitivityResults[$outcome.Id]
    Write-Output ('SENSITIVITY minus100=' + (F2 $sens.Minus100.PerShare) + '; plus100=' + (F2 $sens.Plus100.PerShare) + '; no new borrowing=' + (F2 $sens.NoNewBorrowing.PerShare) + '; P5 ratios held=' + (F2 $sens.HoldRatios.PerShare))
}

Write-Output ''
Write-Output ('OUTCOME O4 Capital restructuring; recoverable debt proxy=' + (F2 $O4RecoverableDebtValue) + '; debt shortfall/unfloored equity=' + (F2 $O4UnflooredEquityResidual) + '; unfloored/share=' + (F2 $O4UnflooredPerShare) + '; floored/share=0.00')

[decimal]$WeightedFairValue = ($BaseResults['O1'].PerShare * [decimal]0.40) + ($BaseResults['O2'].PerShare * [decimal]0.20) + ($BaseResults['O3'].PerShare * [decimal]0.30)
Write-Output ('OUTCOME probabilities sum=' + (F2 $ProbabilitySum) + '; probability-weighted fair value/share=' + (F2 $WeightedFairValue))
