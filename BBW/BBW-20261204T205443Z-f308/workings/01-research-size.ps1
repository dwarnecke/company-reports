$ErrorActionPreference = 'Stop'
# All revenue and unit totals are in millions. Revenue per unit is in dollars.
$unitsPublished2032 = [decimal]2865
$unitGrowthAfter2032 = [decimal]0.025
$yearsAfter2032 = 4
$plushShareOfDtc = [decimal]0.90
$plushShareOfCommercial = [decimal]0.85
$commercialRevenuePerUnit = [decimal]14
$cycleSeverity = [decimal]0.08
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]0.55; Revenue5 = @(515,48,7); Revenue10 = @(565,75,10); Trend4 = 555; DtcDollarsPerUnit = 42; FranchiseSites = 220; FranchiseUnitsPerSite = 3500 }
    @{ Id = 'B'; Probability = [decimal]0.20; Revenue5 = @(575,103,12); Revenue10 = @(710,195,20); Trend4 = 665; DtcDollarsPerUnit = 44; FranchiseSites = 325; FranchiseUnitsPerSite = 4000 }
    @{ Id = 'C'; Probability = [decimal]0.20; Revenue5 = @(370,35,5); Revenue10 = @(350,35,5); Trend4 = 400; DtcDollarsPerUnit = 35; FranchiseSites = 125; FranchiseUnitsPerSite = 2600 }
)
$distressProbability = [decimal]0.05
$marketUnits = $unitsPublished2032
for ($year = 0; $year -lt $yearsAfter2032; $year++) { $marketUnits *= (1 + $unitGrowthAfter2032) }
$probabilityTotal = $distressProbability
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $directUnits = $plushShareOfDtc * $outcome.Revenue10[0] / $outcome.DtcDollarsPerUnit
    $commercialUnits = $plushShareOfCommercial * $outcome.Revenue10[1] / $commercialRevenuePerUnit
    $franchiseUnits = [decimal]$outcome.FranchiseSites * $outcome.FranchiseUnitsPerSite / 1000000
    $brandUnits = $directUnits + $commercialUnits + $franchiseUnits
    [pscustomobject]@{
        Outcome = $outcome.Id; Probability = $outcome.Probability
        TroughRevenue4 = [decimal]$outcome.Trend4 * (1 - $cycleSeverity)
        Revenue5 = $outcome.Revenue5[0] + $outcome.Revenue5[1] + $outcome.Revenue5[2]
        Revenue10 = $outcome.Revenue10[0] + $outcome.Revenue10[1] + $outcome.Revenue10[2]
        BrandPlushUnits10 = [decimal]::Round($brandUnits, 3)
        MarketPlushUnits10 = [decimal]::Round($marketUnits, 3)
        MarketSharePercent10 = [decimal]::Round(100 * $brandUnits / $marketUnits, 3)
    } | Format-List
}
if ($probabilityTotal -ne 1) { throw 'Probability sum must equal one.' }
"Distress probability: $distressProbability. Probability sum: $probabilityTotal."
