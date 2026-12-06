$ErrorActionPreference = 'Stop'

# Inputs are the Review outcome table, the Research secured-rate inputs and
# the regular-session close from Stock Analysis / S&P Global Market Intelligence.
$outcomes = @(
    @{ Name = 'Multi-Tumor Oncology'; Probability = [decimal]0.25; Value = [decimal]22.76 }
    @{ Name = 'Melanoma Franchise'; Probability = [decimal]0.45; Value = [decimal]13.54 }
    @{ Name = 'Contracted Vaccines'; Probability = [decimal]0.20; Value = [decimal]14.41 }
    @{ Name = 'Vaccine Retrenchment'; Probability = [decimal]0.07; Value = [decimal]3.23 }
    @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.03; Value = [decimal]0.00 }
)
$securedRateBeforeAmendment = [decimal]9.23
$marginReduction = [decimal]0.75
$equityPriorityAllowance = [decimal]1.00
$marketRateIncrement = [decimal]0.50
$close = [decimal]243.80
$debtCarrying = [decimal]3576
$investedCapital = [decimal]2937
$sensitivities = [ordered]@{
    'Multi-Tumor Oncology' = @(26.17,20.12,22.68,27.51)
    'Melanoma Franchise' = @(14.26,12.98,13.48,15.06)
    'Contracted Vaccines' = @(15.09,13.89,14.37,15.41)
    'Vaccine Retrenchment' = @(2.97,3.51,3.23,3.36)
    'Creditor Restructuring' = @(0,0,0,0)
}

if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Decimal check failed.' }
if ([decimal]0.60 * 80 + [decimal]0.40 * [decimal]12.50 -ne 53) { throw 'Weighted value check failed.' }

function Format-PerShare([decimal]$amount) {
    if ([math]::Abs($amount) -lt 5) {
        return [math]::Round($amount, 2, [MidpointRounding]::AwayFromZero).ToString('F2',[cultureinfo]::InvariantCulture)
    }
    return [math]::Round($amount, 0, [MidpointRounding]::AwayFromZero).ToString('F0',[cultureinfo]::InvariantCulture)
}

$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $totalProbability += $outcome.Probability
}
if ($totalProbability -ne 1) { throw 'Probabilities do not sum to one.' }

$securedRate = $securedRateBeforeAmendment - $marginReduction
$marketRate = [math]::Round(($securedRate + $equityPriorityAllowance) / $marketRateIncrement, 0, [MidpointRounding]::AwayFromZero) * $marketRateIncrement
$debtPercent = $debtCarrying / $investedCapital * 100
Write-Output ('Fair value before display rounding {0:F4}; displayed {1}' -f $weighted,(Format-PerShare $weighted))
Write-Output ('Market rate {0:F1}%; secured anchor {1:F2}%; debt share {2:F1}%; quote {3}' -f $marketRate,$securedRate,$debtPercent,(Format-PerShare $close))
foreach ($outcome in $outcomes) {
    $displaySensitivity = $sensitivities[$outcome.Name] | ForEach-Object { Format-PerShare ([decimal]$_) }
    Write-Output ('{0}|{1:F2}|{2}|{3}' -f $outcome.Name,$outcome.Probability,(Format-PerShare $outcome.Value),($displaySensitivity -join '|'))
}
