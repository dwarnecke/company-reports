$ErrorActionPreference = 'Stop'

# Twilio FY2019, FY2020 and FY2022 Forms 10-K, USD millions.
# Revenue, gross profit, EBIT, net income, D&A, SBC, purchases of fixed/intangible
# assets, capitalized software, net acquisition cash use and cash from operations.
$history = [ordered]@{
    '2017' = @(398.995, 216.125, -66.074, -63.708, 18.764, 49.619, 9.538, 17.280, 22.621, -3.255)
    '2018' = @(650.067, 349.226, -115.235, -121.949, 26.095, 93.273, 5.109, 19.546, 30.574, 7.983)
    '2019' = @(1134.468, 608.917, -369.785, -307.063, 110.430, 264.318, 45.368, 21.922, -122.749, 14.048)
    '2020' = @(1761.776, 915.661, -492.901, -490.979, 149.660, 360.936, 25.805, 33.328, 333.591, 32.654)
    '2021' = @(2841.839, 1390.713, -915.584, -949.900, 258.378, 632.285, 46.048, 43.973, 491.522, -58.192)
    '2022' = @(3826.321, 1813.577, -1205.308, -1256.145, 279.127, 798.560, 34.421, 45.761, 37.410, -254.368)
    '2023' = @(4153.945, 2043.930, -876.541)
    '2024' = @(4458.036, 2278.212, -53.708)
}
$workingCapital = [ordered]@{
    '2017' = @(-15.280, 2.214, 5.433, -3.312, 3.560)
    '2018' = @(-58.234, -8.739, 6.980, 45.120, 5.958)
    '2019' = @(-51.357, -20.316, 17.255, 46.154, 2.968)
    '2020' = @(-81.303, -11.636, 10.060, 88.340, 13.824)
    '2021' = @(-117.943, -78.012, 10.191, 127.554, 45.634)
    '2022' = @(-194.655, -94.326, 30.336, 75.430, -2.688)
}
$avayaSales = @(2973, 2490)
$avayaGrossProfit = @(1650, 1170)
# Sinch filing inputs in SEK millions. Riksbank official 2026-12-21 SEK per USD.
$sekPerDollar = 10.50388
$sinchMessagingSales = @(18255, 18942)
$sinchQ3Sales = @(6659, 7085)
$sinchQ3GrossProfit = @(2318, 2450)

'| Year | Revenue | Gross margin | EBIT | EBIT margin | Net income | D&A | SBC | Cash capex | Software in capex | WC investment | Net acquisition outlay | CFO |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$ebitMargins = @{}
foreach ($year in $history.Keys) {
    $data = $history[$year]
    $ebitMargins[$year] = $data[2] / $data[0]
    if ($data.Count -eq 3) { continue }
    $wc = -($workingCapital[$year] | Measure-Object -Sum).Sum
    '| {0} | {1:N1} | {2:P1} | {3:N1} | {4:P1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} |' -f $year, $data[0], ($data[1] / $data[0]), $data[2], $ebitMargins[$year], $data[3], $data[4], $data[5], ($data[6] + $data[7]), $data[7], $wc, $data[8], $data[9]
}

'2018-2020 simple average EBIT margin: {0:P2}' -f ((@('2018', '2019', '2020') | ForEach-Object { $ebitMargins[$_] } | Measure-Object -Average).Average)
'2020-2023 simple average EBIT margin: {0:P2}' -f ((@('2020', '2021', '2022', '2023') | ForEach-Object { $ebitMargins[$_] } | Measure-Object -Average).Average)
'2020-2022 gross margin change: {0:N2} points' -f (100 * ($history['2022'][1] / $history['2022'][0] - $history['2020'][1] / $history['2020'][0]))
'Avaya sales change: {0:P2}. Gross margins: {1:P2}, {2:P2}.' -f ($avayaSales[1] / $avayaSales[0] - 1), ($avayaGrossProfit[0] / $avayaSales[0]), ($avayaGrossProfit[1] / $avayaSales[1])
'Sinch FY22, FY23 messaging sales USDm: {0:N1}, {1:N1}' -f ($sinchMessagingSales[0] / $sekPerDollar), ($sinchMessagingSales[1] / $sekPerDollar)
'Sinch Q3 2025, Q3 2026 sales USDm: {0:N1}, {1:N1}. Gross profit: {2:N1}, {3:N1}.' -f ($sinchQ3Sales[0] / $sekPerDollar), ($sinchQ3Sales[1] / $sekPerDollar), ($sinchQ3GrossProfit[0] / $sekPerDollar), ($sinchQ3GrossProfit[1] / $sekPerDollar)
