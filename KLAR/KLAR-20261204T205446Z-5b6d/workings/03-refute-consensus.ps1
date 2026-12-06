$ErrorActionPreference = 'Stop'

# MarketScreener Projected Income Statement/Forecast Financial Ratios, retrieved 2026-12-04.
$sales = @{2026=[decimal]4165; 2027=[decimal]4770; 2028=[decimal]5499}
$net = @{2026=[decimal](-25.76); 2027=[decimal]187.2; 2028=[decimal]364}
$fourthQuarterSales = @{2026=[decimal]1096; 2027=[decimal]1337; 2028=([decimal]5499-1240-1303-1316)}
# The FY26 nine-month attributable loss is a reported figure on the annual common basis.
$nineMonthCommon = [decimal](-72)
$commonFourthQuarterShare = [decimal]0.29
$outsideExitIncome = [decimal]296
$outsideExitMultiple = [decimal]20
$alignedDiscountRate = [decimal]0.097
$alignedPeriods = 2
$stub = [decimal]27 / 92
$shares = [decimal]384.045881
$weights = @{ K1=[decimal]0.50; K2=[decimal]0.25; K3=[decimal]0.20 }
$survivingProbability = [decimal]0.95

if (([decimal]100 + ([decimal]100 - [decimal]50) * ([decimal]1/2)) -ne [decimal]125) {
    throw 'Known calendarization check failed.'
}

function Write-Series([int]$period, [string]$name, [decimal]$revenue, [decimal]$income) {
    [pscustomobject]@{Period=$period; Series=$name; Revenue=$revenue; NetIncome=$income; EPS=$income/$shares}
}

$allCases = @{}
foreach ($id in @('K1','K2','K3')) {
    $allCases[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv"))
}

$outside = @(
    (Write-Series 1 'MarketScreener rebased' ($sales[2027] + ($fourthQuarterSales[2026] - $fourthQuarterSales[2027]) * $stub) `
        ($net[2027] + ($net[2026] - $nineMonthCommon - $net[2027] * $commonFourthQuarterShare) * $stub))
    (Write-Series 2 'MarketScreener rebased' ($sales[2028] + ($fourthQuarterSales[2027] - $fourthQuarterSales[2028]) * $stub) `
        ($net[2028] + ($net[2027] - $net[2028]) * $commonFourthQuarterShare * $stub))
)

$bridge = foreach ($index in 0..1) {
    $period = $index + 1
    $expectedRevenue = [decimal]0
    $expectedIncome = [decimal]0
    foreach ($id in @('K1','K2','K3')) {
        $expectedRevenue += [decimal]$allCases[$id][$index].Revenue * $weights[$id]
        $expectedIncome += [decimal]$allCases[$id][$index].NetIncome * $weights[$id]
    }
    $outside[$index]
    Write-Series $period 'Model weighted continuing contribution' $expectedRevenue $expectedIncome
    Write-Series $period 'Model weighted conditional on continuation' ($expectedRevenue/$survivingProbability) ($expectedIncome/$survivingProbability)
    Write-Series $period 'Most likely K1' ([decimal]$allCases.K1[$index].Revenue) ([decimal]$allCases.K1[$index].NetIncome)
}
$gaps = foreach ($index in 0..1) {
    $k1 = $allCases.K1[$index]
    $consensus = $outside[$index]
    $difference = $consensus.NetIncome - [decimal]$k1.NetIncome
    $scale = ($consensus.Revenue - [decimal]$k1.Revenue) * [decimal]$k1.NetIncome / [decimal]$k1.Revenue
    [pscustomobject]@{Period=$index+1; NetIncomeGap=$difference; Scale=$scale; CombinedUnallocatedBasisAndMargin=$difference-$scale}
}
$bridge | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
$bridge | Format-Table
$gaps | Format-Table

$exitPresent = $outsideExitIncome * $outsideExitMultiple
for ($period = 1; $period -le $alignedPeriods; $period++) { $exitPresent /= 1 + $alignedDiscountRate }
"FactorsToday two-period exit with run rate and shares $($exitPresent / $shares)"
