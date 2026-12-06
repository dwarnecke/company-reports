# IREN outcome valuation model. Monetary figures are USD millions unless stated.
# Inputs are intentionally grouped here so later stages can change and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Treasury10Y = 0.0492
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0350
[decimal]$TaxRate = 0.2500
[decimal]$DilutedShares = 464.564
[decimal]$ExcessAssets = 4202.000
[decimal]$OpeningDebt = 10596.000
[decimal]$LatestBalanceSheetDebt = 10208.000
[decimal]$LatestBalanceSheetEquity = 5116.000
[decimal]$DebtShare = $LatestBalanceSheetDebt / ($LatestBalanceSheetDebt + $LatestBalanceSheetEquity)
[decimal]$OpeningCash = 500.000
[decimal]$OpeningNwc = -4757.000
[decimal]$OpeningPpe = 12344.000
[decimal]$OpeningOtherOperatingAssets = 1521.000
[decimal]$OpeningTaxLosses = 1731.700
[decimal]$TtmNormalizedOperatingIncome = -515.001
[decimal]$SeptemberExcessAssets = 3502.000
[decimal]$PastInvestedCapital = $LatestBalanceSheetDebt + $LatestBalanceSheetEquity - $SeptemberExcessAssets
[decimal]$PastNormalizedRoic = $TtmNormalizedOperatingIncome / $PastInvestedCapital
[decimal]$CoreWeaveQuarterRevenue = 3661.000
[decimal]$CoreWeaveQuarterOperatingIncome = 207.000
[decimal]$CoreWeaveQuarterOperatingMargin = $CoreWeaveQuarterOperatingIncome / $CoreWeaveQuarterRevenue
[decimal]$EquinixQuarterRevenue = 2571.000
[decimal]$EquinixQuarterOperatingIncome = 600.000
[decimal]$EquinixQuarterOperatingMargin = $EquinixQuarterOperatingIncome / $EquinixQuarterRevenue

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform compounding'; Probability=[decimal]0.25; ReturnOnNewCapital=[decimal]0.15; HasMoat=$true; PreFadeYear=4
        AiRevenue=[decimal[]]@(4300,7000,9450,11812.5,14175,16301.25,18257.4,19900.566,21094.59996,22043.8569582)
        MiningRevenue=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        OperatingMargin=[decimal[]]@(0.04,0.10,0.16,0.20,0.23,0.25,0.25,0.25,0.25,0.25)
        Sbc=[decimal[]]@(300,300,300,300,300,300,320,350,370,400)
        Capex=[decimal[]]@(13500,7000,4725,3543.75,2835,2608.2,2738.61,2985.0849,3164.189994,3306.57854373)
        Da=[decimal[]]@(1500,2400,2700,2800,2835,2608.2,2556.036,2587.07358,2636.824995,2645.26283498)
        OtherReinvestment=[decimal[]]@(600,400,189,236.25,283.5,326.025,365.148,298.50849,316.418999,330.657854)
        NwcRatio=[decimal[]]@(-0.30,-0.15,-0.05,0.00,0.01,0.015,0.02,0.02,0.02,0.02)
        InterestRate=[decimal[]]@(0.045,0.050,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060)
    },
    [pscustomobject]@{
        Id='O2'; Name='Contract harvest'; Probability=[decimal]0.40; ReturnOnNewCapital=$DiscountRate; HasMoat=$false; PreFadeYear=4
        AiRevenue=[decimal[]]@(4000,4400,4500,4400,4000,3700,3600,3636,3690.54,3764.3508)
        MiningRevenue=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        OperatingMargin=[decimal[]]@(0.02,0.08,0.14,0.16,0.15,0.14,0.14,0.15,0.15,0.15)
        Sbc=[decimal[]]@(300,280,250,230,220,210,200,200,200,200)
        Capex=[decimal[]]@(11500,4000,1575,880,600,518,504,509.04,516.6756,527.009112)
        Da=[decimal[]]@(1400,2000,1800,1144,880,666,540,436.32,405.9594,376.43508)
        OtherReinvestment=[decimal[]]@(400,250,90,66,60,55.5,54,54.54,55.3581,56.465262)
        NwcRatio=[decimal[]]@(-0.35,-0.20,-0.05,0.00,0.02,0.02,0.02,0.02,0.02,0.02)
        InterestRate=[decimal[]]@(0.050,0.055,0.060,0.065,0.065,0.065,0.065,0.065,0.065,0.065)
    },
    [pscustomobject]@{
        Id='O3'; Name='Funding reset'; Probability=[decimal]0.20; ReturnOnNewCapital=$DiscountRate; HasMoat=$false; PreFadeYear=4
        AiRevenue=[decimal[]]@(3200,4000,4200,4000,3800,3700,3700,3737,3793.055,3868.9161)
        MiningRevenue=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        OperatingMargin=[decimal[]]@(-0.03,0.02,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
        Sbc=[decimal[]]@(280,220,180,150,130,120,110,110,110,110)
        Capex=[decimal[]]@(7000,1500,840,600,494,444,444,448.44,455.1666,464.269932)
        Da=[decimal[]]@(1200,1500,1260,800,570,444,407,373.7,379.3055,386.89161)
        OtherReinvestment=[decimal[]]@(200,100,84,60,38,37,37,37.37,37.93055,38.689161)
        NwcRatio=[decimal[]]@(-0.40,-0.25,-0.10,0.00,0.02,0.02,0.02,0.02,0.02,0.02)
        InterestRate=[decimal[]]@(0.060,0.070,0.080,0.080,0.080,0.080,0.080,0.080,0.080,0.080)
    },
    [pscustomobject]@{
        Id='O4'; Name='Customer unwind'; Probability=[decimal]0.10; ReturnOnNewCapital=$DiscountRate; HasMoat=$false; PreFadeYear=4
        AiRevenue=[decimal[]]@(1800,1500,1400,1300,1250,1250,1268.75,1287.78125,1313.536875,1346.37529688)
        MiningRevenue=[decimal[]]@(25,0,0,0,0,0,0,0,0,0)
        OperatingMargin=[decimal[]]@(-0.20,-0.10,-0.02,0.02,0.04,0.05,0.055,0.06,0.06,0.06)
        Sbc=[decimal[]]@(250,150,100,70,60,50,50,50,50,50)
        Capex=[decimal[]]@(3000,400,196,130,112.5,100,101.5,103.0225,105.08295,107.71002375)
        Da=[decimal[]]@(1000,500,280,182,150,125,101.5,90.1446875,91.94758125,94.24627078)
        OtherReinvestment=[decimal[]]@(100,50,28,13,12.5,12.5,12.6875,12.8778125,13.13536875,13.46375297)
        NwcRatio=[decimal[]]@(-0.50,-0.20,-0.05,0.00,0.01,0.01,0.01,0.01,0.01,0.01)
        InterestRate=[decimal[]]@(0.070,0.090,0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100)
    }
)

function Invoke-OutcomeModel {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$Rate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNwc
    [decimal]$ppe = $OpeningPpe
    [decimal]$otherOperatingAssets = $OpeningOtherOperatingAssets
    [decimal]$taxLosses = $OpeningTaxLosses
    [decimal]$discountFactor = 1.0
    [decimal]$pvForecast = 0.0
    $rows = @()
    $preIndex = [int]$Outcome.PreFadeYear - 1
    [decimal]$preRevenue = $Outcome.AiRevenue[$preIndex] + $Outcome.MiningRevenue[$preIndex]

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$aiRevenue = $Outcome.AiRevenue[$i]
        [decimal]$miningRevenue = $Outcome.MiningRevenue[$i]
        [decimal]$revenue = $aiRevenue + $miningRevenue
        [decimal]$margin = $Outcome.OperatingMargin[$i]
        [decimal]$capex = $Outcome.Capex[$i]
        [decimal]$da = $Outcome.Da[$i]
        [decimal]$otherReinvestment = $Outcome.OtherReinvestment[$i]
        [decimal]$nwcRatio = $Outcome.NwcRatio[$i]

        if ($HoldPreFadeRatios -and $i -gt $preIndex) {
            $margin = $Outcome.OperatingMargin[$preIndex]
            $capex = $revenue * ($Outcome.Capex[$preIndex] / $preRevenue)
            $da = $revenue * ($Outcome.Da[$preIndex] / $preRevenue)
            $otherReinvestment = $revenue * ($Outcome.OtherReinvestment[$preIndex] / $preRevenue)
            $nwcRatio = $Outcome.NwcRatio[$preIndex]
        }

        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNwc - $nwc
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0.0
        if (-not $NoNewBorrowing) { $netBorrowing = $DebtShare * $netInvestment }

        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $debt * $Outcome.InterestRate[$i]
        [decimal]$pretaxIncome = $ebit - $interest
        [decimal]$tax = 0.0
        [decimal]$taxLossUsed = 0.0
        if ($pretaxIncome -gt 0.0) {
            if ($taxLosses -gt $pretaxIncome) { $taxLossUsed = $pretaxIncome } else { $taxLossUsed = $taxLosses }
            $taxLosses -= $taxLossUsed
            $tax = ($pretaxIncome - $taxLossUsed) * $TaxRate
        } else {
            $taxLosses -= $pretaxIncome
        }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$debtEnd = $debt + $netBorrowing
        [decimal]$ppeEnd = $ppe + $capex - $da
        [decimal]$otherOperatingAssetsEnd = $otherOperatingAssets + $otherReinvestment
        [decimal]$netOperatingAssets = $OpeningCash + $endingNwc + $ppeEnd + $otherOperatingAssetsEnd
        [decimal]$ownerCapital = $netOperatingAssets - $debtEnd
        [decimal]$balanceCheck = $netOperatingAssets - $debtEnd - $ownerCapital

        $discountFactor = $discountFactor / (1.0 + $Rate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvForecast += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period=$i+1; AIRevenue=$aiRevenue; MiningRevenue=$miningRevenue; Revenue=$revenue; Sbc=$Outcome.Sbc[$i]
            Margin=$margin; Ebit=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome; Da=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PvOwnerCashFlow=$pvOwnerCashFlow
            Debt=$debtEnd; Nwc=$endingNwc; Ppe=$ppeEnd; OtherOperatingAssets=$otherOperatingAssetsEnd
            OperatingCash=$OpeningCash; NetOperatingAssets=$netOperatingAssets; OwnerCapital=$ownerCapital; BalanceCheck=$balanceCheck
            TaxLosses=$taxLosses
        }
        $debt = $debtEnd
        $nwc = $endingNwc
        $ppe = $ppeEnd
        $otherOperatingAssets = $otherOperatingAssetsEnd
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = $last.Revenue * (1.0 + $TerminalGrowth)
    [decimal]$period10Margin = $last.Margin
    [decimal]$period11Ebit = $period11Revenue * $period10Margin
    [decimal]$period11Interest = $last.Debt * $Outcome.InterestRate[9]
    [decimal]$period11PretaxIncome = $period11Ebit - $period11Interest
    [decimal]$period11Tax = 0.0
    if ($period11PretaxIncome -gt 0.0) { $period11Tax = $period11PretaxIncome * $TaxRate }
    [decimal]$period11NetIncome = $period11PretaxIncome - $period11Tax
    [decimal]$period11Nopat = $period11Ebit * (1.0 - $TaxRate)
    [decimal]$returnOnNewCapital = $Outcome.ReturnOnNewCapital
    if (-not $Outcome.HasMoat) { $returnOnNewCapital = $Rate }
    [decimal]$period11NetInvestment = ($TerminalGrowth / $returnOnNewCapital) * $period11Nopat
    [decimal]$period11NetBorrowing = 0.0
    if (-not $NoNewBorrowing) { $period11NetBorrowing = $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvForecast + $pvTerminalValue + $ExcessAssets
    [decimal]$unflooredPerShare = $unflooredEquityValue / $DilutedShares
    [decimal]$perShare = $unflooredPerShare
    if ($perShare -lt 0.0) { $perShare = 0.0 }

    [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Rows=$rows; PvForecast=$pvForecast; Period11Revenue=$period11Revenue
        Period11Ebit=$period11Ebit; Period11Interest=$period11Interest; Period11Tax=$period11Tax
        Period11NetIncome=$period11NetIncome; Period11Nopat=$period11Nopat; ReturnOnNewCapital=$returnOnNewCapital
        ReinvestmentShare=($TerminalGrowth/$returnOnNewCapital); Period11NetInvestment=$period11NetInvestment
        Period11NetBorrowing=$period11NetBorrowing; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PvTerminalValue=$pvTerminalValue; UnflooredEquityValue=$unflooredEquityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Small known check required by the common policy: 100 discounted one year at 10% = 90.90909...
[decimal]$knownCheckFactor = 1.0 / 1.10
[decimal]$knownCheck = 100.0 * $knownCheckFactor
[decimal]$knownCheckDifference = $knownCheck - [decimal]90.90909090909090909090909091
if ($knownCheckDifference -lt 0.0) { $knownCheckDifference = -$knownCheckDifference }
if ($knownCheckDifference -gt [decimal]0.00000000000000000000000001) {
    throw "Discount-factor check failed: $knownCheck"
}

$Results = @()
$Sensitivities = @()
foreach ($outcome in $Outcomes) {
    $base = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate
    $lowerRate = Invoke-OutcomeModel -Outcome $outcome -Rate ($DiscountRate - [decimal]0.01)
    $higherRate = Invoke-OutcomeModel -Outcome $outcome -Rate ($DiscountRate + [decimal]0.01)
    $noBorrowing = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -NoNewBorrowing
    $heldRatios = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -HoldPreFadeRatios
    $Results += $base
    $Sensitivities += [pscustomobject]@{
        Id=$outcome.Id; Minus100bp=$lowerRate.PerShare; Plus100bp=$higherRate.PerShare
        NoNewBorrowing=$noBorrowing.PerShare; HeldRatios=$heldRatios.PerShare
    }
}

# O5 restructuring recovery bridge; common is junior to all listed claims.
[decimal]$restructuringGrossRecovery = 4222 + 2644 + (12344 * [decimal]0.50) + (192 * [decimal]0.70) + 70 + ((456 + 450) * [decimal]0.10) + 410
[decimal]$restructuringClaims = 10740 + 2583 + 2544 + 112 + 43 + 500
[decimal]$restructuringUnflooredValue = $restructuringGrossRecovery - $restructuringClaims
[decimal]$restructuringUnflooredPerShare = $restructuringUnflooredValue / $DilutedShares
[decimal]$probabilityWeightedPerShare = 0.0
foreach ($outcome in $Outcomes) {
    $outcomeResult = $Results | Where-Object { $_.Id -eq $outcome.Id }
    $probabilityWeightedPerShare += $outcome.Probability * $outcomeResult.PerShare
}
# O5 has 0.05 probability and a floored value of zero, so it adds zero.

Write-Output "Known calculation check: 100 / 1.10 = $knownCheck"
Write-Output "r=$DiscountRate; g=$TerminalGrowth; shares=$DilutedShares; excess_assets=$ExcessAssets; L=$DebtShare"
Write-Output "past_normalized_roic=$PastNormalizedRoic; CoreWeave_Q3_margin=$CoreWeaveQuarterOperatingMargin; Equinix_Q3_margin=$EquinixQuarterOperatingMargin"
foreach ($result in $Results) {
    Write-Output ""
    Write-Output ("{0} {1}: unfloored/share={2:N4}; floored/share={3:N4}; PV forecast={4:N1}; PV terminal={5:N1}" -f $result.Id,$result.Name,$result.UnflooredPerShare,$result.PerShare,$result.PvForecast,$result.PvTerminalValue)
    $result.Rows | Format-Table Period,Revenue,Margin,Ebit,Interest,Tax,NetIncome,Da,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,PvOwnerCashFlow,Debt,Nwc,Ppe,OwnerCapital -AutoSize
    Write-Output ("Terminal: P11 revenue={0:N1}; EBIT={1:N1}; interest={2:N1}; NI={3:N1}; NOPAT={4:N1}; R={5:P2}; reinvest share={6:P2}; net investment={7:N1}; owner CF={8:N1}; TV={9:N1}" -f $result.Period11Revenue,$result.Period11Ebit,$result.Period11Interest,$result.Period11NetIncome,$result.Period11Nopat,$result.ReturnOnNewCapital,$result.ReinvestmentShare,$result.Period11NetInvestment,$result.Period11OwnerCashFlow,$result.TerminalValue)
}
Write-Output ""
Write-Output "Sensitivities"
$Sensitivities | Format-Table -AutoSize
Write-Output ("O5 restructuring: gross recovery={0:N1}; claims={1:N1}; unfloored value={2:N1}; unfloored/share={3:N4}; floored/share=0" -f $restructuringGrossRecovery,$restructuringClaims,$restructuringUnflooredValue,$restructuringUnflooredPerShare)
Write-Output ("Probability-weighted per-share value={0:N4}" -f $probabilityWeightedPerShare)
