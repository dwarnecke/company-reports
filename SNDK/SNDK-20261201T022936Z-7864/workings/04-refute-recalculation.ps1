# USD millions except per-share values. The model's disclosed driver inputs are copied below.
$ErrorActionPreference = 'Stop'
[decimal]$treasury = '0.0493' # U.S. Treasury 2026-11-30, 10 Yr par yield
[decimal]$premium = '0.0462' # Damodaran 2026-12-01 label, newest posted when retrieved
[decimal]$rate = $treasury + $premium
[decimal]$shares = '1202.314920' # Research, post-split millions
[decimal]$minimumOpeningCash = 1200
[decimal]$cashRevenueRatio = '0.024'
[decimal]$minimumLaterCash = 900
[decimal]$statutoryTax = '0.21'
[decimal]$terminalTax = '0.22'
[decimal]$interestOnDebt = '0.062'
[decimal]$cashTaxCredit1 = 30
[decimal]$cashTaxCredit2 = 15
[decimal]$stubBuybacks = 2500
[decimal]$q2Sbc = 155
[decimal]$q2VestingTaxCash = 700
[decimal]$q2Tax = '0.143'
[decimal]$q2Capex = 70
[decimal]$q2DA = 47
[decimal]$q2JVNet = 230 # Latest actual was 148, Q1 FY2027 deck slide 15.
[decimal]$q2NormalizedInterestCash = 50
[decimal]$q2RAndD = 435
[decimal]$q2GAAPOpEx = 711
[decimal]$q2GAAPGrossMargin = '0.849'
[decimal[]]$q1Sales = @(4802, 5832, 397)
[decimal[]]$q2Sales = @(5650, 6300, 450)
[decimal[]]$q2BitFactors = @(1.13, 1.06, 1.10)
$date = [datetime]'2026-11-30'
$quarter0 = [datetime]'2026-10-02'
$quarter1 = [datetime]'2027-01-01'
$fy28q2Start = [datetime]'2027-10-01'
$fy28q2End = [datetime]'2027-12-31'
# Latest 10-Q, October 2 reported balances, as filed.
$last = @{
    Cash = [decimal]5136; STInvest = [decimal]70; AR = [decimal]6585; Inventory = [decimal]3016
    OtherCurrent = [decimal]574; AP = [decimal]1285; Accruals = [decimal]776
    CustomerLiabilities = [decimal]3126; TaxReceivable = [decimal]227; TaxPayable = [decimal]1947
    PPE = [decimal]705; JV = [decimal]827; Goodwill = [decimal]4995
    OtherNonCurrent = [decimal]1370; DTA = [decimal]69; DTL = [decimal]144
    OtherLiabilities = [decimal]381; Debt = [decimal]0; TotalAssets = [decimal]25793
    TotalLiab = [decimal]7659; BookEquity = [decimal]18134
    Nanya = [decimal]2289; NanyaBasis = [decimal]970; SaleReceivable = [decimal]103
    SaleReceivableCurrent = [decimal]37; SaleInstallment = [decimal]37
}
# Estimated fiscal Q2 FY27 balance targets. The November opening is interpolated.
$q2Balances = @{
    AR = [decimal]7400; Inventory = [decimal]3220; OtherCA = [decimal]500
    AP = [decimal]1450; Accruals = [decimal]870; Customer = [decimal]3280
    TaxNet = [decimal]1400
}
# All P1 forward quarter rows after FY27 Q2 in this order:
# Datacenter Revenue, Edge Revenue, Consumer Revenue, gross margin, R&D, SG&A.
$quarterPaths = @{
    A = @(
        [decimal[]]@(6200,6125,395,0.831,449,271),
        [decimal[]]@(7000,6150,400,0.822,468,282),
        [decimal[]]@(7750,6300,425,0.810,480,295),
        [decimal[]]@(8400,6400,475,0.795,493,307)
    )
    B = @(
        [decimal[]]@(6000,5900,360,0.815,445,265),
        [decimal[]]@(6000,5250,315,0.785,451,269),
        [decimal[]]@(6000,4850,340,0.765,462,273),
        [decimal[]]@(6350,4700,365,0.746,470,280)
    )
    D = @(
        [decimal[]]@(6000,5900,360,0.815,445,265),
        [decimal[]]@(6000,5250,315,0.785,451,269),
        [decimal[]]@(5400,4200,260,0.705,460,275),
        [decimal[]]@(3900,3200,180,0.572,465,260)
    )
}
# Sequential shipment indexes for the four modeled quarters after Q2 FY27.
# Implied realization by end market is computed from each quarterly revenue and bit assumption.
$quarterBits = @{
    A = @([decimal[]]@(1.10,.94,.90),[decimal[]]@(1.13,1.04,1.03),[decimal[]]@(1.11,1.06,1.08),[decimal[]]@(1.09,1.06,1.12))
    B = @([decimal[]]@(1.09,.95,.90),[decimal[]]@(1.09,1.02,1.00),[decimal[]]@(1.09,1.02,1.12),[decimal[]]@(1.10,1.03,1.12))
    D = @([decimal[]]@(1.09,.95,.90),[decimal[]]@(1.09,1.02,1.00),[decimal[]]@(.92,.84,.89),[decimal[]]@(.78,.82,.76))
}
# Forecast-year inputs. All arrays start at P2 unless noted.
# Each volume and price row is a factor, with one row per end market.
$scenarios = [ordered]@{
    A = @{
        Name='Durable Partnerships'; Probability=[decimal]'0.40'; Growth=[decimal]'0.025'; Return=[decimal]'0.15'
        Bits=@(
            [decimal[]]@(1.20,1.19,1.16,1.13,1.11,1.09,1.08,1.07,1.06),
            [decimal[]]@(1.08,1.08,1.07,1.06,1.06,1.05,1.05,1.045,1.04),
            [decimal[]]@(1.10,1.09,1.06,1.04,1.04,1.03,1.03,1.03,1.03))
        Prices=@(
            [decimal[]]@(.74,.81,.82,.85,.89,.91,.93,.96,.97),
            [decimal[]]@(.73,.80,.83,.87,.91,.93,.95,.97,.985),
            [decimal[]]@(.78,.84,.89,.92,.94,.96,.97,.98,.99))
        UnitCost=@(
            [decimal[]]@(.97,.97,.97,.97,.97,.98,.98,.98,.99),
            [decimal[]]@(.93,.94,.95,.95,.96,.96,.97,.97,.98),
            [decimal[]]@(.95,.95,.95,.95,.96,.96,.97,.97,.98))
        Fixed=[decimal[]]@(1.05,1.05,1.04,1.04,1.035,1.03,1.03,1.025,1.025)
        GrossAdjust=[decimal[]]@(160,210,240,190,170,150,140,130,130)
        RD=[decimal[]]@(1.09,1.08,1.07,1.06,1.05,1.04,1.04,1.03,1.03)
        Cap=[decimal[]]@(.007,.008,.009,.01,.01,.01,.01,.01,.01,.01)
        DA=[decimal[]]@(.004,.0048,.0055,.0065,.0075,.008,.0085,.009,.009,.009)
        Other=[decimal[]]@(.021,.042,.050,.054,.056,.056,.055,.051,.051,.051)
        Customer=[decimal[]]@(.065,.08,.09,.10,.105,.106,.108,.108,.108,.108)
        Inv=[decimal]'.43'; AR=[decimal]'.143'; AP=[decimal]'.19'
    }
    B = @{
        Name='Competitive Repricing'; Probability=[decimal]'0.45'; Growth=[decimal]'0.022'; Return=$rate
        Bits=@(
            [decimal[]]@(1.19,1.15,1.13,1.11,1.10,1.09,1.08,1.07,1.06),
            [decimal[]]@(1.07,1.05,1.06,1.06,1.05,1.05,1.045,1.04,1.04),
            [decimal[]]@(1.08,1.09,1.06,1.04,1.04,1.03,1.03,1.03,1.03))
        Prices=@(
            [decimal[]]@(.61,.74,.76,.87,.92,.94,.95,.96,.97),
            [decimal[]]@(.60,.72,.80,.88,.92,.95,.96,.97,.985),
            [decimal[]]@(.68,.78,.86,.92,.95,.96,.97,.98,.99))
        UnitCost=@(
            [decimal[]]@(.955,.955,.956,.956,.96,.965,.97,.98,.985),
            [decimal[]]@(.93,.94,.95,.95,.96,.96,.97,.97,.98),
            [decimal[]]@(.95,.95,.95,.95,.96,.96,.97,.97,.98))
        Fixed=[decimal[]]@(1.01,1.00,1.00,1.01,1.02,1.02,1.02,1.02,1.02)
        GrossAdjust=[decimal[]]@(360,680,550,420,330,280,240,210,190)
        RD=[decimal[]]@(1.05,1.03,1.01,1.01,1.02,1.02,1.02,1.02,1.02)
        Cap=[decimal[]]@(.007,.009,.012,.013,.014,.014,.014,.014,.014,.014)
        DA=[decimal[]]@(.0045,.006,.007,.009,.0105,.0115,.012,.0125,.0125,.0125)
        Other=[decimal[]]@(.022,.041,.050,.053,.053,.052,.052,.052,.052,.052)
        Customer=[decimal[]]@(.067,.077,.065,.049,.037,.028,.022,.020,.018,.018)
        Inv=[decimal]'.49'; AR=[decimal]'.149'; AP=[decimal]'.178'
    }
    C = @{
        Name='HBF Adoption'; Probability=[decimal]'0.10'; Growth=[decimal]'0.027'; Return=[decimal]'0.13'
        HbfStacks=[decimal[]]@(0,0,0.8,1.8,3.2,4.5,5.8,6.8,7.3,7.6)
        HbfPrice=[decimal[]]@(0,0,900,850,800,760,730,705,685,670)
        HbfMargin=[decimal[]]@(0,0,.25,.35,.43,.49,.52,.54,.55,.55)
        HbfRD=[decimal[]]@(200,290,365,425,470,505,530,540,550,560)
        HbfSGA=[decimal]'.027'; Cannibalization=[decimal]'.15'
        Cap=[decimal[]]@(.009,.013,.016,.018,.019,.020,.019,.018,.017,.017)
        DA=[decimal[]]@(.0047,.0065,.0085,.0105,.012,.013,.014,.015,.015,.015)
        Other=[decimal[]]@(.025,.048,.060,.063,.063,.059,.057,.054,.054,.054)
        Customer=[decimal[]]@(.067,.077,.065,.049,.039,.033,.031,.029,.029,.029)
        Inv=[decimal]'.51'; AR=[decimal]'.149'; AP=[decimal]'.178'
    }
    D = @{
        Name='Wafer Disruption'; Probability=[decimal]'0.04'; Growth=[decimal]'0.018'; Return=$rate
        Bits=@(
            [decimal[]]@(.53,.90,1.31,1.20,1.12,1.08,1.06,1.05,1.04),
            [decimal[]]@(.56,.92,1.22,1.16,1.10,1.07,1.055,1.045,1.04),
            [decimal[]]@(.46,.94,1.18,1.13,1.08,1.06,1.04,1.035,1.03))
        Prices=@(
            [decimal[]]@(.72,.81,.84,.88,.925,.94,.96,.97,.98),
            [decimal[]]@(.70,.80,.835,.885,.91,.95,.96,.97,.985),
            [decimal[]]@(.66,.80,.84,.89,.915,.94,.96,.97,.985))
        UnitCost=@(
            [decimal[]]@(1.18,1.05,.93,.92,.92,.93,.96,.98,.985),
            [decimal[]]@(1.16,1.04,.93,.92,.92,.93,.96,.98,.985),
            [decimal[]]@(1.15,1.02,.94,.93,.92,.94,.96,.98,.985))
        Fixed=[decimal[]]@(.87,.85,.94,1,1.025,1.02,1.02,1.02,1.02)
        GrossAdjust=[decimal[]]@(1150,1300,750,480,350,275,250,220,210)
        RD=[decimal[]]@(.91,.89,.97,1,1.02,1.02,1.02,1.02,1.02)
        ExtraRD=[decimal[]]@(250,325,160,100,55,25,0,0,0)
        Cap=[decimal[]]@(.008,.015,.021,.021,.019,.017,.016,.016,.015,.015)
        DA=[decimal[]]@(.0045,.009,.011,.013,.014,.014,.014,.014,.014,.014)
        Other=[decimal[]]@(.023,.09,.10,.08,.067,.060,.050,.050,.050,.050)
        Customer=[decimal[]]@(.056,.035,.019,.02,.021,.022,.023,.025,.025,.025)
        Inv=[decimal]'.56'; AR=[decimal]'.151'; AP=[decimal]'.168'
    }
}
[decimal[]]$taxRates = @(.15,.17,.18,.19,.20,.215,.22,.22,.22,.22)
[decimal[]]$netLegacyTaxPayables = @(400,150,0,0,0,0,0,0,0,0)
[decimal[]]$costMix = @(.48,.47,.05)
[decimal]$fixedCostShare = '.22'
[decimal]$sgAndAFixedShare = '.55'
[decimal]$sgAndAFixedFactor = '1.025'
[decimal]$sbcSalesShare = '.009' # Included within gross and operating costs
[decimal]$hbfSbcSalesShare = '.012'
[decimal]$otherCapFadeP8 = '.50'
[decimal]$otherCapFadeP9 = '.75'
[decimal]$nanyaLockEndPeriod = 3
[decimal]$distressYear = 3
[decimal]$distressProbability = '.01'
# Illustrative nominal recoveries/claims at restructuring, never added to going concern.
$distressAssets = [ordered]@{
    Cash = [decimal]0; TradeReceivables = [decimal]6585 * [decimal]'.45'
    Inventory = [decimal]3016 * [decimal]'.25'; PPE = [decimal]705 * [decimal]'.35'
    JV = [decimal]827 * [decimal]'.10'; BrandAndIP = [decimal]450
    Nanya = [decimal]1100; OtherRealizations = [decimal]150
}
$distressClaims = [ordered]@{
    SecuredRescueDraw = [decimal]900; TradeAndPersonnel = [decimal]1400
    CustomerClaims = [decimal]2200; LeaseAndJVClaims = [decimal]800
    Taxes = [decimal]900; SaleAndAdministrationCosts = [decimal]350
}
$historical = @{
    FY25Equity=[decimal]9216; FY25Debt=[decimal]1849; FY25Cash=[decimal]1481; FY25Sale=[decimal]168
    FY26Equity=[decimal]15736; FY26Cash=[decimal]4762; FY26Nanya=[decimal]1777; FY26Sale=[decimal]139
    CashReserve=[decimal]900; FY26Ebit=[decimal]12389; FY26AdjEbit=[decimal]12468
    FY26Pretax=[decimal]13017; FY26Tax=[decimal]1584; FY25AdjEbit=[decimal]507
}

# Independent audit inputs from the FY2026 10-K and the October 2, 2026 10-Q.
# Revenue, COGS, EBIT, net income, D&A, capex, SBC, AR, inventory, AP, related AP,
# accrued expenses, accrued compensation, refunds, customer contracts, cash tax
# timing, other operating balance movements, Flash Ventures loans out and in.
$filed = @{
    FY26 = [decimal[]]@(20248,5776,12389,11433,149,177,232,-3640,-619,109,60,10,460,1374,1217,1370,-129,462,187)
    FY25 = [decimal[]]@(7355,5143,-1377,-1641,163,204,182,-100,-160,93,-23,-1,21,25,-11,0,-224,333,515)
    FY24 = [decimal[]]@(6663,5591,-468,-672,224,166,149,-395,314,32,21,-30,99,-38,17,0,-106,243,482)
    CurrentQuarter = [decimal[]]@(11031,1653,8780,8101,43,54,91,-1877,-318,197,89,-24,-215,97,287,403,14,151,3)
    YearAgoQuarter = [decimal[]]@(2308,1621,176,112,36,50,53,-125,172,30,86,-65,35,25,-3,-40,135,87,97)
}
[decimal]$salePresentValueDiscount = 10 # October 10-Q Note 10
[decimal]$hbfCorrectedReturn = $rate
[decimal]$rateStress = '.01'
$capacityStart = [datetime]'2026-01-29'
$capacityEnd = [datetime]'2034-12-31'
# Sandisk's January 29 Agreement to Enhance Collaboration, section 2.1.
$capacityPayments = @(
    @{ Due = [datetime]'2026-04-15'; Amount = [decimal]175 },
    @{ Due = [datetime]'2026-12-01'; Amount = [decimal]200 },
    @{ Due = [datetime]'2027-12-01'; Amount = [decimal]230 },
    @{ Due = [datetime]'2028-12-01'; Amount = [decimal]260 },
    @{ Due = [datetime]'2029-12-01'; Amount = [decimal]300 }
)
# September 9 amended loan agreement, applicable margin and section 2.13(a).
[decimal]$undrawnCommitment = 1500
[decimal]$commitmentRate = '.00175'
$commitmentEnd = [datetime]'2031-09-09'

function Total($values) {
    [decimal]$result = 0
    foreach ($value in $values) { $result += $value }
    return $result
}

function DiscountDivisor([decimal]$discountRate, [int]$years) {
    [decimal]$divisor = 1
    for ($index = 0; $index -lt $years; $index++) { $divisor *= 1 + $discountRate }
    return $divisor
}

if ([decimal]121 / (DiscountDivisor ([decimal]'.10') 2) -ne [decimal]100) {
    throw 'Two-year discount check failed.'
}

$filed.LTM = [decimal[]]@(for ($i = 0; $i -lt $filed.FY26.Count; $i++) {
    $filed.FY26[$i] + $filed.CurrentQuarter[$i] - $filed.YearAgoQuarter[$i]
})
foreach ($label in @('FY24','FY25','FY26','YearAgoQuarter','CurrentQuarter','LTM')) {
    $v = $filed[$label]
    [pscustomobject]@{
        Record = 'Historical'; Period = $label; Revenue = $v[0]; GrossProfit = $v[0]-$v[1]
        EBIT = $v[2]; NI = $v[3]; DA = $v[4]; Capex = $v[5]; SBC = $v[6]
        CoreWC = -(Total $v[7..12]); ExTaxWC = -(Total ($v[7..14] + $v[16]))
        AllWC = -(Total $v[7..16]); JV = $v[17]-$v[18]
    }
}

# The filed balance sheet provides an independent total-capital bridge.
$excessBook = $last.Cash + $last.STInvest - $minimumOpeningCash + $last.Nanya + $last.SaleReceivable
$reportedCapital = $last.TotalAssets - $last.TotalLiab + $last.Debt - $excessBook
if ($last.TotalAssets - $last.TotalLiab -ne $last.BookEquity) { throw 'Filed equity does not reconcile.' }
$leverage = $last.Debt / $reportedCapital
$daysQ2 = ($quarter1 - $quarter0).Days
$elapsed = [decimal]($date - $quarter0).Days / $daysQ2
$forwardWeight = [decimal]($quarter1 - $date).Days / $daysQ2
$lastWeight = [decimal]($date.AddYears(1) - $fy28q2Start).Days / ($fy28q2End - $fy28q2Start).Days
if ($elapsed + $forwardWeight -ne 1) { throw 'Stub timing does not reconcile.' }

$octTax = $last.TaxPayable - $last.TaxReceivable
$octOtherCurrent = $last.OtherCurrent - $last.STInvest - $last.SaleReceivableCurrent
$fixedOtherAssets = $last.Goodwill + $last.DTA + $last.OtherNonCurrent - $last.SaleReceivable + $last.SaleReceivableCurrent
$fixedOtherLiab = $last.OtherLiabilities + $last.DTL
$octWC = $minimumOpeningCash + $last.AR + $last.Inventory + $octOtherCurrent - $last.AP - $last.Accruals - $last.CustomerLiabilities - $octTax
$q2EndWC = $minimumOpeningCash + $q2Balances.AR + $q2Balances.Inventory + $q2Balances.OtherCA - $q2Balances.AP - $q2Balances.Accruals - $q2Balances.Customer - $q2Balances.TaxNet
$openingWC = $octWC + ($q2EndWC - $octWC) * $elapsed
$openingPPE = $last.PPE + ($q2Capex - $q2DA) * $elapsed
$openingJV = $last.JV + $q2JVNet * $elapsed
$openingCapital = $openingWC + $openingPPE + $openingJV + $fixedOtherAssets - $fixedOtherLiab
if ($octWC + $last.PPE + $last.JV + $fixedOtherAssets - $fixedOtherLiab -ne $reportedCapital) {
    throw 'Operating capital and filed total capital disagree.'
}

$q2Revenue = Total $q2Sales
$q2EBIT = $q2Revenue * $q2GAAPGrossMargin - $q2GAAPOpEx
$stubCash = (($q2EBIT + $q2NormalizedInterestCash) * (1-$q2Tax) + $q2Sbc + $q2DA - $q2Capex - $q2JVNet - $q2VestingTaxCash) * $elapsed - ($openingWC - $octWC) - $stubBuybacks
$liquidAssets = $last.Cash + $last.STInvest + $stubCash
$excessLiquid = $liquidAssets - $minimumOpeningCash
$nanya = $last.NanyaBasis + ($last.Nanya - $last.NanyaBasis) * (1-$statutoryTax)
$capacityDailyAmort = (Total ($capacityPayments | ForEach-Object { $_.Amount })) / ($capacityEnd - $capacityStart).Days
$capacityOctBalance = $capacityPayments[0].Amount - ($quarter0 - $capacityStart).Days * $capacityDailyAmort
$capacityNovemberAmort = ($date - $quarter0).Days * $capacityDailyAmort
$capacityOpeningBalance = $capacityOctBalance - $capacityNovemberAmort

function ExcessAssets([decimal]$discountRate, [int]$correctionStep) {
    $installment = $last.SaleInstallment
    $cash = $excessLiquid
    if ($correctionStep -ge 2) { $cash += $capacityNovemberAmort }
    if ($correctionStep -ge 4) { $installment = ($last.SaleReceivable + $salePresentValueDiscount) / 3 }
    [decimal]$salePV = 0
    foreach ($year in 1..3) { $salePV += $installment / (DiscountDivisor $discountRate $year) }
    return $cash + $nanya / (DiscountDivisor $discountRate $nanyaLockEndPeriod) + $salePV
}

[pscustomobject]@{
    Record = 'Opening'; Date = $date.ToString('yyyy-MM-dd'); Rate = $rate; DebtShare = $leverage
    ReportedCapital = $reportedCapital; OpeningCapital = $openingCapital; OpeningWC = $openingWC
    CorrectedOpeningCapital = $openingCapital - $capacityNovemberAmort
    OpeningPPE = $openingPPE; OpeningJV = $openingJV; Q2ElapsedDays = ($date-$quarter0).Days
    Q2ForwardDays = ($quarter1-$date).Days; FY28Q2IncludedDays = ($date.AddYears(1)-$fy28q2Start).Days
    StubCashMovement = $stubCash; LiquidAssets = $liquidAssets; NanyaAfterTax = $nanya
    CapacityOpeningBook = $capacityOpeningBalance; CapacityStubAmort = $capacityNovemberAmort
    ExcessOriginal = ExcessAssets $rate 0; ExcessCorrected = ExcessAssets $rate 4
}

$capital25 = $historical.FY25Equity + $historical.FY25Debt - $historical.FY25Cash + $historical.CashReserve - $historical.FY25Sale
$capital26 = $historical.FY26Equity - $historical.FY26Cash + $historical.CashReserve - $historical.FY26Nanya - $historical.FY26Sale
$tax26 = $historical.FY26Tax / $historical.FY26Pretax
[pscustomobject]@{
    Record = 'HistoricalReturns'; FY25Capital = $capital25; FY26Capital = $capital26
    FY25NormalizedOnClosing = $historical.FY25AdjEbit*(1-$statutoryTax)/$capital25
    FY26ReportedOnAverage = $historical.FY26Ebit*(1-$tax26)*2/($capital25+$capital26)
    FY26NormalizedOnAverage = $historical.FY26AdjEbit*(1-$tax26)*2/($capital25+$capital26)
}

function OperatingPath([string]$id) {
    $case = $scenarios[$id]
    $core = $case
    $quarterSource = $id
    if ($id -eq 'C') { $core = $scenarios.B; $quarterSource = 'B' }
    $initialRevenue = [decimal[]]@(0,0,0)
    [decimal]$initialCOGS = 0
    [decimal]$initialResearch = 0
    [decimal]$initialSelling = 0
    $quarters = ,([decimal[]]@($q2Sales[0],$q2Sales[1],$q2Sales[2],$q2GAAPGrossMargin,$q2RAndD,($q2GAAPOpEx-$q2RAndD))) + $quarterPaths[$quarterSource]
    $weights = @($forwardWeight,1,1,1,$lastWeight)
    foreach ($q in 0..4) {
        $row = $quarters[$q]
        $weight = $weights[$q]
        foreach ($endMarket in 0..2) { $initialRevenue[$endMarket] += $row[$endMarket] * $weight }
        $initialCOGS += (Total $row[0..2]) * (1-$row[3]) * $weight
        $initialResearch += $row[4] * $weight
        $initialSelling += $row[5] * $weight
    }
    $initialSales = Total $initialRevenue
    foreach ($i in 0..9) {
        $salesByMarket = $initialRevenue.Clone()
        $variableCost = [decimal[]]@(0,0,0)
        $fixed = $initialCOGS * $fixedCostShare
        $research = $initialResearch
        $sellingFixed = $initialSelling * $sgAndAFixedShare
        foreach ($m in 0..2) { $variableCost[$m] = ($initialCOGS - $fixed) * $costMix[$m] }
        for ($j = 0; $j -lt $i; $j++) {
            foreach ($m in 0..2) {
                $salesByMarket[$m] *= $core.Bits[$m][$j] * $core.Prices[$m][$j]
                $variableCost[$m] *= $core.Bits[$m][$j] * $core.UnitCost[$m][$j]
            }
            $fixed *= $core.Fixed[$j]
            $research *= $core.RD[$j]
            $sellingFixed *= $sgAndAFixedFactor
        }
        $coreSales = Total $salesByMarket
        $cogs = $initialCOGS
        if ($i -gt 0) { $cogs = (Total $variableCost) + $fixed + $core.GrossAdjust[$i-1] }
        $selling = $sellingFixed + ($initialSelling * (1-$sgAndAFixedShare)) * $coreSales / $initialSales
        if ($id -eq 'D' -and $i -gt 0) { $research += $case.ExtraRD[$i-1] }
        [decimal]$newProduct = 0
        if ($id -eq 'C') {
            $newProduct = $case.HbfStacks[$i] * $case.HbfPrice[$i]
            $replacement = $newProduct * $case.Cannibalization
            $cogs += $newProduct * (1 - $case.HbfMargin[$i]) - $replacement * $variableCost[0] / $salesByMarket[0]
            $salesByMarket[0] -= $replacement
            $research += $case.HbfRD[$i]
            $selling += $newProduct * $case.HbfSGA
        }
        $revenue = (Total $salesByMarket) + $newProduct
        [pscustomobject]@{
            Period = $i+1; Revenue = $revenue; COGS = $cogs; Research = $research; Selling = $selling
            EBIT = $revenue - $cogs - $research - $selling; HBF = $newProduct
            DC = $salesByMarket[0]; Edge = $salesByMarket[1]; Consumer = $salesByMarket[2]
        }
    }
}

function AuditValue([string]$id, $path, [decimal]$discountRate, [decimal]$debtShare, [bool]$freeze, [int]$correctionStep) {
    $case = $scenarios[$id]
    $g = $case.Growth
    $returnForRamps = $case.Return
    if ($id -eq 'C' -and $correctionStep -ge 1) { $returnForRamps = $hbfCorrectedReturn }
    $terminalReturn = $returnForRamps
    if ($id -in @('B','D') -or ($id -eq 'C' -and $correctionStep -ge 1)) { $terminalReturn = $discountRate }
    $lastYear = $path[9]
    $cash10 = [math]::Max($minimumLaterCash, $lastYear.Revenue * $cashRevenueRatio)
    $nonTaxWC10 = $cash10 + ($case.AR+[decimal]'.010'-[decimal]'.019'-$case.Customer[9])*$lastYear.Revenue + ($case.Inv-$case.AP)*$lastYear.COGS
    $investmentAtUnstressedR = ($lastYear.EBIT * (1+$g) * (1-$terminalTax)) * $g / $returnForRamps
    $ongoingOther = ($investmentAtUnstressedR - $nonTaxWC10*$g) / ($lastYear.Revenue*(1+$g)) - $case.Cap[9] + $case.DA[9]

    $precedingWC = $openingWC
    $plant = $openingPPE
    $venture = $openingJV
    $debt = $last.Debt
    $retainedCommon = $openingCapital - $debt
    $otherFixedAssets = $fixedOtherAssets
    [decimal]$capacityBook = 0
    if ($correctionStep -ge 2) {
        $capacityBook = $capacityOpeningBalance
        $otherFixedAssets -= $capacityOctBalance
        $retainedCommon -= $capacityNovemberAmort
    }
    [decimal]$discountedOwners = 0
    [decimal]$divisor = 1
    $rows = foreach ($i in 0..9) {
        $row = $path[$i]
        $sales = $row.Revenue
        $cogs = $row.COGS
        $rd = $row.Research
        $sga = $row.Selling
        $ebit = $row.EBIT
        $capRate = $case.Cap[$i]
        $daRate = $case.DA[$i]
        $contractRate = $case.Customer[$i]
        $cash = [math]::Max($minimumLaterCash, $sales * $cashRevenueRatio)
        if ($freeze) {
            $scale = $sales / $path[0].Revenue
            $cogs = $path[0].COGS * $scale
            $rd = $path[0].Research * $scale
            $sga = $path[0].Selling * $scale
            $ebit = $sales - $cogs - $rd - $sga
            $capRate = $case.Cap[0]
            $daRate = $case.DA[0]
            $contractRate = $case.Customer[0]
            $cash = [math]::Max($minimumLaterCash, $path[0].Revenue * $cashRevenueRatio) * $scale
        }
        $currentAssets = $cash + ($case.AR+[decimal]'.010')*$sales + $case.Inv*$cogs
        $currentLiabilities = ($contractRate+[decimal]'.019')*$sales + $case.AP*$cogs + $netLegacyTaxPayables[$i]
        $wc = $currentAssets - $currentLiabilities
        $wcInvestment = $wc - $precedingWC
        $precedingWC = $wc
        $cap = $sales * $capRate
        $da = $sales * $daRate
        [decimal]$blend = @(0,0,0,0,0,0,0,$otherCapFadeP8,$otherCapFadeP9,1)[$i]
        $other = $sales * ($case.Other[$i] * (1-$blend) + $ongoingOther * $blend)
        $periodStart = $date.AddYears($i)
        $periodEnd = $date.AddYears($i+1)
        [decimal]$capacityCash = 0
        [decimal]$capacityAmort = 0
        [decimal]$creditFee = 0
        if ($correctionStep -ge 2 -and $periodStart -lt $capacityEnd) {
            foreach ($payment in $capacityPayments) {
                if ($payment.Due -gt $periodStart -and $payment.Due -le $periodEnd) { $capacityCash += $payment.Amount }
            }
            $amortEnd = $periodEnd
            if ($amortEnd -gt $capacityEnd) { $amortEnd = $capacityEnd }
            $capacityAmort = ($amortEnd - $periodStart).Days * $capacityDailyAmort
            $capacityBook += $capacityCash - $capacityAmort
        }
        if ($correctionStep -ge 3 -and $periodStart -lt $commitmentEnd) {
            $feeEnd = $periodEnd
            if ($feeEnd -gt $commitmentEnd) { $feeEnd = $commitmentEnd }
            $creditFee = [math]::Max([decimal]0,$undrawnCommitment-$debt)*$commitmentRate*($feeEnd-$periodStart).Days/360
        }
        $plant += $cap - $da
        $venture += $other
        $pretax = $ebit - $debt*$interestOnDebt - $creditFee
        [decimal]$credit = @($cashTaxCredit1,$cashTaxCredit2,0,0,0,0,0,0,0,0)[$i]
        $income = $pretax - [math]::Max([decimal]0, $pretax*$taxRates[$i]-$credit)
        $netOther = $other + $capacityCash - $capacityAmort
        $investment = $cap + $netOther + $wcInvestment - $da
        $draw = [math]::Max(-$debt, $debtShare*$investment)
        $debt += $draw
        $owner = $income + $da - $cap - $wcInvestment - $netOther + $draw
        $retainedCommon += $income - $owner
        $assets = $currentAssets + $plant + $venture + $otherFixedAssets + $capacityBook
        $liabilities = $currentLiabilities + $fixedOtherLiab + $debt
        $gap = $assets - $liabilities - $retainedCommon
        if ([math]::Abs($gap) -gt [decimal]'.00000001') { throw "Balance check: $id $i $gap" }
        if ($row.DC + $row.Edge + $row.Consumer + $row.HBF -ne $sales) { throw "Sales check: $id $i" }
        if ([math]::Abs($sales-$cogs-$rd-$sga-$ebit) -gt [decimal]'.00000001') { throw "EBIT check: $id $i" }
        $divisor *= 1 + $discountRate
        $discountedOwners += $owner / $divisor
        [pscustomobject]@{
            Record = 'Year'; ID = $id; Year = $i+1; Date = $date.AddYears($i+1).ToString('yyyy-MM-dd')
            Sales = $sales; DC = $row.DC; HBF = $row.HBF; EBIT = $ebit; NI = $income; COGS = $cogs; RD = $rd; SGA = $sga
            Capex = $cap; DA = $da; WC = $wcInvestment; Other = $netOther; Investment = $investment
            CapacityCash = $capacityCash; CapacityAmort = $capacityAmort; CapacityBook = $capacityBook; CreditFee = $creditFee
            Draw = $draw; Owner = $owner; Assets = $assets; Liabilities = $liabilities; CommonBook = $retainedCommon
            DiscountDivisor = $divisor; BalanceGap = $gap
        }
    }
    $nopat = $rows[9].EBIT * (1+$g) * (1-$terminalTax)
    $netInvestment = $nopat * $g / $terminalReturn
    $owner11 = $nopat - $debt*$interestOnDebt*(1-$terminalTax) - $netInvestment*(1-$debtShare)
    $terminalValue = $owner11 / ($discountRate-$g)
    $excess = ExcessAssets $discountRate $correctionStep
    $raw = ($discountedOwners + $terminalValue/$divisor + $excess) / $shares
    $yearTen = $rows[9]
    $yearNine = $rows[8]
    $lastGrowth = $yearTen.Sales/$yearNine.Sales-1
    if ([math]::Abs($lastGrowth-$g) -gt [decimal]'.02') { throw "Terminal growth fade failed: $id" }
    if ([math]::Abs($capacityBook) -gt [decimal]'.00000001') { throw "Kioxia prepaid balance remains: $id" }
    return [pscustomobject]@{
        Record = 'Valuation'; ID = $id; Probability = $case.Probability; Raw = $raw; Value = [math]::Max([decimal]0,$raw)
        OtherRatio = $ongoingOther; NOPAT11 = $nopat; ReinvestmentShare = $g/$terminalReturn
        Investment11 = $netInvestment; Owner11 = $owner11; R = $terminalReturn; G = $g
        P10Growth = $lastGrowth; P10EBITMargin = $yearTen.EBIT/$yearTen.Sales
        P10GrossMargin = 1-$yearTen.COGS/$yearTen.Sales; P10RDRatio = $yearTen.RD/$yearTen.Sales
        P10SGARatio = $yearTen.SGA/$yearTen.Sales; P10DCShare = $yearTen.DC/$yearTen.Sales
        P10IncrementalEBITMargin = ($yearTen.EBIT-$yearNine.EBIT)/($yearTen.Sales-$yearNine.Sales)
        TV = $terminalValue; PVOwners = $discountedOwners; PVTV = $terminalValue/$divisor; Excess = $excess; Years = $rows
    }
}

$grossRecoveries = Total $distressAssets.Values
$claims = Total $distressClaims.Values
$surplus = $grossRecoveries - $claims
$recoveryShare = $surplus / (DiscountDivisor $rate $distressYear) / $shares
$distressBase = [math]::Max([decimal]0,$recoveryShare)
$noRescue = [math]::Max([decimal]0, ($surplus+$distressClaims.SecuredRescueDraw)/(DiscountDivisor $rate $distressYear)/$shares)
$probability = $distressProbability
$weightedBase = $distressBase * $distressProbability
$weightedHbf = $weightedBase
$weightedCapacity = $weightedBase
$weightedFee = $weightedBase
$weightedFinal = $weightedBase
$originalPeriodTen = @{}
foreach ($id in $scenarios.Keys) {
    $path = OperatingPath $id
    $original = AuditValue $id $path $rate $leverage $false 0
    $hbfOnly = AuditValue $id $path $rate $leverage $false 1
    $withCapacity = AuditValue $id $path $rate $leverage $false 2
    $withFee = AuditValue $id $path $rate $leverage $false 3
    $final = AuditValue $id $path $rate $leverage $false 4
    $lower = AuditValue $id $path ($rate-$rateStress) $leverage $false 4
    $higher = AuditValue $id $path ($rate+$rateStress) $leverage $false 4
    $noDebt = AuditValue $id $path $rate 0 $false 4
    $frozen = AuditValue $id $path $rate $leverage $true 4
    $probability += $final.Probability
    $weightedBase += $original.Probability * $original.Value
    $weightedHbf += $hbfOnly.Probability * $hbfOnly.Value
    $weightedCapacity += $withCapacity.Probability * $withCapacity.Value
    $weightedFee += $withFee.Probability * $withFee.Value
    $weightedFinal += $final.Probability * $final.Value
    $originalPeriodTen[$id] = $original.Years[9]
    $final.Years
    $final | Select-Object * -ExcludeProperty Years
    [pscustomobject]@{
        Record = 'Comparison'; ID = $id; Original = $original.Value; HbfOnly = $hbfOnly.Value; Corrected = $final.Value
        WithCapacity = $withCapacity.Value; WithFee = $withFee.Value
        Minus100 = $lower.Value; Plus100 = $higher.Value; NoBorrowing = $noDebt.Value; PreFade = $frozen.Value
        OriginalPreFade = (AuditValue $id $path $rate $leverage $true 0).Value
        OriginalInvestment11 = $original.Investment11; OriginalPVForecast = $original.PVOwners; OriginalPVTV = $original.PVTV
    }
    foreach ($oldYear in $original.Years) {
        $oldYear.Record = 'OriginalYear'
        $oldYear
    }
}
if ($probability -ne 1) { throw 'Total probability does not equal one.' }
$cTen = $originalPeriodTen.C
$bTen = $originalPeriodTen.B
[pscustomobject]@{
    Record = 'HbfMateriality'; HbfRevenueShare = $cTen.HBF/$cTen.Sales
    CMinusBEBITShare = ($cTen.EBIT-$bTen.EBIT)/$cTen.EBIT
    CMinusBInvestmentShare = ($cTen.Investment-$bTen.Investment)/$cTen.Investment
}
[pscustomobject]@{
    Record = 'Distress'; ID = 'E'; Assets = $grossRecoveries; Claims = $claims; Nominal = $surplus; Raw = $recoveryShare; Corrected = $distressBase
    Minus100 = [math]::Max([decimal]0,$surplus/(DiscountDivisor ($rate-$rateStress) $distressYear)/$shares)
    Plus100 = [math]::Max([decimal]0,$surplus/(DiscountDivisor ($rate+$rateStress) $distressYear)/$shares)
    NoBorrowing = $noRescue; PreFade = $distressBase
}
[pscustomobject]@{
    Record = 'Weighted'; Original = $weightedBase; WithHbf = $weightedHbf; Corrected = $weightedFinal
    HbfEffect = $weightedHbf-$weightedBase; CapacityEffect = $weightedCapacity-$weightedHbf
    FeeEffect = $weightedFee-$weightedCapacity; SaleEffect = $weightedFinal-$weightedFee; Probability = $probability
}
