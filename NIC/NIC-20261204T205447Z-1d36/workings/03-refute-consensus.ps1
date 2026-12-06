param([string]$AuditOutput = (Join-Path $PSScriptRoot '03-refute-recompute.txt'))

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Tenet Investing, Nicolet earnings forecast, December 3 snapshot, retrieved December 4, 2026.
# December quarter and annual reference tables, USD millions except per-share EPS.
$shares = 21.397385d
$q4Revenue = 176.7d
$q4StreetEps = 3.27d
$revenue2027 = 718.3d
$revenue2028 = 743.1d
$streetEps2027 = 13.71d
$streetEps2028 = 14.49d
$vendorNetIncome = 187.5d, 210.7d, 223.4d
$vendorEps = 12.18d, 13.71d, 14.49d
# MarketScreener annual and quarterly Projected Income Statement, retrieved December 4.
$marketQuarter4Income2026 = 69.42d
$marketQuarter4Income2027 = 74.29d
$marketIncome2027 = 287.3d
$marketIncome2028 = 292.8d
$weights = @{ A = 0.55d; B = 0.25d; C = 0.15d }

$quarterRemainder = 27d / 92d
$year2027ThroughPeriod1 = 338d / 365d
$year2027InPeriod2 = 27d / 365d
$year2028ThroughPeriod2 = 339d / 366d
$periods = @{
    1 = @{
        Revenue = $quarterRemainder * $q4Revenue + $year2027ThroughPeriod1 * $revenue2027
        Eps = $quarterRemainder * $q4StreetEps + $year2027ThroughPeriod1 * $streetEps2027
        OtherIncome = $quarterRemainder * $marketQuarter4Income2026 + $marketIncome2027 - $quarterRemainder * $marketQuarter4Income2027
    }
    2 = @{
        Revenue = $year2027InPeriod2 * $revenue2027 + $year2028ThroughPeriod2 * $revenue2028
        Eps = $year2027InPeriod2 * $streetEps2027 + $year2028ThroughPeriod2 * $streetEps2028
        OtherIncome = $quarterRemainder * $marketQuarter4Income2027 + $year2028ThroughPeriod2 * $marketIncome2028
    }
}

if ((2d * 3d + 4d) / 5d -ne 2d) { throw 'Known decimal test failed.' }
$culture = [System.Globalization.CultureInfo]::InvariantCulture
function Number([decimal]$value) { $value.ToString('0.000000', $culture) }
function Emit([object[]]$values) {
    ($values | ForEach-Object { if ($_ -is [decimal]) { Number $_ } else { $_ } }) -join '|'
}

$annual = @{}
foreach ($line in Get-Content -LiteralPath $AuditOutput) {
    if ($line -notmatch '^annual\|[ABC]\|[12]\.0+\|') { continue }
    $fields = $line.Split('|')
    $period = [int][decimal]::Parse($fields[2], $culture)
    $annual["$($fields[1])$period"] = @{
        Revenue = [decimal]::Parse($fields[3], $culture)
        NetIncome = [decimal]::Parse($fields[9], $culture)
    }
}

for ($i = 0; $i -lt $vendorEps.Count; $i++) {
    Emit @('vendor-implied-shares', (2026 + $i), ($vendorNetIncome[$i] / $vendorEps[$i]))
}
$continuationProbability = $weights.A + $weights.B + $weights.C
foreach ($period in 1, 2) {
    $base = $annual["A$period"]
    $estimate = $periods[$period]
    $impliedIncome = $estimate.Eps * $shares
    $expectedRevenue = 0d
    $expectedIncome = 0d
    foreach ($id in 'A', 'B', 'C') {
        $expectation = $annual["$id$period"]
        $expectedRevenue += $weights[$id] * $expectation.Revenue
        $expectedIncome += $weights[$id] * $expectation.NetIncome
    }
    Emit @('consensus-street-implied', $period, $estimate.Revenue, $impliedIncome, $estimate.Eps)
    Emit @('consensus-other-net-income', $period, 'NC', $estimate.OtherIncome, ($estimate.OtherIncome / $shares))
    Emit @('model-A', $period, $base.Revenue, $base.NetIncome, ($base.NetIncome / $shares))
    Emit @('model-A-B-C-weighted-contribution', $period, $expectedRevenue, $expectedIncome, ($expectedIncome / $shares))
    Emit @('model-weighted-if-going-concern', $period, ($expectedRevenue / $continuationProbability), ($expectedIncome / $continuationProbability), ($expectedIncome / $continuationProbability / $shares))
    $gap = $impliedIncome - $base.NetIncome
    $scale = ($estimate.Revenue - $base.Revenue) * $base.NetIncome / $base.Revenue
    Emit @('gap-street-less-A', $period, $gap, 'NC', $scale, 'NC', ($gap - $scale))
    Emit @('gap-other-net-income-less-A', $period, ($estimate.OtherIncome - $base.NetIncome), 'NC', 'NC', 'NC')
}
