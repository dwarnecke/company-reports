# Inputs in USD thousands or share thousands, except where labelled otherwise.
# DraftKings FY2025 Form 10-K, F-2 to F-6, and Q3 2026 Form 10-Q, pp. 2–7.
$history = [ordered]@{
    'Revenue' = @(6054525, 4767699, 3665393, 4418374, 4065332)
    'Operating income' = @(-15817, -608999, -789225, -555456, -167577)
    'Net income' = @(3710, -507285, -802142, -515260, -132716)
    'Depreciation and amortization' = @(275488, 270854, 201920, 229383, 201486)
    'Expensed SBC' = @(339311, 381367, 398463, 233794, 236020)
    'Physical capex' = @(15352, 10176, 20902, 55431, 11396)
    'Capitalized internal software, cash' = @(131154, 95698, 80378, 113460, 93432)
    'Gaming access and licenses, cash' = @(7956, 14983, 12105, 2068, 4343)
    'Acquisition cash, net' = @(16381, 441487, 0, 0, 0)
    'Other investing cash outflow' = @(6938, 4257, 1400, 6471, 6938)
    'Receivable cash-flow change' = @(-57695, -10116, 3558, 13797, -17673)
    'Prepaids cash-flow change' = @(-16423, -26266, 2451, -18092, -25097)
    'Trade payables and accruals cash-flow change' = @(132182, -18200, 103593, 127675, 54988)
    'Operating cash flow' = @(662855, 417767, -1751, 63026, 342382)
    'Adjusted EBITDA' = @(619987, 181307, -151035, -34449, 276785)
    'Interest paid' = @(27881, 0, 0, 29602, 18630)
}
# Basic and award shares in millions, and cash/principal in USD millions.
$basicShares = [decimal]498.291090
$unnettedEmployeeAwards = [decimal]47.087
$convertibleShares = [decimal]9.963
$corporateCash = [decimal]1100.921
$principal = [decimal]2236
$availableCredit = [decimal]738.1
$term1 = [decimal]591
$term2 = [decimal]700
$term1Rate = [decimal]0.0554
$term2Rate = [decimal]0.0567
$fy25Buyback = [decimal]571.528
$fy24Buyback = [decimal]48.067
$nineMonthBuyback = [decimal]154.218
$cumulativeBuyback = [decimal]773.8
$fy25BuybackShares = [decimal]16
$fy24BuybackShares = [decimal]1.1
$nineMonthBuybackShares = [decimal]5.5
$cumulativeBuybackShares = [decimal]22.7
$averageMonthlyPayersMillions = [decimal]4.0
$fy25CostOfRevenue = [decimal]3556947
$fy25SalesAndMarketing = [decimal]1379880
# Judgment inputs. USD billions of sales or stakes, except probabilities and take rates.
# Each endpoint gives DKNG book stakes, book take, sports exchange stakes, retained take,
# iGaming sales, and other sales including small non-sports exchange sales where applicable.
$scenarios = @(
    @{ ID = 'A'; Probability = 0.35; P5 = @(80,0.075,0,0,3.10,0.75); P10 = @(110,0.075,0,0,4.20,0.90); Market = @(330,70,10,10) }
    @{ ID = 'B'; Probability = 0.30; P5 = @(80,0.073,50,0.025,3.40,0.65); P10 = @(105,0.072,85,0.025,4.75,0.80); Market = @(285,65,200,10) }
    @{ ID = 'C'; Probability = 0.25; P5 = @(58,0.060,27,0.020,2.60,0.55); P10 = @(60,0.055,35,0.018,3.30,0.60); Market = @(235,65,250,10) }
    @{ ID = 'D'; Probability = 0.08; P5 = @(50,0.060,0,0,2.10,0.50); P10 = @(48,0.060,0,0,2.30,0.52); Market = @(240,95,10,10) }
    @{ ID = 'E'; Probability = 0.02 }
)
function Get-Revenue($items) {
    return [decimal]$items[0] * [decimal]$items[1] +
        [decimal]$items[2] * [decimal]$items[3] + [decimal]$items[4] + [decimal]$items[5]
}
if ((Get-Revenue @(10,0.10,10,0.05,0.4,0.1)) -ne [decimal]2) {
    throw 'Revenue calculation failed the known-input check.'
}

$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$history['Receivable cash-flow change'][$i] +
        [decimal]$history['Prepaids cash-flow change'][$i] +
        [decimal]$history['Trade payables and accruals cash-flow change'][$i])
}
$combinedCapex = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$history['Physical capex'][$i] + [decimal]$history['Capitalized internal software, cash'][$i]
}
$history['Core working-capital investment'] = $workingCapital
$history['Physical plus software capex'] = $combinedCapex
$rows = foreach ($line in $history.Keys) {
    $v = $history[$line]
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    [pscustomobject]@{ Line = $line; TTM = $ttm / 1000; FY25 = [decimal]$v[0] / 1000
        FY24 = [decimal]$v[1] / 1000; FY23 = [decimal]$v[2] / 1000 }
}
$rows | Format-Table -AutoSize
$ttmOperatingIncome = ($rows | Where-Object Line -eq 'Operating income').TTM
$ttmInterest = ($rows | Where-Object Line -eq 'Interest paid').TTM
$termInterest = $term1 * $term1Rate + $term2 * $term2Rate
[pscustomobject]@{
    EmployeeGrossDilutedMillions = $basicShares + $unnettedEmployeeAwards
    AllGrossDilutedMillions = $basicShares + $unnettedEmployeeAwards + $convertibleShares
    GrossDebtLessCash = $principal - $corporateCash
    CashPlusAvailableCredit = $corporateCash + $availableCredit
    TermLoanRunRateInterest = $termInterest
    EbitOverTrailingCashInterest = [decimal]$ttmOperatingIncome / [decimal]$ttmInterest
    EbitOverTermLoanRunRateInterest = [decimal]$ttmOperatingIncome / $termInterest
    FY24BuybackPrice = $fy24Buyback / $fy24BuybackShares
    FY25BuybackPrice = $fy25Buyback / $fy25BuybackShares
    NineMonthBuybackPrice = $nineMonthBuyback / $nineMonthBuybackShares
    CumulativeBuybackPrice = $cumulativeBuyback / $cumulativeBuybackShares
    FY25IncrementalEbitMargin = ([decimal]$history['Operating income'][0] - [decimal]$history['Operating income'][1]) /
        ([decimal]$history['Revenue'][0] - [decimal]$history['Revenue'][1])
    FY25MonthlyRevenuePerPayer = [decimal]$history['Revenue'][0] / (12000 * $averageMonthlyPayersMillions)
    FY25MonthlyGrossProfitPerPayer = ([decimal]$history['Revenue'][0] - $fy25CostOfRevenue) /
        (12000 * $averageMonthlyPayersMillions)
    FY25MonthlySalesAndMarketingPerPayer = $fy25SalesAndMarketing / (12000 * $averageMonthlyPayersMillions)
} | Format-List

$probabilityTotal = [decimal]0
foreach ($scenario in $scenarios) {
    $probabilityTotal += [decimal]$scenario.Probability
    if ($null -eq $scenario.P5) {
        [pscustomobject]@{ ID = $scenario.ID; Probability = $scenario.Probability }
        continue
    }
    $market = [decimal]0
    foreach ($category in $scenario.Market) { $market += [decimal]$category }
    $share = ([decimal]$scenario.P10[0] + [decimal]$scenario.P10[2]) / $market
    [pscustomobject]@{ ID = $scenario.ID; Probability = $scenario.Probability
        RevenueP5 = Get-Revenue $scenario.P5; RevenueP10 = Get-Revenue $scenario.P10
        SportsMarketP10 = $market; DkngSportsStakeShareP10 = $share }
}
if ($probabilityTotal -ne [decimal]1) { throw 'Scenario probabilities must sum to one.' }
'Probability total = {0:F2}' -f $probabilityTotal
