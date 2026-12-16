$ErrorActionPreference = 'Stop'

# USD millions. Inputs from the FY2025 10-K (F-5, F-9) and September 2026 10-Q (pp. 3, 6, 18, 39).
$annual = @{
    Revenue = @(1308.100, 1159.311, 850.381); EBIT = @(340.010, 249.450, 244.110)
    NetIncome = @(81.588, 50.334, 20.066); CommonIncome = @(80.521, 49.895, 20.066)
    DA = @(276.185, 260.272, 182.869); CashCapex = @(315.472, 336.956, 219.795)
    SBC = @(24.529, 17.658, 5.914); CFO = @(599.740, 327.987, 266.326)
    SaleProceeds = @(30.182, 35.030, 1.449); Interest = @(198.370, 197.144, 222.514)
    Compression = @(1181.270, 1034.173, 735.605); Power = @(0, 0, 0)
    OtherServices = @(126.830, 125.138, 114.776)
}
$ytd = @{
    Revenue = @(1138.671, 975.229); EBIT = @(369.539, 253.116)
    NetIncome = @(141.537, 56.823); CommonIncome = @(141.309, 55.896)
    DA = @(222.904, 202.993); CashCapex = @(544.300, 262.641)
    SBC = @(23.594, 18.013); CFO = @(366.937, 404.878)
    SaleProceeds = @(10.399, 26.949); Interest = @(146.212, 149.385)
    Compression = @(940.544, 879.460); Power = @(74.846, 0)
    OtherServices = @(123.281, 95.769)
}
# Cash effects of receivables, inventories, contract assets, other current assets, payables,
# accrued liabilities and contract liabilities. Separate cash-flow line for other assets follows.
$wc = @{
    FY25 = @(43.757, 1.070, 2.385, -8.525, 5.167, 17.172, 22.554)
    FY24 = @(-102.887, -1.336, 9.849, 4.434, 4.967, -2.097, 9.366)
    FY23 = @(-22.742, -4.583, -13.869, -0.833, 10.166, 2.781, 6.600)
    YTD26 = @(-75.046, -8.277, -9.007, -3.621, 15.798, -50.310, 0.588)
    YTD25 = @(25.479, 1.359, 2.693, -11.625, 6.681, 3.567, -2.479)
    FY22 = @(-16.887, -24.302, -3.555, -3.269, -1.518, 25.579, 5.905)
    FY21 = @(-14.936, -2.969, 0, 1.399, -2.776, 5.240, 7.648)
}
$otherAssetsCash = @(3.469, -0.691, 0, -12.247, 0.761)
$compressionHP = @(4.354724, 4.250499, 4.515584)
$q3Compression = @(318.434, 95.614)
$q3Power = @(41.955, 10.404, 382)
$q3SegmentDAndA = @(71.643, 3.930)
$standardCompressionCapex = @(199.5, 76.0)
$notesAndABL = @(1000, 770, 630, 417.476)
$cash = [decimal]86.949
$availability = [decimal]2000 - [decimal]417.476 - [decimal]9.3
$shares = 101377475
$q3ShareEquivalents = 918000
$awardUnits = @(834048, 781627)

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) { throw 'Decimal arithmetic check failed' }

function Get-DecimalSum($values) {
    [decimal]$result = 0
    foreach ($value in $values) { $result += [decimal]$value }
    return $result
}

$ttm = @{}
$lines = foreach ($line in $annual.Keys | Sort-Object) {
    $fy = $annual[$line]
    $nineMonths = $ytd[$line]
    $ttm[$line] = [decimal]$fy[0] + [decimal]$nineMonths[0] - [decimal]$nineMonths[1]
    [pscustomobject]@{ Line = $line; TTM = $ttm[$line]; FY25 = $fy[0]; FY24 = $fy[1]; FY23 = $fy[2] }
}
$lines | Format-Table -AutoSize

$wcInvestment = @{}
foreach ($period in $wc.Keys) { $wcInvestment[$period] = -(Get-DecimalSum $wc[$period]) }
$wcTtm = $wcInvestment.FY25 + $wcInvestment.YTD26 - $wcInvestment.YTD25
$broadWcTtm = $wcTtm - [decimal]$otherAssetsCash[0] - [decimal]$otherAssetsCash[3] + [decimal]$otherAssetsCash[4]
"Working capital investment by period: $($wcInvestment | ConvertTo-Json -Compress)"
"TTM working capital investment: $wcTtm; including other assets: $broadWcTtm"
"Segment contribution FY25: compression $([decimal]1181.270 - [decimal]373.493 - [decimal]276.185); other $([decimal]126.830 - [decimal]106.432); unallocated $(- (Get-DecimalSum @(144.070, 6.344, 61.566)))"
"TTM EBIT / interest: $($ttm.EBIT / $ttm.Interest); TTM (EBIT + D&A) / interest: $(($ttm.EBIT + $ttm.DA) / $ttm.Interest)"
"Principal debt and cash net debt: $(Get-DecimalSum $notesAndABL), $((Get-DecimalSum $notesAndABL) - $cash); cash plus undrawn revolver: $($cash + $availability)"
"Latest basic plus quarterly share equivalents: $($shares + $q3ShareEquivalents); basic plus expected-vest units gross: $($shares + (Get-DecimalSum $awardUnits))"
$averageHP = ([decimal]$compressionHP[0] + [decimal]$compressionHP[1]) / 2
"FY25 compression monthly revenue/HP, direct opex/HP and annual maintenance capex/HP: $([decimal]1181.270 / ($averageHP * 12)), $([decimal]373.493 / ($averageHP * 12)), $([decimal]$standardCompressionCapex[1] / $averageHP)"
"Q3 power annualized sales, direct costs and D&A per MW, in USD thousands using endpoint MW: $([decimal]$q3Power[0] * 4000 / $q3Power[2]), $([decimal]$q3Power[1] * 4000 / $q3Power[2]), $([decimal]$q3SegmentDAndA[1] * 4000 / $q3Power[2])"
