$ErrorActionPreference = 'Stop'

# Nominal USD millions. Company revenue comes from the filed baseline.
$currentCompanySales = 507.615
$fy25 = 529.832
$fy22 = 467.937
$fy21 = 411.522
$fy19 = 338.543
$fy25NorthAmericaMatureStoreSales = 1.2

# Circana 2025 global toy sales and 2021/2025 US tracked category sales.
$globalToys2025 = 123000
$usToys2025 = 30300
$usDolls2025 = 2500
$usPlush2025 = 2400
$usCraft2025 = 1500
$usDolls2021 = 3900
$usPlush2021 = 1900
$usCraft2021 = 1500
$craftShare = 0.25          # Judgment for gifting/craft substitutes.
$currentYearBridge = 0.04   # Judgment for 2025 to December 2026 in the relevant basket.
$marketGrowth = 0.025       # Judgment for mature nominal growth through 2036.

$scenarios = @(
    @{ Id = 'A'; Probability = [decimal]0.40; P5 = 595; P10 = 735; Basis = 'Product execution recovers, with mature workshop productivity and selective partner openings.' },
    @{ Id = 'B'; Probability = [decimal]0.15; P5 = 675; P10 = 900; Basis = 'Travel and leisure partners scale distribution, with less balance-sheet use per added door.' },
    @{ Id = 'C'; Probability = [decimal]0.20; P5 = 390; P10 = 385; Basis = 'Substitution reduces incremental visits and repeat gifting. Closures leave a smaller estate.' },
    @{ Id = 'D'; Probability = [decimal]0.10; P5 = 475; P10 = 580; Basis = 'Import shock interrupts availability, with a gradual sourcing reset and a narrower assortment.' },
    @{ Id = 'E'; Probability = [decimal]0.03; P5 = 445; P10 = 525; Basis = 'Key licensors change access or economics. Own-label and replacement rights rebuild part of the business.' },
    @{ Id = 'F'; Probability = [decimal]0.02; P5 = $null; P10 = $null; Basis = 'Value recovery from restructuring or asset sales.' },
    @{ Id = 'G'; Probability = [decimal]0.10; P5 = 680; P10 = 900; Basis = 'Repeat collector demand increases sales through existing stores and online.' }
)

function Get-Cagr([double]$Start, [double]$End, [int]$Years) {
    [Math]::Pow($End / $Start, 1.0 / $Years) - 1
}

$usBasket2025 = $usDolls2025 + $usPlush2025 + $craftShare * $usCraft2025
$usBasket2021 = $usDolls2021 + $usPlush2021 + $craftShare * $usCraft2021
$marketToday = $globalToys2025 * $usBasket2025 / $usToys2025 * (1 + $currentYearBridge)
$marketP10 = $marketToday * [Math]::Pow(1 + $marketGrowth, 10)
$probabilityTotal = [decimal]0
foreach ($scenario in $scenarios) { $probabilityTotal += $scenario.Probability }
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities sum to $probabilityTotal." }

$sizeTable = @(
    '| ID | Period-5 revenue ($m) | Period-10 revenue ($m) | Main market, today and P10 ($bn) | Revenue divided by market, today and P10 | Revenue growth per year from today to P5, then P5 to P10, and basis |'
    '|---|---:|---:|---|---|---|'
    foreach ($scenario in $scenarios) {
        if ($null -eq $scenario.P5) {
            '| {0} | n/a | n/a | Same underlying market | n/a | {1} |' -f $scenario.Id, $scenario.Basis
            continue
        }
        $firstCagr = Get-Cagr $currentCompanySales $scenario.P5 5
        $secondCagr = Get-Cagr $scenario.P5 $scenario.P10 5
        '| {0} | {1:N0} | {2:N0} | {3:N1} to {4:N1} | {5:P2} to {6:P2} | {7:P1}, {8:P1}. {9} |' -f
            $scenario.Id, $scenario.P5, $scenario.P10, ($marketToday / 1000), ($marketP10 / 1000),
            ($currentCompanySales / $marketToday), ($scenario.P10 / $marketP10), $firstCagr, $secondCagr, $scenario.Basis
    }
)
$sizeTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md')
$sizeTable

'Probability total: {0:F2}' -f $probabilityTotal
'FY21 to FY25 CAGR: {0:P2}' -f (Get-Cagr $fy21 $fy25 4)
'FY22 to FY25 CAGR: {0:P2}' -f (Get-Cagr $fy22 $fy25 3)
'FY19 to FY25 CAGR: {0:P2}' -f (Get-Cagr $fy19 $fy25 6)
'2021 to 2025 US substitute-basket CAGR: {0:P2}' -f (Get-Cagr $usBasket2021 $usBasket2025 4)
'US category weight used for proxy: {0:P2}' -f ($usBasket2025 / $usToys2025)
foreach ($scenario in $scenarios | Where-Object { $null -ne $_.P10 }) {
    '{0}: period-10 revenue change at FY25 mature store sales equivalents (scale check): {1:N0}' -f
        $scenario.Id, (($scenario.P10 - $currentCompanySales) / $fy25NorthAmericaMatureStoreSales)
}
