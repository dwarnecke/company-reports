param(
    [switch]$Rank,
    [switch]$Initial,
    [string]$Assumption,
    [decimal]$InputValue,
    [switch]$Quiet
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions and shares in millions. Decimal rates.
[decimal]$treasury = 0.0508
[decimal]$erp = 0.0462
[decimal]$r = $treasury + $erp
[decimal]$shares = 406.316147
[decimal]$cash = 1333
[decimal]$investments = 200
[decimal]$restricted = 2
[decimal]$minimumCash = 450
[decimal]$unavailableCash = 80
[decimal]$dividend = 0.53
[decimal]$septemberShares = 407.487227
[decimal]$recentRepurchasePrice = 74.77
[decimal]$q4postTaxEarnings = 445
[decimal]$q4historicalSeasonalRelease = 135
[decimal]$q4DepreciationAmortization = 120
[decimal]$q4AcquiredAmortization = 28
[decimal]$q4CapitalExpenditure = 185
[decimal]$q4cashGeneration = $q4postTaxEarnings + $q4historicalSeasonalRelease + $q4DepreciationAmortization - $q4CapitalExpenditure
[decimal]$remainingQ4 = 27 / [decimal]92
[decimal]$includedFY27 = 1 - [decimal]'0.24' * $remainingQ4
[decimal]$debtAtBook = 9049 + 6
[decimal]$faceAdjustment = 101
[decimal]$startingDebt = $debtAtBook + $faceAdjustment
[decimal]$arOpening = 1692
[decimal]$inventoryOpening = 2536
[decimal]$apOpening = 419
[decimal]$otherWorkingOpening = 532 - 899 - 300 - (113 - 50 - 1)
[decimal]$fixedAssetsOpening = 3782
[decimal]$intangiblesOpening = 2888 + 850
[decimal]$stableNoncurrent = (269-238) + (398-212) + (608-104-201-295)
[decimal]$latestOperatingWC = $minimumCash + $arOpening + $inventoryOpening - $apOpening + $otherWorkingOpening
[decimal]$latestInvested = $latestOperatingWC + $fixedAssetsOpening + $intangiblesOpening + $stableNoncurrent
[decimal]$leverage = $debtAtBook / $latestInvested
[decimal]$operatingWCAtValuation = $latestOperatingWC-$q4historicalSeasonalRelease*(1-$remainingQ4)
[decimal]$fixedAssetsAtValuation = $fixedAssetsOpening+($q4CapitalExpenditure-$q4DepreciationAmortization+$q4AcquiredAmortization)*(1-$remainingQ4)
[decimal]$intangiblesAtValuation = $intangiblesOpening-$q4AcquiredAmortization*(1-$remainingQ4)
[decimal]$capitalAtValuation = $operatingWCAtValuation+$fixedAssetsAtValuation+$intangiblesAtValuation+$stableNoncurrent
[decimal]$buyback = ($septemberShares-$shares)*$recentRepurchasePrice
[decimal]$dividendCash = $shares*$dividend
[decimal]$stubCash = $q4cashGeneration*(1-$remainingQ4)
[decimal]$excess = $cash+$investments-$restricted-$minimumCash-$unavailableCash+$stubCash-$dividendCash-$buyback

# Five U.S. pet categories, U.S. farm, five international pet categories, international farm and other.
# Pet category order: parasite, derm, OA, diagnostics, other. Estimates calibrated to reported geographic/species totals.
[decimal[]]$FY26 = 1270,1000,207,280,940,955,620,540,336,225,818,1971,108
[decimal[]]$FY26Q4 = 280,197,45,62,224,242,141,136,86,56,217,436,27
[decimal[]]$FY27Volume = -.030,-.045,-.070,.070,.010,.030,.080,-.045,.110,.090,.033,.036,.015
[decimal[]]$FY27Price = -.015,-.020,0,.020,.012,.024,.024,-.012,.025,.024,.018,.023,.018
[decimal[]]$normalVolume = .025,.014,.018,.053,.018,.022,.055,.035,.050,.065,.027,.035,.010
[decimal[]]$normalPrice = .017,.012,.018,.018,.015,.020,.020,.016,.018,.020,.019,.019,.015
[decimal[]]$openingRefinancePath = .031,.034,.041,.047,.049,.050,.051,.052,.053,.054
[decimal[]]$netAcquiredAmortRatios = .0125,.0122,.0119,.0118,.0116,.0114,.0112,.0110,.0108,.0106
# U.S./international production, shared production, geography selling, corporate overhead, research, routine costs.
[decimal[]]$cost2027 = .182,.300,.044,.173,.151,.090,.075,.004
[decimal[]]$q4Cost = .184,.305,.066,.173,.151,.125,.087,.005
# Endpoint cost and capital ratios by path. Early/late transition weights below make the changes explicit.
# WC intensity inputs are AR / sales, inventory / COGS, AP / COGS, other net operating WC / sales.
$cases = [ordered]@{
 A = @{
  Probability=[decimal]0.25; GrowthWeight=[decimal]1.0
  Launch=[decimal[]](40,200,350,455,495,485,395,300,190,95); LaunchUS=[decimal]0.54
  Vol=[decimal[]](.019,.025,.026,.026,.012,.008,.012,.014,.025,.019,.014,.008,0)
  Price=[decimal[]](.003,.004,0,0,0,0,.003,.004,0,0,0,0,0)
  EndCost=[decimal[]](.177,.291,.040,.163,.146,.077,.076,.003)
  Transition=[decimal[]](0,.05,.18,.31,.49,.65,.84,.89,.95,1)
  CostShock=[decimal[]](0,.008,.009,.006,.004,.002,0,0,0,0)
  Capex=[decimal[]](.058,.064,.067,.066,.062,.061,.058,.056,.054,.053)
  DA=[decimal[]](.051,.051,.052,.053,.054,.055,.056,.055,.054,.053)
  OtherInvestment=[decimal[]](20,30,45,45,45,38,36,30,25,20)
  EndWC=[decimal[]](.171,.850,.155,-.077); Credit=[decimal]0; Moat=$true
 }
 B = @{
  Probability=[decimal]0.40; GrowthWeight=[decimal]0
  Launch=[decimal[]](40,35,45,50,55,55,45,33,21,10); LaunchUS=[decimal]0.55
  Vol=[decimal[]](0,0,0,0,0,0,0,0,0,0,0,0,0)
  Price=[decimal[]](0,0,0,0,0,0,0,0,0,0,0,0,0)
  EndCost=[decimal[]](.181,.297,.044,.167,.145,.082,.073,.004)
  Transition=[decimal[]](0,.05,.24,.41,.55,.70,.90,.93,.97,1)
  CostShock=[decimal[]](0,.007,.004,.002,0,0,0,0,0,0)
  Capex=[decimal[]](.054,.055,.056,.057,.056,.054,.052,.051,.050,.050)
  DA=[decimal[]](.051,.051,.051,.052,.053,.053,.052,.051,.050,.050)
  OtherInvestment=[decimal[]](20,23,25,25,25,25,23,21,20,20)
  EndWC=[decimal[]](.169,.830,.155,-.075); Credit=[decimal]0; Moat=$true
 }
 C = @{
  Probability=[decimal]0.20; GrowthWeight=[decimal](-1)
  Launch=[decimal[]](40,20,20,20,20,20,17,14,10,5); LaunchUS=[decimal]0.50
  Vol=[decimal[]](-.070,-.085,-.040,-.012,-.009,0,-.044,-.070,-.025,-.010,-.008,0,0)
  Price=[decimal[]](-.035,-.043,-.015,-.006,-.006,0,-.020,-.032,-.007,-.005,-.006,0,0)
  EndCost=[decimal[]](.214,.319,.054,.179,.153,.087,.073,.005)
  Transition=[decimal[]](0,.38,.72,.98,1.12,1.13,1.10,1.07,1.03,1)
  CostShock=[decimal[]](0,.012,.012,.010,.005,.003,0,0,0,0)
  Capex=[decimal[]](.052,.048,.043,.046,.047,.048,.047,.046,.046,.046)
  DA=[decimal[]](.051,.051,.051,.050,.049,.048,.047,.046,.046,.046)
  OtherInvestment=[decimal[]](20,9,7,7,9,12,12,13,14,15)
  EndWC=[decimal[]](.186,.920,.145,-.072); Credit=[decimal]0.006; Moat=$false
 }
 D = @{
  Probability=[decimal]0.09; GrowthWeight=[decimal](-1)
  Launch=[decimal[]](40,60,220,405,540,550,480,400,245,110); LaunchUS=[decimal]0.48
  Vol=[decimal[]](-.065,-.080,-.032,-.009,-.006,0,-.040,-.059,-.016,-.002,-.005,0,0)
  Price=[decimal[]](-.031,-.039,-.010,-.004,-.004,0,-.018,-.028,-.006,-.004,-.004,0,0)
  EndCost=[decimal[]](.194,.305,.046,.170,.151,.081,.077,.004)
  Transition=[decimal[]](0,.25,.50,.78,.92,1.06,1.06,1.04,1.02,1)
  CostShock=[decimal[]](0,.020,.022,.019,.014,.008,.004,0,0,0)
  Capex=[decimal[]](.057,.059,.064,.068,.069,.066,.061,.057,.055,.054)
  DA=[decimal[]](.051,.051,.052,.054,.055,.055,.055,.054,.054,.054)
  OtherInvestment=[decimal[]](20,23,40,45,45,40,35,30,25,22)
  EndWC=[decimal[]](.180,.880,.150,-.073); Credit=[decimal]0.003; Moat=$true
 }
 F = @{
  Probability=[decimal]0.05; GrowthWeight=[decimal]0
  Launch=[decimal[]](40,30,35,40,45,40,31,25,15,7); LaunchUS=[decimal]0.51
  Vol=[decimal[]](-.004,-.006,-.020,-.003,-.002,0,-.006,-.007,-.021,-.003,-.002,0,0)
  Price=[decimal[]](0,-.003,-.010,0,0,0,0,-.003,-.008,0,0,0,0)
  EndCost=[decimal[]](.193,.308,.050,.175,.150,.085,.074,.005)
  Transition=[decimal[]](0,.48,.78,.94,1.03,1.07,1.08,1.05,1.02,1)
  CostShock=[decimal[]](0,.017,.012,.007,.003,0,0,0,0,0)
  Capex=[decimal[]](.054,.050,.048,.049,.050,.050,.049,.049,.049,.049)
  DA=[decimal[]](.051,.051,.050,.049,.049,.049,.049,.049,.049,.049)
  OtherInvestment=[decimal[]](20,15,14,15,18,19,20,20,20,20)
  EndWC=[decimal[]](.176,.890,.152,-.074); Credit=[decimal]0.002; Moat=$true
 }
}
[decimal]$defaultProbability = .01
[decimal]$distressAssetProceeds = 8500
[decimal]$distressDebtClaims = 9156
[decimal]$distressOtherClaims = 550
[int]$distressYear = 3
$settings = @{
 g=[decimal]0.027; ProductionCost=[decimal]0; CorePrice=[decimal]0; PetVolume=[decimal]0
 Tax=[decimal]0.2125; Launch=[decimal]1; TerminalReturn=[decimal]0.120; Funding=[decimal]0
 Capex=[decimal]0; Inventory=[decimal]0; OAAccess=[decimal]0.58; Cash=[decimal]0
 OtherCapital=[decimal]1
}
# Initial ranges and causal precommitments are independently recorded in 02-model-testing.md.
$ranges = [ordered]@{
 g=[decimal[]](.020,.035); ProductionCost=[decimal[]](-.017,.018)
 CorePrice=[decimal[]](-.012,.010); PetVolume=[decimal[]](-.012,.011)
 Tax=[decimal[]](.190,.235); Launch=[decimal[]](.60,1.30); TerminalReturn=[decimal[]](.100,.160)
 Funding=[decimal[]](-.005,.010); Capex=[decimal[]](-.008,.017)
 Inventory=[decimal[]](-.130,.130); OAAccess=[decimal[]](.40,.78); Cash=[decimal[]](-300,170)
 OtherCapital=[decimal[]](.50,1.75)
}
if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') { throw 'Arithmetic test failed.' }
if ($Initial) { $settings.Tax = [decimal]0.210 }
if ($Assumption) {
    if (!$settings.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $settings[$Assumption] = $InputValue
}

function Get-Expenses {
    param([decimal]$US,[decimal]$International,[decimal]$Other,[decimal[]]$Ratios,[decimal]$AmortRatio,[decimal]$Temporary)
    $revenue = $US + $International + $Other
    [pscustomobject]@{
        COGS = $US*$Ratios[0] + $International*$Ratios[1] + $Other*[decimal]0.65 + $revenue*($Ratios[2]+$Temporary*[decimal]0.62)
        Selling = $US*$Ratios[3] + $International*$Ratios[4] + $revenue*($Ratios[5]+$Temporary*[decimal]0.38)
        RandD = $revenue*$Ratios[6]
        Amort = $revenue*$AmortRatio
        Routine = $revenue*$Ratios[7]
        SBC = $revenue*[decimal]0.0105
    }
}

function Get-Forecast {
    param([string]$Id,[hashtable]$Inputs,[decimal]$Discount,[switch]$NoBorrow,[switch]$Freeze)
    $case = $cases[$Id]
    [decimal]$fundingShare = $leverage
    if ($NoBorrow) { $fundingShare = 0 }
    [decimal]$debt = $startingDebt
    [decimal]$priorWC = $operatingWCAtValuation
    [decimal]$ppe = $fixedAssetsAtValuation
    [decimal]$intangible = $intangiblesAtValuation
    [decimal]$opEquity = $capitalAtValuation - $debt
    [decimal]$pv = 0
    [decimal]$discountFactor = 1
    [decimal]$priorRevenue = 0
    [decimal]$priorLaunch = 0
    [decimal[]]$legacy = $FY26.Clone()
    [decimal[]]$startWC = .180,.920,.155,-.079
    [decimal[]]$frozenExpenses = @()
    [decimal[]]$frozenWC = @()
    $schedule = @()
    for ($year=1; $year -le 10; $year++) {
        $ix = $year - 1
        [decimal]$matureBlend = 0
        if ($year -ge 8) { $matureBlend = ($year-7)/[decimal]3 * [decimal]0.90 }
        [decimal]$pressure = 1
        if ($case.GrowthWeight -lt 0) {
            $pressure = [decimal[]](0,1,1,.86,.32,.07,0,0,0,0) | Select-Object -Index $ix
        }
        if ($Id -eq 'F') {
            $pressure = [decimal[]](0,1,1,.85,.60,.40,.30,.20,.10,0) | Select-Object -Index $ix
        }
        [decimal]$usBase = 0
        [decimal]$intlBase = 0
        [decimal]$other = 0
        [decimal]$companion = 0
        [decimal]$farm = 0
        for ($group=0; $group -lt 13; $group++) {
            $isPet = $group -notin 5,11,12
            $isCorePet = $group -in 0,1,2,6,7,8
            if ($year -eq 1) {
                $legacy[$group] *= (1+$FY27Volume[$group])*(1+$FY27Price[$group])
                $amount = $FY26Q4[$group]*$remainingQ4 + $legacy[$group]*$includedFY27
            } else {
                [decimal]$volumeGrowth = $normalVolume[$group] + $case.Vol[$group]*$pressure
                [decimal]$priceGrowth = $normalPrice[$group] + $case.Price[$group]*$pressure
                if ($isPet) { $volumeGrowth += $Inputs.PetVolume }
                if ($isCorePet) { $priceGrowth += $Inputs.CorePrice }
                if ($Id -eq 'F' -and $year -eq 2 -and $group -in 2,8) {
                    [decimal]$accessLoss = $Inputs.OAAccess
                    if ($group -eq 8) { $accessLoss *= [decimal]0.60 }
                    $legacy[$group] *= 1-$accessLoss
                }
                $annualGrowth = (1+$volumeGrowth)*(1+$priceGrowth)-1
                $annualGrowth = $annualGrowth*(1-$matureBlend) + [decimal]0.032*$matureBlend
                $previousFiscalRevenue = $legacy[$group]
                $legacy[$group] *= 1+$annualGrowth
                $amount = $legacy[$group]*$includedFY27 + $previousFiscalRevenue*[decimal]0.24*$remainingQ4
            }
            if ($group -lt 6) { $usBase += $amount }
            elseif ($group -lt 12) { $intlBase += $amount }
            else { $other = $amount }
            if ($isPet) { $companion += $amount }
            if ($group -in 5,11) { $farm += $amount }
        }
        [decimal]$launchFactor = 1
        if ($Id -in 'A','D' -and $year -gt 1) { $launchFactor = $Inputs.Launch }
        $launch = $priorLaunch*(1+[decimal]0.032) + $case.Launch[$ix]*$launchFactor
        $priorLaunch = $launch
        $US = $usBase+$launch*$case.LaunchUS
        $International = $intlBase+$launch*(1-$case.LaunchUS)
        $companion += $launch
        $revenue = $US+$International+$other
        [decimal[]]$rates = for ($j=0; $j -lt $cost2027.Length; $j++) {
            $cost2027[$j]+($case.EndCost[$j]-$cost2027[$j])*$case.Transition[$ix]
        }
        $rates[2] += $Inputs.ProductionCost*([decimal]$ix/9)
        $expense = Get-Expenses $US $International $other $rates $netAcquiredAmortRatios[$ix] $case.CostShock[$ix]
        [decimal]$capex = $revenue*($case.Capex[$ix]+$Inputs.Capex*([decimal]$ix/9))
        [decimal]$da = $revenue*$case.DA[$ix]
        if ($year -eq 1) {
            $q4US = 1050*$remainingQ4
            $q4Intl = 1072*$remainingQ4
            $q4Other = 27*$remainingQ4
            $fyPartial = Get-Expenses ($US-$q4US) ($International-$q4Intl) ($other-$q4Other) $rates $netAcquiredAmortRatios[$ix] 0
            $quarter = Get-Expenses $q4US $q4Intl $q4Other $q4Cost ([decimal]0.013) 0
            foreach ($item in 'COGS','Selling','RandD','Amort','Routine','SBC') {
                $expense.$item = $fyPartial.$item + $quarter.$item
            }
            $fyPartRevenue = $revenue-2149*$remainingQ4
            $capex = $q4CapitalExpenditure*$remainingQ4+$fyPartRevenue*$case.Capex[$ix]
            $da = $q4DepreciationAmortization*$remainingQ4+$fyPartRevenue*$case.DA[$ix]
        }
        [decimal[]]$wcRates = for ($j=0; $j -lt $startWC.Length; $j++) {
            $startWC[$j]+($case.EndWC[$j]-$startWC[$j])*([decimal]$ix/9)
        }
        $wcRates[1] += $Inputs.Inventory*([decimal]$ix/9)
        if ($year -eq 7) {
            $frozenExpenses = @($expense.COGS,$expense.Selling,$expense.RandD,$expense.Amort,$expense.Routine,$capex,$da) | ForEach-Object { $_/$revenue }
            $frozenWC = $wcRates.Clone()
        }
        if ($Freeze -and $year -gt 7) {
            $expense.COGS=$revenue*$frozenExpenses[0]
            $expense.Selling=$revenue*$frozenExpenses[1]
            $expense.RandD=$revenue*$frozenExpenses[2]
            $expense.Amort=$revenue*$frozenExpenses[3]
            $expense.Routine=$revenue*$frozenExpenses[4]
            $capex=$revenue*$frozenExpenses[5]
            $da=$revenue*$frozenExpenses[6]
            $wcRates=$frozenWC
        }
        $ebit = $revenue-$expense.COGS-$expense.Selling-$expense.RandD-$expense.Amort-$expense.Routine
        $ar=$revenue*$wcRates[0]
        $inventory=$expense.COGS*$wcRates[1]
        $ap=$expense.COGS*$wcRates[2]
        $otherWC=$revenue*$wcRates[3]
        $wc = $minimumCash + $ar + $inventory - $ap + $otherWC
        $changeWC = $wc-$priorWC
        $priorWC = $wc
        $investOther = $case.OtherInvestment[$ix]*$Inputs.OtherCapital
        # Opening debt includes finance leases. Funding adjustments apply from the refinancing period.
        $creditCost = ($openingRefinancePath[$ix]+($case.Credit+$Inputs.Funding)*([decimal]$ix/9))
        $interest = $debt*$creditCost
        [decimal]$taxRate = $Inputs.Tax
        if ($year -eq 1) { $taxRate -= [decimal]0.005 }
        if ($year -eq 2) { $taxRate -= [decimal]0.0025 }
        $tax = ($ebit-$interest)*$taxRate
        $earnings = $ebit-$interest-$tax
        $netInvestment = $capex-$da+$changeWC+$investOther
        $borrow = $fundingShare*$netInvestment
        $ocf = $earnings-$netInvestment+$borrow
        $discountFactor *= 1+$Discount
        $pv += $ocf/$discountFactor
        $debt += $borrow
        $ppe += $capex-($da-$expense.Amort)
        $intangible += $investOther-$expense.Amort
        $opEquity += $earnings-$ocf
        $capital = $wc+$ppe+$intangible+$stableNoncurrent
        $balanceDifference = $capital-$debt-$opEquity
        if ([math]::Abs($balanceDifference) -gt [decimal]0.00001) { throw "Unbalanced $Id year $year." }
        if ($ppe -lt 0 -or $intangible -lt 0) { throw "Negative capital account $Id year $year." }
        [decimal]$growth = 0
        if ($priorRevenue -gt 0) { $growth = $revenue/$priorRevenue-1 }
        $priorRevenue = $revenue
        $schedule += [pscustomobject]@{
            Year=$year; US=$US; Intl=$International; Other=$other; Pet=$companion; Farm=$farm; Launch=$launch; Revenue=$revenue; Growth=$growth
            COGS=$expense.COGS; Selling=$expense.Selling; RandD=$expense.RandD; Amort=$expense.Amort; Routine=$expense.Routine; SBC=$expense.SBC
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; Earnings=$earnings
            DA=$da; Capex=$capex; WCInvestment=$changeWC; OtherInvestment=$investOther; Borrow=$borrow; OCF=$ocf
            AR=$ar; Inventory=$inventory; AP=$ap; OtherWC=$otherWC; WC=$wc; PPE=$ppe; Intangibles=$intangible; Capital=$capital; Debt=$debt; Equity=$opEquity; BalanceCheck=$balanceDifference; Discount=$discountFactor
        }
    }
    $last = $schedule[-1]
    [decimal]$R = $Discount
    if ($case.Moat) { $R = $Inputs.TerminalReturn }
    $terminalRevenue = $last.Revenue*(1+$Inputs.g)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalInterest = $last.Debt*$creditCost
    $terminalNopat = $terminalEbit*(1-$Inputs.Tax)
    $terminalEarnings = ($terminalEbit-$terminalInterest)*(1-$Inputs.Tax)
    $terminalNetInvestment = $Inputs.g/$R*$terminalNopat
    $terminalBorrow = $fundingShare*$terminalNetInvestment
    $terminalMaintenance = ($last.Capex-$last.DA)*(1+$Inputs.g)
    $terminalWC = $last.WC*$Inputs.g
    $terminalOther = $terminalNetInvestment-$terminalMaintenance-$terminalWC
    $terminalCash = $terminalEarnings-$terminalNetInvestment+$terminalBorrow
    $terminalValue = $terminalCash/($Discount-$Inputs.g)
    $terminalPV = $terminalValue/$discountFactor

    # At 2029 expiry, collect the contractual cap-call equivalent against any in-the-money premium.
    # The strike/cap terms apply on the shares underlying the notes, with no forecast share issuance.
    $conversionYear = 3
    [decimal]$expiryValue = $terminalValue
    for ($j=10; $j -gt $conversionYear; $j--) { $expiryValue = ($expiryValue+$schedule[$j-1].OCF)/(1+$Discount) }
    $expiryShareValue = $expiryValue/$shares
    [decimal]$conversionPV = 0
    if ($expiryShareValue -gt [decimal]211.7150) {
        $conversionPV = ($expiryShareValue-[decimal]211.7150)*[decimal]13.4952/$schedule[$conversionYear-1].Discount
    }
    $unfloored = ($pv+$terminalPV+$excess+$Inputs.Cash-$conversionPV)/$shares
    [pscustomobject]@{
        Id=$Id; Periods=$schedule; Rate=$Discount; R=$R; ReinvestmentRate=$Inputs.g/$R
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNetIncome=$terminalEarnings; TerminalNOPAT=$terminalNopat
        TerminalInvestment=$terminalNetInvestment; TerminalMaintenance=$terminalMaintenance; TerminalWC=$terminalWC; TerminalOther=$terminalOther; TerminalBorrow=$terminalBorrow; TerminalCash=$terminalCash
        TerminalPV=$terminalPV; TerminalValue=$terminalValue; ExplicitPV=$pv; EquityUnfloored=$unfloored; Price=[math]::Max([decimal]0,$unfloored)
        ExpiryShareValue=$expiryShareValue; ConversionPV=$conversionPV
    }
}

function Get-Default {
    param([decimal]$Discount)
    [decimal]$factor = 1
    for ($i=1; $i -le $distressYear; $i++) { $factor *= 1+$Discount }
    $residual = $distressAssetProceeds-$distressOtherClaims-$distressDebtClaims
    $unfloored = $residual/$factor/$shares
    [pscustomobject]@{Id='E'; Price=[math]::Max([decimal]0,$unfloored); EquityUnfloored=$unfloored}
}

function Get-Weighted {
    param([hashtable]$Inputs)
    [decimal]$total = (Get-Default $r).Price*$defaultProbability
    foreach ($key in $cases.Keys) {
        $total += (Get-Forecast $key $Inputs $r).Price*$cases[$key].Probability
    }
    return $total
}

[decimal]$probability = $defaultProbability
foreach ($key in $cases.Keys) { $probability += $cases[$key].Probability }
if ($probability -ne 1) { throw 'Probability check failed.' }
if ($Rank) {
    $ranked = foreach ($key in $ranges.Keys) {
        $low = $settings.Clone()
        $high = $settings.Clone()
        $low[$key] = $ranges[$key][0]
        $high[$key] = $ranges[$key][1]
        $lowValue = Get-Weighted $low
        $highValue = Get-Weighted $high
        [pscustomobject]@{Assumption=$key; Low=$low[$key]; High=$high[$key]; LowPrice=$lowValue; HighPrice=$highValue; Spread=[math]::Abs($highValue-$lowValue)}
    }
    $ranked | Sort-Object Spread -Descending
    return
}
if ($Quiet) { Get-Weighted $settings; return }
'r {0:P2} | L {1:F10} | excess {2:F4} | IC {3}' -f $r,$leverage,$excess,$latestInvested
'Operating balance at valuation WC {0:F3} PP&E {1:F3} intangibles {2:F3} capital {3:F3}' -f $operatingWCAtValuation,$fixedAssetsAtValuation,$intangiblesAtValuation,$capitalAtValuation
'Cash bridge earned {0:F3} dividend {1:F3} buyback {2:F3}' -f $stubCash,$dividendCash,$buyback
'| ID | P5 revenue | P10 revenue | unfloored | per share | -100bp | +100bp | no borrowing | no ratio fade | explicit PV | terminal PV | forward expiry value |'
[decimal]$totalPrice = 0
foreach ($key in $cases.Keys) {
    $base = Get-Forecast $key $settings $r
    $minus = Get-Forecast $key $settings ($r-[decimal]0.01)
    $plus = Get-Forecast $key $settings ($r+[decimal]0.01)
    $unfunded = Get-Forecast $key $settings $r -NoBorrow
    $frozen = Get-Forecast $key $settings $r -Freeze
    '| {0} | {1:F1} | {2:F1} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F1} | {10:F1} | {11:F1} |' -f $key,$base.Periods[4].Revenue,$base.Periods[9].Revenue,$base.EquityUnfloored,$base.Price,$minus.Price,$plus.Price,$unfunded.Price,$frozen.Price,$base.ExplicitPV,$base.TerminalPV,$base.ExpiryShareValue
    $totalPrice += $base.Price*$cases[$key].Probability
}
$distress = Get-Default $r
'| E | — | — | {0:F2} | {1:F2} | 0.00 | 0.00 | 0.00 | 0.00 | — | — | — |' -f $distress.EquityUnfloored,$distress.Price
'Weighted per share {0:F4}' -f $totalPrice

foreach ($key in $cases.Keys) {
    $base = Get-Forecast $key $settings $r
    "## $key"
    '| P | US | Intl | Other | Revenue | Growth % | COGS | SG&A | R&D | Amort + routine | EBIT | Margin % | Interest | Tax | Net income | D&A | Capex | WC investment | Other investment | Net debt draw | Owner cash |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($p in $base.Periods) {
        '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:P1} | {12:F0} | {13:F0} | {14:F0} | {15:F0} | {16:F0} | {17:F0} | {18:F0} | {19:F0} | {20:F0} |' -f $p.Year,$p.US,$p.Intl,$p.Other,$p.Revenue,$(if($p.Year -eq 1){'—'}else{'{0:P1}' -f $p.Growth}),$p.COGS,$p.Selling,$p.RandD,($p.Amort+$p.Routine),$p.EBIT,$p.Margin,$p.Interest,$p.Tax,$p.Earnings,$p.DA,$p.Capex,$p.WCInvestment,$p.OtherInvestment,$p.Borrow,$p.OCF
    }
    '| P | AR | Inventory | AP | Other WC net | WC incl. $450 cash | PP&E | Intangibles | Fixed net other | Capital | Debt | Operating equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($p in $base.Periods) {
        '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} |' -f $p.Year,$p.AR,$p.Inventory,$p.AP,$p.OtherWC,$p.WC,$p.PPE,$p.Intangibles,$stableNoncurrent,$p.Capital,$p.Debt,$p.Equity
    }
    'P11 revenue {0:F1}, EBIT {1:F1}, NOPAT {2:F1}, NI {3:F1}, reinvestment {4:F1}, borrowing {5:F1}, OCF {6:F1}, TV {7:F1}, R {8:P2}, g/R {9:P2}' -f $base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalNOPAT,$base.TerminalNetIncome,$base.TerminalInvestment,$base.TerminalBorrow,$base.TerminalCash,$base.TerminalValue,$base.R,$base.ReinvestmentRate
    'P11 net maintenance {0:F1}, working capital {1:F1}, additional reinvestment {2:F1}' -f $base.TerminalMaintenance,$base.TerminalWC,$base.TerminalOther
    'Pet P5/P10 {0:F0}/{1:F0}; launch P5/P10 {2:F0}/{3:F0}; farm P5/P10 {4:F0}/{5:F0}' -f $base.Periods[4].Pet,$base.Periods[9].Pet,$base.Periods[4].Launch,$base.Periods[9].Launch,$base.Periods[4].Farm,$base.Periods[9].Farm
}





