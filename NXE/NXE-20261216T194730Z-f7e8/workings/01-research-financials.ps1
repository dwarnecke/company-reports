$ErrorActionPreference = 'Stop'

# ECB, December 16, 2026. All financial statement inputs below are C$ thousands.
$usdPerEur = [decimal]1.0704
$cadPerEur = [decimal]1.5461
$cadPerUsd = $cadPerEur / $usdPerEur

# Inputs are FY25, FY24, FY23, 9M26, 9M25, respectively.
# Sources are 2025 and 2024 Form 40-F Exhibit 99.3 and 2026 Q3 6-K Exhibit 99.1.
$historicalInputs = [ordered]@{
    'Revenue' = @(0, 0, 0, 0, 0)
    'Operating loss (expense subtotal)' = @(-89836, -78238, -84735, -99541, -53189)
    'Consolidated net income (loss)' = @(-309676, -77559, 70168, -103751, -266847)
    'D&A expensed' = @(2200, 2252, 1804, 1250, 1636)
    'Cash capex, PP&E and capital advances' = @(505, 2361, 6066, (159456 + 16909), 340)
    'Operating working-capital investment' = @((503 + 15600 - 3314), (-127 + 6028 + 188), (132 + 13893 - 1332 + 5), (3695 + 11781 + 292), (528 + 157 - 875))
    'SBC expensed' = @(38222, 29534, 37142, 46516, 18545)
    'SBC capitalized' = @(9889, 6911, 6867, 4860, 4682)
    'Cash exploration and evaluation' = @(185094, 128322, 109741, 99842, 119739)
    'Cash PP&E and evaluation, before interest' = @((505 + 185094), (2361 + 128322), (6066 + 109741), (159456 + 16909 + 99842), (340 + 119739))
    'Capitalized cash interest' = @(0, 0, 0, 1761, 0)
    'Cash investment in IsoEnergy' = @(18250, 0, 0, 25000, 18250)
    'Other marketable securities purchased' = @(0, 0, 2000, 0, 0)
    'Cash deconsolidated with IsoEnergy' = @(0, 0, 42329, 0, 0)
    'Noncash strategic inventory purchase' = @(0, 341150, 0, 0, 0)
    'Net cash used in operations' = @(47512, 24087, 52616, 50987, 22507)
}

$knownAnswer = [decimal]100 / [decimal]1.1 / [decimal]1.1
if ([decimal]::Round($knownAnswer, 4) -ne [decimal]82.6446) { throw 'Decimal arithmetic check failed.' }
Write-Output ('C$ per US$ = ' + $cadPerUsd)
Write-Output '| Line, US$ million | TTM Sep 2026 | FY 2025 | FY 2024 | FY 2023 |'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($entry in $historicalInputs.GetEnumerator()) {
    $year25, $year24, $year23, $nine26, $nine25 = $entry.Value
    $ttm = [decimal]$year25 + [decimal]$nine26 - [decimal]$nine25
    $values = @($ttm, $year25, $year24, $year23) | ForEach-Object {
        ([decimal]$_ / [decimal]1000 / $cadPerUsd).ToString('F3', [Globalization.CultureInfo]::InvariantCulture)
    }
    Write-Output ('| ' + $entry.Key + ' | ' + ($values -join ' | ') + ' |')
}
