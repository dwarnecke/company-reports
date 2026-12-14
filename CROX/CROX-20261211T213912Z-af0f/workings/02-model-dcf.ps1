param(
    [ValidateSet('all','baseline','schedules','summary','evidence')]
    [string]$Section = 'all',
    [switch]$Original
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# 2026-12-11. USD millions, pairs in millions and prices in USD per pair.
# Treasury table, latest observed 2026-12-10; Damodaran homepage, 2026-12-01 adjusted payout ERP.
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$discount = $treasury + $erp
$shares = [decimal]46.266039
$cashSept = [decimal]163.457
$operatingCash = [decimal]120
$debtSept = [decimal]1313
$goodwill = [decimal]404.630
$nonAmortizingIP = [decimal]1145.955
$finiteIP = [decimal]166.094
$plantSept = [decimal]240.778
$otherOperating = [decimal]55.175 - [decimal]6.926
$septAccounts = [decimal[]]@(355.022,413.030,93.190,272.506,266.533)
$dec25Accounts = [decimal[]]@(278.191,368.687,75.869,266.090,300.959)
$dec24Accounts = [decimal[]]@(257.657,356.254,73.827,264.901,298.068)
$fiscal24Other = [decimal]24.207 - [decimal]3.948
$fiscal24Plant = [decimal]244.335
$fiscal24IP = [decimal]1777.080
$fiscal24Goodwill = [decimal]711.491
$fy25BrandImpairment = [decimal]737
$fy25Ebit = [decimal]149.515
$fy25AllImpairment = [decimal]738.115
$fy24Ebit = [decimal]1021.911
$fy24Impairment = [decimal]24.082
$historicalTax = [decimal]0.23
# Skechers FY2024 Form 10-K, consolidated balance sheets and operations.
$skx24OperatingAssets = [decimal[]]@(990.558,98.499,1919.386,205.994,1834.930,94.494,126.270)
$skx23OperatingAssets = [decimal[]]@(860.300,82.253,1525.409,222.137,1506.690,101.230,136.086)
$skx24OperatingLiab = [decimal[]]@(1241.838,330.251,123.122)
$skx23OperatingLiab = [decimal[]]@(1008.001,320.105,122.794)
$skxCashFloat = [decimal]180
$skxEbit = [decimal]904.257
$skxPretax = [decimal]877.749
$skxTax = [decimal]148.136
$fiscal25Plant = [decimal]238.191
$fiscal25IP = [decimal]1324.680
$fiscal25Goodwill = [decimal]404.689
$fiscal25Other = [decimal]44.027 - [decimal]3.322
$annual26StubElapsed = [decimal]72 / 92
$annual26StubRemaining = 1 - $annual26StubElapsed
$actualNineMonthRevenue = [decimal[]]@(2640.574,502.934)
$actual4Q25Revenue = [decimal[]]@(768.380,189.260)
$guidanceQ4Growth = [decimal[]]@(0.07,0.11)
$capexFY26 = [decimal]75
$capex9M26 = [decimal]53.615
$quarterDA = [decimal]21
$quarterFiniteAmortization = [decimal]4.3
$quarterPretaxInterest = [decimal]18.8
# Normalized fourth quarter 2026 seasonal costs, guided revenue and the late-2025 brand mix.
$quarterCogsRatio = [decimal[]]@(0.410,0.570)
$quarterSgaRatio = [decimal[]]@(0.316,0.365)
$quarterCorporate = [decimal]80
$nextFourthQuarterCapexShare = [decimal]0.285
$gcRecoveryPeriod = 3
$cyclePriceFactor = [decimal]0.97
$preFade = 7
$amortization = [decimal]17
$baseCases = @{
    G = [decimal]0.025
    Core2027 = [decimal]0.04
    Hey2027 = [decimal]0.02
    CorePrice = [decimal]31
    CoreLanded = [decimal]12.39
    CoreDtc = [decimal]0.105
    CorePairs = [decimal]179
    MatureTax = [decimal]0.23
    EarlyTax = [decimal]0.185
    TerminalReturn = [decimal]0.14
    NormalInventory = [decimal]0.22
    CapitalSpend = [decimal]0.0175
    LegacyTax = [decimal]120
    CashIncrement = [decimal]0
    Refinancing = [decimal]0.060
    ErosionPrice = [decimal]23
    HeyReorderPairs = [decimal]37.15
    CoreFixed = [decimal]681
    CorporateFixed = [decimal]342
    CoreMarketing = [decimal]0.071
    TangibleDA = [decimal]0.0145
    CyclePairs = [decimal]0.88
    ErosionPairs = [decimal]95.8
    ErosionDelever = [decimal]500
    HeyPrice = [decimal]36
}
$finalCases = $baseCases.Clone()
# New evidence. 2026 Crocs H1 DTC expenses and Amazon fees; BLS long-run footwear price series and UN demographics.
$finalCases.CoreDtc = [decimal]0.115
$finalCases.G = [decimal]0.0225

$bounds = [ordered]@{
    G = [decimal[]]@(0.0175,0.0325)
    Core2027 = [decimal[]]@(0.02,0.06)
    Hey2027 = [decimal[]]@(-0.03,0.06)
    CorePrice = [decimal[]]@(28.8,33.0)
    CoreLanded = [decimal[]]@(11.65,13.65)
    CoreDtc = [decimal[]]@(0.088,0.137)
    CorePairs = [decimal[]]@(163,200)
    MatureTax = [decimal[]]@(0.19,0.275)
    EarlyTax = [decimal[]]@(0.155,0.225)
    TerminalReturn = [decimal[]]@(0.105,0.20)
    NormalInventory = [decimal[]]@(0.19,0.27)
    CapitalSpend = [decimal[]]@(0.0145,0.0230)
    LegacyTax = [decimal[]]@(0,642.2)
    CashIncrement = [decimal[]]@(0,75)
    Refinancing = [decimal[]]@(0.049,0.080)
    ErosionPrice = [decimal[]]@(20.8,25.0)
    HeyReorderPairs = [decimal[]]@(30,43)
    CoreFixed = [decimal[]]@(641,730)
    CorporateFixed = [decimal[]]@(310,377)
    CoreMarketing = [decimal[]]@(0.064,0.080)
    TangibleDA = [decimal[]]@(0.0127,0.0168)
    CyclePairs = [decimal[]]@(0.83,0.92)
    ErosionPairs = [decimal[]]@(85,115)
    ErosionDelever = [decimal[]]@(430,550)
    HeyPrice = [decimal[]]@(32,40)
}
$scenarios = [ordered]@{
    A = @{Name='Durable Franchise'; Probability=[decimal]0.50; Premium=$true; Core='A'; Hey='A'; Size5=5000; Size10=6250}
    B = @{Name='Global Adoption'; Probability=[decimal]0.20; Premium=$true; Core='B'; Hey='B'; Size5=6000; Size10=9000}
    C = @{Name='Preference Erosion'; Probability=[decimal]0.20; Premium=$false; Core='C'; Hey='C'; Size5=2750; Size10=2650}
    D = @{Name='Repeat Reorders'; Probability=[decimal]0.09; Premium=$true; Core='A'; Hey='D'; Size5=5450; Size10=7000}
    E = @{Name='Creditor Restructuring'; Probability=[decimal]0.01}
}
# P1 pairs are bridged from fiscal periods. P3 is generated from P2 by the cycle factors.
# Landed is factory + duty + inbound/fulfillment per pair; Fixed includes brand payroll, nonvariable store and other overhead.
$core = @{
    A = @{
        Units=[decimal[]]@(0,139,0,136,154,161.5,169.5,173,176.5,179)
        Price=[decimal[]]@(26.50,27.40,0,27.40,28.50,29,29.45,30,30.40,31)
        Landed=[decimal[]]@(10.15,10.46,11.03,10.62,10.88,11.12,11.51,11.92,12.21,12.39)
        Fixed=[decimal[]]@(487,498,500,515,547,575,600,631,655,681)
        Marketing=[decimal[]]@(.070,.069,.068,.067,.067,.067,.068,.069,.070,.071)
        Foreign=[decimal[]]@(.54,.56,.56,.57,.59,.61,.62,.63,.64,.65)
        DomesticDtc=[decimal[]]@(.57,.58,.58,.58,.60,.60,.61,.61,.62,.62)
        ForeignDtc=[decimal[]]@(.33,.35,.36,.38,.40,.42,.44,.45,.46,.47)
    }
    B = @{
        Units=[decimal[]]@(0,147,0,151,182.5,206,225,236,243,249)
        Price=[decimal[]]@(26.50,27.50,0,27.90,28.80,29.50,30.25,30.90,31.40,32)
        Landed=[decimal[]]@(10.15,10.42,10.94,10.73,11.01,11.26,11.59,12.03,12.35,12.65)
        Fixed=[decimal[]]@(487,516,527,551,609,676,739,815,879,939)
        Marketing=[decimal[]]@(.070,.072,.072,.072,.071,.070,.070,.071,.072,.073)
        Foreign=[decimal[]]@(.54,.59,.59,.63,.66,.69,.71,.73,.74,.75)
        DomesticDtc=[decimal[]]@(.57,.58,.59,.59,.60,.61,.62,.62,.62,.62)
        ForeignDtc=[decimal[]]@(.33,.38,.39,.42,.45,.47,.48,.49,.50,.51)
    }
    C = @{
        Units=[decimal[]]@(0,114,0,99,96,94,94.5,94.8,95,95.8)
        Price=[decimal[]]@(26.50,24.90,0,23.50,23.40,23.15,22.95,22.90,22.90,23)
        Landed=[decimal[]]@(10.15,10.45,10.84,10.85,10.94,11.05,11.10,11.12,11.16,11.20)
        Fixed=[decimal[]]@(487,491,458,435,414,395,383,376,373,372)
        Marketing=[decimal[]]@(.070,.080,.077,.073,.069,.065,.063,.062,.062,.062)
        Foreign=[decimal[]]@(.54,.56,.56,.57,.58,.58,.58,.58,.58,.58)
        DomesticDtc=[decimal[]]@(.57,.53,.52,.49,.47,.46,.45,.44,.44,.44)
        ForeignDtc=[decimal[]]@(.33,.33,.34,.34,.34,.34,.34,.34,.34,.34)
    }
}
$hey = @{
    A = @{
        Units=[decimal[]]@(0,21.5,0,19,18,18.5,19.1,19.3,19.4,19.45)
        Price=[decimal[]]@(32.70,33.20,0,33.40,34,34.60,35.10,35.40,35.70,36)
        Landed=[decimal[]]@(17.65,18.05,18.80,18.35,18.65,19.00,19.40,19.65,19.85,20.05)
        Fixed=[decimal[]]@(120,119,117,115,111,113,116,119,122,125)
        Marketing=[decimal[]]@(.075,.074,.071,.069,.069,.069,.069,.069,.069,.069)
        Dtc=[decimal[]]@(.44,.44,.45,.45,.46,.47,.48,.48,.49,.49)
    }
    B = @{
        Units=[decimal[]]@(0,22.4,0,20.7,22,24,26,27.2,28.4,29.2)
        Price=[decimal[]]@(32.70,33.30,0,33.80,34.20,34.60,35.10,35.40,35.70,36)
        Landed=[decimal[]]@(17.65,18.05,18.80,18.35,18.65,18.96,19.32,19.59,19.78,20.00)
        Fixed=[decimal[]]@(120,122,120,122,126,135,147,155,159,165)
        Marketing=[decimal[]]@(.075,.076,.074,.074,.074,.074,.074,.074,.074,.074)
        Dtc=[decimal[]]@(.44,.45,.46,.46,.47,.47,.47,.48,.48,.49)
    }
    C = @{
        Units=[decimal[]]@(0,20.5,0,17,16.4,15.8,15.4,15.2,15,15)
        Price=[decimal[]]@(32.70,32.10,0,31,30.90,30.50,30.20,30,30,30)
        Landed=[decimal[]]@(17.65,17.90,18.50,17.75,17.45,17.30,17.15,17.10,17.15,17.20)
        Fixed=[decimal[]]@(120,120,115,104,100,96,94,91,89,89)
        Marketing=[decimal[]]@(.075,.077,.072,.068,.064,.062,.060,.059,.058,.058)
        Dtc=[decimal[]]@(.44,.41,.40,.40,.41,.40,.39,.39,.38,.38)
    }
    D = @{
        Units=[decimal[]]@(0,24,0,27,29.2,31,33,34.4,35.8,37.15)
        Price=[decimal[]]@(32.70,33.80,0,34.80,36,36.60,37.20,37.80,38.40,39)
        Landed=[decimal[]]@(17.65,18.10,18.80,18.25,18.40,18.65,19.08,19.45,19.75,20.05)
        Fixed=[decimal[]]@(120,133,136,149,162,172,182,190,201,213)
        Marketing=[decimal[]]@(.075,.085,.083,.081,.080,.079,.078,.078,.078,.078)
        Dtc=[decimal[]]@(.44,.45,.45,.46,.46,.47,.48,.48,.49,.49)
    }
}
$corpFixed = @{
    A=[decimal[]]@(249,251,251,260,271,281,294,310,326,342)
    B=[decimal[]]@(249,260,277,287,303,324,345,369,391,415)
    C=[decimal[]]@(249,250,234,221,208,196,189,183,180,178)
    D=[decimal[]]@(249,252,252,264,276,287,301,318,335,352)
}
$capexRates = @{
    A=[decimal[]]@(.0185,.0190,.0130,.0180,.0185,.0190,.0190,.0183,.0178,.0175)
    B=[decimal[]]@(.0185,.0210,.0170,.0230,.0240,.0240,.0220,.0205,.0195,.0185)
    C=[decimal[]]@(.0185,.0150,.0120,.0115,.0120,.0130,.0140,.0145,.0150,.0150)
    D=[decimal[]]@(.0185,.0195,.0140,.0195,.0200,.0200,.0200,.0194,.0185,.0180)
}
$coreSensitivityWeight = [decimal[]]@(0,.14,.14,.28,.43,.56,.68,.79,.9,1)
$inventoryCycle = [decimal[]]@(0,0,.070,.025,.003,0,0,0,0,0)
$taxFade = [decimal[]]@(0,0,0,.22,.33,.44,.56,.67,.78,1)
$baseInterest = [decimal[]]@(.056,.0565,.058,.060,.060,.060,.060,.060,.060,.060)
$erosionCreditSpread = [decimal[]]@(0,.005,.017,.018,.018,.015,.013,.011,.010,.010)
$erosionExit = [decimal[]]@(0,16,44,36,18,9,3,0,0,0)

# E at the 2029 funding break. Operating assets above book are priced separately from accounting goodwill.
$distressGross = [ordered]@{Cash=75;Receivables=231;Inventory=165;Equipment=108;BrandsAndCustomerRights=550;Other=15}
$distressClaims = [ordered]@{PrimingAdminAndLease=110;SecuredTermAndDraw=613;SeniorNotes=700;SuppliersPayrollOther=400;NetTaxClaims=120}

function Get-WorkingCapital([decimal[]]$Accounts) {
    $Accounts[0] + $Accounts[1] + $Accounts[2] - $Accounts[3] - $Accounts[4]
}

function Get-DiscountFactor([decimal]$Rate,[int]$Period) {
    $factor = [decimal]1
    $oneYearFactor = [decimal]1 / (1 + $Rate)
    for ($year = 0; $year -lt $Period; $year++) { $factor *= $oneYearFactor }
    $factor
}

function Get-Blend([decimal]$Opening,[decimal]$Ending,[decimal]$Weight) {
    $Opening + ($Ending - $Opening) * $Weight
}

if ([decimal]::Round(([decimal]100 * (Get-DiscountFactor ([decimal]0.10) 2)),2) -ne [decimal]82.64) {
    throw 'Discount factor self-test failed.'
}
$septNwc = Get-WorkingCapital $septAccounts
$septCapital = $operatingCash + $septNwc + $plantSept + $nonAmortizingIP + $finiteIP + $goodwill + $otherOperating
$debtShare = $debtSept / $septCapital
$guidanceQ4 = [decimal[]]@(0,0)
$fiscal26 = [decimal[]]@(0,0)
$fiscal27 = [decimal[]]@(0,0)
$periodOne = [decimal[]]@(0,0)
for ($i = 0; $i -lt 2; $i++) {
    $guidanceQ4[$i] = $actual4Q25Revenue[$i] * (1 + $guidanceQ4Growth[$i])
    $fiscal26[$i] = $actualNineMonthRevenue[$i] + $guidanceQ4[$i]
    $growth = if ($i -eq 0) { $baseCases.Core2027 } else { $baseCases.Hey2027 }
    $fiscal27[$i] = $fiscal26[$i] * (1 + $growth)
    $periodOne[$i] = $fiscal27[$i] - $guidanceQ4[$i] * $growth * $annual26StubRemaining
}
$quarterRevenue = $guidanceQ4[0] + $guidanceQ4[1]
$quarterEbit = $guidanceQ4[0] * (1 - $quarterCogsRatio[0] - $quarterSgaRatio[0]) +
    $guidanceQ4[1] * (1 - $quarterCogsRatio[1] - $quarterSgaRatio[1]) - $quarterCorporate
$fullYear26 = $fiscal26[0] + $fiscal26[1]
$fullYear25 = [decimal]4040.647
$yearEndAccounts = [decimal[]]@($dec25Accounts | ForEach-Object { $_ * $fullYear26 / $fullYear25 })
$openingAccounts = [decimal[]]@(0,0,0,0,0)
for ($i = 0; $i -lt 5; $i++) { $openingAccounts[$i] = Get-Blend $septAccounts[$i] $yearEndAccounts[$i] $annual26StubElapsed }
$openingNwc = Get-WorkingCapital $openingAccounts
$openingFinite = $finiteIP - $quarterFiniteAmortization * $annual26StubElapsed
$q4Capex = $capexFY26 - $capex9M26
$openingPlant = $plantSept + ($q4Capex - $quarterDA + $quarterFiniteAmortization) * $annual26StubElapsed
$openingCapital = $operatingCash + $openingNwc + $openingFinite + $openingPlant + $nonAmortizingIP + $goodwill + $otherOperating

function Get-FootwearChannels([decimal]$Units,[decimal]$Asp,[decimal]$ForeignMix,[decimal]$DomesticDtc,[decimal]$ForeignDtc) {
    $domesticPairs = $Units * (1 - $ForeignMix)
    $foreignPairs = $Units * $ForeignMix
    $pairCounts = [decimal[]]@(($domesticPairs * (1 - $DomesticDtc)), ($domesticPairs * $DomesticDtc),
        ($foreignPairs * (1 - $ForeignDtc)), ($foreignPairs * $ForeignDtc))
    $relativePrices = [decimal[]]@(1,1.50,1.06,1.59)
    $weighted = [decimal]0
    for ($channel = 0; $channel -lt 4; $channel++) { $weighted += $pairCounts[$channel] * $relativePrices[$channel] }
    $priceIndex = $Units * $Asp / $weighted
    $sales = [decimal[]]@(0,0,0,0)
    for ($channel = 0; $channel -lt 4; $channel++) { $sales[$channel] = $pairCounts[$channel] * $relativePrices[$channel] * $priceIndex }
    [pscustomobject]@{ DomesticWholesale=$sales[0];DomesticDtc=$sales[1];InternationalWholesale=$sales[2];InternationalDtc=$sales[3] }
}
function Get-Result([string]$Id,$Assumptions,[decimal]$Rate,[bool]$NoBorrowing,[bool]$Freeze) {
    $case = $scenarios[$Id]
    if ($Id -eq 'E') {
        $gross = [decimal]0
        $claims = [decimal]0
        foreach ($asset in $distressGross.Values) { $gross += [decimal]$asset }
        foreach ($claim in $distressClaims.Values) { $claims += [decimal]$claim }
        $grossEquity = ($gross - $claims) * (Get-DiscountFactor $Rate $gcRecoveryPeriod)
        return [pscustomobject]@{
            Id=$Id; Unfloored=$grossEquity/$shares; Value=[Math]::Max([decimal]0,($grossEquity/$shares)); GrossRecovery=$gross; Claims=$claims
            PVExplicit=[decimal]0; PVTerminal=[decimal]0; EstateRaw=$gross-$claims
        }
    }

    $coreSeries = $core[$case.Core]
    $heySeries = $hey[$case.Hey]
    $periodOneCore = $periodOne[0] + ($fiscal26[0] - $guidanceQ4[0]*$annual26StubRemaining) * ($Assumptions.Core2027 - $baseCases.Core2027)
    $periodOneHey = $periodOne[1] + ($fiscal26[1] - $guidanceQ4[1]*$annual26StubRemaining) * ($Assumptions.Hey2027 - $baseCases.Hey2027)
    $fullFY27Revenue = $fiscal26[0]*(1 + $Assumptions.Core2027) + $fiscal26[1]*(1 + $Assumptions.Hey2027)
    $activeDebtShare = if ($NoBorrowing) { [decimal]0 } else { $debtShare }
    $rows = [System.Collections.Generic.List[object]]::new()
    $debt = $debtSept
    $nwc = $openingNwc
    $plant = $openingPlant
    $finite = $openingFinite
    $operatingEquity = $openingCapital - $debt
    $marketValue = [decimal]0
    $factor = [decimal]1
    $oneYearFactor = [decimal]1 / (1 + $Rate)

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $weight = $coreSensitivityWeight[$i]
        $corePrice = $coreSeries.Price[$i]
        $heyPrice = $heySeries.Price[$i]
        $coreUnits = $coreSeries.Units[$i]
        $heyUnits = $heySeries.Units[$i]
        if ($year -eq 1) {
            $coreUnits = $periodOneCore / $corePrice
            $heyUnits = $periodOneHey / $heyPrice
        } elseif ($year -eq 3) {
            $prior = $rows[$i-1]
            $coreUnits = $prior.CoreUnits * $Assumptions.CyclePairs
            $corePrice = $prior.CorePrice * $cyclePriceFactor
            $heyUnits = $prior.HeyUnits * $Assumptions.CyclePairs
            $heyPrice = $prior.HeyPrice * $cyclePriceFactor
        } else {
            if ($case.Premium) {
                $corePrice += ($Assumptions.CorePrice - $baseCases.CorePrice) * $weight
                $coreUnits *= 1 + ($Assumptions.CorePairs / $baseCases.CorePairs - 1) * $weight
            } else {
                $corePrice += ($Assumptions.ErosionPrice - $baseCases.ErosionPrice) * $weight
                $coreUnits *= 1 + ($Assumptions.ErosionPairs / $baseCases.ErosionPairs - 1) * $weight
            }
            $heyPrice += ($Assumptions.HeyPrice - $baseCases.HeyPrice) * $weight
            if ($Id -eq 'D') {
                $heyUnits *= 1 + ($Assumptions.HeyReorderPairs / $baseCases.HeyReorderPairs - 1) * $weight
            }
        }
        $coreRevenue = $coreUnits * $corePrice
        $heyRevenue = $heyUnits * $heyPrice
        $revenue = $coreRevenue + $heyRevenue
        $channels = Get-FootwearChannels $coreUnits $corePrice $coreSeries.Foreign[$i] $coreSeries.DomesticDtc[$i] $coreSeries.ForeignDtc[$i]
        $coreDtcRevenue = $channels.DomesticDtc + $channels.InternationalDtc
        $heyDtcRevenue = $heyUnits * $heySeries.Dtc[$i] * [decimal]1.42 * $heyPrice / (1 + $heySeries.Dtc[$i] * [decimal]0.42)
        $wholeCore = $coreRevenue - $coreDtcRevenue
        $wholeHey = $heyRevenue - $heyDtcRevenue
        $dtcShare = ($coreDtcRevenue + $heyDtcRevenue) / $revenue

        $coreLanded = $coreSeries.Landed[$i]
        if ($case.Premium) { $coreLanded += ($Assumptions.CoreLanded - $baseCases.CoreLanded) * $weight }
        $coreCogs = $coreUnits * $coreLanded
        $heyCogs = $heyUnits * $heySeries.Landed[$i]
        $coreDtcExpenseRate = Get-Blend $baseCases.CoreDtc $Assumptions.CoreDtc ([decimal]0.35 + [decimal]0.65 * $weight)
        $fixedBrand = $coreSeries.Fixed[$i] * (1 + ($Assumptions.CoreFixed/$baseCases.CoreFixed-1)*$weight)
        $marketing = $coreSeries.Marketing[$i] + ($Assumptions.CoreMarketing - $baseCases.CoreMarketing)*$weight
        $coreSga = $fixedBrand + $coreDtcRevenue * $coreDtcExpenseRate + $wholeCore * [decimal]0.027 + $coreRevenue * ($marketing + [decimal]0.015)
        $heySga = $heySeries.Fixed[$i] + $heyDtcRevenue * [decimal]0.14 + $wholeHey * [decimal]0.027 + $heyRevenue * ($heySeries.Marketing[$i] + [decimal]0.010)
        if ($Id -eq 'C') { $coreSga += $erosionExit[$i] }
        $sbc = $revenue * [decimal]0.0108
        $corporate = $corpFixed[$Id][$i] * (1 + ($Assumptions.CorporateFixed/$baseCases.CorporateFixed-1)*$weight) + $revenue * [decimal]0.0077 + $sbc
        $capex = $revenue * ($capexRates[$Id][$i] + ($Assumptions.CapitalSpend - $baseCases.CapitalSpend) * ([decimal]0.25 + [decimal]0.75 * $weight))
        $finiteDA = [Math]::Min($finite,$amortization)
        $da = $revenue * (Get-Blend ([decimal]0.0150) $Assumptions.TangibleDA $weight) + $finiteDA
        if ($year -eq 1) {
            # Replace the last 20 days of fiscal 2027 with the corresponding fiscal 2026 cash period.
            $coreCogs += ($quarterCogsRatio[0] - $coreCogs / $coreRevenue) * $guidanceQ4[0] * $annual26StubRemaining
            $heyCogs += ($quarterCogsRatio[1] - $heyCogs / $heyRevenue) * $guidanceQ4[1] * $annual26StubRemaining
            $coreSga += ($quarterSgaRatio[0] - $coreSga / $coreRevenue) * $guidanceQ4[0] * $annual26StubRemaining
            $heySga += ($quarterSgaRatio[1] - $heySga / $heyRevenue) * $guidanceQ4[1] * $annual26StubRemaining
            $corporate += ($quarterCorporate - $corporate / $revenue * $quarterRevenue) * $annual26StubRemaining
            $fiscal27Capex = $capex / $revenue * $fullFY27Revenue
            $capex = $fiscal27Capex + ($q4Capex - $nextFourthQuarterCapexShare * $fiscal27Capex) * $annual26StubRemaining
            $da += ($quarterDA - $da / $revenue * $quarterRevenue) * $annual26StubRemaining
        }
        $frozen = $Freeze -and $year -gt $preFade
        if ($frozen) {
            $reference = $rows[$preFade-1]
            $coreCogs = $revenue * $reference.CoreCogs / $reference.Revenue
            $heyCogs = $revenue * $reference.HeyCogs / $reference.Revenue
            $coreSga = $revenue * $reference.CoreSga / $reference.Revenue
            $heySga = $revenue * $reference.HeySga / $reference.Revenue
            $corporate = $revenue * $reference.Corporate / $reference.Revenue
            $capex = $revenue * $reference.Capex / $reference.Revenue
            $da = $revenue * $reference.DA / $reference.Revenue
        }
        $cogs = $coreCogs + $heyCogs
        $ebit = $revenue - $cogs - $coreSga - $heySga - $corporate
        $interestRate = $baseInterest[$i] + ($Assumptions.Refinancing - $baseCases.Refinancing) * $weight
        if ($Id -eq 'C') { $interestRate += $erosionCreditSpread[$i] }
        $interest = $debt * $interestRate
        $pretax = $ebit - $interest
        $taxRate = Get-Blend $Assumptions.EarlyTax $Assumptions.MatureTax $taxFade[$i]
        $legacy = if ($year -eq 4) { $Assumptions.LegacyTax } else { [decimal]0 }
        $tax = [Math]::Max([decimal]0,$pretax) * $taxRate
        $netIncome = $pretax - $tax - $legacy

        $receivables = $revenue * ([decimal]0.065 + ([decimal]0.56 - $dtcShare) * [decimal]0.060 + $inventoryCycle[$i] * [decimal]0.19)
        $inventory = $cogs * ($Assumptions.NormalInventory + $inventoryCycle[$i] + $(if ($Id -eq 'B') { $weight * [decimal]0.015 } else { [decimal]0 }))
        $otherCurrent = $revenue * [decimal]0.019
        $payables = $cogs * [decimal]0.155
        $accruals = $revenue * [decimal]0.075
        if ($frozen) {
            $receivables = $revenue * $reference.AR / $reference.Revenue
            $inventory = $revenue * $reference.Inventory / $reference.Revenue
            $otherCurrent = $revenue * $reference.OtherCurrent / $reference.Revenue
            $payables = $revenue * $reference.AP / $reference.Revenue
            $accruals = $revenue * $reference.Accruals / $reference.Revenue
        }
        $endNwc = $receivables + $inventory + $otherCurrent - $payables - $accruals
        $deltaNwc = $endNwc - $nwc
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $deltaNwc + $otherReinvestment
        $newDebt = $activeDebtShare * $netInvestment
        if ($Id -eq 'C' -and $year -le 2) {
            # Preserve lender headroom through voluntary secured prepayments, even without new borrowing.
            $newDebt -= $Assumptions.ErosionDelever / 2
        }
        $owner = $netIncome + $da - $capex - $deltaNwc - $otherReinvestment + $newDebt

        $finite -= $finiteDA
        $plant += $capex - ($da - $finiteDA)
        $endDebt = $debt + $newDebt
        $operatingEquity += $netIncome - $owner
        $investedCapital = $operatingCash + $endNwc + $plant + $finite + $nonAmortizingIP + $goodwill + $otherOperating
        $balanceError = $investedCapital - $endDebt - $operatingEquity
        if ([Math]::Abs($balanceError) -gt [decimal]0.000001) { throw "Unbalanced: $Id P$year" }
        if ($plant -lt 0 -or $finite -lt 0 -or $endDebt -lt 0) { throw "Negative asset/debt ledger: $Id P$year" }

        $factor *= $oneYearFactor
        $pv = $owner * $factor
        $marketValue += $pv
        $priorRevenue = if ($year -eq 1) { $fullYear26 } else { $rows[$i-1].Revenue }
        $rows.Add([pscustomobject]@{
            Year=$year;Revenue=$revenue;Growth=$revenue/$priorRevenue-1;CoreUnits=$coreUnits;CorePrice=$corePrice;CoreRevenue=$coreRevenue
            HeyUnits=$heyUnits;HeyPrice=$heyPrice;HeyRevenue=$heyRevenue;NCW=$channels.DomesticWholesale;NCD=$channels.DomesticDtc
            ICW=$channels.InternationalWholesale;ICD=$channels.InternationalDtc;HeyDtc=$heyDtcRevenue
            CoreCogs=$coreCogs;HeyCogs=$heyCogs;CoreSga=$coreSga;HeySga=$heySga;Corporate=$corporate;Sbc=$sbc
            EBIT=$ebit;Margin=$ebit/$revenue;OpenDebt=$debt;Interest=$interest;Tax=$tax;Legacy=$legacy;NI=$netIncome
            DA=$da;Capex=$capex;DeltaNwc=$deltaNwc;OtherReinvestment=$otherReinvestment;NetInvestment=$netInvestment
            NewDebt=$newDebt;Owner=$owner;Discount=$factor;PV=$pv;AR=$receivables;Inventory=$inventory;OtherCurrent=$otherCurrent
            AP=$payables;Accruals=$accruals;NWC=$endNwc;Plant=$plant;Finite=$finite;EndDebt=$endDebt;Equity=$operatingEquity
            Capital=$investedCapital;Rate=$interestRate;TaxRate=$taxRate;BalanceError=$balanceError
        })
        $debt = $endDebt
        $nwc = $endNwc
    }

    $last = $rows[$rows.Count-1]
    $g = $Assumptions.G
    $newReturn = if ($case.Premium) { $Assumptions.TerminalReturn } else { $Rate }
    if ($Rate -le $g -or $newReturn -le 0) { throw 'Invalid terminal rate.' }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalNopat = $terminalEbit * (1 - $last.TaxRate)
    $terminalInterest = $debt * $last.Rate
    $terminalTax = [Math]::Max([decimal]0,($terminalEbit - $terminalInterest)) * $last.TaxRate
    $terminalNetIncome = $terminalEbit - $terminalInterest - $terminalTax
    $terminalInvest = $g / $newReturn * $terminalNopat
    $terminalBorrow = $activeDebtShare * $terminalInvest
    $terminalOwner = $terminalNetIncome - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalOwner / ($Rate - $g)
    $pvTerminal = $terminalValue * $factor
    $excess = $cashSept - $operatingCash + $Assumptions.CashIncrement
    $unfloored = ($marketValue + $pvTerminal + $excess) / $shares
    $observedRatioInvestment = ($last.Capex - $last.DA) * (1 + $g) + $last.NWC * $g

    return [pscustomobject]@{
        Id=$Id;Rows=$rows;PVExplicit=$marketValue;PVTerminal=$pvTerminal;Excess=$excess;Unfloored=$unfloored
        Value=[Math]::Max([decimal]0,$unfloored);R=$newReturn;ReinvestRate=$g/$newReturn
        TerminalRevenue=$terminalRevenue;TerminalEbit=$terminalEbit;TerminalNopat=$terminalNopat;TerminalInterest=$terminalInterest
        TerminalTax=$terminalTax;TerminalNI=$terminalNetIncome;TerminalInvestment=$terminalInvest;TerminalBorrowing=$terminalBorrow
        TerminalOwner=$terminalOwner;TerminalValue=$terminalValue;TerminalCapex=$last.Capex*(1+$g);TerminalDA=$last.DA*(1+$g)
        TerminalDeltaNWC=$last.NWC*$g;TerminalResidual=$terminalInvest-$observedRatioInvestment
    }
}

function Get-Weighted($Assumptions) {
    $weighted = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $res = Get-Result $id $Assumptions $discount $false $false
        $weighted += $scenarios[$id].Probability * $res.Value
    }
    $weighted
}

function Format-Row([object[]]$Values) {
    $pieces = foreach ($value in $Values) {
        if ($value -is [decimal]) { '{0:N1}' -f $value } else { [string]$value }
    }
    '| ' + ($pieces -join ' | ') + ' |'
}
function Format-Value([decimal]$Value) { '{0:N2}' -f $Value }
function Format-Pct([decimal]$Value) { '{0:P2}' -f $Value }

$current = if ($Original) { $baseCases } else { $finalCases }
if ($Section -in @('all','baseline')) {
    "Discount: $(Format-Pct $discount); L: $(Format-Pct $debtShare); shares: $shares; opening excess cash: $($cashSept-$operatingCash+$current.CashIncrement)"
    'L decimal: {0}; g decimal: {1}' -f $debtShare,$current.G
    $ic24 = $operatingCash + (Get-WorkingCapital $dec24Accounts) + $fiscal24Plant + $fiscal24IP + $fiscal24Goodwill + $fiscal24Other
    $ic25 = $operatingCash + (Get-WorkingCapital $dec25Accounts) + $fiscal25Plant + $fiscal25IP + $fiscal25Goodwill + $fiscal25Other
    $fy25ComparableCapital = ($ic24 + $ic25 + $fy25BrandImpairment) / 2
    $skxCapital24 = $skxCashFloat
    $skxCapital23 = $skxCashFloat
    foreach ($line in $skx24OperatingAssets) { $skxCapital24 += $line }
    foreach ($line in $skx23OperatingAssets) { $skxCapital23 += $line }
    foreach ($line in $skx24OperatingLiab) { $skxCapital24 -= $line }
    foreach ($line in $skx23OperatingLiab) { $skxCapital23 -= $line }
    'Crocs invested capital FY24 {0:N3}, FY25 {1:N3}, impairment restored average {2:N3}; FY24 normalized endpoint ROIC {3:P2}; FY25 normalized ROIC {4:P2}; TTM proxy {5:P2}; Skechers normalized operating benchmark ROIC {6:P2}' -f $ic24,$ic25,$fy25ComparableCapital,
        (($fy24Ebit+$fy24Impairment)*(1-$historicalTax)/$ic24),
        (($fy25Ebit+$fy25AllImpairment)*(1-$historicalTax)/$fy25ComparableCapital),
        ([decimal]864.076*(1-$historicalTax)/(($ic25+$septCapital)/2)),
        ($skxEbit*(1-$skxTax/$skxPretax)/(($skxCapital24+$skxCapital23)/2))
    'Sept operating accounts and model starting accounts (AR, inventory, prepaids/other, AP, accruals):'
    Format-Row $septAccounts
    Format-Row $openingAccounts
    Format-Row @('Sept IC', $septCapital,'Opening WC',$openingNwc,'Opening PPE',$openingPlant,'Opening finite IP',$openingFinite,'Opening IC',$openingCapital,'Opening equity',($openingCapital-$debtSept))
    '| Revenue bridge | Crocs | HEYDUDE | Total |'
    '|---|---:|---:|---:|'
    Format-Row @('9M26 actual',$actualNineMonthRevenue[0],$actualNineMonthRevenue[1],($actualNineMonthRevenue[0]+$actualNineMonthRevenue[1]))
    Format-Row @('Q4 2025 actual',$actual4Q25Revenue[0],$actual4Q25Revenue[1],($actual4Q25Revenue[0]+$actual4Q25Revenue[1]))
    Format-Row @('Q4 2026 guidance midpoint',$guidanceQ4[0],$guidanceQ4[1],($guidanceQ4[0]+$guidanceQ4[1]))
    Format-Row @('FY2026E',$fiscal26[0],$fiscal26[1],$fullYear26)
    Format-Row @('FY2027E',$fiscal27[0],$fiscal27[1],($fiscal27[0]+$fiscal27[1]))
    Format-Row @('P1 Dec 2027',$periodOne[0],$periodOne[1],($periodOne[0]+$periodOne[1]))
    $preDateOwner = (($quarterEbit - $quarterPretaxInterest) * (1 - $current.EarlyTax) + $quarterDA - $q4Capex) * $annual26StubElapsed + $septNwc - $openingNwc
    'Q4 2026 model EBIT {0:N1}, margin {1:P2}, capex {2:N1}; pre-date illustrative cash generation {3:N1}' -f $quarterEbit,($quarterEbit/$quarterRevenue),$q4Capex,$preDateOwner
    'BLS U.S. footwear price index November 2015–November 2026 cumulative: {0:P1}' -f ([decimal]151.078/[decimal]137.649-1)
}

if ($Section -in @('all','schedules','summary')) {
    $probability = [decimal]0
    $weighted = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $outcome = Get-Result $id $current $discount $false $false
        $case = $scenarios[$id]
        $probability += $case.Probability
        $weighted += $case.Probability * $outcome.Value
        if ($Section -eq 'summary') {
            if ($id -eq 'E') {
                Format-Row @($id,$case.Name,(Format-Value $case.Probability),(Format-Value $outcome.Value),(Format-Value $outcome.Unfloored))
            } else {
                $d = $outcome.Rows
                Format-Row @($id,$case.Name,(Format-Value $case.Probability),(Format-Value $outcome.Value),(Format-Value $outcome.Unfloored),
                    $outcome.PVExplicit,$outcome.PVTerminal,$outcome.Excess,$outcome.TerminalValue,(Format-Pct $d[9].Growth),
                    (Format-Pct $d[9].Margin),(Format-Pct $outcome.R),(Format-Pct $outcome.ReinvestRate),
                    (Format-Pct ($d[4].Revenue/$case.Size5-1)),(Format-Pct ($d[9].Revenue/$case.Size10-1)))
            }
        } elseif ($Section -in @('all','schedules')) {
            "### $id. $($case.Name)"
            if ($id -eq 'E') {
                Format-Row @('E',$outcome.GrossRecovery,$outcome.Claims,$outcome.EstateRaw,(Format-Value $outcome.Unfloored),(Format-Value $outcome.Value))
                continue
            }
            ''
            '| P | Crocs pairs | Crocs ASP | Crocs sales | HEY pairs | HEY ASP | HEY sales | Total sales | Sales growth | COGS C/H | SG&A C/H | Corporate | EBIT | Margin |'
            '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($x in $outcome.Rows) {
                Format-Row @($x.Year,$x.CoreUnits,(Format-Value $x.CorePrice),$x.CoreRevenue,$x.HeyUnits,(Format-Value $x.HeyPrice),$x.HeyRevenue,
                    $x.Revenue,(Format-Pct $x.Growth),('{0:N1}/{1:N1}' -f $x.CoreCogs,$x.HeyCogs),('{0:N1}/{1:N1}' -f $x.CoreSga,$x.HeySga),
                    $x.Corporate,$x.EBIT,(Format-Pct $x.Margin))
            }
            ''
            '| P | Interest | Tax | Legacy tax | NI common | D&A | Capex | WC investment | Net borrowing | Owner CF | PV |'
            '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($x in $outcome.Rows) {
                Format-Row @($x.Year,$x.Interest,$x.Tax,$x.Legacy,$x.NI,$x.DA,$x.Capex,$x.DeltaNwc,$x.NewDebt,$x.Owner,$x.PV)
            }
            ''
            '| P | AR | Inventory | Other current | AP | Accruals | Net WC | PP&E | Finite IP | Invested capital | Debt | Operating equity |'
            '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($x in $outcome.Rows) {
                Format-Row @($x.Year,$x.AR,$x.Inventory,$x.OtherCurrent,$x.AP,$x.Accruals,$x.NWC,$x.Plant,$x.Finite,$x.Capital,$x.EndDebt,$x.Equity)
            }
            ''
            '| P | Crocs NA WH | Crocs NA DTC | Crocs intl WH | Crocs intl DTC | HEY WH | HEY DTC | SBC included |'
            '|---|---:|---:|---:|---:|---:|---:|---:|'
            foreach ($x in $outcome.Rows) {
                Format-Row @($x.Year,$x.NCW,$x.NCD,$x.ICW,$x.ICD,($x.HeyRevenue-$x.HeyDtc),$x.HeyDtc,$x.Sbc)
            }
            ''
            '| Terminal revenue | EBIT | NOPAT | Interest | Taxes | NI | Net investment | New borrowing | Owner CF | TV | PV of TV | Residual net investment |'
            '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
            Format-Row @($outcome.TerminalRevenue,$outcome.TerminalEbit,$outcome.TerminalNopat,$outcome.TerminalInterest,$outcome.TerminalTax,
                $outcome.TerminalNI,$outcome.TerminalInvestment,$outcome.TerminalBorrowing,$outcome.TerminalOwner,$outcome.TerminalValue,$outcome.PVTerminal,$outcome.TerminalResidual)
            $sampleMargin = [decimal]0
            $sampleCapex = [decimal]0
            $minCoverage = [decimal]999
            $minEbitdaCoverage = [decimal]999
            $maxCashNetDebt = [decimal]0
            foreach ($x in $outcome.Rows) {
                if ($x.Year -ge 2 -and $x.Year -le 7) {
                    $sampleMargin += $x.Margin
                    $sampleCapex += $x.Capex/$x.Revenue
                }
                $minCoverage = [Math]::Min($minCoverage,($x.EBIT/$x.Interest))
                $minEbitdaCoverage = [Math]::Min($minEbitdaCoverage,(($x.EBIT+$x.DA)/$x.Interest))
                $maxCashNetDebt = [Math]::Max($maxCashNetDebt,(($x.EndDebt-$operatingCash)/($x.EBIT+$x.DA)))
            }
            'P2–P7 simple average EBIT margin {0:P2}; capex rate {1:P2}; minimum EBIT/interest {2:N2}x' -f ($sampleMargin/6),($sampleCapex/6),$minCoverage
            'Minimum EBITDA/interest proxy {0:N2}x; maximum end net debt/EBITDA proxy {1:N2}x' -f $minEbitdaCoverage,$maxCashNetDebt
            'PV explicit {0:N1}, PV terminal {1:N1}, excess {2:N1}, raw per share {3:N2}, floored {4:N2}' -f $outcome.PVExplicit,$outcome.PVTerminal,$outcome.Excess,$outcome.Unfloored,$outcome.Value
            ''
        }
    }
    if ($probability -ne 1) { throw "Invalid probability sum: $probability" }
    'Probability-weighted value: {0:N4}' -f $weighted
}
if ($Section -in @('all','summary')) {
    '| ID | r – 100 bp | r + 100 bp | No new borrowing | Freeze P7 ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($id in $scenarios.Keys) {
        $low = Get-Result $id $current ($discount-[decimal]0.01) $false $false
        $high = Get-Result $id $current ($discount+[decimal]0.01) $false $false
        $noDebt = Get-Result $id $current $discount $true $false
        $freeze = Get-Result $id $current $discount $false $true
        Format-Row @($id,(Format-Value $low.Value),(Format-Value $high.Value),(Format-Value $noDebt.Value),(Format-Value $freeze.Value))
    }
}
if ($Section -in @('all','evidence')) {
    '| Assumption | Low input | High input | Weighted at low | Weighted at high | Absolute spread |'
    '|---|---:|---:|---:|---:|---:|'
    $tests = foreach ($key in $bounds.Keys) {
        $lowInput = $current.Clone()
        $highInput = $current.Clone()
        $lowInput[$key] = $bounds[$key][0]
        $highInput[$key] = $bounds[$key][1]
        $low = Get-Weighted $lowInput
        $high = Get-Weighted $highInput
        [pscustomobject]@{Key=$key;Low=$low;High=$high;Spread=[Math]::Abs($high-$low)}
    }
    foreach ($test in ($tests | Sort-Object Spread -Descending)) {
        $limits = $bounds[$test.Key]
        Format-Row @($test.Key,[string]$limits[0],[string]$limits[1],(Format-Value $test.Low),(Format-Value $test.High),(Format-Value $test.Spread))
    }
}










