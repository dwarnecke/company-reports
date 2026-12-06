# NTLA weigh-stage probability and economics checks.
# Units are USD millions except percentages and probabilities.
# Sources: Intellia 2026 Q3 10-Q; BioCryst 2025 10-K; Alnylam 2026 Q3 10-Q.

$ErrorActionPreference = 'Stop'

function D([string]$n) { return [decimal]::Parse($n, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { return [math]::Round([double](($n / $d) * (D '100')), 2) }

# Known arithmetic control.
$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw 'Decimal arithmetic control failed.' }

# Probabilities are direct evidence-based judgments, not rescaled outputs.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Dual franchise'; Probability=(D '0.20'); OwnerCashMargin='20%-25%' },
    [pscustomobject]@{ ID='O2'; Name='HAE franchise'; Probability=(D '0.32'); OwnerCashMargin='15%-22%' },
    [pscustomobject]@{ ID='O3'; Name='HAE niche'; Probability=(D '0.20'); OwnerCashMargin='0%-8%' },
    [pscustomobject]@{ ID='O4'; Name='ATTR rescue'; Probability=(D '0.08'); OwnerCashMargin='12%-20%' },
    [pscustomobject]@{ ID='O5'; Name='Funded reset'; Probability=(D '0.14'); OwnerCashMargin='Negative / not meaningful' },
    [pscustomobject]@{ ID='O6'; Name='Distressed exit'; Probability=(D '0.06'); OwnerCashMargin='Negative / no going concern' }
)

$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

# Implied cross-checks from the mutually exclusive outcome set.
$meaningfulHAEFranchise = $outcomes[0].Probability + $outcomes[1].Probability
$nexCommercialSuccess = $outcomes[0].Probability + $outcomes[3].Probability
$noLeadFranchise = $outcomes[4].Probability + $outcomes[5].Probability
$goingConcernSurvival = (D '1') - $outcomes[5].Probability

# Peer economics anchors. BioCryst's $243.980m license revenue is removed
# dollar-for-dollar from revenue and operating income to show its product-led
# operating margin without that unusually large 2025 license item.
$bcrxRevenue = D '874.837'
$bcrxOperatingIncome = D '340.989'
$bcrxLicenseRevenue = D '243.980'
$bcrxProductSales = D '623.151'
$bcrxProductCost = D '19.075'
$bcrxExLicenseRevenue = $bcrxRevenue - $bcrxLicenseRevenue
$bcrxExLicenseOperatingIncome = $bcrxOperatingIncome - $bcrxLicenseRevenue

$alnyRevenue9M = D '3916.209'
$alnyOperatingIncome9M = D '845.875'
$alnyProductRevenue9M = D '3500.182'
$alnyCOGS9M = D '867.531'

# Static liquidity cross-check, not a forecast or management guidance.
$ntlaUnrestrictedLiquidity = D '614.807'
$ntlaTTMCFOBurn = D '355.174'
$staticRunwayYears = $ntlaUnrestrictedLiquidity / $ntlaTTMCFOBurn

"Known test: 2 + 3 = $known"
""
"Outcome probabilities"
$outcomes | ForEach-Object { "{0} | {1} | {2} | {3}" -f $_.ID,$_.Name,$_.Probability,$_.OwnerCashMargin }
"Probability sum: $probabilitySum"
"Meaningful HAE franchise (O1+O2): $meaningfulHAEFranchise"
"Nex-z commercial success (O1+O4): $nexCommercialSuccess"
"No lead franchise (O5+O6): $noLeadFranchise"
"Going-concern survival (1-O6): $goingConcernSurvival"
""
"Peer operating and gross margin anchors"
"BioCryst 2025 reported operating margin: $(Pct $bcrxOperatingIncome $bcrxRevenue)%"
"BioCryst 2025 ex-license operating margin: $(Pct $bcrxExLicenseOperatingIncome $bcrxExLicenseRevenue)%"
"BioCryst 2025 product gross margin proxy: $(Pct ($bcrxProductSales-$bcrxProductCost) $bcrxProductSales)%"
"Alnylam 9M2026 operating margin: $(Pct $alnyOperatingIncome9M $alnyRevenue9M)%"
"Alnylam 9M2026 product gross margin: $(Pct ($alnyProductRevenue9M-$alnyCOGS9M) $alnyProductRevenue9M)%"
""
"Static NTLA unrestricted-liquidity / TTM-CFO-burn runway: $([math]::Round([double]$staticRunwayYears,3)) years (not a forecast)"
