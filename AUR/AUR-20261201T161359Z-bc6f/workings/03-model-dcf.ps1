$ErrorActionPreference = 'Stop'

# USD and shares in millions except fee or cost per mile, truck counts and rates.
# Sources and judgment labels are given in the Model stage document.
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0462
$discountRate = $treasuryYield + $equityRiskPremium
$rateShock = [decimal]0.01
$shares = [decimal]2164.616126
$cashAndInvestmentsSep = [decimal]1034
$cashBurnQ4 = [decimal]250
$capexQ4 = [decimal]58
$physicalDAQ4 = [decimal]6
$preValuationQ4Fraction = [decimal]2 / [decimal]3
$remainingQ4Fraction = [decimal]1 / [decimal]3
$minCash = [decimal]100
$restrictedCash = [decimal]17
$ppeSep = [decimal]189
$technologySep = [decimal]617
$rouAsset = [decimal]81
$leaseLiability = [decimal]80
$otherAssetsSep = [decimal]86
$operatingLiabilitiesSep = [decimal]108
$debtSep = [decimal]0
$shareEarnoutLiability = [decimal]23
$bookEquitySep = [decimal]1796
$bookEquityFY2024 = [decimal]1875
$bookEquityFY2025 = [decimal]2140
$liquidAssetsFY2024 = [decimal]1223
$liquidAssetsFY2025 = [decimal]1459
$derivativesFY2024 = [decimal]48
$derivativesFY2025 = [decimal]19
$ebitFY2025 = [decimal]-901

$annualQ4RevenueGuidanceRemainder = [decimal]3
$decemberRevenue = [decimal]1.5
$decemberCarrierRate = [decimal]2
$decemberVariableCost = [decimal]2.40
$decemberFixedNetwork = [decimal]2.5
$septemberQuarterCashResearchBeforeDA = [decimal]160
$septemberQuarterCashAdminBeforeDA = [decimal]38
$septemberQuarterResearchSBC = [decimal]43
$septemberQuarterAdminSBC = [decimal]11
$monthsFromFY2027 = [decimal]11 / [decimal]12
$federalTax = [decimal]0.21
$netStateRate = [decimal]0.04
$reportedFederalNols = [decimal]2688
$estimatedPreValuation2026Nols = [decimal]850
$reportedFederalCredits = [decimal]248
$legacyUsability = [decimal]0.50
$maxNolOffset = [decimal]0.80
$maxCreditOffset = [decimal]0.75
$arDays = [decimal]30
$operatingAccrualDays = [decimal]28
$otherOperatingAssetBase = [decimal]25
$otherOperatingAssetRatio = [decimal]0.015
$daysInYear = [decimal]365
$costDAFraction = [decimal]0.65
$researchDAFraction = [decimal]0.25
$salesDAFraction = [decimal]0.10
$technologyExpiryPeriod = 9
$finalTechnologyYearFraction = [decimal]7 / [decimal]12

# Mileage per revenue-active truck is in thousands, annualized in every column.
# For period 1, operating truck inputs cover January through November 2027.
# Unit costs exclude D&A and fixed network costs. Personnel SBC is separate.
$scenarios = [ordered]@{
    A = @{
        Name = 'Validation Leader'; Odds = [decimal]0.20; Growth = [decimal]0.035; MoatReturn = [decimal]0.15
        WeighRevenue5 = 3655; WeighRevenue10 = 12431.25; TechnologyImpairment = 0; PreFadePeriod = 8
        CarrierTrucks = @(320,480,500,475,400,300,200,150,125,100)
        DriverTrucks = @(200,1250,4200,9200,17500,26500,36000,45000,51500,54200)
        CarrierMiles = @(160,169,177,183,187,189,193,195,197,200)
        DriverMiles = @(180,186,194,203,210,215,220,222,224,225)
        CarrierFee = @(2.00,2.02,2.04,2.05,2.07,2.08,2.10,2.11,2.12,2.13)
        DriverFee = @(0.85,0.85,0.86,0.87,0.88,0.88,0.87,0.86,0.85,0.84)
        CarrierCost = @(2.18,1.75,1.61,1.60,1.60,1.62,1.64,1.66,1.68,1.70)
        DriverCost = @(0.53,0.46,0.395,0.36,0.333,0.31,0.29,0.297,0.304,0.31)
        FixedNetwork = @(34,42,56,82,100,125,160,175,190,205)
        CashResearch = @(660,690,745,805,880,970,1090,1240,1470,1560)
        ResearchSBC = @(170,178,190,200,215,238,265,295,320,342)
        CashSales = @(150,166,190,225,285,360,470,607,739,810)
        SalesSBC = @(47,52,58,65,77,90,110,132,150,165)
        Capex = @(190,185,135,126,135,153,170,188,204,213)
        PhysicalDARate = @(0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14)
    }
    B = @{
        Name = 'Competitive DaaS'; Odds = [decimal]0.40; Growth = [decimal]0.0325; MoatReturn = $null
        WeighRevenue5 = 1200; WeighRevenue10 = 5022.5; TechnologyImpairment = 0; PreFadePeriod = 8
        CarrierTrucks = @(285,440,470,455,420,370,310,265,230,200)
        DriverTrucks = @(120,600,1280,2500,5100,8400,12800,17500,21600,23000)
        CarrierMiles = @(149,159,165,172,177,182,185,188,190,191)
        DriverMiles = @(152,163,174,183,191,195,199,201,203,204)
        CarrierFee = @(2.00,2.00,2.01,2.02,2.03,2.04,2.05,2.06,2.07,2.08)
        DriverFee = @(0.82,0.81,0.79,0.77,0.75,0.73,0.71,0.69,0.68,0.67)
        CarrierCost = @(2.22,1.88,1.75,1.67,1.66,1.66,1.68,1.69,1.73,1.75)
        DriverCost = @(0.64,0.56,0.50,0.448,0.415,0.384,0.355,0.343,0.336,0.332)
        FixedNetwork = @(31,39,48,54,67,69,77,88,101,109)
        CashResearch = @(650,645,570,485,402,365,387,425,470,490)
        ResearchSBC = @(170,165,145,116,90,80,80,86,91,96)
        CashSales = @(145,143,135,131,131,143,168,198,232,257)
        SalesSBC = @(46,45,39,34,30,28,32,38,44,49)
        Capex = @(160,140,102,80,78,83,93,111,123,130)
        PhysicalDARate = @(0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14)
    }
    C = @{
        Name = 'Dedicated Freight'; Odds = [decimal]0.15; Growth = [decimal]0.0275; MoatReturn = $null
        WeighRevenue5 = 380; WeighRevenue10 = 800; TechnologyImpairment = 500; PreFadePeriod = 9
        CarrierTrucks = @(215,355,530,730,900,1140,1400,1600,1745,1805)
        DriverTrucks = @(0,0,0,0,0,0,0,0,0,0)
        CarrierMiles = @(143,151,166,173,180,182,184,186,187,188)
        DriverMiles = @(0,0,0,0,0,0,0,0,0,0)
        CarrierFee = @(2.00,2.01,2.02,2.04,2.06,2.09,2.12,2.14,2.15,2.16)
        DriverFee = @(0,0,0,0,0,0,0,0,0,0)
        CarrierCost = @(2.31,1.98,1.77,1.66,1.60,1.55,1.50,1.48,1.48,1.48)
        DriverCost = @(0,0,0,0,0,0,0,0,0,0)
        FixedNetwork = @(28,31,31,27,25,25,26,27,28,28)
        CashResearch = @(540,275,121,69,51,44,43,42,41,41)
        ResearchSBC = @(152,96,51,23,13,10,9,8,8,8)
        CashSales = @(121,84,54,40,33,33,33,34,35,36)
        SalesSBC = @(42,28,17,10,8,7,7,7,7,7)
        Capex = @(135,72,58,65,73,80,85,89,92,95)
        PhysicalDARate = @(0.14,0.16,0.18,0.185,0.185,0.185,0.185,0.185,0.185,0.185)
    }
}

$distressOdds = [decimal]0.25
$distressPeriod = 2
$distressCash = [decimal]45
$distressRestrictedRelease = [decimal]5
$distressEquipmentProceeds = [decimal]45
$distressIpProceeds = [decimal]30
$distressLeaseSettlement = [decimal]60
$distressVendors = [decimal]65
$distressWindDown = [decimal]55

$liquidAssetsStart = $cashAndInvestmentsSep - $cashBurnQ4 * $preValuationQ4Fraction
$excessAssets = $liquidAssetsStart - $minCash
$ppeStart = $ppeSep + ($capexQ4 - $physicalDAQ4) * $preValuationQ4Fraction
$wcAssetsStart = $otherAssetsSep - $restrictedCash
$wcStart = $wcAssetsStart - $operatingLiabilitiesSep
$capitalSep = $minCash + $restrictedCash + $ppeSep + $technologySep + $rouAsset + $wcStart - $leaseLiability
$capitalStart = $capitalSep + $ppeStart - $ppeSep
$debtShare = $debtSep / $capitalSep
$pastCapital2024 = $bookEquityFY2024 + $derivativesFY2024 - $liquidAssetsFY2024 + $minCash
$pastCapital2025 = $bookEquityFY2025 + $derivativesFY2025 - $liquidAssetsFY2025 + $minCash
$pastReturn = $ebitFY2025 / (($pastCapital2024 + $pastCapital2025) / [decimal]2)
$decemberCashResearch = ($septemberQuarterCashResearchBeforeDA - $physicalDAQ4 * $researchDAFraction) * $remainingQ4Fraction
$decemberCashAdmin = ($septemberQuarterCashAdminBeforeDA - $physicalDAQ4 * $salesDAFraction) * $remainingQ4Fraction
$decemberResearchSBC = $septemberQuarterResearchSBC * $remainingQ4Fraction
$decemberAdminSBC = $septemberQuarterAdminSBC * $remainingQ4Fraction
if ($capitalSep -ne ($bookEquitySep + $shareEarnoutLiability - $cashAndInvestmentsSep + $minCash)) {
    throw 'The opening capital classification does not reconcile to the filed balance sheet.'
}
if (([decimal]100 / ([decimal]1.10 * [decimal]1.10)) -lt [decimal]82.644627) {
    throw 'Known decimal calculation failed.'
}

function New-OperatingSchedule {
    param($Scenario, [decimal]$BorrowingRatio, [switch]$HoldRatios)

    $volume = foreach ($index in 0..9) {
        $carrierMiles = [decimal]$Scenario.CarrierTrucks[$index] * [decimal]$Scenario.CarrierMiles[$index] / [decimal]1000
        $driverMiles = [decimal]$Scenario.DriverTrucks[$index] * [decimal]$Scenario.DriverMiles[$index] / [decimal]1000
        if ($index -eq 0) {
            $carrierMiles *= $monthsFromFY2027
            $driverMiles *= $monthsFromFY2027
        }
        $carrierRevenue = $carrierMiles * [decimal]$Scenario.CarrierFee[$index]
        $variableCarrierCost = $carrierMiles * [decimal]$Scenario.CarrierCost[$index]
        if ($index -eq 0) {
            $carrierRevenue += $decemberRevenue
            $variableCarrierCost += $decemberRevenue / $decemberCarrierRate * $decemberVariableCost
            $carrierMiles += $decemberRevenue / $decemberCarrierRate
        }
        [pscustomobject]@{
            CarrierRevenue = $carrierRevenue
            DriverRevenue = $driverMiles * [decimal]$Scenario.DriverFee[$index]
            CarrierMiles = $carrierMiles
            DriverMiles = $driverMiles
            DirectCash = $variableCarrierCost + $driverMiles * [decimal]$Scenario.DriverCost[$index] + [decimal]$Scenario.FixedNetwork[$index]
        }
    }

    $technologyWeight = [decimal]0
    for ($index = 0; $index -lt $technologyExpiryPeriod; $index++) {
        $weight = $volume[$index].CarrierRevenue + $volume[$index].DriverRevenue
        if ($index -eq ($technologyExpiryPeriod - 1)) { $weight *= $finalTechnologyYearFraction }
        $technologyWeight += $weight
    }
    $amortizableTechnology = $technologySep - [decimal]$Scenario.TechnologyImpairment
    $ppe = $ppeStart
    $technology = $technologySep
    $equity = $capitalStart - $debtSep
    $debt = $debtSep
    $wc = $wcStart
    $nol = $reportedFederalNols * $legacyUsability + $estimatedPreValuation2026Nols
    $credit = $reportedFederalCredits * $legacyUsability
    $priorSales = [decimal]0
    $anchor = $null
    $preFadePeriod = $Scenario.PreFadePeriod

    foreach ($index in 0..9) {
        $period = $index + 1
        $sales = $volume[$index].CarrierRevenue + $volume[$index].DriverRevenue
        $capex = [decimal]$Scenario.Capex[$index]
        $physicalDA = ($ppe + $capex / [decimal]2) * [decimal]$Scenario.PhysicalDARate[$index]
        $intangibleDA = [decimal]0
        if ($period -lt $technologyExpiryPeriod) {
            $intangibleDA = $amortizableTechnology * $sales / $technologyWeight
        }
        if ($period -eq $technologyExpiryPeriod) { $intangibleDA = $technology }
        $impairment = [decimal]0
        if ($period -eq 2) { $impairment = [decimal]$Scenario.TechnologyImpairment }
        $cashResearch = [decimal]$Scenario.CashResearch[$index]
        $cashSales = [decimal]$Scenario.CashSales[$index]
        $sbcResearch = [decimal]$Scenario.ResearchSBC[$index]
        $sbcSales = [decimal]$Scenario.SalesSBC[$index]
        $unitAndNetworkCash = $volume[$index].DirectCash
        $wcAssets = $otherOperatingAssetBase + $sales * ($arDays / $daysInYear + $otherOperatingAssetRatio)
        $wcLiabilities = ($unitAndNetworkCash + $cashResearch + $cashSales) * $operatingAccrualDays / $daysInYear

        if ($HoldRatios -and $period -gt $preFadePeriod) {
            $capex = $sales * $anchor.Capex / $anchor.Sales
            $physicalDA = $sales * $anchor.DA / $anchor.Sales - $intangibleDA
            $wcAssets = $sales * $anchor.WcAssets / $anchor.Sales
            $wcLiabilities = $sales * $anchor.WcLiabilities / $anchor.Sales
        }
        $costOfSales = $unitAndNetworkCash + $physicalDA * $costDAFraction + $intangibleDA
        $research = $cashResearch + $sbcResearch + $physicalDA * $researchDAFraction
        $salesAndAdmin = $cashSales + $sbcSales + $physicalDA * $salesDAFraction
        if ($HoldRatios -and $period -gt $preFadePeriod) {
            $costOfSales = $sales * (1 - $anchor.Margin) - $research - $salesAndAdmin
        }
        $grossProfit = $sales - $costOfSales
        $ebit = $grossProfit - $research - $salesAndAdmin
        $margin = $ebit / $sales
        $interest = [decimal]0
        if ($debt -ne 0) { throw 'Funded debt exists but no lender-supported interest rate is modeled.' }
        $statutoryTaxBase = $ebit - $interest + $intangibleDA
        $nolUsed = [decimal]0
        $creditUsed = [decimal]0
        $tax = [decimal]0
        if ($statutoryTaxBase -gt 0) {
            $nolUsed = [math]::Min($nol, $maxNolOffset * $statutoryTaxBase)
            $fedBeforeCredits = ($statutoryTaxBase - $nolUsed) * $federalTax
            $creditUsed = [math]::Min($credit, $fedBeforeCredits * $maxCreditOffset)
            $tax = $fedBeforeCredits - $creditUsed + $statutoryTaxBase * $netStateRate
            $nol -= $nolUsed
            $credit -= $creditUsed
        } else {
            $nol -= $statutoryTaxBase
        }
        $normalizedNI = $ebit - $interest - $tax
        $reportedNI = $normalizedNI - $impairment
        $da = $physicalDA + $intangibleDA
        $wcClose = $wcAssets - $wcLiabilities
        $investmentWc = $wcClose - $wc
        $netInvestment = $capex - $da + $investmentWc
        $borrow = $BorrowingRatio * $netInvestment
        $ownerCF = $normalizedNI - $netInvestment + $borrow
        $ownerContribution = [math]::Max([decimal]0, -$ownerCF)
        $ownerDistribution = [math]::Max([decimal]0, $ownerCF)
        $equity += $reportedNI + $ownerContribution - $ownerDistribution
        $debt += $borrow
        $ppe += $capex - $physicalDA
        $technology -= $intangibleDA + $impairment
        $assets = $minCash + $restrictedCash + $ppe + $technology + $rouAsset + $wcAssets
        $liabilities = $leaseLiability + $wcLiabilities + $debt
        if ([math]::Abs([decimal]($assets - $liabilities - $equity)) -gt [decimal]0.0000001 -or $ppe -lt 0 -or $technology -lt 0) {
            throw "Operating balance sheet failed in $($Scenario.Name), period $period."
        }
        $growth = $null
        if ($priorSales -gt 0) { $growth = $sales / $priorSales - [decimal]1 }
        $priorSales = $sales
        $wc = $wcClose
        $row = [pscustomobject][ordered]@{
            Period = $period; TaaS = $volume[$index].CarrierRevenue; DaaS = $volume[$index].DriverRevenue; Sales = $sales
            CarrierMiles = $volume[$index].CarrierMiles; DriverMiles = $volume[$index].DriverMiles; Growth = $growth
            GrossProfit = $grossProfit; Research = $research; SGA = $salesAndAdmin; SBC = $sbcResearch + $sbcSales
            EBIT = $ebit; Margin = $margin; Interest = $interest; Tax = $tax; NetIncome = $reportedNI; NormalNI = $normalizedNI
            Impairment = $impairment; DA = $da; PhysicalDA = $physicalDA; AcquiredDA = $intangibleDA
            Capex = $capex; WcInvestment = $investmentWc; Borrowing = $borrow; OwnerCF = $ownerCF
            WcAssets = $wcAssets; WcLiabilities = $wcLiabilities; WC = $wc; PPE = $ppe; Tech = $technology
            Assets = $assets; Liabilities = $liabilities; Equity = $equity; NOL = $nol; Credits = $credit
            NOLUsed = $nolUsed; CreditUsed = $creditUsed; Contribution = $ownerContribution; Distribution = $ownerDistribution
        }
        if ($period -eq $preFadePeriod) { $anchor = $row }
        $row
    }
}

function Measure-Equity {
    param($Rows, $Scenario, [decimal]$Rate, [decimal]$BorrowingRatio)
    $return = $Rate
    if ($null -ne $Scenario.MoatReturn) { $return = $Scenario.MoatReturn }
    $longRunGrowth = $Scenario.Growth
    if ($Rate -le $longRunGrowth -or $return -le $longRunGrowth) { throw 'Invalid terminal spread.' }
    $last = $Rows[-1]
    $discountFactor = [decimal]1
    $explicitPV = [decimal]0
    $explicit = foreach ($row in $Rows) {
        $discountFactor *= [decimal]1 + $Rate
        $flowPV = $row.OwnerCF / $discountFactor
        $explicitPV += $flowPV
        $flowPV
    }
    $period11Sales = $last.Sales * ([decimal]1 + $longRunGrowth)
    $period11Nopat = $period11Sales * $last.Margin * (1 - $federalTax - $netStateRate)
    $reinvestmentRate = $longRunGrowth / $return
    $period11NetInvestment = $reinvestmentRate * $period11Nopat
    $period11Flow = $period11Nopat - $period11NetInvestment + $BorrowingRatio * $period11NetInvestment
    $terminal = $period11Flow / ($Rate - $longRunGrowth)
    $terminalPV = $terminal / $discountFactor
    $unfloored = $explicitPV + $terminalPV + $excessAssets
    $residualTaxUpperBound = ($last.NOL * $federalTax + $last.Credits) / $discountFactor
    [pscustomobject][ordered]@{
        Rate = $Rate; Return = $return; Growth = $longRunGrowth; ReinvestmentRate = $reinvestmentRate
        P11Sales = $period11Sales; P11Nopat = $period11Nopat; P11NetInvestment = $period11NetInvestment
        P11OwnerCF = $period11Flow; Terminal = $terminal; TerminalPV = $terminalPV; ExplicitPV = $explicitPV; UnflooredEquity = $unfloored
        UnflooredPerShare = $unfloored / $shares; PerShare = [math]::Max([decimal]0, $unfloored / $shares)
        ResidualTaxUpperBound = $residualTaxUpperBound; FlowPVs = $explicit
    }
}

function Write-MarkdownTable {
    param($Items, [string[]]$Fields)
    '| ' + ($Fields -join ' | ') + ' |'
    '| ' + (($Fields | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($item in $Items) {
        $values = foreach ($field in $Fields) {
            $value = $item.$field
            if ($null -eq $value) { '—' }
            elseif ($field -eq 'Period') { [string]$value }
            elseif ($field -in @('Margin','Growth')) { '{0:P1}' -f $value }
            else { '{0:F1}' -f $value }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}

Write-Output "r=$discountRate, starting liquidity=$liquidAssetsStart, excess=$excessAssets, September IC=$capitalSep, opening operating capital=$capitalStart, L=$debtShare, FY25 ROIC=$pastReturn"
Write-Output "Period 1 December revenue=$decemberRevenue, October-November revenue=$($annualQ4RevenueGuidanceRemainder - $decemberRevenue), December capex=$($capexQ4 * $remainingQ4Fraction), starting PP&E=$ppeStart"
Write-Output ('December cash R&D, cash SG&A, R&D SBC, SG&A SBC and fixed network = {0:F2}, {1:F2}, {2:F2}, {3:F2}, {4:F2}' -f $decemberCashResearch, $decemberCashAdmin, $decemberResearchSBC, $decemberAdminSBC, $decemberFixedNetwork)
$odds = $distressOdds
$weighted = [decimal]0
foreach ($identifier in $scenarios.Keys) {
    $scenario = $scenarios[$identifier]
    $odds += $scenario.Odds
    $rows = @(New-OperatingSchedule -Scenario $scenario -BorrowingRatio $debtShare)
    $base = Measure-Equity $rows $scenario $discountRate $debtShare
    $low = Measure-Equity $rows $scenario ($discountRate - $rateShock) $debtShare
    $high = Measure-Equity $rows $scenario ($discountRate + $rateShock) $debtShare
    $noBorrowRows = @(New-OperatingSchedule -Scenario $scenario -BorrowingRatio 0)
    $noBorrow = Measure-Equity $noBorrowRows $scenario $discountRate 0
    $heldRows = @(New-OperatingSchedule -Scenario $scenario -BorrowingRatio $debtShare -HoldRatios)
    $held = Measure-Equity $heldRows $scenario $discountRate $debtShare
    for ($index = 0; $index -lt $rows.Count; $index++) {
        $rows[$index] | Add-Member -NotePropertyName PV -NotePropertyValue $base.FlowPVs[$index]
    }
    $weighted += $base.PerShare * $scenario.Odds
    Write-Output "----- $identifier $($scenario.Name) -----"
    Write-MarkdownTable $rows @('Period','TaaS','DaaS','Sales','Growth','GrossProfit','Research','SGA','SBC','EBIT','Margin','Tax','NetIncome')
    Write-MarkdownTable $rows @('Period','DA','Capex','WcInvestment','OwnerCF','PV','WcAssets','WcLiabilities','PPE','Tech','Assets','Liabilities','Equity')
    $base | Select-Object -Property * -ExcludeProperty FlowPVs | Format-List
    $last = $rows[-1]
    Write-Output ('P5 vs weigh={0:P2}; P10 vs weigh={1:P2}; P10 growth={2:P2}; P10 NOL={3:F2}; P10 credits={4:F2}; held margin={5:P2}; sensitivity low={6:F6}, high={7:F6}, no borrowing={8:F6}, held={9:F6}' -f (($rows[4].Sales / [decimal]$scenario.WeighRevenue5) - 1), (($last.Sales / [decimal]$scenario.WeighRevenue10) - 1), $last.Growth, $last.NOL, $last.Credits, $heldRows[-1].Margin, $low.PerShare, $high.PerShare, $noBorrow.PerShare, $held.PerShare)
    Write-Output ('Unfloored sensitivities low={0:F6}, high={1:F6}, no borrowing={2:F6}, held={3:F6}; Jan-Nov 2027 annualized sales={4:F2}' -f $low.UnflooredPerShare, $high.UnflooredPerShare, $noBorrow.UnflooredPerShare, $held.UnflooredPerShare, (($rows[0].Sales - $decemberRevenue) / $monthsFromFY2027))
    Write-Output ('Additional details: annual acquired D&A = {0}; NOL usage = {1}; credit usage = {2}; total owner contributions = {3:F2}; total owner distributions = {4:F2}' -f (($rows.AcquiredDA | ForEach-Object { '{0:F1}' -f $_ }) -join ', '), (($rows.NOLUsed | ForEach-Object { '{0:F1}' -f $_ }) -join ', '), (($rows.CreditUsed | ForEach-Object { '{0:F1}' -f $_ }) -join ', '), ($rows.Contribution | Measure-Object -Sum).Sum, ($rows.Distribution | Measure-Object -Sum).Sum)
    Write-Output ('TaaS and DaaS miles, P5 {0:F1} and {1:F1}; P10 {2:F1} and {3:F1}' -f $rows[4].CarrierMiles, $rows[4].DriverMiles, $last.CarrierMiles, $last.DriverMiles)
}
if ($odds -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }
$distressCashUsed = $liquidAssetsStart - $distressCash
$distressRecovery = $distressCash + $distressRestrictedRelease + $distressEquipmentProceeds + $distressIpProceeds -
    $distressLeaseSettlement - $distressVendors - $distressWindDown
$distressValues = foreach ($rate in @($discountRate, ($discountRate - $rateShock), ($discountRate + $rateShock))) {
    $distressDf = [decimal]1
    for ($period = 1; $period -le $distressPeriod; $period++) { $distressDf *= [decimal]1 + $rate }
    $residualPerShare = $distressRecovery / $distressDf / $shares
    [pscustomobject]@{ Rate = $rate; Unfloored = $residualPerShare; Floored = [math]::Max([decimal]0, $residualPerShare) }
}
$distressValue = $distressValues[0].Floored
$weighted += $distressValue * $distressOdds
Write-Output "D cash consumed=$distressCashUsed; closing residual=$distressRecovery"
$distressValues | Format-List Rate,Unfloored,Floored
Write-Output "Preliminary weighted value=$weighted"
