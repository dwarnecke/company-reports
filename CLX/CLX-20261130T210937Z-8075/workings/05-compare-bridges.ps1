$ErrorActionPreference = 'Stop'

# Method diagnostics only. No changes to prior-stage outcome schedules or probabilities.
[decimal]$mchWacc = .075
[int]$mchYears = 5
[decimal]$mchMultiple = 14
[decimal]$mchGordonGrowth = .025
[decimal]$mchJuneNetDebt = 4925
[decimal]$financeChartsRate = .07
[decimal]$financeChartsMultiple = 15.50
[decimal]$financeChartsGrowth = .03
[decimal]$financeChartsCashPerShare = 4.75
[int]$morningstarIllustrationLastFadeYear = 20
[decimal]$noncontrollingValue = 160

$null = . (Join-Path $PSScriptRoot '04-refute-independent.ps1')

function Get-DiscountFactor([decimal]$Discount, [int]$Years) {
    [decimal]$factor = 1
    for ($year = 1; $year -le $Years; $year++) { $factor /= 1+$Discount }
    $factor
}

Assert-Close ((Get-DiscountFactor .1 2)*121-100) 'two-year discount example'

function Get-UnleveredValue($Case, [decimal]$Discount, [int]$Years, [decimal]$ExitMultiple,
    [decimal]$Growth, [decimal]$Debt, [int]$LastFadeYear = 0) {
    [decimal]$pv = 0
    [decimal]$runCash = 0
    for ($i = 0; $i -lt $Years; $i++) {
        $row = $Case.Schedule[$i]
        $runCash = $row.FCFE-$row.NetBorrow+$row.Interest*(1-$tax)+$row.NCI
        [decimal]$expected = $row.NI+$row.Interest*(1-$tax)+$row.NCI+$row.DA-$row.Capex-$row.WC-$row.Other
        Assert-Close ($runCash-$expected) 'firm cash flow bridge'
        $pv += $runCash*(Get-DiscountFactor $Discount ($i+1))
    }

    [decimal]$endNopat = $Case.Schedule[$Years-1].EBIT*(1-$tax)
    [decimal]$incrementalReturn = $Case.R
    if ($LastFadeYear -gt $Years) {
        for ($year = $Years+1; $year -le $LastFadeYear; $year++) {
            $endNopat *= 1+$Growth
            [decimal]$fadePortion = [decimal]($year-$Years)/($LastFadeYear-$Years)
            [decimal]$fadeReturn = $Case.R+($Discount-$Case.R)*$fadePortion
            $pv += $endNopat*(1-$Growth/$fadeReturn)*(Get-DiscountFactor $Discount $year)
        }
        $Years = $LastFadeYear
        $incrementalReturn = $Discount
    }

    [decimal]$terminal = $endNopat*(1+$Growth)*(1-$Growth/$incrementalReturn)/($Discount-$Growth)
    if ($ExitMultiple -gt 0) { $terminal = $runCash*$ExitMultiple }
    [decimal]$unfloored = ($pv+$terminal*(Get-DiscountFactor $Discount $Years)+$excess-$Debt-$noncontrollingValue)/$shareCount
    [math]::Max([decimal]0,$unfloored)
}

function Get-OwnerValue($Case, [decimal]$Discount, [decimal]$ExitMultiple,
    [switch]$ConstantGrowth, [switch]$VendorOpeningCash) {
    [decimal]$pv = 0
    [decimal]$runCash = $Case.Schedule[0].FCFE/$shareCount
    if ($VendorOpeningCash) { $runCash = $financeChartsCashPerShare*(1+$financeChartsGrowth) }
    for ($i = 0; $i -lt 10; $i++) {
        if (-not $ConstantGrowth) { $runCash = $Case.Schedule[$i].FCFE/$shareCount }
        if ($ConstantGrowth -and $i -gt 0) { $runCash *= 1+$financeChartsGrowth }
        $pv += $runCash*(Get-DiscountFactor $Discount ($i+1))
    }
    [decimal]$terminal = ($Case.Cash11/$shareCount)/($Discount-$Case.G)
    if ($ExitMultiple -gt 0) { $terminal = $runCash*$ExitMultiple }
    [math]::Max([decimal]0,($pv+$terminal*(Get-DiscountFactor $Discount 10)+$excess/$shareCount))
}

$totals = [ordered]@{}
$baseCases = @{}
$j = 0
foreach ($id in $inputs.Keys) {
    $case = Audit-PresentValue $inputs[$id] $rate
    $baseCases[$id] = $case
    Assert-Close ((Get-OwnerValue $case $rate 0)-$case.Floor) "$id baseline bridge check"
    $steps = [ordered]@{
        Base = $case.Floor
        FirmBasis = Get-UnleveredValue $case $rate 10 0 $case.G $openingDebt
        MorningstarIllustrativeFade = Get-UnleveredValue $case $rate 10 0 $case.G $openingDebt $morningstarIllustrationLastFadeYear
        MchRate = Get-UnleveredValue $case $mchWacc 10 0 $case.G $openingDebt
        MchFiveYears = Get-UnleveredValue $case $mchWacc $mchYears 0 $case.G $openingDebt
        MchMultiple = Get-UnleveredValue $case $mchWacc $mchYears $mchMultiple $case.G $openingDebt
        MchJuneDebt = Get-UnleveredValue $case $mchWacc $mchYears $mchMultiple $case.G $mchJuneNetDebt
        MchGordonGrowth = Get-UnleveredValue $case $mchWacc $mchYears 0 $mchGordonGrowth $openingDebt
        MchGordonJuneDebt = Get-UnleveredValue $case $mchWacc $mchYears 0 $mchGordonGrowth $mchJuneNetDebt
        FinanceChartsRate = Get-OwnerValue $case $financeChartsRate 0
        FinanceChartsMultiple = Get-OwnerValue $case $financeChartsRate $financeChartsMultiple
        FinanceChartsGrowth = Get-OwnerValue $case $financeChartsRate $financeChartsMultiple -ConstantGrowth
        FinanceChartsCash = Get-OwnerValue $case $financeChartsRate $financeChartsMultiple -ConstantGrowth -VendorOpeningCash
    }
    foreach ($step in $steps.Keys) {
        if (-not $totals.Contains($step)) { $totals[$step] = [decimal]0 }
        $totals[$step] += $steps[$step]*$weights[$j]
    }
    $j++
}

# The vendor formula has a single path, with no separate distressed common recovery.
$totals['FinanceChartsSinglePath'] = $totals.FinanceChartsCash/(1-$weights[3])
Assert-Close ($totals.Base-[decimal]77.2523669909463) 'weighted base valuation check'
$preceding = @{
    FirmBasis='Base'; MorningstarIllustrativeFade='FirmBasis'
    MchRate='FirmBasis'; MchFiveYears='MchRate'; MchMultiple='MchFiveYears'; MchJuneDebt='MchMultiple'
    MchGordonGrowth='MchFiveYears'; MchGordonJuneDebt='MchGordonGrowth'
    FinanceChartsRate='Base'; FinanceChartsMultiple='FinanceChartsRate'; FinanceChartsGrowth='FinanceChartsMultiple'
    FinanceChartsCash='FinanceChartsGrowth'; FinanceChartsSinglePath='FinanceChartsCash'
}
'Step | Weighted value | Incremental per-share effect'
foreach ($step in $totals.Keys) {
    [decimal]$change = 0
    if ($preceding.ContainsKey($step)) { $change = $totals[$step]-$totals[$preceding[$step]] }
    '{0} | {1:F4} | {2:+0.0000;-0.0000;0.0000}' -f $step,$totals[$step],$change
}
