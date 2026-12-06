$ErrorActionPreference = 'Stop'

# Outside forecast inputs from MarketScreener's Nasdaq financial estimates page.
# All money figures are in USD millions, apart from EPS.
$fiscalSales = 41802d,53775d,66576d
$fiscalIncome = 1861d,2634d,3668d
$fiscalEPS = 36.59d,51.89d,72.71d
$decQuarterSales = 11964d,15667d
$decQuarterIncome = 504.6d,881d
$q2027Sales = 11567d,13016d,13689d,15667d
$q2027Income = 481.4d,608.6d,666.4d,881d
$decShare = 1d/3d
$statedFundingRate = .085d
$statedFundingCash = -6000d
$statedFundingShares = 51d
$statedSlateRate = .095d
$statedSlateBase = 28893d
$statedSlateShares = 50.696802d
$slateCashEarningsMargin = .183d
$slateEquipment = .10d
$slateWorkingCapital = -.13d
$slateStableGrowth = .025d
$slateYearsOneToFive = .15d
$slateCash = 7400d-13200d
$statedMorganRate = .135d
$statedMorganGrowth = .065d
$statedMorganMargin = .125d
$morningstarFade = 10,15
$grahamMultiple = 22.5d

# Reuse the verified operating drivers and bridge from stage 04.
$null = . (Join-Path $PSScriptRoot '04-refute-rebuild.ps1')
Confirm-Amount (121d/1.1d/1.1d) 100d 'Known discount calculation'
$compareBase = @{}
$baseWeighted = 0d
foreach ($key in 'A','B','C','D') {
    $compareBase[$key] = Value-Independent $forecast[$key] $discount $leverage $false
    $baseWeighted += $weights[$key]*$compareBase[$key].Value
}
Confirm-Amount ([decimal]::Round($baseWeighted,2)) 2057.81d 'Refute weighted value'
'Conventional FY2025 and TTM CFO less capex: {0} / {1}; issuer adjusted TTM FCF: {2}' -f (12116d-1343d),($ttm.CashFlow-$ttm.Capex),$reportedAdjustedFCF

$q428Revenue = $fiscalSales[2] * $decQuarterSales[1] / $fiscalSales[1]
$q428Income = $fiscalIncome[2] * $decQuarterIncome[1] / $fiscalIncome[1]
$qRevenue = $decQuarterSales + @($q428Revenue)
$qIncome = $decQuarterIncome + @($q428Income)
'Implied Q4 2028 revenue {0:F4}, NI {1:F4}' -f $q428Revenue,$q428Income
'Quarter sum minus FY2027, revenue {0:F4}, NI {1:F4}' -f ((Sum-Decimal $q2027Sales)-$fiscalSales[1]),((Sum-Decimal $q2027Income)-$fiscalIncome[1])
$epsOnlyFY = @(foreach ($k in 0..2) { $fiscalEPS[$k]*$shares })
'Annual NI minus EPS times common denominator: {0:F4} / {1:F4} / {2:F4}' -f ($fiscalIncome[0]-$epsOnlyFY[0]),($fiscalIncome[1]-$epsOnlyFY[1]),($fiscalIncome[2]-$epsOnlyFY[2])
foreach ($n in 1..2) {
    $consRevenue = $fiscalSales[$n]+($qRevenue[$n-1]-$qRevenue[$n])*$decShare
    $consIncome = $fiscalIncome[$n]+($qIncome[$n-1]-$qIncome[$n])*$decShare
    $weightedRevenue=0d
    $weightedIncome=0d
    foreach ($key in 'A','B','C','D') {
        $line = $compareBase[$key].Annual[$n-1]
        $weightedRevenue += $weights[$key]*$line.Revenue
        $weightedIncome += $weights[$key]*$line.Income
    }
    $a = $compareBase.A.Annual[$n-1]
    $scale = ($consRevenue-$a.Revenue)*$a.Income/$a.Revenue
    $gap = $consIncome-$a.Income
    'P{0} consensus: rev {1:F4}, NI {2:F4}, EPS {3:F4}' -f $n,$consRevenue,$consIncome,($consIncome/$shares)
    'P{0} weighted: rev {1:F4}, NI {2:F4}, EPS {3:F4}' -f $n,$weightedRevenue,$weightedIncome,($weightedIncome/$shares)
    'P{0} A: rev {1:F4}, NI {2:F4}, EPS {3:F4}, NI margin {4:P4}' -f $n,$a.Revenue,$a.Income,($a.Income/$shares),($a.Income/$a.Revenue)
    'P{0} gap consensus minus A {1:F4}; scale {2:F4}; margin plus basis {3:F4}; revenue gap {4:F4}' -f $n,$gap,$scale,($gap-$scale),($consRevenue-$a.Revenue)
}

function Get-ConventionValue {
    param(
        [decimal]$Rate = $discount,
        [decimal]$ShareCount = $shares,
        [decimal]$CashAdjustment = $excess,
        [Nullable[decimal]]$TerminalGrowth,
        [Nullable[decimal]]$TerminalMargin,
        [int]$FadeYears = 0,
        [decimal[]]$RevenuePath,
        [Nullable[decimal]]$SalesBase,
        [switch]$Unlevered,
        [switch]$ZeroReturnSpread,
        [Nullable[decimal]]$CashEarningsMargin,
        [Nullable[decimal]]$CapitalPerRevenue
    )
    $weighted = 0d
    foreach ($key in 'A','B','C','D') {
        $case = $forecast[$key]
        $caseOutput = if ($null -eq $RevenuePath) { $compareBase[$key] } else {
            Value-Independent $case $discount $leverage $false $RevenuePath $SalesBase
        }
        $last = $caseOutput.Annual[9]
        $pace = if ($null -eq $TerminalGrowth) { $case.TerminalGrowth } else { $TerminalGrowth }
        $margin = if ($null -eq $TerminalMargin) { $last.Margin } else { $TerminalMargin }
        $marginal = if ($null -eq $case.MarginalReturn -or $ZeroReturnSpread) { $Rate } else { $case.MarginalReturn }
        $taxRate = $case.Tax[3]
        $coupon = $case.Coupon[3]
        $finance = if ($Unlevered) { 0d } else { $leverage }
        $openingNetAssets = if ($Unlevered) { $CashAdjustment-$corporateDebt-$pastDebt } else { $CashAdjustment }
        $factor = 1d
        $value = $openingNetAssets
        $previousRevenue = if ($null -eq $SalesBase) { $nov.Sales } else { $SalesBase }
        foreach ($row in $caseOutput.Annual) {
            $factor /= 1d+$Rate
            if ($Unlevered) {
                $promotion = if ($row.Period -le 3) {$taxBenefitYear} elseif ($row.Period -eq 4) {$taxBenefitYear/12d} else {0d}
                $netInvestment = $row.Capex-$row.DandA+$row.WC+$row.Other
                if ($null -ne $CapitalPerRevenue) { $netInvestment=($row.Revenue-$previousRevenue)*$CapitalPerRevenue }
                $cashBeforeInvestment = if ($null -eq $CashEarningsMargin) {
                    $row.EBIT*(1d-(Rate-At $case.Tax $row.Period 0))+$promotion
                } else { $row.Revenue*$CashEarningsMargin }
                $cash = $cashBeforeInvestment-$netInvestment
            } else { $cash = $row.Owner }
            $value += $cash*$factor
            $previousRevenue = $row.Revenue
        }
        $sales = $last.Revenue
        for ($year=1; $year -le $FadeYears+1; $year++) {
            $sales *= 1d+$pace
            $ebit = $sales*$margin
            $nopat = $ebit*(1d-$taxRate)
            if ($null -ne $CashEarningsMargin) { $nopat = $sales*$CashEarningsMargin }
            $net = if ($Unlevered) { $nopat } else {
                $pretax = $ebit-$last.Debt*$coupon-$sales*$fxAnchors[3]
                $pretax-[math]::Max(0d,$pretax*$taxRate)
            }
            $return = if ($FadeYears -gt 0) {
                $marginal+($Rate-$marginal)*[decimal][math]::Min(($year-1),$FadeYears)/$FadeYears
            } else { $marginal }
            $invest = $pace/$return*$nopat
            $cash = $net-$invest*(1d-$finance)
            if ($year -le $FadeYears) {
                $factor /= 1d+$Rate
                $value += $cash*$factor
            } else {
                $value += $cash/($Rate-$pace)*$factor
            }
        }
        $weighted += [math]::Max(0d,$value/$ShareCount)*$weights[$key]
    }
    $weighted
}
function Write-Bridge([string]$Label,[decimal]$Value,[decimal]$Previous) {
    '{0}: weighted {1:F4}; effect {2:+0.00;-0.00;0.00}' -f $Label,$Value,($Value-$Previous)
}
function Get-DecimalSquareRoot([decimal]$Number) {
    $root=$Number
    for ($i=0; $i -lt 25; $i++) { $root=($root+$Number/$root)/2d }
    $root
}
Confirm-Amount (Get-ConventionValue) $baseWeighted 'Unchanged bridge'
Confirm-Amount (Get-DecimalSquareRoot 121d) 11d 'Known square-root calculation'

$v1 = Get-ConventionValue -Unlevered
$v2 = Get-ConventionValue -Unlevered -FadeYears $morningstarFade[0]
$v3 = Get-ConventionValue -Unlevered -FadeYears $morningstarFade[1]
Write-Bridge 'Morningstar firm cash basis, net financing debt' $v1 $baseWeighted
Write-Bridge 'Morningstar illustrative 10-year R fade' $v2 $v1
Write-Bridge 'Morningstar 15-year R fade' $v3 $v2

$v1 = Get-ConventionValue -Rate $statedMorganRate
$v2 = Get-ConventionValue -Rate $statedMorganRate -TerminalGrowth $statedMorganGrowth
$v3 = Get-ConventionValue -Rate $statedMorganRate -TerminalGrowth $statedMorganGrowth -TerminalMargin $statedMorganMargin
Write-Bridge 'Morgan rate only' $v1 $baseWeighted
Write-Bridge 'Morgan terminal growth' $v2 $v1
Write-Bridge 'Morgan terminal operating margin' $v3 $v2

$slateRevenuePath = [decimal[]]@(foreach ($n in 1..10) {
    $slateYearsOneToFive-([decimal][math]::Max(0,($n-5))/5d)*($slateYearsOneToFive-$slateStableGrowth)
})
function Trace-Bridge([string]$Publisher,[object[]]$Steps) {
    $inputs=@{}
    $previous=$baseWeighted
    foreach ($step in $Steps) {
        $inputs[$step[0]]=$step[1]
        $current=Get-ConventionValue @inputs
        Write-Bridge "$Publisher $($step[2])" $current $previous
        $previous=$current
    }
}

$slateSteps = @(
    ('Unlevered',$true,'firm cash basis, net financing debt'),
    ('Rate',$statedSlateRate,'rate'),
    ('RevenuePath',$slateRevenuePath,'growth trajectory, linear fade proxy'),
    ('SalesBase',$statedSlateBase,'FY2025 base'),
    ('TerminalGrowth',$slateStableGrowth,'terminal growth'),
    ('ZeroReturnSpread',$true,'terminal R equals rate'),
    ('CashAdjustment',($slateCash+$corporateDebt+$pastDebt),'balance sheet claim convention'),
    ('ShareCount',$statedSlateShares,'cover-page shares'),
    ('CashEarningsMargin',$slateCashEarningsMargin,'historical cash earnings margin'),
    ('CapitalPerRevenue',($slateEquipment+$slateWorkingCapital),'growth capital convention')
)
Trace-Bridge 'Slate' $slateSteps
$graham = Get-DecimalSquareRoot ($grahamMultiple*($ttm.NI/$statedSlateShares)*($bookEquity/$statedSlateShares))
Write-Bridge 'Slate Graham whole-method calculation' $graham $baseWeighted

$fundingSteps = @(
    ('Unlevered',$true,'firm cash basis, net financing debt'),
    ('Rate',$statedFundingRate,'rate'),
    ('TerminalGrowth',$slateStableGrowth,'terminal growth'),
    ('CashAdjustment',($statedFundingCash+$corporateDebt+$pastDebt),'balance sheet claim convention'),
    ('ShareCount',$statedFundingShares,'rounded shares')
)
Trace-Bridge 'Fundamentalytics' $fundingSteps
