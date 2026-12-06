param(
    [hashtable]$Override = @{},
    [switch]$Export,
    [switch]$Quiet
)
$ErrorActionPreference = 'Stop'
# USD millions unless stated. Inputs use the 2026-12-04 information set.
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$shares = [decimal]309.955589
$terminalGrowth = [decimal]0.035
$strongReturn = [decimal]0.16
$taxFederal = [decimal]0.21
$taxState = [decimal]0.035
$expenseFloor = [decimal]0.001
$minimumCashPct = [decimal]0.04
$carryNol = [decimal]1500
$carryStateNol = [decimal]1100
$taxCredit = [decimal]5
$revolver = [decimal]510
$revolverRate = [decimal]0.065
$fundedLeaseCash = [decimal]40.313
$securedTerm = [decimal]2500
$greenTerm = [decimal]22.771
$koreanTerm = [decimal]2.950
# September book balances. Finance lease and expected cash principal are financing.
$bookDebt = [decimal]2476.449 + $fundedLeaseCash
$bookEquity = [decimal]1963.110
$reportedCash = [decimal]2486.702
$trappedCash = [decimal]18.662 + [decimal]21.444
$warrantAsset = [decimal]306.5
$bookPlant = [decimal]539.726 - ([decimal]184.995 - [decimal]35.694)
$bookTradeAssets = [decimal]634.743 + [decimal]858.646 + [decimal]927.670 + [decimal]117.610 + [decimal]178.244 + [decimal]372.115
$bookTradeLiab = [decimal]493.033 + [decimal]70.267 + [decimal]479.782 + [decimal]754.380 + [decimal]20.062 + [decimal]8.974 - [decimal]4.619
$bookROUNet = [decimal]99.947 - [decimal]120.531
$bookJV = [decimal]28.236
$incomeToMinorityPct = [decimal]0.001
$ppaAvailability = [decimal]0.90
$ppaTariff = [decimal]130
$ppaGasPerMMBtu = [decimal]4.25
$ppaHeatRate = [decimal]7.5
$ppaDepreciationPerMW = [decimal]0.13
# FY26 guide midpoint less reported nine months. Stub spending/collections
# are explicit estimates for the full quarter, then prorated by actual days.
$q4 = @{
    ProductNet = [decimal]1272.744; Installation = [decimal]80; Service = [decimal]84; Electricity = [decimal]11
    ProductCost = [decimal]813; InstallationCost = [decimal]85; ServiceCost = [decimal]68; ElectricityCost = [decimal]8
    RD = [decimal]60; GAndS = [decimal]102; SBC = [decimal]60; DA = [decimal]19
    Capex = [decimal]165; OrdinaryWC = [decimal]140; Oracle = [decimal]24; JV = [decimal]6
    CashInterestIncome = [decimal]22; Interest = [decimal]7.5; Tax = [decimal]1; Minority = [decimal]1.2; LeasePay = [decimal]7
    ProductGW = [decimal]0.54; InstalledGW = [decimal]0.24; CoveredGW = [decimal]2.95
}
$openingCovered = [decimal]3.0
$remainingQ4 = ([datetime]'2026-12-31' - $valuationDate).Days / [decimal]92
$elapsedQ4 = [decimal]1 - $remainingQ4
$remainingNextYear = [decimal]1 - ([datetime]'2027-12-31' - $valuationDate.AddYears(1)).Days / [decimal]365
# Each row gives accepted GW, gross ASP before the spent Oracle warrant, EPC attach
# and price, service fee/covered kW, materials, conversion labor, field warranty,
# factory overhead, cash R&D, cash sales/admin, SBC, capex, D&A, and working capital.
$drivers = @'
ID,Y,GW,ASP,Attach,EPC,Fee,Mat,Labor,Wr,Factory,RD,SG,SBC,Capex,DA,AR,Unb,Inv,Adv,AP,Acc,Dep,JV,Warrant,Elec,GrossPPA
A,1,2.90,2350,.47,335,74,1075,178,90,305,240,420,219,445,85,.135,.180,.193,.098,.111,.111,.155,32,91,40,.27
A,2,4.20,2375,.44,330,75,1055,174,85,345,320,550,285,535,137,.132,.166,.181,.090,.108,.109,.146,41,86,42,.29
A,3,5.25,2420,.43,325,78,1030,169,81,400,400,687,345,595,195,.129,.153,.167,.083,.106,.106,.136,49,74,44,.30
A,4,5.95,2430,.41,320,79,1010,166,79,451,478,810,405,627,250,.125,.143,.155,.077,.104,.103,.128,52,39,45,.31
A,5,6.50,2400,.40,320,80,995,162,78,480,539,900,450,650,300,.122,.134,.145,.073,.103,.100,.124,54,0,46,.31
A,6,5.25,2230,.39,315,80,992,168,84,495,570,930,430,480,323,.130,.143,.174,.073,.103,.105,.113,36,0,47,.30
A,7,3.90,2040,.38,306,80,980,175,92,500,580,925,413,370,330,.143,.158,.198,.077,.104,.108,.092,23,0,48,.27
A,8,6.25,2190,.36,303,81,967,168,84,530,628,988,450,535,350,.122,.132,.150,.068,.103,.100,.115,44,0,49,.29
A,9,8.73,2160,.34,299,85,955,161,80,595,750,1185,538,720,414,.119,.126,.141,.064,.102,.099,.116,51,0,51,.30
A,10,9.00,2150,.34,298,85,955,162,82,625,810,1325,595,900,490,.119,.124,.140,.063,.102,.098,.116,53,0,53,.30
B,1,2.55,2350,.47,334,72,1080,183,92,273,227,387,200,360,80,.137,.184,.197,.098,.109,.113,.149,24,91,40,.27
B,2,3.20,2400,.43,330,72,1060,179,89,313,271,435,226,380,117,.134,.176,.182,.088,.107,.110,.148,30,86,41,.28
B,3,3.80,2425,.41,329,73,1045,175,86,338,309,490,242,383,150,.130,.161,.172,.082,.105,.106,.138,32,74,41,.29
B,4,4.00,2430,.41,326,74,1042,173,86,347,335,530,266,373,178,.128,.150,.155,.073,.104,.104,.133,29,39,39,.29
B,5,3.50,2350,.40,326,74,1040,177,88,330,320,504,248,300,175,.129,.145,.150,.069,.104,.105,.125,22,0,37,.28
B,6,2.90,2215,.39,323,75,1048,180,92,315,300,470,225,240,164,.134,.150,.163,.069,.103,.108,.114,16,0,35,.27
B,7,2.40,2035,.37,317,75,1055,186,98,308,288,430,206,190,156,.146,.167,.179,.071,.104,.111,.096,12,0,34,.25
B,8,2.45,1985,.36,315,76,1053,184,95,267,266,407,183,190,148,.133,.146,.155,.064,.103,.107,.108,14,0,33,.26
B,9,2.23,1900,.36,309,77,1050,181,93,232,245,365,158,181,144,.127,.134,.141,.060,.101,.102,.107,14,0,32,.27
B,10,2.30,1875,.35,308,79,1050,180,92,235,249,370,160,186,150,.127,.133,.140,.060,.101,.102,.108,14,0,33,.27
C,1,1.65,2330,.53,345,75,1120,195,102,251,208,335,166,235,70,.165,.225,.259,.122,.108,.112,.113,12,79,41,.22
C,2,1.25,2180,.53,345,76,1120,205,120,183,171,265,118,148,66,.174,.228,.271,.115,.108,.117,.098,4,74,41,.20
C,3,1.18,2130,.52,341,78,1110,196,109,144,150,235,102,120,64,.162,.194,.239,.091,.105,.115,.102,4,65,40,.22
C,4,1.38,2200,.52,339,79,1105,188,101,142,150,241,103,114,67,.153,.168,.183,.079,.106,.111,.112,6,61,39,.23
C,5,1.30,2200,.51,340,81,1105,187,99,141,153,244,106,113,70,.150,.153,.166,.072,.105,.110,.114,6,0,38,.23
C,6,1.04,2000,.50,340,83,1110,197,106,142,150,229,98,94,70,.153,.162,.173,.071,.105,.111,.106,5,0,37,.21
C,7,.83,1870,.50,334,84,1110,200,114,140,148,219,96,83,67,.162,.173,.186,.077,.107,.115,.092,3,0,36,.20
C,8,1.35,1900,.49,340,86,1104,189,103,137,149,220,99,117,72,.148,.151,.163,.069,.104,.109,.109,6,0,37,.22
C,9,1.54,1950,.49,342,90,1100,184,98,143,157,237,107,130,80,.143,.145,.155,.067,.104,.108,.113,7,0,38,.23
C,10,1.60,1950,.48,345,92,1100,185,99,148,163,244,110,132,85,.142,.145,.154,.067,.104,.108,.114,7,0,39,.23
'@ | ConvertFrom-Csv
$cases = [ordered]@{
    A = @{ Probability=[decimal]0.20; Retention=[decimal]0.971; Capture=[decimal]0.80; ServiceCost=[decimal]0.78; Refi=[decimal]0.068; Fade=5; Liquidity=$revolver; RefiPaydown=[decimal]0 }
    B = @{ Probability=[decimal]0.50; Retention=[decimal]0.951; Capture=[decimal]0.74; ServiceCost=[decimal]0.82; Refi=[decimal]0.073; Fade=4; Liquidity=$revolver; RefiPaydown=[decimal]0 }
    C = @{ Probability=[decimal]0.25; Retention=[decimal]0.930; Capture=[decimal]0.68; ServiceCost=[decimal]0.85; Refi=[decimal]0.085; Fade=4; Liquidity=[decimal]260; RefiPaydown=[decimal]1250 }
}
$distressProbability = [decimal]0.05
# Scenario D at onset. Usable cash is reduced before filing by collections failure,
# supplier claims and cash burn. Recovery rates apply to September book asset pools.
$distress = @{
    Cash=[decimal]1100; Receivable=[decimal]0.62; Unbilled=[decimal]0.30; Inventory=[decimal]0.44
    Plant=[decimal]0.36; Other=[decimal]60; Priority=[decimal]160; TradeClaims=[decimal]850
}
# These are documented prior intervals, not percent bands around a valuation.
# Volume factors affect late accepted nameplate and service cohorts together.
$ranges = [ordered]@{
    TerminalGrowth=@([decimal]0.025,[decimal]0.040)
    StrongReturn=@([decimal]0.115,[decimal]0.20)
    TerminalASP=@([decimal]-350,[decimal]250)
    TerminalMaterials=@([decimal]-150,[decimal]175)
    MatureVolumeA=@([decimal]0.78,[decimal]1.13)
    MatureVolumeBC=@([decimal]0.80,[decimal]1.20)
    ServiceContribution=@([decimal]0.10,[decimal]0.30)
    TerminalOpex=@([decimal]-.025,[decimal]0.03)
    WorkingCapital=@([decimal]-.075,[decimal]0.11)
    CapitalIntensity=@([decimal]0.73,[decimal]1.36)
    RefiSpread=@([decimal]-.010,[decimal]0.025)
    FederalLosses=@([decimal]650,[decimal]1900)
    OpeningCashChange=@([decimal]-300,[decimal]185)
    CycleVolume=@([decimal]0.42,[decimal]0.72)
    ServiceRetention=@([decimal]-.035,[decimal]0.020)
}
if (([decimal]1.25 * [decimal]1.25) -ne [decimal]1.5625) { throw 'Decimal check failed.' }

function Input-Value {
    param([string]$Key, [decimal]$Default)
    if ($Override.ContainsKey($Key)) { return [decimal]$Override[$Key] }
    return $Default
}
function Floor-At {
    param([decimal]$Value, [decimal]$Floor)
    return [Math]::Max($Value, $Floor)
}
function Display {
    param([decimal]$Value)
    return $Value.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture)
}
$g = Input-Value TerminalGrowth $terminalGrowth
$currentRate = $treasury + $erp
$initialReserve = $minimumCashPct * [decimal]4500
$sepExcess = $reportedCash - [decimal]18.662 - $initialReserve
$sepIC = $bookDebt + $bookEquity - $sepExcess
$L = $bookDebt / $sepIC

$q4Rev = $q4.ProductNet + $q4.Installation + $q4.Service + $q4.Electricity
$q4Ebit = $q4Rev - ($q4.ProductCost + $q4.InstallationCost + $q4.ServiceCost + $q4.ElectricityCost + $q4.RD + $q4.GAndS + $q4.SBC)
$q4NI = $q4Ebit + $q4.CashInterestIncome - $q4.Interest - $q4.Tax - $q4.Minority
$stubCash = ($q4NI + $q4.DA + $q4.SBC - $q4.Capex - $q4.OrdinaryWC + $q4.Oracle - $q4.JV - $q4.LeasePay) * $elapsedQ4 - $koreanTerm
$baseExcess = $sepExcess + (Input-Value OpeningCashChange $stubCash)
$startPlant = $bookPlant + ($q4.Capex - $q4.DA) * $elapsedQ4
$startWarrant = $warrantAsset - $q4.Oracle * $elapsedQ4
$startJV = $bookJV + $q4.JV * $elapsedQ4
$startTradeAssets = $bookTradeAssets + $q4.OrdinaryWC * $elapsedQ4
$startTradeLiab = $bookTradeLiab
$startCash = $initialReserve + $trappedCash
$startDebt = $securedTerm + $greenTerm + $fundedLeaseCash - $q4.LeasePay * $elapsedQ4
$startIC = $startPlant + $startWarrant + $startJV + $startTradeAssets - $startTradeLiab + $startCash + $bookROUNet
$check = $bookPlant + $warrantAsset + $bookJV + $bookTradeAssets - $bookTradeLiab + $startCash + $bookROUNet
if ([Math]::Abs([decimal]($check - $sepIC)) -gt [decimal]0.000001) { throw "September opening balance mismatch: $check versus $sepIC" }

function Get-ForecastTax {
    param([decimal]$EBIT,[decimal]$DA,[decimal]$Interest,[decimal]$JVIncome,[decimal]$Sales,
          [decimal]$FederalNol,[decimal]$StateNol,[decimal]$RemainingCredit,[decimal]$IntCarry)
    $interestAllowed = [Math]::Min((Floor-At (($EBIT + $DA) * [decimal]0.30) 0), ($Interest + $IntCarry))
    $federalBefore = Floor-At ($EBIT - $interestAllowed + $JVIncome) 0
    # The blend conservatively caps use at 80%. Older balances may offset more.
    $fedUsed = [Math]::Min($FederalNol, $federalBefore * [decimal]0.80)
    $stateUsed = [Math]::Min($StateNol, $federalBefore * [decimal]0.70)
    $fedTax = ($federalBefore - $fedUsed) * $taxFederal
    $usedCredit = [Math]::Min($RemainingCredit,$fedTax)
    $stateTax = ($federalBefore - $stateUsed) * $taxState
    return @{
        CashTax = $fedTax - $usedCredit + $stateTax + $Sales * $expenseFloor
        Fed = $FederalNol - $fedUsed; State=$StateNol-$stateUsed
        Credit=$RemainingCredit-$usedCredit; Int=$Interest+$IntCarry-$interestAllowed
    }
}

function Get-Scenario {
    param([string]$ID,[decimal]$Rate,[switch]$NoBorrow,[switch]$Freeze)
    $case = $cases[$ID]
    $rows = @($drivers | Where-Object ID -eq $ID)
    $fadeMargin = [decimal]0
    $fadeCapex = [decimal]0
    $fadeDA = [decimal]0
    $fadeTradeAssets = [decimal]0
    $fadeTradeLiab = [decimal]0
    $fadeRounet = [decimal]0
    $covered = $openingCovered
    $plant = $startPlant
    $oldCash = $startCash
    $oldAssets = $startTradeAssets
    $oldLiab = $startTradeLiab
    $oldRounet = $bookROUNet
    $warrant = $startWarrant
    $jvBook = $startJV
    $debt = $startDebt
    $capital = $startIC
    $equity = $capital - $debt
    $drawn = [decimal]0
    $fundedLease = $fundedLeaseCash - $q4.LeasePay * $elapsedQ4
    $discount = [decimal]1
    $PV = [decimal]0
    $debtRate = $case.Refi + (Input-Value RefiSpread 0)
    $federal = Input-Value FederalLosses $carryNol
    $state = $carryStateNol
    $credit = $taxCredit
    $interestCarry = [decimal]0
    $schedule = foreach ($row in $rows) {
        $year = [int]$row.Y
        $ramp = (Floor-At ($year - 5) 0) / [decimal]5
        $lateVolume = if ($ID -eq 'A') { Input-Value MatureVolumeA 1 } else { Input-Value MatureVolumeBC 1 }
        $volume = [decimal]$row.GW * (1 + ($lateVolume - 1) * $ramp)
        $cycle = Input-Value CycleVolume ([decimal]0.60)
        if ($year -eq 6) { $volume *= (1 + (($cycle / [decimal]0.60) - 1) * [decimal]0.5) }
        if ($year -eq 7) { $volume *= $cycle / [decimal]0.60 }
        $price = [decimal]$row.ASP + (Input-Value TerminalASP 0) * $ramp
        $materials = [decimal]$row.Mat + (Input-Value TerminalMaterials 0) * $ramp
        $retention = [Math]::Min([decimal]0.995, $case.Retention + (Input-Value ServiceRetention 0) * $ramp)
        $operatingFraction = [decimal]1
        $stubFraction = [decimal]0
        if ($year -eq 1) {
            $operatingFraction = $remainingNextYear
            $stubFraction = $remainingQ4
        }
        $netCovered = $covered * ($retention - 1) * $operatingFraction + $volume * $case.Capture * $operatingFraction + $stubFraction * $q4.ProductGW * $case.Capture
        $meanCovered = $covered + $netCovered / [decimal]2
        $covered += $netCovered
        $oracle = [Math]::Min($warrant, [decimal]$row.Warrant * $operatingFraction + $q4.Oracle * $stubFraction)
        $warrant -= $oracle
        if ($year -eq 5 -and $warrant -gt 0) { $oracle += $warrant; $warrant = [decimal]0 }
        $product = $volume * $price * $operatingFraction + ($q4.ProductNet + $q4.Oracle) * $stubFraction - $oracle
        $accepted = $volume * $operatingFraction + $q4.ProductGW * $stubFraction
        $installed = $volume * [decimal]$row.Attach * $operatingFraction + $q4.InstalledGW * $stubFraction
        $installation = $volume * [decimal]$row.Attach * [decimal]$row.EPC * $operatingFraction + $q4.Installation * $stubFraction
        $service = $meanCovered * [decimal]$row.Fee * $operatingFraction + $q4.Service * $stubFraction
        $ownedMW = [decimal]$row.Elec
        $powerMWh = $ownedMW * [decimal]8760 * $ppaAvailability * $operatingFraction
        $electricity = $powerMWh * $ppaTariff / [decimal]1000000 + $q4.Electricity * $stubFraction
        $sales = $product + $installation + $service + $electricity
        $da = [decimal]$row.DA * $operatingFraction + $q4.DA * $stubFraction
        $capex = [decimal]$row.Capex * $operatingFraction + $q4.Capex * $stubFraction
        $capex *= 1 + ((Input-Value CapitalIntensity 1) - 1) * ([decimal]0.5 + [decimal]0.5 * $ramp)
        $da *= 1 + ((Input-Value CapitalIntensity 1) - 1) * [decimal]0.70 * $ramp
        $powerDA = $ownedMW * $ppaDepreciationPerMW
        $factory = [decimal]$row.Factory + ([decimal]$row.DA - $powerDA) * [decimal]0.65
        $variableCost = $materials + [decimal]$row.Labor + [decimal]$row.Wr
        $productCost = ($volume * $variableCost + $factory) * $operatingFraction + $q4.ProductCost * $stubFraction
        # Per installed kW equivalent includes permitting, EPC labor, and rework.
        $installPct = if ($ID -eq 'A') { [decimal]0.985 - $ramp * [decimal]0.055 } elseif ($ID -eq 'B') { [decimal]1.015 - $ramp * [decimal]0.018 } else { [decimal]1.045 - $ramp * [decimal]0.045 }
        $installationCost = $volume * [decimal]$row.Attach * [decimal]$row.EPC * $installPct * $operatingFraction + $q4.InstallationCost * $stubFraction
        $serviceMargin = (1 - $case.ServiceCost) + (Input-Value ServiceContribution ([decimal]0.20)) - [decimal]0.20
        $initialFieldCost = if ($year -lt 4) { [decimal](4-$year)*[decimal]0.016 } else { [decimal]0 }
        $stackCostPerKW = [decimal]$row.Fee * [decimal]0.43
        $guaranteesPerKW = [decimal]$row.Fee * [decimal]0.06
        $fieldAndSparesPerKW = [decimal]$row.Fee * (1 - $serviceMargin + $initialFieldCost) - $stackCostPerKW - $guaranteesPerKW
        $serviceCost = $meanCovered * ($stackCostPerKW + $guaranteesPerKW + $fieldAndSparesPerKW) * $operatingFraction + $q4.ServiceCost * $stubFraction
        $powerServicePerMWh = [decimal]38 + ([decimal]0.31 - [decimal]$row.GrossPPA) * [decimal]100
        $electricityCost = $powerMWh * ($ppaGasPerMMBtu * $ppaHeatRate + $powerServicePerMWh) / [decimal]1000000 + $powerDA * $operatingFraction + $q4.ElectricityCost * $stubFraction
        $rdCost = [decimal]$row.RD * $operatingFraction + $q4.RD * $stubFraction
        $sgCost = ([decimal]$row.SG + ([decimal]$row.DA - $powerDA) * [decimal]0.35) * $operatingFraction + $q4.GAndS * $stubFraction
        $sgCost += $sales * (Input-Value TerminalOpex 0) * $ramp
        $sbc = [decimal]$row.SBC * $operatingFraction + $q4.SBC * $stubFraction
        $ebit = $sales - ($productCost + $installationCost + $serviceCost + $electricityCost + $rdCost + $sgCost + $sbc)
        $ar = $sales * [decimal]$row.AR
        $unbilled = $sales * [decimal]$row.Unb
        $inventory = $sales * [decimal]$row.Inv
        $adv = $sales * ([decimal]$row.Adv + (Input-Value WorkingCapital 0) * ([decimal]0.6 + [decimal]0.4 * $ramp))
        $tradeAssets = $ar + $unbilled + $inventory + $adv
        $ap = $sales * [decimal]$row.AP
        $accrual = $sales * [decimal]$row.Acc
        $deposit = $sales * [decimal]$row.Dep
        $tradeLiab = $ap + $accrual + $deposit
        $operatingCash = $sales * $minimumCashPct + $trappedCash
        $rouNet = -$sales * [decimal]0.0045
        $otherWC = ($operatingCash + $tradeAssets - $tradeLiab + $rouNet) - ($oldCash + $oldAssets - $oldLiab + $oldRounet)
        if ($Freeze -and $year -gt $case.Fade) {
            $ebit = $sales * $fadeMargin
            $da = $sales * $fadeDA
            $capex = $sales * $fadeCapex
            $tradeAssets = $sales * $fadeTradeAssets
            $tradeLiab = $sales * $fadeTradeLiab
            $rouNet = $sales * $fadeRounet
            $otherWC = ($operatingCash + $tradeAssets - $tradeLiab + $rouNet) - ($oldCash + $oldAssets - $oldLiab + $oldRounet)
        }
        if ($year -eq $case.Fade) {
            $fadeMargin = $ebit / $sales
            $fadeCapex = $capex / $sales
            $fadeDA = $da / $sales
            $fadeTradeAssets = $tradeAssets / $sales
            $fadeTradeLiab = $tradeLiab / $sales
            $fadeRounet = $rouNet / $sales
        }
        $plant += $capex - $da
        $jvIncome = $jvBook * [decimal]0.06
        $jvDist = $jvBook * [decimal]0.03
        $jvInvest = [decimal]$row.JV * $operatingFraction + $q4.JV * $stubFraction
        $otherReinvest = $jvInvest + $jvIncome - $jvDist - $oracle
        $jvBook += $jvInvest + $jvIncome - $jvDist
        $netInvestment = $capex - $da + $otherWC + $otherReinvest
        # Revolver is the only identified incremental facility. Debt repays on
        # release or maturity. Existing note principal is assumed refinanced.
        $leaseRate = [decimal]0.12
        $interest = $fundedLease * $leaseRate + $drawn * $revolverRate
        if ($year -le 3) { $interest += $greenTerm * [decimal]0.03 }
        if ($year -gt 3) { $interest += $greenTerm * $debtRate }
        if ($year -gt 4) { $interest += ($securedTerm - $case.RefiPaydown) * $debtRate }
        $leaseRunoff = [Math]::Min($fundedLease, [decimal]8.5)
        $changeDraw = [decimal]0
        if (-not $NoBorrow -and $year -le 3) {
            $coverageCapacity = Floor-At ((($ebit + $da) / [decimal]3 - $interest) / $revolverRate) 0
            $incremental = [Math]::Min(($case.Liquidity - $drawn), $coverageCapacity)
            $changeDraw = [Math]::Max(-$drawn, [Math]::Min($incremental, $L * $netInvestment))
        } elseif ($year -eq 4) { $changeDraw = -$drawn }
        $drawn += $changeDraw
        $fundedLease -= $leaseRunoff
        $termPaydown = if ($year -eq 4) { $case.RefiPaydown } else { [decimal]0 }
        $netBorrow = $changeDraw - $leaseRunoff - $termPaydown
        $debt += $netBorrow
        $taxResult = Get-ForecastTax $ebit $da $interest $jvIncome $sales $federal $state $credit $interestCarry
        $federal = $taxResult.Fed
        $state = $taxResult.State
        $credit = $taxResult.Credit
        $interestCarry = $taxResult.Int
        $minority = $sales * $incomeToMinorityPct
        $netIncome = $ebit - $interest + $jvIncome - $taxResult.CashTax - $minority
        $owner = $netIncome - $netInvestment + $netBorrow
        $equity += $netIncome - $owner
        $capital = $operatingCash + $tradeAssets + $rouNet + $plant + $jvBook + $warrant - $tradeLiab
        $balanceError = $capital - $debt - $equity
        if ([Math]::Abs([decimal]$balanceError) -gt [decimal]0.000001) { throw "$ID period $year does not balance: $balanceError" }
        $oldCash = $operatingCash
        $oldAssets = $tradeAssets
        $oldLiab = $tradeLiab
        $oldRounet = $rouNet
        $discount *= 1 + $Rate
        $PV += $owner / $discount
        [pscustomobject]@{
            ID=$ID; Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            GW=$accepted; ASP=($product+$oracle)/$accepted; CoveredGW=$meanCovered; InstalledGW=$installed
            Product=$product; Install=$installation; Service=$service; Power=$electricity; Sales=$sales
            ProductCOGS=$productCost; InstallCOGS=$installationCost; ServiceCOGS=$serviceCost; PowerCOGS=$electricityCost
            RD=$rdCost; SG=$sgCost; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest
            JVIncome=$jvIncome; Tax=$taxResult.CashTax; NCI=$minority; NetIncome=$netIncome; NOL=$federal
            DA=$da; Capex=$capex; WC=$otherWC; Other=$otherReinvest; NetInvestment=$netInvestment; NetBorrow=$netBorrow
            FCFE=$owner; Discount=$discount; PV=$owner/$discount
            OpCash=$operatingCash; AR=$ar; Unbilled=$unbilled; Inventory=$inventory; OtherCurrent=$adv
            AP=$ap; Accrued=$accrual; CustomerDeposits=$deposit; TradeAssets=$tradeAssets; TradeLiab=$tradeLiab
            ROUNet=$rouNet; PPE=$plant; JV=$jvBook; Warrant=$warrant; IC=$capital; Debt=$debt; Equity=$equity
            BalanceError=$balanceError
        }
    }
    $last = $schedule[-1]
    $terminalSales = $last.Sales * (1 + $g)
    $terminalEBIT = $last.Margin * $terminalSales
    $terminalDA = $last.DA * (1 + $g)
    $terminalInterest = $debt * $debtRate
    $terminalJV = $last.JVIncome * (1 + $g)
    # Use fully taxed normalized cash flows for the perpetuity. A surviving
    # statutory shield in C is not capitalized as a perpetual lower tax rate.
    $terminalTax = Get-ForecastTax $terminalEBIT $terminalDA $terminalInterest $terminalJV $terminalSales 0 0 0 0
    $terminalMinority = $terminalSales * $incomeToMinorityPct
    $terminalIncome = $terminalEBIT + $terminalJV - $terminalInterest - $terminalTax.CashTax - $terminalMinority
    $statutoryTax = $taxFederal + $taxState
    $nopat = $terminalEBIT * (1 - $statutoryTax)
    $newReturn = if ($ID -eq 'A') { Input-Value StrongReturn $strongReturn } else { $Rate }
    $terminalInvestment = $g / $newReturn * $nopat
    # The identified revolver expires in P4. The terminal assumption is flat
    # refinanced legacy debt with no incremental loan facility in perpetuity.
    $terminalLoan = [decimal]0
    $terminalOwner = $terminalIncome - $terminalInvestment + $terminalLoan
    $terminalValue = $terminalOwner / ($Rate - $g)
    $raw = ($PV + $terminalValue / $discount + $baseExcess) / $shares
    return [pscustomobject]@{
        ID=$ID; Schedule=$schedule; PVYears=$PV; TerminalEBIT=$terminalEBIT; TerminalNI=$terminalIncome
        TerminalSales=$terminalSales; TerminalNOPAT=$nopat; TerminalInvestment=$terminalInvestment
        TerminalLoan=$terminalLoan; TerminalOwner=$terminalOwner; TerminalRate=$newReturn
        TerminalValue=$terminalValue; PVTerminal=$terminalValue/$discount; Raw=$raw; Price=(Floor-At $raw 0)
    }
}
function Get-Distress {
    $amount = $distress.Cash + [decimal]634.743*$distress.Receivable + [decimal]858.646*$distress.Unbilled +
        [decimal]927.670*$distress.Inventory + $bookPlant*$distress.Plant + $distress.Other
    $claims = $distress.Priority + $distress.TradeClaims + $securedTerm + $greenTerm + $fundedLeaseCash
    $waterfall = $amount - $claims
    return [pscustomobject]@{ Pool=$amount; Claims=$claims; Deficit=$waterfall; Unfloored=$waterfall/$shares; Price=(Floor-At ($waterfall/$shares) 0) }
}
function Get-Weighted {
    param([decimal]$Rate, [switch]$NoBorrow, [switch]$Freeze)
    $total = [decimal]0
    foreach ($id in $cases.Keys) {
        $value = Get-Scenario $id $Rate -NoBorrow:$NoBorrow -Freeze:$Freeze
        $total += $value.Price * $cases[$id].Probability
    }
    return $total + (Get-Distress).Price * $distressProbability
}
if ($Quiet) {
    Get-Weighted $currentRate
    return
}
$base = @{}
$results = foreach ($id in $cases.Keys) {
    $value = Get-Scenario $id $currentRate
    $base[$id] = $value
    [pscustomobject]@{
        ID=$id; Probability=$cases[$id].Probability; Raw=$value.Raw; Price=$value.Price
        Minus100=(Get-Scenario $id ($currentRate - [decimal]0.01)).Price
        Plus100=(Get-Scenario $id ($currentRate + [decimal]0.01)).Price
        NoBorrow=(Get-Scenario $id $currentRate -NoBorrow).Price
        Freeze=(Get-Scenario $id $currentRate -Freeze).Price
        PVExplicit=$value.PVYears; PVTerminal=$value.PVTerminal
        TerminalNOPAT=$value.TerminalNOPAT; TerminalNetIncome=$value.TerminalNI
        TerminalInvestment=$value.TerminalInvestment; TerminalOwner=$value.TerminalOwner
        TerminalR=$value.TerminalRate; ReinvestmentRate=$g/$value.TerminalRate
    }
}
$liquidation = Get-Distress
$weighted = Get-Weighted $currentRate
$prob = $distressProbability
foreach ($id in $cases.Keys) { $prob += $cases[$id].Probability }
if ($prob -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }
Write-Output "r=$currentRate g=$g shares=$shares September IC=$sepIC L=$L excess=$baseExcess cash bridge=$stubCash opening IC=$startIC debt=$startDebt"
Write-Output "Q4 revenue=$q4Rev EBIT=$q4Ebit calendar stub=$remainingQ4 CY27 weight=$remainingNextYear"
Write-Output "D pool=$(Display $liquidation.Pool) claims=$(Display $liquidation.Claims) shortfall=$(Display $liquidation.Deficit) raw/share=$(Display $liquidation.Unfloored)"
foreach ($result in $results) {
    Write-Output "$($result.ID) | $($result.PricE.ToString('0.00')) | $(Display $result.Minus100) | $(Display $result.Plus100) | $(Display $result.NoBorrow) | $(Display $result.Freeze) | PV explicit $(Display $result.PVExplicit) | PV terminal $(Display $result.PVTerminal)"
    $base[$result.ID].Schedule | Select-Object Year, @{n='Sales';e={Display $_.Sales}}, @{n='EBIT';e={Display $_.EBIT}}, @{n='Tax';e={Display $_.Tax}}, @{n='FCFE';e={Display $_.FCFE}} | Format-Table -AutoSize | Out-String | Write-Output
}
Write-Output "Weighted value $(Display $weighted)"
if ($Export) {
    $results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
    foreach ($id in $cases.Keys) {
        $base[$id].Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    }
    $rangeResults = foreach ($key in $ranges.Keys) {
        $test = @{}
        foreach ($existing in $Override.Keys) { $test[$existing] = $Override[$existing] }
        $test[$key] = $ranges[$key][0]
        $low = & $PSCommandPath -Override $test -Quiet
        $test[$key] = $ranges[$key][1]
        $high = & $PSCommandPath -Override $test -Quiet
        [pscustomobject]@{ Key=$key; Lower=$ranges[$key][0]; Upper=$ranges[$key][1]; ValueAtLower=$low; ValueAtUpper=$high; Spread=[Math]::Abs($high-$low) }
    }
    $rangeResults | Sort-Object Spread -Descending | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv')
}

