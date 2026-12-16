$ErrorActionPreference = 'Stop'

# Form 10-K Statements 1, 4, 5 and Note 3, and Form 10-Q pp. 5, 9-10.
# Currency inputs are in USD millions. Cash-flow changes retain their filed sign.
$annual = @{
    FY2025 = @(67589,11151,8884,2262,2821,1465,242,47,2148,11739,5190,502,1359,15329,13515,71)
    FY2024 = @(64809,13072,10792,2153,1988,1227,223,34,2107,12035,7697,512,1286,15409,13608,83)
    FY2023 = @(67060,12966,10335,2144,1597,1495,208,75,2108,12885,4975,511,1030,15161,14034,63)
    YTD2026 = @(58640,11594,9429,1826,2012,1214,227,893,1749,10593,7745,398,1091,13123,12149,56)
    YTD2025 = @(48456,8491,6482,1664,1923,1021,202,26,1586,8148,4850,375,1008,10964,9890,26)
}
# Trade receivables, inventory, payables, accruals, wages, advances, other assets, other liabilities.
$changes = @{
    FY2025 = @(-2138,-1477,1179,438,187,1933,-176,-294)
    FY2024 = @(-160,-414,-282,191,-363,370,-97,-104)
    FY2023 = @(-437,-364,-754,796,486,80,-95,439)
    YTD2026 = @(-3761,-4118,1752,354,107,4002,-251,237)
    YTD2025 = @(-788,-2015,1086,51,-296,1649,-138,-355)
}
$rowNames = @('Revenue','Operating profit','Net income to common','D&A','Capex excluding leased equipment','Equipment leased to others','Stock-based compensation','Investments and acquisitions','Expensed R&D','Operating cash flow','Cash for buybacks','Industrial interest','Finance interest','Finance receivable additions','Finance receivable collections','Finance receivable sales')

function Get-Trailing([decimal]$fiscalYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    $fiscalYear + $currentYtd - $priorYtd
}

function Get-WorkingCapitalInvestment([object[]]$items) {
    [decimal]$sum = 0
    foreach ($item in $items) { $sum += [decimal]$item }
    -$sum
}

if ((Get-Trailing 100 80 60) -ne 120 -or (Get-WorkingCapitalInvestment @(-10, 3, 2)) -ne 5) {
    throw 'Known calculation failed.'
}
Write-Output 'Known checks passed (trailing 120, working capital 5).'

$results = for ($i = 0; $i -lt $rowNames.Count; $i++) {
    [pscustomobject]@{
        Line = $rowNames[$i]
        TTM = Get-Trailing $annual.FY2025[$i] $annual.YTD2026[$i] $annual.YTD2025[$i]
        FY2025 = [decimal]$annual.FY2025[$i]
        FY2024 = [decimal]$annual.FY2024[$i]
        FY2023 = [decimal]$annual.FY2023[$i]
    }
}
$results += foreach ($definition in @('Operating working-capital investment','All operating-balance changes, net investment')) {
    $items = if ($definition -eq 'Operating working-capital investment') { 0..5 } else { 0..7 }
    $fy2025 = Get-WorkingCapitalInvestment $changes.FY2025[$items]
    $ytd2026 = Get-WorkingCapitalInvestment $changes.YTD2026[$items]
    $ytd2025 = Get-WorkingCapitalInvestment $changes.YTD2025[$items]
    [pscustomobject]@{
        Line = $definition
        TTM = Get-Trailing $fy2025 $ytd2026 $ytd2025
        FY2025 = $fy2025
        FY2024 = Get-WorkingCapitalInvestment $changes.FY2024[$items]
        FY2023 = Get-WorkingCapitalInvestment $changes.FY2023[$items]
    }
}
$results | Format-Table -AutoSize
