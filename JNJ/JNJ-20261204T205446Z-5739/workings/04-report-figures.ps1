$ErrorActionPreference = 'Stop'
[decimal]$pharmaRevenue = '60.401'
[decimal]$priorPharmaRevenue = '56.964'
[decimal]$pharmaIncome = '22.266'
[decimal]$deviceRevenue = '33.792'
[decimal]$priorDeviceRevenue = '31.857'
[decimal]$deviceIncome = '4.113'
$outcomes = @(
    @{ Name='Portfolio Renewal'; Probability=[decimal]'0.30'; Price=[decimal]'127.81' }
    @{ Name='Indication Expansion'; Probability=[decimal]'0.20'; Price=[decimal]'148.49' }
    @{ Name='Replacement Failure'; Probability=[decimal]'0.10'; Price=[decimal]'105.92' }
    @{ Name='Payer Reset'; Probability=[decimal]'0.10'; Price=[decimal]'105.09' }
    @{ Name='Workflow Displacement'; Probability=[decimal]'0.10'; Price=[decimal]'121.02' }
    @{ Name='Talc Breakdown'; Probability=[decimal]'0.09'; Price=[decimal]'115.17' }
    @{ Name='Orthopaedics Retained'; Probability=[decimal]'0.05'; Price=[decimal]'127.94' }
    @{ Name='Parent Restructuring'; Probability=[decimal]'0.01'; Price=[decimal]'0.00' }
    @{ Name='Accelerated Copy Entry'; Probability=[decimal]'0.05'; Price=[decimal]'114.81' }
)
[decimal]$sessionClose = '268.29'
[decimal]$check = [decimal]'75' / [decimal]'150'
if ($check -ne [decimal]'0.50') { throw 'Known decimal calculation failed' }
[decimal]$totalSales = $pharmaRevenue + $deviceRevenue
[decimal]$weightedFairValue = 0
[decimal]$totalProbability = 0
foreach ($outcome in $outcomes) {
    $weightedFairValue += $outcome.Probability * $outcome.Price
    $totalProbability += $outcome.Probability
}
if ($totalProbability -ne 1 -or $weightedFairValue -ne [decimal]'123.7468') {
    throw 'Final table does not reproduce the analysis'
}
'Unrounded weighted fair value: {0:F4}. Reported weighted fair value: {1:F0}.' -f $weightedFairValue,$weightedFairValue
'Unrounded latest completed session close: {0:F2}. Reported close: {1:F0}.' -f $sessionClose,$sessionClose
'Innovative Medicine share {0:P1}, growth {1:P1}, operating margin {2:P1}.' -f ($pharmaRevenue/$totalSales),($pharmaRevenue/$priorPharmaRevenue-1),($pharmaIncome/$pharmaRevenue)
'MedTech share {0:P1}, growth {1:P1}, operating margin {2:P1}.' -f ($deviceRevenue/$totalSales),($deviceRevenue/$priorDeviceRevenue-1),($deviceIncome/$deviceRevenue)
