# USD billions, except scenario probabilities and growth rates.
[decimal]$ltmRevenue = 745.179
[decimal]$market2026 = 5600
[decimal]$marketNominalGrowth = 0.036
$scenario = @(
    @{ Id = 'A'; Probability = [decimal]0.55; P5 = [decimal[]]@(621,176,123); P10 = [decimal[]]@(735,213,152); ExcludedUSSales = [decimal]52 }
    @{ Id = 'B'; Probability = [decimal]0.25; P5 = [decimal[]]@(660,187,133); P10 = [decimal[]]@(828,235,177); ExcludedUSSales = [decimal]75 }
    @{ Id = 'C'; Probability = [decimal]0.15; P5 = [decimal[]]@(552,169,114); P10 = [decimal[]]@(595,199,131); ExcludedUSSales = [decimal]41 }
    @{ Id = 'D'; Probability = [decimal]0.04; P5 = [decimal[]]@(574,170,116); P10 = [decimal[]]@(630,205,135); ExcludedUSSales = [decimal]45 }
    @{ Id = 'E'; Probability = [decimal]0.01; P5 = $null; P10 = $null; ExcludedUSSales = $null }
)
$ErrorActionPreference = 'Stop'
[decimal]$check = [decimal]121 / ([decimal]1.1 * [decimal]1.1)
if ($check -ne 100) { throw 'Decimal arithmetic check failed.' }
[decimal]$market2036 = $market2026
for ($year = 1; $year -le 10; $year++) { $market2036 *= 1 + $marketNominalGrowth }
[decimal]$probabilityTotal = 0
foreach ($case in $scenario) {
    $probabilityTotal += $case.Probability
    if ($null -eq $case.P5) { continue }
    [decimal]$p5 = $case.P5[0] + $case.P5[1] + $case.P5[2]
    [decimal]$p10 = $case.P10[0] + $case.P10[1] + $case.P10[2]
    [decimal]$eligibleUSSales = $case.P10[0] + $case.P10[2] - $case.ExcludedUSSales
    [pscustomobject]@{
        Id = $case.Id
        P5Revenue = $p5
        P10Revenue = $p10
        GrowthFactorToP5 = [decimal]::Round($p5 / $ltmRevenue, 3)
        GrowthFactorP5ToP10 = [decimal]::Round($p10 / $p5, 3)
        P10USCoreRetail = $eligibleUSSales
        P10MarketSize = [decimal]::Round($market2036, 1)
        P10USCoreMarketSharePct = [decimal]::Round($eligibleUSSales / $market2036 * 100, 2)
    }
}
if ($probabilityTotal -ne 1) { throw 'Probabilities must sum to 1.' }
"Probability total: $probabilityTotal"
