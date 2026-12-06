$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name = 'Workflow Retention'; Probability = [decimal]'0.55'; Value = [decimal]'385.02'; Sensitivities = @('452.22', '335.49', '368.18', '374.70') }
    @{ Name = 'Paid AI Platform'; Probability = [decimal]'0.20'; Value = [decimal]'547.57'; Sensitivities = @('660.27', '466.86', '519.63', '513.15') }
    @{ Name = 'Workflow Displacement'; Probability = [decimal]'0.20'; Value = [decimal]'205.64'; Sensitivities = @('232.20', '184.91', '194.83', '191.88') }
    @{ Name = 'Supplier Squeeze'; Probability = [decimal]'0.04'; Value = [decimal]'298.39'; Sensitivities = @('346.96', '262.16', '282.59', '282.30') }
    @{ Name = 'Creditor Restructuring'; Probability = [decimal]'0.01'; Value = [decimal]'0.00'; Sensitivities = @('0.00', '0.00', '0.00') }
)
$fiscalRevenue = [decimal]23769
$segments = @(
    @{ Name = 'Digital Media'; CurrentRevenue = [decimal]17649; PriorRevenue = [decimal]15864 }
    @{ Name = 'Digital Experience'; CurrentRevenue = [decimal]5864; PriorRevenue = [decimal]5366 }
    @{ Name = 'Publishing and Advertising'; CurrentRevenue = [decimal]256; PriorRevenue = [decimal]275 }
)
$carryingDebt = [decimal]6363
$investedCapital = [decimal]13488
$close = [decimal]'226.43'

$knownFactor = [decimal]'1.25' * [decimal]'1.25'
if ([decimal]100 / $knownFactor -ne [decimal]64) {
    throw 'Decimal arithmetic check failed.'
}

function Format-PerShare([decimal]$Amount) {
    if ([math]::Abs($Amount) -lt [decimal]5) {
        return $Amount.ToString('F2')
    }
    return $Amount.ToString('F0')
}

$weightedValue = [decimal]0
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probabilityTotal += $outcome.Probability
    $sensitivities = foreach ($value in $outcome.Sensitivities) {
        Format-PerShare ([decimal]$value)
    }
    '{0} | {1:F2} | {2} | {3}' -f $outcome.Name, $outcome.Probability, (Format-PerShare $outcome.Value), ($sensitivities -join ' | ')
}
if ($probabilityTotal -ne [decimal]1) {
    throw 'Outcome probabilities do not sum to one.'
}

'Weighted value: {0} (report: {1})' -f $weightedValue, (Format-PerShare $weightedValue)
'Regular-session close: {0} (report: {1})' -f $close, (Format-PerShare $close)
'Debt share of invested capital: {0:P1}' -f ($carryingDebt / $investedCapital)

foreach ($segment in $segments) {
    $revenueShare = $segment.CurrentRevenue / $fiscalRevenue
    $revenueGrowth = $segment.CurrentRevenue / $segment.PriorRevenue - [decimal]1
    '{0} | Revenue share {1:P1} | Revenue growth {2:P1}' -f $segment.Name, $revenueShare, $revenueGrowth
}
