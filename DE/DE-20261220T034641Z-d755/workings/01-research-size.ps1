$baseRevenue = 47.704
$baseEquipmentSales = 41.292
$prospectusNewEquipmentMarket = 337.3
$scopeAdjustment = -47.3
$substitutionSpending = 110.0
$market0 = $prospectusNewEquipmentMarket + $scopeAdjustment + $substitutionSpending
$history = @(
    @{ Year=2013; Revenue=37.795 },
    @{ Year=2016; Revenue=26.644 },
    @{ Year=2021; Revenue=44.024 },
    @{ Year=2023; Revenue=61.251 }
)
$outcomes = @(
    @{ Id='A'; ProbabilityBp=5000; Revenue5=58; Revenue10=65; Equipment10=56; Market10=580 },
    @{ Id='B'; ProbabilityBp=2000; Revenue5=65; Revenue10=81; Equipment10=70; Market10=610 },
    @{ Id='C'; ProbabilityBp=1500; Revenue5=54; Revenue10=56; Equipment10=48; Market10=580 },
    @{ Id='D'; ProbabilityBp=1000; Revenue5=64; Revenue10=77; Equipment10=66; Market10=620 },
    @{ Id='E'; ProbabilityBp=400; Revenue5=49; Revenue10=52; Equipment10=44; Market10=530 },
    @{ Id='F'; ProbabilityBp=100 }
)

function Get-CagrPct($start, $finish, $years) {
    [math]::Round(100 * ([math]::Pow($finish / $start, 1.0 / $years) - 1), 2)
}

$probabilityTotal = ($outcomes | ForEach-Object { $_.ProbabilityBp } | Measure-Object -Sum).Sum
if ($probabilityTotal -ne 10000) { throw "Outcome probabilities sum to $probabilityTotal basis points." }
"Probability total: $($probabilityTotal / 10000)"
"Base equipment-market proxy (USD bn): $market0"
$history | ForEach-Object {
    [pscustomobject]@{ StartYear=$_.Year; EndYear=2026; GroupRevenueCagrPct=(Get-CagrPct $_.Revenue $baseRevenue (2026 - $_.Year)) }
} | Format-Table -AutoSize

$outcomes | Where-Object { $_.ContainsKey('Revenue5') } | ForEach-Object {
    [pscustomobject]@{
        ID = $_.Id
        GroupCagr0To5Pct = Get-CagrPct $baseRevenue $_.Revenue5 5
        GroupCagr0To10Pct = Get-CagrPct $baseRevenue $_.Revenue10 10
        GroupCagr5To10Pct = Get-CagrPct $_.Revenue5 $_.Revenue10 5
        MarketCagrPct = Get-CagrPct $market0 $_.Market10 10
        Share0Pct = [math]::Round(100 * $baseEquipmentSales / $market0, 2)
        Share10Pct = [math]::Round(100 * $_.Equipment10 / $_.Market10, 2)
    }
} | Format-Table -AutoSize
