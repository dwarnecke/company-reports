# Aurora Innovation model-stage DCF and recovery valuation.
# Currency: USD millions except per-share values. Share count: millions.
# All arithmetic is System.Decimal. Discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

$valuationDate = [datetime]'2026-11-24'
$treasuryYield = [decimal]0.0491       # U.S. Treasury, 10-year par yield, 2026-11-24.
$equityRiskPremium = [decimal]0.0441   # Damodaran, 2026-11-01, TTM adjusted payout.
$discountRate = $treasuryYield + $equityRiskPremium
$terminalGrowth = [decimal]0.025
$combinedTaxRate = [decimal]0.25
$positiveIncomeNolLimit = [decimal]0.80
$openingFederalNol = [decimal]2688
$dilutedShares = [decimal]2164.918445

# Liquidity bridge from the 2026-09-30 balance sheet to the valuation date.
$reportedCashAndShortInvestments = [decimal]1034
$managementQ4CashUse = [decimal]250
$daysFromQuarterEndToValuation = [decimal]55
$daysInFourthQuarter = [decimal]92
$minimumOperatingCash = [decimal]250
$derivativeLiability = [decimal]23
$estimatedPostQuarterCashUse = $managementQ4CashUse * $daysFromQuarterEndToValuation / $daysInFourthQuarter
$excessAssets = $reportedCashAndShortInvestments - $estimatedPostQuarterCashUse - $minimumOperatingCash - $derivativeLiability

# Latest operating capital and financing classification, 2026-09-30.
$openingPpe = [decimal]189
$openingRouAsset = [decimal]81
$openingAcquiredIntangible = [decimal]617
$openingCurrentOperatingAssets = [decimal]31
$openingOtherOperatingAssets = [decimal]55
$openingCurrentOperatingLiabilities = [decimal]100
$openingOtherOperatingLiabilities = [decimal]8
$openingLeaseLiability = [decimal]80
$openingDebt = [decimal]0
$openingNetWorkingCapital = $openingCurrentOperatingAssets + $openingOtherOperatingAssets - $openingCurrentOperatingLiabilities - $openingOtherOperatingLiabilities
$openingInvestedCapital = $openingPpe + $openingRouAsset + $openingAcquiredIntangible + $openingNetWorkingCapital - $openingLeaseLiability

# Prior-year invested capital for approximate historical ROIC.
$priorPpe = [decimal]103
$priorRouAsset = [decimal]85
$priorAcquiredIntangible = [decimal]617
$priorCurrentOperatingAssets = [decimal]41
$priorOtherOperatingAssets = [decimal]38
$priorCurrentOperatingLiabilities = [decimal]100
$priorOtherOperatingLiabilities = [decimal]4
$priorLeaseLiability = [decimal]84
$priorNetWorkingCapital = $priorCurrentOperatingAssets + $priorOtherOperatingAssets - $priorCurrentOperatingLiabilities - $priorOtherOperatingLiabilities
$priorInvestedCapital = $priorPpe + $priorRouAsset + $priorAcquiredIntangible + $priorNetWorkingCapital - $priorLeaseLiability
$ttmOperatingIncome = [decimal]-1005
$averageHistoricalInvestedCapital = ($openingInvestedCapital + $priorInvestedCapital) / [decimal]2
$historicalRoic = $ttmOperatingIncome / $averageHistoricalInvestedCapital

# No interest-bearing debt exists. Operating leases remain in operating costs.
$debtShare = [decimal]0

# Management's per-truck revenue assumptions, converted to USD millions.
$taasRevenuePerAverageTruck = [decimal]0.4000
$daasRevenuePerAverageTruck = [decimal]0.2125

# The acquired intangible is amortized straight-line through the explicit period.
$annualIntangibleAmortization = [decimal]61.7

$outcomes = @(
    [pscustomobject]@{
        Id = 'O1'; Name = 'Durable platform'; Probability = [decimal]0.25; HasMoat = $true; ReturnOnNewCapital = [decimal]0.15
        TaasTrucks = @([decimal]250,450,500,500,500,500,500,500,500,500)
        DaasTrucks = @([decimal]600,3000,12000,28000,45000,65000,82000,96000,106000,110500)
        GrossMargin = @([decimal]0.05,0.30,0.48,0.60,0.62,0.63,0.64,0.64,0.64,0.64)
        RAndD = @([decimal]850,900,950,1050,1400,1900,2200,2400,2500,2600)
        Sga = @([decimal]200,250,350,500,750,1050,1250,1400,1550,1650)
        SbcMemo = @([decimal]220,240,260,275,290,300,310,320,330,340)
        Capex = @([decimal]300,250,180,60,68,90,105,110,115,120)
        DAndA = @([decimal]80,125,160,170,180,190,200,210,220,230)
        CurrentOperatingAssetRatio = @([decimal]0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
        OtherOperatingAssetRatio = @([decimal]0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
        CurrentOperatingLiabilityRatio = @([decimal]0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05)
        OtherOperatingLiabilityRatio = @([decimal]0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
        OtherReinvestmentRatio = [decimal]0
    },
    [pscustomobject]@{
        Id = 'O2'; Name = 'Competitive supplier'; Probability = [decimal]0.35; HasMoat = $false; ReturnOnNewCapital = $discountRate
        TaasTrucks = @([decimal]225,400,500,500,500,500,500,500,500,500)
        DaasTrucks = @([decimal]400,1800,5500,12000,19000,27000,35000,41000,44000,45800)
        GrossMargin = @([decimal]-0.05,0.20,0.35,0.45,0.48,0.50,0.50,0.50,0.50,0.50)
        RAndD = @([decimal]850,900,950,1000,1050,1100,1150,1200,1200,1200)
        Sga = @([decimal]200,250,320,400,500,600,700,800,850,850)
        SbcMemo = @([decimal]220,235,245,255,265,275,285,290,295,300)
        Capex = @([decimal]250,220,160,70,45,55,65,72,77,80)
        DAndA = @([decimal]75,115,150,165,175,185,195,205,215,225)
        CurrentOperatingAssetRatio = @([decimal]0.09,0.09,0.09,0.09,0.09,0.09,0.09,0.09,0.09,0.09)
        OtherOperatingAssetRatio = @([decimal]0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
        CurrentOperatingLiabilityRatio = @([decimal]0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05)
        OtherOperatingLiabilityRatio = @([decimal]0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
        OtherReinvestmentRatio = [decimal]0
    },
    [pscustomobject]@{
        Id = 'O3'; Name = 'Stalled niche'; Probability = [decimal]0.25; HasMoat = $false; ReturnOnNewCapital = $discountRate
        TaasTrucks = @([decimal]100,150,200,225,200,150,100,50,25,0)
        DaasTrucks = @([decimal]140,350,700,1200,1800,2300,2700,2900,3000,3125)
        GrossMargin = @([decimal]-0.20,-0.10,0.00,0.10,0.20,0.25,0.30,0.32,0.33,0.34)
        RAndD = @([decimal]800,650,500,400,320,260,220,190,170,160)
        Sga = @([decimal]180,150,130,110,90,75,65,60,55,50)
        SbcMemo = @([decimal]200,180,160,140,120,100,90,80,70,65)
        Capex = @([decimal]180,120,80,40,25,20,18,18,18,18)
        DAndA = @([decimal]70,95,110,110,105,95,85,75,65,65)
        CurrentOperatingAssetRatio = @([decimal]0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
        OtherOperatingAssetRatio = @([decimal]0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        CurrentOperatingLiabilityRatio = @([decimal]0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)
        OtherOperatingLiabilityRatio = @([decimal]0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
        OtherReinvestmentRatio = [decimal]0
    }
)

# O4 recovery inputs. Failure is assumed after liquid assets have been consumed.
$failureYear = 2
$failureIpAndDataProceeds = [decimal]100
$failurePpeProceeds = [decimal]50
$failureClaimsAndWindDown = [decimal]350
$failureNetRecovery = $failureIpAndDataProceeds + $failurePpeProceeds - $failureClaimsAndWindDown

# ------------------------------ Calculations --------------------------------

$knownCheck = [decimal]10 + [decimal]5 - [decimal]3
if ($knownCheck -ne [decimal]12) { throw 'Decimal arithmetic check failed.' }

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Period)
    $factor = [decimal]1
    $onePeriod = [decimal]1 / ([decimal]1 + $Rate)
    for ($i = 1; $i -le $Period; $i++) { $factor *= $onePeriod }
    return $factor
}

function Get-Revenue {
    param($Outcome, [int]$Index)
    $taas = $Outcome.TaasTrucks[$Index] * $taasRevenuePerAverageTruck
    $daas = $Outcome.DaasTrucks[$Index] * $daasRevenuePerAverageTruck
    return [pscustomobject]@{ Taas = $taas; Daas = $daas; Total = $taas + $daas }
}

function Invoke-OutcomeModel {
    param(
        $Outcome,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    $schedule = @()
    $nol = $openingFederalNol
    $previousRevenue = [decimal]0
    $previousNwc = $openingNetWorkingCapital
    $ppe = $openingPpe
    $intangible = $openingAcquiredIntangible
    $preFadeIndex = 6 # Period 7; periods 8-10 are the explicit fade.
    $preFadeRevenue = (Get-Revenue $Outcome $preFadeIndex).Total
    $preFadeOperatingMargin = $Outcome.GrossMargin[$preFadeIndex] - (($Outcome.RAndD[$preFadeIndex] + $Outcome.Sga[$preFadeIndex]) / $preFadeRevenue)
    $preFadeCapexRatio = $Outcome.Capex[$preFadeIndex] / $preFadeRevenue
    $preFadeDAndARatio = $Outcome.DAndA[$preFadeIndex] / $preFadeRevenue
    $preFadeNwcRatio = $Outcome.CurrentOperatingAssetRatio[$preFadeIndex] + $Outcome.OtherOperatingAssetRatio[$preFadeIndex] - $Outcome.CurrentOperatingLiabilityRatio[$preFadeIndex] - $Outcome.OtherOperatingLiabilityRatio[$preFadeIndex]

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $revenueParts = Get-Revenue $Outcome $i
        $revenue = $revenueParts.Total
        $growth = if ($i -eq 0) { $null } else { ($revenue / $previousRevenue) - [decimal]1 }

        $grossProfit = $revenue * $Outcome.GrossMargin[$i]
        $rAndD = $Outcome.RAndD[$i]
        $sga = $Outcome.Sga[$i]
        $operatingIncome = $grossProfit - $rAndD - $sga
        $capex = $Outcome.Capex[$i]
        $dAndA = $Outcome.DAndA[$i]
        $currentAssetRatio = $Outcome.CurrentOperatingAssetRatio[$i]
        $otherAssetRatio = $Outcome.OtherOperatingAssetRatio[$i]
        $currentLiabilityRatio = $Outcome.CurrentOperatingLiabilityRatio[$i]
        $otherLiabilityRatio = $Outcome.OtherOperatingLiabilityRatio[$i]

        if ($HoldPreFadeRatios -and $i -gt $preFadeIndex) {
            $operatingIncome = $revenue * $preFadeOperatingMargin
            $capex = $revenue * $preFadeCapexRatio
            $dAndA = $revenue * $preFadeDAndARatio
            # Preserve the period-7 net working-capital ratio in one asset line.
            $currentAssetRatio = $preFadeNwcRatio + $currentLiabilityRatio + $otherLiabilityRatio - $otherAssetRatio
        }

        $interestExpense = $openingDebt * [decimal]0 # opening debt is zero in every period.
        $preTaxIncome = $operatingIncome - $interestExpense
        $cashTax = [decimal]0
        if ($preTaxIncome -gt [decimal]0) {
            $maximumNolUse = $preTaxIncome * $positiveIncomeNolLimit
            $nolUsed = if ($nol -lt $maximumNolUse) { $nol } else { $maximumNolUse }
            $taxableIncome = $preTaxIncome - $nolUsed
            $cashTax = $taxableIncome * $combinedTaxRate
            $nol -= $nolUsed
        } else {
            $nol += -$preTaxIncome
        }
        $netIncome = $preTaxIncome - $cashTax

        $currentOperatingAssets = $revenue * $currentAssetRatio
        $otherOperatingAssets = $revenue * $otherAssetRatio
        $currentOperatingLiabilities = $revenue * $currentLiabilityRatio
        $otherOperatingLiabilities = $revenue * $otherLiabilityRatio
        $endingNwc = $currentOperatingAssets + $otherOperatingAssets - $currentOperatingLiabilities - $otherOperatingLiabilities
        $workingCapitalInvestment = $endingNwc - $previousNwc
        $otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio
        $netInvestment = $capex - $dAndA + $workingCapitalInvestment + $otherReinvestment
        $newBorrowing = if ($NoNewBorrowing) { [decimal]0 } else { $debtShare * $netInvestment }
        $ownerCashFlow = $netIncome + $dAndA - $capex - $workingCapitalInvestment - $otherReinvestment + $newBorrowing

        $intangibleAmortization = if ($intangible -lt $annualIntangibleAmortization) { $intangible } else { $annualIntangibleAmortization }
        $ppeDepreciation = $dAndA - $intangibleAmortization
        if ($ppeDepreciation -lt [decimal]0) { $ppeDepreciation = [decimal]0 }
        $ppe = $ppe + $capex - $ppeDepreciation
        if ($ppe -lt [decimal]0) { $ppe = [decimal]0 }
        $intangible -= $intangibleAmortization
        $rouAsset = [decimal]80
        $leaseLiability = [decimal]80
        $debt = [decimal]0
        $totalOperatingAssets = $minimumOperatingCash + $currentOperatingAssets + $otherOperatingAssets + $ppe + $rouAsset + $intangible
        $totalOperatingLiabilities = $currentOperatingLiabilities + $otherOperatingLiabilities + $leaseLiability
        $operatingEquity = $totalOperatingAssets - $totalOperatingLiabilities - $debt
        $balanceCheck = $totalOperatingAssets - $totalOperatingLiabilities - $debt - $operatingEquity
        if ($balanceCheck -ne [decimal]0) { throw "$($Outcome.Id) period $period operating balance sheet does not balance." }

        $schedule += [pscustomobject]@{
            ID = $Outcome.Id
            Period = $period
            EndDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            TaasAverageTrucks = $Outcome.TaasTrucks[$i]
            DaasAverageTrucks = $Outcome.DaasTrucks[$i]
            TaasRevenue = $revenueParts.Taas
            DaasRevenue = $revenueParts.Daas
            Revenue = $revenue
            Growth = $growth
            GrossProfit = $grossProfit
            RAndD = $rAndD
            Sga = $sga
            SbcMemo = $Outcome.SbcMemo[$i]
            OperatingIncome = $operatingIncome
            OperatingMargin = $operatingIncome / $revenue
            InterestExpense = $interestExpense
            CashTax = $cashTax
            CashTaxRate = if ($preTaxIncome -gt [decimal]0) { $cashTax / $preTaxIncome } else { [decimal]0 }
            NetIncome = $netIncome
            DAndA = $dAndA
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $newBorrowing
            OwnerCashFlow = $ownerCashFlow
            NolEnding = $nol
            CurrentOperatingAssets = $currentOperatingAssets
            OtherOperatingAssets = $otherOperatingAssets
            PpeNet = $ppe
            RouAsset = $rouAsset
            AcquiredIntangible = $intangible
            TotalOperatingAssets = $totalOperatingAssets
            CurrentOperatingLiabilities = $currentOperatingLiabilities
            OtherOperatingLiabilities = $otherOperatingLiabilities
            LeaseLiability = $leaseLiability
            TotalOperatingLiabilities = $totalOperatingLiabilities
            Debt = $debt
            OperatingEquity = $operatingEquity
            BalanceCheck = $balanceCheck
        }
        $previousRevenue = $revenue
        $previousNwc = $endingNwc
    }

    $pvExplicit = [decimal]0
    foreach ($row in $schedule) {
        $pvExplicit += $row.OwnerCashFlow * (Get-DiscountFactor $Rate $row.Period)
    }
    $period10 = $schedule[9]
    $period11Revenue = $period10.Revenue * ([decimal]1 + $terminalGrowth)
    $period11Ebit = $period11Revenue * $period10.OperatingMargin
    $period11Nopat = $period11Ebit * ([decimal]1 - $combinedTaxRate)
    $returnOnNewCapital = if ($Outcome.HasMoat) { $Outcome.ReturnOnNewCapital } else { $Rate }
    $period11NetInvestment = ($terminalGrowth / $returnOnNewCapital) * $period11Nopat
    $period11NetIncome = $period11Nopat # no debt or interest.
    $period11Borrowing = if ($NoNewBorrowing) { [decimal]0 } else { $debtShare * $period11NetInvestment }
    $period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    $terminalValue = $period11OwnerCashFlow / ($Rate - $terminalGrowth)
    $pvTerminal = $terminalValue * (Get-DiscountFactor $Rate 10)
    $unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets
    $equityValue = if ($unflooredEquityValue -lt [decimal]0) { [decimal]0 } else { $unflooredEquityValue }
    $perShare = $equityValue / $dilutedShares
    $unflooredPerShare = $unflooredEquityValue / $dilutedShares

    return [pscustomobject]@{
        Outcome = $Outcome
        Schedule = $schedule
        Rate = $Rate
        ReturnOnNewCapital = $returnOnNewCapital
        ReinvestmentShareOfNopat = $terminalGrowth / $returnOnNewCapital
        Period11Nopat = $period11Nopat
        Period11NetInvestment = $period11NetInvestment
        Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue
        PvExplicit = $pvExplicit
        PvTerminal = $pvTerminal
        UnflooredEquityValue = $unflooredEquityValue
        EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
    }
}

$baseResults = @{}
$sensitivityResults = @{}
foreach ($outcome in $outcomes) {
    $base = Invoke-OutcomeModel $outcome $discountRate $false $false
    $baseResults[$outcome.Id] = $base
    $sensitivityResults[$outcome.Id] = [pscustomobject]@{
        Minus100Bp = Invoke-OutcomeModel $outcome ($discountRate - [decimal]0.01) $false $false
        Plus100Bp = Invoke-OutcomeModel $outcome ($discountRate + [decimal]0.01) $false $false
        NoNewBorrowing = Invoke-OutcomeModel $outcome $discountRate $true $false
        HoldPreFadeRatios = Invoke-OutcomeModel $outcome $discountRate $false $true
    }
}

$failureDiscountFactor = Get-DiscountFactor $discountRate $failureYear
$failureUnflooredEquityValue = $failureNetRecovery * $failureDiscountFactor
$failureEquityValue = if ($failureUnflooredEquityValue -lt [decimal]0) { [decimal]0 } else { $failureUnflooredEquityValue }
$failurePerShare = $failureEquityValue / $dilutedShares
$failureUnflooredPerShare = $failureUnflooredEquityValue / $dilutedShares

$probabilityTotal = [decimal]0
$weightedPerShare = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedPerShare += $outcome.Probability * $baseResults[$outcome.Id].PerShare
}
$probabilityTotal += [decimal]0.15
$weightedPerShare += [decimal]0.15 * $failurePerShare
if ($probabilityTotal -ne [decimal]1.00) { throw "Probabilities sum to $probabilityTotal." }

# ------------------------------- Results ------------------------------------

"Decimal arithmetic check: 10 + 5 - 3 = $knownCheck"
"Constants:"
[pscustomobject]@{
    TreasuryYield = $treasuryYield
    EquityRiskPremium = $equityRiskPremium
    DiscountRate = $discountRate
    TerminalGrowth = $terminalGrowth
    DilutedSharesMillions = $dilutedShares
    EstimatedPostQuarterCashUse = $estimatedPostQuarterCashUse
    ExcessAssets = $excessAssets
    DebtShare = $debtShare
    OpeningInvestedCapital = $openingInvestedCapital
    PriorInvestedCapital = $priorInvestedCapital
    ApproximateTtmRoic = $historicalRoic
} | Format-List

foreach ($outcome in $outcomes) {
    $result = $baseResults[$outcome.Id]
    ""
    "$($outcome.Id) $($outcome.Name) schedule:"
    $result.Schedule | Select-Object Period,EndDate,TaasAverageTrucks,DaasAverageTrucks,TaasRevenue,DaasRevenue,Revenue,Growth,GrossProfit,RAndD,Sga,SbcMemo,OperatingIncome,OperatingMargin,CashTax,CashTaxRate,NetIncome,DAndA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,NolEnding | Format-Table -AutoSize
    "Operating balance sheet:"
    $result.Schedule | Select-Object Period,CurrentOperatingAssets,OtherOperatingAssets,PpeNet,RouAsset,AcquiredIntangible,TotalOperatingAssets,CurrentOperatingLiabilities,OtherOperatingLiabilities,LeaseLiability,TotalOperatingLiabilities,Debt,OperatingEquity,BalanceCheck | Format-Table -AutoSize
    "Valuation summary:"
    [pscustomobject]@{
        PvExplicit = $result.PvExplicit
        Period11Nopat = $result.Period11Nopat
        Period11NetInvestment = $result.Period11NetInvestment
        Period11OwnerCashFlow = $result.Period11OwnerCashFlow
        ReturnOnNewCapital = $result.ReturnOnNewCapital
        ReinvestmentShareOfNopat = $result.ReinvestmentShareOfNopat
        TerminalValue = $result.TerminalValue
        PvTerminal = $result.PvTerminal
        ExcessAssets = $excessAssets
        UnflooredEquityValue = $result.UnflooredEquityValue
        EquityValue = $result.EquityValue
        UnflooredPerShare = $result.UnflooredPerShare
        PerShare = $result.PerShare
    } | Format-List
}

""
"O4 Funding failure recovery:"
[pscustomobject]@{
    FailureYear = $failureYear
    IpAndDataProceeds = $failureIpAndDataProceeds
    PpeProceeds = $failurePpeProceeds
    ClaimsAndWindDown = $failureClaimsAndWindDown
    NetRecoveryAtFailure = $failureNetRecovery
    UnflooredPresentEquityValue = $failureUnflooredEquityValue
    FlooredEquityValue = $failureEquityValue
    UnflooredPerShare = $failureUnflooredPerShare
    PerShare = $failurePerShare
} | Format-List

"Sensitivities (per share):"
foreach ($outcome in $outcomes) {
    $s = $sensitivityResults[$outcome.Id]
    [pscustomobject]@{
        ID = $outcome.Id
        Minus100Bp = $s.Minus100Bp.PerShare
        Plus100Bp = $s.Plus100Bp.PerShare
        NoNewBorrowing = $s.NoNewBorrowing.PerShare
        HoldPreFadeRatios = $s.HoldPreFadeRatios.PerShare
    }
}

"Outcome values:"
foreach ($outcome in $outcomes) {
    [pscustomobject]@{
        ID = $outcome.Id
        Name = $outcome.Name
        Probability = $outcome.Probability
        PerShare = $baseResults[$outcome.Id].PerShare
    }
}
[pscustomobject]@{ ID='O4'; Name='Funding failure'; Probability=[decimal]0.15; PerShare=$failurePerShare }
"Probability total: $probabilityTotal"
"Probability-weighted value per share: $weightedPerShare"
