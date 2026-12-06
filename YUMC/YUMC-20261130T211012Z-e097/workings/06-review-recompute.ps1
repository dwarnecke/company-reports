# Yum China Review rebuild as of November 30, 2026. USD millions except where stated.
# The Model driver declarations below are reproduced as editable inputs.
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

# Independent Review inputs. No prior valuation function or output is imported.
$fy25Sales = [decimal]11797
$fy25Operating = [decimal]1290
$thirdQuarterYtdOperating = [decimal]1246
$thirdQuarterYtdDA = [decimal]358
$thirdQuarterYtdMinority = [decimal]66
$fy25FourthQuarter = [decimal]2823
$historyR2QuarterEbit = [decimal[]](110,151,187)
$historyR2FullEbit = [decimal[]](1106,1162,1290)
$hkdQuote = [decimal]85.656
$usdQuote = [decimal]670.8
$pizzaOpeningsC1 = [decimal]800
$pizzaMarginC2 = @{A=[decimal]0.165; B=[decimal]0.1675; D=[decimal]0.165}
$scenarioNames = [ordered]@{
    A='Hybrid Expansion'; B='Franchise Acceleration'; C='Platform Dependence'
    D='KFC Exclusivity Loss'; E='Financial Restructuring'
}
$publishedWeighted = [decimal[]](52.174451577,52.254918693,52.542347708,52.842279580,53.032818509)
$publishedCompareSensitivities = @{
    A=[decimal[]](66.39,50.28,54.80,60.58)
    B=[decimal[]](77.05,57.88,63.85,68.41)
    C=[decimal[]](33.78,26.74,28.65,29.14)
    D=[decimal[]](38.20,31.05,33.22,32.68)
}
$links = @{
    Repurchases = Join-Path $PSScriptRoot '04-refute-repurchases.ps1'
    Model = Join-Path (Split-Path $PSScriptRoot) '03-model.md'
    Refute = Join-Path (Split-Path $PSScriptRoot) '04-refute.md'
    Compare = Join-Path (Split-Path $PSScriptRoot) '05-compare.md'
}
$decimalTolerance = [decimal]0.000000001
$invariant = [cultureinfo]::InvariantCulture

if ([decimal]121 / (([decimal]1.10)*([decimal]1.10)) -ne [decimal]100) { throw 'Discount calculation check failed' }
$discountRate = $treasury + $erp
if ($discountRate -ne [decimal]0.0934) { throw 'Discount rate differed from the verified inputs' }

function Sum-Decimal($values) {
    $sum = [decimal]0
    foreach ($number in $values) { $sum += [decimal]$number }
    return $sum
}

function Cent([decimal]$amount) {
    return [Math]::Round($amount,2,[MidpointRounding]::AwayFromZero)
}

# Read the transcribed primary trade data. Recalculate totals and verify counts independently.
$tradeRows = Get-Content -Encoding UTF8 -LiteralPath $links.Repurchases |
    Where-Object { $_ -match '^2026-(10|11)-\d\d,(USD|HKD),' } |
    ConvertFrom-Csv -Header Date,Currency,Shares,Amount,Source
$totalsByCurrency = @{USD=[decimal]0; HKD=[decimal]0}
$tradeShares = [decimal]0
$tradeKeys = @{}
foreach ($lot in $tradeRows) {
    $key = $lot.Date + $lot.Currency
    if ($tradeKeys.ContainsKey($key)) { throw "Duplicate trade $key" }
    $tradeKeys.Add($key,$true)
    $totalsByCurrency[$lot.Currency] += [decimal]::Parse($lot.Amount,$invariant)
    $tradeShares += [decimal]$lot.Shares
}
if ($tradeShares -ne (12047802-8151674+80431)) { throw 'Share repurchases fail HKEX mandate reconciliation' }
$consideration = ($totalsByCurrency.USD + $totalsByCurrency.HKD*($hkdQuote/$usdQuote))/[decimal]1000000
$estimatedConsideration = ([decimal]1500-1080-98)*2/3

$netDebtOpening = [decimal]($bs.BankDebt+$bs.CurrentFinanceLease+$bs.LongFinanceLease)
$liquidBook = [decimal]($bs.Cash+$bs.ShortDeposits+$bs.LongDeposits)
$otherOperating = [decimal]($bs.RightOfUse-$bs.CurrentOperatingLease-$bs.LongOperatingLease+$bs.OtherAssets+
    $bs.DeferredTaxAssets-$bs.DeferredTaxLiabilities-$bs.OtherLiabilities-$bs.CapexPayable-$bs.TaxPayable+$restrictedStoredValueDeposit)
$intangiblesAtOpening = [decimal]($bs.Goodwill+$bs.Intangibles)
$unrelatedInvestments = [decimal]$bs.EquityInvestments
$capitalBridge = [decimal]($bs.CommonEquity+$bs.MinorityEquity+$netDebtOpening) -
    $liquidBook-$unrelatedInvestments+$minimumCash+$restrictedStoredValueDeposit
$fundedFraction = $netDebtOpening/$capitalBridge
$quarterSales = [decimal[]]::new(6)
$annualSales = [decimal[]]::new(6)
for ($i=0; $i -lt 6; $i++) {
    $quarterSales[$i] = [decimal]$q425Revenue[$i]*(1+[decimal]$q426Growth[$i])
    $annualSales[$i] = $quarterSales[$i]+$ytdRevenue[$i]
}
if ((Sum-Decimal $q425Revenue) -ne $fy25FourthQuarter -or
    (Sum-Decimal $ytdRevenue) -ne [decimal]9886) { throw 'Revenue baseline inputs are inconsistent' }
$q4Sales = Sum-Decimal $quarterSales
$yearSales = Sum-Decimal $annualSales
$q4Ebit = $q4Sales*($historyR2QuarterEbit[2]/$fy25FourthQuarter) +
    $quarterSales[2]*$q426FullQuarterPizzaRoyaltySaving
$q4Spending = $fy26Capex-$ytd26Capex
$openingOperatingCashRatio = $minimumCash/($yearSales-($q4Sales-$fy25FourthQuarter)/3)
$quarterAfterTaxCash = ($q4Ebit-$q426GrossInterest+$q426NonOperatingPretaxIncome)*(1-$tax) -
    $q426MinorityIncomeAndDistributions+$q426Sbc+$q426DA-$q4Spending-$q426WC
$closingFundsBeforeRepurchases = $liquidBook + ([decimal]2/3)*$quarterAfterTaxCash
$estimatedNovemberFixed = [decimal]$bs.Fixed+([decimal]2/3)*($q4Spending-$q426DA)
$workingCapitalSep = [decimal]($bs.Receivables+$bs.Inventory+$bs.Prepaids-$bs.Payables+
    $bs.CurrentOperatingLease+$bs.CurrentFinanceLease+$bs.CapexPayable)
$openOperatingWC = $workingCapitalSep+([decimal]2/3)*$q426WC+$minimumCash
$openOperatingCapital = $openOperatingWC+$estimatedNovemberFixed+$intangiblesAtOpening+$otherOperating
if ($capitalBridge -ne ($openOperatingCapital-($q4Spending-$q426DA+$q426WC)*2/3)) {
    throw 'September/November balance-sheet control failed'
}
$cashDecFraction = @{
    EBIT=$q4Ebit/(3*($thirdQuarterYtdOperating+$q4Ebit))
    DA=$q426DA/(3*($thirdQuarterYtdDA+$q426DA))
    Capex=$q4Spending/(3*$fy26Capex)
    Minority=$q426MinorityIncomeAndDistributions/(3*($thirdQuarterYtdMinority+$q426MinorityIncomeAndDistributions))
}
$decemberUnits = [decimal[]]::new(4)
$novemberUnits = [decimal[]]::new(4)
for ($i=0; $i -lt 4; $i++) {
    $newBrandQ4 = $q4NewCore[($i -shr 1)]
    $fraction = 1-$q4FranchiseMix
    if ($i%2 -eq 1) { $fraction = $q4FranchiseMix }
    $decemberUnits[$i] = $sep26[$i]+$newBrandQ4*$fraction
    $novemberUnits[$i] = $sep26[$i]+$newBrandQ4*$fraction*$q4UnitShareOpenedByNov
}

function Driver([string]$id,[string]$key,[int]$period) {
    $anchors = $yearsNormal
    if ($id -eq 'D' -and $period -le 2) { $id = 'A' }
    if ($id -eq 'D') { $anchors = $yearsD }
    $points = $case[$id][$key]
    for ($i=0; $i -lt $anchors.Count; $i++) {
        if ($period -eq $anchors[$i]) { return [decimal]$points[$i] }
        if ($period -lt $anchors[$i]) {
            $left = $period-$anchors[$i-1]
            $right = $anchors[$i]-$period
            return (([decimal]$points[$i-1]*$right+[decimal]$points[$i]*$left)/($left+$right))
        }
    }
    throw "Missing driver $id $key $period"
}

function Value-Operating([string]$id,[int]$revision,[decimal]$rate,[string]$sensitivity='Base') {
    $pc = $case[$id]
    $debt = $netDebtOpening
    $fixedCapital = $estimatedNovemberFixed
    $workingCapital = $openOperatingWC
    $operatingEquity = $openOperatingCapital-$netDebtOpening-$bs.MinorityEquity
    $lastUnits = $novemberUnits
    $unitCostFactor = [decimal]1
    $pvYears = [decimal]0
    $discount = [decimal]1
    $previous = $null
    $all = [System.Collections.Generic.List[object]]::new()
    $shareOfSpend = $fundedFraction
    if ($sensitivity -eq 'NoBorrow') { $shareOfSpend = [decimal]0 }

    for ($p=1; $p -le 10; $p++) {
        $unitBase = $lastUnits
        if ($p -eq 1) { $unitBase = $decemberUnits }
        $newKfc = ($unitBase[0]+$unitBase[1])*(Driver $id Kg $p)
        $newPizza = ($unitBase[2]+$unitBase[3])*(Driver $id Pg $p)
        if ($revision -ge 3 -and $p -le 2 -and $pizzaMarginC2.ContainsKey($id)) { $newPizza = $pizzaOpeningsC1 }
        $kfcPart = Driver $id Kfr $p
        $pizzaPart = Driver $id Pfr $p
        $newUnits = [decimal[]](
            ($newKfc*(1-$kfcPart)),
            ($newKfc*$kfcPart),
            ($newPizza*(1-$pizzaPart)),
            ($newPizza*$pizzaPart)
        )
        $endUnits = [decimal[]]::new(4)
        $yearAvg = [decimal[]]::new(4)
        $average = [decimal[]]::new(4)
        $lookupAvg = [decimal[]]::new(4)
        for ($i=0; $i -lt 4; $i++) {
            $endUnits[$i] = $unitBase[$i]+$newUnits[$i]
            $lookupAvg[$i] = ($lastUnits[$i]+$endUnits[$i])/2
            if ($p -eq 1) {
                $endUnits[$i] = $unitBase[$i]+$newUnits[$i]*[decimal]11/12
                $average[$i] = ($lastUnits[$i]+$endUnits[$i])/2
                $yearAvg[$i] = $unitBase[$i]+$newUnits[$i]/2
                $lookupAvg[$i] = ($yearEnd25[$i]+$unitBase[$i])/2
            } else {
                $average[$i] = $lookupAvg[$i]
                $yearAvg[$i] = $average[$i]
                $lookupAvg[$i] = $previous.AverageUnits[$i]
            }
        }
        $changes = [decimal[]](
            ((1+(Driver $id Kv $p))*(1+(Driver $id Kt $p))*(1+(Driver $id Km $p))),
            (1+(Driver $id Kff $p)),
            ((1+(Driver $id Pv $p))*(1+(Driver $id Pt $p))*(1+(Driver $id Pm $p))),
            (1+(Driver $id Pff $p)),
            (1+(Driver $id Og $p)),
            (1+(Driver $id Ct $p))
        )
        $salesBase = $annualSales
        if ($p -gt 1) { $salesBase = $previous.ComponentSales }
        $sales = [decimal[]]::new(6)
        for ($i=0; $i -lt 4; $i++) {
            $sales[$i] = $salesBase[$i]*$changes[$i]*$yearAvg[$i]/$lookupAvg[$i]
        }
        $sales[4] = $salesBase[4]*$changes[4]
        $sales[5] = $salesBase[5]*$changes[5]*($yearAvg[1]+$yearAvg[3])/($lookupAvg[1]+$lookupAvg[3])
        $groupSales = Sum-Decimal $sales

        $kfcMargin = 1-(Driver $id Kfood $p)-(Driver $id Klabor $p)-(Driver $id Kocc $p)
        $pizzaMargin = 1-(Driver $id Pfood $p)-(Driver $id Plabor $p)-(Driver $id Pocc $p)
        if ($revision -ge 4 -and $p -ge 2 -and $pizzaMarginC2.ContainsKey($id)) {
            $originalP2 = 1-(Driver $id Pfood 2)-(Driver $id Plabor 2)-(Driver $id Pocc 2)
            $pizzaMargin += ($pizzaMarginC2[$id]-$originalP2)*([decimal](10-$p)/8)
        }
        $kfcEbit = $sales[0]*$kfcMargin+$sales[1]*(Driver $id KfcContribution $p)-
            ($sales[0]+$sales[1])*(Driver $id Ksupport $p)
        $pizzaEbit = $sales[2]*$pizzaMargin+$sales[3]*(Driver $id PhContribution $p)-
            ($sales[2]+$sales[3])*(Driver $id Psupport $p)
        $ebit = $kfcEbit+$pizzaEbit+$sales[4]*(Driver $id OtherMargin $p)+
            $sales[5]*(Driver $id CorporateTake $p)-$groupSales*(Driver $id CorporateGna $p)
        $minority = $kfcEbit*$nciRate
        $build = ([Math]::Max([decimal]0,$newUnits[0])*$buildCost[0]+
            [Math]::Max([decimal]0,$newUnits[2])*$buildCost[1])*$unitCostFactor
        $capex = ($sales[0]+$sales[2])*(Driver $id Maintain $p)+$groupSales*(Driver $id SupportCapex $p)+$build
        $depreciation = $groupSales*(Driver $id DA $p)
        if ($p -eq 1) {
            $decEbitShare = $decDAShare = $decCapexShare = $decMinorityShare = [decimal]1/12
            if ($revision -ge 2) {
                $decEbitShare = $cashDecFraction.EBIT
                $decDAShare = $cashDecFraction.DA
                $decCapexShare = $cashDecFraction.Capex
                $decMinorityShare = $cashDecFraction.Minority
            }
            $ebit = $q4Ebit/3+$ebit*(1-$decEbitShare)
            $minority = $q426MinorityIncomeAndDistributions/3+$minority*(1-$decMinorityShare)
            $capex = $q4Spending/3+$capex*(1-$decCapexShare)
            $depreciation = $q426DA/3+$depreciation*(1-$decDAShare)
            for ($i=0; $i -lt 6; $i++) {
                $december = [decimal]1/12
                if ($revision -ge 2) { $december = $quarterSales[$i]/(3*$annualSales[$i]) }
                $sales[$i] = $quarterSales[$i]/3 + $sales[$i]*(1-$december)
            }
            $groupSales = Sum-Decimal $sales
        }
        $wcFraction = Driver $id WC $p
        if ($sensitivity -eq 'Hold' -and $p -gt $pc.Fade) {
            $frozen = $all[$pc.Fade-1]
            $ratio = $groupSales/$frozen.Revenue
            $ebit = $frozen.Ebit*$ratio
            $capex = $frozen.Capex*$ratio
            $depreciation = $frozen.DA*$ratio
            $wcFraction = $frozen.WcFraction
        }
        $newWorkingCapital = $groupSales*($openingOperatingCashRatio+$wcFraction)
        $increment = $capex-$depreciation+$newWorkingCapital-$workingCapital+$normalAcquisitions
        $loan = $increment*$shareOfSpend
        $commonProfit = ($ebit-$debt*(Driver $id Interest $p))*(1-$tax)-$minority
        $distribution = $commonProfit-($increment-$loan)
        $equityIncrease = $commonProfit-$distribution
        $operatingEquity += $equityIncrease
        $debt += $loan
        $fixedCapital += $capex-$depreciation
        $workingCapital = $newWorkingCapital
        $investedCapital = $workingCapital+$fixedCapital+$intangiblesAtOpening+$otherOperating+$p*$normalAcquisitions
        if ([Math]::Abs($investedCapital-$debt-$bs.MinorityEquity-$operatingEquity) -gt $decimalTolerance) {
            throw "The operating balance sheet does not balance in $id period $p"
        }
        $discount *= 1+$rate
        $pvYears += $distribution/$discount
        $unitCostFactor *= 1+$buildInflation
        $kfcSystem = $sales[0]*(1+$franchiseStoreSalesRatioForKpi*$average[1]/$average[0])
        $previous = [pscustomobject]@{
            Revenue=$groupSales; Ebit=$ebit; Capex=$capex; DA=$depreciation; Minority=$minority
            WcFraction=$wcFraction; KfcSystem=$kfcSystem; Earning=$commonProfit; Investment=$increment
            Cash=$distribution; ComponentSales=$sales; AverageUnits=$average
        }
        $all.Add($previous)
        $lastUnits = $endUnits
    }
    if ([Math]::Abs($previous.Revenue/$all[8].Revenue-1-$pc.G) -gt [decimal]0.02) {
        throw "Revenue fade failed for $id"
    }
    if ($id -eq 'D') {
        for ($first=2; $first -le 3; $first++) {
            $five = [decimal]0
            for ($j=$first; $j -lt $first+5; $j++) { $five += $all[$j].KfcSystem }
            if ($five/5 -ge $all[$first-1].KfcSystem) { throw 'KFC contract proxy does not meet both conditions' }
        }
    }
    $terminalNopat = $previous.Ebit*(1-$tax)*(1+$pc.G)
    $terminalInvest = $terminalNopat*$pc.G/$pc.R
    $terminalCommon = $terminalNopat-$previous.Minority*(1+$pc.G)-$debt*(Driver $id Interest 10)*(1-$tax)
    $terminal = ($terminalCommon-$terminalInvest*(1-$shareOfSpend))/($rate-$pc.G)
    $excess = $actualNovemberLiquid-$minimumCash-$restrictedStoredValueDeposit-$trappedCashProxy+$meituan
    if ($revision -eq 0) { $excess += $consideration-$estimatedConsideration }
    $value = ($pvYears+$terminal/$discount+$excess)/$shares
    [pscustomobject]@{Value=[Math]::Max($value,[decimal]0); ExplicitPV=$pvYears; Terminal=$terminal; TerminalNopat=$terminalNopat
        TerminalInvest=$terminalInvest; Divisor=$discount; P1FCFE=$all[0].Cash; P10FCFE=$previous.Cash; Excess=$excess}
}

function Value-Recovery([decimal]$novemberLiquid) {
    $recovery = $novemberLiquid*[decimal]$distress.Cash +
        $bs.Receivables*[decimal]$distress.Receivables + $bs.Inventory*[decimal]$distress.Inventory +
        $bs.Prepaids*[decimal]$distress.Prepaids + $estimatedNovemberFixed*[decimal]$distress.Fixed +
        $bs.PizzaBrand*[decimal]$distress.PizzaBrand+$meituan*[decimal]$distress.QuotedInvestment+
        [decimal]$distress.OtherStakeProceeds+[decimal]$distress.KfcTransferPremium
    $nonLeasePayables = $bs.Payables-$bs.CurrentFinanceLease-$bs.CurrentOperatingLease
    $claims = $netDebtOpening+$nonLeasePayables*[decimal]$distress.PayablesClaim+$bs.TaxPayable+
        ($bs.CurrentOperatingLease+$bs.LongOperatingLease)*[decimal]$distress.OperatingLeaseClaim+
        $bs.OtherLiabilities+[decimal]$distress.Administration
    $unfloored = ($recovery-$claims)/((1+$discountRate)*$shares)
    [pscustomobject]@{Value=[Math]::Max($unfloored,[decimal]0); Unfloored=$unfloored; Gross=$recovery; Claims=$claims}
}

$actualNovemberLiquid = $closingFundsBeforeRepurchases-$consideration
$estimateNovemberLiquid = $closingFundsBeforeRepurchases-$estimatedConsideration
$probability = @{}
foreach ($id in @('A','B','C','D')) { $probability[$id] = [decimal]$case[$id].Probability }
$probability.E = $eProbability
$probabilitySum = Sum-Decimal $probability.Values
if ([Math]::Abs($probabilitySum-1) -gt $decimalTolerance) { throw 'Probabilities fail the sum test' }
foreach ($p in $probability.Values) {
    if ($p -lt 0 -or $p -gt 1 -or $p%[decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p%[decimal]0.05 -ne 0)) {
        throw 'Probabilities violate Weigh increment rules'
    }
}

function Check-OutcomeTable([string]$path,$valuations) {
    $seen = @{}
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $path) {
        if ($line -match '^\| ([A-E]) \| ([^|]+) \| (0\.\d+) \| \$([0-9]+\.[0-9]{2}) \|$') {
            $id = $Matches[1]
            if ($seen.ContainsKey($id) -or $Matches[2].Trim() -cne $scenarioNames[$id] -or
                [decimal]$Matches[3] -ne $probability[$id] -or [decimal]$Matches[4] -ne (Cent $valuations[$id].Value)) {
                throw "Outcome table mismatch in $path for $id"
            }
            $seen[$id] = $true
        }
    }
    if ($seen.Count -ne $scenarioNames.Count) { throw "Incomplete outcome table in $path" }
}

function Check-Log([string]$path,[string]$finding,$before,$after) {
    $changes = @{}
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $path) {
        if ($line -match ('^\| '+$finding+' \| ([A-E]) \| (0\.\d+) \u2192 (0\.\d+) \| \$([0-9]+\.[0-9]{2}) \u2192 \$([0-9]+\.[0-9]{2}) \|$')) {
            $id = $Matches[1]
            if ($changes.ContainsKey($id) -or [decimal]$Matches[2] -ne $probability[$id] -or
                [decimal]$Matches[3] -ne $probability[$id] -or [decimal]$Matches[4] -ne (Cent $before[$id].Value) -or
                [decimal]$Matches[5] -ne (Cent $after[$id].Value)) {
                throw "Invalid log entry $finding $id"
            }
            $changes[$id] = $true
        }
    }
    foreach ($id in $scenarioNames.Keys) {
        $changed = (Cent $before[$id].Value) -ne (Cent $after[$id].Value)
        if ($changes.ContainsKey($id) -ne $changed) { throw "Incomplete or extraneous log $finding $id" }
    }
    return $changes.Count
}

$history = @()
$stageNames = @('Model','R1','R2','C1','C2')
$printedWeightedByStage = [decimal[]]::new(5)
$previousWeighted = [decimal]0
for ($revision=0; $revision -lt $stageNames.Count; $revision++) {
    $results = @{}
    foreach ($id in @('A','B','C','D')) { $results[$id] = Value-Operating $id $revision $discountRate }
    $cashForRecovery = $actualNovemberLiquid
    if ($revision -eq 0) { $cashForRecovery = $estimateNovemberLiquid }
    $results.E = Value-Recovery $cashForRecovery
    $weight = [decimal]0
    $printed = [decimal]0
    foreach ($id in $scenarioNames.Keys) {
        $weight += $probability[$id]*$results[$id].Value
        $printed += $probability[$id]*(Cent $results[$id].Value)
    }
    if ([Math]::Abs($weight-$publishedWeighted[$revision]) -gt $decimalTolerance) {
        throw "Recomputed value differed at $($stageNames[$revision]): $weight"
    }
    $printedWeightedByStage[$revision] = $printed
    $history += ,$results
    $details = ($scenarioNames.Keys | ForEach-Object { "$_=" + $results[$_].Value.ToString('F9',$invariant) }) -join ', '
    $effect = [decimal]0
    if ($revision -gt 0) { $effect = $weight-$previousWeighted }
    $previousWeighted = $weight
    Write-Output ('{0} raw weighted {1:F12}, effect {2:+0.000000000;-0.000000000;0}, sum of printed outputs {3:F6}, {4}' -f
        $stageNames[$revision],$weight,$effect,$printed,$details)
}

Check-OutcomeTable $links.Model $history[0]
Check-OutcomeTable $links.Refute $history[2]
Check-OutcomeTable $links.Compare $history[4]
$verifiedLogs = (Check-Log $links.Refute 'R1' $history[0] $history[1])+
    (Check-Log $links.Refute 'R2' $history[1] $history[2])+
    (Check-Log $links.Compare 'C1' $history[2] $history[3])+
    (Check-Log $links.Compare 'C2' $history[3] $history[4])

foreach ($id in @('A','B','C','D')) {
    $values = @(
        (Value-Operating $id 4 ($discountRate-[decimal]0.01)),
        (Value-Operating $id 4 ($discountRate+[decimal]0.01)),
        (Value-Operating $id 4 $discountRate NoBorrow),
        (Value-Operating $id 4 $discountRate Hold)
    )
    for ($i=0; $i -lt 4; $i++) {
        if ((Cent $values[$i].Value) -ne $publishedCompareSensitivities[$id][$i]) { throw "Sensitivity mismatch for $id" }
    }
}
Write-Output ('HKEX {0} trades, {1} shares, US dollars {2:F2}, Hong Kong dollars {3:F2}, USDm {4:F9}' -f
    $tradeRows.Count,$tradeShares,$totalsByCurrency.USD,$totalsByCurrency.HKD,$consideration)
Write-Output ('Q4 sales {0:F6}, EBIT {1:F6}; FY26 sales {2:F6}, EBIT {3:F6}; November liquid {4:F6}; L {5:P9}' -f
    $q4Sales,$q4Ebit,$yearSales,($q4Ebit+$thirdQuarterYtdOperating),$actualNovemberLiquid,$fundedFraction)
Write-Output ('Seasonal EBIT/DA/capex/minority weights {0:P6}/{1:P6}/{2:P6}/{3:P6}' -f
    $cashDecFraction.EBIT,$cashDecFraction.DA,$cashDecFraction.Capex,$cashDecFraction.Minority)
Write-Output ('Verified {0} change-log entries, 16 latest sensitivities and probability sum {1:F9}' -f $verifiedLogs,$probabilitySum)
Write-Output ('E old/new gross realization {0:F6}/{1:F6}; prior claims {2:F6}; new unfloored {3:F8}' -f
    $history[0].E.Gross,$history[4].E.Gross,$history[4].E.Claims,$history[4].E.Unfloored)

$final = $history[4]
$publishedJsonLines = [System.Collections.Generic.List[string]]::new()
foreach ($id in $scenarioNames.Keys) {
    $display = Cent $final[$id].Value
    $publishedJsonLines.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f
        $scenarioNames[$id],$probability[$id].ToString('0.00',$invariant),$display.ToString('0.00',$invariant)))
}
$json = "[`n" + ($publishedJsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $scenarioNames.Count) { throw 'Final JSON has an incorrect number of outcomes' }
$parsedWeighted = [decimal]0
$index = 0
foreach ($id in $scenarioNames.Keys) {
    $record = $parsed[$index]
    if (($record.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $record.name -cne $scenarioNames[$id] -or [decimal]$record.probability -ne $probability[$id] -or
        [decimal]$record.fair_value -ne (Cent $final[$id].Value)) {
        throw "Final JSON differs from the table for $id"
    }
    $parsedWeighted += [decimal]$record.probability*[decimal]$record.fair_value
    $index++
}
if ($parsedWeighted -ne $printedWeightedByStage[4]) { throw 'Final JSON does not reconcile to table values' }
Write-Output ('Reported table/JSON weighted value {0:F2}, raw sum of displayed outcomes {1:F6}, rounded raw DCF {2:F2}' -f
    (Cent $parsedWeighted),$parsedWeighted,(Cent $publishedWeighted[4]))
Write-Output $json

