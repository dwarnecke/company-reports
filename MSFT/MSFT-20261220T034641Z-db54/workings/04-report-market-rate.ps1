$ErrorActionPreference='Stop'

# Microsoft versus the S&P 500, July 2021 through June 2026, monthly data.
# State Street, Mind on the Market, July 16, 2026, Five-year beta table.
$stockBeta=1.12d
# Sherpl stock risk table, three-year weekly Microsoft beta versus the S&P 500 proxy.
$weeklyBetaCheck=1.06d
$parYield=.0498d
$equityPremium=.0462d
$reportingStep=.005d

foreach($estimate in @(@{Name='Five-year monthly'; Beta=$stockBeta},@{Name='Three-year weekly comparison'; Beta=$weeklyBetaCheck})){
    $unrounded=$parYield+$estimate.Beta*$equityPremium
    $marketRate=[math]::Round($unrounded/$reportingStep,0,[MidpointRounding]::AwayFromZero)*$reportingStep
    '{0}: beta {1:F2}; required return {2:P6}; market rate {3:P1}' -f $estimate.Name,$estimate.Beta,$unrounded,$marketRate
}
