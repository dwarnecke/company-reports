$ErrorActionPreference = 'Stop'

# Raw financial statement lines are USD millions. Costs and cash uses are positive.
# PulteGroup FY2025 Form 10-K and September 2026 Form 10-Q, statements and Notes 1-4.
$actual = @'
Line,FY25,Interim26,Interim25
Sales,17311.953,11365.375,12701.205
HomeSales,16743.522,10973.638,12265.619
HomeCosts,12341.421,8258.644,8968.112
OtherHomeCosts,166.041,100.322,129.504
MortgageSegmentExpenses,231.887,181.306,173.478
Sga,1573.928,1160.497,1184.472
Pretax,2911.321,1697.041,2256.082
NetIncome,2218.730,1294.726,1717.115
DA,112.507,76.626,75.549
Capex,122.716,78.221,91.401
Sbc,54.823,44.718,43.221
InventoryUse,213.372,1149.355,635.860
MortgageUse,-15.917,-179.718,-143.516
OtherAssetUse,293.904,127.060,203.007
OperatingLiabilityUse,239.713,-244.207,161.132
JVContributions,15.744,45.773,9.171
JVReturns,63.743,21.564,45.669
Cfo,1871.249,636.966,1100.122
HomeInterestAdded,104.479,85.874,78.360
HomeInterestReleased,122.112,81.979,86.756
Closings,29572,19975,21751
InsuranceRelease,42.298,13.514,8.666
LandCharges,126.914,65.030,69.811
GoodwillWriteDown,28.553,0,0
PropertyWriteDown,49.629,0,0
ManufacturingGain,0,21.4,0
DebtRetirementLoss,0,2.637,0
'@ | ConvertFrom-Csv
$regions = @'
Name,RecentUnits,RecentRevenue,QuarterUnits,QuarterRevenue,LastYear,LastNine
NE,955,666.061,363,254.573,1649,1198
SE,3903,2002.088,1305,681.534,5598,4039
FL,5468,3070.529,1904,1102.778,7442,5464
MW,3347,1827.794,1197,664.353,5026,3675
TX,2976,1089.470,989,361.579,4352,3330
W,3326,2316.177,1118,794.213,5505,4045
'@ | ConvertFrom-Csv

# Scenario inputs transcribed from 03-model.md, BPs and % sequences converted below.
$annual = @'
ID,Vol,ASP,PriceBridge,BuildBridge,LandBridge,Sga,OptionLoss,Capex,DA,Inv,Other,JV
A,2.7 3.5 3.2 2.7 2.3 1.8 1.5 1.2 1.0,1.8 2.0 2.1 2.1 2.0 1.9 1.8 1.7 1.6,20 80 150 200 210 200 180 170 160 150,20 40 70 80 90 90 80 80 80 80,-10 10 0 0 -20 -30 -20 -20 -20 -20,1050 1030 1000 980 960 955 955 955 960 965,28 27 26 25 25 25 25 25 25 25,73 73 74 75 76 75 74 73 72 72,71 71 71 72 72 72 71 71 70 70,89 87.5 86.5 85.5 85 85 85.5 86 86.5 87,-6.7 -6.7 -6.8 -6.8 -6.9 -6.9 -6.9 -6.9 -6.9 -6.9,.9 .9 .9 .9 .9 .9 .9 .9 .9 .9
B,.5 1.2 1.8 1.7 1.4 1.0 .8 .7 .6,1.0 1.3 1.5 1.7 1.7 1.7 1.7 1.7 1.6,-60 -80 -50 -20 0 10 10 10 0 0,20 20 30 40 40 40 40 40 40 40,-20 -20 -30 -20 -20 -20 -10 -20 -20 -20,1070 1080 1060 1040 1020 1010 1010 1020 1020 1020,32 35 35 33 31 30 30 30 30 30,70 68 68 69 70 69 69 68 68 68,71 70 69 69 68 68 68 67 67 67,91 92 91 89.5 88.5 88 88 88.5 88.5 88.5,-6.7 -6.6 -6.6 -6.7 -6.7 -6.7 -6.7 -6.7 -6.7 -6.7,.9 .9 .9 .9 .9 .9 .9 .9 .9 .9
C,-1.5 .5 2.0 2.8 2.8 2.3 1.8 1.3 1.0,.8 1.2 1.3 1.5 1.6 1.7 1.7 1.6 1.6,-40 -40 -40 -40 -40 -40 -40 -40 -40 -40,20 20 40 50 50 60 70 80 80 80,-25 -70 -130 -180 -190 -190 -190 -190 -190 -190,1060 1060 1040 1020 1000 980 970 970 970 970,32 40 50 50 45 40 37 35 35 35,72 72 71 69 68 67 67 66 66 66,71 71 70 69 68 68 67 66 65 65,90 86.5 82 76.5 70 65.5 62 60 59 59,-6.7 -6.6 -6.4 -6.0 -5.6 -5.3 -5.0 -4.9 -4.9 -4.9,.90 .90 .85 .80 .75 .70 .70 .70 .70 .70
'@ | ConvertFrom-Csv
$drivers = @'
ID,Prob,Growth,Return,FirstUnits,FirstASP,GeoUnits,GeoASP,Financed,Capture,LoanYield,Fee,FinanceMargin,TerminalShiftTest
A,.35,.025,.12,0 2.5 5 2 -1.5 -4,1.2 .8 1.8 1 -1.5 -1.2,0 60 120 20 -50 -60,0 10 40 0 -20 -20,.76,.85,.0345,.0063,.39,5
B,.55,.0225,, -3 -1 1.5 .5 -4 -5.5,-.5 -.8 0 0 -2 -2,0 20 30 30 -30 -40,0 0 10 10 -10 -10,.79,.84,.0330,.0062,.35,7
C,.08,.025,, -4 -1 0 0 -3.5 -5,-.4 -.8 0 0 -1.8 -1.8,-40 70 40 20 100 -80,0 0 0 0 0 0,.79,.84,.0335,.0062,.36,9
'@ | ConvertFrom-Csv
$geoTaper = [decimal[]]@(1,1,.90,.80,.65,.50,.35,.20,0)
$stateTaxRelease = [decimal[]]@(4,4,4,4,2,2,2,2,0,0)
$treasuryYield = [decimal]0.0493
$equityPremium = [decimal]0.0441
$rate = $treasuryYield + $equityPremium
$shares = [decimal]185.291754
$probD = [decimal]0.02
$tax = [decimal]0.245
$debtCost = [decimal]0.058
$minimumCash = [decimal]500
$closingCash = [decimal]1369.902
$restrictedCash = [decimal]38.125
$houseAndLand = [decimal]14090.509
$landNote = [decimal]25.392
$loanAsset = [decimal]433.947
$warehouseDraw = [decimal]383.245
$grossOther = [decimal]2303.038
$ppeStart = [decimal]238.600
$jvStart = [decimal]141.741
$dtaStart = [decimal]45.294
$otherIdentifiedAssets = [decimal]40.377 + [decimal]21.973
$payables = [decimal]747.157
$buyerDeposits = [decimal]515.886
$taxLiability = [decimal]469.179
$accruals = [decimal]1464.582
$octDividend = [decimal]48.632
$debtOpen = [decimal]1783.504
$bookEquity = [decimal]13095.961
$quarterCloses = [decimal]7250
$quarterPrice = [decimal]0.555
$preValuationFraction = [decimal]0.60
$nextFiscalJanNov = [decimal]0.89
$homeMargin = [decimal]0.2425 + [decimal]0.0075
$quarterSga = [decimal]0.103
$quarterLoss = [decimal]0.003
$quarterCapture = [decimal]0.85
$quarterFinanced = [decimal]0.79
$quarterYield = [decimal]0.034
$quarterFee = [decimal]0.0063
$quarterFinancialMargin = [decimal]0.37
$regionalFiscalHomeTotal = [decimal]10972.119
$loanToPrice = [decimal]0.77
$otherRevenueRate = [decimal]0.01
$otherProfitRate = [decimal]0.10
$jvYield = [decimal]0.025
$cashRatio = [decimal]0.032
$restrictedRatio = [decimal]0.0025
$mortgageNetRatio = [decimal]0.008
$sbcRatio = [decimal]0.0035
$priorOtherWcQ4 = [decimal]169.478
$preValuationJvNet = [decimal]3
$repurchaseCash = ([decimal]1199.996 - [decimal]900) / [decimal]3
$distressResidualCash = [decimal]250
$distressInventoryRecovery = [decimal]0.30
$distressLoans = [decimal]0.93
$distressJv = [decimal]0.20
$distressOther = [decimal]0.15
$windDown = [decimal]600
$seniorFace = [decimal]1800
$historicalReturns = @'
Period,OpeningEquity,OpeningDebt,OpeningCash,OpeningDividend,EndingEquity,EndingDebt,EndingCash,EndingDividend,OperatingProxy,InsuranceRelease,OptionWriteOff,InterestRelease,JV,Intangibles
FY23,8914.098,1990.299,1053.104,0,10383.257,1891.252,1806.583,0,3406.843,130.841,23.512,124.224,4.561,10.538
FY24,10383.257,1891.252,1806.583,0,12121.964,1582.820,1613.327,0,3899.929,333.853,18.266,111.534,4.701,10.034
FY25,12121.964,1582.820,1613.327,0,12985.442,1583.913,1980.869,0,2998.676,42.298,48.442,122.112,4.147,9.293
TTM,12826.037,1583.640,1451.532,43.451,13095.961,1783.504,1369.902,48.632,2417.643,47.146,45.059,117.335,2.883,6.562
'@ | ConvertFrom-Csv
$industryHomebuilderRoc = [decimal]0.1491
$activeAdultClosingShare = [decimal]0.22

$discountCheck = [decimal]1
foreach ($period in 1..2) { $discountCheck /= [decimal]1.10 }
if ([math]::Abs($discountCheck * [decimal]121 - [decimal]100) -gt [decimal]0.000001) { throw 'Known discounting check failed.' }
if ([decimal]20 + [decimal]3 - [decimal]4 - [decimal]2 - [decimal]1 + [decimal]0.5 -ne [decimal]16.5) { throw 'Known owner cash flow check failed.' }

function Get-Vector([string]$Text,[decimal]$Denominator) {
    foreach ($entry in ($Text.Trim() -split ' +')) { [decimal]$entry / $Denominator }
}

$baseline = @{}
foreach ($entry in $actual) {
    $baseline[$entry.Line] = [decimal]$entry.FY25 + [decimal]$entry.Interim26 - [decimal]$entry.Interim25
}
$baseline.OperatingProxy = $baseline.Sales - $baseline.HomeCosts - $baseline.OtherHomeCosts - $baseline.MortgageSegmentExpenses - $baseline.Sga
$baseline.NonMortgageWC = $baseline.InventoryUse + $baseline.OtherAssetUse + $baseline.OperatingLiabilityUse
$baseline.WorkingCapital = $baseline.NonMortgageWC + $baseline.MortgageUse
$baseline.AdjustedPretax = $baseline.Pretax - $baseline.InsuranceRelease + $baseline.GoodwillWriteDown + $baseline.PropertyWriteDown - $baseline.ManufacturingGain + $baseline.DebtRetirementLoss

$investmentAtFiling = $bookEquity + $debtOpen + $octDividend - ($closingCash - $minimumCash)
$financingShare = $debtOpen / $investmentAtFiling
$openingNetInventory = $houseAndLand - $landNote
$openingMortgage = $loanAsset - $warehouseDraw
$openingNetOther = $grossOther - $ppeStart + $otherIdentifiedAssets - $payables - $buyerDeposits - $taxLiability - $accruals + $octDividend
$filingWc = $minimumCash + $restrictedCash + $openingNetInventory + $openingMortgage + $openingNetOther + $dtaStart
if ($filingWc + $ppeStart + $jvStart -ne $investmentAtFiling) { throw 'Independent balance-sheet classification does not reconcile.' }

$fy25Q4Units = [decimal]0
$fy26UnitsYtd = [decimal]0
$incRegionalRevenue = [decimal]0
foreach ($local in $regions) {
    $fy25Q4Units += [decimal]$local.LastYear - [decimal]$local.LastNine
    $fy26UnitsYtd += [decimal]$local.RecentUnits
    $incRegionalRevenue += [decimal]$local.RecentRevenue
}
if ($fy25Q4Units -ne [decimal]7821 -or $fy26UnitsYtd -ne [decimal]19975 -or $incRegionalRevenue -ne $regionalFiscalHomeTotal) { throw 'Filed totals do not reconcile to the selected regional base.' }
$estQ4ClosingMix = @{}
$unscaledHomeSales = [decimal]0
foreach ($local in $regions) {
    $mix = (([decimal]$local.LastYear - [decimal]$local.LastNine) / $fy25Q4Units + [decimal]$local.RecentUnits / $fy26UnitsYtd) / [decimal]2
    $qUnits = $quarterCloses * $mix
    $qUnscaledRevenue = $qUnits * [decimal]$local.QuarterRevenue / [decimal]$local.QuarterUnits
    $estQ4ClosingMix[$local.Name] = @{ Units=$qUnits; RawSales=$qUnscaledRevenue }
    $unscaledHomeSales += $qUnscaledRevenue
}
$fiscalQuarterSales = $quarterCloses * $quarterPrice
$quarterMortgagePrincipal = $fiscalQuarterSales * $quarterFinanced * $quarterCapture * $loanToPrice
$quarterFsRevenue = $quarterMortgagePrincipal * $quarterYield + $fiscalQuarterSales * $quarterFee
$quarterTotalRevenue = $fiscalQuarterSales * (1 + $otherRevenueRate) + $quarterFsRevenue
$quarterEbit = $fiscalQuarterSales * ($homeMargin - $quarterSga - $quarterLoss + $otherRevenueRate * $otherProfitRate) + $quarterFsRevenue * $quarterFinancialMargin + $jvStart * $jvYield / [decimal]4
$bridgeCfo = ([decimal]1000 - [decimal]636.966) * $preValuationFraction
$preValuationTotalSales = $quarterTotalRevenue * $preValuationFraction
$bridgeDa = $preValuationTotalSales * [decimal]0.0071
$bridgeCapex = $preValuationTotalSales * [decimal]0.0070
$bridgeSbc = $preValuationTotalSales * $sbcRatio
$bridgeIncome = ($quarterEbit * $preValuationFraction - $debtOpen * $debtCost / [decimal]6) * (1 - $tax)
$bridgeWc = $bridgeIncome + $bridgeDa + $bridgeSbc - $bridgeCfo
$valueDateCash = $closingCash + $bridgeCfo - $bridgeCapex - $preValuationJvNet - $repurchaseCash - $octDividend
$excessCash = $valueDateCash - $minimumCash
$dateWc = $filingWc + $bridgeWc
$dateProductive = $ppeStart + $bridgeCapex - $bridgeDa
$dateJv = $jvStart + $preValuationJvNet
$dateInvested = $dateWc + $dateProductive + $dateJv
$startingEquity = $dateInvested - $debtOpen
if ([math]::Abs($startingEquity + $excessCash - ($bookEquity + $bridgeIncome + $bridgeSbc - $repurchaseCash)) -gt [decimal]0.000001) { throw 'Estimated November cash and equity roll fail.' }

function New-RevenuePath($Inputs,$CaseDriver) {
    $unitChanges = @(Get-Vector $Inputs.Vol 100)
    $priceChanges = @(Get-Vector $Inputs.ASP 100)
    $firstUnitRates = @(Get-Vector $CaseDriver.FirstUnits 100)
    $firstPriceRates = @(Get-Vector $CaseDriver.FirstASP 100)
    $tiltUnitRates = @(Get-Vector $CaseDriver.GeoUnits 10000)
    $tiltPriceRates = @(Get-Vector $CaseDriver.GeoASP 10000)
    $eachRegion = @{}
    $localIndex = 0
    foreach ($local in $regions) {
        $qUnits = $estQ4ClosingMix[$local.Name].Units
        $qRevenue = $fiscalQuarterSales * $estQ4ClosingMix[$local.Name].RawSales / $unscaledHomeSales
        $currentFiscalClosings = [decimal]$local.RecentUnits + $qUnits
        $currentFiscalAsp = ([decimal]$local.RecentRevenue + $qRevenue) / $currentFiscalClosings
        $nextUnits = $currentFiscalClosings * (1 + $firstUnitRates[$localIndex]) * $nextFiscalJanNov
        $units = $nextUnits + $qUnits * (1 - $preValuationFraction)
        $sales = $nextUnits * $currentFiscalAsp * (1 + $firstPriceRates[$localIndex]) + $qRevenue * (1 - $preValuationFraction)
        $sellingPrice = $sales / $units
        $localPath = New-Object 'System.Collections.Generic.List[object]'
        $localPath.Add([pscustomobject]@{ Count=$units; Sales=$sales })
        for ($period = 0; $period -lt 9; $period++) {
            $units *= 1 + $unitChanges[$period] + $tiltUnitRates[$localIndex] * $geoTaper[$period]
            $sellingPrice *= 1 + $priceChanges[$period] + $tiltPriceRates[$localIndex] * $geoTaper[$period]
            $localPath.Add([pscustomobject]@{ Count=$units; Sales=$units * $sellingPrice })
        }
        $eachRegion[$local.Name] = $localPath
        $localIndex++
    }
    return $eachRegion
}

function Measure-Value($Inputs,$CaseDriver,$RegionalPath,[decimal]$Discount,[string]$BorrowingPolicy,[int]$HoldRatios,[decimal]$ReturnOverride = 0) {
    $priceBridge = @(Get-Vector $Inputs.PriceBridge 10000)
    $buildBridge = @(Get-Vector $Inputs.BuildBridge 10000)
    $landBridge = @(Get-Vector $Inputs.LandBridge 10000)
    $selling = @(Get-Vector $Inputs.Sga 10000)
    $abandonments = @(Get-Vector $Inputs.OptionLoss 10000)
    $capexRatio = @(Get-Vector $Inputs.Capex 10000)
    $deprRatio = @(Get-Vector $Inputs.DA 10000)
    $inventoryRatio = @(Get-Vector $Inputs.Inv 100)
    $otherWcRatio = @(Get-Vector $Inputs.Other 100)
    $jvRatio = @(Get-Vector $Inputs.JV 100)
    $workingCapital = $dateWc
    $productiveAssets = $dateProductive
    $jvInvestment = $dateJv
    $deferredAssets = $dtaStart
    $debt = $debtOpen
    $ownersBook = $startingEquity
    $discountFactor = [decimal]1
    $cashFlowPv = [decimal]0
    $marginForHold = [decimal]0
    $decHome = $fiscalQuarterSales * (1 - $preValuationFraction)
    $presentValues = New-Object 'System.Collections.Generic.List[object]'
    for ($period = 1; $period -le 10; $period++) {
        $ix = $period - 1
        $assetsIx = $ix
        if ($HoldRatios -gt 0 -and $period -gt $HoldRatios) { $assetsIx = $HoldRatios - 1 }
        $homeSales = [decimal]0
        $closures = [decimal]0
        $segmentSales = [ordered]@{}
        foreach ($local in $regions) {
            $entry = $RegionalPath[$local.Name][$ix]
            $segmentSales[$local.Name] = $entry.Sales
            $homeSales += $entry.Sales
            $closures += $entry.Count
        }
        $otherSales = $homeSales * $otherRevenueRate
        $quarterPiece = [decimal]0
        if ($period -eq 1) { $quarterPiece = $decHome }
        $casePiece = $homeSales - $quarterPiece
        $casePrincipal = $casePiece * [decimal]$CaseDriver.Financed * [decimal]$CaseDriver.Capture * $loanToPrice
        $stubPrincipal = $quarterPiece * $quarterFinanced * $quarterCapture * $loanToPrice
        $caseFinancialRevenue = $casePrincipal * [decimal]$CaseDriver.LoanYield + $casePiece * [decimal]$CaseDriver.Fee
        $stubFinancialRevenue = $stubPrincipal * $quarterYield + $quarterPiece * $quarterFee
        $totalSales = $homeSales + $otherSales + $caseFinancialRevenue + $stubFinancialRevenue
        $contribution = $casePiece * ($homeMargin + $priceBridge[$ix] + $buildBridge[$ix] + $landBridge[$ix] - $selling[$ix] - $abandonments[$ix])
        $contribution += $quarterPiece * ($homeMargin - $quarterSga - $quarterLoss)
        $earnings = $contribution + $otherSales * $otherProfitRate + $caseFinancialRevenue * [decimal]$CaseDriver.FinanceMargin + $stubFinancialRevenue * $quarterFinancialMargin + $jvInvestment * $jvYield
        if ($HoldRatios -gt 0 -and $period -eq $HoldRatios) { $marginForHold = $earnings / $totalSales }
        if ($HoldRatios -gt 0 -and $period -gt $HoldRatios) { $earnings = $totalSales * $marginForHold }
        $cashInterest = $debt * $debtCost
        $income = ($earnings - $cashInterest) * (1 - $tax)
        $capex = $totalSales * $capexRatio[$assetsIx]
        $depreciation = $totalSales * $deprRatio[$assetsIx]
        $deferredAssets -= $stateTaxRelease[$ix]
        $nextWC = $totalSales * $cashRatio + $homeSales * ($restrictedRatio + $inventoryRatio[$assetsIx] + $otherWcRatio[$assetsIx]) + ($casePrincipal + $stubPrincipal) * $mortgageNetRatio + $deferredAssets
        $nextJv = $homeSales * $jvRatio[$ix]
        $wcUse = $nextWC - $workingCapital
        $otherUse = $nextJv - $jvInvestment
        $investment = $capex - $depreciation + $wcUse + $otherUse
        $funded = $financingShare * $investment
        if ($BorrowingPolicy -eq 'FixedDebt') { $funded = 0 }
        if ($BorrowingPolicy -eq 'RepayOnly' -and $funded -gt 0) { $funded = 0 }
        if ($funded -lt -$debt) { $funded = -$debt }
        $cashToCommon = $income + $depreciation - $capex - $wcUse - $otherUse + $funded
        $debt += $funded
        $ownersBook += $income - $cashToCommon
        $productiveAssets += $capex - $depreciation
        $jvInvestment = $nextJv
        $workingCapital = $nextWC
        $invested = $workingCapital + $productiveAssets + $jvInvestment
        if ([math]::Abs($invested - $debt - $ownersBook) -gt [decimal]0.000001) { throw "Balance sheet does not reconcile for $($CaseDriver.ID), period $period." }
        if ([math]::Abs($invested - $dateInvested - ($debt - $debtOpen) - ($ownersBook - $startingEquity)) -gt [decimal]0.000001) { throw 'Cumulative financing and equity do not reconcile.' }
        $discountFactor /= 1 + $Discount
        $cashFlowPv += $cashToCommon * $discountFactor
        $presentValues.Add([pscustomobject]@{
            P=$period; Closings=$closures; ASP=$homeSales / $closures; Segments=$segmentSales
            Sales=$totalSales; EBIT=$earnings; Margin=$earnings/$totalSales; NI=$income; DA=$depreciation
            Capex=$capex; WC=$wcUse; JV=$otherUse; DebtChange=$funded; FCFE=$cashToCommon; PV=$cashToCommon*$discountFactor
            IC=$invested; Debt=$debt; Equity=$ownersBook
        })
    }
    $g = [decimal]$CaseDriver.Growth
    $terminalReturn = $Discount
    if ($CaseDriver.Return) { $terminalReturn = [decimal]$CaseDriver.Return }
    if ($ReturnOverride -gt 0) { $terminalReturn = $ReturnOverride }
    $p10 = $presentValues[9]
    $p11Nopat = $p10.EBIT * (1 + $g) * (1 - $tax)
    $p11Income = $p11Nopat - $debt * $debtCost * (1 - $tax)
    $p11Investment = ($g / $terminalReturn) * $p11Nopat
    $p11NewDebt = [decimal]0
    if ($BorrowingPolicy -eq 'Normal') { $p11NewDebt = $financingShare * $p11Investment }
    $p11FCFE = $p11Income - $p11Investment + $p11NewDebt
    $p10Terminal = $p11FCFE / ($Discount - $g)
    $pvTerminal = $p10Terminal * $discountFactor
    $raw = ($cashFlowPv + $pvTerminal + $excessCash) / $shares
    $display = [math]::Max($raw,[decimal]0)
    return [pscustomobject]@{
        Periods=$presentValues; PVYears=$cashFlowPv; P11Nopat=$p11Nopat; P11NI=$p11Income; P11Reinvestment=$p11Investment
        P11Borrowing=$p11NewDebt; P11FCFE=$p11FCFE; TV=$p10Terminal; PVTV=$pvTerminal; Raw=$raw; Value=$display
    }
}

$distressProceeds = $distressResidualCash + $restrictedCash + $houseAndLand * $distressInventoryRecovery + $loanAsset * $distressLoans - $warehouseDraw + $jvStart * $distressJv + $grossOther * $distressOther
$distressClaims = $payables + $buyerDeposits + $accruals - $octDividend + $landNote + $seniorFace + $windDown
$creditRaw = ($distressProceeds - $distressClaims) / $shares
$creditValue = [math]::Max([decimal]0,$creditRaw)
$probTotal = $probD
$weighted = $probD * $creditValue

foreach ($item in $historicalReturns) {
    $openingIc = [decimal]$item.OpeningEquity + [decimal]$item.OpeningDebt - [decimal]$item.OpeningCash + $minimumCash + [decimal]$item.OpeningDividend
    $closingIc = [decimal]$item.EndingEquity + [decimal]$item.EndingDebt - [decimal]$item.EndingCash + $minimumCash + [decimal]$item.EndingDividend
    $historicEbit = [decimal]$item.OperatingProxy - [decimal]$item.InsuranceRelease - [decimal]$item.OptionWriteOff + [decimal]$item.InterestRelease + [decimal]$item.JV - [decimal]$item.Intangibles
    $roic = $historicEbit * (1 - $tax) / (($openingIc + $closingIc) / [decimal]2)
    'Historical ROIC {0}: {1:P4}, normalized EBIT {2:F3}, beginning/end invested capital {3:F3}/{4:F3}' -f $item.Period,$roic,$historicEbit,$openingIc,$closingIc
}

'Rates: treasury {0:P2}, ERP {1:P2}, r {2:P2}; L {3:P8}' -f $treasuryYield,$equityPremium,$rate,$financingShare
foreach ($line in $baseline.Keys | Sort-Object) { '{0,-25} {1:F3}' -f $line,$baseline[$line] }
'September operating capital {0:F3}; November operating capital {1:F3}; excess cash {2:F3}; common shares {3:F6}' -f $investmentAtFiling,$dateInvested,$excessCash,$shares
'Q4 consolidated sales {0:F3}; normalized EBIT {1:F3}; early Q4 modeled CFO {2:F3}; working capital use {3:F3}; inventory use {4:F3}' -f $quarterTotalRevenue,$quarterEbit,$bridgeCfo,$bridgeWc,($bridgeWc-$priorOtherWcQ4*$preValuationFraction)
foreach ($driver in $drivers) {
    $inputVector = $annual | Where-Object ID -eq $driver.ID
    $revenuePath = New-RevenuePath $inputVector $driver
    $old = Measure-Value $inputVector $driver $revenuePath $rate 'Normal' 0
    if ($driver.ID -eq 'A') {
        $noSpread = Measure-Value $inputVector $driver $revenuePath $rate 'Normal' 0 $rate
        $impliedCapitalShare = ([decimal]$driver.Return - $rate) / ($industryHomebuilderRoc - $rate)
        'A diagnostic: price/share at R=r {0:F6}; capital share required if protected capital earns industry ROC {1:P4}; FY25 active-adult closing share {2:P2}' -f $noSpread.Value,$impliedCapitalShare,$activeAdultClosingShare
    }
    $low = Measure-Value $inputVector $driver $revenuePath ($rate-[decimal]0.01) 'Normal' 0
    $high = Measure-Value $inputVector $driver $revenuePath ($rate+[decimal]0.01) 'Normal' 0
    $oldNoBorrow = Measure-Value $inputVector $driver $revenuePath $rate 'FixedDebt' 0
    $newNoBorrow = Measure-Value $inputVector $driver $revenuePath $rate 'RepayOnly' 0
    $oldHold = Measure-Value $inputVector $driver $revenuePath $rate 'Normal' 5
    $newHold = Measure-Value $inputVector $driver $revenuePath $rate 'Normal' ([int]$driver.TerminalShiftTest)
    $probTotal += [decimal]$driver.Prob
    $weighted += [decimal]$driver.Prob * $old.Value
    ''
    '{0} independently recomputed {1:F6}' -f $driver.ID,$old.Value
    'Rate low/high {0:F6}/{1:F6}; fixed debt {2:F6}; repay-only {3:F6}; P5 ratios {4:F6}; P{5} ratios {6:F6}' -f $low.Value,$high.Value,$oldNoBorrow.Value,$newNoBorrow.Value,$oldHold.Value,$driver.TerminalShiftTest,$newHold.Value
    'PV explicit {0:F6}; terminal {1:F6}; PV terminal {2:F6}; P11 NOPAT {3:F6}; NI {4:F6}; reinvestment {5:F6}; debt raised {6:F6}; FCFE {7:F6}' -f $old.PVYears,$old.TV,$old.PVTV,$old.P11Nopat,$old.P11NI,$old.P11Reinvestment,$old.P11Borrowing,$old.P11FCFE
    'P | Sales | EBIT | Margin | NI | DA | Capex | WC use | JV use | Debt change | FCFE | PV | IC | Debt | Equity'
    foreach ($line in $old.Periods) {
        '{0} | {1:F3} | {2:F3} | {3:P3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} | {10:F3} | {11:F3} | {12:F3} | {13:F3} | {14:F3}' -f $line.P,$line.Sales,$line.EBIT,$line.Margin,$line.NI,$line.DA,$line.Capex,$line.WC,$line.JV,$line.DebtChange,$line.FCFE,$line.PV,$line.IC,$line.Debt,$line.Equity
    }
    $first = $old.Periods[0]
    $last = $old.Periods[9]
    'P1 closings {0:F3}, ASP {1:F6}m; incremental EBIT/revenue P1-P10 {2:P3}; P10 growth {3:P3}' -f $first.Closings,$first.ASP,(($last.EBIT-$first.EBIT)/($last.Sales-$first.Sales)),($last.Sales/$old.Periods[8].Sales-1)
}
if ($probTotal -ne [decimal]1) { throw 'Probability weights do not add to 1.' }
'D proceeds {0:F6}; claims {1:F6}; raw/share {2:F6}; floored/share {3:F6}; break-even recovery {4:P4}' -f $distressProceeds,$distressClaims,$creditRaw,$creditValue,(($distressClaims-$distressProceeds)/$houseAndLand+$distressInventoryRecovery)
'Weights {0:F2}; weighted value {1:F6}' -f $probTotal,$weighted
