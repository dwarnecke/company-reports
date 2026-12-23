param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# USD billions except price per device, millions of device units and fractions.
# Sources and judgments by input are documented in 02-model-assumptions.md.
$asOf = [datetime]'2026-12-21'
$treasury = [decimal]'0.0498'
$erp = [decimal]'0.0462'
$discount = [double]($treasury + $erp)
$shares = 14.592305
$fyRevenue = 478.834
$cashAndSecurities = 136.935
$minimumCash = 25.000
$verifiedTrapped = 0.000
$filedEquity = 112.093
$filedBorrowing = 80.111
$financeLeases = 1.456
$ppe = 52.084
$intangibles = 25.700
$rou = 11.636
$rentDebt = 12.912
$deferredTax = 19.528
$filedCommercialAssets = @(43.817,39.896,14.541)
$filedCommercialLiabilities = @(82.252,9.636)
$filedWorkingCapital = ($filedCommercialAssets | Measure-Object -Sum).Sum - ($filedCommercialLiabilities | Measure-Object -Sum).Sum
$filedInvestedCapital = $filedEquity + $filedBorrowing + $financeLeases - ($cashAndSecurities - $minimumCash - $verifiedTrapped)
$leverage = ($filedBorrowing + $financeLeases) / $filedInvestedCapital

# September to valuation-date bridge. CFO contains noncash SBC add-back for the
# already elapsed period. The forecast deducts SBC as an economic cash cost.
$q1FiscalStart = [datetime]'2026-09-26'
$q1FiscalEnd = [datetime]'2026-12-26'
$followingFiscalStart = [datetime]'2027-09-25'
$followingQ1FiscalEnd = [datetime]'2027-12-25'
$elapsed = ($asOf-$q1FiscalStart).TotalDays / ($q1FiscalEnd-$q1FiscalStart).TotalDays
$remaining = 1 - $elapsed
$nextQ1Fraction = (($asOf.AddYears(1))-$followingFiscalStart).TotalDays / ($followingQ1FiscalEnd-$followingFiscalStart).TotalDays
$stubQuarterCFO = 52.0
$stubQuarterCapex = 2.6
$stubQuarterRightsAndOther = 1.0
$stubQuarterRepurchases = 24.0
$stubQuarterAwardWithholding = 3.0
$dividendPerShare = 0.27
$dividendShareBasis = 14.532182
$newNoteFace = 7.50
$newNoteProceeds = 7.47
$retiredNoteEUR = 1.4
$usdPerEuro = 1.0707
$noteRetirements = $retiredNoteEUR*$usdPerEuro
$stubTradeRelease = 9.0
$stubPpeDepreciation = 2.15
$filedLicenseAmort = @(6.617,6.044,5.517,3.815,.756,.470,.470,.472,0,0,0)
$stubIntangibleAmortization = $filedLicenseAmort[0]/4
$stubDeferredTaxUse = 0.30

# P1 = remaining FY27 Q1 + FY27 Q2-Q4 + opening portion of FY28 Q1.
# Category order is phone, Mac, iPad, Wearables/Home/Accessories, Services.
$fy26Q1 = @(85.269,8.386,8.595,11.493,30.013)
$fy27Q1 = @(94.00,9.30,8.70,11.45,32.55)
$fy27Remainder = @(147.0,24.2,17.4,22.0,95.0)
$fy28Q1 = @(94.0,8.7,8.5,10.7,34.9)
$p1PhoneUnits = 237
$p1MacUnits = 25.1
$p1PadUnits = 54.9
$p1StoreGMV = 131.0
$p1StoreRate = 0.185
$p1Discovery = 28.0
$taxP1 = 0.185
$taxTerminal = 0.195
$deferredTaxUses = @(1.2,1.1,1.0,0.7,0.4,0,0,0,0,0)
$baselineProductGrossMargins = @(0.400,0.320,0.340,0.410)
$baseStoreGrossMargin = 0.88
$baseDiscoveryGrossMargin = 0.95
$baseOtherServicesGrossMargin = 0.66
$macMemoryLoading = 1.25
$padMemoryLoading = 1.00
$wearableMemoryLoading = 0.35
$depreciationRate = 0.169
$deferredRevenueRatio = 0.078
$ppeMinimum = 1.0
$assetHaircuts = @{ PayableCash=40; Trade=0.57; Vendor=0.47; Inventory=0.35; PPE=0.45; IP=30; Other=15 }
$distressOtherClaims = @{ Trade=62; Lease=6; Tax=12; Other=18; Administration=8 }
$distressYear = 3

# Operating rows at periods 2/5/8/10. Other Services includes cloud, care,
# subscriptions, content and direct services. Wearables uses attach/mix revenue.
$scale = @'
ID,P,PhoneUnits,PhoneASP,MacUnits,MacASP,PadUnits,PadASP,Wear,StoreGMV,StoreRate,Discovery,OtherServices
A,2,239,1030,25.5,1300,55,475,34,140,.185,28,86
A,5,271,1070,30.2,1330,61,486,39,169,.177,31,102
A,8,297,1100,34.4,1360,68,500,46,190,.174,33,117
A,10,310,1129,36.5,1380,71,515,50,201,.174,35,125
B,2,252,1060,27.2,1320,57,480,36,152,.185,30,87
B,5,309,1135,34,1410,65,516,47,197,.183,37,112
B,8,351,1190,39.4,1490,73,545,55,237,.181,42,141
B,9,365,1215,41,1505,74.5,551,61,246,.181,44,158
B,10,375,1227,42,1515,76,555,64,254,.181,45,169
C,2,238,1031,25.2,1300,54,470,34,140,.165,25,83
C,5,267,1075,29,1315,60,483,38,145,.113,20,102
C,8,292,1100,33,1350,67,495,44,150,.113,20,111
C,10,303,1122,36,1360,70,508,49,159,.113,20,117
D,2,219,1020,24.4,1300,52,465,32,139,.165,26,83
D,5,229,1060,28,1320,57,475,36,147,.163,28,100
D,8,246,1090,32.5,1350,65,490,44,164,.164,29,113
D,10,255,1118,34.5,1370,69,505,50,173,.168,30,121
E,2,234,1012,25.2,1290,54,473,33,135,.178,25,83
E,5,228,1000,29.8,1310,60,480,37,118,.170,21,100
E,8,228,1000,31.5,1330,62,485,39,109,.156,18,106
E,10,230,1000,33.9,1340,65,492,43,104,.154,17,112
G,2,178,1080,19.3,1300,40,475,29,110,.180,24,81
G,5,218,1090,26.3,1330,52,480,35,128,.177,26,91
G,8,239,1110,30.5,1350,61,492,43,149,.174,28,100
G,10,250,1120,34,1380,66,510,49,161,.174,29,108
'@ | ConvertFrom-Csv

# Gross margin adjustments are applied separately from reported costing ratios.
# Values below are percentages, except day counts and coverage-free unit inputs.
# Chip = memory input pressure. Competition = mix/discount/duplicate supply
# impact on all hardware. AI = incremental cost as % of Other Services.
# Tooling % of hardware, Compute and Rights % of Services. Other accruals held
# level in nominal dollars due to limited breakdown of their maturities.
$costs = @'
ID,P,Chip,Competition,AI,RD,Sales,GA,Tooling,Compute,Rights,TradeDays,VendorDays,InvDays,PayDays,Interest
All,1,3.25,0,2.5,10.20,4.60,1.85,2.15,4.30,4.40,33,41,24,121,3.30
A,2,2.65,0,2.7,10.30,4.52,1.81,2.15,4.60,4.45,33,41,23,122,3.55
A,5,.85,-.30,2.1,9.65,4.42,1.78,2.00,3.90,4.20,33,40,19,121,4.35
A,8,.50,-.35,1.8,9.45,4.37,1.77,1.90,3.60,4.10,32,40,19,121,4.90
A,10,.50,-.35,1.8,9.35,4.37,1.75,1.90,3.55,4.10,32,40,19,121,5.10
B,2,2.75,-.65,5.0,11.20,4.53,1.85,2.45,6.50,4.55,33,42,25,120,3.55
B,5,1.00,-1.20,4.5,10.95,4.39,1.77,2.45,6.80,4.60,33,40,22,120,4.35
B,8,.65,-1.70,3.5,10.45,4.27,1.73,2.25,5.90,4.40,32,40,21,120,4.90
B,10,.60,-1.55,3.1,10.15,4.25,1.72,2.15,5.35,4.30,32,40,21,120,5.10
C,2,2.65,.10,2.7,10.40,4.55,1.95,2.10,4.45,4.50,33,41,23,121,3.55
C,5,.90,.15,2.4,9.85,4.50,2.10,2.00,4.30,4.45,33,40,20,121,4.35
C,8,.60,.30,2.0,9.50,4.42,2.00,1.95,4.20,4.30,32,40,20,121,4.90
C,10,.55,.35,1.9,9.30,4.42,1.95,1.95,4.10,4.25,32,40,20,121,5.10
D,2,2.90,1.30,2.9,10.75,4.86,1.97,2.60,4.50,4.30,34,44,28,119,3.70
D,5,1.15,1.55,2.5,10.05,4.71,1.94,2.55,4.30,4.25,34,42,23,119,4.50
D,8,.75,1.80,2.1,9.70,4.59,1.85,2.25,4.10,4.10,33,41,22,119,5.00
D,10,.65,1.85,2.0,9.50,4.52,1.82,2.10,4.00,4.10,33,41,22,119,5.10
E,2,2.80,.85,5.8,11.45,4.75,1.91,2.30,5.70,4.40,34,41,25,120,3.65
E,5,1.00,3.30,5.0,10.80,5.00,2.02,2.15,5.10,4.20,35,40,24,119,4.60
E,8,.70,5.05,2.8,10.05,4.95,1.99,1.95,4.05,3.90,35,40,22,119,5.00
E,10,.60,5.40,2.3,9.75,4.90,1.95,2.05,4.40,3.70,35,40,22,119,5.15
G,2,4.35,6.60,3.5,11.35,5.40,2.15,4.70,4.20,4.00,39,47,35,108,5.35
G,5,1.90,4.90,2.8,10.60,4.95,2.03,3.35,4.05,4.00,36,44,28,113,5.85
G,8,.90,3.55,2.4,10.10,4.65,1.93,2.75,3.90,4.05,34,43,26,115,5.35
G,10,.75,3.00,2.1,9.70,4.60,1.91,2.40,3.85,4.00,34,42,25,116,5.20
'@ | ConvertFrom-Csv
$cases = @'
ID,Name,Probability,Anchor5,Anchor10,G,R
A,Replacement Normalizes,.40,555,690,.030,.130
B,Integrated Assistant Adoption,.20,655,890,.035,.150
C,Platform Toll Reset,.15,525,640,.0275,.120
D,China Ecosystem Split,.10,495,600,.0275,.120
E,Independent Agents Prevail,.09,475,500,.020,0
F,Creditor Restructuring,.01,0,0,0,0
G,Supply Network Fracture,.05,485,575,.025,.115
'@ | ConvertFrom-Csv
$geoNames = @('Americas','Europe','Greater China','Japan','Rest of Asia Pacific')
$geoSales = @(198.083,127.604,82.378,30.908,39.861)
$geoCosts = @(101.321,64.387,44.362,15.203,19.959)
$geoSelling = @(10.754,5.119,2.690,1.055,1.516)
$geoMix = @{
    A=@(.98,1.08,.91,1.01,1.06); B=@(1,1.10,.95,.97,1.04); C=@(.99,1.06,.94,1,1.04)
    D=@(1.05,1.15,.48,1.03,1.12); E=@(.96,1.06,.93,1,1.10); G=@(1.05,1.10,.72,.97,1.02)
}

$p1Revenue = for ($group = 0; $group -lt $fy27Q1.Count; $group++) {
    $remaining * $fy27Q1[$group] + $fy27Remainder[$group] + $nextQ1Fraction * $fy28Q1[$group]
}
$bridgeCash = $cashAndSecurities + $elapsed * ($stubQuarterCFO - $stubQuarterCapex - $stubQuarterRightsAndOther - $stubQuarterRepurchases - $stubQuarterAwardWithholding) - $dividendPerShare * $dividendShareBasis + $newNoteProceeds - $noteRetirements
$excess = $bridgeCash - $minimumCash - $verifiedTrapped
$startDebt = $filedBorrowing + $financeLeases + $newNoteFace - $noteRetirements
$startPPE = $ppe + $elapsed * ($stubQuarterCapex - $stubPpeDepreciation)
$startIntang = $intangibles + $elapsed * ($stubQuarterRightsAndOther - $stubIntangibleAmortization)
$startDTA = $deferredTax - $elapsed * $stubDeferredTaxUse
$startWork = $minimumCash + $filedWorkingCapital - $elapsed * $stubTradeRelease
$otherNet = $filedInvestedCapital - ($minimumCash + $filedWorkingCapital + $ppe + $intangibles + $deferredTax + $rou - $rentDebt)
$startCapital = $startWork + $startPPE + $startIntang + $startDTA + $otherNet + $rou - $rentDebt
$startOperatingEquity = $startCapital - $startDebt

# The changing run rates are geometric for rising/falling operating bases and
# linear for take rates, costs and working-capital assumptions.
$growthFields = @('PhoneUnits','PhoneASP','MacUnits','MacASP','PadUnits','PadASP','Wear','StoreGMV','Discovery','OtherServices')
$firstScale = @{ PhoneUnits=$p1PhoneUnits; PhoneASP=1000*$p1Revenue[0]/$p1PhoneUnits; MacUnits=$p1MacUnits; MacASP=1000*$p1Revenue[1]/$p1MacUnits; PadUnits=$p1PadUnits; PadASP=1000*$p1Revenue[2]/$p1PadUnits; Wear=$p1Revenue[3]; StoreGMV=$p1StoreGMV; StoreRate=$p1StoreRate; Discovery=$p1Discovery; OtherServices=$p1Revenue[4]-$p1StoreGMV*$p1StoreRate-$p1Discovery }
function Get-AnchoredInputs($rowSet, [int]$period, $startValues, [string[]]$exponential) {
    $lower = $null
    $upper = $null
    foreach ($entry in $rowSet) {
        if ([int]$entry.P -le $period) { $lower = $entry }
        if ([int]$entry.P -ge $period) { $upper = $entry; break }
    }
    $first = if ($lower) { [int]$lower.P } else { 1 }
    $fraction = if ([int]$upper.P -eq $first) { 0 } else { ($period-$first)/([int]$upper.P-$first) }
    $answer = @{}
    foreach ($property in $upper.PSObject.Properties.Name) {
        if ($property -in @('ID','P')) { continue }
        $v0 = if ($lower) { [double]$lower.$property } else { [double]$startValues[$property] }
        $v1 = [double]$upper.$property
        $answer[$property] = if ($property -in $exponential) { $v0*[math]::Pow($v1/$v0,$fraction) } else { $v0 + ($v1-$v0)*$fraction }
    }
    return $answer
}

function Get-Scenario($scenario, [double]$capitalCost, [switch]$NoBorrowing, $peakRatios) {
    $salesPath = @($scale | Where-Object ID -eq $scenario.ID)
    $costPath = @($costs | Where-Object { $_.ID -in @('All',$scenario.ID) })
    $debt = $startDebt
    $property = $startPPE
    $license = $startIntang
    $taxAsset = $startDTA
    $work = $startWork
    $capital = $startCapital
    $equity = $startOperatingEquity
    $previousRevenue = $fyRevenue
    $rightsCohorts = @(($elapsed*$stubQuarterRightsAndOther))
    $rows = foreach ($p in 1..10) {
        $drivers = Get-AnchoredInputs $salesPath $p $firstScale $growthFields
        $rates = Get-AnchoredInputs $costPath $p @{} @()
        $phone = $drivers.PhoneUnits*$drivers.PhoneASP/1000
        $mac = $drivers.MacUnits*$drivers.MacASP/1000
        $pad = $drivers.PadUnits*$drivers.PadASP/1000
        $wear = $drivers.Wear
        $store = $drivers.StoreGMV*$drivers.StoreRate
        $discovery = $drivers.Discovery
        $otherServices = $drivers.OtherServices
        $hardware = $phone+$mac+$pad+$wear
        $services = $store+$discovery+$otherServices
        $sales = $hardware+$services
        $chip = $rates.Chip/100
        $pricePressure = $rates.Competition/100
        $phoneCost = $phone*(1-$baselineProductGrossMargins[0]+$chip+$pricePressure)
        $macCost = $mac*(1-$baselineProductGrossMargins[1]+$chip*$macMemoryLoading+$pricePressure)
        $padCost = $pad*(1-$baselineProductGrossMargins[2]+$chip*$padMemoryLoading+$pricePressure)
        $wearCost = $wear*(1-$baselineProductGrossMargins[3]+$chip*$wearableMemoryLoading+$pricePressure)
        $deviceCost = $phoneCost+$macCost+$padCost+$wearCost
        $serviceCost = $store*(1-$baseStoreGrossMargin)+$discovery*(1-$baseDiscoveryGrossMargin)+$otherServices*(1-$baseOtherServicesGrossMargin+$rates.AI/100)
        $researchCost = $sales*$rates.RD/100
        $sellingCost = $sales*$rates.Sales/100
        $generalCost = $sales*$rates.GA/100
        $ebit = $sales-$deviceCost-$serviceCost-$researchCost-$sellingCost-$generalCost
        $opexSbc = $sales*0.029
        $ar = $sales*$rates.TradeDays/365
        $vendor = $hardware*$rates.VendorDays/365
        $inventory = $deviceCost*$rates.InvDays/365
        $pay = ($deviceCost+$serviceCost)*$rates.PayDays/365
        $deferred = $services*$deferredRevenueRatio
        $requiredCash = $minimumCash*$sales/$fyRevenue
        $workClosing = $ar+$vendor+$inventory-$pay-$deferred+$requiredCash
        $capex = $hardware*$rates.Tooling/100+$services*$rates.Compute/100
        $dep = [math]::Min($property*$depreciationRate,$property+$capex-$ppeMinimum)
        $rights = $services*$rates.Rights/100
        $existingAmort = $filedLicenseAmort[$p-1]*(1-$elapsed/4)+$filedLicenseAmort[$p]*$nextQ1Fraction/4
        $amort = $existingAmort + 0.10*$rights
        for ($vintage = [math]::Max(0,$p-5); $vintage -lt $p; $vintage++) {
            $amort += $rightsCohorts[$vintage] * $(if ($p-$vintage -eq 5) { 0.10 } else { 0.20 })
        }
        $rightsCohorts += $rights
        if ($peakRatios -and $p -ge $peakRatios.Period) {
            $ebit = $sales*$peakRatios.Margin
            $capex = $sales*$peakRatios.CapexRatio
            $dep = $sales*$peakRatios.DepRatio
            $amort = $sales*$peakRatios.AmortRatio
            $fixedWork = $sales*$peakRatios.WorkRatio
            $pay += $workClosing-$fixedWork
            $workClosing = $fixedWork
        }
        $da = $dep+$amort
        $changeWork = $workClosing-$work
        $creditUsed = $deferredTaxUses[$p-1]
        $other = $rights-$creditUsed
        $netInvest = $capex-$da+$changeWork+$other
        $interest = $debt*$rates.Interest/100
        $effectiveTax = $taxP1+($taxTerminal-$taxP1)*[math]::Min(($p-1)/7,1)
        $bookTax = ($ebit-$interest)*$effectiveTax
        $ni = $ebit-$interest-$bookTax
        $borrow = if ($NoBorrowing) { 0 } else { [math]::Max(-$debt,$leverage*$netInvest) }
        $ownerCash = $ni-$netInvest+$borrow
        $property += $capex-$dep
        $license += $rights-$amort
        $taxAsset -= $creditUsed
        $work = $workClosing
        $rentLiability = $rentDebt*$sales/$fyRevenue
        $rentAsset = $rentLiability+$rou-$rentDebt
        $capital += $netInvest
        $debt += $borrow
        $equity += $ni-$ownerCash
        $impliedCapital = $work+$property+$license+$taxAsset+$otherNet+$rentAsset-$rentLiability
        $balanceError = $impliedCapital-$debt-$equity
        if ([math]::Abs($balanceError) -gt 0.0000001 -or [math]::Abs($capital-$impliedCapital) -gt 0.0000001) { throw "Balance error for $($scenario.ID) period $p" }
        [pscustomobject][ordered]@{
            ID=$scenario.ID; Period=$p; Date=$asOf.AddYears($p).ToString('yyyy-MM-dd'); Sales=$sales; Growth=$sales/$previousRevenue-1
            Phone=$phone; Mac=$mac; Pad=$pad; Wear=$wear; Services=$services; Units=$drivers.PhoneUnits; ASP=$drivers.PhoneASP
            MacUnits=$drivers.MacUnits; MacASP=$drivers.MacASP; PadUnits=$drivers.PadUnits; PadASP=$drivers.PadASP
            StoreGMV=$drivers.StoreGMV; StoreRate=$drivers.StoreRate; Store=$store; Discovery=$discovery; OtherServices=$otherServices
            PhoneCost=$phoneCost; MacCost=$macCost; PadCost=$padCost; WearCost=$wearCost; ServiceCost=$serviceCost
            RnD=$researchCost; Selling=$sellingCost; General=$generalCost; SBCEmbedded=$opexSbc; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; InterestRate=$rates.Interest/100; Tax=$bookTax; CashTax=$bookTax-$creditUsed; TaxRate=$effectiveTax; NetIncome=$ni
            Capex=$capex; Dep=$dep; Amort=$amort; DA=$da; WCInvestment=$changeWork; Rights=$rights; Other=$other
            NetInvestment=$netInvest; Borrowing=$borrow; OwnerCash=$ownerCash; PV=$ownerCash/[math]::Pow(1+$capitalCost,$p)
            Cash=$requiredCash; TradeAR=$ar; VendorAR=$vendor; Inventory=$inventory; Payables=$pay; DeferredRevenue=$deferred; Work=$work
            PPE=$property; Intangibles=$license; NetDTA=$taxAsset; OperatingROU=$rentAsset; OperatingLeaseLiab=$rentLiability; OtherNet=$otherNet
            Capital=$capital; Debt=$debt; OperatingEquity=$equity; BalanceError=$balanceError
        }
        $previousRevenue = $sales
    }
    $last = $rows[-1]
    $g = [double]$scenario.G
    $return = if ([double]$scenario.R -gt 0) { [double]$scenario.R } else { $capitalCost }
    if ($capitalCost -le $g -or $return -lt $g) { throw 'Invalid terminal inputs.' }
    $tSales = $last.Sales*(1+$g)
    $tEBIT = $tSales*$last.Margin
    $tNOPAT = $tEBIT*(1-$last.TaxRate)
    $tInterest = $last.Debt*$last.InterestRate
    $tNI = ($tEBIT-$tInterest)*(1-$last.TaxRate)
    $reinvestShare = $g/$return
    $tInvestment = $reinvestShare*$tNOPAT
    $tBorrow = if ($NoBorrowing) { 0 } else { $leverage*$tInvestment }
    $tCash = $tNI-$tInvestment+$tBorrow
    $tv = $tCash/($capitalCost-$g)
    $pvTerminal = $tv/[math]::Pow(1+$capitalCost,10)
    $pvExplicit = ($rows.PV | Measure-Object -Sum).Sum
    [pscustomobject]@{
        ID=$scenario.ID; Rows=$rows; G=$g; R=$return; ReinvestmentShare=$reinvestShare; TerminalSales=$tSales
        TerminalEBIT=$tEBIT; TerminalNOPAT=$tNOPAT; TerminalInterest=$tInterest; TerminalNI=$tNI; TerminalInvestment=$tInvestment
        TerminalBorrow=$tBorrow; TerminalCash=$tCash; TerminalValue=$tv; PVTerminal=$pvTerminal; PVExplicit=$pvExplicit
        Equity=$pvExplicit+$pvTerminal+$excess; Value=($pvExplicit+$pvTerminal+$excess)/$shares
    }
}

$distressAssets = $assetHaircuts.PayableCash + $assetHaircuts.Trade*$filedCommercialAssets[0] + $assetHaircuts.Vendor*$filedCommercialAssets[1] + $assetHaircuts.Inventory*$filedCommercialAssets[2] + $assetHaircuts.PPE*$startPPE + $assetHaircuts.IP + $assetHaircuts.Other
$distressClaims = $startDebt + ($distressOtherClaims.Values | Measure-Object -Sum).Sum
$distressNet = $distressAssets-$distressClaims
$distressPV = $distressNet/[math]::Pow(1+$discount,$distressYear)

$annual = @()
$geography = @()
$summary = @()
foreach ($case in $cases) {
    if ($case.ID -eq 'F') {
        $summary += [pscustomobject]@{ ID=$case.ID; Name=$case.Name; Probability=[double]$case.Probability; Value=[math]::Max(0,$distressPV/$shares); Minus100=0; Plus100=0; FlatDebt=0; Peak=0 }
        continue
    }
    $base = Get-Scenario $case $discount
    $peak = $base.Rows | Sort-Object @{Expression='Margin';Descending=$true},@{Expression='Period';Descending=$false} | Select-Object -First 1
    $anchor = @{ Period=$peak.Period; Margin=$peak.Margin; CapexRatio=$peak.Capex/$peak.Sales; DepRatio=$peak.Dep/$peak.Sales; AmortRatio=$peak.Amort/$peak.Sales; WorkRatio=$peak.Work/$peak.Sales }
    $lower = Get-Scenario $case ($discount-0.01)
    $higher = Get-Scenario $case ($discount+0.01)
    $flat = Get-Scenario $case $discount -NoBorrowing
    $hold = Get-Scenario $case $discount -PeakRatios $anchor
    $p5 = $base.Rows[4]
    $p10 = $base.Rows[9]
    $gap5 = $p5.Sales/[double]$case.Anchor5-1
    $gap10 = $p10.Sales/[double]$case.Anchor10-1
    if ([math]::Abs($gap5) -gt .25 -or [math]::Abs($gap10) -gt .25) { throw "Review research size for $($case.ID)." }
    if ([math]::Abs($p10.Growth-$base.G) -gt .020001) { throw "Growth must converge for $($case.ID)." }
    $annual += $base.Rows
    foreach ($periodRow in $base.Rows) {
        $phase = if ($case.ID -eq 'D') { [math]::Min(($periodRow.Period-1)/4,1)*.75+[math]::Max(($periodRow.Period-5)/5,0)*.25 } else { ($periodRow.Period-1)/9 }
        $regionalWeights = for ($j=0; $j -lt $geoNames.Count; $j++) { $geoSales[$j]*[math]::Pow($geoMix[$case.ID][$j],$phase) }
        $weightTotal = ($regionalWeights | Measure-Object -Sum).Sum
        $regionalSales = @($regionalWeights | ForEach-Object { $periodRow.Sales*$_/$weightTotal })
        $regionalCostWeights = for ($j=0; $j -lt $geoNames.Count; $j++) { $regionalSales[$j]*$geoCosts[$j]/$geoSales[$j] }
        $regionalSellingWeights = for ($j=0; $j -lt $geoNames.Count; $j++) { $regionalSales[$j]*$geoSelling[$j]/$geoSales[$j] }
        $costTotal = ($regionalCostWeights | Measure-Object -Sum).Sum
        $sellingTotal = ($regionalSellingWeights | Measure-Object -Sum).Sum
        $consolidatedCOGS = $periodRow.PhoneCost+$periodRow.MacCost+$periodRow.PadCost+$periodRow.WearCost+$periodRow.ServiceCost
        $regionalOperating = for ($j=0; $j -lt $geoNames.Count; $j++) {
            $territoryCOGS = $consolidatedCOGS*$regionalCostWeights[$j]/$costTotal
            $territorySelling = $periodRow.Selling*$regionalSellingWeights[$j]/$sellingTotal
            [pscustomobject]@{
                ID=$case.ID; Period=$periodRow.Period; Geography=$geoNames[$j]; Sales=$regionalSales[$j]
                COGS=$territoryCOGS; Selling=$territorySelling; EBIT=$regionalSales[$j]-$territoryCOGS-$territorySelling
            }
        }
        $corporate = -$periodRow.RnD-$periodRow.General
        if ([math]::Abs(($regionalOperating.EBIT | Measure-Object -Sum).Sum+$corporate-$periodRow.EBIT) -gt 0.000001) { throw 'Geographic EBIT does not reconcile.' }
        $geography += $regionalOperating
        $geography += [pscustomobject]@{ ID=$case.ID; Period=$periodRow.Period; Geography='Corporate'; Sales=0; COGS=0; Selling=0; EBIT=$corporate }
    }
    $summary += [pscustomobject][ordered]@{
        ID=$case.ID; Name=$case.Name; Probability=[double]$case.Probability; Value=$base.Value
        P5=$p5.Sales; Gap5=$gap5; P10=$p10.Sales; Gap10=$gap10; P10Growth=$p10.Growth; Margin=$p10.Margin
        G=$base.G; R=$base.R; ReinvestmentShare=$base.ReinvestmentShare
        TerminalSales=$base.TerminalSales; TerminalEBIT=$base.TerminalEBIT; TerminalNOPAT=$base.TerminalNOPAT
        TerminalInterest=$base.TerminalInterest; TerminalNI=$base.TerminalNI; TerminalInvestment=$base.TerminalInvestment
        TerminalBorrow=$base.TerminalBorrow; TerminalCash=$base.TerminalCash; TerminalValue=$base.TerminalValue
        PVTerminal=$base.PVTerminal; PVExplicit=$base.PVExplicit; Equity=$base.Equity
        Minus100=$lower.Value; Plus100=$higher.Value; FlatDebt=$flat.Value; Peak=$hold.Value; PeakP=$peak.Period
    }
}
$weighted = ($summary | ForEach-Object { $_.Probability*$_.Value } | Measure-Object -Sum).Sum
if ([math]::Abs(($summary.Probability | Measure-Object -Sum).Sum-1) -gt 0.000001) { throw 'Probabilities do not sum to one.' }

"Risk-free + ERP = {0:F6}, L={1:P6}; FY IC={2:F3}; shares={3:F6}" -f $discount,$leverage,$filedInvestedCapital,$shares
"Valuation-date cash and securities={0:F3}, excess={1:F3}, debt={2:F3}, opening op capital={3:F3}, book op equity={4:F3}" -f $bridgeCash,$excess,$startDebt,$startCapital,$startOperatingEquity
"Opening working capital={0:F3}, PPE={1:F3}, intangibles={2:F3}, DTA={3:F3}, other net={4:F3}, net ROU={5:F3}" -f $startWork,$startPPE,$startIntang,$startDTA,$otherNet,($rou-$rentDebt)
"Bridge elapsed={0:F6}, FY27Q1 tail={1:F6}, FY28Q1 fraction={2:F6}, FY27Q1 revenue={3:F3}, FY27 rest={4:F3}, FY28Q1={5:F3}, P1={6:F3}" -f $elapsed,$remaining,$nextQ1Fraction,($fy27Q1 | Measure-Object -Sum).Sum,($fy27Remainder | Measure-Object -Sum).Sum,($fy28Q1 | Measure-Object -Sum).Sum,($p1Revenue | Measure-Object -Sum).Sum
"FY26Q1 reference={0:F3}; FY27Q1 guide-based growth={1:P2}" -f ($fy26Q1 | Measure-Object -Sum).Sum,(($fy27Q1 | Measure-Object -Sum).Sum/($fy26Q1 | Measure-Object -Sum).Sum-1)
"Distress assets={0:F3}, claims={1:F3}, residual={2:F3}, PV residual={3:F3}, unfloored/share={4:F2}; weighted value/share={5:F2}" -f $distressAssets,$distressClaims,$distressNet,$distressPV,($distressPV/$shares),$weighted
$summary | Format-Table ID,Value,P5,P10,P10Growth,Margin,G,R,Minus100,Plus100,FlatDebt,Peak,PeakP -AutoSize

if ($WriteTables) {
    $annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation -Encoding UTF8
    $geography | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-geography.csv') -NoTypeInformation -Encoding UTF8
    $allSummaryColumns = @('ID','Name','Probability','Value','P5','Gap5','P10','Gap10','P10Growth','Margin','G','R','ReinvestmentShare','TerminalSales','TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalNI','TerminalInvestment','TerminalBorrow','TerminalCash','TerminalValue','PVTerminal','PVExplicit','Equity','Minus100','Plus100','FlatDebt','Peak','PeakP')
    $summary | Select-Object $allSummaryColumns | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation -Encoding UTF8
    $document = foreach ($case in $cases | Where-Object ID -ne 'F') {
        "### $($case.ID). $($case.Name)"
        ''
        '| P | iPhone / Mac / iPad / WHA / Services | Sales | Product / Service COGS | R&D / SG&A | EBIT (%) | Interest / tax / NI | Capex / D&A / WC / other | Net investment / borrowing / owner CF | Op capital / debt / equity |'
        '|---:|---|---:|---|---|---|---|---|---|---|'
        foreach ($a in $annual | Where-Object ID -eq $case.ID) {
            '| {0} | {1:F1} / {2:F1} / {3:F1} / {4:F1} / {5:F1} | {6:F1} | {7:F1} / {8:F1} | {9:F1} / {10:F1} | {11:F1} ({12:P1}) | {13:F1} / {14:F1} / {15:F1} | {16:F1} / {17:F1} / {18:F1} / {19:F1} | {20:F1} / {21:F1} / {22:F1} | {23:F1} / {24:F1} / {25:F1} |' -f $a.Period,$a.Phone,$a.Mac,$a.Pad,$a.Wear,$a.Services,$a.Sales,($a.PhoneCost+$a.MacCost+$a.PadCost+$a.WearCost),$a.ServiceCost,$a.RnD,($a.Selling+$a.General),$a.EBIT,$a.Margin,$a.Interest,$a.Tax,$a.NetIncome,$a.Capex,$a.DA,$a.WCInvestment,$a.Other,$a.NetInvestment,$a.Borrowing,$a.OwnerCash,$a.Capital,$a.Debt,$a.OperatingEquity
        }
        ''
    }
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $document -Encoding UTF8
    $topTables = @(
        '### Terminal cash flow and value bridge', '',
        '| ID | Terminal sales | EBIT / NOPAT | Net income | Net investment / borrowing | Owner cash | Terminal value / PV | Explicit PV | Equity |',
        '|---|---:|---|---:|---|---:|---|---:|---:|'
        foreach ($row in $summary | Where-Object ID -ne 'F') {
            '| {0} | {1:F2} | {2:F2} / {3:F2} | {4:F2} | {5:F2} / {6:F2} | {7:F2} | {8:F2} / {9:F2} | {10:F2} | {11:F2} |' -f $row.ID,$row.TerminalSales,$row.TerminalEBIT,$row.TerminalNOPAT,$row.TerminalNI,$row.TerminalInvestment,$row.TerminalBorrow,$row.TerminalCash,$row.TerminalValue,$row.PVTerminal,$row.PVExplicit,$row.Equity
        }
        '', '### Sensitivities', '',
        '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak |',
        '|---|---:|---:|---:|---:|'
        foreach ($row in $summary) { '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.ID,$row.Minus100,$row.Plus100,$row.FlatDebt,$row.Peak }
        '', '### Outcome table', '',
        '| ID | Name | Probability | Per-share value |',
        '|---|---|---:|---:|'
        foreach ($row in $summary) { '| {0} | {1} | {2:F2} | {3:F2} |' -f $row.ID,$row.Name,$row.Probability,$row.Value }
        '| | **Probability-weighted** | **1.00** | **{0:F2}** |' -f $weighted
    )
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation-tables.md') -Value $topTables -Encoding UTF8
}
