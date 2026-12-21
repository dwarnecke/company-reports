$ErrorActionPreference = 'Stop'

# Baseline sales in USD billions: FY25 + 9M26 - 9M25, unhedged, plus Paloma as filed in the December 8-K/A.
$todayRevenue = 4.516347
# Annualized Q4 company guidance midpoint, and 2026 IEA world oil demand and broad energy proxy.
$currentOilKBPD = 137
$currentBOEKBPD = 240
$globalOilCurrentMBPD = 102.2
$worldEnergyCurrentEJ = 660
$GJPerBOE = 6.12
# Period 5 and 10 sales are research judgments. Oil and BOE are rounded equivalents used to size market share.
$outcomes = @(
    [pscustomobject]@{ID='B'; P=0.45; Sales5=5.2; Sales10=5.0; Oil10=145; BOE10=260; GlobalOil10=103; Energy10=720}
    [pscustomobject]@{ID='L'; P=0.20; Sales5=3.7; Sales10=3.0; Oil10=99; BOE10=170; GlobalOil10=98; Energy10=700}
    [pscustomobject]@{ID='H'; P=0.15; Sales5=6.1; Sales10=6.4; Oil10=175; BOE10=300; GlobalOil10=109; Energy10=750}
    [pscustomobject]@{ID='U'; P=0.10; Sales5=5.7; Sales10=6.2; Oil10=168; BOE10=340; GlobalOil10=103; Energy10=720}
    [pscustomobject]@{ID='I'; P=0.05; Sales5=4.3; Sales10=3.1; Oil10=83; BOE10=160; GlobalOil10=103; Energy10=720}
    [pscustomobject]@{ID='M'; P=0.03; Sales5=4.6; Sales10=4.1; Oil10=113; BOE10=215; GlobalOil10=103; Energy10=720}
    [pscustomobject]@{ID='D'; P=0.02; Sales5=$null; Sales10=$null; Oil10=$null; BOE10=$null; GlobalOil10=103; Energy10=720}
)

function Get-EnergyShare($boePerDayThousands, $worldEJ) {
    $boePerDayThousands * 365 * $GJPerBOE / (1000000 * $worldEJ)
}

'Probability total: {0:N2}' -f (($outcomes | Measure-Object -Property P -Sum).Sum)
'Today: oil share {0:P3}, primary-energy share {1:P3}' -f (
    $currentOilKBPD / (1000 * $globalOilCurrentMBPD)), (Get-EnergyShare $currentBOEKBPD $worldEnergyCurrentEJ)
foreach ($o in $outcomes | Where-Object { $null -ne $_.Sales5 }) {
    $g5 = [Math]::Pow($o.Sales5 / $todayRevenue, 0.2) - 1
    $g10 = [Math]::Pow($o.Sales10 / $todayRevenue, 0.1) - 1
    $gSecond = [Math]::Pow($o.Sales10 / $o.Sales5, 0.2) - 1
    $oilShare = $o.Oil10 / (1000 * $o.GlobalOil10)
    $energyShare = Get-EnergyShare $o.BOE10 $o.Energy10
    '{0}: sales {1:N1}/{2:N1}bn; CAGR to P5/P10/P5-P10 {3:P1}/{4:P1}/{5:P1}; global oil share {6:P3}; world-energy share {7:P3}' -f
        $o.ID, $o.Sales5, $o.Sales10, $g5, $g10, $gSecond, $oilShare, $energyShare
}
