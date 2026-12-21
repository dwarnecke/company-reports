[CmdletBinding()]
param([switch]$NoFiles)

$ErrorActionPreference = 'Stop'

# Inputs in USD billions, except dates, shares in billions, and rate/volume inputs.
$valuationDate = [datetime]'2026-12-20'
$lastBalanceDate = [datetime]'2026-11-01'
$nextFiscalStart = [datetime]'2027-10-31'
$treasury = [decimal]'0.0498'
$erp = [decimal]'0.0462'
$r = [double]($treasury + $erp)
$g = .025
$moatReturn = .115
$fleetLifeReturn = .109
$fleetLifeTerminalABSShare = .16
$shares = .270415382
$equipmentCashAndSecurities = 5.333
$minimumEquipmentCash = 3.0
$earlyInventoryFromCash = .250
$financialCashAndSecurities = 3.202
$equipmentDebt = 9.316
$totalDebt = 61.217
$matchDebt = 5.503
$capitalDebt = $totalDebt - $matchDebt
$nonControlling = .007
$latestEquity = 28.255
$lastExcessAssets = $equipmentCashAndSecurities - $minimumEquipmentCash
$excessAssets = $lastExcessAssets - $earlyInventoryFromCash
$latestInvested = $latestEquity + $capitalDebt - $lastExcessAssets
$L = $capitalDebt / $latestInvested
$openingRate = .047
$regularNewCoupon = .052
$refinanceShare = .19
$openingABSRate = .045
$bookTaxRate = .24
$cashTaxRates = @(0, .255, .25, .245, .24, .24, .24, .24, .24, .24, .24)
$creditUse = @(0, .040, .035, .025, 0, 0, 0, 0, 0, 0, 0)
$minorityIncome = .005

$segmentNames = @('PPA','SAT','CF')
$baseSales = @(15.682, 11.739, 13.871)
$reportedBaseRevenue = 47.704
$basePartsShare = @(.18, .13, .17)
$otherOperatingRevenueRatio = @(.01365, .01235, .01413)
$baseExternalFinanceRevenue = 5.502
$financeAssetOpen = 49.241
$leaseBookOpen = 7.517
$dealerFinanceOpen = 5.508
$loanTurnover = .53
$leaseRunoff = .30
$retailOriginations = 25.989
$retailYield = .066
$dealerYield = .043
$leaseRentYield = .201
$baseFeeIncome = .510
$leaseDepRate = .144
$financeAdminFixed = .565
$financeAdminVariable = .0065
$baseNetCreditCost = .0045
$baseOtherFSOperating = .037
$baseHQ = .241
$sbcShareOfRevenue = .0035

# P0 operating trial balance, reclassified from the FY26 consolidated balance sheet.
$openIndustrialAR = 1.641
$openInventory = 7.566
$openTradeAP = 3.546
$openOtherReceivables = 2.927
$openOtherAccruals = 14.239 - $openTradeAP
$openPlantAndAmortizingAssets = 8.162 + .890 + .423
$openGoodwill = 4.392
$openPensionAssets = 3.438
$openPensionAndOtherLiabilities = 1.456
$openDeferredTaxAsset = 2.441
$openDeferredTaxLiability = .401
$openOtherNoncurrentAssets = 3.310 - .423
$inventoryRatios = @(0,.190,.185,.181,.178,.176,.174,.185,.186,.179,.177)
$opexLiquidityScale = .65
$tradeARRatio = .0397
$tradeAPRatio = .086
$industrialWCWeights = @{
    Inventory=@(.41,.20,.39)
    AR=@(.40,.22,.38)
    AP=@(.40,.25,.35)
}
$otherAccrualVariableShare = .55
$otherReceivableVariableShare = .70
$fiscal27PensionCash = .175
$fiscal27PensionService = .248
$basePlantCapex = @( .720, .330, .450 )
$baseIndustrialDA = @( .650, .285, .425 )
$baseRnD = @(1.10, .57, .69)
$baseSelling = @(.98, .68, .91)
$baseFixedPlant = @(1.75, .85, 1.35)
$baseWarrantyRate = @(.030, .028, .032)
$baseTariffs = @(.425, .200, .375)
$fy27MarginTarget = @(.135, .130, .105)
$paidPerAcre = 2.40
$volumeDaysQuarter = 91
# FY26 Q1 shares of FY26 external segment sales/revenue plus Q1 loss seasonality.
$q1Weights = @((3.163/15.682), (2.168/11.739), (2.670/13.871), (6.023/25.989))
$q1FixedExpenseShare = .25
$nominalRealization = @(0,0,.020,.020,.020,.023,.030,.005,-.015,.025,.0225)
$vsFy26Unit = @(
    @(0,1.10,1.18,1.24,1.29,1.33,1.46,1.12,.74,1.248,1.253),
    @(0,.982,1.010,1.040,1.070,1.095,1.155,.990,.830,1.057,1.065),
    @(0,1.050,1.080,1.120,1.152,1.184,1.277,1.055,.832,1.135,1.140)
)
$fiscal27NetPrice = @(1.015,1.015,1.010)
$inventoryStress = @(0,0,0,0,0,0,0,.010,.016,.004,0)
$factoryFlex = @(0,0,0,0,0,0,0,.060,.125,.030,0)
$creditAdd = @(0,0,0,0,0,0,0,.0030,.0080,.0015,0)
$netFundingStress = @(0,0,0,0,0,0,0,.0030,.0080,.0020,0)
$agOriginationWeight = .73
$originationResponseToMachineSales = .55
$leaseResponseToMachineSales = .55
$lendingPulses = @(0,-.058,-.026,0,0,0,0,-.038,-.075,.040,0)
$matureLoanGrowthCeiling = .038
$standardCouponABS = .045

$scenarios = [ordered]@{
    A = @{
        Name='Fleet Renewal'; Probability=.50; Size5=58; Size10=65; HasMoat=$true
        PPA=@(0,0,0,0,0,0,0,0,0,0,0); SAT=@(0,0,0,0,0,0,0,0,0,0,0); CF=@(0,0,0,0,0,0,0,0,0,0,0)
        AgPrice=@(0,0,0,0,0,0,0,0,0,0,0); Parts=@(0,0,0,0,0,0,0,0,0,0,0); Savings=@(0,0,0,0,0,0,0,0,0,0,0)
        Acres=@(0,5,18,35,55,75,100,86,75,116,120); Kits=@(0,1,4,7,10,13,17,14,12,20,21); KitPrice=.008
        GrowthSpend=@(0,0,.015,.030,.045,.065,.080,.080,.055,.085,.090); CFTech=@(0,.010,.018,.027,.037,.048,.058,.056,.052,.065,.068)
        CapexLift=@(0,0,0,0,0,0,0,0,0,0,0); CreditRisk=0
    }
    B = @{
        Name='Paid Precision'; Probability=.20; Size5=65; Size10=81; HasMoat=$true
        PPA=@(0,0,.022,.063,.112,.165,.190,.175,.148,.200,.205); SAT=@(0,0,.008,.016,.028,.041,.052,.051,.046,.067,.070); CF=@(0,0,0,.005,.009,.015,.021,.023,.020,.027,.030)
        AgPrice=@(0,0,.003,.009,.015,.022,.029,.027,.023,.035,.037); Parts=@(0,0,.010,.026,.045,.072,.095,.110,.120,.129,.134); Savings=@(0,0,0,0,0,0,0,0,0,0,0)
        Acres=@(0,5,34,72,122,181,230,200,174,252,258); Kits=@(0,1,10,19,31,45,59,52,45,67,69); KitPrice=.010
        GrowthSpend=@(0,0,.085,.160,.245,.335,.410,.400,.365,.450,.468); CFTech=@(0,.010,.027,.054,.090,.120,.161,.154,.145,.181,.190)
        CapexLift=@(0,0,.05,.11,.18,.25,.29,.22,.14,.27,.28); CreditRisk=0
    }
    C = @{
        Name='Open Ecosystems'; Probability=.15; Size5=54; Size10=56; HasMoat=$false
        PPA=@(0,0,-.014,-.035,-.062,-.092,-.110,-.128,-.142,-.143,-.143); SAT=@(0,0,-.004,-.010,-.020,-.030,-.038,-.043,-.047,-.048,-.048); CF=@(0,0,0,-.004,-.008,-.011,-.014,-.018,-.020,-.020,-.020)
        AgPrice=@(0,0,-.006,-.013,-.021,-.029,-.036,-.040,-.045,-.047,-.048); Parts=@(0,0,-.015,-.037,-.064,-.095,-.125,-.155,-.184,-.199,-.202); Savings=@(0,0,0,.008,.016,.027,.038,.047,.055,.057,.057)
        Acres=@(0,5,11,17,22,26,30,29,28,32,33); Kits=@(0,1,3,4,5,6,7,6,6,7,7); KitPrice=.007
        GrowthSpend=@(0,0,.025,.045,.057,.060,.059,.055,.040,.041,.042); CFTech=@(0,.010,.015,.021,.026,.032,.037,.035,.033,.039,.040)
        CapexLift=@(0,0,0,-.025,-.050,-.075,-.092,-.105,-.110,-.100,-.105); CreditRisk=.0005
    }
    D = @{
        Name='Infrastructure Buildout'; Probability=.10; Size5=64; Size10=77; HasMoat=$true
        PPA=@(0,0,0,0,0,0,0,0,0,0,0); SAT=@(0,0,0,.006,.012,.016,.020,.020,.019,.025,.026); CF=@(0,0,.065,.135,.210,.270,.325,.319,.309,.357,.365)
        AgPrice=@(0,0,0,0,0,0,0,0,0,0,0); Parts=@(0,0,0,0,0,0,0,0,0,0,0); Savings=@(0,0,0,0,0,0,0,0,0,0,0)
        Acres=@(0,5,18,35,55,75,100,86,75,116,120); Kits=@(0,1,4,7,10,13,17,14,12,20,21); KitPrice=.008
        GrowthSpend=@(0,0,.050,.090,.125,.160,.190,.180,.160,.202,.208); CFTech=@(0,.010,.045,.082,.130,.183,.225,.210,.196,.275,.282)
        CapexLift=@(0,0,.075,.135,.190,.235,.270,.230,.155,.265,.275); CreditRisk=.0002
    }
    E = @{
        Name='Longer Fleet Life'; Probability=.04; Size5=49; Size10=52; HasMoat=$true
        PPA=@(0,0,-.035,-.087,-.140,-.184,-.211,-.224,-.239,-.247,-.248); SAT=@(0,0,-.010,-.028,-.043,-.054,-.066,-.074,-.082,-.088,-.089); CF=@(0,0,-.006,-.014,-.025,-.030,-.035,-.042,-.047,-.050,-.051)
        AgPrice=@(0,0,-.003,-.009,-.015,-.021,-.025,-.027,-.030,-.031,-.031); Parts=@(0,0,.025,.052,.078,.098,.114,.125,.139,.148,.150); Savings=@(0,0,.004,.017,.035,.056,.075,.093,.112,.122,.122)
        Acres=@(0,5,15,29,44,58,73,64,58,78,79); Kits=@(0,1,7,13,20,26,31,27,24,34,35); KitPrice=.008
        GrowthSpend=@(0,0,.020,.030,.038,.046,.045,.040,.032,.037,.038); CFTech=@(0,.010,.018,.025,.032,.038,.044,.042,.039,.049,.051)
        CapexLift=@(0,0,-.035,-.080,-.115,-.145,-.175,-.190,-.200,-.170,-.175); CreditRisk=.0008
    }
}

$pastFinancials = @(
    @{ Year=2023; Equity=21.789; Debt=(17.939+6.995+38.477); ABS=6.995; Excess=2.824; ABSRate=.047 },
    @{ Year=2024; Equity=22.843; Debt=(13.533+8.431+43.229); ABS=8.431; Excess=2.740; ABSRate=.050; Pretax=9.206; Interest=3.348; PensionBenefit=.333; CorporateInterest=.492; Tax=2.094; CashTax=2.518 },
    @{ Year=2025; Equity=25.956; Debt=63.936; ABS=6.596; Excess=3.557; ABSRate=.048; Pretax=6.257; Interest=3.170; PensionBenefit=.422; CorporateInterest=.420; Tax=1.259; CashTax=1.647 },
    @{ Year=2026; Equity=28.255; Debt=61.217; ABS=5.503; Excess=2.333; ABSRate=.045; Pretax=6.397; Interest=2.849; PensionBenefit=.506; CorporateInterest=.409; Tax=1.584; CashTax=2.134 }
)
$distress = @{
    Probability=.01; Time=2; Names=@('Pledged receivables','Other finance receivables','Trade receivables','Lease fleet','Inventory','PP&E','Other receivables','Other assets')
    Book=@(5.668,43.573,7.149,7.517,7.566,8.162,2.927,3.157)
    Recovery=@(.90,.78,.73,.58,.52,.50,.55,.20)
    CashInvestments=8.535; RestrictedCollateral=.153; AdministrativeCosts=2.25; ClaimsOnReportedOtherLiabilities=15.695
    TransferCashFlow=@(.40,1.15,1.65); SteadyIndustrialCash=1.80; BuyerG=.010
    FSDealerReceivables=5.508; FSOperatingClaims=3.332; RetainedIndustrialClaims=1.450
    SaleCosts=2.25; IndustrialCash=5.333; FinanceCash=3.202
}

function New-OpeningBalance {
    @{
        Plant=$openPlantAndAmortizingAssets; Loans=$financeAssetOpen; LeaseBook=$leaseBookOpen
        Cash=($minimumEquipmentCash + $financialCashAndSecurities); AR=$openIndustrialAR
        Inventory=($openInventory + $earlyInventoryFromCash); Dealer=$dealerFinanceOpen
        OtherReceivables=$openOtherReceivables; AP=$openTradeAP; Accrued=$openOtherAccruals
        OtherLongAssets=($openGoodwill + $openOtherNoncurrentAssets); Pension=$openPensionAssets
        PensionLiability=$openPensionAndOtherLiabilities; DeferredTax=$openDeferredTaxAsset
        DeferredTaxLiability=$openDeferredTaxLiability; ABS=$matchDebt; Debt=$capitalDebt
        Equity=($latestEquity - $excessAssets); Rate=$openingRate; ABSRate=$openingABSRate
    }
}

function Get-BalanceTotals($b) {
    $assets = $b.Plant + $b.Loans + $b.LeaseBook + $b.Cash + $b.AR + $b.Inventory + $b.Dealer + $b.OtherReceivables + $b.OtherLongAssets + $b.Pension + $b.DeferredTax
    $operatingLiabilities = $b.ABS + $b.AP + $b.Accrued + $b.PensionLiability + $b.DeferredTaxLiability
    $wc = $b.Cash + $b.AR + $b.Inventory + $b.Dealer + $b.OtherReceivables - $b.AP - $b.Accrued
    @{ Assets=$assets; OpLiabilities=$operatingLiabilities; WorkingCapital=$wc; IC=($assets - $operatingLiabilities); Check=($assets - $operatingLiabilities - $b.Debt - $b.Equity) }
}

function Get-Products($scenario, [int]$period, [double[]]$fleetOpen, [double[]]$reference) {
    $result = @()
    for ($j=0; $j -lt 3; $j++) {
        $name = $segmentNames[$j]
        $u = $vsFy26Unit[$j][$period] * (1 + $scenario[$name][$period])
        $price = $fiscal27NetPrice[$j]
        for ($i=2; $i -le $period; $i++) { $price *= 1 + $nominalRealization[$i] }
        if ($j -lt 2) { $price *= 1 + $scenario.AgPrice[$period] * @(1,.40)[$j] }
        $fleetRate = @(.12,.13,.15)[$j]
        $fleet = (1 - $fleetRate) * $fleetOpen[$j] + $fleetRate * $u
        $partsMultiplier = 1 + .010 * ($period - 1) + $scenario.Parts[$period] * @(1,.45,.15)[$j]
        $parts = $baseSales[$j] * $basePartsShare[$j] * $fleet * $partsMultiplier
        $machines = $baseSales[$j] * (1 - $basePartsShare[$j]) * $u
        $plainSales = ($machines + $parts) * $price
        $digital = switch ($j) {
            0 { $scenario.Acres[$period] * $paidPerAcre / 1000 + $scenario.Kits[$period] * $scenario.KitPrice }
            1 { $scenario.Kits[$period] * .0019 }
            2 { $scenario.CFTech[$period] }
        }
        $netSales = $plainSales + $digital
        $otherRevenue = $otherOperatingRevenueRatio[$j] * $netSales
        $revenue = $netSales + $otherRevenue
        $ratio = if ($reference[$j] -gt 0) { $netSales / $reference[$j] } else { 1.0 }
        $t = $period - 1
        $fixedPlant = $baseFixedPlant[$j] * [math]::Pow(1.024,$t) * (1 + .32 * [math]::Max(0.0,$u - @([double]1.10,[double].982,[double]1.05)[$j]))
        $fixedPlant *= 1 - $scenario.Savings[$period] - $factoryFlex[$period]
        $rnd = $baseRnD[$j] * (.6 * [math]::Pow(1.025,$t) + .4 * $ratio) + $scenario.GrowthSpend[$period] * @(.62,.15,.23)[$j]
        $sg = $baseSelling[$j] * (.5 * [math]::Pow(1.022,$t) + .5 * $ratio) * (1 - .55*$scenario.Savings[$period])
        $warranty = $baseWarrantyRate[$j] * $netSales
        $tariff = $baseTariffs[$j] * (.72 + .28 * $ratio)
        $digitalCost = .46 * $digital
        $absorptionCost = $netSales * $inventoryStress[$period] * @(1.12,.74,1.0)[$j]
        $unitCostFactor = [math]::Pow(1.020,$t)
        $result += [pscustomobject]@{
            Name=$name; Units=$u; Price=$price; Fleet=$fleet; MachineSales=$machines*$price
            PartsSales=$parts*$price; Digital=$digital; NetSales=$netSales; Revenue=$revenue
            RnD=$rnd; SG=$sg; Warranty=$warranty; Tariff=$tariff; FixedPlant=$fixedPlant
            DigitalCost=$digitalCost; Absorption=$absorptionCost
            VarDriver=($machines+$parts)*$unitCostFactor
            Capex=($basePlantCapex[$j]*(.46*[math]::Pow(1.024,$t)+.54*$ratio)*(1-1.35*$factoryFlex[$period]) + $scenario.CapexLift[$period]*@(.40,.18,.42)[$j])
            DA=$baseIndustrialDA[$j]*(.62*[math]::Pow(1.025,$t)+.38*$ratio)
            EBIT=0; VariableCost=0
        }
    }
    return $result
}

$guide = @(Get-Products $scenarios.A 1 @(1,1,1) @(0,0,0))
$referenceSales = @($guide | ForEach-Object NetSales)
$variableRates = @()
for ($j=0; $j -lt 3; $j++) {
    $s = $guide[$j]
    $fixed = $s.FixedPlant + $s.RnD + $s.SG + $s.Warranty + $s.Tariff + $s.DigitalCost
    $variableRates += ($s.Revenue - $s.NetSales*$fy27MarginTarget[$j] - $fixed) / $s.VarDriver
}

function Complete-Products([object[]]$items) {
    for ($j=0; $j -lt 3; $j++) {
        $s = $items[$j]
        $s.VariableCost = $s.VarDriver * $variableRates[$j]
        $s.EBIT = $s.Revenue - $s.VariableCost - $s.FixedPlant - $s.RnD - $s.SG - $s.Warranty - $s.Tariff - $s.DigitalCost - $s.Absorption
    }
    return $items
}

function Convert-FirstPeriod([object[]]$current, [object[]]$next) {
    $startPart = ($valuationDate - $lastBalanceDate).Days / $volumeDaysQuarter
    $endPart = ($valuationDate.AddYears(1) - $nextFiscalStart).Days / $volumeDaysQuarter
    for ($j=0; $j -lt 3; $j++) {
        $s = $current[$j]
        $n = $next[$j]
        $weight = $q1Weights[$j]
        foreach ($name in @('MachineSales','PartsSales','Digital','NetSales','Revenue','Warranty','Tariff','DigitalCost','VariableCost','Absorption')) {
            $s.$name = $s.$name*(1-$weight*$startPart) + $n.$name*$weight*$endPart
        }
        foreach ($name in @('RnD','SG','FixedPlant','Capex','DA')) {
            $s.$name = $s.$name*(1-$q1FixedExpenseShare*$startPart) + $n.$name*$q1FixedExpenseShare*$endPart
        }
        $s.EBIT = $s.Revenue - $s.VariableCost - $s.FixedPlant - $s.RnD - $s.SG - $s.Warranty - $s.Tariff - $s.DigitalCost - $s.Absorption
    }
    return $current
}

function Invoke-Path($id, $scenario, [double]$discount, [switch]$NoBorrow, $peak = $null) {
    $b = New-OpeningBalance
    $initial = Get-BalanceTotals $b
    if ([math]::Abs($initial.Check) -gt 1e-8) { throw 'Opening trial balance failed.' }
    $fleet = @(1,1,1)
    $prevRevenue = $reportedBaseRevenue
    $rows = @()
    $segments = @()
    for ($p=1; $p -le 10; $p++) {
        $old = $b.Clone()
        $o = Get-BalanceTotals $old
        $items = @(Complete-Products @(Get-Products $scenario $p $fleet $referenceSales))
        $fleet = @($items | ForEach-Object Fleet)
        $fiscalEquipment = ($items | Measure-Object NetSales -Sum).Sum
        $fiscalAg = $items[0].NetSales + $items[1].NetSales
        $fiscalCF = $items[2].NetSales
        $lendingPulse = $lendingPulses[$p]
        if ($p -eq 1) {
            $next = @(Complete-Products @(Get-Products $scenario 2 $fleet $referenceSales))
            $stubIn = $q1Weights[3]*($valuationDate-$lastBalanceDate).Days/$volumeDaysQuarter
            $stubOut = $q1Weights[3]*($valuationDate.AddYears(1)-$nextFiscalStart).Days/$volumeDaysQuarter
            $fiscalAg = $fiscalAg*(1-$stubIn) + ($next[0].NetSales+$next[1].NetSales)*$stubOut
            $fiscalCF = $fiscalCF*(1-$stubIn) + $next[2].NetSales*$stubOut
            $fiscalEquipment = $fiscalAg+$fiscalCF
            $lendingPulse = $lendingPulses[1]*(1-$stubIn) + $lendingPulses[2]*$stubOut
            $items = @(Convert-FirstPeriod $items $next)
        }
        $eqSales = ($items | Measure-Object NetSales -Sum).Sum
        $eqRevenue = ($items | Measure-Object Revenue -Sum).Sum
        $eqEbit = ($items | Measure-Object EBIT -Sum).Sum
        $baselineEq = ($baseSales | Measure-Object -Sum).Sum
        $scale = $eqSales / $baselineEq
        $weightedSales = $agOriginationWeight*$fiscalAg/($baseSales[0]+$baseSales[1]) + (1-$agOriginationWeight)*$fiscalCF/$baseSales[2]
        $originationScale = 1 + $originationResponseToMachineSales*($weightedSales-1)
        $loanAdds = $retailOriginations*$originationScale*(1+$lendingPulse)
        $grossRunoff = $loanTurnover*$old.Loans
        if ($p -eq 10) {
            $loanAdds = [math]::Min($loanAdds,$grossRunoff+$matureLoanGrowthCeiling*$old.Loans)
        }
        $b.Loans = $old.Loans + $loanAdds - $grossRunoff
        $leaseScale = 1 + $leaseResponseToMachineSales*($fiscalEquipment/$baselineEq-1)
        $b.LeaseBook = (1-$leaseRunoff)*$old.LeaseBook + $leaseRunoff*$leaseBookOpen*$leaseScale*(1+$lendingPulse)
        $b.Dealer = $dealerFinanceOpen * (.20 + .80*$scale) * @(0,1.025,1.02,1,1,1,1.035,.96,.87,.97,1)[$p]
        $b.ABS = $matchDebt / $financeAssetOpen * $b.Loans
        $avgLoans = ($old.Loans+$b.Loans)/2
        $avgLeases = ($old.LeaseBook+$b.LeaseBook)/2
        $avgDealer = ($old.Dealer+$b.Dealer)/2
        $fsRevenue = ($retailYield + @(0,.0005,.0007,.0005,.0003,0,0,-.001,-.002,-.0005,0)[$p])*$avgLoans + $dealerYield*$avgDealer + $leaseRentYield*$avgLeases + $baseFeeIncome*$scale
        $creditCost = ($baseNetCreditCost + $creditAdd[$p] + $scenario.CreditRisk)*$avgLoans
        # In a normalized portfolio roll the credit provision proxies for net charge-offs.
        $loanCollections = $grossRunoff-$creditCost
        $leaseDA = $leaseDepRate*$avgLeases
        $leaseResidualCost = @(0,.010,.012,.010,.010,.010,.020,.065,.175,.055,.012)[$p]*$scale
        $fsCost = $financeAdminFixed*[math]::Pow(1.024,$p-1) + $financeAdminVariable*$avgLoans + $creditCost + $leaseDA + $leaseResidualCost + $baseOtherFSOperating*$scale
        $absInterest = $old.ABS*$old.ABSRate
        $fsOperating = $fsRevenue - $fsCost - $absInterest
        $hq = $baseHQ*(.6*[math]::Pow(1.025,$p-1)+.4*$scale)
        $revenue = $eqRevenue + $fsRevenue
        $ebit = $eqEbit + $fsOperating - $hq
        $margin = $ebit / $revenue
        $interest = $old.Debt*$old.Rate
        $b.AR = 0.0
        $b.Inventory = 0.0
        $b.AP = 0.0
        for ($j=0; $j -lt 3; $j++) {
            $relativeSales = $items[$j].NetSales/$baseSales[$j]
            $b.AR += $tradeARRatio*$baselineEq*$industrialWCWeights.AR[$j]*$relativeSales
            $b.Inventory += $inventoryRatios[$p]*$baselineEq*$industrialWCWeights.Inventory[$j]*$relativeSales
            $b.AP += $tradeAPRatio*$baselineEq*$industrialWCWeights.AP[$j]*$relativeSales
        }
        $b.OtherReceivables = $openOtherReceivables*(1+$otherReceivableVariableShare*($revenue/$reportedBaseRevenue-1))
        $b.Accrued = $openOtherAccruals*(1+$otherAccrualVariableShare*($revenue/$reportedBaseRevenue-1))
        $b.Cash = ($minimumEquipmentCash+$financialCashAndSecurities)*(1+$opexLiquidityScale*($revenue/$reportedBaseRevenue-1))
        $plantCapex = ($items | Measure-Object Capex -Sum).Sum
        if ($p -eq 1) { $plantCapex += .020 }
        $industrialDA = ($items | Measure-Object DA -Sum).Sum
        $capex = $plantCapex + $b.LeaseBook - $old.LeaseBook + $leaseDA
        $da = $industrialDA + $leaseDA
        $b.Plant = $old.Plant + $plantCapex - $industrialDA
        if ($p -eq 10 -and $null -eq $peak) {
            # P10 is the first year at the mature spend ratio. Faster P10 loan runoff/catch-up
            # still flows through actual working capital and other net investment.
            $planningReturn = if ($id -eq 'E') { $fleetLifeReturn } elseif ($scenario.HasMoat) { $moatReturn } else { $r }
            $marginalMatch = if ($id -eq 'E') { $fleetLifeTerminalABSShare } else { $b.ABS/$b.Loans }
            $matureCapital = $g/$planningReturn*$ebit*(1-$bookTaxRate)
            $matureWC = (Get-BalanceTotals $b).WorkingCapital*$g/(1+$g)
            $matureLoans = $b.Loans*$g*(1-$marginalMatch)/(1+$g)
            $capex = $da+$matureCapital-$matureWC-$matureLoans
            $plantCapex = $capex-($b.LeaseBook-$old.LeaseBook+$leaseDA)
            $b.Plant = $old.Plant+$plantCapex-$industrialDA
            $maturePlantScale = $plantCapex/($items | Measure-Object Capex -Sum).Sum
            for ($j=0; $j -lt 3; $j++) { $items[$j].Capex *= $maturePlantScale }
        }
        if ($null -ne $peak -and $p -ge $peak.Period) {
            $ebit = $peak.Margin*$revenue
            $margin = $peak.Margin
            $capex = $peak.Capex/$peak.Revenue*$revenue
            $da = $peak.DA/$peak.Revenue*$revenue
            $workingCapitalTarget = $peak.WorkingCapital/$peak.Revenue*$revenue
            $bal = Get-BalanceTotals $b
            $b.Inventory += $workingCapitalTarget - $bal.WorkingCapital
            $b.Plant = $old.Plant + $capex - $da - ($b.LeaseBook - $old.LeaseBook)
        }
        $pretax = $ebit - $interest
        $bookTax = [math]::Max(0.0,$pretax)*$bookTaxRate
        $cashTax = [math]::Max(0.0,[math]::Max(0.0,$pretax)*$cashTaxRates[$p] - $creditUse[$p])
        $taxInvestment = $cashTax - $bookTax
        $b.DeferredTax = $old.DeferredTax + $taxInvestment
        $pensionInvestment = if ($p -eq 1) { $fiscal27PensionCash - $fiscal27PensionService } else { 0 }
        $b.Pension = $old.Pension + $pensionInvestment
        $netIncome = $pretax - $bookTax - $minorityIncome
        $preClose = Get-BalanceTotals $b
        $wcInvestment = $preClose.WorkingCapital - $o.WorkingCapital
        $netLoanInvestment = ($b.Loans - $old.Loans) - ($b.ABS - $old.ABS)
        $otherInvestment = $netLoanInvestment + $taxInvestment + $pensionInvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = if ($NoBorrow) { 0.0 } else { $L*$netInvestment }
        $b.Debt = $old.Debt + $netBorrowing
        $ownerCF = $netIncome - $netInvestment + $netBorrowing
        $b.Equity = $old.Equity + $netIncome - $ownerCF
        $b.Rate = (1-$refinanceShare)*$old.Rate + $refinanceShare*($regularNewCoupon+$netFundingStress[$p]+$scenario.CreditRisk*.75)
        $b.ABSRate = $standardCouponABS + .75*$netFundingStress[$p]
        $totals = Get-BalanceTotals $b
        if ([math]::Abs($totals.Check) -gt 1e-7) { throw "Balance failed in $id period ${p}: $($totals.Check)" }
        if ([math]::Abs($totals.IC-$o.IC-$netInvestment) -gt 1e-7) { throw "Cash-to-capital failed in $id period $p." }
        $rows += [pscustomobject]@{
            ID=$id; Period=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            PPA=$items[0].Revenue; SAT=$items[1].Revenue; CF=$items[2].Revenue; FS=$fsRevenue
            PpaProfit=$items[0].EBIT; SatProfit=$items[1].EBIT; CfProfit=$items[2].EBIT; FsOp=$fsOperating; HQ=$hq
            EquipmentSales=$eqSales; EquipmentMargin=$eqEbit/$eqSales; Revenue=$revenue; Growth=$revenue/$prevRevenue-1
            EBIT=$ebit; Margin=$margin; FinancingInterest=$interest; ABSInterest=$absInterest
            BookTax=$bookTax; CashTax=$cashTax; MinorityIncome=$minorityIncome; NetIncome=$netIncome
            Capex=$capex; DA=$da; WCInvestment=$wcInvestment; NetLoanInvestment=$netLoanInvestment
            TaxInvestment=$taxInvestment; PensionInvestment=$pensionInvestment; Other=$otherInvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCF=$ownerCF
            PV=$ownerCF/[math]::Pow(1+$discount,$p); WorkingCapital=$totals.WorkingCapital
            Assets=$totals.Assets; OpLiabilities=$totals.OpLiabilities; IC=$totals.IC; Debt=$b.Debt; Equity=$b.Equity; BalanceCheck=$totals.Check
            RnD=($items | Measure-Object RnD -Sum).Sum; IncludedSBC=$sbcShareOfRevenue*$revenue
            Plant=$b.Plant; Loans=$b.Loans; ABS=$b.ABS; LeaseBook=$b.LeaseBook; Inventory=$b.Inventory
            Cash=$b.Cash; AR=$b.AR; DealerReceivables=$b.Dealer; OtherReceivables=$b.OtherReceivables
            AP=$b.AP; Accrued=$b.Accrued; OtherLongAssets=$b.OtherLongAssets; Pension=$b.Pension
            PensionLiability=$b.PensionLiability; DTA=$b.DeferredTax; DTL=$b.DeferredTaxLiability
            FSLoanAdds=$loanAdds; FSLoanCollections=$loanCollections; FSCreditCost=$creditCost; FSLeaseDA=$leaseDA; FundingRate=$old.Rate
        }
        foreach ($j in 0..2) {
            $item = $items[$j]
            $segments += [pscustomobject]@{
                ID=$id; Period=$p; Segment=$item.Name; Units=$item.Units; Price=$item.Price
                Fleet=$item.Fleet; Equipment=$item.MachineSales; Parts=$item.PartsSales; PaidTech=$item.Digital
                Revenue=$item.Revenue; NetSales=$item.NetSales; VariableCost=$item.VariableCost
                FixedPlant=$item.FixedPlant; Tariffs=$item.Tariff; Warranty=$item.Warranty
                RnD=$item.RnD; Selling=$item.SG; DigitalCost=$item.DigitalCost; CycleCost=$item.Absorption
                OperatingProfit=$item.EBIT; Capex=$item.Capex; DA=$item.DA
                Receivables=$tradeARRatio*$baselineEq*$industrialWCWeights.AR[$j]*$item.NetSales/$baseSales[$j]
                Inventory=$inventoryRatios[$p]*$baselineEq*$industrialWCWeights.Inventory[$j]*$item.NetSales/$baseSales[$j]
                TradePayables=$tradeAPRatio*$baselineEq*$industrialWCWeights.AP[$j]*$item.NetSales/$baseSales[$j]
            }
        }
        $prevRevenue = $revenue
    }
    $last = $rows[-1]
    $return = if ($id -eq 'E') { $fleetLifeReturn } elseif ($scenario.HasMoat) { $moatReturn } else { $discount }
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalInterest = $b.Debt*$b.Rate
    $terminalNOPAT = $terminalEBIT*(1-$bookTaxRate)
    $terminalNI = ($terminalEBIT-$terminalInterest)*(1-$bookTaxRate) - $minorityIncome*(1+$g)
    $terminalInvestment = $g/$return*$terminalNOPAT
    $terminalBorrowing = if ($NoBorrow) { 0.0 } else { $L*$terminalInvestment }
    $terminalDA = $last.DA*(1+$g)
    $terminalWC = $last.WorkingCapital*$g
    $terminalABSShare = if ($id -eq 'E') { $fleetLifeTerminalABSShare } else { $last.ABS/$last.Loans }
    $terminalOther = $last.Loans*$g*(1-$terminalABSShare)
    $terminalCapex = $terminalInvestment - $terminalWC - $terminalOther + $terminalDA
    if ($null -ne $peak) {
        $terminalCapex = $last.Capex*(1+$g)
        $terminalOther = $terminalInvestment - $terminalCapex + $terminalDA - $terminalWC
    }
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrowing
    $pvTV = $terminalOwner / ($discount-$g) / [math]::Pow(1+$discount,10)
    $pvForecast = ($rows | Measure-Object PV -Sum).Sum
    [pscustomobject]@{
        ID=$id; Rows=$rows; Segments=$segments; Initial=$initial
        R=$return; ReinvestmentRate=$g/$return; TerminalRevenue=$terminalRevenue
        TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest
        TerminalNOPAT=$terminalNOPAT; TerminalIncome=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalBorrowing=$terminalBorrowing; TerminalOwnerCF=$terminalOwner
        PVProjection=$pvForecast; PVTerminal=$pvTV; PerShare=($pvForecast+$pvTV+$excessAssets)/$shares
        SizeGap5=$rows[4].Revenue/$scenario.Size5-1; SizeGap10=$rows[9].Revenue/$scenario.Size10-1
        Peak=($rows | Sort-Object -Property @{Expression='Margin';Descending=$true},'Period' | Select-Object -First 1)
    }
}

function Get-Recovery($discount) {
    $d = $distress
    $recoveries = for ($i=0; $i -lt $d.Book.Count; $i++) {
        [pscustomobject]@{ Asset=$d.Names[$i]; Book=$d.Book[$i]; Haircut=(1-$d.Recovery[$i]); Recovered=$d.Book[$i]*$d.Recovery[$i] }
    }
    $gross = ($recoveries | Measure-Object Recovered -Sum).Sum + $d.CashInvestments + $d.RestrictedCollateral
    $nonSecuredDebt = $totalDebt - $matchDebt
    $securedRecovery = [math]::Min($matchDebt,$recoveries[0].Recovered+$d.RestrictedCollateral)
    $liquidation = $gross-$securedRecovery-$nonSecuredDebt-$d.ClaimsOnReportedOtherLiabilities-$d.AdministrativeCosts
    $industrialSale = 0.0
    for($i=0;$i -lt $d.TransferCashFlow.Count;$i++) {
        $industrialSale += $d.TransferCashFlow[$i]/[math]::Pow(1+$discount,$i+1)
    }
    $industrialSale += $d.SteadyIndustrialCash/($discount-$d.BuyerG)/[math]::Pow(1+$discount,$d.TransferCashFlow.Count)
    $financeRecovery = $recoveries[0].Recovered + $d.RestrictedCollateral + $recoveries[1].Recovered + $d.FSDealerReceivables*$d.Recovery[2] + $recoveries[3].Recovered + $d.FinanceCash
    $transfer = $industrialSale + $financeRecovery + $d.IndustrialCash - $nonSecuredDebt - $securedRecovery - $d.FSOperatingClaims - $d.RetainedIndustrialClaims - $d.SaleCosts
    $unfloored = [math]::Max($liquidation,$transfer)
    [pscustomobject]@{
        ID='F'; Recovered=$recoveries; Gross=$gross; PledgedPriority=$securedRecovery; Liquidation=$liquidation
        IndustrialSale=$industrialSale; FinanceRecovery=$financeRecovery; Transfer=$transfer
        Unfloored=$unfloored; UnflooredPV=$unfloored/[math]::Pow(1+$discount,$d.Time)
        PerShare=[math]::Max(0.0,$unfloored)/[math]::Pow(1+$discount,$d.Time)/$shares
    }
}

$base = [ordered]@{}
$sensitivity = @()
$outcomeValues = @()
foreach ($id in $scenarios.Keys) {
    $s = $scenarios[$id]
    $v = Invoke-Path $id $s $r
    if ([math]::Abs($v.SizeGap5) -gt .25 -or [math]::Abs($v.SizeGap10) -gt .25) { throw "Size gap greater than 25% in $id." }
    $base[$id] = $v
    $outcomeValues += [pscustomobject]@{ ID=$id; Name=$s.Name; Probability=$s.Probability; PerShare=$v.PerShare }
    $sensitivity += [pscustomobject]@{
        ID=$id; Minus100bp=(Invoke-Path $id $s ($r-.01)).PerShare; Plus100bp=(Invoke-Path $id $s ($r+.01)).PerShare
        NoNewBorrowing=(Invoke-Path $id $s $r -NoBorrow).PerShare
        PeakRatios=(Invoke-Path $id $s $r -peak $v.Peak).PerShare; PeakPeriod=$v.Peak.Period
    }
}
$recovery = Get-Recovery $r
$outcomeValues += [pscustomobject]@{ ID='F'; Name='Funding Restructuring'; Probability=$distress.Probability; PerShare=$recovery.PerShare }
$sensitivity += [pscustomobject]@{
    ID='F'; Minus100bp=(Get-Recovery ($r-.01)).PerShare; Plus100bp=(Get-Recovery ($r+.01)).PerShare
    NoNewBorrowing=$recovery.PerShare; PeakRatios=$recovery.PerShare; PeakPeriod=$null
}

$annualRows = @($base.Values | ForEach-Object Rows)
$segmentRows = @($base.Values | ForEach-Object Segments)
$pastReturnRows = for($i=1;$i -lt $pastFinancials.Count;$i++) {
    $curr = $pastFinancials[$i]
    $prior = $pastFinancials[$i-1]
    $oldIC = $prior.Equity+$prior.Debt-$prior.ABS-$prior.Excess
    $newIC = $curr.Equity+$curr.Debt-$curr.ABS-$curr.Excess
    $pastABSInterest = ($prior.ABS*$prior.ABSRate+$curr.ABS*$curr.ABSRate)/2
    $ebit = $curr.Pretax+$curr.Interest-$pastABSInterest-$curr.PensionBenefit-$curr.CorporateInterest
    [pscustomobject]@{
        FY=$curr.Year; AvgCapital=($oldIC+$newIC)/2; NormalNOPAT=$ebit*(1-$bookTaxRate)
        ROC=$ebit*(1-$bookTaxRate)/(($oldIC+$newIC)/2)
        EffectiveTax=$curr.Tax/$curr.Pretax; CashTax=$curr.CashTax/$curr.Pretax
    }
}

if (-not $NoFiles) {
    $annualRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -Encoding UTF8 -NoTypeInformation
    $segmentRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv') -Encoding UTF8 -NoTypeInformation
    $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -Encoding UTF8 -NoTypeInformation
    $outcomeValues | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv') -Encoding UTF8 -NoTypeInformation
    $base.Values | Select-Object ID,R,ReinvestmentRate,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalNOPAT,TerminalIncome,TerminalInvestment,TerminalWC,TerminalOther,TerminalCapex,TerminalDA,TerminalBorrowing,TerminalOwnerCF,PVProjection,PVTerminal,PerShare,SizeGap5,SizeGap10 | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -Encoding UTF8 -NoTypeInformation
    $pastReturnRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-historical.csv') -Encoding UTF8 -NoTypeInformation
    $recovery | Select-Object ID,Gross,PledgedPriority,Liquidation,IndustrialSale,FinanceRecovery,Transfer,Unfloored,UnflooredPV,PerShare | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-recovery.csv') -Encoding UTF8 -NoTypeInformation
    $recovery.Recovered | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-collateral.csv') -Encoding UTF8 -NoTypeInformation
}
[pscustomobject]@{
    R=$r; Treasury=$treasury; ERP=$erp; G=$g; Shares=$shares; L=$L; Excess=$excessAssets
    LatestIC=$latestInvested; OpeningIC=(New-OpeningBalance | ForEach-Object { (Get-BalanceTotals $_).IC })
    FirstStubDays=($valuationDate-$lastBalanceDate).Days; NextStubDays=($valuationDate.AddYears(1)-$nextFiscalStart).Days
    BaseVariablePPA=$variableRates[0]; BaseVariableSAT=$variableRates[1]; BaseVariableCF=$variableRates[2]
    Probability=($outcomeValues | Measure-Object Probability -Sum).Sum
    WeightedShare=(($outcomeValues | ForEach-Object { $_.Probability*$_.PerShare }) | Measure-Object -Sum).Sum
} | Format-List
$pastReturnRows | Format-Table -AutoSize
$base.Values | Select-Object ID, R, ReinvestmentRate, TerminalRevenue, TerminalEBIT, TerminalInterest, TerminalNOPAT, TerminalIncome, TerminalInvestment, TerminalWC, TerminalOther, TerminalCapex, TerminalDA, TerminalBorrowing, TerminalOwnerCF, PVProjection, PVTerminal, PerShare, SizeGap5, SizeGap10 | Format-Table -AutoSize
$recovery | Select-Object ID,Gross,Liquidation,IndustrialSale,FinanceRecovery,Transfer,Unfloored,UnflooredPV,PerShare | Format-List
$recovery.Recovered | Format-Table -AutoSize
$outcomeValues | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
