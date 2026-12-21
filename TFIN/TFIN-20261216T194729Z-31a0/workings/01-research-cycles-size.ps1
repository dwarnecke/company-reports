# Historical source inputs are USD millions. 2019 through 2022 come from
# Triumph 2020 and 2022 Forms 10-K. 2023 through LTM come from 01-research-financials.ps1.
$history = @(
    @{Year='2019'; NetInterest=255.903; Noninterest=31.569; Pretax=75.446; Net=58.544; Depreciation=8.135; IntangibleAmortization=9.131; PPENet=21.338; OtherAssets=-14.991; OtherLiabilities=3.790; SBC=3.654; Acquisitions=0; LoanChange=-506.816},
    @{Year='2020'; NetInterest=284.728; Noninterest=60.385; Pretax=84.710; Net=64.024; Depreciation=10.720; IntangibleAmortization=8.330; PPENet=17.574; OtherAssets=12.215; OtherLiabilities=10.003; SBC=4.618; Acquisitions=108.375; LoanChange=-632.517},
    @{Year='2021'; NetInterest=369.130; Noninterest=54.501; Pretax=144.954; Net=112.974; Depreciation=12.037; IntangibleAmortization=10.876; PPENet=14.362; OtherAssets=-8.684; OtherLiabilities=12.080; SBC=20.315; Acquisitions=96.926; LoanChange=153.946},
    @{Year='2022'; NetInterest=400.492; Noninterest=84.068; Pretax=137.004; Net=102.311; Depreciation=13.302; IntangibleAmortization=11.922; PPENet=10.912; OtherAssets=-35.176; OtherLiabilities=-6.252; SBC=21.176; Acquisitions=0; LoanChange=581.599}
)
# Census quarterly revenue, billions, seasonally adjusted (REV484TMSA, September vintage).
$cycleQuarterRevenue = @(@(83.276,70.631),@(115.414,99.501))
$cycleAnnualRevenue = @(@(320.817,318.602),@(445.509,406.237))
$pretaxByCycle = @(@(75.446,84.710),@(137.004,52.815,20.468,32.991))
$salesByCycle = @(@(287.472,345.113),@(484.560,418.252,415.870,439.000))
# Shareholder letter Q3 2026, Q4 2025 through Q3 2026, USD billions.
$processedVolumes = @(10.995478,11.014040,13.492237,15.132596)
$marketNow = [decimal]145
$marketPeriod10 = [decimal]210
$ltmRevenue = [decimal]'471.798'
$scenarios = @(
    @{ID='A'; Probability=.25; Period5=665; Period10=1040; P10PaymentShare=.55},
    @{ID='B'; Probability=.55; Period5=610; Period10=835; P10PaymentShare=.43},
    @{ID='C'; Probability=.15; Period5=490; Period10=555; P10PaymentShare=.25},
    @{ID='D'; Probability=.05}
)

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $low = [decimal]0
    $high = [decimal]2
    for ($step = 0; $step -lt 48; $step++) {
        $factor = ($low + $high) / [decimal]2
        $result = $Start
        for ($year = 0; $year -lt $Years; $year++) { $result *= $factor }
        if ($result -lt $End) { $low = $factor } else { $high = $factor }
    }
    ($factor - [decimal]1) * [decimal]100
}
if ([decimal]::Round((Get-AnnualGrowth 100 121 2),8) -ne [decimal]10) {
    throw 'Arithmetic check failed.'
}

$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year; Revenue = [decimal]$_.NetInterest + [decimal]$_.Noninterest
        Pretax = $_.Pretax; NetIncome = $_.Net
        DA = [decimal]$_.Depreciation + [decimal]$_.IntangibleAmortization
        PPENet = $_.PPENet; WorkingCapital = -([decimal]$_.OtherAssets + [decimal]$_.OtherLiabilities)
        SBC = $_.SBC; Acquisitions = $_.Acquisitions; NetLoanChangeOutflow = -[decimal]$_.LoanChange
    }
} | Format-Table -AutoSize

for ($cycle = 0; $cycle -lt $cycleQuarterRevenue.Count; $cycle++) {
    $quarterPeak, $quarterTrough = $cycleQuarterRevenue[$cycle]
    $annualPeak, $annualTrough = $cycleAnnualRevenue[$cycle]
    $margins = for ($year=0; $year -lt $pretaxByCycle[$cycle].Count; $year++) {
        [decimal]100 * [decimal]$pretaxByCycle[$cycle][$year] / [decimal]$salesByCycle[$cycle][$year]
    }
    [decimal]$sum = 0
    foreach ($margin in $margins) { $sum += $margin }
    'Cycle {0} quarterly revenue change {1:F2}%, annual revenue change {2:F2}%, yearly margins {3}%, mean margin {4:F2}%' -f ($cycle+1), (100 * ([decimal]$quarterTrough / [decimal]$quarterPeak - 1)), (100 * ([decimal]$annualTrough / [decimal]$annualPeak - 1)), (($margins | ForEach-Object {'{0:F2}' -f $_}) -join ', '), ($sum / [decimal]$margins.Count)
}
[decimal]$paymentVolume = 0
foreach ($volume in $processedVolumes) { $paymentVolume += [decimal]$volume }
'LTM payment volume ${0:F3}bn, share {1:F1}%, market growth {2:F1}%' -f $paymentVolume, (100 * $paymentVolume / $marketNow), (Get-AnnualGrowth $marketNow $marketPeriod10 10)
'FY2019 to FY2025 growth: {0:F2}%. FY2023 to FY2025: {1:F2}%. FY2022 to FY2025: {2:F2}%. LTM $471.798m vs FY2025 $439.000m: {3:F2}%.' -f (Get-AnnualGrowth 287.472 439 6), (Get-AnnualGrowth 418.252 439 2), (Get-AnnualGrowth 484.560 439 3), (Get-AnnualGrowth 439 $ltmRevenue 1)
[decimal]$probabilitySum = 0
foreach ($scenario in $scenarios) {
    $probabilitySum += [decimal]$scenario.Probability
    if ($null -eq $scenario.Period5) { continue }
    'ID {0}: P5 ${1}m ({2:F2}% CAGR), P10 ${3}m ({4:F2}% CAGR), P5 to P10 growth {5:F2}%, P10 payment routing ${6:F1}bn' -f $scenario.ID, $scenario.Period5, (Get-AnnualGrowth $ltmRevenue $scenario.Period5 5), $scenario.Period10, (Get-AnnualGrowth $ltmRevenue $scenario.Period10 10), (Get-AnnualGrowth $scenario.Period5 $scenario.Period10 5), ($marketPeriod10 * [decimal]$scenario.P10PaymentShare)
}
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to one.' }
