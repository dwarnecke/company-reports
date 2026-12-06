# Scenario inputs are research judgments. Counts are thousands and spend is USD millions per organization per year.
$marketBaseMillions = [decimal]5
$marketGrowthFactor = [decimal]1.02
$marketYears = 10
$ttmRevenue = [decimal]39387 * [decimal]1.0801 / 1000
$outcomes = @(
    @{ID='A'; P=[decimal]0.55; P5=@(36,'1.55',99,'0.030','9.2'); P10=@(43,'1.80',117,'0.048',12)},
    @{ID='B'; P=[decimal]0.20; P5=@(39,'1.61',110,'0.042','10.6'); P10=@(54,'1.69',171,'0.050','24.2')},
    @{ID='C'; P=[decimal]0.15; P5=@(30,'1.24',85,'0.033',9); P10=@(25,'1.44',65,'0.047',12)},
    @{ID='D'; P=[decimal]0.09; P5=@(33,'1.37',92,'0.035','6.6'); P10=@(36,'1.52',104,'0.050','9.1')},
    @{ID='E'; P=[decimal]0.01; P5=$null; P10=$null}
)
$totalProbability = [decimal]0
$market = $marketBaseMillions
for ($year = 1; $year -le $marketYears; $year++) { $market *= $marketGrowthFactor }
'2036 addressable organizations in millions, before rounding: {0:N3}' -f $market
'TTM baseline revenue in USD billions: {0:N3}' -f $ttmRevenue
'| ID | Probability | P5 revenue $bn | P10 revenue $bn | P10 market accounts | P10 SAP accounts | P10 account share | P10 matched revenue $bn |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.P
    if ($null -eq $outcome.P5) {
        '| {0} | {1:N2} | n/a | n/a | n/a | n/a | n/a | n/a |' -f $outcome.ID, $outcome.P
        continue
    }
    $early = $outcome.P5
    $late = $outcome.P10
    $p5 = [decimal]$early[0] * [decimal][string]$early[1] + [decimal]$early[2] * [decimal][string]$early[3] + [decimal][string]$early[4]
    $scope10 = [decimal]$late[0] * [decimal][string]$late[1] + [decimal]$late[2] * [decimal][string]$late[3]
    $p10 = $scope10 + [decimal][string]$late[4]
    $paid = [decimal]$late[0] + [decimal]$late[2]
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N1}m | {5:N0}k | {6:P1} | {7:N2} |' -f $outcome.ID, $outcome.P, $p5, $p10, $market, $paid, ($paid / ($market * 1000)), $scope10
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities must sum to one' }
'Total probability: {0:N2}' -f $totalProbability

