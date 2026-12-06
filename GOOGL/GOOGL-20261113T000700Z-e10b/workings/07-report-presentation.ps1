# GOOGL report-stage presentation calculations only.
# Inputs are copied from the supplied records. USD millions unless stated.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

if (((D '2') + (D '3')) -ne (D '5')) { throw 'Decimal self-test failed' }

$fyRevenue = D '402836'
$segments = @(
    [pscustomobject]@{Name='Google Services'; Revenue=D '342721'; PriorRevenue=D '304930'; OperatingIncome=D '139404'},
    [pscustomobject]@{Name='Google Cloud'; Revenue=D '58705'; PriorRevenue=D '43229'; OperatingIncome=D '13910'},
    [pscustomobject]@{Name='Other Bets'; Revenue=D '1537'; PriorRevenue=D '1648'; OperatingIncome=D '-7515'}
)

'SEGMENTS'
foreach ($segment in $segments) {
    $share = $segment.Revenue / $fyRevenue
    $growth = ($segment.Revenue / $segment.PriorRevenue) - (D '1')
    $margin = $segment.OperatingIncome / $segment.Revenue
    '{0}: share={1:P4}; growth={2:P4}; margin={3:P4}' -f $segment.Name,$share,$growth,$margin
}

$outcomes = @(
    [pscustomobject]@{Name='Platform Flywheel'; Probability=D '0.25'; Value=D '300.95'},
    [pscustomobject]@{Name='Managed Migration'; Probability=D '0.35'; Value=D '158.00'},
    [pscustomobject]@{Name='Cloud Offset'; Probability=D '0.17'; Value=D '125.14'},
    [pscustomobject]@{Name='Search Subsidy'; Probability=D '0.15'; Value=D '86.42'},
    [pscustomobject]@{Name='Dual Erosion'; Probability=D '0.08'; Value=D '27.51'}
)

[decimal]$probability = 0
[decimal]$weighted = 0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
}
"PROBABILITY=$probability"
"WEIGHTED=$weighted"
"WEIGHTED_ROUNDED=$([decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero))"

$quote = D '298.70'
$low = ($outcomes | Measure-Object -Property Value -Minimum).Minimum
$high = ($outcomes | Measure-Object -Property Value -Maximum).Maximum
"QUOTE=$quote; RANGE=$low to $high; QUOTE_WITHIN_RANGE=$($quote -ge $low -and $quote -le $high)"
