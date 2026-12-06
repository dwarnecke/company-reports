Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions, billions of shares, and rates as decimals unless inputs are labeled in percent.
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0441
$shares = [decimal]2.577241253
$fxUsdPerEuro = [decimal]1.0894
$probabilities = [ordered]@{A=[decimal]0.50;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.10;E=[decimal]0.03;F=[decimal]0.02}

# September 2026 Form 10-Q. Finance lease proxy is the latest separately published balance.
$sep = @{
    CashAndSecurities=82.449; PrivateEquity=32.624; OperatingVentures=4.732
    Receivables=22.716; PrepaidOtherCurrent=14.735; RestrictedCurrent=.597; Payables=19.097
    AccruedCurrent=41.392; DebtCurrent=2.747; LegalCurrent=11.577; CapitalPayables=21.109
    PPE=253.222; Goodwill=23.421; OperatingROU=26.576; OperatingLeaseLiability=31.173
    OtherAssets=23.093; RestrictedLong=12.535; OtherLiabilities=13.345; LegalLong=8.304
    DebtLong=80.922; FinanceLeaseProxy=1.184; TotalLongTax=20.521; UncertainLongTax=7.110
    CommonBook=272.386; EscrowPurchases=10.800
}
$usdNewFace = [decimal]15
$eurNewFace = [decimal]9
$usdNewNet = [decimal]14.947075
$eurNewProceeds = [decimal]8.9642625
$preferredCash = [decimal]12.500
$preferredClaim = [decimal]12.500
$forwardShares = [decimal]0.040
$forwardPrice = [decimal]622.91875
$forwardYears = 1
$minCash = [decimal]12
$nonmarketableRecovery = [decimal]0.75
$marketableEquityRiskInCash = [decimal]0

# Each issue row contains maturity, native face, and coupon. EUR faces use the single ECB rate.
$usdNotes = @(
    @(2027,2.75,.035),@(2032,3,.0385),@(2052,2.75,.0445),@(2062,1.5,.0465),
    @(2028,1.5,.046),@(2030,1,.048),@(2033,1.75,.0495),@(2053,2.5,.056),@(2063,1.75,.0575),
    @(2029,1,.043),@(2031,1,.0455),@(2034,2.5,.0475),@(2054,3.25,.054),@(2064,2.75,.0555),
    @(2030,4,.042),@(2032,4,.046),@(2035,6.5,.04875),@(2045,4.5,.055),@(2055,6.5,.05625),@(2065,4.5,.0575),
    @(2031,3,.0455),@(2033,2,.04875),@(2036,6,.0525),@(2046,4,.062),@(2056,6,.063),@(2066,4,.0645),
    @(2031,3.25,.0585),@(2033,3.25,.0625),@(2036,4,.0655),@(2046,1.75,.0735),@(2056,2.75,.075)
)
$eurNotes = @(
    @(2031,1.75,.043),@(2033,1.25,.0465),@(2035,1,.049),
    @(2038,1.75,.054),@(2044,1.75,.0605),@(2065,1.5,.064)
)
$notes = @($usdNotes) + @(foreach ($note in $eurNotes) {
    ,@($note[0],([decimal]$note[1]*$fxUsdPerEuro),$note[2])
})

# Q4 2026 at the midpoint of issuer guidance. Suballocations are judgments.
$nineMonth = @{Ads=177.449;Other=2.987;RL=1.276;Costs=127.077;CashCapex=85.824}
$q4 = @{
    Revenue=74.500; FullYearExpenses=177; FullYearCashCapex=140
    Other=1.300; RL=1.250; CoR=14.800; RD=25.200; Sales=4.000; DA=7.900; SBC=8.200
    FinancePrincipal=1.000; NewFinancePPE=1.200; HeldForSaleConstruction=.750; Acquisitions=.650; TaxRate=.16
}
$dec26RevenueWeight = [decimal]0.38
$dec26ExpenseWeight = [decimal]1 / [decimal]3
$dec26CapitalWeight = [decimal]1 / [decimal]3
$recurringDecWeight = [decimal]0.105
$octNovDebtInterest = [decimal]0.820
$octNovCashTax = [decimal]2.200
$octNovWorkingCapitalUse = [decimal]2.500
$octNovRSUWithholding = [decimal]2.800
$octNovOtherCash = [decimal]0
$deliveryDAShare = [decimal]0.65
$rlManufacturingShare = [decimal]0.95
$operatingCashRevenueRatio = [decimal]0.04
$escrowRelease = @(0,2.7,3.6,4.5,0,0,0,0,0,0)
$legacyYouth = [decimal]1.27
$legacyOtherOne = [decimal]0.575
$legacyTexas = [decimal]0.225
$legacyNewMexico = [decimal]9
$legacyAdditionalLegal = [decimal]2
$legacyTax = [decimal]6

# Calendar 2027–36. Percent of core FoA sales for delivery, RD, sales and G&A, all ex D&A.
# RLFixed is in billions ex D&A/manufacturing. Cap/DA/WC/Acq/SBC are percent of group sales.
$header = 'Imps,Px,Other,Units,Mix,Delivery,RD,Sales,Gna,RLFixed,Cap,DA,WC,Acq,SBC,Tax'
$plan = [ordered]@{
A = @'
11,9,26,12,1,12.5,23,5.2,5.8,15.4,52,14.2,4.7,.60,12,18
9,7.3,23,11,1,12.9,22.8,5.1,5.7,14.8,47,16.5,4.7,.60,11.8,19
8,6.5,20,10,1,13.2,22.6,5,5.6,14.1,40,18.3,4.8,.55,11.5,19.5
7,5.5,17,9,1,13.4,22,4.9,5.5,13.5,34,19,4.8,.55,11.1,20
6,5,14,8,1,13.4,21.3,4.8,5.4,12.5,29,18.8,4.8,.55,10.8,20
5,4.5,12,7,1,13.3,20.5,4.7,5.3,11.6,25,17.8,4.8,.50,10.3,20.5
4.5,4,10,6,1,13.2,19.8,4.6,5.3,10.3,22,16.5,4.8,.50,9.9,21
3.8,3.5,8,5,1,13.1,19.1,4.6,5.3,9.2,21,15.1,4.8,.50,9.5,21
3,2.8,6,4,1,13,18.4,4.5,5.3,8.6,20,14,4.8,.50,9.1,21
2.5,2.2,5,3,1,13,18,4.5,5.3,8,19.0,13.2,4.8,.50,9,21
'@
B = @'
12,9.5,28,15,2,12.5,23.1,5.2,5.8,15.7,56,14.6,4.9,.9,12.6,18
10,8,26,15,2,12.9,23,5.1,5.7,15.4,52,17,5,.9,12.5,18
9,7,23,14,1.5,13.1,22.7,5,5.6,14.9,46,19.3,5,.9,12.3,18.5
8,6,20,13,1.5,13.2,22,4.9,5.5,14,40,20.5,5,.85,12,19
7,5.5,17,11,1.5,13.2,21.4,4.8,5.4,13,35,21,5,.85,11.5,19.5
6,5,14,9,1.5,13.1,20.7,4.7,5.3,12,30,20.3,5,.8,11.1,20
5,4.2,12,8,1,13,20,4.6,5.3,11,27,19.5,5,.75,10.7,20.5
4,3.5,9,6,1,12.9,19.5,4.6,5.2,10,25,18.4,5,.7,10.4,21
3.2,3,7,5,1,12.9,19,4.5,5.2,9.2,24,17.2,5,.7,10.2,21.5
2.5,2.2,5,4,1,12.9,18.8,4.5,5.2,8.8,22.2,16.5,5,.7,10,21.5
'@
C = @'
10,5,24,10,1,13,23.4,5.5,6.3,14.7,50,14.7,5,.60,12.5,18
7,-4,20,8,0,14.8,24.5,6,7,13.5,44,18,5.35,.50,13.3,18
5.5,-6,17,6,0,15.5,25.2,6.3,7.4,11.9,33,20.5,5.5,.45,13.7,18.5
4.8,-2,14,6,0,15.8,24.8,6.2,7.4,10.2,26,21,5.5,.40,13.5,19
4.2,0,12,5,0,15.6,24,6,7.2,8.8,22,20,5.5,.40,13,20
4,1,10,5,0,15.4,23,5.8,7,7.5,20,18.4,5.5,.40,12.3,20.5
3.7,1.5,9,4,0,15.3,22.2,5.6,6.8,6.5,19.2,16.8,5.5,.40,11.7,21
3.3,1.8,8,4,0,15.2,21.7,5.4,6.6,5.8,19,15.4,5.5,.40,11.1,21
2.9,1.7,6,3,0,15.2,21,5.3,6.5,5.3,18.8,14.4,5.5,.40,10.6,22
2.6,1.6,5,3,0,15.2,20.8,5.2,6.5,5,18.7,13.5,5.5,.40,10.3,22
'@
D = @'
8,6,19,7,0,13.2,24,5.5,6,14.2,49,15,5,.50,13,18
3,3,12,4,0,14,25,6.3,6.3,12,39,18.5,5.2,.45,14,18
-2,0,7,2,0,15.5,26.2,6.8,7,10,29,21,5.35,.40,15,18.5
-6,-3,3,-3,0,17,26,7.3,7.5,8,22,22,5.4,.35,15.2,18.5
-6,-2,2,-4,0,17.2,25.3,7.3,7.7,6.7,20,22,5.4,.30,14.8,19
-3,0,2,-2,0,17,24.5,7,7.6,5.8,19,21,5.4,.30,14.2,20
-1,1,3,0,0,16.8,24,6.8,7.4,5.3,19,19.4,5.4,.30,13.6,21
0,1.5,3,1,0,16.7,23.5,6.5,7.2,5,19,17.8,5.4,.30,13,22
.5,1.5,3,1,0,16.6,23.2,6.3,7,4.8,19,16.6,5.4,.30,12.6,22
1,1.5,3,1,0,16.6,23,6.2,7,4.7,20.2,15.5,5.4,.30,12.3,22
'@
E = @'
10,8,24,10,1,12.6,23.1,5.3,5.9,15.1,51,14.3,4.8,.60,12.1,18
8,6,21,9,1,13,23,5.3,6.2,14.5,46,16.8,4.9,.60,12.1,19
6,1,14,7,1,14.2,24,5.8,7.2,13.9,39,18.9,5.2,.60,12.4,20
4.5,0,11,6,1,15,24.5,6.1,7.5,13,34,20,5.3,.55,12.6,20.5
4.5,2,10,5,1,14.8,23.8,6,7.2,12.3,29,19.8,5.3,.55,12.5,21
4.8,3,9,5,1,14.6,23.2,5.8,6.9,11.7,25,18.5,5.3,.55,12.1,21
4.2,3,8,4,1,14.5,22.7,5.7,6.7,11,23,17.4,5.3,.50,11.7,21.5
3.5,2.8,7,4,1,14.3,22.2,5.5,6.6,10.4,22,16.3,5.3,.50,11.4,22
3,2.2,6,4,1,14.2,21.8,5.5,6.4,9.8,21.1,15.4,5.3,.50,11.2,22
2.6,1.9,5,3,1,14.2,21.5,5.4,6.4,9.5,19.9,14.5,5.3,.50,11,22
'@
}

# B paid consumers in millions, annual dollars/user, merchant GMV in billions,
# take rate in percent, API paid equivalents in billions and dollars/equivalent.
$ai = @'
Paid,Arpu,Gmv,Take,Api,Price,Serving,Overhead
6,100,18,3,20,.05,115,90
14,105,45,3,51,.05,96,72
24,110,90,3.2,104,.05,83,59
35,115,160,3.4,178,.05,72,49
48,120,240,3.5,257,.05,62,42
62,125,335,3.6,350,.05,55,36
75,130,435,3.7,467,.05,49,32
87,135,535,3.8,580,.05,45,29
98,140,620,3.9,690,.05,42,27
105,145,665,4,735,.05,40,25
'@ | ConvertFrom-Csv
$aiOverheadDistribution = @([decimal]0.75,[decimal]0.15,[decimal]0.10)
$spinAdShare = @(0,0,.46,.465,.47,.475,.48,.485,.485,.485)
$spinOtherShare = [decimal]0.10
$spinNonDASurcharge = [decimal]0.018
$spinFinancingAllocation = [decimal]0.44
$terms = @{
    A=@{G=.030;R=.160;NewRate=.060;PreFade=4}
    B=@{G=.035;R=.160;NewRate=.0625;PreFade=4}
    C=@{G=.025;R=.120;NewRate=.069;PreFade=4}
    D=@{G=.020;R=0;NewRate=.075;PreFade=4}
    E=@{G=.027;R=.120;NewRate=.065;PreFade=4}
}
$additionalOperatingLeases = @(14,19,23,24,22,19,15,12,10,8)
$history = @{
    Meta=@{Equity=@(182.637,217.243);BookDebt=@(28.826,58.744);FinanceLeases=@(.709,1.184)
        Cash=@(77.815,81.592);PrivateAsset=@(6.070,27.524);EBIT=83.276;AdjustedTax=([decimal]9.544/[decimal]85.932)}
    Alphabet=@{Equity=@(325.084,415.265);BookDebt=@(14.182,48.543);FinanceLeases=@(1.677,2.500)
        Cash=@(95.657,126.843);PrivateAsset=@(37.982,68.687);EBIT=129.039;AdjustedTax=([decimal]26.656/[decimal]158.826)}
}
$distress = @{
    MonthsToRecovery=24; ResidualCash=30; PPERecovery=.42; ARRecovery=.72; AppIP=55
    PrivateRecovery=.45; ResidualRestricted=2; Trade=28; Admin=8; LeaseAndCapacity=56
    LegalAndTax=43; OtherPriority=12
}



function Get-AIRevenue($row) {
    return [decimal]$row.Paid * [decimal]$row.Arpu / 1000 +
        [decimal]$row.Gmv * [decimal]$row.Take / 100 +
        [decimal]$row.Api * [decimal]$row.Price
}

$discountCheck = [decimal]1
for ($year = 1; $year -le 2; $year++) { $discountCheck *= [decimal]1.10 }
if ([decimal]::Round([decimal]100 / $discountCheck, 4) -ne [decimal]82.6446) {
    throw 'Decimal present value check failed.'
}
$r = $treasury + $equityPremium
$sepDebt = [decimal]$sep.DebtCurrent + [decimal]$sep.DebtLong + [decimal]$sep.FinanceLeaseProxy
$sepWC = [decimal]$sep.Receivables + [decimal]$sep.PrepaidOtherCurrent - [decimal]$sep.RestrictedCurrent -
    [decimal]$sep.Payables - [decimal]$sep.AccruedCurrent + [decimal]$sep.DebtCurrent +
    [decimal]$sep.LegalCurrent + [decimal]$sep.CapitalPayables
$openRestricted = [decimal]$sep.RestrictedCurrent + [decimal]$sep.RestrictedLong
$otherOpAssets = [decimal]$sep.OperatingROU + [decimal]$sep.OtherAssets - [decimal]$sep.RestrictedLong +
    [decimal]$sep.OperatingVentures
$otherOpLiabilities = [decimal]$sep.OperatingLeaseLiability + [decimal]$sep.OtherLiabilities -
    [decimal]$sep.LegalLong - [decimal]$sep.FinanceLeaseProxy + [decimal]$sep.TotalLongTax - [decimal]$sep.UncertainLongTax
$otherOpNet = $otherOpAssets - $otherOpLiabilities
$capitalPayables = [decimal]$sep.CapitalPayables
$sepIC = $minCash + $sepWC + [decimal]$sep.PPE - $capitalPayables + [decimal]$sep.Goodwill + $openRestricted + $otherOpNet
$externalPrivateBook = [decimal]$sep.PrivateEquity - [decimal]$sep.OperatingVentures
$sepFinancingCheck = [decimal]$sep.CommonBook + $sepDebt + [decimal]$sep.LegalCurrent + [decimal]$sep.LegalLong +
    [decimal]$sep.UncertainLongTax - ([decimal]$sep.CashAndSecurities - $minCash) - $externalPrivateBook
if ([decimal]::Round($sepIC - $sepFinancingCheck, 6) -ne 0) { throw "September reconciliation: IC $sepIC, funding $sepFinancingCheck, debt $sepDebt, WC $sepWC, other net $otherOpNet, external private $externalPrivateBook." }
$L = $sepDebt / $sepIC

$q4Ads = [decimal]$q4.Revenue - [decimal]$q4.Other - [decimal]$q4.RL
$q4TotalCosts = [decimal]$q4.FullYearExpenses - [decimal]$nineMonth.Costs
$q4Gna = $q4TotalCosts - [decimal]$q4.CoR - [decimal]$q4.RD - [decimal]$q4.Sales
$q4IssuerCapex = [decimal]$q4.FullYearCashCapex - [decimal]$nineMonth.CashCapex
$q4OwnedPPE = $q4IssuerCapex - [decimal]$q4.FinancePrincipal
$q4EconomicCapex = $q4OwnedPPE + [decimal]$q4.NewFinancePPE + [decimal]$q4.HeldForSaleConstruction
$octNovRevenue = [decimal]$q4.Revenue * (1 - $dec26RevenueWeight)
$octNovExpense = $q4TotalCosts * (1 - $dec26ExpenseWeight)
$octNovDA = [decimal]$q4.DA * (1 - $dec26ExpenseWeight)
$octNovSBC = [decimal]$q4.SBC * (1 - $dec26ExpenseWeight)
$octNovOperatingCash = $octNovRevenue - $octNovExpense - $octNovDebtInterest - $octNovCashTax +
    $octNovDA + $octNovSBC - $octNovWorkingCapitalUse
$octNovCapexCash = ($q4IssuerCapex + [decimal]$q4.HeldForSaleConstruction) * (1 - $dec26CapitalWeight)
$octNovAcq = [decimal]$q4.Acquisitions * (1 - $dec26CapitalWeight)
$octNovEconomicCapex = $q4EconomicCapex * (1 - $dec26CapitalWeight)
$debtCashProceeds = $usdNewNet + $eurNewProceeds * $fxUsdPerEuro
$estimatedValuationCash = [decimal]$sep.CashAndSecurities + $octNovOperatingCash - $octNovCapexCash -
    $octNovAcq - $octNovRSUWithholding + $debtCashProceeds + $preferredCash + $octNovOtherCash
$openingDebt = [decimal]84 + $usdNewFace + $eurNewFace * $fxUsdPerEuro +
    [decimal]$sep.FinanceLeaseProxy + ([decimal]$q4.NewFinancePPE - [decimal]$q4.FinancePrincipal) * (1 - $dec26CapitalWeight)
$openingInterest = [decimal]0
foreach ($note in $notes) { $openingInterest += [decimal]$note[1] * [decimal]$note[2] }
$openingInterest += [decimal]0.041 * ($openingDebt - [decimal]84 - $usdNewFace - $eurNewFace * $fxUsdPerEuro)
$openingWC = $sepWC + $octNovWorkingCapitalUse
$openingPPE = [decimal]$sep.PPE + $octNovEconomicCapex - $octNovDA
$openingIntangibles = [decimal]$sep.Goodwill + $octNovAcq
$openingIC = $openingPPE - $capitalPayables + $openingIntangibles + $openingWC + $minCash + $otherOpNet + $openRestricted
$nonmarketableValue = $externalPrivateBook * $nonmarketableRecovery
$excess = $estimatedValuationCash - $minCash - $marketableEquityRiskInCash + $nonmarketableValue
$netExcessBeforeLegal = $excess - $preferredClaim

$dec26 = @{
    Ads=$q4Ads*$dec26RevenueWeight; Other=[decimal]$q4.Other*$dec26RevenueWeight
    RL=[decimal]$q4.RL*$dec26RevenueWeight; AI=[decimal]0; Spin=[decimal]0
    CoR=[decimal]$q4.CoR*$dec26ExpenseWeight; RD=[decimal]$q4.RD*$dec26ExpenseWeight
    Sales=[decimal]$q4.Sales*$dec26ExpenseWeight; GNA=$q4Gna*$dec26ExpenseWeight
    DA=[decimal]$q4.DA*$dec26ExpenseWeight; SBC=[decimal]$q4.SBC*$dec26ExpenseWeight
    Cap=$q4EconomicCapex*$dec26CapitalWeight; Acq=[decimal]$q4.Acquisitions*$dec26CapitalWeight
    Tax=[decimal]$q4.TaxRate; WC=[decimal]0
}
$flowKeys = @('Ads','Other','RL','AI','Spin','CoR','RD','Sales','GNA','DA','SBC','Cap','Acq')
$casePeriods = @{}
foreach ($case in $plan.Keys) {
    $fiscal = ($header + [environment]::NewLine + $plan[$case]) | ConvertFrom-Csv
    if ($fiscal.Count -ne 10) { throw "Incorrect number of years in case $case." }
    $priorAds = [decimal]$nineMonth.Ads + $q4Ads
    $priorOther = [decimal]$nineMonth.Other + [decimal]$q4.Other
    $priorRL = [decimal]$nineMonth.RL + [decimal]$q4.RL
    $priorDecember = $dec26
    $casePeriods[$case] = @()
    for ($i=0; $i -lt 10; $i++) {
        $row = $fiscal[$i]
        $adSales = $priorAds * (1 + [decimal]$row.Imps / 100) * (1 + [decimal]$row.Px / 100)
        $otherSales = $priorOther * (1 + [decimal]$row.Other / 100)
        $rlSales = $priorRL * (1 + [decimal]$row.Units / 100) * (1 + [decimal]$row.Mix / 100)
        $core = $adSales + $otherSales
        $aiRevenue = [decimal]0
        $aiServing = [decimal]0
        $aiOH = [decimal]0
        if ($case -eq 'B') {
            $aiRevenue = Get-AIRevenue $ai[$i]
            $aiServing = $aiRevenue * [decimal]$ai[$i].Serving / 100
            $aiOH = $aiRevenue * [decimal]$ai[$i].Overhead / 100
        }
        $spinRevenue = [decimal]0
        if ($case -eq 'E' -and [decimal]$spinAdShare[$i] -gt 0) {
            $spinRevenue = $adSales * [decimal]$spinAdShare[$i] + $otherSales * $spinOtherShare
        }
        $revenue = $core + $rlSales + $aiRevenue
        $da = $revenue * [decimal]$row.DA / 100
        $annual = @{
            Ads=$adSales; Other=$otherSales; RL=$rlSales; AI=$aiRevenue; Spin=$spinRevenue
            CoR=$core*[decimal]$row.Delivery/100+$rlSales*$rlManufacturingShare+$aiServing+$da*$deliveryDAShare
            RD=$core*[decimal]$row.RD/100+[decimal]$row.RLFixed*[decimal]0.80+$aiOH*$aiOverheadDistribution[0]+$da*(1-$deliveryDAShare)
            Sales=$core*[decimal]$row.Sales/100+[decimal]$row.RLFixed*[decimal]0.13+$aiOH*$aiOverheadDistribution[1]
            GNA=$core*[decimal]$row.Gna/100+[decimal]$row.RLFixed*[decimal]0.07+$aiOH*$aiOverheadDistribution[2]
            DA=$da; SBC=$revenue*[decimal]$row.SBC/100; Cap=$revenue*[decimal]$row.Cap/100
            Acq=$revenue*[decimal]$row.Acq/100; Tax=[decimal]$row.Tax/100; WC=[decimal]$row.WC/100
        }
        $period = @{}
        $nextDecember = @{}
        foreach ($key in $flowKeys) {
            $nextDecember[$key] = $annual[$key] * $recurringDecWeight
            $period[$key] = $priorDecember[$key] + $annual[$key] - $nextDecember[$key]
        }
        $priorDecember = $nextDecember
        $period.WC = $annual.WC
        if ($i -eq 0) {
            $dec26Ebit = $dec26.Ads + $dec26.Other + $dec26.RL - $dec26.CoR - $dec26.RD - $dec26.Sales - $dec26.GNA
            $janNovEbit = $period.Ads + $period.Other + $period.RL + $period.AI -
                $period.CoR - $period.RD - $period.Sales - $period.GNA - $dec26Ebit
            $period.Tax = ($dec26Ebit * $dec26.Tax + $janNovEbit * $annual.Tax) / ($dec26Ebit + $janNovEbit)
        } else { $period.Tax = $annual.Tax }
        $casePeriods[$case] += $period
        $priorAds = $adSales
        $priorOther = $otherSales
        $priorRL = $rlSales
    }
}

function Get-CaseValue($case, [decimal]$discountRate, [bool]$disableBorrowing, [bool]$freeze) {
    $periods = $casePeriods[$case]
    $term = $terms[$case]
    $g = [decimal]$term.G
    $Rnew = [decimal]$term.R
    if ($Rnew -eq 0) { $Rnew = $discountRate }
    if ($g -ge $discountRate) { throw 'Terminal growth exceeds discount rate.' }
    $lendShare = $L
    if ($disableBorrowing) { $lendShare = [decimal]0 }
    $newRate = [decimal]$term.NewRate
    $nw = $openingWC
    $cash = $minCash
    $debt = $openingDebt
    $interest = $openingInterest
    $ppe = $openingPPE
    $intangibles = $openingIntangibles
    $restricted = $openRestricted
    $otherAssets = $otherOpAssets
    $otherLiabilities = $otherOpLiabilities
    $equity = $openingIC - $openingDebt
    $ic = $openingIC
    $pvFlows = [decimal]0
    $pvLegacy = [decimal]0
    $factor = [decimal]1
    $rows = @()
    $priorRevenue = [decimal]$nineMonth.Ads+[decimal]$nineMonth.Other+[decimal]$nineMonth.RL+[decimal]$q4.Revenue
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $row = $periods[$i]
        $revenue = $row.Ads + $row.Other + $row.RL + $row.AI
        $ebit = $revenue - $row.CoR - $row.RD - $row.Sales - $row.GNA
        $capex = $row.Cap
        $da = $row.DA
        $wcRatio = $row.WC
        if ($freeze -and $year -gt $term.PreFade) {
            $reference = $rows[$term.PreFade-1]
            $ebit = $revenue * $reference.Margin
            $capex = $revenue * $reference.Cap / $reference.Revenue
            $da = $revenue * $reference.DA / $reference.Revenue
            $wcRatio = $reference.WC / $reference.Revenue
        }
        $pretax = $ebit - $interest
        $tax = $pretax * $row.Tax
        $netIncome = $pretax - $tax
        $nextWC = $revenue * $wcRatio
        $nextCash = [math]::Max($minCash,$revenue*$operatingCashRevenueRatio)
        $wcInvestment = $nextWC - $nw + $nextCash - $cash
        $restrictedUsed = [decimal]$escrowRelease[$i]
        $otherInvestment = $row.Acq - $restrictedUsed
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = $lendShare * $netInvestment
        $ownerCF = $netIncome - $netInvestment + $netBorrowing
        $nextDebt = $debt + $netBorrowing
        $nextPPE = $ppe + $capex - $da
        $nextIntangibles = $intangibles + $row.Acq
        $nextRestricted = $restricted - $restrictedUsed
        $otherAssets += [decimal]$additionalOperatingLeases[$i]
        $otherLiabilities += [decimal]$additionalOperatingLeases[$i]
        $nextIC = $nextPPE - $capitalPayables + $nextIntangibles + $nextWC + $nextCash +
            $nextRestricted + $otherAssets - $otherLiabilities
        $nextEquity = $equity + $netIncome - $ownerCF
        if ([decimal]::Round($nextIC - $nextDebt - $nextEquity, 6) -ne 0) {
            throw "Operating balance sheet does not balance for $case, period $year."
        }
        if ([decimal]::Round($nextIC - $ic - $netInvestment, 6) -ne 0 -or $nextPPE -lt 0 -or $nextDebt -lt 0) {
            throw "Invalid asset, debt or capital roll-forward for $case, period $year."
        }
        $legacy = $legacyYouth
        switch ($year) {
            1 { $legacy += $legacyOtherOne + $legacyTexas }
            2 { $legacy += $legacyTexas }
            3 { $legacy += $legacyNewMexico }
            4 { $legacy += $legacyAdditionalLegal }
            5 { $legacy += $legacyTax }
        }
        $factor *= 1 + $discountRate
        $pvFlows += $ownerCF / $factor
        $pvLegacy += $legacy / $factor
        $spinEbit = [decimal]0
        if ($row.Spin -gt 0) { $spinEbit = $row.Spin * ($ebit/$revenue-$spinNonDASurcharge) }
        $rows += [pscustomobject][ordered]@{
            Year=$year; Ads=$row.Ads; Other=$row.Other; RL=$row.RL; AI=$row.AI; Revenue=$revenue
            Growth=$revenue/$priorRevenue-1; CoR=$row.CoR; RD=$row.RD; Sales=$row.Sales; GNA=$row.GNA
            EBIT=$ebit; Margin=$ebit/$revenue; SBC=$row.SBC; Interest=$interest; Tax=$tax; NI=$netIncome
            DA=$da; Cap=$capex; WCInvest=$wcInvestment; OtherInvest=$otherInvestment; NetInvest=$netInvestment
            Borrow=$netBorrowing; OwnerCF=$ownerCF; Legacy=$legacy
            PPE=$nextPPE; Intangible=$nextIntangibles; WC=$nextWC; Cash=$nextCash; Restricted=$nextRestricted
            OtherAssets=$otherAssets; OtherLiabilities=$otherLiabilities; IC=$nextIC; Debt=$nextDebt; Equity=$nextEquity
            SpinRevenue=$row.Spin; SpinEBIT=$spinEbit; SpinDebt=($spinFinancingAllocation*$nextDebt*([int]($row.Spin -gt 0)))
        }
        $priorRevenue = $revenue
        $ppe = $nextPPE
        $intangibles = $nextIntangibles
        $nw = $nextWC
        $cash = $nextCash
        $restricted = $nextRestricted
        $interest += $netBorrowing * $newRate
        foreach ($note in $notes) {
            if ($note[0] -eq 2026 + $year) {
                $interest += [decimal]$note[1] * ($newRate - [decimal]$note[2])
            }
        }
        $debt = $nextDebt
        $equity = $nextEquity
        $ic = $nextIC
    }
    $yearTen = $rows[9]
    $yearTenTax = $periods[9].Tax
    $revenue11 = $yearTen.Revenue * (1 + $g)
    $ebit11 = $revenue11 * $yearTen.Margin
    $nopat11 = $ebit11 * (1 - $yearTenTax)
    $netIncome11 = ($ebit11 - $interest) * (1 - $yearTenTax)
    $netInvest11 = ($g/$Rnew) * $nopat11
    $borrow11 = $lendShare * $netInvest11
    $ownerCF11 = $netIncome11 - $netInvest11 + $borrow11
    $terminal = $ownerCF11 / ($discountRate - $g)
    $pvTerminal = $terminal / $factor
    $preForward = $pvFlows + $pvTerminal + $netExcessBeforeLegal - $pvLegacy
    $forwardFactor = [decimal]1
    for ($fwdYear=1; $fwdYear -le $forwardYears; $fwdYear++) { $forwardFactor *= 1 + $discountRate }
    $forwardProceedsPV = $forwardShares * $forwardPrice / $forwardFactor
    $forwardNetAsset = $forwardProceedsPV - $forwardShares / ($shares+$forwardShares) * ($preForward+$forwardProceedsPV)
    $rawEquity = $preForward + $forwardNetAsset
    [pscustomobject]@{
        Rows=$rows; R=$Rnew; G=$g; PVFlows=$pvFlows; PVLegacy=$pvLegacy; PVTerminal=$pvTerminal; TV=$terminal
        Revenue11=$revenue11; EBIT11=$ebit11; NOPAT11=$nopat11; Interest11=$interest; NI11=$netIncome11
        Invest11=$netInvest11; Borrow11=$borrow11; OCF11=$ownerCF11; Forward=$forwardNetAsset
        RawEquity=$rawEquity; RawPerShare=$rawEquity/$shares; Value=[math]::Max([decimal]0,$rawEquity/$shares)
    }
}

function Get-Recovery([decimal]$discountRate) {
    $ppeCash = $openingPPE * [decimal]$distress.PPERecovery
    $arCash = [decimal]$sep.Receivables * [decimal]$distress.ARRecovery
    $privateCash = [decimal]$sep.PrivateEquity * [decimal]$distress.PrivateRecovery
    $realization = [decimal]$distress.ResidualCash + $ppeCash + $arCash + $privateCash +
        [decimal]$distress.AppIP + [decimal]$distress.ResidualRestricted
    $claims = $openingDebt + $preferredClaim + [decimal]$distress.Trade + [decimal]$distress.Admin +
        [decimal]$distress.LeaseAndCapacity + [decimal]$distress.LegalAndTax + [decimal]$distress.OtherPriority
    $df = [decimal]1
    for ($y=0; $y -lt ([decimal]$distress.MonthsToRecovery/12); $y++) { $df *= 1 + $discountRate }
    $rawPV = ($realization-$claims)/$df
    return [pscustomobject]@{
        Proceeds=$realization; Claims=$claims; PPE=$ppeCash; AR=$arCash; Private=$privateCash
        RawEquity=$rawPV; RawPerShare=$rawPV/$shares; Value=[math]::Max([decimal]0,$rawPV/$shares)
    }
}

"CONSTANTS r=$r, shares=$shares, L=$L, sepDebt=$sepDebt, sepIC=$sepIC, operatingWC=$sepWC"
"SEPTEMBER balance  PPE=$($sep.PPE) Intangibles=$($sep.Goodwill) Restricted=$openRestricted OtherAssets=$otherOpAssets OtherLiabs=$otherOpLiabilities CapitalPayables=$capitalPayables"
"NOVEMBER bridge  Q4Revenue=$($q4.Revenue) Q4EBIT=$([decimal]$q4.Revenue-$q4TotalCosts) Q4Cost=$q4TotalCosts Q4GNA=$q4Gna Q4IssuerCapex=$q4IssuerCapex Q4EconomicCapex=$q4EconomicCapex"
"OCT/NOV  Rev=$octNovRevenue Exp=$octNovExpense DA=$octNovDA SBC=$octNovSBC CFO=$octNovOperatingCash Capex=$octNovCapexCash Acq=$octNovAcq DebtCash=$debtCashProceeds Pref=$preferredCash"
"OPENING  CashAndSecurities=$estimatedValuationCash PPE=$openingPPE Intangible=$openingIntangibles WC=$openingWC IC=$openingIC Debt=$openingDebt Interest=$openingInterest Equity=$($openingIC-$openingDebt)"
"EXCESS  externalPrivateBook=$externalPrivateBook privateValue=$nonmarketableValue gross=$excess netOfPreferred=$netExcessBeforeLegal"
foreach ($name in @('Meta','Alphabet')) {
    $h = $history[$name]
    $base = @()
    for ($i=0; $i -lt 2; $i++) {
        $base += [decimal]$h.Equity[$i]+[decimal]$h.BookDebt[$i]+[decimal]$h.FinanceLeases[$i]-
            [decimal]$h.Cash[$i]-[decimal]$h.PrivateAsset[$i]
    }
    $roe = [decimal]$h.EBIT*(1-[decimal]$h.AdjustedTax)/(($base[0]+$base[1])/2)
    "{0} historical capital = {1:N3} / {2:N3}; FY2025 return = {3:P3}" -f $name,$base[0],$base[1],$roe
}
$weighted = [decimal]0
$probabilitySum = [decimal]0
foreach ($case in $plan.Keys) {
    $baseValue = Get-CaseValue $case $r $false $false
    $lowRate = Get-CaseValue $case ($r-[decimal]0.01) $false $false
    $highRate = Get-CaseValue $case ($r+[decimal]0.01) $false $false
    $unborrowed = Get-CaseValue $case $r $true $false
    $held = Get-CaseValue $case $r $false $true
    ""
    "CASE $case"
    $baseValue.Rows | ForEach-Object {
        $short = foreach ($p in $_.PSObject.Properties) {
            if ($p.Name -eq 'Year') { $p.Value } elseif ($p.Name -in @('Growth','Margin')) { '{0:0.00%}' -f $p.Value } else { '{0:0.0}' -f $p.Value }
        }
        $short -join '|'
    }
    "Columns: " + (($baseValue.Rows[0].PSObject.Properties | ForEach-Object { $_.Name }) -join '|')
    foreach ($metric in @('PVFlows','PVLegacy','PVTerminal','TV','Revenue11','EBIT11','NOPAT11','Interest11','NI11','Invest11','Borrow11','OCF11','Forward','RawEquity','RawPerShare','Value','R','G')) {
        "{0}={1:N4}" -f $metric,$baseValue.$metric
    }
    "Year10 margin {0:P3}; growth {1:P3}; reinvestment11 {2:P3}; period10 reinvestment {3:P3}" -f
        $baseValue.Rows[9].Margin,$baseValue.Rows[9].Growth,($baseValue.G/$baseValue.R),
        ($baseValue.Rows[9].NetInvest/($baseValue.Rows[9].EBIT*(1-$casePeriods[$case][9].Tax)))
    "Sensitivities={0:N2}/{1:N2}/{2:N2}/{3:N2}" -f $lowRate.Value,$highRate.Value,$unborrowed.Value,$held.Value
    $weighted += $baseValue.Value*$probabilities[$case]
    $probabilitySum += $probabilities[$case]
}
$baseRecovery = Get-Recovery $r
$lowRecovery = Get-Recovery ($r-[decimal]0.01)
$highRecovery = Get-Recovery ($r+[decimal]0.01)
"CASE F"
$baseRecovery | Format-List | Out-String
"Sensitivities={0:N2}/{1:N2}/N/A/N/A" -f $lowRecovery.Value,$highRecovery.Value
$weighted += $baseRecovery.Value*$probabilities.F
$probabilitySum += $probabilities.F
if ($probabilitySum -ne 1) { throw 'Probabilities do not sum to one.' }
"Probability-weighted fair value per META Class A share = {0:N2}" -f $weighted







