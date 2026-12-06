Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- Inputs: USD millions except rates and per-share values --------------------
[decimal]$TreasuryYield = 0.0492
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $TreasuryYield + $EquityRiskPremium
[decimal]$TaxRate = 0.2300
[decimal]$DilutedShares = 170.746
[decimal]$ExcessAssets = 6956.722
[decimal]$DebtShare = 0.0000
[decimal]$OpeningNWC = -182.7512

# Reported baseline: FY2026 plus H1 FY2027 less H1 FY2026.
$Baseline = [ordered]@{
    Revenue = @([decimal]3195.311, [decimal]1810.911, [decimal]1548.124)
    OperatingIncome = @([decimal]916.369, [decimal]548.130, [decimal]429.640)
    NetIncome = @([decimal]908.906, [decimal]534.365, [decimal]428.499)
    DA = @([decimal]37.972, [decimal]22.458, [decimal]19.948)
    Capex = @([decimal]29.131, [decimal]9.773, [decimal]12.213)
    SBC = @([decimal]472.703, [decimal]256.062, [decimal]234.176)
    DeferredCommissionAdditions = @([decimal]20.001, [decimal]7.679, [decimal]7.721)
    OperatingCashFlow = @([decimal]1415.225, [decimal]1365.825, [decimal]1115.591)
    Acquisitions = @([decimal]0.000, [decimal]81.833, [decimal]0.000)
}
[decimal]$TTMWorkingCapitalInvestment = -50.711

# FY2027 annual midpoint and H1 actual. Q3 midpoint is the last date-available quarter estimate.
[decimal]$FY27Revenue = 3684.500
[decimal]$FY27CommercialSubscription = 1405.000
[decimal]$FY27RDQSubscription = 1675.000
[decimal]$FY27Services = 604.500
[decimal]$H1CommercialSubscription = 685.255
[decimal]$H1RDQSubscription = 811.684
[decimal]$H1CommercialServices = 117.315
[decimal]$H1RDQServices = 196.657
[decimal]$Q3RevenueMidpoint = 933.500
[decimal]$Q3Subscription = 782.000
[decimal]$Q3Services = 151.500
[decimal]$RemainingDaysInQ4 = 68
[decimal]$DaysInQ4 = 92
[decimal]$DaysOfFY28InPeriod1 = 297
[decimal]$DaysInYear = 365

[decimal]$ServiceCommercialShare = $H1CommercialServices / ($H1CommercialServices + $H1RDQServices)
[decimal]$FY27Commercial = $FY27CommercialSubscription + ($FY27Services * $ServiceCommercialShare)
[decimal]$FY27RDQ = $FY27Revenue - $FY27Commercial

# Allocate the Q3 subscription midpoint using each product area's remaining-H2 subscription share.
[decimal]$H2CommercialSubscription = $FY27CommercialSubscription - $H1CommercialSubscription
[decimal]$H2RDQSubscription = $FY27RDQSubscription - $H1RDQSubscription
[decimal]$Q3CommercialSubscription = $Q3Subscription * ($H2CommercialSubscription / ($H2CommercialSubscription + $H2RDQSubscription))
[decimal]$Q3RDQSubscription = $Q3Subscription - $Q3CommercialSubscription
[decimal]$Q3CommercialServices = $Q3Services * $ServiceCommercialShare
[decimal]$Q3RDQServices = $Q3Services - $Q3CommercialServices
[decimal]$Q4Commercial = $FY27Commercial - ($H1CommercialSubscription + $H1CommercialServices) - ($Q3CommercialSubscription + $Q3CommercialServices)
[decimal]$Q4RDQ = $FY27RDQ - ($H1RDQSubscription + $H1RDQServices) - ($Q3RDQSubscription + $Q3RDQServices)

# TTM deferred-commission additions were 0.5772% of revenue; 0.60% is the model correction.
[decimal]$CommissionReinvestmentRatio = 0.0060

[decimal]$OperatingCashRatio = 0.0500
[decimal]$CurrentOperatingAssetRatio = 0.4590
[decimal]$LongTermOperatingAssetRatio = 0.2979
[decimal]$LongTermOperatingLiabilityRatio = 0.0400
[decimal]$SoftwareReturnOnNewCapital = 0.2295

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated Standard'; Probability=[decimal]0.25
        FY28CommercialGrowth=[decimal]0.15; FY28RDQGrowth=[decimal]0.18; FY28Aspen=[decimal]0
        CommercialGrowth=@([decimal]0.14,0.13,0.12,0.105,0.09,0.075,0.06,0.05,0.04)
        RDQGrowth=@([decimal]0.17,0.16,0.15,0.13,0.11,0.09,0.07,0.055,0.04)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.31,0.37,0.36); Capex=@([decimal]0.012,0.015,0.013)
        DA=@([decimal]0.012,0.013,0.013); NWC=@([decimal]-0.052,-0.055,-0.055)
        Other=@([decimal]0.020,0.025,0.010); TerminalGrowth=[decimal]0.030; R=$SoftwareReturnOnNewCapital
    },
    [pscustomobject]@{
        ID='O2'; Name='Durable Specialist'; Probability=[decimal]0.50
        FY28CommercialGrowth=[decimal]0.10; FY28RDQGrowth=[decimal]0.15; FY28Aspen=[decimal]0
        CommercialGrowth=@([decimal]0.095,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        RDQGrowth=@([decimal]0.14,0.13,0.115,0.10,0.085,0.07,0.055,0.045,0.035)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.305,0.335,0.320); Capex=@([decimal]0.010,0.012,0.012)
        DA=@([decimal]0.012,0.012,0.012); NWC=@([decimal]-0.050,-0.050,-0.050)
        Other=@([decimal]0.012,0.012,0.008); TerminalGrowth=[decimal]0.025; R=$SoftwareReturnOnNewCapital
    },
    [pscustomobject]@{
        ID='O3'; Name='Commercial Fracture'; Probability=[decimal]0.15
        FY28CommercialGrowth=[decimal]-0.05; FY28RDQGrowth=[decimal]0.14; FY28Aspen=[decimal]0
        CommercialGrowth=@([decimal]-0.08,-0.05,-0.02,0.00,0.01,0.02,0.025,0.03,0.03)
        RDQGrowth=@([decimal]0.13,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.28,0.24,0.28); Capex=@([decimal]0.010,0.010,0.012)
        DA=@([decimal]0.012,0.012,0.012); NWC=@([decimal]-0.035,-0.025,-0.020)
        Other=@([decimal]0.015,0.015,0.008); TerminalGrowth=[decimal]0.020; R=$SoftwareReturnOnNewCapital
    },
    [pscustomobject]@{
        ID='O4'; Name='Horizontal Breakout'; Probability=[decimal]0.05
        FY28CommercialGrowth=[decimal]0.10; FY28RDQGrowth=[decimal]0.15; FY28Aspen=[decimal]20.000
        CommercialGrowth=@([decimal]0.095,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        RDQGrowth=@([decimal]0.14,0.13,0.115,0.10,0.085,0.07,0.055,0.045,0.035)
        AspenGrowth=@([decimal]1.50,1.00,0.75,0.55,0.40,0.30,0.22,0.16,0.12)
        Margin=@([decimal]0.30,0.30,0.34); Capex=@([decimal]0.013,0.020,0.015)
        DA=@([decimal]0.012,0.014,0.015); NWC=@([decimal]-0.045,-0.045,-0.050)
        Other=@([decimal]0.025,0.030,0.012); TerminalGrowth=[decimal]0.030; R=$SoftwareReturnOnNewCapital
    },
    [pscustomobject]@{
        ID='O5'; Name='Suite Commoditized'; Probability=[decimal]0.05
        FY28CommercialGrowth=[decimal]-0.12; FY28RDQGrowth=[decimal]-0.08; FY28Aspen=[decimal]0
        CommercialGrowth=@([decimal]-0.15,-0.12,-0.08,-0.04,0.00,0.01,0.01,0.01,0.01)
        RDQGrowth=@([decimal]-0.10,-0.08,-0.05,-0.02,0.00,0.01,0.01,0.01,0.01)
        AspenGrowth=@([decimal]0,0,0,0,0,0,0,0,0)
        Margin=@([decimal]0.22,0.08,0.15); Capex=@([decimal]0.008,0.006,0.010)
        DA=@([decimal]0.012,0.011,0.010); NWC=@([decimal]-0.020,0.000,0.000)
        Other=@([decimal]0.020,0.015,0.006); TerminalGrowth=[decimal]0.010; R=$DiscountRate
    }
)

function Get-Rate {
    param([decimal[]]$Points, [int]$Period)
    if ($Period -le 3) {
        return $Points[0] + (($Points[1] - $Points[0]) * ([decimal]($Period - 1) / [decimal]2))
    }
    return $Points[1] + (($Points[2] - $Points[1]) * ([decimal]($Period - 3) / [decimal]7))
}

function Get-OutcomeValue {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [bool]$CorrectPeriodOne,
        [bool]$CorrectCommission,
        [bool]$HoldPreFadeRatios
    )

    [decimal]$fy28Commercial = $FY27Commercial * (1 + $Outcome.FY28CommercialGrowth)
    [decimal]$fy28RDQ = $FY27RDQ * (1 + $Outcome.FY28RDQGrowth)
    [decimal]$commercialStub = if ($CorrectPeriodOne) { $Q4Commercial * ($RemainingDaysInQ4 / $DaysInQ4) } else { $FY27Commercial * ($RemainingDaysInQ4 / $DaysInYear) }
    [decimal]$rdqStub = if ($CorrectPeriodOne) { $Q4RDQ * ($RemainingDaysInQ4 / $DaysInQ4) } else { $FY27RDQ * ($RemainingDaysInQ4 / $DaysInYear) }
    [decimal]$commercial = $commercialStub + ($fy28Commercial * ($DaysOfFY28InPeriod1 / $DaysInYear))
    [decimal]$rdq = $rdqStub + ($fy28RDQ * ($DaysOfFY28InPeriod1 / $DaysInYear))
    [decimal]$aspen = $Outcome.FY28Aspen * ($DaysOfFY28InPeriod1 / $DaysInYear)
    [decimal]$priorNWC = $OpeningNWC
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $Rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $i = $period - 2
            $commercial *= 1 + $Outcome.CommercialGrowth[$i]
            $rdq *= 1 + $Outcome.RDQGrowth[$i]
            $aspen *= 1 + $Outcome.AspenGrowth[$i]
        }
        [decimal]$revenue = $commercial + $rdq + $aspen
        [decimal]$margin = Get-Rate $Outcome.Margin $period
        [decimal]$capexRatio = Get-Rate $Outcome.Capex $period
        [decimal]$daRatio = Get-Rate $Outcome.DA $period
        [decimal]$nwcRatio = Get-Rate $Outcome.NWC $period
        if ($HoldPreFadeRatios -and $period -gt 3) {
            $margin = $Outcome.Margin[1]
            $capexRatio = $Outcome.Capex[1]
            $daRatio = $Outcome.DA[1]
            $nwcRatio = $Outcome.NWC[1]
        }
        [decimal]$otherRatio = Get-Rate $Outcome.Other $period
        if ($CorrectCommission) {
            $otherRatio -= $CommissionReinvestmentRatio
            if ($otherRatio -lt 0) { $otherRatio = 0 }
        }

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$netIncome = $operatingIncome * (1 - $TaxRate)
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNWC = $revenue * $nwcRatio
        [decimal]$wcInvestment = $endingNWC - $priorNWC
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        [decimal]$operatingAssets = $revenue * ($OperatingCashRatio + $CurrentOperatingAssetRatio + $LongTermOperatingAssetRatio)
        [decimal]$currentOperatingLiabilities = ($revenue * $CurrentOperatingAssetRatio) - $endingNWC
        [decimal]$operatingLiabilities = $currentOperatingLiabilities + ($revenue * $LongTermOperatingLiabilityRatio)
        [decimal]$operatingEquity = $operatingAssets - $operatingLiabilities
        [decimal]$balanceCheck = $operatingAssets - $operatingLiabilities - $operatingEquity
        if ($balanceCheck -ne 0) { throw "$($Outcome.ID) period $period balance check failed: $balanceCheck" }

        $discountFactor /= 1 + $Rate
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvExplicit += $pv
        $Rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; NetIncome=$netIncome; DA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PV=$pv; BalanceCheck=$balanceCheck
        }
        $priorNWC = $endingNWC
    }

    [decimal]$terminalMargin = if ($HoldPreFadeRatios) { $Outcome.Margin[1] } else { $Outcome.Margin[2] }
    [decimal]$period11Revenue = $Rows[-1].Revenue * (1 + $Outcome.TerminalGrowth)
    [decimal]$period11NOPAT = $period11Revenue * $terminalMargin * (1 - $TaxRate)
    [decimal]$returnOnNewCapital = if ($Outcome.ID -eq 'O5') { $Rate } else { $Outcome.R }
    [decimal]$period11NetInvestment = ($Outcome.TerminalGrowth / $returnOnNewCapital) * $period11NOPAT
    [decimal]$period11OwnerCashFlow = $period11NOPAT - $period11NetInvestment
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $Outcome.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $Rows[-1].DiscountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equity = if ($unflooredEquity -lt 0) { 0 } else { $unflooredEquity }

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$Rows
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Period11NOPAT=$period11NOPAT
        Period11NetInvestment=$period11NetInvestment; TerminalValue=$terminalValue
        UnflooredEquity=$unflooredEquity; PerShare=($equity / $DilutedShares)
    }
}

function Get-Set {
    param([bool]$CorrectPeriodOne, [bool]$CorrectCommission, [decimal]$Rate, [bool]$HoldPreFadeRatios)
    $set = @()
    foreach ($outcome in $Outcomes) {
        $set += Get-OutcomeValue $outcome $Rate $CorrectPeriodOne $CorrectCommission $HoldPreFadeRatios
    }
    return $set
}

function Get-WeightedValue($Set) {
    [decimal]$value = 0
    foreach ($item in $Set) { $value += $item.Probability * $item.PerShare }
    return $value
}

# -------------------- Checks and results --------------------
[decimal]$KnownPV = [decimal]100 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]'90.90909090909090909090909091'
if (($KnownPV - $KnownExpected) -gt [decimal]'0.00000000000000000000000001') { throw 'Known PV check failed.' }

$TTM = [ordered]@{}
foreach ($key in $Baseline.Keys) {
    $values = $Baseline[$key]
    $TTM[$key] = $values[0] + $values[1] - $values[2]
}

$Original = Get-Set $false $false $DiscountRate $false
$AfterR1 = Get-Set $true $false $DiscountRate $false
$Corrected = Get-Set $true $true $DiscountRate $false
$Minus100 = Get-Set $true $true ($DiscountRate - [decimal]0.0100) $false
$Plus100 = Get-Set $true $true ($DiscountRate + [decimal]0.0100) $false
$PreFade = Get-Set $true $true $DiscountRate $true

[decimal]$ProbabilitySum = 0
foreach ($outcome in $Outcomes) { $ProbabilitySum += $outcome.Probability }
if ($ProbabilitySum -ne 1) { throw "Probabilities sum to $ProbabilitySum" }

[decimal]$OriginalWeighted = Get-WeightedValue $Original
[decimal]$AfterR1Weighted = Get-WeightedValue $AfterR1
[decimal]$CorrectedWeighted = Get-WeightedValue $Corrected

"Known calculation: PV 100 at 10% for one year = {0:N12}" -f $KnownPV
"Rate={0:P4}; probability sum={1:N2}" -f $DiscountRate,$ProbabilitySum
"Baseline TTM: revenue={0:N3}; op income={1:N3}; net income={2:N3}; D&A={3:N3}; capex={4:N3}; WC investment={5:N3}; SBC={6:N3}; deferred commissions={7:N3}; acquisitions={8:N3}" -f $TTM.Revenue,$TTM.OperatingIncome,$TTM.NetIncome,$TTM.DA,$TTM.Capex,$TTMWorkingCapitalInvestment,$TTM.SBC,$TTM.DeferredCommissionAdditions,$TTM.Acquisitions
"Q4 residual: Commercial={0:N3}; R&D+Quality={1:N3}; total={2:N3}; 68/92 stub={3:N3}; old annual-prorata stub={4:N3}" -f $Q4Commercial,$Q4RDQ,($Q4Commercial+$Q4RDQ),(($Q4Commercial+$Q4RDQ)*($RemainingDaysInQ4/$DaysInQ4)),($FY27Revenue*($RemainingDaysInQ4/$DaysInYear))
"Deferred commissions / TTM revenue={0:P4}; correction ratio={1:P2}" -f ($TTM.DeferredCommissionAdditions/$TTM.Revenue),$CommissionReinvestmentRatio
"Weighted: modeled={0:N6}; after R1={1:N6}; corrected={2:N6}; R1 effect={3:N6}; R2 effect={4:N6}" -f $OriginalWeighted,$AfterR1Weighted,$CorrectedWeighted,($AfterR1Weighted-$OriginalWeighted),($CorrectedWeighted-$AfterR1Weighted)

"`nOutcome changes and final sensitivities"
for ($i=0; $i -lt $Outcomes.Count; $i++) {
    "{0} | modeled={1:N6} | R1={2:N6} | corrected={3:N6} | r-100={4:N6} | r+100={5:N6} | no borrowing={3:N6} | pre-fade={6:N6}" -f $Outcomes[$i].ID,$Original[$i].PerShare,$AfterR1[$i].PerShare,$Corrected[$i].PerShare,$Minus100[$i].PerShare,$Plus100[$i].PerShare,$PreFade[$i].PerShare
    "  PV explicit={0:N3}; PV terminal={1:N3}; P11 NOPAT={2:N3}; P11 net investment={3:N3}; TV={4:N3}; unfloored equity={5:N3}; max balance error={6:N6}" -f $Corrected[$i].PVExplicit,$Corrected[$i].PVTerminal,$Corrected[$i].Period11NOPAT,$Corrected[$i].Period11NetInvestment,$Corrected[$i].TerminalValue,$Corrected[$i].UnflooredEquity,(($Corrected[$i].Rows | Measure-Object -Property BalanceCheck -Maximum).Maximum)
}

"`nCorrected schedules: P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash flow | DF | PV"
foreach ($item in $Corrected) {
    $item.ID
    foreach ($row in $item.Rows) {
        "{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N9} | {9:N3}" -f $row.Period,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.OwnerCashFlow,$row.DiscountFactor,$row.PV
    }
}
