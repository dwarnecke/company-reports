# USD millions except per-share data. All financial arithmetic uses decimal.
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
if ([decimal]'0.1' + [decimal]'0.2' -ne [decimal]'0.3') { throw 'Decimal check failed.' }
[decimal]$testFactor = 1
[decimal]$testStep = [decimal]1 / [decimal]'1.10'
foreach ($i in 1..2) { $testFactor *= $testStep }
if ([math]::Round(([decimal]121 * $testFactor),10) -ne [decimal]100) { throw 'Discount check failed.' }

function Sum-Decimal($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}
function PV-Factor([decimal]$discountRate, [int]$period) {
    [decimal]$factor = 1
    [decimal]$onePeriod = [decimal]1 / (1 + $discountRate)
    for ($step = 1; $step -le $period; $step++) { $factor *= $onePeriod }
    return $factor
}
function Get-WC($bs) {
    return $bs.OpCash + $bs.AR + $bs.Inventory + $bs.OtherCA - $bs.AP - $bs.Accruals - $bs.Customer - $bs.TaxNet
}
function Get-OpAssets($bs) {
    return $bs.OpCash + $bs.AR + $bs.Inventory + $bs.OtherCA + $bs.PPE + $bs.JV + $bs.OtherLT
}
function Get-OpLiab($bs) {
    return $bs.AP + $bs.Accruals + $bs.Customer + $bs.TaxNet + $bs.OtherLTLiab
}

$oct = @{
    OpCash=$minimumOpeningCash; AR=$last.AR; Inventory=$last.Inventory
    OtherCA=$last.OtherCurrent - $last.STInvest - $last.SaleReceivableCurrent
    AP=$last.AP; Accruals=$last.Accruals; Customer=$last.CustomerLiabilities
    TaxNet=$last.TaxPayable - $last.TaxReceivable
    PPE=$last.PPE; JV=$last.JV
    OtherLT=$last.Goodwill + $last.OtherNonCurrent - ($last.SaleReceivable - $last.SaleReceivableCurrent) + $last.DTA
    OtherLTLiab=$last.DTL + $last.OtherLiabilities
}
$octAssets = Get-OpAssets $oct
$octLiab = Get-OpLiab $oct
$investedCapital = $octAssets - $octLiab
$octExcludedBook = $last.Cash + $last.STInvest - $minimumOpeningCash + $last.Nanya + $last.SaleReceivable
if (($last.BookEquity + $last.Debt - $octExcludedBook) -ne $investedCapital) { throw 'Reported opening reconciliation failed.' }
$leverage = $last.Debt / $investedCapital

$elapsed = [decimal]($date - $quarter0).Days / [decimal]($quarter1 - $quarter0).Days
$unelapsed = 1 - $elapsed
$lastFraction = [decimal]($date.AddYears(1) - $fy28q2Start).Days / [decimal]($fy28q2End - $fy28q2Start).Days
$stubBS = $oct.Clone()
foreach ($key in $q2Balances.Keys) { $stubBS[$key] += ($q2Balances[$key] - $oct[$key]) * $elapsed }
$stubBS.PPE += ($q2Capex - $q2DA) * $elapsed
$stubBS.JV += $q2JVNet * $elapsed
$q2SalesTotal = Sum-Decimal $q2Sales
$q2EBIT = $q2SalesTotal * $q2GAAPGrossMargin - $q2GAAPOpEx
$q2Row = [decimal[]]@($q2Sales[0],$q2Sales[1],$q2Sales[2],$q2GAAPGrossMargin,$q2RAndD,($q2GAAPOpEx-$q2RAndD))
$stubWC = (Get-WC $stubBS) - (Get-WC $oct)
$stubOpCashFlow = ($q2EBIT * (1-$q2Tax) + $q2DA + $q2Sbc + $q2NormalizedInterestCash * (1-$q2Tax)) * $elapsed - $stubWC
$stubCashMove = $stubOpCashFlow - ($q2Capex + $q2JVNet + $q2VestingTaxCash) * $elapsed - $stubBuybacks
$availableCash = $last.Cash + $last.STInvest + $stubCashMove
$excessCash = $availableCash - $stubBS.OpCash
$nanyaProceeds = $last.Nanya - ($last.Nanya - $last.NanyaBasis) * $statutoryTax
function Get-Excess([decimal]$discountRate) {
    $appraisal = $excessCash + $nanyaProceeds * (PV-Factor $discountRate $nanyaLockEndPeriod)
    foreach ($period in 1..3) { $appraisal += $last.SaleInstallment * (PV-Factor $discountRate $period) }
    return $appraisal
}
$excess = Get-Excess $rate

$hist25IC = $historical.FY25Equity + $historical.FY25Debt - $historical.FY25Cash + $historical.CashReserve - $historical.FY25Sale
$hist26IC = $historical.FY26Equity - $historical.FY26Cash + $historical.CashReserve - $historical.FY26Nanya - $historical.FY26Sale
$histAverageIC = ($hist25IC + $hist26IC) / 2
$histRate = $historical.FY26Tax / $historical.FY26Pretax
[pscustomobject][ordered]@{
    DiscountRate=$rate; L=$leverage; PostSplitShares=$shares; ReportedOperatingAssetsNetTax=$octAssets
    ReportedOperatingLiabilitiesNetTax=$octLiab; ReportedInvestedCapital=$investedCapital
    Q2Elapsed=$elapsed; Q2Unelapsed=$unelapsed; FY28Q2Included=$lastFraction; Q2Ebit=$q2EBIT
    StubWCInvestment=$stubWC; StubOperatingCashFlow=$stubOpCashFlow; StubNetCashMove=$stubCashMove
    ValuationCashAndShortTerm=$availableCash; ValuationInvestedCapital=(Get-OpAssets $stubBS)-(Get-OpLiab $stubBS)
    ExcessLiquid=$excessCash; NanyaNetProceeds=$nanyaProceeds
    NanyaPV=$nanyaProceeds*(PV-Factor $rate $nanyaLockEndPeriod); ExcessAssets=$excess
    HistoricalFY25IC=$hist25IC; HistoricalFY26IC=$hist26IC
    HistoricalFY26ROIC=$historical.FY26Ebit*(1-$histRate)/$histAverageIC
    HistoricalFY26AdjustedROIC=$historical.FY26AdjEbit*(1-$histRate)/$histAverageIC
    HistoricalFY25AdjustedOnClosingIC=$historical.FY25AdjEbit*(1-$statutoryTax)/$hist25IC
    HistoricalFY26EffectiveTax=$histRate; HistoricalFY26CashTaxRate=[decimal]146/$historical.FY26Pretax
    Q1FY27EffectiveTax=[decimal]1218/[decimal]9319; Q1FY27CashTaxRate=[decimal]865/[decimal]9319
} | Format-List
"Opening BS: " + ($stubBS | ConvertTo-Json -Compress)
"Q2 revenue per GB factors: " + ((0..2 | ForEach-Object { $q2Sales[$_] / $q1Sales[$_] / $q2BitFactors[$_] }) -join ', ')
foreach ($caseId in @('A','B','D')) {
    $previousQuarter = $q2Row
    foreach ($quarterIndex in 0..3) {
        $q = $quarterPaths[$caseId][$quarterIndex]
        $bits = $quarterBits[$caseId][$quarterIndex]
        $impliedPrices = @(0..2 | ForEach-Object { $q[$_] / $previousQuarter[$_] / $bits[$_] })
        Write-Output ('Quarter driver ' + ($caseId) + ' ' + ($quarterIndex+1) + ' bits: ' + ($bits -join ', ') + ' prices: ' + ($impliedPrices -join ', '))
        $previousQuarter = $q
    }
}

function New-IncomePath($caseId, [bool]$freeze) {
    $case = $scenarios[$caseId]
    $sourceId = $caseId
    if ($caseId -eq 'C') { $sourceId = 'B' }
    $base = $scenarios[$sourceId]
    [decimal[]]$revenue = @(0,0,0)
    [decimal]$coreCogs = 0
    [decimal]$coreRD = 0
    [decimal]$coreSGA = 0
    [decimal[]]$weights = @($unelapsed,1,1,1,$lastFraction)
    $quarters = ,$q2Row + $quarterPaths[$sourceId]
    for ($quarter = 0; $quarter -lt $weights.Count; $quarter++) {
        $q = $quarters[$quarter]
        $w = $weights[$quarter]
        foreach ($segment in 0..2) { $revenue[$segment] += $q[$segment] * $w }
        $coreCogs += ($q[0]+$q[1]+$q[2]) * (1-$q[3]) * $w
        $coreRD += $q[4] * $w
        $coreSGA += $q[5] * $w
    }
    $baseRevenue = Sum-Decimal $revenue
    [decimal[]]$variableCost = @(0,0,0)
    foreach ($segment in 0..2) { $variableCost[$segment] = $coreCogs * (1-$fixedCostShare) * $costMix[$segment] }
    $fixed = $coreCogs * $fixedCostShare
    $initialSGA = $coreSGA
    $sgaFixed = $initialSGA * $sgAndAFixedShare

    $lines = for ($year=1; $year -le 10; $year++) {
        $i = $year - 1
        if ($year -gt 1) {
            $j = $year - 2
            foreach ($segment in 0..2) {
                $revenue[$segment] *= $base.Bits[$segment][$j] * $base.Prices[$segment][$j]
                $variableCost[$segment] *= $base.Bits[$segment][$j] * $base.UnitCost[$segment][$j]
            }
            $fixed *= $base.Fixed[$j]
            $coreCogs = (Sum-Decimal $variableCost) + $fixed + $base.GrossAdjust[$j]
            $coreRD *= $base.RD[$j]
            $sgaFixed *= $sgAndAFixedFactor
            $coreSGA = $sgaFixed + $initialSGA * (1-$sgAndAFixedShare) * (Sum-Decimal $revenue) / $baseRevenue
        }
        [decimal]$hbf = 0
        [decimal]$hbfCogs = 0
        [decimal]$incrementalRD = 0
        [decimal]$incrementalSGA = 0
        [decimal]$cannibalized = 0
        [decimal]$avoidedCoreCost = 0
        if ($caseId -eq 'C') {
            $hbf = $case.HbfStacks[$i] * $case.HbfPrice[$i]
            $hbfCogs = $hbf * (1-$case.HbfMargin[$i])
            $incrementalRD = $case.HbfRD[$i]
            $incrementalSGA = $hbf * $case.HbfSGA
            $cannibalized = $hbf * $case.Cannibalization
            $avoidedCoreCost = $variableCost[0] * $cannibalized / $revenue[0]
        }
        if ($caseId -eq 'D' -and $year -gt 1) { $incrementalRD = $case.ExtraRD[$j] }
        $sales = (Sum-Decimal $revenue) + $hbf - $cannibalized
        $cogs = $coreCogs + $hbfCogs - $avoidedCoreCost
        $rd = $coreRD + $incrementalRD
        $sga = $coreSGA + $incrementalSGA
        [pscustomobject][ordered]@{
            Year=$year; Date=$date.AddYears($year).ToString('yyyy-MM-dd'); DC=$revenue[0]-$cannibalized
            Edge=$revenue[1]; Consumer=$revenue[2]; HBF=$hbf; Revenue=$sales; COGS=$cogs; RD=$rd
            SGA=$sga; SBC=(($sales-$hbf)*$sbcSalesShare + $hbf*$hbfSbcSalesShare)
            EBIT=$sales-$cogs-$rd-$sga
            CapRatio=$case.Cap[$i]; DARatio=$case.DA[$i]; OtherRatio=$case.Other[$i]
            CustomerRatio=$case.Customer[$i]; TaxRate=$taxRates[$i]; TaxNet=$netLegacyTaxPayables[$i]
        }
    }
    if ($freeze) {
        # Freeze at period 1, before the annual fade. Lock component ratios to keep income additive.
        $anchor = $lines[0]
        foreach ($line in $lines) {
            $ratio = $line.Revenue / $anchor.Revenue
            $line.COGS = $anchor.COGS * $ratio
            $line.RD = $anchor.RD * $ratio
            $line.SGA = $anchor.SGA * $ratio
            $line.EBIT = $line.Revenue - $line.COGS - $line.RD - $line.SGA
            $line.CapRatio = $case.Cap[0]
            $line.DARatio = $case.DA[0]
            $line.CustomerRatio = $case.Customer[0]
        }
    }
    return $lines
}

function Value-Case($caseId, [decimal]$discountRate, [decimal]$debtShare, [bool]$freeze) {
    $case = $scenarios[$caseId]
    $lines = New-IncomePath $caseId $freeze
    $terminalLine = $lines[9]
    $baselineTerminalLine = $terminalLine
    if ($freeze) { $baselineTerminalLine = (New-IncomePath $caseId $false)[9] }
    $growth = $case.Growth
    # No-moat R tracks the tested opportunity cost. Moat R is held independently.
    $terminalReturn = $case.Return
    if ($caseId -eq 'B' -or $caseId -eq 'D') { $terminalReturn = $discountRate }
    if ($growth -ge $discountRate) { throw 'Growth must remain below discount rate.' }
    # Estimate year-11 non-tax operating WC from steady year-10 components.
    $cash10 = [math]::Max($minimumLaterCash, $baselineTerminalLine.Revenue * $cashRevenueRatio)
    $atTenOperatingWC = $cash10 + $baselineTerminalLine.Revenue * ($case.AR + [decimal]'.010' - [decimal]'.019' - $baselineTerminalLine.CustomerRatio) + $baselineTerminalLine.COGS * ($case.Inv - $case.AP)
    $terminalNetWC = $atTenOperatingWC * $growth
    $targetOtherRatio = $growth / $case.Return * $baselineTerminalLine.EBIT / $baselineTerminalLine.Revenue * (1-$terminalTax) - $baselineTerminalLine.CapRatio + $baselineTerminalLine.DARatio - $terminalNetWC / ($baselineTerminalLine.Revenue * (1+$growth))
    if ($targetOtherRatio -lt 0) { throw "$caseId implied net other investment $targetOtherRatio is negative, terminal EBIT $($terminalLine.EBIT) and revenue $($terminalLine.Revenue)." }

    $bs = $stubBS.Clone()
    [decimal]$bookEquity = (Get-OpAssets $bs) - (Get-OpLiab $bs) - $last.Debt
    [decimal]$debt = $last.Debt
    [decimal]$pv = 0
    $schedule = foreach ($line in $lines) {
        $year = $line.Year
        $priorWC = Get-WC $bs
        $priorTax = $bs.TaxNet
        $priorDebt = $debt
        $bs.AR = $line.Revenue * $case.AR
        $bs.Inventory = $line.COGS * $case.Inv
        $bs.OtherCA = $line.Revenue * [decimal]'.010'
        $bs.AP = $line.COGS * $case.AP
        $bs.Accruals = $line.Revenue * [decimal]'.019'
        $bs.Customer = $line.Revenue * $line.CustomerRatio
        $bs.OpCash = [math]::Max($minimumLaterCash, $line.Revenue * $cashRevenueRatio)
        if ($freeze) {
            $bs.OpCash = [math]::Max($minimumLaterCash, $lines[0].Revenue * $cashRevenueRatio) * $line.Revenue / $lines[0].Revenue
        }
        $bs.TaxNet = $line.TaxNet
        $wc = (Get-WC $bs) - $priorWC
        $capex = $line.Revenue * $line.CapRatio
        $da = $line.Revenue * $line.DARatio
        $otherRatio = $line.OtherRatio
        if ($year -eq 8) { $otherRatio += ($targetOtherRatio - $otherRatio) * $otherCapFadeP8 }
        if ($year -eq 9) { $otherRatio += ($targetOtherRatio - $otherRatio) * $otherCapFadeP9 }
        if ($year -eq 10) { $otherRatio = $targetOtherRatio }
        $other = $line.Revenue * $otherRatio
        $bs.PPE += $capex - $da
        $bs.JV += $other
        $netInvestment = $capex - $da + $wc + $other
        $borrowing = [math]::Max(-$priorDebt, $debtShare * $netInvestment)
        $debt += $borrowing
        $interest = $priorDebt * $interestOnDebt
        $pretax = $line.EBIT - $interest
        $tax = [math]::Max([decimal]0, $pretax * $line.TaxRate)
        if ($year -eq 1) { $tax = [math]::Max([decimal]0, $tax - $cashTaxCredit1) }
        if ($year -eq 2) { $tax = [math]::Max([decimal]0, $tax - $cashTaxCredit2) }
        $income = $pretax - $tax
        $ocf = $income - $netInvestment + $borrowing
        $bookEquity += $income - $ocf
        $cashTax = $tax + $priorTax - $bs.TaxNet
        $factor = PV-Factor $discountRate $year
        $pv += $ocf * $factor
        $opAssets = Get-OpAssets $bs
        $opLiab = Get-OpLiab $bs
        if ([math]::Abs($opAssets - $opLiab - $debt - $bookEquity) -gt [decimal]'.00000001') { throw "$caseId $year balance test failed." }
        $line | Add-Member -NotePropertyMembers @{
            DA=$da; Capex=$capex; Other=$other; WC=$wc; NetInv=$netInvestment; Interest=$interest
            Tax=$tax; CashTax=$cashTax; NI=$income; NewDebt=$borrowing; OCF=$ocf; PV=$ocf*$factor
            GrossMargin=1-$line.COGS/$line.Revenue; EBITMargin=$line.EBIT/$line.Revenue
            Assets=$opAssets; OpLiabilities=$opLiab; Equity=$bookEquity; Debt=$debt
            OpCash=$bs.OpCash; AR=$bs.AR; Inventory=$bs.Inventory; OtherCA=$bs.OtherCA; AP=$bs.AP
            Accruals=$bs.Accruals; Customer=$bs.Customer; PPE=$bs.PPE; OperatingInvestment=$bs.JV
        } -PassThru
    }
    $y10 = $schedule[9]
    $sales11 = $y10.Revenue * (1+$growth)
    $ebit11 = $y10.EBIT * (1+$growth)
    $nopat = $ebit11 * (1-$terminalTax)
    $netInvest11 = $growth / $terminalReturn * $nopat
    $income11 = ($ebit11 - $debt * $interestOnDebt) * (1-$terminalTax)
    $owner11 = $income11 - $netInvest11 + $debtShare * $netInvest11
    $terminal = $owner11 / ($discountRate - $growth)
    $pvTerm = $terminal * (PV-Factor $discountRate 10)
    $value = ($pv + $pvTerm + (Get-Excess $discountRate)) / $shares
    $lastGrowth = $y10.Revenue / $schedule[8].Revenue - 1
    if ([math]::Abs($lastGrowth - $growth) -gt [decimal]'.02') { throw "$caseId did not converge to terminal growth." }
    return [pscustomobject][ordered]@{
        ID=$caseId; Probability=$case.Probability; Schedule=$schedule; Return=$terminalReturn; G=$growth
        Y10Growth=$lastGrowth; Y11Sales=$sales11; Y11EBIT=$ebit11
        Y11NI=$income11; Y11NOPAT=$nopat; ReinvestmentShare=$growth/$terminalReturn
        Y11Investment=$netInvest11; Y11OtherRatio=$targetOtherRatio; Y11Owner=$owner11
        TV=$terminal; PVForecast=$pv; PVTerm=$pvTerm; Excess=(Get-Excess $discountRate)
        RawValue=$value; FlooredValue=[math]::Max([decimal]0,$value)
    }
}

$summary = foreach ($caseId in $scenarios.Keys) {
    $base = Value-Case $caseId $rate $leverage $false
    $minus = Value-Case $caseId ($rate - [decimal]'.01') $leverage $false
    $plus = Value-Case $caseId ($rate + [decimal]'.01') $leverage $false
    $noDebt = Value-Case $caseId $rate ([decimal]0) $false
    $freeze = Value-Case $caseId $rate $leverage $true
    Write-Host "--- $caseId - $($scenarios[$caseId].Name) ---"
    # JSON preserves actual decimal quantities for further audits.
    foreach ($row in $base.Schedule) {
        $row | ConvertTo-Json -Compress | Write-Host
    }
    ($base | Select-Object * -ExcludeProperty Schedule | ConvertTo-Json -Compress) | Write-Host
    [pscustomobject][ordered]@{
        ID=$caseId; Probability=$base.Probability; Raw=$base.RawValue; Base=$base.FlooredValue
        Minus100=$minus.FlooredValue; Plus100=$plus.FlooredValue
        NoNewBorrowing=$noDebt.FlooredValue; PreFade=$freeze.FlooredValue
    }
}
$recoveryAssets = Sum-Decimal $distressAssets.Values
$recoveryClaims = Sum-Decimal $distressClaims.Values
$restructuringRaw = ($recoveryAssets - $recoveryClaims) * (PV-Factor $rate $distressYear) / $shares
$restructuringFloor = [math]::Max([decimal]0,$restructuringRaw)
[pscustomobject]@{ ID='E'; Assets=$recoveryAssets; Claims=$recoveryClaims; NominalResidual=$recoveryAssets-$recoveryClaims; Raw=$restructuringRaw; Base=$restructuringFloor } | Format-List
$distressMinus = ($recoveryAssets - $recoveryClaims) * (PV-Factor ($rate - [decimal]'.01') $distressYear) / $shares
$distressPlus = ($recoveryAssets - $recoveryClaims) * (PV-Factor ($rate + [decimal]'.01') $distressYear) / $shares
"E raw timing sensitivities, minus and plus 100 bps: $distressMinus, $distressPlus"
$summary | Format-Table
[decimal]$weighted = $restructuringFloor * $distressProbability
[decimal]$probability = $distressProbability
foreach ($row in $summary) {
    $weighted += $row.Probability * $row.Base
    $probability += $row.Probability
}
if ($probability -ne 1) { throw 'Probability sum does not equal one.' }
"Probability-weighted per share: $weighted"
