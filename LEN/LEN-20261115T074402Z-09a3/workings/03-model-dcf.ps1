$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Lennar (LEN) model-stage DCF. Currency is USD millions unless stated.
# Every numeric input is declared here so a later stage can change and rerun it.

[decimal]$known = (([decimal]100 + [decimal]50 - [decimal]25) / [decimal]5)
if ($known -ne [decimal]25) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "SELF TEST: (100 + 50 - 25) / 5 = $known (expected 25)"

# Common constants
[decimal]$treasury10y = [decimal]0.0515       # Treasury, 2026-11-13
[decimal]$impliedErp = [decimal]0.0441        # Damodaran, 2026-11-01
[decimal]$r = $treasury10y + $impliedErp
[decimal]$g = [decimal]0.0300
[decimal]$sharesMillion = [decimal]237.900239
[decimal]$excessCash = [decimal]426.451
[decimal]$otherInvestments = [decimal]533.533
[decimal]$excessAssets = $excessCash + $otherInvestments
[decimal]$homebuildingDebt = [decimal]4297.251
[decimal]$commonEquity = [decimal]21558.959
[decimal]$openingInvestedCapital = $homebuildingDebt + $commonEquity - $excessCash - $otherInvestments
[decimal]$L = $homebuildingDebt / $openingInvestedCapital
[decimal]$taxRate = [decimal]0.2500
[decimal]$nciRevenueRatio = [decimal]0.0003
[decimal]$financialServicesFundedAssets = [decimal]1886.721 + [decimal]36.950 + [decimal]124.407
[decimal]$financialServicesAssetFunding = [decimal]1448.949 + [decimal]20.600 + [decimal]114.899
[decimal]$financialServicesFundedShare = $financialServicesAssetFunding / $financialServicesFundedAssets
[decimal]$financialServicesOwnerShare = [decimal]1 - $financialServicesFundedShare
[decimal]$cbo2035NominalGdp = [decimal]45012
[decimal]$cbo2036NominalGdp = [decimal]46712
[decimal]$cbo2036NominalGdpGrowth = $cbo2036NominalGdp / $cbo2035NominalGdp - [decimal]1

# Latest-quarter and guidance inputs used for the period-1 reconciliation.
[decimal]$q3Revenue = [decimal]8046.119
[decimal]$q3AdjustedNetIncome = [decimal]294.300
[decimal]$q3ReportedEbit = [decimal]444.639
[decimal]$q3TechnologyMarkLoss = [decimal]53.335
[decimal]$q3FinancialServicesOneTimeGain = [decimal]39.200
[decimal]$q3AdjustedEbit = $q3ReportedEbit + $q3TechnologyMarkLoss - $q3FinancialServicesOneTimeGain
[decimal]$q3DandA9m = [decimal]104.610
[decimal]$q2DandA6m = [decimal]68.708
[decimal]$q3Capex9m = [decimal]40.829
[decimal]$q2Capex6m = [decimal]48.848
[decimal]$q3TaxRate = [decimal]0.264
[decimal]$q3HomeGrossMargin = [decimal]0.158
[decimal]$q3HomeSgaRatio = [decimal]0.092
[decimal]$q3HomeNetMargin = [decimal]0.066
[decimal]$q4GuidedDeliveriesMid = [decimal]22500
[decimal]$q4GuidedAspMid = [decimal]375000
[decimal]$q4GuidedHomeGrossMarginMid = [decimal]0.1575
[decimal]$futureDaysInCurrentQ4 = [decimal]15
[decimal]$daysInCurrentQ4 = [decimal]91
[decimal]$futureCurrentQ4HomeRevenue = ($q4GuidedDeliveriesMid * $q4GuidedAspMid / [decimal]1000000) * ($futureDaysInCurrentQ4 / $daysInCurrentQ4)

# Q3 2026 regional delivery mix and ASP. Regional future ASPs are scaled so the
# weighted average equals each scenario's total ASP input.
[decimal]$q3EastDeliveries = [decimal]5017
[decimal]$q3CentralDeliveries = [decimal]5322
[decimal]$q3SouthCentralDeliveries = [decimal]5969
[decimal]$q3WestDeliveries = [decimal]4529
[decimal]$q3RegionalDeliveries = $q3EastDeliveries + $q3CentralDeliveries + $q3SouthCentralDeliveries + $q3WestDeliveries
[decimal]$eastDeliveryShare = $q3EastDeliveries / $q3RegionalDeliveries
[decimal]$centralDeliveryShare = $q3CentralDeliveries / $q3RegionalDeliveries
[decimal]$southCentralDeliveryShare = $q3SouthCentralDeliveries / $q3RegionalDeliveries
[decimal]$westDeliveryShare = $q3WestDeliveries / $q3RegionalDeliveries
[decimal]$q3EastAsp = [decimal]372000
[decimal]$q3CentralAsp = [decimal]365000
[decimal]$q3SouthCentralAsp = [decimal]230000
[decimal]$q3WestAsp = [decimal]571000
[decimal]$q3MixAsp = ($eastDeliveryShare * $q3EastAsp) + ($centralDeliveryShare * $q3CentralAsp) + ($southCentralDeliveryShare * $q3SouthCentralAsp) + ($westDeliveryShare * $q3WestAsp)

[decimal[]]$interestRates = @(
    [decimal]0.053, [decimal]0.055, [decimal]0.056, [decimal]0.055, [decimal]0.055,
    [decimal]0.055, [decimal]0.055, [decimal]0.055, [decimal]0.055, [decimal]0.055
)

function Decimals([string]$values) {
    return [decimal[]]($values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Scenario(
    [string]$id, [string]$name, [decimal]$probability,
    [string]$deliveries, [string]$asp, [string]$fsRevenuePerDelivery,
    [string]$multifamilyRevenue, [string]$homeOtherRevenue,
    [string]$ebitMargin, [string]$dAndARatio, [string]$capexRatio,
    [string]$wcInvestmentRatio, [string]$otherReinvestmentRatio
) {
    return [ordered]@{
        Id = $id; Name = $name; Probability = $probability
        Deliveries = Decimals $deliveries
        Asp = Decimals $asp
        FsRevenuePerDelivery = Decimals $fsRevenuePerDelivery
        MultifamilyRevenue = Decimals $multifamilyRevenue
        HomeOtherRevenue = Decimals $homeOtherRevenue
        EbitMargin = Decimals $ebitMargin
        DandARatio = Decimals $dAndARatio
        CapexRatio = Decimals $capexRatio
        WcInvestmentRatio = Decimals $wcInvestmentRatio
        OtherReinvestmentRatio = Decimals $otherReinvestmentRatio
    }
}

$scenarios = @(
    (Scenario 'O1' 'Manufacturing Flywheel' ([decimal]0.27) `
        '83000,87000,91000,95000,98000,100000,101500,103000,104000,104500' `
        '378000,387450,397136.25,407064.65625,417241.27265625,427672.30447265625,438364.11208447265625,449323.21488658447265625,460556.29525874908447265625,472070.20264021781158447265625' `
        '11500,11800,12100,12400,12700,12950,13200,13450,13700,13950' `
        '200,206,212.18,218.5454,225.101762,231.85481486,238.8104593058,245.974773084974,253.35401627752322,260.9546367658489166' `
        '100,103,106.09,109.2727,112.550881,115.92740743,119.4052296529,122.987386542487,126.67700813876161,130.4773183829244583' `
        '0.080,0.095,0.110,0.120,0.127,0.130,0.130,0.129,0.127,0.1265' `
        '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
        '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
        '0.040,0.030,0.020,0.015,0.012,0.012,0.012,0.012,0.012,0.012' `
        '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'),
    (Scenario 'O2' 'Incentive Equilibrium' ([decimal]0.50) `
        '80000,80000,81000,81000,82000,82000,83000,83000,84000,84200' `
        '370000,379250,388731.25,398449.53125,408410.76953125,418621.03876953125,429086.56473876953125,439813.72885723876953125,450809.07207866973876953125,462079.29888063648223876953125' `
        '11500,11600,11700,11800,11900,12000,12100,12200,12300,12400' `
        '180,185.4,190.962,196.69086,202.5915858,208.669333374,214.92941337522,221.3772957764766,228.018614649770898,234.85917308926402494' `
        '100,103,106.09,109.2727,112.550881,115.92740743,119.4052296529,122.987386542487,126.67700813876161,130.4773183829244583' `
        '0.060,0.070,0.078,0.082,0.084,0.085,0.085,0.084,0.083,0.082' `
        '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
        '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
        '0.050,0.040,0.035,0.030,0.027,0.025,0.025,0.025,0.025,0.025' `
        '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'),
    (Scenario 'O3' 'Land-Bank Unwind' ([decimal]0.21) `
        '68000,64000,62000,62000,63000,64000,65000,66000,67000,68000' `
        '350000,355250,360578.75,365987.43125,373307.179875,380773.3234725,388388.78994195,396156.565740789,404079.69705560478,412161.2909967168756' `
        '10500,10300,10100,10000,10000,10100,10200,10300,10400,10500' `
        '150,145,140,140,142,145,148,152,156,160' `
        '80,75,70,70,72,74,76,78,80,82' `
        '0.025,0.010,-0.005,0.000,0.008,0.015,0.022,0.027,0.030,0.032' `
        '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
        '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
        '0.070,0.070,0.065,0.055,0.050,0.045,0.042,0.040,0.040,0.040' `
        '0.005,0.005,0.005,0.004,0.004,0.003,0.003,0.002,0.002,0.002')
)

function DiscountFactors([decimal]$rate, [int]$count) {
    [decimal[]]$result = @()
    [decimal]$factor = [decimal]1
    for ($t = 1; $t -le $count; $t++) {
        $factor = $factor * ([decimal]1 + $rate)
        $result += ([decimal]1 / $factor)
    }
    return $result
}

function ModelOperatingScenario($scenario, [decimal]$discountRate, [bool]$includeNetBorrowing = $true) {
    [decimal[]]$dfs = DiscountFactors $discountRate 10
    $rows = @()
    [decimal]$openingIC = $openingInvestedCapital
    [decimal]$openingDebt = $homebuildingDebt
    [decimal]$pvExplicit = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$aspScale = $scenario.Asp[$i] / $q3MixAsp
        [decimal]$eastRevenue = $scenario.Deliveries[$i] * $eastDeliveryShare * ($q3EastAsp * $aspScale) / [decimal]1000000
        [decimal]$centralRevenue = $scenario.Deliveries[$i] * $centralDeliveryShare * ($q3CentralAsp * $aspScale) / [decimal]1000000
        [decimal]$southCentralRevenue = $scenario.Deliveries[$i] * $southCentralDeliveryShare * ($q3SouthCentralAsp * $aspScale) / [decimal]1000000
        [decimal]$westRevenue = $scenario.Deliveries[$i] * $westDeliveryShare * ($q3WestAsp * $aspScale) / [decimal]1000000
        [decimal]$homeSalesRevenue = $eastRevenue + $centralRevenue + $southCentralRevenue + $westRevenue
        [decimal]$fsRevenue = $scenario.Deliveries[$i] * $scenario.FsRevenuePerDelivery[$i] / [decimal]1000000
        [decimal]$revenue = $homeSalesRevenue + $scenario.HomeOtherRevenue[$i] + $fsRevenue + $scenario.MultifamilyRevenue[$i]
        [decimal]$ebit = $revenue * $scenario.EbitMargin[$i]
        [decimal]$interest = $openingDebt * $interestRates[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt [decimal]0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$nci = if ($pretax -gt [decimal]0) { $revenue * $nciRevenueRatio } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax - $nci
        [decimal]$dAndA = $revenue * $scenario.DandARatio[$i]
        [decimal]$capex = $revenue * $scenario.CapexRatio[$i]
        [decimal]$wcInvestment = $revenue * $scenario.WcInvestmentRatio[$i]
        [decimal]$otherReinvestment = $revenue * $scenario.OtherReinvestmentRatio[$i]
        [decimal]$netInvestment = $capex - $dAndA + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($includeNetBorrowing) { $L * $netInvestment } else { [decimal]0 }
        [decimal]$ownerCash = $netIncome + $dAndA - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingIC = $openingIC + $netInvestment
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$pvOwnerCash = $ownerCash * $dfs[$i]
        $pvExplicit += $pvOwnerCash
        $rows += [pscustomobject]@{
            T = $i + 1; EndDate = (Get-Date '2026-11-15').AddYears($i + 1).ToString('yyyy-MM-dd')
            Deliveries = $scenario.Deliveries[$i]; ASP = $scenario.Asp[$i]
            EastRevenue = $eastRevenue; CentralRevenue = $centralRevenue
            SouthCentralRevenue = $southCentralRevenue; WestRevenue = $westRevenue
            HomeOtherRevenue = $scenario.HomeOtherRevenue[$i]; FinancialServicesRevenue = $fsRevenue
            MultifamilyRevenue = $scenario.MultifamilyRevenue[$i]; Revenue = $revenue
            EBIT = $ebit; EBITMargin = $scenario.EbitMargin[$i]; Interest = $interest
            PretaxIncome = $pretax; Tax = $tax; NCI = $nci; NetIncomeCommon = $netIncome
            DandA = $dAndA; Capex = $capex; WCInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash
            OpeningInvestedCapital = $openingIC; EndingInvestedCapital = $endingIC
            OpeningDebt = $openingDebt; EndingDebt = $endingDebt
            DiscountFactor = $dfs[$i]; PVOwnerCash = $pvOwnerCash
        }
        $openingIC = $endingIC
        $openingDebt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    [decimal]$terminalEbit = $terminalRevenue * $scenario.EbitMargin[9]
    [decimal]$terminalInterest = $last.EndingDebt * $interestRates[9]
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * $taxRate } else { [decimal]0 }
    [decimal]$terminalNci = if ($terminalPretax -gt [decimal]0) { $terminalRevenue * $nciRevenueRatio } else { [decimal]0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax - $terminalNci
    [decimal]$terminalDandA = $terminalRevenue * $scenario.DandARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $scenario.CapexRatio[9]
    [decimal]$terminalWc = $terminalRevenue * $scenario.WcInvestmentRatio[9]
    [decimal]$terminalOther = $terminalRevenue * $scenario.OtherReinvestmentRatio[9]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDandA + $terminalWc + $terminalOther
    [decimal]$terminalNetBorrowing = if ($includeNetBorrowing) { $L * $terminalNetInvestment } else { [decimal]0 }
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDandA - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($discountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $dfs[9]
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt [decimal]0) { $unflooredEquityValue } else { [decimal]0 }
    [decimal]$perShare = $equityValue / $sharesMillion
    [decimal]$nopat = $terminalEbit * ([decimal]1 - $taxRate)
    [decimal]$reinvestmentRate = if ($nopat -ne [decimal]0) { $terminalNetInvestment / $nopat } else { [decimal]0 }
    [decimal]$impliedRonic = if ($reinvestmentRate -ne [decimal]0) { $g / $reinvestmentRate } else { [decimal]0 }
    [decimal]$terminalNopatGrowth = ($terminalEbit - $last.EBIT) * ([decimal]1 - $taxRate)
    [decimal]$balanceSheetRonic = if ($terminalNetInvestment -ne [decimal]0) { $terminalNopatGrowth / $terminalNetInvestment } else { [decimal]0 }

    return [pscustomobject]@{
        Scenario = $scenario; Rows = $rows; PVExplicit = $pvExplicit
        TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEbit
        TerminalNetIncome = $terminalNetIncome; TerminalDandA = $terminalDandA
        TerminalCapex = $terminalCapex; TerminalWCInvestment = $terminalWc
        TerminalOtherReinvestment = $terminalOther; TerminalNetInvestment = $terminalNetInvestment
        TerminalNetBorrowing = $terminalNetBorrowing; TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue; PVTerminal = $pvTerminal
        UnflooredEquityValue = $unflooredEquityValue; EquityValue = $equityValue
        PerShare = $perShare; ReinvestmentRate = $reinvestmentRate
        ImpliedRONIC = $impliedRonic; BalanceSheetRONIC = $balanceSheetRonic
    }
}

function PreFadeSensitivity($scenario) {
    # Years 1-5 use the main path. Years 6-10 hold the year-5 total revenue growth,
    # EBIT margin, D&A/capex/WC/other ratios instead of fading to the terminal setup.
    $base = ModelOperatingScenario $scenario $r $true
    [decimal[]]$dfs = DiscountFactors $r 10
    [decimal]$pv = [decimal]0
    [decimal]$openingIC = $openingInvestedCapital
    [decimal]$openingDebt = $homebuildingDebt
    [decimal]$revenue = [decimal]0
    [decimal]$growth5 = $base.Rows[4].Revenue / $base.Rows[3].Revenue - [decimal]1
    [decimal]$margin5 = $scenario.EbitMargin[4]
    [decimal]$da5 = $scenario.DandARatio[4]
    [decimal]$capex5 = $scenario.CapexRatio[4]
    [decimal]$wc5 = $scenario.WcInvestmentRatio[4]
    [decimal]$other5 = $scenario.OtherReinvestmentRatio[4]
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -lt 5) {
            $revenue = $base.Rows[$i].Revenue
            [decimal]$margin = $scenario.EbitMargin[$i]
            [decimal]$daRatio = $scenario.DandARatio[$i]
            [decimal]$capexRatio = $scenario.CapexRatio[$i]
            [decimal]$wcRatio = $scenario.WcInvestmentRatio[$i]
            [decimal]$otherRatio = $scenario.OtherReinvestmentRatio[$i]
        } else {
            $revenue = $revenue * ([decimal]1 + $growth5)
            [decimal]$margin = $margin5
            [decimal]$daRatio = $da5
            [decimal]$capexRatio = $capex5
            [decimal]$wcRatio = $wc5
            [decimal]$otherRatio = $other5
        }
        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $openingDebt * $interestRates[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt [decimal]0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$nci = if ($pretax -gt [decimal]0) { $revenue * $nciRevenueRatio } else { [decimal]0 }
        [decimal]$ni = $pretax - $tax - $nci
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$wc = $revenue * $wcRatio
        [decimal]$other = $revenue * $otherRatio
        [decimal]$netInv = $capex - $da + $wc + $other
        [decimal]$borrow = $L * $netInv
        [decimal]$ocf = $ni + $da - $capex - $wc - $other + $borrow
        $pv += $ocf * $dfs[$i]
        $openingIC += $netInv
        $openingDebt += $borrow
    }
    [decimal]$termRev = $revenue * ([decimal]1 + $g)
    [decimal]$termEbit = $termRev * $margin5
    [decimal]$termInterest = $openingDebt * $interestRates[9]
    [decimal]$termPretax = $termEbit - $termInterest
    [decimal]$termTax = if ($termPretax -gt [decimal]0) { $termPretax * $taxRate } else { [decimal]0 }
    [decimal]$termNci = if ($termPretax -gt [decimal]0) { $termRev * $nciRevenueRatio } else { [decimal]0 }
    [decimal]$termNi = $termPretax - $termTax - $termNci
    [decimal]$termDa = $termRev * $da5
    [decimal]$termCapex = $termRev * $capex5
    [decimal]$termWc = $termRev * $wc5
    [decimal]$termOther = $termRev * $other5
    [decimal]$termNetInv = $termCapex - $termDa + $termWc + $termOther
    [decimal]$termBorrow = $L * $termNetInv
    [decimal]$termOcf = $termNi + $termDa - $termCapex - $termWc - $termOther + $termBorrow
    [decimal]$tv = $termOcf / ($r - $g)
    [decimal]$unfloored = $pv + $tv * $dfs[9] + $excessAssets
    [decimal]$floored = if ($unfloored -gt [decimal]0) { $unfloored } else { [decimal]0 }
    return [pscustomobject]@{ Growth5 = $growth5; PerShare = $floored / $sharesMillion; UnflooredEquityValue = $unfloored }
}

function ModelDefaultScenario([decimal]$discountRate, [bool]$includeNetBorrowing = $true) {
    [decimal[]]$dfs = DiscountFactors $discountRate 2
    $inputs = @(
        [ordered]@{ T=1; Deliveries=[decimal]55000; ASP=[decimal]330000; FsPerHome=[decimal]9000; Multifamily=[decimal]100; HomeOther=[decimal]50; EbitMargin=[decimal]-0.050; DaRatio=[decimal]0.004; CapexRatio=[decimal]0.0025; WcRatio=[decimal]-0.020; OtherRatio=[decimal]0.050; BorrowRatio=[decimal]-0.030 },
        [ordered]@{ T=2; Deliveries=[decimal]35000; ASP=[decimal]300000; FsPerHome=[decimal]7000; Multifamily=[decimal]50; HomeOther=[decimal]25; EbitMargin=[decimal]-0.120; DaRatio=[decimal]0.004; CapexRatio=[decimal]0.0010; WcRatio=[decimal]-0.080; OtherRatio=[decimal]0.040; BorrowRatio=[decimal]-0.050 }
    )
    $rows = @()
    [decimal]$openingDebt = $homebuildingDebt
    [decimal]$pvCalls = [decimal]0
    foreach ($x in $inputs) {
        [decimal]$homeRevenue = $x.Deliveries * $x.ASP / [decimal]1000000
        [decimal]$fsRevenue = $x.Deliveries * $x.FsPerHome / [decimal]1000000
        [decimal]$revenue = $homeRevenue + $fsRevenue + $x.Multifamily + $x.HomeOther
        [decimal]$ebit = $revenue * $x.EbitMargin
        [decimal]$interest = $openingDebt * $interestRates[$x.T - 1]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = [decimal]0
        [decimal]$ni = $pretax
        [decimal]$da = $revenue * $x.DaRatio
        [decimal]$capex = $revenue * $x.CapexRatio
        [decimal]$wc = $revenue * $x.WcRatio
        [decimal]$other = $revenue * $x.OtherRatio
        [decimal]$borrow = if ($includeNetBorrowing) { $revenue * $x.BorrowRatio } else { [decimal]0 }
        [decimal]$ownerCash = $ni + $da - $capex - $wc - $other + $borrow
        [decimal]$pv = $ownerCash * $dfs[$x.T - 1]
        $pvCalls += $pv
        $rows += [pscustomobject]@{
            T=$x.T; EndDate=(Get-Date '2026-11-15').AddYears($x.T).ToString('yyyy-MM-dd')
            Deliveries=$x.Deliveries; ASP=$x.ASP; Revenue=$revenue; EBIT=$ebit
            EBITMargin=$x.EbitMargin; Interest=$interest; PretaxIncome=$pretax; Tax=$tax
            NetIncomeCommon=$ni; DandA=$da; Capex=$capex; WCInvestment=$wc
            OtherReinvestment=$other; NetBorrowing=$borrow; OwnerCash=$ownerCash
            DiscountFactor=$dfs[$x.T - 1]; PVOwnerCash=$pv
        }
        $openingDebt += $borrow
    }
    [decimal]$commonRecovery = [decimal]0
    [decimal]$unfloored = $excessAssets + $pvCalls + $commonRecovery
    [decimal]$floored = if ($unfloored -gt [decimal]0) { $unfloored } else { [decimal]0 }
    return [pscustomobject]@{
        Rows=$rows; PVCalls=$pvCalls; Recovery=$commonRecovery; UnflooredEquityValue=$unfloored
        EquityValue=$floored; PerShare=$floored/$sharesMillion
    }
}

Write-Output ("CONSTANTS: Treasury={0:P4}; ERP={1:P4}; r={2:P4}; g={3:P4}; shares(m)={4:N6}; excess assets={5:N3}; opening IC={6:N3}; financial debt={7:N3}; L={8:P6}" -f $treasury10y,$impliedErp,$r,$g,$sharesMillion,$excessAssets,$openingInvestedCapital,$homebuildingDebt,$L)
Write-Output ("ASSET FUNDING: FS assets={0:N3}; matched funding={1:N3}; funded share={2:P6}; owner share={3:P6}; CBO 2036 nominal GDP growth={4:P4}" -f $financialServicesFundedAssets,$financialServicesAssetFunding,$financialServicesFundedShare,$financialServicesOwnerShare,$cbo2036NominalGdpGrowth)
Write-Output ("PERIOD 1 COMPONENT: current Q4 guidance midpoint home revenue={0:N3}; future 15/91 portion={1:N3}" -f ($q4GuidedDeliveriesMid*$q4GuidedAspMid/[decimal]1000000),$futureCurrentQ4HomeRevenue)
Write-Output ("LATEST Q ANNUALIZED: revenue={0:N3}; adjusted EBIT margin={1:P4}; adjusted NI margin={2:P4}; D&A={3:N3}; net capex={4:N3}; tax={5:P2}" -f ($q3Revenue*4),($q3AdjustedEbit/$q3Revenue),($q3AdjustedNetIncome/$q3Revenue),(($q3DandA9m-$q2DandA6m)*4),(($q3Capex9m-$q2Capex6m)*4),$q3TaxRate)

$results = @()
foreach ($scenario in $scenarios) {
    $base = ModelOperatingScenario $scenario $r $true
    $noBorrow = ModelOperatingScenario $scenario $r $false
    $lowerRate = ModelOperatingScenario $scenario ($r - [decimal]0.01) $true
    $higherRate = ModelOperatingScenario $scenario ($r + [decimal]0.01) $true
    $preFade = PreFadeSensitivity $scenario
    $results += [pscustomobject]@{
        Id=$scenario.Id; Name=$scenario.Name; Probability=$scenario.Probability
        Base=$base; NoBorrow=$noBorrow; LowerRate=$lowerRate; HigherRate=$higherRate; PreFade=$preFade
    }
    Write-Output ""
    Write-Output ("SCENARIO {0} {1} probability={2:P2}" -f $scenario.Id,$scenario.Name,$scenario.Probability)
    $base.Rows | Format-Table T,EndDate,Deliveries,ASP,EastRevenue,CentralRevenue,SouthCentralRevenue,WestRevenue,HomeOtherRevenue,FinancialServicesRevenue,MultifamilyRevenue,Revenue,EBIT,Interest,PretaxIncome,Tax,NCI,NetIncomeCommon,DandA,Capex,WCInvestment,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCash,OpeningInvestedCapital,EndingInvestedCapital,OpeningDebt,EndingDebt,DiscountFactor,PVOwnerCash -AutoSize | Out-String -Width 600 | Write-Output
    Write-Output ("TERMINAL: revenue={0:N3}; EBIT={1:N3}; NI={2:N3}; D&A={3:N3}; capex={4:N3}; WC={5:N3}; other reinvest={6:N3}; net investment={7:N3}; net borrowing={8:N3}; owner cash={9:N3}; reinvestment rate={10:P4}; implied RONIC={11:P4}; balance RONIC={12:P4}" -f $base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalNetIncome,$base.TerminalDandA,$base.TerminalCapex,$base.TerminalWCInvestment,$base.TerminalOtherReinvestment,$base.TerminalNetInvestment,$base.TerminalNetBorrowing,$base.TerminalOwnerCash,$base.ReinvestmentRate,$base.ImpliedRONIC,$base.BalanceSheetRONIC)
    Write-Output ("FADE CHECK: year-5 growth={0:P4}; year-10 growth={1:P4}; year-10 NI margin={2:P4}; year-10 owner-cash margin={3:P4}" -f $preFade.Growth5,($base.Rows[9].Revenue/$base.Rows[8].Revenue-[decimal]1),($base.Rows[9].NetIncomeCommon/$base.Rows[9].Revenue),($base.Rows[9].OwnerCash/$base.Rows[9].Revenue))
    Write-Output ("VALUE: explicit PV={0:N3}; terminal PV={1:N3}; excess assets={2:N3}; unfloored equity={3:N3}; per share={4:N2}; no-borrow per share={5:N2}; r-100bp={6:N2}; r+100bp={7:N2}; pre-fade held per share={8:N2}" -f $base.PVExplicit,$base.PVTerminal,$excessAssets,$base.UnflooredEquityValue,$base.PerShare,$noBorrow.PerShare,$lowerRate.PerShare,$higherRate.PerShare,$preFade.PerShare)
}

$default = ModelDefaultScenario $r $true
$defaultNoBorrow = ModelDefaultScenario $r $false
Write-Output ""
Write-Output "SCENARIO O4 Funding Break probability=2.00%"
$default.Rows | Format-Table T,EndDate,Deliveries,ASP,Revenue,EBIT,Interest,PretaxIncome,Tax,NetIncomeCommon,DandA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,DiscountFactor,PVOwnerCash -AutoSize | Out-String -Width 400 | Write-Output
Write-Output ("DEFAULT VALUE: PV cash calls={0:N3}; excess assets before calls={1:N3}; common recovery={2:N3}; unfloored equity={3:N3}; floored per share={4:N2}; no-borrow unfloored={5:N3}; no-borrow floored per share={6:N2}" -f $default.PVCalls,$excessAssets,$default.Recovery,$default.UnflooredEquityValue,$default.PerShare,$defaultNoBorrow.UnflooredEquityValue,$defaultNoBorrow.PerShare)

[decimal]$weightedValue = [decimal]0
[decimal]$weightedNoBorrow = [decimal]0
[decimal]$weightedLowerRate = [decimal]0
[decimal]$weightedHigherRate = [decimal]0
[decimal]$weightedPreFade = [decimal]0
foreach ($result in $results) {
    $weightedValue += $result.Probability * $result.Base.PerShare
    $weightedNoBorrow += $result.Probability * $result.NoBorrow.PerShare
    $weightedLowerRate += $result.Probability * $result.LowerRate.PerShare
    $weightedHigherRate += $result.Probability * $result.HigherRate.PerShare
    $weightedPreFade += $result.Probability * $result.PreFade.PerShare
}
$weightedValue += [decimal]0.02 * $default.PerShare
Write-Output ""
Write-Output ("PROBABILITY SUM={0:N12}; WEIGHTED PER-SHARE VALUE={1:N4}" -f (($scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + [decimal]0.02),$weightedValue)
Write-Output ("WEIGHTED SENSITIVITIES: no borrowing={0:N4}; r-100bp={1:N4}; r+100bp={2:N4}; pre-fade held={3:N4}" -f $weightedNoBorrow,$weightedLowerRate,$weightedHigherRate,$weightedPreFade)

# Compact machine-readable output for audit/reuse. The script remains the source of inputs.
$summaryRows = @()
foreach ($result in $results) {
    $summaryRows += [pscustomobject]@{
        ID=$result.Id; Name=$result.Name; Probability=$result.Probability
        PerShare=$result.Base.PerShare; UnflooredEquityValue=$result.Base.UnflooredEquityValue
        NoBorrowPerShare=$result.NoBorrow.PerShare; LowerRatePerShare=$result.LowerRate.PerShare
        HigherRatePerShare=$result.HigherRate.PerShare; PreFadePerShare=$result.PreFade.PerShare
    }
}
$summaryRows += [pscustomobject]@{ID='O4';Name='Funding Break';Probability=[decimal]0.02;PerShare=$default.PerShare;UnflooredEquityValue=$default.UnflooredEquityValue;NoBorrowPerShare=$defaultNoBorrow.PerShare;LowerRatePerShare=$null;HigherRatePerShare=$null;PreFadePerShare=$null}
$summaryRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '03-model-summary.csv')

foreach ($result in $results) {
    $result.Base.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot ("03-model-{0}-schedule.csv" -f $result.Id.ToLowerInvariant()))
}
$default.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '03-model-o4-schedule.csv')
