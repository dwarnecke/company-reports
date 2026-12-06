# Yum China independent valuation audit. USD millions except shares, stores and rates.
# Model assumption inputs are transcribed here to reproduce and test the published driver paths.
$ErrorActionPreference = 'Stop'

# Treasury November 30 par yield and Damodaran November 1 adjusted-payout premium.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$shares = [decimal]335.908655
$valuationDate = [datetime]'2026-11-30'
$tax = [decimal]0.275
$nciRate = [decimal]0.056
$minimumCash = [decimal]535
$restrictedStoredValueDeposit = [decimal]21
$trappedCashProxy = [decimal]649
$meituan = [decimal]39
$taxCashHistory = [decimal[]](370,393,324,311,266)
$pretaxHistory = [decimal[]](1358,1331,1226,1269,1152)

# Q3 2026 10-Q pp. 5-6 and Notes 7, 9, 10 and 11.
$bs = [ordered]@{
    Cash=535; ShortDeposits=1132; LongDeposits=670; EquityInvestments=390
    Receivables=117; Inventory=434; Prepaids=390; Payables=2234; TaxPayable=135
    CapexPayable=133; Fixed=2660; Goodwill=2046; Intangibles=1416
    RightOfUse=2072; CurrentOperatingLease=425; LongOperatingLease=1709
    CurrentFinanceLease=6; LongFinanceLease=47; BankDebt=1549
    OtherAssets=379; DeferredTaxAssets=166; DeferredTaxLiabilities=468; OtherLiabilities=169
    CommonEquity=5361; MinorityEquity=735; PizzaBrand=1264
}
# Q3 10-Q MD&A and FY2025 Form 10-K. Segment order: KFC owned/other, Pizza owned/other,
# All Other external, corporate external. Corporate segment includes procurement.
$ytdRevenue = [decimal[]](7251,137,1885,28,168,417)
$q425Revenue = [decimal[]](2087,38,529,11,53,105)
$q426Growth = [decimal[]](0.075,0.30,0.055,0.45,0.20,0.32)
$yearEnd25 = [decimal[]](11032,1965,3830,338)
$sep26 = [decimal[]](11749,2558,4136,604)
$q4NewCore = [decimal[]](393,180)
$q4FranchiseMix = [decimal]0.45
$otherYearEnd26 = [decimal]930
$q4UnitShareOpenedByNov = [decimal]0.30
$decShareQ4 = [decimal]1 / [decimal]3
$janNovShareAnnual = [decimal]11 / [decimal]12
$q425BaseOpMargin = [decimal]187 / [decimal]2823
$q426FullQuarterPizzaRoyaltySaving = [decimal]0.027
$fy26Capex = [decimal]650
$ytd26Capex = [decimal]417
$q426DA = [decimal]122
$q426WC = [decimal]90
$q426GrossInterest = [decimal]8
$q426NonOperatingPretaxIncome = [decimal]15
$q426Sbc = [decimal]11
$q426MinorityIncomeAndDistributions = [decimal]14
$capitalReturnTarget = [decimal]1500
$capitalReturnsYtd = [decimal]1080
$decDividend = [decimal]98
# Cash used through November is an allocation of the implied Q4 envelope, not an execution disclosure.
$octNovBuybackFraction = [decimal]2 / [decimal]3

# Anchor columns P1, P4, P7, P10. Percent inputs below are entered as decimals.
# Core growth is fiscal FY27 in first column and rolling year end in later columns.
# KFC/PH Vol and Ticket are like-for-like; FloorMix adjusts for average unit maturation/site mix.
# The four unit growth series are total net openings split by the marginal franchise mix.
$case = [ordered]@{
 A = @{
   Probability=[decimal]0.60; G=[decimal]0.0225; R=[decimal]0.14; Fade=4
   Kg=0.100,0.084,0.039,0.018; Pg=0.125,0.100,0.050,0.022
   Kfr=0.47,0.47,0.46,0.45; Pfr=0.48,0.49,0.48,0.46
   Kv=0.030,0.026,0.019,0.015; Kt=-0.015,-0.007,0.001,0.009; Km=-0.014,-0.012,-0.008,-0.007
   Pv=0.044,0.032,0.022,0.016; Pt=-0.028,-0.009,0.003,0.007; Pm=-0.016,-0.013,-0.008,-0.006
   Kff=-0.02,-0.015,-0.005,0.003; Pff=-0.03,-0.020,-0.006,0.002; Ct=-0.018,-0.012,-0.006,0.005; Og=0.07,0.055,0.035,0.023
   Kfood=0.307,0.310,0.313,0.314; Klabor=0.268,0.267,0.268,0.269; Kocc=0.248,0.243,0.243,0.244
   Pfood=0.335,0.332,0.332,0.334; Plabor=0.275,0.273,0.274,0.276; Pocc=0.238,0.235,0.235,0.236
   Ksupport=0.032,0.031,0.031,0.032; Psupport=0.050,0.047,0.046,0.047
   KfcContribution=0.36,0.38,0.38,0.37; PhContribution=0.30,0.32,0.33,0.33
   CorporateTake=0.06,0.06,0.06,0.06; CorporateGna=0.0167,0.0157,0.0154,0.0156; OtherMargin=0.00,0.03,0.04,0.04
   Maintain=0.026,0.0285,0.039,0.047; SupportCapex=0.0045,0.0045,0.0045,0.0045
   DA=0.0355,0.0340,0.0340,0.0345; WC=-0.051,-0.051,-0.050,-0.050
   Interest=0.0275,0.030,0.030,0.030
 }
 B = @{
   Probability=[decimal]0.20; G=[decimal]0.0225; R=[decimal]0.165; Fade=7
   Kg=0.117,0.103,0.055,0.020; Pg=0.145,0.130,0.065,0.026
   Kfr=0.63,0.68,0.68,0.65; Pfr=0.65,0.70,0.70,0.67
   Kv=0.031,0.029,0.020,0.016; Kt=-0.014,-0.006,0.004,0.010; Km=-0.010,-0.008,-0.005,-0.005
   Pv=0.044,0.036,0.025,0.018; Pt=-0.026,-0.009,0.004,0.009; Pm=-0.012,-0.010,-0.006,-0.005
   Kff=-0.035,-0.025,-0.010,0.004; Pff=-0.045,-0.03,-0.014,0.004; Ct=-0.030,-0.021,-0.009,0.006; Og=0.075,0.065,0.039,0.026
   Kfood=0.3065,0.308,0.309,0.312; Klabor=0.267,0.264,0.264,0.265; Kocc=0.248,0.241,0.240,0.241
   Pfood=0.334,0.330,0.329,0.332; Plabor=0.275,0.271,0.270,0.272; Pocc=0.237,0.232,0.232,0.234
   Ksupport=0.032,0.031,0.031,0.032; Psupport=0.050,0.047,0.046,0.047
   KfcContribution=0.36,0.40,0.42,0.41; PhContribution=0.30,0.35,0.38,0.37
   CorporateTake=0.06,0.07,0.075,0.075; CorporateGna=0.0168,0.0156,0.0150,0.0150; OtherMargin=0.00,0.03,0.04,0.04
   Maintain=0.026,0.028,0.037,0.043; SupportCapex=0.005,0.0055,0.0065,0.0080
   DA=0.0350,0.0330,0.0320,0.0325; WC=-0.051,-0.052,-0.053,-0.053
   Interest=0.0275,0.029,0.029,0.029
 }
 C = @{
   Probability=[decimal]0.15; G=[decimal]0.0175; R=[decimal]0.115; Fade=4
   Kg=0.086,0.042,0.020,0.010; Pg=0.100,0.050,0.026,0.014
   Kfr=0.45,0.46,0.48,0.46; Pfr=0.46,0.48,0.49,0.47
   Kv=0.022,0.016,0.010,0.012; Kt=-0.025,-0.019,-0.004,0.006; Km=-0.016,-0.009,-0.006,-0.003
   Pv=0.032,0.019,0.013,0.014; Pt=-0.044,-0.023,-0.006,0.004; Pm=-0.020,-0.012,-0.006,-0.004
   Kff=-0.038,-0.032,-0.012,0.004; Pff=-0.041,-0.036,-0.015,0.002; Ct=-0.026,-0.020,-0.009,0.002; Og=0.05,0.034,0.023,0.017
   Kfood=0.313,0.320,0.319,0.319; Klabor=0.271,0.279,0.277,0.278; Kocc=0.252,0.264,0.263,0.263
   Pfood=0.342,0.350,0.348,0.347; Plabor=0.285,0.290,0.289,0.288; Pocc=0.245,0.256,0.256,0.257
   Ksupport=0.033,0.034,0.034,0.034; Psupport=0.051,0.052,0.051,0.051
   KfcContribution=0.35,0.34,0.34,0.34; PhContribution=0.29,0.27,0.28,0.28
   CorporateTake=0.06,0.055,0.055,0.055; CorporateGna=0.017,0.017,0.0167,0.0165; OtherMargin=0.00,0.00,0.01,0.02
   Maintain=0.026,0.030,0.038,0.0425; SupportCapex=0.0050,0.0065,0.0055,0.0045
   DA=0.036,0.036,0.035,0.035; WC=-0.051,-0.045,-0.043,-0.043
   Interest=0.03,0.034,0.035,0.035
 }
 D = @{
   Probability=[decimal]0.03; G=[decimal]0.015; R=[decimal]0.105; Fade=9
   Kg=0.012,-0.003,0.000,-0.008,0.010; Pg=0.086,0.064,0.044,0.035,0.024
   Kfr=0.47,0.50,0.48,0.55,0.43; Pfr=0.49,0.50,0.49,0.49,0.48
   Kv=0.002,0.000,0.006,-0.025,0.012; Kt=-0.030,-0.023,-0.018,-0.035,0.004; Km=-0.010,-0.008,-0.007,-0.011,-0.005
   Pv=0.030,0.025,0.022,0.020,0.017; Pt=-0.005,0.001,0.004,0.004,0.007; Pm=-0.012,-0.009,-0.008,-0.008,-0.006
   Kff=-0.04,-0.03,-0.018,-0.05,0.002; Pff=-0.02,-0.010,-0.006,-0.006,0.004; Ct=-0.02,-0.016,-0.009,-0.045,0.001; Og=0.045,0.032,0.026,0.022,0.020
   Kfood=0.315,0.317,0.317,0.323,0.321; Klabor=0.271,0.275,0.275,0.282,0.278; Kocc=0.251,0.254,0.254,0.267,0.262
   Pfood=0.333,0.332,0.333,0.334,0.334; Plabor=0.274,0.274,0.275,0.275,0.275; Pocc=0.236,0.235,0.235,0.236,0.236
   Ksupport=0.033,0.034,0.035,0.038,0.035; Psupport=0.048,0.047,0.046,0.047,0.047
   KfcContribution=0.36,0.35,0.34,0.30,0.33; PhContribution=0.31,0.33,0.33,0.33,0.33
   CorporateTake=0.06,0.058,0.057,0.055,0.055; CorporateGna=0.0165,0.0167,0.0172,0.0180,0.0170; OtherMargin=0.02,0.03,0.04,0.04,0.04
   Maintain=0.032,0.036,0.037,0.037,0.0435; SupportCapex=0.0045,0.0045,0.0045,0.004,0.004
   DA=0.035,0.035,0.035,0.035,0.035; WC=-0.050,-0.048,-0.047,-0.041,-0.041
   Interest=0.031,0.033,0.034,0.040,0.040
 }
}
$yearsNormal = [int[]](1,4,7,10)
$yearsD = [int[]](3,6,8,9,10)
$franchiseStoreSalesRatioForKpi = [decimal]0.50
$buildCost = [decimal[]](0.194,0.149)
$buildInflation = [decimal]0.02
$sbcRate = [decimal]0.0034
$normalAcquisitions = [decimal]0
# Distress assumptions. Percentage recoveries are judgment, not observed bankruptcy results.
$eProbability = [decimal]0.02
$distress = @{
    Cash=0.65; Receivables=0.75; Inventory=0.45; Prepaids=0.10; Fixed=0.30
    PizzaBrand=0.40; QuotedInvestment=0.75; OtherStakeProceeds=75; KfcTransferPremium=650
    PayablesClaim=0.80; OperatingLeaseClaim=0.40; Administration=100
}




# Audited inputs from FY2025 10-K, Q3 2026 10-Q, and Q4 2025 earnings release.
# FY25, 9M26, 9M25. Cash-flow changes are reported as cash effects.
$history = [ordered]@{
    Revenue=@(11797,9886,8974); EBIT=@(1290,1246,1103)
    ConsolidatedNI=@(1004,930,851); CommonNI=@(929,864,789)
    DA=@(448,358,333); Capex=@(626,417,385); SBC=@(42,33,32)
    AR=@(-11,-19,-5); Inventory=@(-14,22,25); OtherWorkingAssets=@(-51,69,-19)
    Payables=@(-33,21,-9); AcquiredIP=@(0,1202,0); StrategicEquity=@(14,0,14)
    CFO=@(1466,1481,1341); Pretax=@(1358,1269,1152); Tax=@(369,345,313)
    CashTax=@(370,311,266)
}
$expected = @{A=56.1268; B=65.3766; C=29.5045; D=33.2464; E=0}
$historicQ4Ebit = [decimal[]](110,151,187)
$historicAnnualEbit = [decimal[]](1106,1162,1290)
$expectedSensitivity = @{
    A=[decimal[]](65.1925,49.3091,53.7582,58.9309)
    B=[decimal[]](76.2605,57.2012,63.1220,67.4547)
    C=[decimal[]](33.4701,26.4605,28.3513,28.8481)
    D=[decimal[]](37.1711,30.1824,32.2959,31.6833)
}
$publishedBuybackScript = Join-Path $PSScriptRoot '04-refute-repurchases.ps1'
$actualBuybacks = & $publishedBuybackScript -TotalOnly

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) { throw 'Discount control failed' }
$r = $treasury + $erp
$probabilitySum = $case.A.Probability + $case.B.Probability + $case.C.Probability + $case.D.Probability + $eProbability
if ($probabilitySum -ne 1) { throw 'Probabilities do not sum to one' }
$ttm = [ordered]@{}
foreach ($key in $history.Keys) {
    $values = $history[$key]
    $ttm[$key] = [decimal]$values[0] + $values[1] - $values[2]
}
$ttm['WCInvestment'] = -($ttm.AR + $ttm.Inventory + $ttm.OtherWorkingAssets + $ttm.Payables)

$debtAtStart = [decimal]($bs.BankDebt + $bs.CurrentFinanceLease + $bs.LongFinanceLease)
$bookLiquid = [decimal]($bs.Cash + $bs.ShortDeposits + $bs.LongDeposits)
$operatingRentDebt = $bs.CurrentOperatingLease + $bs.LongOperatingLease
$noncashWC = [decimal]($bs.Receivables + $bs.Inventory + $bs.Prepaids - $bs.Payables +
    $bs.CurrentOperatingLease + $bs.CurrentFinanceLease + $bs.CapexPayable)
$intangibles = $bs.Goodwill + $bs.Intangibles
$netOther = $bs.RightOfUse - $operatingRentDebt + $bs.OtherAssets - $bs.OtherLiabilities +
    $bs.DeferredTaxAssets - $bs.DeferredTaxLiabilities - $bs.CapexPayable - $bs.TaxPayable +
    $restrictedStoredValueDeposit
$startCapital = $minimumCash + $noncashWC + $bs.Fixed + $intangibles + $netOther
$financingCheck = $bs.CommonEquity + $bs.MinorityEquity + $debtAtStart - $bookLiquid - $bs.EquityInvestments +
    $minimumCash + $restrictedStoredValueDeposit
if ($startCapital -ne $financingCheck) { throw 'September balance sheet failed' }
$L = $debtAtStart / $startCapital

$dec26Revenue = [decimal[]]::new(6)
$fy26Revenue = [decimal[]]::new(6)
$q4Revenue = [decimal]0
$fy26Group = [decimal]0
for ($i=0; $i -lt 6; $i++) {
    $sales = $q425Revenue[$i] * (1 + $q426Growth[$i])
    $q4Revenue += $sales
    $dec26Revenue[$i] = $sales / [decimal]3
    $fy26Revenue[$i] = $ytdRevenue[$i] + $sales
    $fy26Group += $fy26Revenue[$i]
}
$q4Profit = $q4Revenue * [decimal]187 / 2823 + 3 * $dec26Revenue[2] * $q426FullQuarterPizzaRoyaltySaving
$fy26Profit = [decimal]1246 + $q4Profit
$q4CashCapex = $fy26Capex - $ytd26Capex
$priorStubCash = (($q4Profit + $q426NonOperatingPretaxIncome - $q426GrossInterest) * (1-$tax) -
    $q426MinorityIncomeAndDistributions + $q426Sbc + $q426DA - $q4CashCapex - $q426WC) * 2 / [decimal]3
$repurchaseProxy = ($capitalReturnTarget - $capitalReturnsYtd - $decDividend) * $octNovBuybackFraction
$cashWithoutBuybacks = $bookLiquid + $priorStubCash
$cashHoldingDeduction = $minimumCash + $restrictedStoredValueDeposit + $trappedCashProxy - $meituan
$novCapexNet = ($q4CashCapex-$q426DA)*2/[decimal]3
$novWorkingCapital = $noncashWC + $q426WC*2/[decimal]3
$novFixed = $bs.Fixed + $novCapexNet
$novCapital = $minimumCash + $novWorkingCapital + $novFixed + $intangibles + $netOther
$novRunRate = $fy26Group - $q4Revenue/[decimal]3 + [decimal]2823/3
$operatingCashRatio = $minimumCash / $novRunRate
$startingUnits = [decimal[]]::new(4)
$fiscalUnits = [decimal[]]::new(4)
for ($i=0; $i -lt 4; $i++) {
    $adds = $q4NewCore[[int][Math]::Floor($i/2)]
    $ownedOrFranchiseShare = 1-$q4FranchiseMix
    if ($i % 2 -eq 1) { $ownedOrFranchiseShare = $q4FranchiseMix }
    $fiscalUnits[$i] = $sep26[$i] + $adds * $ownedOrFranchiseShare
    $startingUnits[$i] = $sep26[$i] + $adds * $ownedOrFranchiseShare * $q4UnitShareOpenedByNov
}

function Expand-Drivers($id) {
    $result = @{}
    foreach ($key in $case[$id].Keys) {
        $anchors = $case[$id][$key]
        if ($anchors -isnot [array]) { continue }
        $rows = [decimal[]]::new(11)
        $intervals = $yearsNormal
        if ($id -eq 'D') { $intervals = $yearsD }
        for ($j=0; $j -lt $intervals.Count - 1; $j++) {
            $step = ([decimal]$anchors[$j+1] - [decimal]$anchors[$j]) / ($intervals[$j+1] - $intervals[$j])
            for ($p=$intervals[$j]; $p -le $intervals[$j+1]; $p++) {
                $rows[$p] = [decimal]$anchors[$j] + $step * ($p-$intervals[$j])
            }
        }
        if ($id -eq 'D') {
            $rows[1] = $allDrivers.A[$key][1]
            $rows[2] = $allDrivers.A[$key][2]
        }
        $result[$key] = $rows
    }
    return $result
}

$allDrivers = @{}
foreach ($id in @('A','B','C','D')) { $allDrivers[$id] = Expand-Drivers $id }

function Get-CostedProfit([decimal[]]$sales, $a, [int]$p) {
    $sum = $sales[0]+$sales[1]+$sales[2]+$sales[3]+$sales[4]+$sales[5]
    $ownedKfc = $sales[0]*(1-$a.Kfood[$p]-$a.Klabor[$p]-$a.Kocc[$p])
    $ownedPizza = $sales[2]*(1-$a.Pfood[$p]-$a.Plabor[$p]-$a.Pocc[$p])
    $kfc = $ownedKfc + $sales[1]*$a.KfcContribution[$p] - ($sales[0]+$sales[1])*$a.Ksupport[$p]
    $pizza = $ownedPizza + $sales[3]*$a.PhContribution[$p] - ($sales[2]+$sales[3])*$a.Psupport[$p]
    $other = $sales[4]*$a.OtherMargin[$p]
    $corporate = $sales[5]*$a.CorporateTake[$p] - $sum*$a.CorporateGna[$p]
    [pscustomobject]@{Sales=$sum; EBIT=$kfc+$pizza+$other+$corporate; Kfc=$kfc; Pizza=$pizza
        Food=$sales[0]*$a.Kfood[$p]+$sales[2]*$a.Pfood[$p]
        Labor=$sales[0]*$a.Klabor[$p]+$sales[2]*$a.Plabor[$p]
        Occupancy=$sales[0]*$a.Kocc[$p]+$sales[2]*$a.Pocc[$p]
        BrandSupport=($sales[0]+$sales[1])*$a.Ksupport[$p]+($sales[2]+$sales[3])*$a.Psupport[$p]
        CorporateGna=$sum*$a.CorporateGna[$p]
    }
}

function Get-CashCapex([decimal[]]$sales, [decimal]$groupSales, $a, [int]$p, [decimal[]]$openings, [decimal]$inflation) {
    $maintenance = ($sales[0]+$sales[2])*$a.Maintain[$p] + $groupSales*$a.SupportCapex[$p]
    $builds = [Math]::Max($openings[0],[decimal]0)*$buildCost[0] + [Math]::Max($openings[2],[decimal]0)*$buildCost[1]
    return $maintenance + $builds * $inflation
}

function Rebuild([string]$id,[decimal]$rate,[decimal]$buybacks,[bool]$seasonal,[string]$sensitivity='Base') {
    $a = $allDrivers[$id]
    $terms = $case[$id]
    $borrowShare = $L
    if ($sensitivity -eq 'NoBorrow') { $borrowShare = [decimal]0 }
    $openingCapital = $novCapital
    $openingEquity = $novCapital - $debtAtStart - $bs.MinorityEquity
    $openingDebt = $debtAtStart
    $fixed = $novFixed
    $acquiredOperatingCapital = [decimal]0
    $lastWC = $novWorkingCapital + $minimumCash
    $lastUnits = $startingUnits
    $lastAverage = [decimal[]]::new(4)
    $lastSales = [decimal[]]::new(6)
    $lastRevenue = $novRunRate
    $discount = [decimal]1
    $buildMultiplier = [decimal]1
    $valueOfYears = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($p=1; $p -le 10; $p++) {
        $endUnits = [decimal[]]::new(4)
        $adds = [decimal[]]::new(4)
        $average = [decimal[]]::new(4)
        $baseUnits = $lastUnits
        if ($p -eq 1) { $baseUnits = $fiscalUnits }
        $newKfc = ($baseUnits[0]+$baseUnits[1])*$a.Kg[$p]
        $newPizza = ($baseUnits[2]+$baseUnits[3])*$a.Pg[$p]
        $adds[1] = $newKfc*$a.Kfr[$p]
        $adds[0] = $newKfc-$adds[1]
        $adds[3] = $newPizza*$a.Pfr[$p]
        $adds[2] = $newPizza-$adds[3]
        $multipliers = @(
            ((1+$a.Kv[$p])*(1+$a.Kt[$p])*(1+$a.Km[$p])),
            (1+$a.Kff[$p]),
            ((1+$a.Pv[$p])*(1+$a.Pt[$p])*(1+$a.Pm[$p])),
            (1+$a.Pff[$p])
        )
        $sales = [decimal[]]::new(6)
        for ($i=0; $i -lt 4; $i++) {
            if ($p -eq 1) {
                $endUnits[$i] = $baseUnits[$i]+$adds[$i]*11/[decimal]12
                $lastAverage[$i] = ($yearEnd25[$i]+$fiscalUnits[$i])/[decimal]2
                $average27 = $fiscalUnits[$i]+$adds[$i]/[decimal]2
                $sales[$i] = $fy26Revenue[$i]*$average27/$lastAverage[$i]*$multipliers[$i]
            } else {
                $endUnits[$i] = $baseUnits[$i]+$adds[$i]
                $average[$i] = ($lastUnits[$i]+$endUnits[$i])/[decimal]2
                $sales[$i] = $lastSales[$i]*$average[$i]/$lastAverage[$i]*$multipliers[$i]
            }
        }
        if ($p -eq 1) {
            $sales[4] = $fy26Revenue[4]*(1+$a.Og[$p])
            $average27Franchise = $fiscalUnits[1]+$fiscalUnits[3]+($adds[1]+$adds[3])/[decimal]2
            $sales[5] = $fy26Revenue[5]*$average27Franchise/($lastAverage[1]+$lastAverage[3])*(1+$a.Ct[$p])
        } else {
            $sales[4] = $lastSales[4]*(1+$a.Og[$p])
            $sales[5] = $lastSales[5]*($average[1]+$average[3])/($lastAverage[1]+$lastAverage[3])*(1+$a.Ct[$p])
        }
        $profit = Get-CostedProfit $sales $a $p
        $capex = Get-CashCapex $sales $profit.Sales $a $p $adds $buildMultiplier
        $da = $profit.Sales*$a.DA[$p]
        $ebit = $profit.EBIT
        $nci = $profit.Kfc*$nciRate
        if ($p -eq 1) {
            $fiscal27 = [pscustomobject]@{Sales=$profit.Sales; EBIT=$ebit; Capex=$capex; DA=$da; Openings=$newKfc+$newPizza}
            $ebitDecShare = [decimal]1/12
            $daDecShare = $capexDecShare = $nciDecShare = $ebitDecShare
            if ($seasonal) {
                $ebitDecShare = $q4Profit/(3*$fy26Profit)
                $daDecShare = $q426DA/(3*([decimal]358+$q426DA))
                $capexDecShare = $q4CashCapex/(3*$fy26Capex)
                $nciDecShare = $q426MinorityIncomeAndDistributions/(3*([decimal]66+$q426MinorityIncomeAndDistributions))
            }
            for ($i=0; $i -lt 6; $i++) {
                $revenueDecShare = [decimal]1/12
                if ($seasonal) { $revenueDecShare = $dec26Revenue[$i]/$fy26Revenue[$i] }
                $sales[$i] = $dec26Revenue[$i]+$sales[$i]*(1-$revenueDecShare)
            }
            for ($i=0; $i -lt 4; $i++) { $average[$i] = ($lastUnits[$i]+$endUnits[$i])/[decimal]2 }
            $ebit = $q4Profit/3 + $ebit*(1-$ebitDecShare)
            $capex = $q4CashCapex/3 + $capex*(1-$capexDecShare)
            $da = $q426DA/3 + $da*(1-$daDecShare)
            $nci = $q426MinorityIncomeAndDistributions/3 + $nci*(1-$nciDecShare)
        }
        $revenue = $sales[0]+$sales[1]+$sales[2]+$sales[3]+$sales[4]+$sales[5]
        $wcShare = $a.WC[$p]
        if ($sensitivity -eq 'Hold' -and $p -gt $terms.Fade) {
            $anchor = $rows[$terms.Fade-1]
            $ebit = $anchor.EBIT/$anchor.Revenue*$revenue
            $capex = $anchor.Capex/$anchor.Revenue*$revenue
            $da = $anchor.DA/$anchor.Revenue*$revenue
            $wcShare = $anchor.NoncashWC/$anchor.Revenue
        }
        $operatingCash = $operatingCashRatio*$revenue
        $nwc = $wcShare*$revenue
        $endWC = $operatingCash+$nwc
        $workingCapitalUse = $endWC-$lastWC
        $capitalUse = $capex-$da+$workingCapitalUse+$normalAcquisitions
        $interest = $openingDebt*$a.Interest[$p]
        $taxes = ($ebit-$interest)*$tax
        $commonNI = $ebit-$interest-$taxes-$nci
        $newDebt = $borrowShare*$capitalUse
        $ownerCash = $commonNI+$da-$capex-$workingCapitalUse-$normalAcquisitions+$newDebt
        $endDebt = $openingDebt+$newDebt
        $endEquity = $openingEquity+$commonNI-$ownerCash
        $fixed += $capex-$da
        $acquiredOperatingCapital += $normalAcquisitions
        $endCapital = $operatingCash+$nwc+$fixed+$intangibles+$netOther+$acquiredOperatingCapital
        if ([Math]::Abs($endCapital-$endDebt-$bs.MinorityEquity-$endEquity) -gt [decimal]0.00000001 -or
            [Math]::Abs($endCapital-$openingCapital-$capitalUse) -gt [decimal]0.00000001) {
            throw "Cash and balance sheet failed for $id at period $p"
        }
        $discount *= 1+$rate
        $valueOfYears += $ownerCash/$discount
        $salesProxy = $sales[0]*(1+$franchiseStoreSalesRatioForKpi*$average[1]/$average[0])
        $rows.Add([pscustomobject]@{P=$p; Revenue=$revenue; Growth=$revenue/$lastRevenue-1; EBIT=$ebit
            KfcEbit=$profit.Kfc; PizzaEbit=$profit.Pizza; PizzaRevenue=$sales[2]+$sales[3]; NCI=$nci
            KfcRevenue=$sales[0]+$sales[1]; FranchiseStores=$endUnits[1]+$endUnits[3]; CoreStores=$endUnits[0]+$endUnits[1]+$endUnits[2]+$endUnits[3]
            Interest=$interest; Taxes=$taxes; CommonNI=$commonNI; DA=$da; Capex=$capex; WCUse=$workingCapitalUse
            NetInvestment=$capitalUse; Borrowed=$newDebt; Cash=$ownerCash; Capital=$endCapital
            Debt=$endDebt; CommonEquity=$endEquity; OperatingCash=$operatingCash; NoncashWC=$nwc
            Fixed=$fixed; KfcSalesProxy=$salesProxy; Margin=$ebit/$revenue; SBC=$revenue*$sbcRate
        })
        $lastUnits = $endUnits
        $lastAverage = $average
        $lastSales = $sales
        $lastRevenue = $revenue
        $lastWC = $endWC
        $openingDebt = $endDebt
        $openingCapital = $endCapital
        $openingEquity = $endEquity
        $buildMultiplier *= 1+$buildInflation
    }
    $g = $terms.G
    $last = $rows[9]
    if ([Math]::Abs($last.Growth-$g) -gt [decimal]0.02) { throw 'Growth fade failed' }
    if ($id -eq 'D') {
        for ($i=2; $i -le 3; $i++) {
            $rolling = [decimal]0
            for ($j=$i; $j -lt $i+5; $j++) { $rolling += $rows[$j].KfcSalesProxy }
            if ($rolling/5 -ge $rows[$i-1].KfcSalesProxy) { throw 'D did not meet its modeled loss trigger' }
        }
    }
    $nextMarginEarnings = $last.EBIT*(1+$g)
    $nopat = $nextMarginEarnings*(1-$tax)
    $nextInvestment = $g/$terms.R*$nopat
    $nextBorrow = $borrowShare*$nextInvestment
    $nextInterest = $last.Debt*$a.Interest[10]
    $nextIncome = $nopat-$nextInterest*(1-$tax)-$last.NCI*(1+$g)
    $nextCash = $nextIncome-$nextInvestment+$nextBorrow
    $terminalValue = $nextCash/($rate-$g)
    $valueOfTerminal = $terminalValue/$discount
    $excess = $cashWithoutBuybacks-$buybacks-$cashHoldingDeduction
    $valueUnfloored = ($valueOfYears+$valueOfTerminal+$excess)/$shares
    [pscustomobject]@{ID=$id; Rows=$rows; Fiscal27=$fiscal27; Excess=$excess; PeriodPV=$valueOfYears
        TerminalPV=$valueOfTerminal; Terminal=$terminalValue; Discount=$discount
        Nopat11=$nopat; Invest11=$nextInvestment; NI11=$nextIncome; FCFE11=$nextCash
        Borrow11=$nextBorrow; ImpliedBorrowForInterestGrowth=$last.Debt*$g; Value=[Math]::Max($valueUnfloored,[decimal]0)
    }
}

function Recover([decimal]$rate,[decimal]$buybacks) {
    $recoverable = ($cashWithoutBuybacks-$buybacks)*[decimal]$distress.Cash +
        $bs.Receivables*[decimal]$distress.Receivables + $bs.Inventory*[decimal]$distress.Inventory +
        $bs.Prepaids*[decimal]$distress.Prepaids + $novFixed*[decimal]$distress.Fixed +
        $bs.PizzaBrand*[decimal]$distress.PizzaBrand + $meituan*[decimal]$distress.QuotedInvestment +
        [decimal]$distress.OtherStakeProceeds + [decimal]$distress.KfcTransferPremium
    $liabilities = $debtAtStart + ($bs.Payables-$bs.CurrentOperatingLease-$bs.CurrentFinanceLease)*[decimal]$distress.PayablesClaim +
        $bs.TaxPayable + $operatingRentDebt*[decimal]$distress.OperatingLeaseClaim + $bs.OtherLiabilities + [decimal]$distress.Administration
    $residual = ($recoverable-$liabilities)/(1+$rate)/$shares
    [pscustomobject]@{Assets=$recoverable; Claims=$liabilities; Unfloored=$residual; Value=[Math]::Max($residual,[decimal]0)}
}

function Write-Data($rows,[string[]]$fields) {
    Write-Output ($fields -join '|')
    foreach ($row in $rows) {
        $values = foreach ($field in $fields) {
            $value = $row.$field
            if ($value -is [decimal]) { $value.ToString('0.000000',[cultureinfo]::InvariantCulture) }
            else { $value }
        }
        Write-Output ($values -join '|')
    }
}

$ttm | Format-Table -AutoSize
Write-Output ('r={0}, shares={1}, L={2}, Oct-Nov operating cash={3:F6}, modeled repurchases={4:F6}, sourced repurchases={5:F6}' -f
    $r,$shares,$L,$priorStubCash,$repurchaseProxy,$actualBuybacks)
Write-Output ('Projected Q4 and FY26 sales and EBIT {0:F6}/{1:F6}; {2:F6}/{3:F6}; opening operating capital {4}' -f
    $q4Revenue,$q4Profit,$fy26Group,$fy26Profit,$novCapital)
Write-Output ('December shares: EBIT {0:P4}, capex {1:P4}, DA {2:P4}, NCI {3:P4}' -f
    ($q4Profit/(3*$fy26Profit)),($q4CashCapex/(3*$fy26Capex)),($q426DA/(3*([decimal]358+$q426DA))),
    ($q426MinorityIncomeAndDistributions/(3*([decimal]66+$q426MinorityIncomeAndDistributions))))
for ($i=0; $i -lt $historicQ4Ebit.Count; $i++) {
    Write-Output ('FY{0} Q4 EBIT share {1:P4}' -f (2023+$i),($historicQ4Ebit[$i]/$historicAnnualEbit[$i]))
}
$totOriginal = $totBuyback = $totFinal = [decimal]0
foreach ($id in @('A','B','C','D')) {
    $base = Rebuild $id $r $repurchaseProxy $false
    $cashOnly = Rebuild $id $r $actualBuybacks $false
    $final = Rebuild $id $r $actualBuybacks $true
    $minus = Rebuild $id ($r-[decimal]0.01) $actualBuybacks $true
    $plus = Rebuild $id ($r+[decimal]0.01) $actualBuybacks $true
    $hold = Rebuild $id $r $actualBuybacks $true Hold
    $noBorrow = Rebuild $id $r $actualBuybacks $true NoBorrow
    if ([Math]::Abs($base.Value-[decimal]$expected[$id]) -gt [decimal]0.0001) {
        throw "Independent reproduction departed from the model for $id"
    }
    $referenceSensitivity = @(
        (Rebuild $id ($r-[decimal]0.01) $repurchaseProxy $false),
        (Rebuild $id ($r+[decimal]0.01) $repurchaseProxy $false),
        (Rebuild $id $r $repurchaseProxy $false NoBorrow),
        (Rebuild $id $r $repurchaseProxy $false Hold)
    )
    for ($i=0; $i -lt $referenceSensitivity.Count; $i++) {
        if ([Math]::Abs($referenceSensitivity[$i].Value-$expectedSensitivity[$id][$i]) -gt [decimal]0.0001) {
            throw "Independent reproduction departed from the model sensitivity for $id"
        }
    }
    $prob = $case[$id].Probability
    $totOriginal += $base.Value*$prob
    $totBuyback += $cashOnly.Value*$prob
    $totFinal += $final.Value*$prob
    Write-Output ('{0} original {1:F7}; repurchase {2:F7}; seasonal {3:F7}; sensitivities {4:F7} {5:F7} {6:F7} {7:F7}; excess {8:F6}' -f
        $id,$base.Value,$cashOnly.Value,$final.Value,$minus.Value,$plus.Value,$noBorrow.Value,$hold.Value,$final.Excess)
    $first = $final.Rows[0]
    $last = $final.Rows[9]
    Write-Output ('{0} incremental EBIT margin P1-P10 {1:P4}; PH sales and EBIT shares {2:P4}/{3:P4}; peak debt {4:F3}' -f
        $id,(($last.EBIT-$first.EBIT)/($last.Revenue-$first.Revenue)),($last.PizzaRevenue/$last.Revenue),($last.PizzaEbit/$last.EBIT),
        (($final.Rows | Measure-Object Debt -Maximum).Maximum))
    if ($id -eq 'D') {
        for ($i=2; $i -le 3; $i++) {
            $rolling = [decimal]0
            for ($j=$i; $j -lt $i+5; $j++) { $rolling += $final.Rows[$j].KfcSalesProxy }
            Write-Output ('D contract proxy window {0} average {1:F3}, benchmark {2:F3}' -f ($i-1),($rolling/5),$final.Rows[$i-1].KfcSalesProxy)
        }
    }
    Write-Data @($base,$final) @('PeriodPV','TerminalPV','Terminal','Discount','Nopat11','Invest11','NI11','Borrow11','FCFE11','ImpliedBorrowForInterestGrowth')
    Write-Data $final.Rows @('P','Revenue','Growth','EBIT','Margin','KfcEbit','PizzaEbit','CommonNI','DA','Capex','WCUse','NetInvestment',
        'Borrowed','Cash','Capital','Debt','FranchiseStores','CoreStores','PizzaRevenue','KfcSalesProxy')
}
$eOld = Recover $r $repurchaseProxy
$eNew = Recover $r $actualBuybacks
Write-Data @($eOld,$eNew) @('Assets','Claims','Unfloored','Value')
Write-Output ('Weighted {0:F9} -> {1:F9} -> {2:F9}; signed steps {3:+0.000000000;-0.000000000;0} and {4:+0.000000000;-0.000000000;0}' -f
    $totOriginal,$totBuyback,$totFinal,($totBuyback-$totOriginal),($totFinal-$totBuyback))

