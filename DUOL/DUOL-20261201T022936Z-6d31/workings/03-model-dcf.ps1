param([switch]$Detailed, [switch]$Report)
$ErrorActionPreference = 'Stop'

# USD millions, millions of Class A-equivalent shares. Rates are decimals unless
# explicitly given as percentages in the scenario input grids below.
$valuationDate = [datetime]'2026-11-30'
[decimal]$treasury10Y = 0.0493 # US Treasury, daily par curve, 2026-11-30
[decimal]$usAdjustedERP = 0.0441 # Damodaran, 2026-11-01 adjusted-payout TTM
[decimal]$discountRate = $treasury10Y + $usAdjustedERP
[decimal]$dilutedShares = 50.8
[decimal]$cashReserveRatio = 0.085
[decimal]$openingFundedDebt = 0
[decimal]$debtCoupon = 0.06 # inactive while outstanding debt is zero
[decimal]$leaseGrowth = 0.0225
[decimal]$cashTaxShieldLimit = 0.80
[decimal]$usableDtaFraction = 0.75
[decimal]$grossTaxFirst = 0.24
[decimal]$grossTaxLater = 0.25
[int]$preFadePeriod = 5
[decimal]$restructuringRecovery = 0

# Duolingo Q3 2026 Form 10-Q cover, operations, cash flows and balance sheet and
# Q3 shareholder letter guidance. The FY25 lease note supports the current lease proxy.
$sep = @{
    MarketableFairValue = [decimal]1481.197; Receivables = [decimal]142.056
    DeferredCost = [decimal]106.188; Prepaids = [decimal]29.582; Payables = [decimal]13.740
    Accrued = [decimal]70.536; DefRevenue = [decimal]513.567
    Fixed = [decimal]79.236; GoodwillOther = [decimal]44.763; ROU = [decimal]73.359
    CurrentLease = [decimal]7.204; NoncurrentLease = [decimal]84.216
    NetDta = [decimal]203.363; NineMonthSales = [decimal]899.428; NineMonthSbc = [decimal]120.334
    BuybackCash = [decimal]76.455; TtmRevenue = [decimal]1182.296
}
$q4 = @{
    Revenue = [decimal]322; Bookings = [decimal]382; Sub = [decimal]279; Ads = [decimal]23.5
    Test = [decimal]9.6; Iap = [decimal]8.5; Other = [decimal]1.4
    GrossMargin = [decimal]0.72; AdjEbitda = [decimal]84; FySbcRatio = [decimal]0.14
    DA = [decimal]4.6; AdjPayrollDealOther = [decimal]2; RD = [decimal]115.5; SM = [decimal]44.5
    Capex = [decimal]13.5; InterestIncome = [decimal]12.426; CashTax = [decimal]4
    NetAwardWithholding = [decimal]5; DtaUse = [decimal]6
    ReceivableChange = [decimal]15; PrepaidChange = [decimal]4; PayableChange = [decimal]2
    AccruedChange = [decimal]5; DeferredCostRate = [decimal]0.23
    ProgramTotalThroughOct = [decimal]82; PriorQ4Revenue = [decimal]282.868
}

# In-window FY27 first nine months and Oct-Nov are modeled from full Q4 rates.
# Subscriber counts are average billed accounts, excluding free and family subaccounts.
# Non-subscription lines are revenue. Adjacent counts exclude overlapping core payers.
$periodOneInputs = @'
ID,Core9,Price9,CoreQ4,PriceQ4,Adj9,AdjPrice9,AdjQ4,AdjPriceQ4,Ads9,AdsQ4,Test9,TestQ4,Iap9,IapQ4,Other9,OtherQ4
A,14.50,7.08,15.90,7.18,0,0,0,0,69,27,32.2,10.2,26,10,4.0,1.6
B,14.55,7.08,15.95,7.18,0.12,4.25,0.35,4.50,70,28,32.2,10.2,28,11.5,4.2,1.7
C,13.65,6.93,13.90,6.88,0,0,0,0,64,23,31.2,9.9,22,7.8,3.8,1.45
D,14.40,7.03,15.65,7.10,0,0,0,0,68,26,32,10,25,9.5,4.0,1.55
'@ | ConvertFrom-Csv

# P/Price, AdVol/AdYield and TestVol/TestPrice are YoY percentages (P2+).
# Iap and Other are volume growth at flat equivalent realized prices.
# SubCost is % of core sub revenue. AdjCost is % of adjacent sub revenue.
# RD, SM, GA, Cap, DA, MNA and SBC are % of consolidated revenue (FY27 in P1).
# Def is deferred revenue as % of subscriptions. Shield is gross tax offset cap in USDm.
$pathInputs = @'
ID,Y,P,Price,Adj,AdjPrice,AdVol,AdYield,TestVol,TestPrice,Iap,Other,SubCost,AdjCost,RD,SM,GA,Cap,DA,MNA,SBC,Def,Shield
A,1,0,0,0,0,0,0,0,0,0,0,26.1,0,31.6,13.6,15.4,3.5,1.55,0.4,13.5,52.5,30
A,2,12.5,2.8,0,0,10,1,3,1,9,5,25.8,0,30.9,13.5,14.9,3.4,1.60,0.5,13.1,52.5,30
A,3,11,2.5,0,0,9,1,3,1,8,5,25.4,0,30.1,13.4,14.4,3.4,1.65,0.6,12.7,52,24
A,4,9.5,2.3,0,0,8,1,3,1,7,5,25.0,0,29.4,13.3,13.9,3.4,1.70,0.7,12.3,51.5,21
A,5,8,2.1,0,0,7,1,2.5,1,6,4,24.7,0,28.8,13.2,13.5,3.4,1.75,0.7,12.0,51,17
A,6,7,1.9,0,0,6,1,2.5,1,5,4,24.5,0,28.4,13.2,13.2,3.4,1.80,0.8,11.7,50.5,13
A,7,6,1.7,0,0,5,1,2,1,4.5,4,24.3,0,28.0,13.1,13.0,3.4,1.85,0.8,11.4,50,10
A,8,5,1.5,0,0,4.5,1,2,1,4,4,24.1,0,27.7,13.1,12.8,3.4,1.90,0.8,11.2,49.5,8
A,9,4,1.3,0,0,4,1,2,1,3.5,3.5,24.0,0,27.4,13.0,12.6,3.4,1.95,0.8,11.1,49,5
A,10,3.4,1.0,0,0,3,1,2,1,3.25,3.25,23.9,0,27.2,13.0,12.4,3.4,2.00,0.8,11.0,49,5
B,1,0,0,0,0,0,0,0,0,0,0,26.1,33,33.0,13.8,15.5,3.8,1.55,0.7,13.8,52.5,30
B,2,12.7,2.8,0.70,4.50,12,1,3,1,20,7,25.8,33,33.8,14.0,15.0,4.0,1.65,1.0,13.8,52.5,30
B,3,11.4,2.6,1.55,4.62,12,1,3,1,20,7,25.4,32,33.7,13.9,14.4,4.2,1.75,1.2,13.5,52.5,26
B,4,10,2.4,2.65,4.73,10,1,3,1,17,7,25.0,31,32.8,13.5,13.6,4.3,1.85,1.3,13.1,52,22
B,5,8.8,2.2,3.90,4.84,9,1,2.5,1,14,6,24.6,30,31.5,13.1,12.8,4.3,1.95,1.4,12.7,52,20
B,6,7.8,2.0,5.05,4.93,8,1,2.5,1,12,5,24.2,29.5,30.1,12.8,12.2,4.2,2.05,1.4,12.2,51.5,15
B,7,6.8,1.8,6.00,5.00,7,1,2,1,10,5,23.9,29,29.0,12.5,11.8,4.2,2.15,1.4,11.8,51.5,12
B,8,5.7,1.6,6.70,5.06,6,1,2,1,8,5,23.7,28.5,28.2,12.3,11.5,4.1,2.25,1.3,11.4,51,8
B,9,4.7,1.4,7.25,5.12,5,1,2,1,6,4.5,23.5,28,27.6,12.1,11.2,4.0,2.35,1.3,11.2,51,5
B,10,4,1.2,7.63,5.17,4.25,1,2,1,5,4,23.4,28,27.0,12.0,10.9,4.0,2.40,1.3,11.0,51,5
C,1,0,0,0,0,0,0,0,0,0,0,27.0,0,32.2,14.1,15.7,3.5,1.55,0.3,13.5,51.5,20
C,2,-2,-1.0,0,0,-1,-1,0,1,-4,2,28.2,0,32.5,15.0,16.0,3.3,1.65,0.2,13.2,50,18
C,3,-7,-1.5,0,0,-6,-1,-1,1,-7,1,29.5,0,32.3,15.8,16.4,3.0,1.75,0.1,12.8,48,15
C,4,-8,-1.0,0,0,-7,-0.5,-1,1,-7,0,30.4,0,31.6,16.5,16.7,2.8,1.85,0,12.2,46,12
C,5,-6,-0.5,0,0,-5,0,-1,1,-5,0,30.6,0,30.8,16.9,16.8,2.6,1.90,0,11.8,44,10
C,6,-3,0,0,0,-2,0,0,1,-2,1,30.5,0,29.5,16.9,16.4,2.6,1.95,0,11.3,43,10
C,7,0,0.3,0,0,0,0.5,0,1,0,1,30.3,0,28.7,16.8,16.1,2.6,2.00,0,11.0,43,10
C,8,1,0.5,0,0,1,0.5,0.5,1,1,1,30.1,0,28.0,16.7,15.8,2.7,2.05,0,10.8,43,12
C,9,1.25,0.75,0,0,1.25,0.5,1,1,1.5,1.5,29.9,0,27.6,16.6,15.6,2.8,2.10,0,10.6,43,12
C,10,1.25,0.75,0,0,1.5,0.5,1,1,2,2,29.7,0,27.3,16.5,15.4,2.8,2.10,0,10.5,43,12
D,1,0,0,0,0,0,0,0,0,0,0,27.5,0,31.6,13.8,15.5,3.7,1.55,0.3,13.5,52,30
D,2,11.3,2.4,0,0,9,1,3,1,8,5,30.5,0,31.0,14.0,15.1,3.8,1.65,0.4,13.2,51.5,28
D,3,9.8,2.1,0,0,8,1,3,1,7,5,33.0,0,30.1,14.2,14.6,3.8,1.75,0.4,12.8,51,24
D,4,8.6,1.9,0,0,7,1,3,1,6,4,33.4,0,29.6,14.2,14.0,3.7,1.85,0.4,12.4,50.5,20
D,5,7.4,1.7,0,0,6,1,2.5,1,5,4,33.3,0,29.0,14.1,13.5,3.6,1.90,0.4,12.0,50,17
D,6,6.4,1.5,0,0,5.5,1,2.5,1,4.5,4,32.9,0,28.6,14.0,13.1,3.6,1.95,0.4,11.7,49.5,14
D,7,5.4,1.3,0,0,5,1,2,1,4,3.5,32.5,0,28.2,14.0,12.8,3.5,2.00,0.4,11.4,49,12
D,8,4.5,1.1,0,0,4,1,2,1,3.5,3.5,32.1,0,27.9,13.9,12.5,3.5,2.00,0.4,11.2,48.5,9
D,9,3.7,1.0,0,0,3.5,1,2,1,3.25,3,31.8,0,27.7,13.8,12.2,3.4,2.00,0.4,11.1,48,6
D,10,3.15,0.9,0,0,3,1,2,1,3,3,31.5,0,27.5,13.7,12.0,3.4,2.00,0.4,11.0,48,5
'@ | ConvertFrom-Csv

$cases = [ordered]@{
    A = @{ Name = 'Language Franchise'; Probability = [decimal]0.55; G = [decimal]0.0325; R = [decimal]0.17; AdsCost = [decimal]0.40; IapCost = [decimal]0.30 }
    B = @{ Name = 'Multi-Subject Platform'; Probability = [decimal]0.15; G = [decimal]0.0375; R = [decimal]0.19; AdsCost = [decimal]0.40; IapCost = [decimal]0.31 }
    C = @{ Name = 'Habit Displacement'; Probability = [decimal]0.25; G = [decimal]0.02; R = $null; AdsCost = [decimal]0.42; IapCost = [decimal]0.32 }
    D = @{ Name = 'Gatekeeper Capture'; Probability = [decimal]0.04; G = [decimal]0.03; R = [decimal]0.125; AdsCost = [decimal]0.40; IapCost = [decimal]0.35 }
    E = @{ Name = 'Forced Restructuring'; Probability = [decimal]0.01 }
}
[decimal]$testCostRatio = 0.35
[decimal]$otherCostRatio = 0.40
[decimal]$receivableRatio = 0.12
[decimal]$prepaidRatio = 0.023
[decimal]$payableRatio = 0.012
[decimal]$accrualRatio = 0.050

# Netflix FY2025 Form 10-K, consolidated income statement and balance sheets.
[decimal]$netflixEbit = 13326.603
$netflix2025 = @{ Equity = [decimal]26615.488; DebtShort = [decimal]998.865; DebtLong = [decimal]13463.971; Cash = [decimal]9033.681; ShortInvestments = [decimal]28.678 }
$netflix2024 = @{ Equity = [decimal]24743.567; DebtShort = [decimal]1784.453; DebtLong = [decimal]13798.351; Cash = [decimal]7804.733; ShortInvestments = [decimal]1779.006 }

# Book ROIC history: equity + debt - excess cash/investments - restricted cash
# - net income-tax assets, with operating leases retained. FY2022 is opening capital only.
$capitalHistory = @'
FY,Revenue,EBIT,Equity,CashAndInvest,Restricted,NetTaxAssets
2022,369.495,0,542.078,605.445,2.735,0
2023,531.109,-13.259,655.501,747.610,2.735,0
2024,748.024,62.595,824.550,975.937,2.735,-6.564
2025,1037.589,135.570,1347.006,1275.565,2.735,239.900
'@ | ConvertFrom-Csv

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) { throw 'Decimal check failed.' }
if ($q4.Revenue -ne ($q4.Sub + $q4.Ads + $q4.Test + $q4.Iap + $q4.Other)) { throw 'Q4 mix does not tie.' }

[decimal]$oneThird = [decimal]1 / [decimal]3
[decimal]$twoThirds = [decimal]2 / [decimal]3
$fy26Revenue = $sep.NineMonthSales + $q4.Revenue
$priorYear = $sep.NineMonthSales + $q4.Revenue * $twoThirds + $q4.PriorQ4Revenue * $oneThird
$q4Sbc = $q4.FySbcRatio * $fy26Revenue - $sep.NineMonthSbc
$q4Gross = $q4.Revenue * $q4.GrossMargin
$q4Ebit = $q4.AdjEbitda - $q4Sbc - $q4.DA - $q4.AdjPayrollDealOther
$q4GA = $q4Gross - $q4Ebit - $q4.RD - $q4.SM
$q4DefRevenueChange = $q4.Bookings - $q4.Revenue
$q4DefCostChange = $q4DefRevenueChange * $q4.DeferredCostRate
$q4NwcChange = $q4.ReceivableChange + $q4DefCostChange + $q4.PrepaidChange -
    $q4.PayableChange - $q4.AccruedChange - $q4DefRevenueChange
$q4CashBeforeBuybacks = $q4Ebit + $q4.InterestIncome - $q4.CashTax + $q4.DA + $q4Sbc -
    $q4.Capex - $q4NwcChange - $q4.NetAwardWithholding
$knownPostCloseBuyback = $q4.ProgramTotalThroughOct - $sep.BuybackCash
$novMarketables = $sep.MarketableFairValue + $q4CashBeforeBuybacks * $twoThirds - $knownPostCloseBuyback
$openingCash = $fy26Revenue * $cashReserveRatio
$excessAssets = $novMarketables - $openingCash

$opening = @{
    Cash = $openingCash; AR = $sep.Receivables + $q4.ReceivableChange * $twoThirds
    DC = $sep.DeferredCost + $q4DefCostChange * $twoThirds
    Prepaid = $sep.Prepaids + $q4.PrepaidChange * $twoThirds
    AP = $sep.Payables + $q4.PayableChange * $twoThirds
    Accrued = $sep.Accrued - $sep.CurrentLease + $q4.AccruedChange * $twoThirds
    Deferred = $sep.DefRevenue + $q4DefRevenueChange * $twoThirds
    Fixed = $sep.Fixed + ($q4.Capex - $q4.DA) * $twoThirds; GoodwillOther = $sep.GoodwillOther
    ROU = $sep.ROU; CurrentLease = $sep.CurrentLease; LongLease = $sep.NoncurrentLease
    DTA = $sep.NetDta * $usableDtaFraction - $q4.DtaUse * $twoThirds; Debt = $openingFundedDebt
}

function Get-CurrentOperatingCapital($Balance) {
    $Balance.Cash + $Balance.AR + $Balance.DC + $Balance.Prepaid -
        $Balance.AP - $Balance.Accrued - $Balance.Deferred
}
function Get-OperatingAssets($Balance) {
    $Balance.Cash + $Balance.AR + $Balance.DC + $Balance.Prepaid + $Balance.Fixed +
        $Balance.GoodwillOther + $Balance.ROU + $Balance.DTA
}
function Get-Liabilities($Balance) {
    $Balance.AP + $Balance.Accrued + $Balance.Deferred + $Balance.CurrentLease +
        $Balance.LongLease + $Balance.Debt
}
function Get-PeriodOneSales([decimal]$December, [decimal]$NineMonth, [decimal]$QuarterFour) {
    $December * $oneThird + $NineMonth + $QuarterFour * $twoThirds
}
function Get-ScaledSales([decimal]$Previous, [decimal]$VolumeGrowth, [decimal]$PriceGrowth) {
    $Previous * (1 + $VolumeGrowth / 100) * (1 + $PriceGrowth / 100)
}

$opening.Equity = (Get-OperatingAssets $opening) - (Get-Liabilities $opening)
$sepOpCapital = $sep.TtmRevenue * $cashReserveRatio + $sep.Receivables + $sep.DeferredCost +
    $sep.Prepaids + $sep.Fixed + $sep.GoodwillOther + $sep.ROU - $sep.Payables -
    $sep.Accrued - $sep.DefRevenue - $sep.NoncurrentLease
$leverage = $openingFundedDebt / $sepOpCapital

function Get-Valuation([string]$ID, [decimal]$Rate, [decimal]$Leverage, $FrozenPeriod,
    [decimal]$ExtraInvestmentRatio = 0) {
    $spec = $cases[$ID]
    [decimal]$returnOnCapital = $Rate
    if ($null -ne $spec.R) { $returnOnCapital = $spec.R }
    if ($Rate -le $spec.G) { throw 'Discount rate must exceed terminal growth.' }
    $j = $periodOneInputs | Where-Object ID -eq $ID
    $rows = @($pathInputs | Where-Object ID -eq $ID)
    $last = $null
    $lastBalance = $opening
    [decimal]$denom = 1
    [decimal]$pvYears = 0

    $schedule = foreach ($p in $rows) {
        $year = [int]$p.Y
        if ($year -eq 1) {
            $core27 = [decimal]9 * [decimal]$j.Core9 * [decimal]$j.Price9 + 2 * [decimal]$j.CoreQ4 * [decimal]$j.PriceQ4
            $adjacent = [decimal]9 * [decimal]$j.Adj9 * [decimal]$j.AdjPrice9 + 2 * [decimal]$j.AdjQ4 * [decimal]$j.AdjPriceQ4
            $core = Get-PeriodOneSales $q4.Sub $core27 0
            $ads = Get-PeriodOneSales $q4.Ads $j.Ads9 $j.AdsQ4
            $test = Get-PeriodOneSales $q4.Test $j.Test9 $j.TestQ4
            $iap = Get-PeriodOneSales $q4.Iap $j.Iap9 $j.IapQ4
            $other = Get-PeriodOneSales $q4.Other $j.Other9 $j.OtherQ4
            $paid = ([decimal]13.35 + 9 * [decimal]$j.Core9 + 2 * [decimal]$j.CoreQ4) / 12
            $price = $core / (12 * $paid)
            $priorRevenue = $priorYear
        } else {
            $paid = Get-ScaledSales $last.Paid $p.P 0
            $price = Get-ScaledSales $last.Price $p.Price 0
            $core = $paid * $price * 12
            $adjacent = [decimal]$p.Adj * [decimal]$p.AdjPrice * 12
            $ads = Get-ScaledSales $last.Ads $p.AdVol $p.AdYield
            $test = Get-ScaledSales $last.Test $p.TestVol $p.TestPrice
            $iap = Get-ScaledSales $last.Iap $p.Iap 0
            $other = Get-ScaledSales $last.Other $p.Other 0
            $priorRevenue = $last.Revenue
        }
        $subscription = $core + $adjacent
        $revenue = $subscription + $ads + $test + $iap + $other
        $gross = $revenue - $core * [decimal]$p.SubCost / 100 - $adjacent * [decimal]$p.AdjCost / 100 -
            $ads * $spec.AdsCost - $test * $testCostRatio - $iap * $spec.IapCost - $other * $otherCostRatio
        $rd = $revenue * [decimal]$p.RD / 100
        $sm = $revenue * [decimal]$p.SM / 100
        $ga = $revenue * [decimal]$p.GA / 100
        $da = $revenue * [decimal]$p.DA / 100
        $capex = $revenue * [decimal]$p.Cap / 100
        $sbc = $revenue * [decimal]$p.SBC / 100
        if ($year -eq 1) {
            $stubRevenue = $q4.Revenue * $oneThird
            $gross += $q4Gross * $oneThird - ($stubRevenue - $q4.Sub * $oneThird * [decimal]$p.SubCost / 100 -
                ($q4.Ads * $spec.AdsCost + $q4.Test * $testCostRatio + $q4.Iap * $spec.IapCost + $q4.Other * $otherCostRatio) * $oneThird)
            $rd += $q4.RD * $oneThird - $stubRevenue * [decimal]$p.RD / 100
            $sm += $q4.SM * $oneThird - $stubRevenue * [decimal]$p.SM / 100
            $ga += $q4GA * $oneThird - $stubRevenue * [decimal]$p.GA / 100
            $da += $q4.DA * $oneThird - $stubRevenue * [decimal]$p.DA / 100
            $capex += $q4.Capex * $oneThird - $stubRevenue * [decimal]$p.Cap / 100
            $sbc += $q4Sbc * $oneThird - $stubRevenue * [decimal]$p.SBC / 100
        }
        $otherInvestment = $revenue * [decimal]$p.MNA / 100
        if ($year -gt $preFadePeriod) {
            $phaseIn = [decimal]($year - $preFadePeriod) / (10 - $preFadePeriod)
            $otherInvestment += $revenue * $ExtraInvestmentRatio * $phaseIn
        }
        $ebit = $gross - $rd - $sm - $ga
        $balance = @{
            Cash = $revenue * $cashReserveRatio; AR = $revenue * $receivableRatio
            Deferred = $subscription * [decimal]$p.Def / 100
            Prepaid = $revenue * $prepaidRatio; AP = $revenue * $payableRatio
            Accrued = $revenue * $accrualRatio
        }
        $balance.DC = $balance.Deferred * $q4.DeferredCostRate
        if ($null -ne $FrozenPeriod -and $year -gt $preFadePeriod) {
            $ebit = $revenue * $FrozenPeriod.Margin
            $ga = $gross - $rd - $sm - $ebit
            $capex = $revenue * $FrozenPeriod.Capex / $FrozenPeriod.Revenue
            $da = $revenue * $FrozenPeriod.DA / $FrozenPeriod.Revenue
            foreach ($account in @('Cash', 'AR', 'Deferred', 'Prepaid', 'AP', 'Accrued', 'DC')) {
                $balance[$account] = $FrozenPeriod.Balance[$account] * $revenue / $FrozenPeriod.Revenue
            }
        }
        $nwc = Get-CurrentOperatingCapital $balance
        $nwcInvestment = $nwc - (Get-CurrentOperatingCapital $lastBalance)
        $netInvestment = $capex - $da + $nwcInvestment + $otherInvestment
        $borrowing = $Leverage * $netInvestment
        $interest = $lastBalance.Debt * $debtCoupon
        $taxRate = $grossTaxLater
        if ($year -le 2) { $taxRate = $grossTaxFirst }
        $pretax = $ebit - $interest
        $grossTax = [math]::Max([decimal]0, [decimal]$pretax) * $taxRate
        $taxShield = [math]::Min([decimal]$lastBalance.DTA, [math]::Min([decimal]$p.Shield, $grossTax * $cashTaxShieldLimit))
        $cashTax = $grossTax - $taxShield
        $bookNet = $pretax - $grossTax
        $ownerNet = $pretax - $cashTax
        $ownerCF = $ownerNet - $netInvestment + $borrowing
        $balance.Fixed = $lastBalance.Fixed + $capex - $da
        $balance.GoodwillOther = $lastBalance.GoodwillOther + $otherInvestment
        $balance.CurrentLease = $lastBalance.CurrentLease * (1 + $leaseGrowth)
        $balance.LongLease = $lastBalance.LongLease * (1 + $leaseGrowth)
        $balance.ROU = $lastBalance.ROU + $balance.CurrentLease + $balance.LongLease -
            $lastBalance.CurrentLease - $lastBalance.LongLease
        $balance.DTA = $lastBalance.DTA - $taxShield
        $balance.Debt = $lastBalance.Debt + $borrowing
        $balance.Equity = $lastBalance.Equity + $bookNet - $ownerCF
        $assets = Get-OperatingAssets $balance
        $liabilities = Get-Liabilities $balance
        if ([math]::Abs([decimal]($assets - $liabilities - $balance.Equity)) -gt [decimal]0.000001) {
            throw "Operating balance sheet does not tie for $ID period $year."
        }
        $denom *= 1 + $Rate
        $pv = $ownerCF / $denom
        $pvYears += $pv
        $last = [pscustomobject]@{
            ID = $ID; Year = $year; Date = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Paid = $paid; Price = $price; Core = $core; Adjacent = $adjacent; Ads = $ads; Test = $test
            Iap = $iap; Other = $other; Revenue = $revenue; Growth = $revenue / $priorRevenue - 1
            Gross = $gross; RD = $rd; SM = $sm; GA = $ga; EBIT = $ebit; Margin = $ebit / $revenue
            Interest = $interest; GrossTax = $grossTax; CashTax = $cashTax; SBC = $sbc; BookNet = $bookNet
            OwnerNet = $ownerNet; DA = $da; Capex = $capex; WC = $nwcInvestment; MNA = $otherInvestment
            Reinvestment = $netInvestment; Borrowing = $borrowing; CF = $ownerCF; PV = $pv; DiscountDenominator = $denom
            NWC = $nwc; Assets = $assets; Liabilities = $liabilities; Balance = $balance
        }
        $lastBalance = $balance
        $last
    }

    $sales11 = $last.Revenue * (1 + $spec.G)
    $ebit11 = $sales11 * $last.Margin
    $nopat11 = $ebit11 * (1 - $grossTaxLater)
    $net11 = $nopat11 - $lastBalance.Debt * $debtCoupon * (1 - $grossTaxLater)
    $investment11 = $spec.G / $returnOnCapital * $nopat11
    $ownerCF11 = $net11 - $investment11 + $Leverage * $investment11
    $tv = $ownerCF11 / ($Rate - $spec.G)
    $pvTV = $tv / $denom
    $unfloored = ($pvYears + $pvTV + $excessAssets) / $dilutedShares
    $ratioInvestment11 = ($last.Capex - $last.DA + $last.MNA) * (1 + $spec.G) + $last.NWC * $spec.G
    [pscustomobject]@{
        ID = $ID; Schedule = $schedule; R = $returnOnCapital; G = $spec.G
        ReinvestmentShare = $spec.G / $returnOnCapital; Sales11 = $sales11; Ebit11 = $ebit11
        Nopat11 = $nopat11; Net11 = $net11; Investment11 = $investment11
        RatioInvestment11 = $ratioInvestment11; IncrementalTerminalInvestment = $investment11 - $ratioInvestment11
        ExtraInvestmentRatio = $ExtraInvestmentRatio
        CF11 = $ownerCF11; Terminal = $tv
        PVYears = $pvYears; PVTerminal = $pvTV; Unfloored = $unfloored; EquityPerShare = [math]::Max([decimal]0, [decimal]$unfloored)
    }
}

'CONSTANTS AND NOVEMBER BRIDGE'
[pscustomobject]@{
    DiscountRate = $discountRate; T10Y = $treasury10Y; ERP = $usAdjustedERP; Shares = $dilutedShares
    ReportedSeptemberOperatingCapital = $sepOpCapital; DebtShare = $leverage
    SeptemberCashAndMarketables = $sep.MarketableFairValue; Q4FYSbc = $q4Sbc; Q4Ebit = $q4Ebit
    Q4Gross = $q4Gross; Q4GA = $q4GA; Q4OperatingWCInvestment = $q4NwcChange
    Q4CashBeforeBuybacks = $q4CashBeforeBuybacks; OctNovCashAccrued = $q4CashBeforeBuybacks * $twoThirds
    KnownPostCloseBuyback = $knownPostCloseBuyback; NovemberCashAndMarketables = $novMarketables
    NovemberOpCash = $opening.Cash; ExcessAssets = $excessAssets; OpeningNWC = Get-CurrentOperatingCapital $opening
    OpeningModeledTaxShield = $opening.DTA; OpeningOperatingAssets = Get-OperatingAssets $opening
    OpeningLiabilities = Get-Liabilities $opening; OpeningOperatingEquity = $opening.Equity
    YearToNov2026Revenue = $priorYear
} | Format-List

'HISTORICAL ROIC (mechanical ratios when book operating capital is negative)'
$priorCapital = $null
foreach ($h in $capitalHistory) {
    $capital = [decimal]$h.Equity - [decimal]$h.CashAndInvest + [decimal]$h.Revenue * $cashReserveRatio -
        [decimal]$h.Restricted - [decimal]$h.NetTaxAssets
    if ($null -ne $priorCapital) {
        $avg = ($capital + $priorCapital) / 2
        $nopat = [decimal]$h.EBIT * (1 - $grossTaxLater)
        '{0}: close={1:F3}; average={2:F3}; NOPAT={3:F3}; mechanical ROIC={4:P2}' -f $h.FY, $capital, $avg, $nopat, ($nopat / $avg)
    }
    $priorCapital = $capital
}
$peerCap25 = $netflix2025.Equity + $netflix2025.DebtShort + $netflix2025.DebtLong - $netflix2025.Cash - $netflix2025.ShortInvestments
$peerCap24 = $netflix2024.Equity + $netflix2024.DebtShort + $netflix2024.DebtLong - $netflix2024.Cash - $netflix2024.ShortInvestments
$peerRoc = $netflixEbit * (1 - $grossTaxLater) / (($peerCap25 + $peerCap24) / 2)
'Netflix FY25 simple benchmark ROIC: {0:P2}; invested capital FY25 {1:F3}, FY24 {2:F3}.' -f $peerRoc, $peerCap25, $peerCap24

[decimal]$weighted = 0
[decimal]$sumOfProbabilities = 0
$caseResults = foreach ($id in $cases.Keys) {
    $spec = $cases[$id]
    $sumOfProbabilities += $spec.Probability
    if ($id -eq 'E') {
        $raw = $restructuringRecovery / $dilutedShares
        $value = [math]::Max([decimal]0, [decimal]$raw)
        $weighted += $value * $spec.Probability
        [pscustomobject]@{ ID = $id; Probability = $spec.Probability; Raw = $raw; Value = $value; Minus100 = $value; Plus100 = $value; NoBorrow = $value; Frozen = $value }
        continue
    }
    $beforeTransition = Get-Valuation $id $discountRate $leverage $null
    $extraRatio = $beforeTransition.IncrementalTerminalInvestment / $beforeTransition.Sales11
    $base = Get-Valuation $id $discountRate $leverage $null $extraRatio
    $low = Get-Valuation $id ($discountRate - [decimal]0.01) $leverage $null $extraRatio
    $high = Get-Valuation $id ($discountRate + [decimal]0.01) $leverage $null $extraRatio
    $noDebt = Get-Valuation $id $discountRate 0 $null $extraRatio
    $freeze = $base.Schedule[$preFadePeriod - 1]
    $unadjustedFreeze = Get-Valuation $id $discountRate $leverage $freeze
    $fixedRatios = Get-Valuation $id $discountRate $leverage $freeze ($unadjustedFreeze.IncrementalTerminalInvestment / $unadjustedFreeze.Sales11)
    if ([math]::Abs([decimal]$base.IncrementalTerminalInvestment) -gt [decimal]0.000001) {
        throw "Period-10 ratios do not reconcile to period-11 required reinvestment for $id."
    }
    if ([math]::Abs([decimal]($base.Schedule[-1].Growth - $base.G)) -gt [decimal]0.02) {
        throw "Terminal growth bridge exceeds two points for $id."
    }
    $weighted += $base.EquityPerShare * $spec.Probability
    if ($Detailed) {
        $base | Select-Object * -ExcludeProperty Schedule | Format-List | Out-Host
        $base.Schedule | ForEach-Object {
            $row = $_
            $flat = [ordered]@{}
            foreach ($prop in $row.PSObject.Properties) {
                if ($prop.Name -ne 'Balance') { $flat[$prop.Name] = $prop.Value }
            }
            foreach ($account in $row.Balance.Keys | Sort-Object) { $flat['BS_' + $account] = $row.Balance[$account] }
            [pscustomobject]$flat
        } | ConvertTo-Csv -NoTypeInformation | Out-Host
    }
    if ($Report) {
        ('{0} terminal: R={1:P2}; g={2:P2}; share={3:P2}; Sales11={4:F1}; EBIT11={5:F1}; NOPAT11={6:F1}; ' +
            'Inv11={7:F1}; ratioInv={8:F1}; added investment/sales={9:P4}; CF11={10:F1}; TV={11:F1}; PV years={12:F1}; PV TV={13:F1}; DTA left={14:F1}') -f
            $id, $base.R, $base.G, $base.ReinvestmentShare, $base.Sales11, $base.Ebit11,
            $base.Nopat11, $base.Investment11, $base.RatioInvestment11, $base.ExtraInvestmentRatio,
            $base.CF11, $base.Terminal, $base.PVYears, $base.PVTerminal, $base.Schedule[-1].Balance.DTA | Out-Host
        't | Subs (adj) | Ads/Test/IAP/Other | Revenue | Growth% | Gross% | RD/SM/GA% | EBIT/mgn% | SBC | BookNI/OwnerNI | D&A/Cap/WC/OtherInv | CF | PV' | Out-Host
        foreach ($r in $base.Schedule) {
            ('| {0} | {1:F1} ({2:F1}) | {3:F1}/{4:F1}/{5:F1}/{6:F1} | {7:F1} | {8:F2} | {9:F2} | ' +
                '{10:F1}/{11:F1}/{12:F1} | {13:F1}/{14:F2} | {15:F1} | {16:F1}/{17:F1} | {18:F1}/{19:F1}/{20:F1}/{21:F1} | {22:F1} | {23:F1} |') -f
                $r.Year, ($r.Core + $r.Adjacent), $r.Adjacent, $r.Ads, $r.Test, $r.Iap, $r.Other, $r.Revenue,
                (100 * $r.Growth), (100 * $r.Gross / $r.Revenue), (100 * $r.RD / $r.Revenue), (100 * $r.SM / $r.Revenue),
                (100 * $r.GA / $r.Revenue), $r.EBIT, (100 * $r.Margin), $r.SBC, $r.BookNet, $r.OwnerNet,
                $r.DA, $r.Capex, $r.WC, $r.MNA, $r.CF, $r.PV | Out-Host
        }
        't | cash | current assets ex cash | fixed and goodwill | ROU | DTA | current liabilities ex leases | total leases | equity | assets' | Out-Host
        foreach ($r in $base.Schedule) {
            $bs = $r.Balance
            '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} |' -f
                $r.Year, $bs.Cash, ($bs.AR + $bs.DC + $bs.Prepaid), ($bs.Fixed + $bs.GoodwillOther), $bs.ROU, $bs.DTA,
                ($bs.AP + $bs.Accrued + $bs.Deferred), ($bs.CurrentLease + $bs.LongLease), $bs.Equity, $r.Assets | Out-Host
        }
    }
    [pscustomobject]@{
        ID = $id; Probability = $spec.Probability; Raw = $base.Unfloored; Value = $base.EquityPerShare
        Minus100 = $low.EquityPerShare; Plus100 = $high.EquityPerShare; NoBorrow = $noDebt.EquityPerShare
        Frozen = $fixedRatios.EquityPerShare
    }
}
if ($sumOfProbabilities -ne [decimal]1) { throw 'Outcome weights do not sum to one.' }
'OUTCOMES AND SENSITIVITIES, USD PER SHARE'
foreach ($result in $caseResults) {
    '| {0} | {1:F2} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4} | {7:F4} |' -f
        $result.ID, $result.Probability, $result.Raw, $result.Value, $result.Minus100, $result.Plus100, $result.NoBorrow, $result.Frozen
}
'Probability-weighted value per share {0:F6}' -f $weighted
