$ErrorActionPreference = 'Stop'

# Consolidated revenue in USD billions. IDC Dec. 2, 2026 tracker forecast inputs
# in million units. Secondary and feature-phone unit counts are judgments.
$historicalRevenue = @{ 2019=260.174; 2021=365.817; 2022=394.328; 2023=383.285; 2024=391.035; 2025=416.161; 2026=478.834 }
$todayNewSmartphones = 1090
$todayUsedSmartphones = 180
$todayFeaturePhones = 130
$idc2027IOSUnits = 247
$idcIOSChange2027 = -0.028
$todayIPhoneRevenue = 254.098
# Period-10 device/channel inputs and product-group revenues are judgments.
# Main market new + used + feature phones, million annual transactions.
$outcomes = @'
ID,Probability,Period5,Period10,New10,Used10,Feature10,AppleUnits10,IPhone10,OtherHardware10,Services10
A,0.40,555,690,1170,240,70,310,350,145,195
B,0.20,655,890,1250,250,60,375,460,170,260
C,0.15,525,640,1170,240,70,303,340,145,155
D,0.10,495,600,1140,250,70,255,285,135,180
E,0.09,475,500,1100,270,70,230,230,125,145
F,0.01,,,,,,,,,
G,0.05,485,575,1170,240,70,250,280,130,165
'@ | ConvertFrom-Csv

$totalProbability = ($outcomes | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum
if ([decimal]$totalProbability -ne [decimal]1) { throw "Probabilities do not sum to 1." }
$todayMarket = $todayNewSmartphones + $todayUsedSmartphones + $todayFeaturePhones
$todayIPhoneUnits = $idc2027IOSUnits / (1+$idcIOSChange2027)
"Estimated current iPhone volume {0:N1}m, market {1:N0}m, share {2:P2}, implied Apple net handset revenue per unit USD {3:N0}" -f $todayIPhoneUnits, $todayMarket, ($todayIPhoneUnits/$todayMarket), (1000*$todayIPhoneRevenue/$todayIPhoneUnits)
foreach ($year in @(2019,2021,2022,2023,2024,2025)) {
    "FY$year to FY2026 historical CAGR: {0:P2}" -f ([math]::Pow($historicalRevenue[2026]/$historicalRevenue[$year],1/(2026-$year))-1)
}
"Probability mass: {0:N2}" -f $totalProbability
foreach ($outcome in $outcomes | Where-Object { $_.Period10 }) {
    $p5 = [double]$outcome.Period5
    $p10 = [double]$outcome.Period10
    $market10 = [double]$outcome.New10 + [double]$outcome.Used10 + [double]$outcome.Feature10
    $appleUnits10 = [double]$outcome.AppleUnits10
    if ($p10 -ne ([double]$outcome.IPhone10+[double]$outcome.OtherHardware10+[double]$outcome.Services10)) { throw "Revenue bridge does not reconcile for $($outcome.ID)." }
    "{0}: P5 USD {1}bn; P10 USD {2}bn; P1-5 {3:P2}; P6-10 {4:P2}; P1-10 {5:P2}; market {6}m; unit share {7:P2}; phone net revenue per unit USD {8:N0}" -f $outcome.ID, $p5, $p10, ([math]::Pow($p5/$historicalRevenue[2026],0.2)-1), ([math]::Pow($p10/$p5,0.2)-1), ([math]::Pow($p10/$historicalRevenue[2026],0.1)-1), $market10, ($appleUnits10/$market10), (1000*[double]$outcome.IPhone10/$appleUnits10)
}
