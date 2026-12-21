$ErrorActionPreference = 'Stop'

# Historical IFRS revenue, USD billions (FY25 20-F and Q3 2026 Form 6-K).
$currentRevenue = [decimal]'4.145'
$revenue2023 = [decimal]'2.276'
$revenue2024 = [decimal]'2.811'
$revenue2025 = [decimal]'3.509'
# FY25 Item 5, H1 2025 424B4, Q3 2025 release, and Q3 2026 outlook bridge.
$currentGmv = [decimal]'127.862' + [decimal]'106.4' - [decimal]'56.545' - [decimal]'32.659'
# Activate Technology and Media Outlook 2027, global retail sales, USD billions.
$market2026 = [decimal]32200
$market2030 = [decimal]39200
$post2030Growth = [decimal]'0.04'
$post2030Years = 6

# Middle-case revenue and effective group revenue / GMV inputs are judgments.
# Probabilities are judgments and are stated directly.
$outcomes = @(
    @{ ID = 'A'; Revenue5 = [decimal]'7.6'; Revenue10 = [decimal]'12.0'; Yield5 = [decimal]'0.0295'; Yield10 = [decimal]'0.030'; Probability = [decimal]'0.45' }
    @{ ID = 'B'; Revenue5 = [decimal]'10.0'; Revenue10 = [decimal]'19.0'; Yield5 = [decimal]'0.030'; Yield10 = [decimal]'0.031'; Probability = [decimal]'0.20' }
    @{ ID = 'C'; Revenue5 = [decimal]'5.0'; Revenue10 = [decimal]'6.2'; Yield5 = [decimal]'0.025'; Yield10 = [decimal]'0.0235'; Probability = [decimal]'0.20' }
    @{ ID = 'D'; Revenue5 = [decimal]'3.7'; Revenue10 = [decimal]'4.4'; Yield5 = [decimal]'0.0225'; Yield10 = [decimal]'0.022'; Probability = [decimal]'0.10' }
    @{ ID = 'E'; Probability = [decimal]'0.05' }
)

function Get-DecimalCagr {
    param([decimal]$Start, [decimal]$End, [int]$Years)
    $lower = [decimal]'-0.999'
    $upper = [decimal]10
    $target = $End / $Start
    for ($iteration = 0; $iteration -lt 75; $iteration++) {
        $rate = ($lower + $upper) / [decimal]2
        $factor = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) {
            $factor *= [decimal]1 + $rate
        }
        if ($factor -gt $target) {
            $upper = $rate
        } else {
            $lower = $rate
        }
    }
    ($lower + $upper) / [decimal]2
}

$checkCagr = Get-DecimalCagr -Start 100 -End 121 -Years 2
if ([decimal]::Round($checkCagr, 10) -ne [decimal]'0.10') { throw 'CAGR check failed.' }

$market2036 = $market2030
for ($i = 0; $i -lt $post2030Years; $i++) {
    $market2036 *= [decimal]1 + $post2030Growth
}
$totalProbability = [decimal]0
"Current GMV USD bn: $currentGmv; current revenue yield: $($currentRevenue / $currentGmv)"
"2026 and 2036 market USD bn: $market2026, $market2036; current share proxy: $($currentGmv / $market2026)"
"FY23 to FY25 CAGR: $(Get-DecimalCagr $revenue2023 $revenue2025 2); FY24 growth: $($revenue2024 / $revenue2023 - 1); FY25 growth: $($revenue2025 / $revenue2024 - 1)"
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    if (-not $outcome.ContainsKey('Revenue5')) { continue }
    $gmv5 = $outcome.Revenue5 / $outcome.Yield5
    $gmv10 = $outcome.Revenue10 / $outcome.Yield10
    [pscustomobject]@{
        ID = $outcome.ID
        CAGR0to5 = Get-DecimalCagr $currentRevenue $outcome.Revenue5 5
        CAGR0to10 = Get-DecimalCagr $currentRevenue $outcome.Revenue10 10
        CAGR5to10 = Get-DecimalCagr $outcome.Revenue5 $outcome.Revenue10 5
        GMV5 = $gmv5
        GMV10 = $gmv10
        MarketShare10 = $gmv10 / $market2036
    } | Format-List
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
"Probability total: $totalProbability"
