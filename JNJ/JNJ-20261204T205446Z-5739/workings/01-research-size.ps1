# USD billions. Historical inputs: JNJ FY2025 Note 17 and Q3 2026 Note 9/MD&A.
# Period-end revenue inputs are conditional judgments in nominal USD billions.
# Market projection: IQVIA Global Medicine Use Trends 2026, exhibits 4 and 15.
$ErrorActionPreference = 'Stop'
$marketInvoice2030 = [decimal]2600
$marketDDD2030 = [decimal]4             # trillion defined daily doses
$marketPriceMixAndVolumeGrowth = [decimal]0.045
$marketVolumeGrowth = [decimal]0.027
$marketNetShareOfInvoice = [decimal]0.80
$yearsAfterMarketForecast = 6
$medtechTTM = [decimal]35.005
$orthoFY25 = [decimal]9.258
$orthoYTD26 = [decimal]7.146
$orthoYTD25 = [decimal]6.820
$capital = @(
    @{ Equity=71.490; ShortDebt=5.983; LongDebt=30.651; Cash=24.105; Securities=0.417 }
    @{ Equity=81.544; ShortDebt=8.495; LongDebt=39.438; Cash=19.709; Securities=0.393 }
)
$fy25Operating = [decimal]25.287
$tax = [decimal]0.177
$scenarios = @(
    @{ ID='A'; Probability=0.30; Pharma5=83; Devices5=34; Ortho5=0; Pharma10=106; Devices10=45; Ortho10=0 }
    @{ ID='B'; Probability=0.20; Pharma5=96; Devices5=34; Ortho5=0; Pharma10=128; Devices10=45; Ortho10=0 }
    @{ ID='C'; Probability=0.10; Pharma5=72; Devices5=34; Ortho5=0; Pharma10=80; Devices10=45; Ortho10=0 }
    @{ ID='D'; Probability=0.10; Pharma5=76; Devices5=34; Ortho5=0; Pharma10=88; Devices10=45; Ortho10=0 }
    @{ ID='E'; Probability=0.10; Pharma5=83; Devices5=30; Ortho5=0; Pharma10=106; Devices10=34; Ortho10=0 }
    @{ ID='F'; Probability=0.09; Pharma5=82; Devices5=33; Ortho5=0; Pharma10=103; Devices10=43; Ortho10=0 }
    @{ ID='G'; Probability=0.05; Pharma5=83; Devices5=34; Ortho5=11; Pharma10=106; Devices10=45; Ortho10=13 }
    @{ ID='H'; Probability=0.01 }
    @{ ID='I'; Probability=0.05; Pharma5=75; Devices5=34; Ortho5=0; Pharma10=93; Devices10=45; Ortho10=0 }
)

function Compound([decimal]$value, [decimal]$rate, [int]$years) {
    for ($year = 0; $year -lt $years; $year++) {
        $value *= (1 + $rate)
    }
    return $value
}
if ((Compound 100 0.05 2) -ne [decimal]110.25) { throw 'Known compounding calculation failed' }

$marketInvoice = Compound $marketInvoice2030 $marketPriceMixAndVolumeGrowth $yearsAfterMarketForecast
$marketNet = $marketInvoice * $marketNetShareOfInvoice
$marketVolume = Compound $marketDDD2030 $marketVolumeGrowth $yearsAfterMarketForecast
$orthoTTM = $orthoFY25 + $orthoYTD26 - $orthoYTD25
"TTM Orthopaedics = $orthoTTM. TTM retained MedTech = $($medtechTTM - $orthoTTM)."
"Market total invoice $([decimal]::Round($marketInvoice,2)) billion, net proxy $([decimal]::Round($marketNet,2)) billion, and $([decimal]::Round($marketVolume,2)) trillion DDD."
$capitalTotal = [decimal]0
foreach ($year in $capital) {
    $capitalTotal += [decimal]$year.Equity + [decimal]$year.ShortDebt + [decimal]$year.LongDebt - [decimal]$year.Cash - [decimal]$year.Securities
}
"FY25 post-tax operating return proxy: $([decimal]::Round(100 * $fy25Operating * (1 - $tax) / ($capitalTotal / 2),2))%."
$sum = [decimal]0
foreach ($case in $scenarios) {
    $sum += [decimal]$case.Probability
    if (!$case.ContainsKey('Pharma5')) {
        "$($case.ID) $($case.Probability): Parent restructuring, no going-concern revenue anchor."
        continue
    }
    $revenue5 = [decimal]$case.Pharma5 + [decimal]$case.Devices5 + [decimal]$case.Ortho5
    $revenue10 = [decimal]$case.Pharma10 + [decimal]$case.Devices10 + [decimal]$case.Ortho10
    $share = 100 * [decimal]$case.Pharma10 / $marketNet
    "$($case.ID) $($case.Probability): P5 $revenue5, P10 $revenue10, P10 pharma share $([decimal]::Round($share,2))%."
}
if ($sum -ne 1) { throw "Scenario probabilities sum to $sum." }
"Probability sum = $sum."


