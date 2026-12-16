# Multiplication resolves growth rates without binary floating point. Monetary inputs in USD.
$ttmRevenue = [decimal]399.479
$historicalRevenue = [ordered]@{ FY19 = [decimal]73.411; FY20 = [decimal]134.310; FY21 = [decimal]331.952; FY22 = [decimal]527.510; FY23 = [decimal]253.445; FY24 = [decimal]203.855; FY25 = [decimal]224.441 }
$probabilities = [ordered]@{ A = [decimal]0.50; B = [decimal]0.15; C = [decimal]0.15; D = [decimal]0.10; E = [decimal]0.05; F = [decimal]0.05 }
# Inputs P5 and P10: finished magnet kt, USD/kg; external NdPr kt, USD/kg; USDm of other products.
$builds = [ordered]@{
    A = @(@(8,80,2.2,90,62), @(9,85,2.3,95,66.5))
    B = @(@(9,85,2.6,100,75), @(15,88,2.6,100,120))
    C = @(@(2.7,80,3.3,90,37), @(3.4,85,3.2,90,48))
    D = @(@(1.5,70,3.8,80,41), @(1.8,75,4,80,45))
    F = @(@(7.2,76,2.3,85,57.3), @(7.8,72,2.2,75,73.4))
}
# 2026 proxies and 2036 market assumptions. Total permanent magnets market in USD billions.
$marketMagnetKt = [decimal]250
$marketNdPrKt = [decimal]117
$marketNdPrBenchmark = [decimal]97.19114
$marketPermanentMagnetUsdBn = [decimal]28
$marketVehicleMillions = [decimal]100
$vehicleMillionsP10 = [decimal]115
$magnetKgPerVehicle = [decimal]2
$marketP10 = @{
    A = @(400,185,50,95,0.40)
    B = @(450,200,58,100,0.40)
    C = @(400,185,50,95,0.40)
    D = @(400,185,50,80,0.40)
    F = @(300,145,44,75,0.25)
}
$externalSalesBridgeInputs = @(115131,266531,80277,2789,10776,1994,3032,1432)

function Get-Factor([decimal]$growth, [int]$years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $factor *= (1 + $growth) }
    return $factor
}
function Get-Growth([decimal]$start, [decimal]$finish, [int]$years) {
    $lower = [decimal](-0.95)
    $upper = [decimal]10
    for ($iteration = 0; $iteration -lt 55; $iteration++) {
        $mid = ($lower + $upper) / 2
        if ($start * (Get-Factor $mid $years) -lt $finish) {
            $lower = $mid
        } else {
            $upper = $mid
        }
    }
    return ($lower + $upper) / 2
}
if ((Get-Factor ([decimal]0.1) 2) -ne [decimal]1.21) { throw 'Decimal calculation check failed' }
$sum = [decimal]0
foreach ($p in $probabilities.Values) { $sum += $p }
if ($sum -ne 1) { throw 'Probabilities must sum to one without adjustment' }
'Probability total {0:F2}' -f $sum

$old = $null
foreach ($key in $historicalRevenue.Keys) {
    $rev = $historicalRevenue[$key]
    if ($null -ne $old) { '{0} YoY {1:P1}' -f $key,($rev/$old-1) }
    $old = $rev
}
'TTM / FY25 {0:P1}; FY22-FY25 CAGR {1:P1}; FY19-FY25 CAGR {2:P1}; FY20-FY25 CAGR {3:P1}' -f ($ttmRevenue/$historicalRevenue.FY25-1),(Get-Growth $historicalRevenue.FY22 $historicalRevenue.FY25 3),(Get-Growth $historicalRevenue.FY19 $historicalRevenue.FY25 6),(Get-Growth $historicalRevenue.FY20 $historicalRevenue.FY25 5)
[decimal[]]$bridge = $externalSalesBridgeInputs
$ndPrGrossUsdM = ($bridge[0]+$bridge[1]-$bridge[2])/1000
$ndPrExternalUsdM = $ndPrGrossUsdM-($bridge[3]+$bridge[4])/1000
$ndPrGrossKt = ($bridge[5]+$bridge[6]-$bridge[7])/1000
$ndPrExternalKt = $ndPrGrossKt*$ndPrExternalUsdM/$ndPrGrossUsdM
'TTM NdPr gross kt {0:F3}, external estimate kt {1:F3}; gross/external revenue {2:F3}/{3:F3}; realized gross USD/kg {4:F1}; market proxy share {5:P2}; market revenue {6:F2}bn' -f $ndPrGrossKt,$ndPrExternalKt,$ndPrGrossUsdM,$ndPrExternalUsdM,($ndPrGrossUsdM/$ndPrGrossKt),($ndPrExternalKt/$marketNdPrKt),($marketNdPrKt*$marketNdPrBenchmark/1000)

foreach ($id in $builds.Keys) {
    [decimal[]]$five = $builds[$id][0]
    [decimal[]]$ten = $builds[$id][1]
    [decimal[]]$market = $marketP10[$id]
    $revFive = $five[0]*$five[1]+$five[2]*$five[3]+$five[4]
    $revTen = $ten[0]*$ten[1]+$ten[2]*$ten[3]+$ten[4]
    '{0} P5/P10 {1:F1}/{2:F1} | CAGR P5/P10/P5-P10 {3:P1}/{4:P1}/{5:P1}' -f $id,$revFive,$revTen,(Get-Growth $ttmRevenue $revFive 5),(Get-Growth $ttmRevenue $revTen 10),(Get-Growth $revFive $revTen 5)
    $vehicles = $ten[0]*$market[4]/$magnetKgPerVehicle
    '{0} P10 magnet share {1:P2}, all permanent magnet dollar share {2:P2}, NdPr share {3:P2}, NdPr market USD bn {4:F2}, vehicle equivalent millions {5:F2} and share {6:P2}' -f $id,($ten[0]/$market[0]),($ten[0]*$ten[1]/(1000*$market[2])),($ten[2]/$market[1]),($market[1]*$market[3]/1000),$vehicles,($vehicles/$vehicleMillionsP10)
}

