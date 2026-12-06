param([switch]$Full)
$ErrorActionPreference = 'Stop'
# USD millions, with LCE in kilotonnes and realization in USD/kg.
# The quarterly and scenario driver vectors below restate Model inputs.
# No Model or Research calculation code is invoked by this script.
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[decimal]$discount = $treasury + $erp
[decimal]$spread = 0.1033 - $discount
[decimal]$shares = 118.009849 + [decimal]0.536 + [decimal]2.299769 * [decimal]7.618
[decimal]$twoPreferredPayments = 2 * [decimal]2.299769 * [decimal]18.125
$q = @{
    Vol=[decimal]56; Price=[decimal]15.25; Special=[decimal]375; PCS=[decimal]43
    EnergyUnit=[decimal]10.7; EnergyFixed=[decimal]55
    SpecialCost=[decimal]0.65; PcsCost=[decimal]0.80
    SG=[decimal]115; RD=[decimal]8; DA=[decimal]180; Capex=[decimal]74
    Closure=[decimal]18; JV=[decimal]105; NCI=[decimal]16; Tax=[decimal]30
}
$c = @{
    MinimumCash=[decimal]0.067; AR=[decimal]0.12; Inventory=[decimal]0.34; OtherCurrent=[decimal]0.035
    AP=[decimal]0.25; Accrued=[decimal]0.09; PrepaidUse=[decimal]87.5
    Funding=[decimal]0.065; Inflation=[decimal]0.025; SBC=[decimal]0.006
    SpecialOpening=[decimal]1545.508; PcsOpening=[decimal]172
    PcsVol=[decimal]0.01; PcsPrice=[decimal]0.015
    PriceRef=[decimal]11.5; PriceCost=[decimal]0.42
    EnergyFixed=[decimal]170; SpecialFixed=[decimal]140; EnergySgFixed=[decimal]100; Corporate=[decimal]100
    EnergySG=[decimal]0.035; SpecialSG=[decimal]0.065; PcsSG=[decimal]0.087
    EnergyRD=[decimal]0.0055; SpecialRD=[decimal]0.008; PcsRD=[decimal]0.015
    SpecialVar=[decimal]0.54; PcsVar=[decimal]0.8
    NciIncome=[decimal]0.041; NciPayout=[decimal]0.85
    AffiliateBase=[decimal]185; AffiliateSlope=[decimal]45; AffiliateTax=[decimal]0.30
    TaxMin=[decimal]90; TaxSalesRef=[decimal]6000; PreFade=6
    ChileRoyaltyReference=[decimal]16; ChileExemptKt=[decimal]24; ChileRoyaltyMarginal=[decimal]0.40
    ChileVariableFraction=[decimal]0.22; DleUnit=[decimal]5.75; DleRoyalty=[decimal]3.30
    ChileLateCash=[decimal]24.2; ChileTax=[decimal]0.27
}
# 2027 calendar inputs for P1, then annual periods ending each November.
$b = @{
    ExChile=[decimal[]](172,185,195,208,222,236,248,259,268,276)
    Price=[decimal[]](16.5,15.75,16,16.25,16.5,16.75,17,17.25,17.5,17.75)
    Chile=[decimal[]](70.4,73,76.3,42.7,29.1,29.3,29.2,29.2,28.9,28.6)
    ChileOp=[decimal[]](350.7,354.4,364.7,320.6,291,291.2,291.2,295.1,295,294.9)
    ChileRoyalty=[decimal[]](171.2,181.1,193.5,66.6,15.5,16.2,16,15.8,14.6,13.8)
    ChileSustaining=[decimal[]](119.2,145.0,151.6,114.2,101.8,112.8,121.6,117.0,117.0,117.0)
    Unit=[decimal[]](7.85,7.85,7.90,8.00,8.10,8.20,8.30,8.40,8.50,8.62)
    DA=[decimal[]](660,655,650,655,665,675,690,705,720,735)
    Capex=[decimal[]](440,520,600,660,720,755,790,825,855,880)
    Mine=[decimal[]](1,1.06,1.10,1.13,1.16,1.19,1.22,1.25,1.28,1.30)
    SpecialVol=[decimal[]](.025,.025,.025,.024,.022,.020,.018,.015,.012,.010)
    SpecialPrice=[decimal[]](.014,.014,.014,.014,.015,.015,.015,.015,.015,.015)
    JvPayout=[decimal[]](.75,.75,.80,.80,.80,.80,.80,.82,.82,.82)
    Closure=[decimal[]](52,0,0,0,0,0,0,0,0,0)
}
$paths = [ordered]@{
    A=@{Name='Integrated Incumbent'; P=[decimal]0.55; G=[decimal]0.025; Moat=$true; Tax=[decimal]0.23; Spread=[decimal]0}
    B=@{Name='Chilean Extraction'; P=[decimal]0.15; G=[decimal]0.025; Moat=$true; Tax=[decimal]0.24; Spread=[decimal]0
        Vol=[decimal[]](0,0,0,0,4,13,24,32,38,42)
        Unit=[decimal[]](0,0,0,.10,.22,.25,.18,.10,.04,0)
        Capex=[decimal[]](35,110,300,530,620,470,310,190,175,180)
        DA=[decimal[]](0,0,0,0,18,55,100,137,150,155)}
    C=@{Name='Atacama Curtailment'; P=[decimal]0.10; G=[decimal]0.023; Moat=$true; Tax=[decimal]0.22; Spread=[decimal]0.003
        Vol=[decimal[]](0,0,-10,-15,-16,-17,-17,-17,-17,-17)
        Unit=[decimal[]](0,0,.25,.40,.55,.63,.67,.68,.69,.70)
        Capex=[decimal[]](0,20,65,100,70,20,-35,-45,-50,-55)
        DA=[decimal[]](0,0,0,-12,-20,-30,-35,-35,-38,-40)
        Closure=[decimal[]](0,0,15,45,35,20,0,0,0,0)}
    D=@{Name='Cost Convergence'; P=[decimal]0.10; G=[decimal]0.023; Moat=$false; Tax=[decimal]0.23; Spread=[decimal]0.003
        Vol=[decimal[]](0,0,0,-3,-6,-8,-10,-12,-13,-14)
        Price=[decimal[]](0,0,-.75,-1.50,-2.25,-2.75,-3,-3.15,-3.20,-3.25)
        Unit=[decimal[]](0,0,0,-.05,-.10,-.15,-.20,-.22,-.24,-.25)
        Capex=[decimal[]](0,0,-15,-35,-60,-80,-85,-90,-95,-100)
        DA=[decimal[]](0,0,0,-8,-17,-30,-40,-48,-55,-60)
        Closure=[decimal[]](0,0,0,10,22,20,8,0,0,0)}
    E=@{Name='Sodium Substitution'; P=[decimal]0.05; G=[decimal]0.020; Moat=$true; Tax=[decimal]0.23; Spread=[decimal]0.002
        Vol=[decimal[]](0,0,0,-5,-12,-21,-30,-39,-47,-53)
        Price=[decimal[]](0,0,0,-.30,-.55,-.80,-1.05,-1.25,-1.35,-1.40)
        Unit=[decimal[]](0,0,0,0,.05,.10,.15,.18,.20,.22)
        Capex=[decimal[]](0,0,0,-30,-65,-100,-120,-140,-145,-150)
        DA=[decimal[]](0,0,0,0,-10,-23,-40,-56,-65,-72)
        Closure=[decimal[]](0,0,0,0,10,20,20,12,0,0)}
    F=@{Name='Flame Retardant Shift'; P=[decimal]0.03; G=[decimal]0.025; Moat=$true; Tax=[decimal]0.23; Spread=[decimal]0.001
        SpecialVol=[decimal[]](0,0,-.02,-.06,-.10,-.14,-.17,-.18,-.19,-.19)
        SpecialPrice=[decimal[]](0,0,-.01,-.015,-.02,-.025,-.03,-.03,-.03,-.03)
        SpecialCost=[decimal[]](0,0,.005,.015,.025,.035,.045,.045,.045,.045)
        MoreRD=[decimal[]](0,0,10,20,28,28,24,20,18,16)
        Capex=[decimal[]](0,0,20,45,55,55,40,20,15,10)
        DA=[decimal[]](0,0,0,5,10,15,18,20,21,22)}
}
$distress = @{
    P=[decimal]0.02; Year=4
    Assets=[decimal[]](200,550,750,2050,950,100)
    Claims=[decimal[]](2600,1350,460,230,160)
}

# Source ledger: audited FY25 10-K, Q3 2026 10-Q and FY2023 10-K.
# Each row is FY25, 9M26, 9M25, FY24, FY23.
$history = [ordered]@{
    Sales = [decimal[]](5142.733,4725.141,3714.702,5377.526,9617.203)
    EBIT = [decimal[]](-367.084,834.610,-149.698,-1776.545,251.881)
    NetIncome = [decimal[]](-465.210,1144.856,-63.450,-1135.477,1670.543)
    Parent = [decimal[]](-510.628,1095.805,-96.449,-1179.449,1573.476)
    Common = [decimal[]](-677.378,970.747,-221.512,-1316.096,1573.476)
    DA = [decimal[]](658.678,482.010,494.968,588.638,429.944)
    Capex = [decimal[]](589.801,250.781,434.416,1680.529,2154.542)
    SBC = [decimal[]](36.627,25.295,27.281,33.062,38.957)
    RD = [decimal[]](51.398,21.010,39.217,86.720,85.725)
    Acquisitions = [decimal[]](0,0,0,0,426.228)
    OtherCashInvestment = [decimal[]](0.239,0.178,0.180,0.270,1.200)
    CFO = [decimal[]](1282.267,1462.037,893.782,687.876,1326.583)
    AffiliateNet = [decimal[]](243.744,453.207,203.184,715.433,1854.082)
    AffiliateDividends = [decimal[]](93.739,368.414,89.048,358.933,2000.862)
    MinorityDividends = [decimal[]](18.169,56.069,18.169,37.194,105.631)
    EnergyStorage = [decimal[]](2710.035,3286.644,1950.976,3015.121,7078.998)
    Specialties = [decimal[]](1366.435,1170.508,1017.534,1325.983,1482.425)
}
$annualWorkingMovements = @(
    ,([decimal[]](47.315,212.351,4.027,144.208,-16.063,-36.753))
    ,([decimal[]](555.218,1055.036,244.987,-462.839,-399.398,-140.099))
    ,([decimal[]](-350.655,-353.564,-171.870,-315.220,31.809,253.518))
)
# Columns in site ledger: kt LCE, cash opex, royalties, sustaining capex,
# cash income tax, net cash after project capex. From SRK Table 19-9.
$chileTail = @{
    2036=[decimal[]](28.6,294.9,13.8,117.0,8.8,24.2)
    2037=[decimal[]](28.4,294.8,12.9,117.0,9.0,21.3)
    2038=[decimal[]](28.3,293.9,12.3,117.0,10.1,19.2)
    2039=[decimal[]](28.1,294.7,11.8,104.5,9.2,30.2)
    2040=[decimal[]](52.0,338.8,101.9,85.8,88.3,189.7)
    2041=[decimal[]](71.2,366.2,174.2,66.3,155.4,353.6)
    2042=[decimal[]](80.3,373.6,208.7,35.7,190.4,465.4)
    2043=[decimal[]](59.0,343.9,128.2,25.8,119.0,352.4)
    2044=[decimal[]](0,0,0,28.6,0,20.7)
}
[decimal]$campaignBudget = 3100
[int]$commissioningCapitalEnd = 8
[int]$lastDleCalendar = 2043
[decimal]$closingCashFloor = 400
[decimal]$marketable = 26.773
[decimal]$septCash = 1845.999
[decimal]$septDebt = 1887.933
[decimal]$commonAndMinorityBook = 10820.029
[decimal]$dividendPayable = 62.134
[decimal]$septMinority = 278.459
[decimal]$septPpe = 8582.086
[decimal]$septAffiliateBook = 1009.601
[decimal]$opLongAssets = 2232.092
[decimal]$opLongLiabilities = 1477.838
[decimal]$historicalPrepayment = 350 - [decimal]65.6
# Q3 Note 6 USD principal; FY25 MD&A contractual maturities. Life is years
# from the valuation date, with within-year coupons apportioned to maturity.
$fixedNotes = @(
    @{Face=[decimal]569.550; Coupon=[decimal]0.01625; Life=1 + 361/[decimal]366},
    @{Face=[decimal]109.240; Coupon=[decimal]0.0345; Life=2 + 350/[decimal]365},
    @{Face=[decimal]415.726; Coupon=[decimal]0.0505; Life=[decimal]5.5},
    @{Face=[decimal]200.966; Coupon=[decimal]0.0545; Life=[decimal]18},
    @{Face=[decimal]195.680; Coupon=[decimal]0.0565; Life=[decimal]25.5}
)
[decimal]$freeLoanFace = 300
[decimal]$freeLoanPayment = 60
[int]$lastCouponYear = 26

function Total($amounts) {
    [decimal]$result = 0
    foreach ($amount in $amounts) { $result += $amount }
    $result
}
function Positive([decimal]$v) {
    if ($v -gt 0) { return $v }
    [decimal]0
}
function Check([decimal]$left,[decimal]$right,[string]$test) {
    $distance = $left - $right
    if ($distance -gt [decimal]0.000001 -or $distance -lt -[decimal]0.000001) {
        throw "$test failed ($left, $right)"
    }
}
function Product-Factor([decimal]$at,[int]$times) {
    [decimal]$factor = 1
    foreach ($unused in 1..$times) {
        if ($times -gt 0) { $factor *= 1 + $at }
    }
    $factor
}
function Pick($case,[string]$series,[int]$i) {
    if ($case.ContainsKey($series)) { return $case[$series][$i] }
    [decimal]0
}
function Jan-NovPlusDecember([decimal]$jannov,[decimal]$preceding) {
    ($jannov * [decimal]11 + $preceding) / [decimal]12
}
function Coupon-Saving([decimal]$rate,[int]$period) {
    [decimal]$saving = 0
    foreach ($note in $fixedNotes) {
        $inForce = 1 - (Positive (1 - (Positive ($note.Life - ($period-1)))))
        $saving += $note.Face * ($rate - $note.Coupon) * $inForce
    }
    if ($period -eq 0) { return $saving + $freeLoanFace*$rate }
    $freeOpening = Positive ($freeLoanFace-$freeLoanPayment*($period-1))
    if ($freeOpening -gt 0) { $saving += ($freeOpening-$freeLoanPayment*[decimal]11/12)*$rate }
    $saving
}
function Net-Working([decimal]$revenue,[decimal]$cashProductionCost,[decimal]$prepaid) {
    $revenue * ($c.MinimumCash + $c.AR + $c.OtherCurrent - $c.Accrued) +
        $cashProductionCost * ($c.Inventory - $c.AP) - $prepaid
}
function Annual-SiteCash([int]$year,[string]$id,[decimal]$price,$periodTen) {
    $site = $chileTail[$year]
    [decimal]$legacy = 0
    if ($null -ne $site) {
        $legacy = $site[5]
        if ($site[0] -gt 0) {
            $actual = $site[0]
            [decimal]$avoidedOpex = 0
            [decimal]$avoidedCapex = 0
            if ($id -eq 'C') {
                $actual = Positive ($actual + (Pick $paths.C Vol 9))
                $avoidedOpex = $site[1] * $c.ChileVariableFraction * (1 - $actual / $site[0])
                $avoidedCapex = -(Pick $paths.C Capex 9) * $site[3] / $chileTail[2036][3]
            }
            $subject = Positive ($site[0] - $c.ChileExemptKt)
            $newRoyalty = Positive ($site[2] + $c.ChileRoyaltyMarginal * ($price - $c.ChileRoyaltyReference) * $subject)
            if ($subject -gt 0) { $newRoyalty *= (Positive ($actual - $c.ChileExemptKt)) / $subject }
            $deltaBeforeTax = $actual*$price - $site[0]*$c.ChileRoyaltyReference + $avoidedOpex + $site[2] - $newRoyalty
            $changeTax = (Positive ($site[4] + $c.ChileTax*$deltaBeforeTax)) - $site[4]
            $legacy += $deltaBeforeTax - $changeTax + $avoidedCapex
        }
    }
    if ($id -eq 'B' -and $year -le $lastDleCalendar) {
        $dleUnit = [decimal]$c.DleUnit * $periodTen.Inflation
        $royalty = Positive ($c.DleRoyalty + $c.ChileRoyaltyMarginal * ($price - $c.ChileRoyaltyReference))
        $commercialCosts = $price * ($c.EnergySG + $c.EnergyRD + $c.SBC)
        $moduleEbitda = (Pick $paths.B Vol 9) * ($price - $dleUnit - $royalty - $commercialCosts)
        $moduleTax = (Positive ($moduleEbitda - $periodTen.DleDA)) * $c.ChileTax
        $legacy += $moduleEbitda - $moduleTax - (Pick $paths.B Capex 9)
    }
    $legacy
}
Check (100/(Product-Factor 0.1 2)) (100/[decimal]1.21) 'Two-year PV'
Check (Total (@($paths.Values | ForEach-Object { $_.P }) + @($distress.P))) 1 'Probability sum'
$wcAnnual = @($annualWorkingMovements | ForEach-Object { -(Total $_) })
$history.WorkingInvestment = [decimal[]]($wcAnnual[0],135.859,-46.478,$wcAnnual[1],$wcAnnual[2])
$trailing = [ordered]@{}
foreach ($item in $history.GetEnumerator()) { $trailing[$item.Key] = $item.Value[0] - $item.Value[2] + $item.Value[1] }

$openingCapital = $septDebt + $commonAndMinorityBook + $dividendPayable - ($septCash - $closingCashFloor + $marketable)
$netDebtShare = $septDebt / $openingCapital
$septWorking = $closingCashFloor + [decimal]751.440 + [decimal]1392.595 + [decimal]242.729 -
    [decimal]1014.156 - ([decimal]530.903 + [decimal]124.260 - [decimal]24.257 - [decimal]87.5 - [decimal]6.581) - $historicalPrepayment
Check $openingCapital ($septWorking + $septPpe + $septAffiliateBook + $opLongAssets - $opLongLiabilities) 'September operating book'

$quarterLithium = $q.Vol * $q.Price
$quarterSales = $quarterLithium + $q.Special + $q.PCS
$quarterCost = $q.Special * $q.SpecialCost + $q.PCS * $q.PcsCost + $q.EnergyFixed + $q.Vol * $q.EnergyUnit
$quarterEBIT = $quarterSales * (1 - $c.SBC) - (Total @($quarterCost,$q.SG,$q.RD,$q.DA,$q.Closure))
$quarterOperatingCash = $quarterSales * 4 * $c.MinimumCash
$quarterPrepay = $historicalPrepayment - $c.PrepaidUse/4
$quarterClosingWorking = Net-Working ($quarterSales*4) ($quarterCost*4) $quarterPrepay
$quarterInterest = $septDebt * $c.Funding / 4
$quarterParent = $quarterEBIT + $q.JV - $q.NCI - $quarterInterest - $q.Tax
$quarterNciRetention = $q.NCI * (1 - $c.NciPayout)
$quarterJvRetention = $q.JV / 4
$quarterNetInvestment = $q.Capex - $q.DA + $quarterClosingWorking - $septWorking + $quarterJvRetention - $quarterNciRetention
$quarterOwner = $quarterParent - $quarterNetInvestment

[decimal]$twoMonths = 2 / [decimal]3
$cashNov = $septCash - $dividendPayable + $twoMonths * ($quarterOwner + $quarterOperatingCash - $closingCashFloor)
$keptCashNov = $closingCashFloor + $twoMonths * ($quarterOperatingCash - $closingCashFloor)
$excessAssets = $cashNov - $keptCashNov + $marketable
$priorWorking = $septWorking + $twoMonths * ($quarterClosingWorking - $septWorking)
$priorFixed = $septPpe + $twoMonths * ($q.Capex - $q.DA)
$priorAffiliate = $septAffiliateBook + $twoMonths * $quarterJvRetention
$priorNci = $septMinority + $twoMonths * $quarterNciRetention
$priorEquity = $commonAndMinorityBook - $septMinority + $twoMonths * $quarterParent - $excessAssets
$openingCashSaving = $twoMonths * (Coupon-Saving $c.Funding 0) / 4
$prepaidNov = $historicalPrepayment - $twoMonths*$c.PrepaidUse/4
Check ($priorFixed+$priorAffiliate+$priorWorking+$opLongAssets-$opLongLiabilities) ($septDebt+$priorNci+$priorEquity) 'November operating book'

[decimal]$priorBConstruction = $paths.B.Capex[0]*[decimal]11/12
foreach ($i in 1..($commissioningCapitalEnd-1)) { $priorBConstruction += $paths.B.Capex[$i] }
$budgetMultiple = $campaignBudget / $priorBConstruction

function Value-Case([string]$id,[decimal]$rate,[int]$version,[bool]$blockBorrowing,[bool]$holdSix) {
    $case = $paths[$id]
    $interestRate = $c.Funding + $case.Spread
    $growth = $case.G
    $return = $rate
    if ($case.Moat) { $return += $spread }
    $debt = $septDebt
    $wc = $priorWorking
    $fixed = $priorFixed
    $jvBook = $priorAffiliate
    $nciBook = $priorNci
    $equity = $priorEquity
    $assetsExcess = $excessAssets
    if ($version -ge 4) { $assetsExcess += $openingCashSaving }
    $prepay = $prepaidNov
    $specialBase = $c.SpecialOpening
    $pcsBase = $c.PcsOpening
    [decimal]$yearFactor = 1
    [decimal]$inflationFactor = 1
    [decimal]$explicitPV = 0
    [decimal]$worstDebtRatio = 0
    $baseSix = @{}
    $rows = foreach ($index in 0..9) {
        $period = $index+1
        $specialBase *= (1+$b.SpecialVol[$index])*(1+$b.SpecialPrice[$index])
        $pcsBase *= (1+$c.PcsVol)*(1+$c.PcsPrice)
        $special = $specialBase * (1+(Pick $case SpecialVol $index)) * (1+(Pick $case SpecialPrice $index))
        $pcs = $pcsBase
        $baseChile = $b.Chile[$index]
        $siteOpex = $b.ChileOp[$index]
        $siteRoyalty = $b.ChileRoyalty[$index]
        [decimal]$siteCapexShift = 0
        if ($version -ge 1 -and $index -gt 0) {
            $baseChile = Jan-NovPlusDecember $baseChile $b.Chile[$index-1]
            $siteOpex = Jan-NovPlusDecember $siteOpex $b.ChileOp[$index-1]
            $siteRoyalty = Jan-NovPlusDecember $siteRoyalty $b.ChileRoyalty[$index-1]
            $siteCapexShift = ($b.ChileSustaining[$index-1] - $b.ChileSustaining[$index])/[decimal]12
        }
        $otherLithium = $b.ExChile[$index]
        $legacy = $baseChile
        [decimal]$module = 0
        $volumeChange = Pick $case Vol $index
        if ($id -eq 'B') { $module = $volumeChange }
        elseif ($id -eq 'C') { $legacy += $volumeChange }
        else { $otherLithium += $volumeChange }
        $lithiumTonnes = $legacy + $module + $otherLithium
        $realized = $b.Price[$index] + (Pick $case Price $index)
        $lithium = $realized * $lithiumTonnes

        $commodityCost = $c.PriceCost * (Positive ($realized-$c.PriceRef))
        $priceRoyalty = $c.ChileRoyaltyMarginal * ($realized - $c.ChileRoyaltyReference)
        $grossRoyaltyTonnes = $baseChile - $c.ChileExemptKt
        $legacyRoyalty = (Positive ($legacy-$c.ChileExemptKt)) *
            (Positive ($siteRoyalty/$grossRoyaltyTonnes + $priceRoyalty))
        $legacyOpex = $siteOpex * (1 + $c.ChileVariableFraction * ($legacy/$baseChile - 1))
        $moduleCashCost = $c.DleUnit*$inflationFactor + (Positive ($c.DleRoyalty+$priceRoyalty))
        $manufacturing = Total @(
            ($otherLithium * ($b.Unit[$index]+$commodityCost)),
            ($c.EnergyFixed*$inflationFactor),
            $legacyOpex,$legacyRoyalty,($module*$moduleCashCost),
            ($lithiumTonnes*(Pick $case Unit $index)),
            ($special * ($c.SpecialVar + (Pick $case SpecialCost $index))),
            ($c.SpecialFixed*$inflationFactor),($pcs*$c.PcsVar)
        )
        $selling = $lithium*$c.EnergySG + $special*$c.SpecialSG + $pcs*$c.PcsSG +
            ($c.EnergySgFixed+$c.Corporate)*$inflationFactor
        $research = $lithium*$c.EnergyRD + $special*$c.SpecialRD + $pcs*$c.PcsRD + (Pick $case MoreRD $index)
        $plannedExtraCapex = Pick $case Capex $index
        $plannedExtraDA = Pick $case DA $index
        if ($version -ge 2 -and $id -eq 'B') {
            if ($period -le $commissioningCapitalEnd) { $plannedExtraCapex *= $budgetMultiple }
            $plannedExtraDA *= $budgetMultiple
        }
        $capex = $b.Capex[$index] + $plannedExtraCapex + $siteCapexShift
        $da = $b.DA[$index] + $plannedExtraDA
        $decommissioning = $b.Closure[$index] + (Pick $case Closure $index)
        if ($period -eq 2) { $decommissioning += $b.Closure[0]/12 }
        $afterTaxAffiliate = (Positive ($c.AffiliateBase+$c.AffiliateSlope*($realized-$c.PriceRef))) * $b.Mine[$index]
        $minority = $special*$c.NciIncome

        [decimal]$preferred = 0
        if ($period -eq 1) {
            $lithium = Jan-NovPlusDecember $lithium (4*$quarterLithium)
            $lithiumTonnes = Jan-NovPlusDecember $lithiumTonnes (4*$q.Vol)
            $special = Jan-NovPlusDecember $special (4*$q.Special)
            $pcs = Jan-NovPlusDecember $pcs (4*$q.PCS)
            $manufacturing = Jan-NovPlusDecember $manufacturing (4*$quarterCost)
            $selling = Jan-NovPlusDecember $selling (4*$q.SG)
            $research = Jan-NovPlusDecember $research (4*$q.RD)
            $capex = Jan-NovPlusDecember $capex (4*$q.Capex)
            $da = Jan-NovPlusDecember $da (4*$q.DA)
            $decommissioning = Jan-NovPlusDecember $decommissioning (4*$q.Closure)
            $afterTaxAffiliate = Jan-NovPlusDecember $afterTaxAffiliate (4*$q.JV)
            $minority = Jan-NovPlusDecember $minority (4*$q.NCI)
            $preferred = $twoPreferredPayments
        }

        $revenue = $lithium+$special+$pcs
        if ($period -eq $c.PreFade) {
            $baseSix = @{M=$manufacturing/$revenue; S=$selling/$revenue; R=$research/$revenue
                K=$capex/$revenue; D=$da/$revenue; U=$decommissioning/$revenue}
        }
        if ($holdSix -and $period -gt $c.PreFade) {
            $manufacturing=$revenue*$baseSix.M; $selling=$revenue*$baseSix.S; $research=$revenue*$baseSix.R
            $capex=$revenue*$baseSix.K; $da=$revenue*$baseSix.D; $decommissioning=$revenue*$baseSix.U
        }

        $sbc = $revenue*$c.SBC
        $ebit = $revenue - ($manufacturing+$selling+$research+$sbc+$da+$decommissioning)
        $interest = $interestRate*$debt
        if ($version -ge 4) { $interest -= Coupon-Saving $interestRate $period }
        $minimumTax = $c.TaxMin*$revenue/$c.TaxSalesRef
        $rawTax = ($ebit-$interest)*$case.Tax
        if ($period -eq 1) {
            $minimumTax -= $c.TaxMin*$quarterSales/(3*$c.TaxSalesRef)
            $rawTax = ($ebit - $quarterEBIT/3 - $interest*[decimal]11/12)*$case.Tax
        }
        $cashTax = $minimumTax + (Positive ($rawTax-$minimumTax))
        if ($period -eq 1) { $cashTax += $q.Tax/3 }
        $common = $ebit-$interest-$cashTax+$afterTaxAffiliate-$minority-$preferred
        $prepay = Positive ($prepay-$c.PrepaidUse)
        $closingWorking = Net-Working $revenue $manufacturing $prepay
        $workingInvestment = $closingWorking-$wc
        $newJvBook = $afterTaxAffiliate*(1-$b.JvPayout[$index])
        $newNciBook = $minority*(1-$c.NciPayout)
        $otherReinvestment = $newJvBook-$newNciBook
        $totalInvestment = $capex-$da+$workingInvestment+$otherReinvestment
        $changeDebt = $netDebtShare*$totalInvestment
        if ($blockBorrowing -and $changeDebt -gt 0) { $changeDebt = 0 }
        if ($changeDebt -lt -$debt) { $changeDebt = -$debt }
        $owner = $common-$totalInvestment+$changeDebt
        $yearFactor *= 1+$rate
        $explicitPV += $owner/$yearFactor

        $wc=$closingWorking; $fixed+=$capex-$da; $jvBook+=$newJvBook
        $nciBook+=$newNciBook; $debt+=$changeDebt; $equity+=$common-$owner
        $opAsset = $revenue*($c.MinimumCash+$c.AR+$c.OtherCurrent)+$manufacturing*$c.Inventory+$fixed+$jvBook+$opLongAssets
        $opLiability = $revenue*$c.Accrued+$manufacturing*$c.AP+$prepay+$opLongLiabilities
        Check $opAsset ($opLiability+$debt+$nciBook+$equity) "$id period $period operating book"
        $debtRatio = $debt/($ebit+$da+$decommissioning+$afterTaxAffiliate/(1-$c.AffiliateTax)-$minority)
        if ($debtRatio -gt $worstDebtRatio) { $worstDebtRatio=$debtRatio }
        [pscustomobject]@{ P=$period; Revenue=$revenue; EBIT=$ebit; DA=$da; Capex=$capex; COGS=$manufacturing
            WC=$wc; Reinvest=$totalInvestment; Depreciation=$da; SBC=$sbc; Closure=$decommissioning; Tax=$cashTax
            Interest=$interest; Common=$common; Affiliate=$afterTaxAffiliate; NCI=$minority; Debt=$debt
            NewDebt=$changeDebt; WorkingChange=$workingInvestment; Other=$otherReinvestment; FCFE=$owner
            PV=$owner/$yearFactor; Assets=$opAsset; Liabilities=$opLiability; ParentBook=$equity; MinorityBook=$nciBook
            Price=$lithium/$lithiumTonnes; Lithium=$lithium; LiVolume=$lithiumTonnes; Special=$special; PCS=$pcs
            Inflation=$inflationFactor; DleDA=$plannedExtraDA }
        $inflationFactor *= 1+$c.Inflation
    }
    $last = $rows[9]
    $ebit11 = $last.EBIT*(1+$growth)
    $interest11 = $last.Debt*$interestRate
    $afterTaxClaims = ($last.Affiliate - $last.NCI)*(1+$growth)
    $taxFloor11 = $c.TaxMin*$last.Revenue*(1+$growth)/$c.TaxSalesRef
    $nopat = $ebit11 - $taxFloor11 - (Positive ($ebit11*$case.Tax-$taxFloor11)) + $afterTaxClaims
    $common11 = $ebit11-$interest11-$taxFloor11-
        (Positive (($ebit11-$interest11)*$case.Tax-$taxFloor11)) + $afterTaxClaims
    $terminalNetInvestment = $growth*$nopat/$return
    $terminalDebt = $netDebtShare*$terminalNetInvestment
    if ($blockBorrowing -and $terminalDebt -gt 0) { $terminalDebt = 0 }
    $owner11 = $common11-$terminalNetInvestment+$terminalDebt
    $pvTerminal = $owner11/(($rate-$growth)*$yearFactor)
    [decimal]$pvFinite = 0
    [decimal]$pvEmbedded = 0
    [decimal]$pvCoupons = 0
    if ($version -ge 3) {
        $embedded10 = Annual-SiteCash 2036 $id $last.Price $last
        $pvEmbedded = $embedded10*(1+$growth)/(($rate-$growth)*$yearFactor)
        $discountYear = $yearFactor
        [decimal]$tailGrowth = 1
        $previousSite = $embedded10
        foreach ($year in 2037..2045) {
            $currentSite = Annual-SiteCash $year $id $last.Price $last
            $tailCash = Jan-NovPlusDecember $currentSite $previousSite
            $discountYear *= 1+$rate
            $tailGrowth *= 1+$growth
            $pvFinite += $tailCash*$tailGrowth/$discountYear
            $previousSite = $currentSite
        }
    }
    if ($version -ge 4) {
        $discountYear = $yearFactor
        foreach ($period in 11..$lastCouponYear) {
            $discountYear *= 1+$rate
            $pvCoupons += (Coupon-Saving $interestRate $period) * (1-$case.Tax) / $discountYear
        }
    }
    $value = ($explicitPV+$pvTerminal+$assetsExcess+$pvFinite-$pvEmbedded+$pvCoupons)/$shares
    [pscustomobject]@{ ID=$id; Raw=$value; Value=(Positive $value); Probability=$case.P
        P1EBIT=$rows[0].EBIT; P1FCFE=$rows[0].FCFE; P1Rev=$rows[0].Revenue; P1Interest=$rows[0].Interest
        P10EBIT=$last.EBIT; P10DA=$last.DA; P10Capex=$last.Capex; P10Rev=$last.Revenue
        P10Reinvestment=$last.Reinvest; P10Growth=$last.Revenue/$rows[8].Revenue-1
        P6Reinvestment=$rows[5].Reinvest; P6Revenue=$rows[5].Revenue; P6EBIT=$rows[5].EBIT
        LateIncrementalMargin=($last.EBIT-$rows[5].EBIT)/($last.Revenue-$rows[5].Revenue)
        AnnualPV=$explicitPV; TerminalPV=$pvTerminal; NOPAT11=$nopat; NetInvestment11=$terminalNetInvestment
        R=$return; G=$growth; Debt11=$terminalDebt; FCFE11=$owner11; FinitePV=$pvFinite; EmbeddedPV=$pvEmbedded
        CouponPV=$pvCoupons; Surplus=$assetsExcess
        DebtRatioMax=$worstDebtRatio; Rows=$rows }
}

'TRAILING'
[pscustomobject]$trailing | ConvertTo-Json -Compress
"ValuationRate=$discount Shares=$shares DebtShare=$netDebtShare Excess=$excessAssets Cash=$cashNov OperatingCash=$keptCashNov"
"CorrectedExcess=$($excessAssets+$openingCashSaving) CorrectedCash=$($cashNov+$openingCashSaving) CashInterestSavingOctNov=$openingCashSaving"
$quarterAdj = $quarterEBIT+$q.DA+$q.Closure+$q.JV/(1-$c.AffiliateTax)-$q.NCI
"FY26 sales=$([decimal]4725.141+$quarterSales) adjusted EBITDA=$([decimal]2167.421+$quarterAdj) DA=$([decimal]482.010+$q.DA) capex=$([decimal]250.781+$q.Capex)"
"Original B construction and ramp capex=$priorBConstruction corrected=$campaignBudget multiple=$budgetMultiple"

$report = foreach ($id in $paths.Keys) {
    $repeat = Value-Case $id $discount 0 $false $false
    $calendar = Value-Case $id $discount 1 $false $false
    $capital = Value-Case $id $discount 2 $false $false
    $finite = Value-Case $id $discount 3 $false $false
    $corrected = Value-Case $id $discount 4 $false $false
    $less = Value-Case $id ($discount-[decimal]0.01) 4 $false $false
    $more = Value-Case $id ($discount+[decimal]0.01) 4 $false $false
    $noNewDebt = Value-Case $id $discount 4 $true $false
    $noFade = Value-Case $id $discount 4 $false $true
    $repeatFreeze = Value-Case $id $discount 0 $false $true
    if ($Full) {
        Write-Host "P1-P10 $id"
        $corrected.Rows | ConvertTo-Csv -NoTypeInformation | Write-Host
    }
    [pscustomobject]@{ ID=$id; Probability=$repeat.Probability; Recomputed=$repeat.Value; FollowingR1=$calendar.Value
        FollowingR2=$capital.Value; FollowingR3=$finite.Value; Corrected=$corrected.Value; Less=$less.Value; More=$more.Value
        Frozen=$noFade.Value; NoNewDebt=$noNewDebt.Value; OriginalFreeze=$repeatFreeze.Value
        P1EBIT=$corrected.P1EBIT; P1FCFE=$corrected.P1FCFE; P1Rev=$corrected.P1Rev; P1Interest=$corrected.P1Interest
        P10EBIT=$corrected.P10EBIT; P10Rev=$corrected.P10Rev; P10Growth=$corrected.P10Growth
        P10Capex=$corrected.P10Capex; P10DA=$corrected.P10DA; P10Reinvestment=$corrected.P10Reinvestment
        LateIncrementalMargin=$corrected.LateIncrementalMargin
        NOPAT11=$corrected.NOPAT11; R=$corrected.R; G=$corrected.G; NetInvestment11=$corrected.NetInvestment11
        FCFE11=$corrected.FCFE11; Debt11=$corrected.Debt11; DebtMax=$corrected.DebtRatioMax
        AnnualPV=$corrected.AnnualPV; GordonPV=$corrected.TerminalPV; FinitePV=$corrected.FinitePV; EmbeddedPV=$corrected.EmbeddedPV
        CouponPV=$corrected.CouponPV; Surplus=$corrected.Surplus }
}
$report | ConvertTo-Csv -NoTypeInformation
'COMPACT USD PER SHARE'
$report | Select-Object ID, @{n='Original';e={'{0:F2}' -f $_.Recomputed}},
    @{n='R1';e={'{0:F2}' -f $_.FollowingR1}}, @{n='R2';e={'{0:F2}' -f $_.FollowingR2}},
    @{n='R3';e={'{0:F2}' -f $_.FollowingR3}}, @{n='Final';e={'{0:F2}' -f $_.Corrected}},
    @{n='Less';e={'{0:F2}' -f $_.Less}}, @{n='More';e={'{0:F2}' -f $_.More}},
    @{n='NoNewDebt';e={'{0:F2}' -f $_.NoNewDebt}}, @{n='Frozen';e={'{0:F2}' -f $_.Frozen}} |
    Format-Table -AutoSize
$gRaw = ((Total $distress.Assets)-(Total $distress.Claims))/((Product-Factor $discount $distress.Year)*$shares)
"G raw=$gRaw floored=$(Positive $gRaw)"
[decimal]$lastWeighted=0
foreach ($mode in 'Recomputed','FollowingR1','FollowingR2','FollowingR3','Corrected') {
    [decimal]$totalValue = $distress.P*(Positive $gRaw)
    foreach ($outcome in $report) { $totalValue += $outcome.Probability*$outcome.$mode }
    "$mode weighted=$totalValue change=$($totalValue-$lastWeighted)"
    $lastWeighted=$totalValue
}


