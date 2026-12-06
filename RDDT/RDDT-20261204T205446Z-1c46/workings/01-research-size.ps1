param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
# Middle-case inputs. Users are average daily uniques in millions.
# Ad yields are annual US dollars per daily unique. Other revenue is USD millions.
$scenarios = @(
    @{ Id = 'A'; Probability = [decimal]0.50; Period5 = 56,62,79,19.2,180; Period10 = 63,75,102,28,250 }
    @{ Id = 'B'; Probability = [decimal]0.20; Period5 = 67,71,148,21.5,200; Period10 = 80,93,235,35.5,400 }
    @{ Id = 'C'; Probability = [decimal]0.25; Period5 = 43,48,45,14.5,120; Period10 = 38,49,37,15,100 }
    @{ Id = 'D'; Probability = [decimal]0.04; Period5 = 53,57,72,20.5,550; Period10 = 57,72,93,28,1400 }
)
$failureProbability = [decimal]0.01
$market2026 = [decimal]1300  # USD billions, WPP Media June 2026
$nominalMarketGrowth = [decimal]0.045
$periods = 10
$internetUsers2036Millions = [decimal]7600  # reach cross-check, not ad market share

function Get-AdRevenue([decimal[]]$Inputs) {
    $Inputs[0] * $Inputs[1] + $Inputs[2] * $Inputs[3]
}
if ((Get-AdRevenue @(2,3,4,5,6)) -ne [decimal]26) { throw 'Ad revenue calculation failed.' }
$probabilities = $failureProbability
$market2036 = $market2026
for ($period = 0; $period -lt $periods; $period++) { $market2036 *= 1 + $nominalMarketGrowth }

$table = @('| ID | P5 revenue (USD B) | P10 revenue (USD B) | P10 ad revenue (USD B) | P10 worldwide ad value share | P10 DAU (M) | P10 broad online reach proxy |',
    '|---|---:|---:|---:|---:|---:|---:|')
foreach ($scenario in $scenarios) {
    $probabilities += $scenario.Probability
    $p5 = [decimal[]]$scenario.Period5
    $p10 = [decimal[]]$scenario.Period10
    $ad10 = Get-AdRevenue $p10
    $users10 = $p10[0] + $p10[2]
    $table += '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:P3} | {5} | {6:P2} |' -f $scenario.Id, (
        ((Get-AdRevenue $p5) + $p5[4]) / 1000), (($ad10 + $p10[4]) / 1000), ($ad10 / 1000), (
        $ad10 / 1000 / $market2036), $users10, ($users10 / $internetUsers2036Millions)
}
if ($probabilities -ne [decimal]1) { throw 'Probabilities must total one.' }
$table
'2036 comparable advertising revenue (USD billions): {0:F3}' -f $market2036
'Probability sum: {0:F2}' -f $probabilities
if ($WriteTable) { $table | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '01-research-size-check.md') }
