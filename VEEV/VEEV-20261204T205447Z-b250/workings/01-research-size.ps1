$ErrorActionPreference = 'Stop'

# Revenue USD billions, effective annual revenue per deployment USD millions.
# All prospective inputs are judgment. The current product deployment proxy is
# from Veeva's November 2026 Investor Day slide 57.
$currentCustomers = [decimal]1250
$currentProductsPerCustomer = [decimal]3.58
$currentDevelopmentQualityRevenue = [decimal]1.999819
$enterpriseOrganizations = [decimal]250
$enterpriseWorkflows = [decimal]20
$otherOrganizations = [decimal]4750
$otherWorkflows = [decimal]6
$scenarios = @(
    @{ Id = 'A'; Probability = [decimal]0.55; Commercial5 = [decimal]2.45; Development5 = [decimal]4.05; Commercial10 = [decimal]3.40; Deployments10 = [decimal]13200; Yield10 = [decimal]0.500 },
    @{ Id = 'B'; Probability = [decimal]0.20; Commercial5 = [decimal]1.65; Development5 = [decimal]3.95; Commercial10 = [decimal]1.90; Deployments10 = [decimal]12400; Yield10 = [decimal]0.500 },
    @{ Id = 'C'; Probability = [decimal]0.15; Commercial5 = [decimal]2.85; Development5 = [decimal]4.85; Commercial10 = [decimal]4.60; Deployments10 = [decimal]16000; Yield10 = [decimal]0.600 },
    @{ Id = 'D'; Probability = [decimal]0.09; Commercial5 = [decimal]1.55; Development5 = [decimal]3.05; Commercial10 = [decimal]1.65; Deployments10 = [decimal]8000; Yield10 = [decimal]0.41875 },
    @{ Id = 'E'; Probability = [decimal]0.01 }
)

if ((([decimal]125 + [decimal]50 - [decimal]40) / [decimal]5) -ne [decimal]27) {
    throw 'Known decimal bridge failed.'
}
$probability = [decimal]0
foreach ($scenario in $scenarios) { $probability += $scenario.Probability }
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$market = $enterpriseOrganizations * $enterpriseWorkflows + $otherOrganizations * $otherWorkflows
$currentDeployments = $currentCustomers * $currentProductsPerCustomer
'P10 market deployments {0:N0}; current product proxy {1:N0}; current revenue per product proxy USDm {2:F3}; probability sum {3:F2}' -f $market, $currentDeployments, ($currentDevelopmentQualityRevenue*1000/$currentDeployments), $probability
'ID | Probability | P5 total | P10 total | P10 R&D and quality | Deployments | Share'
foreach ($scenario in $scenarios) {
    if ($scenario.Id -eq 'E') {
        'E | {0:F2} | n/a | n/a | n/a | n/a | n/a' -f $scenario.Probability
        continue
    }
    $p5 = $scenario.Commercial5 + $scenario.Development5
    $development10 = $scenario.Deployments10 * $scenario.Yield10 / 1000
    $p10 = $scenario.Commercial10 + $development10
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:N0} | {6:P1}' -f $scenario.Id, $scenario.Probability, $p5, $p10, $development10, $scenario.Deployments10, ($scenario.Deployments10/$market)
}
