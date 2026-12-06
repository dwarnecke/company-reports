$ErrorActionPreference = 'Stop'

# Presentation calculations for the MOH final report.
# Inputs are copied from the reconciled records. USD millions except per share.
$smoke = [decimal]7 / [decimal]4
if ($smoke -ne [decimal]1.75) { throw 'Decimal arithmetic smoke test failed.' }

$totalRevenue2025 = [decimal]45426
$segments = @(
    [pscustomobject]@{Name='Medicaid'; Revenue2025=[decimal]32240; Revenue2024=[decimal]30579; Profit2025=[decimal]2652}
    [pscustomobject]@{Name='Medicare'; Revenue2025=[decimal]6235; Revenue2024=[decimal]5542; Profit2025=[decimal]475}
    [pscustomobject]@{Name='Marketplace'; Revenue2025=[decimal]4487; Revenue2024=[decimal]2506; Profit2025=[decimal]423}
    [pscustomobject]@{Name='Other'; Revenue2025=[decimal]177; Revenue2024=[decimal]81; Profit2025=[decimal]23}
)

foreach ($segment in $segments) {
    $share = $segment.Revenue2025 / $totalRevenue2025
    $growth = $segment.Revenue2025 / $segment.Revenue2024 - [decimal]1
    $margin = $segment.Profit2025 / $segment.Revenue2025
    Write-Output ('{0}: share {1:P2}; revenue growth {2:P2}; segment margin {3:P2}' -f $segment.Name,[double]$share,[double]$growth,[double]$margin)
}

$outcomes = @(
    [pscustomobject]@{Name='Rate repair'; Probability=[decimal]'0.44'; Value=[decimal]'110.89'}
    [pscustomobject]@{Name='Backlog compounding'; Probability=[decimal]'0.20'; Value=[decimal]'141.02'}
    [pscustomobject]@{Name='Policy downsizing'; Probability=[decimal]'0.22'; Value=[decimal]'88.19'}
    [pscustomobject]@{Name='Cost squeeze'; Probability=[decimal]'0.12'; Value=[decimal]'13.85'}
    [pscustomobject]@{Name='Capital break'; Probability=[decimal]'0.02'; Value=[decimal]'0.00'}
)
$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probability total failed.' }
if ([decimal]::Round($weightedValue,2) -ne [decimal]'98.06') { throw 'Weighted value failed.' }

$quote = [decimal]'209.49'
$rangeHigh = ($outcomes | Measure-Object -Property Value -Maximum).Maximum
$rangeLow = ($outcomes | Measure-Object -Property Value -Minimum).Minimum
$quoteAboveHigh = $quote - $rangeHigh
Write-Output ('Probability total {0:N12}; weighted value {1:N4}; whole-dollar report value {2:N0}' -f [double]$probabilityTotal,[double]$weightedValue,[double]$weightedValue)
Write-Output ('Quote {0:N2}; modeled range {1:N2} to {2:N2}; quote above high {3:N2}' -f [double]$quote,[double]$rangeLow,[double]$rangeHigh,[double]$quoteAboveHigh)
