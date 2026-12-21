$ErrorActionPreference = 'Stop'
$researchCulture = [System.Globalization.CultureInfo]::InvariantCulture.Clone()
$researchCulture.NumberFormat.PercentPositivePattern = 1
$researchCulture.NumberFormat.PercentNegativePattern = 1
[System.Threading.Thread]::CurrentThread.CurrentCulture = $researchCulture

# Billions of U.S. dollars. DPZ FY2025 10-K and 2026 Q3 10-Q.
$ttm = [ordered]@{
    CompanyStores = 0.375153 + 0.225359 - 0.266803
    USRoyalties = 0.677114 + 0.487817 - 0.464416
    SupplyChain = 2.989529 + 2.176835 - 2.053945
    InternationalRoyalties = 0.338704 + 0.246502 - 0.231272
    AdContributions = 0.559494 + 0.394106 - 0.387818
    USSystemSales = 9.9529 + 7.0523 - 6.8968
    InternationalSystemSales = 10.1739 + 7.3778 - 6.9335
}
$runRateOwnedStoreSales = 0.270 # Judgment after the 77-store transaction, rounded from a 52-week rate on Q3 sales.
$currentFoodserviceMarket = 197.84 # Mordor, 2026 foodservice at menu prices, including dine-in and independents.
$currentFrozenMarket = 24.3 # Grand View Research 2026 all channels.
$frozenRetailShare = 1 - 0.585 # 2025 non-HoReCa mix carried forward, an estimate.
$retailFreshMarket = 5.0 # Judgment, including US deli pizza at $3.3B (AMF/Circana).
$broadMarketGrowth = 0.035 # Nominal long-term blended judgment.
$fy23Revenue = 4.479358
$fy25Revenue = 4.939994
$fy23SystemSales = 18.2758
$fy25SystemSales = 20.1268

# Effective nominal sales growth from today's base to each endpoint, inclusive of cycle effects.
# Multipliers apply to current effective supply/royalty receipts per system dollar.
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability=0.50; US5=.034; US10=.034; Int5=.052; Int10=.050; Supply5=1.00; Supply10=1.00; Royalties5=1.00; Royalties10=1.00 },
    [pscustomobject]@{ ID='B'; Probability=0.15; US5=.052; US10=.052; Int5=.052; Int10=.050; Supply5=1.00; Supply10=1.00; Royalties5=1.00; Royalties10=1.00 },
    [pscustomobject]@{ ID='C'; Probability=0.15; US5=.034; US10=.034; Int5=.079; Int10=.075; Supply5=1.00; Supply10=1.00; Royalties5=1.00; Royalties10=1.00 },
    [pscustomobject]@{ ID='D'; Probability=0.10; US5=.005; US10=.012; Int5=.052; Int10=.050; Supply5=.94; Supply10=.92; Royalties5=1.00; Royalties10=1.00 },
    [pscustomobject]@{ ID='E'; Probability=0.08; US5=.034; US10=.034; Int5=.018; Int10=.033; Supply5=1.00; Supply10=1.00; Royalties5=.94; Royalties10=.98 }
)
$restructuringProbability = 0.02

function Rate($start, $end, $years) { [Math]::Pow($end / $start, 1.0 / $years) - 1 }
function Get-Endpoint($outcome, $years) {
    $usIndex = [Math]::Pow(1 + $outcome."US$years", $years)
    $intIndex = [Math]::Pow(1 + $outcome."Int$years", $years)
    $usCore = $runRateOwnedStoreSales + $ttm.USRoyalties + $ttm.AdContributions
    $supply = $ttm.SupplyChain * $usIndex * $outcome."Supply$years"
    $international = $ttm.InternationalRoyalties * $intIndex * $outcome."Royalties$years"
    [pscustomobject]@{
        USSystem = $ttm.USSystemSales * $usIndex
        InternationalSystem = $ttm.InternationalSystemSales * $intIndex
        ReportedRevenue = $usCore * $usIndex + $supply + $international
    }
}

$totalProbability = ($outcomes | Measure-Object -Property Probability -Sum).Sum + $restructuringProbability
if ([Math]::Abs($totalProbability - 1.0) -gt 0.000001) { throw 'Outcome probabilities must sum to 1.' }
$currentRevenue = $ttm.CompanyStores + $ttm.USRoyalties + $ttm.SupplyChain + $ttm.InternationalRoyalties + $ttm.AdContributions
$currentSystemSales = $ttm.USSystemSales + $ttm.InternationalSystemSales
$marketNow = $currentFoodserviceMarket + $currentFrozenMarket * $frozenRetailShare + $retailFreshMarket
$market10 = $marketNow * [Math]::Pow(1 + $broadMarketGrowth, 10)
$marketCell = '${0:N0}B today / ${1:N0}B P10 (D from S/J)' -f $marketNow, $market10
$currentShare = $currentSystemSales / $marketNow

$lines = @(
    '### Size',
    '',
    '| ID | Period-5 revenue | Period-10 revenue | Main market and size, today and P10 | DPZ share today and P10 | Inputs and annual growth |',
    '|---|---:|---:|---|---|---|'
)
foreach ($outcome in $outcomes) {
    $p5 = Get-Endpoint $outcome 5
    $p10 = Get-Endpoint $outcome 10
    $share10 = ($p10.USSystem + $p10.InternationalSystem) / $market10
    $caseMarketCell = 'Same market'
    $shareCell = '{0:P1} P10' -f $share10
    if ($outcome.ID -eq 'A') {
        $caseMarketCell = $marketCell
        $shareCell = '{0:P1} today / {1:P1} P10' -f $currentShare, $share10
    }
    $annualGrowth = '{0:P1} to P5 and {1:P1} to P10. U.S. and international system sales grow {2:P1} and {3:P1} annually to P10.' -f (Rate $currentRevenue $p5.ReportedRevenue 5), (Rate $currentRevenue $p10.ReportedRevenue 10), $outcome.US10, $outcome.Int10
    if ($outcome.ID -eq 'D') { $annualGrowth += ' Supply sales per U.S. system dollar are 6% below current at P5 and 8% below at P10.' }
    if ($outcome.ID -eq 'E') { $annualGrowth += ' International royalties per system dollar are 6% below current at P5 and 2% below at P10.' }
    $lines += '| {0} | ${1:N1}B | ${2:N1}B | {3} | {4} | {5} |' -f $outcome.ID, $p5.ReportedRevenue, $p10.ReportedRevenue, $caseMarketCell, $shareCell, $annualGrowth
}
$lines += '| F | N/A | N/A | Same market | Current share as above. P10 ownership and market share attributable to existing DPZ equity depend on the workout. | Restructuring recovery belongs in Model. |'
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding utf8
$lines
''
'Probability sum {0:N2}' -f $totalProbability
'TTM revenue ${0:N3}B, U.S. system sales ${1:N3}B, international system sales ${2:N3}B' -f $currentRevenue, $ttm.USSystemSales, $ttm.InternationalSystemSales
'Q3 annualized company-store revenue check ${0:N3}B' -f (0.061432 * 52 / 12)
'FY23-FY25 annualized corporate revenue growth {0:P2}, annualized system sales growth {1:P2}' -f (Rate $fy23Revenue $fy25Revenue 2), (Rate $fy23SystemSales $fy25SystemSales 2)
'TTM segment inputs, USD billions'
$ttm.GetEnumerator() | ForEach-Object { '{0} {1:N6}' -f $_.Key, $_.Value }
