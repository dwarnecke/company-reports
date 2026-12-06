# USD billions and billions of shares. MarketScreener quarterly projected
# income statement, retrieved December 1, 2026. FY29 Q2 is missing.
$ErrorActionPreference = 'Stop'
$quarter = @{
    FY27Q2 = [decimal[]]@('3.546','0.2470')
    FY27Q3 = [decimal[]]@('3.619','0.2244')
    FY27Q4 = [decimal[]]@('3.957','0.3483')
    FY28Q1 = [decimal[]]@('3.930','0.4283')
    FY28Q2 = [decimal[]]@('4.054','0.4680')
    FY28Q3 = [decimal[]]@('4.133','0.4347')
    FY28Q4 = [decimal[]]@('4.527','0.5838')
    FY29Q1 = [decimal[]]@('4.478','0.5485')
}
$model = @(& (Join-Path $PSScriptRoot '06-compare-refute-input.ps1'))
$shares = $model[0].ShareCount
$oneThird = [decimal]1/3
$twoThirds = [decimal]2/3
$stub = [decimal[]]::new(2)

if ([decimal]121 / [decimal]'1.10' / [decimal]'1.10' -ne 100) {
    throw 'Discount arithmetic check failed'
}
for ($metric=0; $metric -lt 2; $metric++) {
    $stub[$metric] = $quarter.FY29Q1[$metric]*$quarter.FY28Q2[$metric]/$quarter.FY28Q1[$metric]
}
$quarter.FY29Q2 = $stub
"FY29Q2 imputed: revenue={0:F9} NI={1:F9}; P2 stub contribution={2:F9}, {3:F9}" -f
    $stub[0],$stub[1],($stub[0]*$oneThird),($stub[1]*$oneThird)

function Write-Series($label,[decimal]$sales,[decimal]$income) {
    '{0,-31} sales={1:F9} net-income={2:F9} EPS={3:F9}' -f $label,$sales,$income,($income/$shares)
}

for ($i=0; $i -lt 2; $i++) {
    $fiscal = 27+$i
    $nextFiscal = $fiscal+1
    $rebased = [decimal[]]::new(2)
    for ($metric=0; $metric -lt 2; $metric++) {
        $rebased[$metric] = $twoThirds*$quarter["FY$($fiscal)Q2"][$metric] +
            $quarter["FY$($fiscal)Q3"][$metric] + $quarter["FY$($fiscal)Q4"][$metric] +
            $quarter["FY$($nextFiscal)Q1"][$metric] + $oneThird*$quarter["FY$($nextFiscal)Q2"][$metric]
    }
    $expectedSales = [decimal]0
    $expectedIncome = [decimal]0
    foreach ($case in $model | Where-Object Id -ne 'E') {
        $row = $case.DCF.Annual[$i]
        $expectedSales += $case.Probability*$row.Revenue
        $expectedIncome += $case.Probability*$row.NI
    }
    $mode = ($model | Sort-Object Probability -Descending | Select-Object -First 1).DCF.Annual[$i]
    $gap = $rebased[1]-$mode.NI
    $scale = ($rebased[0]-$mode.Revenue)*$mode.NI/$mode.Revenue
    Write-Series "P$($i+1) consensus (rebased)" $rebased[0] $rebased[1]
    Write-Series "P$($i+1) Refute weighted" $expectedSales $expectedIncome
    Write-Series "P$($i+1) A Suite consolidation" $mode.Revenue $mode.NI
    'P{0} gap={1:F9} scale={2:F9} basis+margin={3:F9} A net margin={4:P6}' -f
        ($i+1),$gap,$scale,($gap-$scale),($mode.NI/$mode.Revenue)
}
