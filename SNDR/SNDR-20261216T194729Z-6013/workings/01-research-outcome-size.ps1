$ErrorActionPreference = 'Stop'
# Nominal USD billions. All future values are research judgments.
$baseRevenue = [decimal]'5.9521'
$revenue2018 = [decimal]'4.9770'
$revenue2020 = [decimal]'4.5528'
$revenue2022 = [decimal]'6.6044'
$revenue2023 = [decimal]'5.4989'
$revenue2024 = [decimal]'5.2905'
$revenue2025 = [decimal]'5.6743'
$marketBill2025 = [decimal]'936.4'
$truckBill2026Growth = [decimal]'0.025'
$incrementalRailMarket = [decimal]'20'
$standardMarket2036 = [decimal]'1380'
$autonomyMarket2036 = [decimal]'1200'
# Truckload plus Intermodal gross segment operating revenues in notes 14 and 12.
$carrierFy25 = [decimal]'2874.8' + [decimal]'1249.4'
$carrier9m26 = [decimal]'2308.7' + [decimal]'997.0'
$carrier9m25 = [decimal]'2164.8' + [decimal]'936.2'
$directCarriageLtm = ($carrierFy25 + $carrier9m26 - $carrier9m25) / [decimal]1000
$cases = @(
    @{Id='A'; Probability='0.55'; P5='7.0'; P10='8.5'; Core5='4.75'; Core10='5.70'; Market10=$standardMarket2036}
    @{Id='B'; Probability='0.20'; P5='7.8'; P10='10.5'; Core5='5.60'; Core10='7.40'; Market10=$standardMarket2036}
    @{Id='C'; Probability='0.15'; P5='6.5'; P10='7.1'; Core5='4.25'; Core10='4.55'; Market10=$standardMarket2036}
    @{Id='D'; Probability='0.06'; P5='6.6'; P10='7.5'; Core5='4.25'; Core10='4.70'; Market10=$standardMarket2036}
    @{Id='E'; Probability='0.03'; P5='6.5'; P10='6.4'; Core5='4.40'; Core10='4.25'; Market10=$autonomyMarket2036}
    @{Id='F'; Probability='0.01'}
)
$earlyTruckBillPeak = [decimal]'796.7'
$earlyTruckBill2019 = [decimal]'791.7'
$earlyTruckBillTrough = [decimal]'732.3'
$recentTruckBillPeak = [decimal]'987'
$recentTruckBillTrough = [decimal]'906'
$cassExpenditureYoy = [decimal[]]@('-0.19','-0.11','-0.005')
$cassLinehaulYoyToTrough = [decimal[]]@('-0.10','-0.034')
$atriNonFuelCost = [decimal]'1.854'
$atriFuelCost = [decimal]'0.482'
$deadheadProxy = [decimal]'0.165'
$equipmentPaymentsProxy = [decimal]'0.40'
$replacementOperatingMargin = [decimal]'0.05'

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $low = [decimal]'0.1'
    $high = [decimal]3
    for ($iteration = 0; $iteration -lt 65; $iteration++) {
        $factor = ($low + $high) / [decimal]2
        $compound = [decimal]1
        for ($year = 1; $year -le $Years; $year++) {
            $compound *= $factor
        }
        if ($compound -lt $target) { $low = $factor } else { $high = $factor }
    }
    ($low + $high) / [decimal]2 - [decimal]1
}
$check = Get-Cagr 100 '121' 2
if ([decimal]::Round($check, 10) -ne [decimal]'0.1') { throw 'Known CAGR calculation failed.' }
$probability = [decimal]0
$marketNow = $marketBill2025 * ([decimal]1 + $truckBill2026Growth) + $incrementalRailMarket
foreach ($case in $cases) {
    $probability += [decimal]$case.Probability
    if ($case.Id -eq 'F') { continue }
    $p5 = [decimal]$case.P5
    $p10 = [decimal]$case.P10
    $core5 = [decimal]$case.Core5
    $core10 = [decimal]$case.Core10
    $market10 = [decimal]$case.Market10
    "{0} | P5 {1:F1}, core {2:F2}, other {3:F2} | P10 {4:F1}, core {5:F2}, other {6:F2} | growth {7:P2} / {8:P2} / {9:P2} | share {10:P2} / {11:P2}" -f $case.Id, $p5, $core5, ($p5-$core5), $p10, $core10, ($p10-$core10), (Get-Cagr $baseRevenue $p5 5), (Get-Cagr $baseRevenue $p10 10), (Get-Cagr $p5 $p10 5), ($directCarriageLtm / $marketNow), ($core10 / $market10)
}
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
"Probability sum {0:F2}, market today {1:F1}, baseline market growth {2:P2}" -f $probability, $marketNow, (Get-Cagr $marketNow $standardMarket2036 10)
"Schneider 2018 to FY25, 2020 to FY25, 2022 to FY25, 2023 to FY25 {0:P2} / {1:P2} / {2:P2} / {3:P2}" -f (Get-Cagr $revenue2018 $revenue2025 7), (Get-Cagr $revenue2020 $revenue2025 5), (Get-Cagr $revenue2022 $revenue2025 3), (Get-Cagr $revenue2023 $revenue2025 2)
"Schneider 2018 to 2020 and 2022 to 2024 peak-trough changes {0:P2} / {1:P2}" -f ($revenue2020/$revenue2018-[decimal]1), ($revenue2024/$revenue2022-[decimal]1)
"ATA bill peak-trough early, pre-pandemic year, and recent {0:P2} / {1:P2} / {2:P2}" -f ($earlyTruckBillTrough/$earlyTruckBillPeak-[decimal]1), ($earlyTruckBill2019/$earlyTruckBillPeak-[decimal]1), ($recentTruckBillTrough/$recentTruckBillPeak-[decimal]1)
$cassSpend = [decimal]1
foreach ($change in $cassExpenditureYoy) { $cassSpend *= [decimal]1 + $change }
$cassRate = [decimal]1
foreach ($change in $cassLinehaulYoyToTrough) { $cassRate *= [decimal]1 + $change }
"Cass expenditure and linehaul peak to trough {0:P2} / {1:P2}" -f ($cassSpend-[decimal]1), ($cassRate-[decimal]1)
$loadedFraction = [decimal]1 - $deadheadProxy
"Indicative nonfuel loaded-mile cash deferral floor {0:F2}, full cost {1:F2}, replacement hurdle {2:F2}; full all-in cost {3:F2}" -f (($atriNonFuelCost-$equipmentPaymentsProxy)/$loadedFraction), ($atriNonFuelCost/$loadedFraction), ($atriNonFuelCost/$loadedFraction/([decimal]1-$replacementOperatingMargin)), (($atriNonFuelCost+$atriFuelCost)/$loadedFraction)

