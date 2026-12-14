$ErrorActionPreference = 'Stop'

# Outcomes and displayed values from the final review table, in USD per common share.
$outcomes = @(
    @{ Name='Staged ISR'; Probability=0.40D; Value=0.74D }
    @{ Name='Hub Economics Fail'; Probability=0.20D; Value=0.56D }
    @{ Name='Sweetwater Opens'; Probability=0.15D; Value=1.51D }
    @{ Name='Conversion Commissioned'; Probability=0.10D; Value=0.87D }
    @{ Name='Roughrider Produces'; Probability=0.07D; Value=0.53D }
    @{ Name='Balance Sheet Break'; Probability=0.03D; Value=0.00D }
    @{ Name='Alto Paraná Partnered'; Probability=0.05D; Value=0.71D }
)
$treasury = 0.0493D
$equityRiskPremium = 0.0462D
$systematicExposure = 1.4D
$rateIncrement = 0.005D

if (0.25D * 4D -ne 1D) { throw 'Known weighted calculation failed.' }
$probabilities = 0D
$weighted = 0D
foreach ($outcome in $outcomes) {
    $probabilities += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
}
if ($probabilities -ne 1D) { throw 'Probabilities fail to sum to one.' }

# The exposure judgment reflects spot-linked commodity receipts and fixed operating outlays,
# tempered by the debt-free balance sheet. The outcome weights cover project-specific risk.
$marketRateBeforeRounding = $treasury + $systematicExposure * $equityRiskPremium
$marketRate = [Math]::Round($marketRateBeforeRounding / $rateIncrement, 0, [MidpointRounding]::AwayFromZero) * $rateIncrement
'Weighted per-share value {0:F4}, displayed {0:F2}' -f $weighted
'Market return {0:P1}, set before retrieving the close' -f $marketRate

# Growth and margin use the annual segment amounts as recorded in the investigation.
$corporateRevenue = 37.250D
$corporatePriorRevenue = 66.837D
$corporateIncome = -14.204D
'Corporate revenue growth {0:P1}, operating margin {1:P1}' -f ($corporateRevenue / $corporatePriorRevenue - 1D),($corporateIncome / $corporateRevenue)

