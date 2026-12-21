$ErrorActionPreference = 'Stop'

# USD millions, except share counts in millions. Source years are SEC filings.
# Columns: sales, pretax income, interest expense, parent net income, consolidated net income,
# depreciation/depletion including impairments, cash PP&E, working-capital investment,
# stock-award amortization credited to equity, investments/advances, repurchase cash.
$inputs = [ordered]@{
    'FY2025' = [decimal[]]@(323905, 41268, 603, 28844, 29764, 25993, 28358, 7728, 812, 4133, 20273)
    'FY2024' = [decimal[]]@(339247, 48873, 996, 33680, 35063, 23442, 24306, 1826, 735, 3299, 19629)
    'FY2023' = [decimal[]]@(334697, 52783, 849, 36010, 37354, 20641, 21919, 4255, 565, 2995, 17748)
    '9M2026' = [decimal[]]@(308193, 47627, 705, 34121, 35375, 22263, 20175, 1641, 780, 1579, 15110)
    '9M2025' = [decimal[]]@(243866, 33237, 440, 22343, 23155, 18278, 20908, 5000, 601, 973, 14894)
    'FY2022' = [decimal[]]@(398675, 77753, 798, 55740, 57577, 24040, 18407, 194, 481, 3090, 15155)
    'FY2021' = [decimal[]]@(276692, 31234, 947, 23040, 23598, 20607, 12076, -4162, 534, 2817, 155)
    'FY2020' = [decimal[]]@(178574, -28883, 1158, -22440, -23251, 46009, 17282, 1653, 696, 4857, 405)
    'FY2019' = [decimal[]]@(255583, 20056, 830, 14340, 14774, 18998, 24361, -923, 697, 3905, 594)
    'FY2018' = [decimal[]]@(279332, 30953, 766, 20840, 21421, 18745, 19574, 1356, 758, 1981, 626)
    'FY2017' = [decimal[]]@(237162, 18674, 601, 19710, 19848, 19893, 15402, 649, 801, 5507, 747)
    'FY2016' = [decimal[]]@(218608, 7969, 453, 7840, 8375, 22308, 16163, 1392, 796, 1417, 977)
    'FY2015' = [decimal[]]@(259488, 21966, 311, 16150, 16551, 18048, 26490, 3113, 828, 607, 4039)
    'FY2014' = [decimal[]]@(394105, 51630, 286, 32520, 33615, 17297, 32952, 4932, 780, 1631, 13183)
}
$segmentInputs = @(
    @{ Name='Upstream'; Revenue25=25396+13993; Revenue24=22929+14202; Pretax=6167+25524; Interest=128+40 }
    @{ Name='Energy Products'; Revenue25=99073+145378; Revenue24=101325+159531; Pretax=4010+5942; Interest=5+37 }
    @{ Name='Chemical Products'; Revenue25=7594+14615; Revenue24=8558+14338; Pretax=978-221; Interest=-2 }
    @{ Name='Specialty Products'; Revenue25=5502+12269; Revenue24=5790+12463; Pretax=1529+2040; Interest=13 }
    @{ Name='Corporate and Financing'; Revenue25=85; Revenue24=111; Pretax=41268-45969; Interest=603-221 }
)
$currentDebt = [decimal]4523
$longTermDebt = [decimal]29727
$cash = [decimal]12153
$buybackSpending = [decimal[]]@(17748, 19629, 20273, 15110)
$sharesRepurchased = [decimal[]]@(165, 170, 182, 100)
$repurchasePeriods = @('FY2023', 'FY2024', 'FY2025', '9M2026')
$basicShares = [decimal]4079.222444
$priorUnsettledRestrictedUnits = [decimal]45.870110

function Get-Result([string]$period, [decimal[]]$values) {
    $ebit = $values[1] + $values[2]
    [pscustomobject]@{
        Period = $period; Revenue = $values[0]; EBIT = $ebit
        NetParent = $values[3]; NetTotal = $values[4]; DDandA = $values[5]
        Capex = $values[6]; WorkingCapital = $values[7]; SBC = $values[8]; Advances = $values[9]
        Buybacks = $values[10]; MarginPct = [decimal]::Round(100 * $ebit / $values[0], 2)
    }
}

$known = Get-Result 'Test' ([decimal[]]@(100, 20, 5, 10, 10, 5, 5, 0, 0, 0, 0))
if ($known.EBIT -ne 25 -or $known.MarginPct -ne 25) { throw 'EBIT calculation check failed' }
'Check passed: 20 pretax + 5 interest on 100 sales = 25 and 25%.'
$ttm = [decimal[]]::new($inputs.FY2025.Count)
for ($i = 0; $i -lt $ttm.Count; $i++) {
    $ttm[$i] = $inputs.FY2025[$i] + $inputs.'9M2026'[$i] - $inputs.'9M2025'[$i]
}
$results = @(Get-Result 'TTM 2026-09' $ttm)
foreach ($period in $inputs.Keys) { $results += Get-Result $period $inputs[$period] }
$results | Format-Table -AutoSize | Out-String -Width 175
$segmentInputs | ForEach-Object {
    [pscustomobject]@{ Segment=$_.Name; Revenue25=$_.Revenue25; Revenue24=$_.Revenue24; EBIT=[decimal]$_.Pretax + [decimal]$_.Interest }
} | Format-Table -AutoSize | Out-String
'Net debt, USDm: {0}; TTM reported interest coverage: {1:N1}x' -f ($currentDebt + $longTermDebt - $cash), (($ttm[1] + $ttm[2]) / $ttm[2])
for ($i = 0; $i -lt $buybackSpending.Count; $i++) {
    '{0} repurchase outlay per share: {1:N2}' -f $repurchasePeriods[$i], ($buybackSpending[$i] / $sharesRepurchased[$i])
}
'Approximate diluted shares on latest disclosed share base, millions: {0:N2}' -f ($basicShares + $priorUnsettledRestrictedUnits)
