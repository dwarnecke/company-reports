$ErrorActionPreference = 'Stop'

# All revenue inputs are judgment, USD billions. Core includes currently marketed
# products other than sales attributable to the four named launch actives.
$cases = @(
    @{ ID='A'; Probability=0.25d; Core5=3.30d; Launch5=1.20d; Core10=3.60d; Launch10=1.70d }
    @{ ID='B'; Probability=0.10d; Core5=2.90d; Launch5=1.20d; Core10=3.05d; Launch10=1.70d }
    @{ ID='C'; Probability=0.25d; Core5=3.20d; Launch5=0.30d; Core10=3.45d; Launch10=0.40d }
    @{ ID='D'; Probability=0.25d; Core5=2.85d; Launch5=0.30d; Core10=2.80d; Launch10=0.40d }
    @{ ID='E'; Probability=0.15d }
)
$industryPeakToTrough = 0.11d
$market2025 = 68.825d     # January 2026 AgbioInvestor estimate, ex-manufacturer
$marketNominalGrowth = 0.025d
$marketYears = 11
$cropProtectionRevenueFraction = 0.93d
$market2024TonnesMillions = 3.92d
$market2024KgPerHectare = 2.49d
$annualPhysicalGrowth = 0.012d
$annualCroplandGrowth = 0.004d
$physicalYears = 12

function Get-Compounded([decimal]$base, [decimal]$rate, [int]$years) {
    [decimal]$result = $base
    for ($year = 0; $year -lt $years; $year++) { $result *= (1d + $rate) }
    return $result
}

if ((Get-Compounded 100d 0.1d 2) -ne 121d) { throw 'Decimal compounding check failed' }
$market10 = Get-Compounded $market2025 $marketNominalGrowth $marketYears
$tonnes10 = Get-Compounded $market2024TonnesMillions $annualPhysicalGrowth $physicalYears
$area10 = Get-Compounded ($market2024TonnesMillions * 1000d / $market2024KgPerHectare) $annualCroplandGrowth $physicalYears
'2036 market: USD {0:N2}bn, {1:N2}m tonnes of active ingredients, {2:N0}m cropland hectares' -f $market10, $tonnes10, $area10
[decimal]$probability = 0
foreach ($case in $cases) {
    $probability += $case.Probability
    if ($case.ContainsKey('Core5')) {
        $revenue5 = ($case.Core5 + $case.Launch5) * (1d - $industryPeakToTrough)
        $revenue10 = $case.Core10 + $case.Launch10
        $share10 = 100d * $revenue10 * $cropProtectionRevenueFraction / $market10
        '{0}: p={1:N2}, P5 USD {2:N3}bn, P10 USD {3:N2}bn, crop-protection revenue share {4:N2}%' -f $case.ID, $case.Probability, $revenue5, $revenue10, $share10
    } else {
        '{0}: p={1:N2}, creditor-led restructuring' -f $case.ID, $case.Probability
    }
}
if ($probability -ne 1d) { throw 'Probabilities must sum to one' }
