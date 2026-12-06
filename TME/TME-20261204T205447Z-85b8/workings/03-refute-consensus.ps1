[CmdletBinding()]
param([switch]$Save)
$ErrorActionPreference = 'Stop'

# MarketScreener NYSE TME projected annual statements and per-share ratios, Dec 1 snapshot.
$Sales = @{2026=[decimal]35190; 2027=[decimal]37849; 2028=[decimal]40325}
$Income = @{2026=[decimal]8972; 2027=[decimal]9423; 2028=[decimal]10417}
$QuotedEps = @{2026=[decimal]5.666; 2027=[decimal]5.974; 2028=[decimal]6.684}
$InterestCost = @{2026=[decimal]193.2; 2027=[decimal]122.5; 2028=[decimal]124}
$UobInterest = @{2026=[decimal]719.4; 2027=[decimal]724.4; 2028=[decimal]831.8}
$UobOtherIncome = @{2026=[decimal]613.4; 2027=[decimal]613.4; 2028=[decimal]613.4}
$UobTax = @{2026=[decimal]0.19; 2027=[decimal]0.19; 2028=[decimal]0.18}

# TME Q3 2026 6-K, nine-month income statement. RMB millions.
[decimal]$ReportedSales = 25769
[decimal]$ReportedIncome = 6716
[decimal]$ReportedInterestCosts = 148
[decimal]$Fx = 6.6710
[decimal]$FinalShares = 1553.672717
[decimal]$Q4Fraction = [decimal]27 / 92
[decimal]$FY27Fraction = [decimal]338 / 365
[decimal]$FY28Fraction = [decimal]339 / 366
$KnownCases = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$Forecast = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')

function Spread-Annual($Values, [decimal]$FiledYtd, [int]$Period) {
    if ($Period -eq 1) { return ($Values[2026] - $FiledYtd) * $Q4Fraction + $Values[2027] * $FY27Fraction }
    $Values[2027] * (1 - $FY27Fraction) + $Values[2028] * $FY28Fraction
}

function Consensus-Row([int]$Period, [string]$Series, [decimal]$Revenue, [decimal]$NetIncome) {
    [pscustomobject]@{Period=$Period; Series=$Series; Revenue=$Revenue; NetIncome=$NetIncome; EPS=$NetIncome/$FinalShares}
}

$result = @()
$gaps = @()
foreach ($period in 1,2) {
    $market = Consensus-Row $period 'MarketScreener consensus' ((Spread-Annual $Sales $ReportedSales $period)/$Fx) ((Spread-Annual $Income $ReportedIncome $period)/$Fx)
    [decimal]$mass = 0
    [decimal]$rev = 0
    [decimal]$ni = 0
    foreach ($row in $Forecast | Where-Object { [int]$_.P -eq $period }) {
        [decimal]$weight = ($KnownCases | Where-Object { $_.ID -eq $row.ID }).Probability
        $mass += $weight
        $rev += $weight * [decimal]$row.Revenue
        $ni += $weight * [decimal]$row.CommonNI
    }
    if ($mass -ne [decimal]0.95) { throw 'Unexpected going-concern probability' }
    $a = $Forecast | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $period }
    $baseCase = Consensus-Row $period 'A Subscription Maturation' $a.Revenue $a.CommonNI
    $result += $market
    $result += Consensus-Row $period 'Probability-weighted model, conditional on A-C' ($rev/$mass) ($ni/$mass)
    $result += $baseCase
    [decimal]$scale = ($market.Revenue - $baseCase.Revenue) * $baseCase.NetIncome / $baseCase.Revenue
    [decimal]$gap = $market.NetIncome - $baseCase.NetIncome
    $gaps += [pscustomobject]@{Period=$period; NetIncomeGap=$gap; Basis='Not computable'; Scale=$scale; Margin='Not computable'; BasisAndMargin=$gap-$scale}
    'P{0}: consensus mapped interest expense {1:F3}; model A interest expense {2:F3}' -f $period,((Spread-Annual $InterestCost $ReportedInterestCosts $period)/$Fx),[decimal]$a.Interest
}

foreach ($year in 2026,2027,2028) {
    'FY{0}: consensus revenue RMB{1:N0}m; common net RMB{2:N0}m; EPS RMB{3:F3}; implied ADSs {4:F3}m; common EPS rebased to run USD{5:F4}' -f $year,$Sales[$year],$Income[$year],$QuotedEps[$year],($Income[$year]/$QuotedEps[$year]),($Income[$year]/$Fx/$FinalShares)
}
$result | Format-Table Period,Series,@{Label='Revenue';Expression={'{0:F3}' -f $_.Revenue}},@{Label='Common net';Expression={'{0:F3}' -f $_.NetIncome}},@{Label='EPS';Expression={'{0:F4}' -f $_.EPS}} -AutoSize
$gaps | Format-Table Period,@{Label='Net income gap';Expression={'{0:F3}' -f $_.NetIncomeGap}},Basis,@{Label='Scale';Expression={'{0:F3}' -f $_.Scale}},Margin,@{Label='Basis + margin';Expression={'{0:F3}' -f $_.BasisAndMargin}} -AutoSize
'UOB standalone net interest after estimated tax, FY27 and FY28 USDm: {0:F2}, {1:F2}; nonoperating income after estimated tax: {2:F2}, {3:F2}' -f ($UobInterest[2027]*(1-$UobTax[2027])/$Fx),($UobInterest[2028]*(1-$UobTax[2028])/$Fx),($UobOtherIncome[2027]*(1-$UobTax[2027])/$Fx),($UobOtherIncome[2028]*(1-$UobTax[2028])/$Fx)

if ($Save) {
    $result | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
}
