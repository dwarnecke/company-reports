$ErrorActionPreference = 'Stop'

# Enrollment in millions, premium in USD per member-year, ancillary revenue in USD billions.
# All future company inputs and the 6% GAAP revenue gross-up are midpoint judgments.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]'0.50'; P5 = '4.65', '8700', '0.23', '27500', '0.36', '10300', '0.14'; P10 = '4.75', '11000', '0.28', '34500', '0.45', '12800', '0.18' }
    @{ Id = 'B'; Probability = [decimal]'0.20'; P5 = '5.55', '8900', '0.28', '27500', '0.40', '10300', '0.14'; P10 = '6.25', '11300', '0.35', '34500', '0.50', '12800', '0.18' }
    @{ Id = 'C'; Probability = [decimal]'0.20'; P5 = '3.85', '8100', '0.21', '26500', '0.32', '10100', '0.12'; P10 = '3.60', '9800', '0.24', '32000', '0.35', '12500', '0.12' }
    @{ Id = 'D'; Probability = [decimal]'0.08'; P5 = '3.35', '8500', '0.17', '26500', '0.27', '10300', '0.12'; P10 = '3.10', '10700', '0.16', '33000', '0.28', '12800', '0.12' }
    @{ Id = 'E'; Probability = [decimal]'0.02'; P5 = $null; P10 = $null }
)
$gaapGrossUp = [decimal]'1.06'
# CBO, Federal Subsidies for Health Insurance, July 2026, printed p. 12.
# Calendar-year average with CBO's coverage classification.
$marketP10 = [decimal]69

function Get-Revenue ([decimal[]]$inputs, [decimal]$grossUp) {
    $medicaid = $inputs[0] * $inputs[1]
    $medicare = $inputs[2] * $inputs[3]
    $marketplace = $inputs[4] * $inputs[5]
    return (($medicaid + $medicare + $marketplace) / 1000 + $inputs[6]) * $grossUp
}
if ((Get-Revenue @(1, 2000, 0, 0, 0, 0, 0) 1.5) -ne 3) {
    throw 'Revenue arithmetic check failed.'
}
$totalProbability = [decimal]0
$results = foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    if ($null -ne $outcome.P5) {
        [pscustomobject]@{
            ID = $outcome.Id
            Probability = $outcome.Probability
            RevenueP5USDbn = (Get-Revenue $outcome.P5 $gaapGrossUp).ToString('N2')
            RevenueP10USDbn = (Get-Revenue $outcome.P10 $gaapGrossUp).ToString('N2')
            MedicaidP10MembersM = $outcome.P10[0]
            MarketP10MembersM = $marketP10
            MarketShareP10 = (([decimal]$outcome.P10[0]) / $marketP10).ToString('P2')
        }
    }
}
if ($totalProbability -ne 1) {
    throw "Probabilities total $totalProbability."
}
$results | Format-Table -AutoSize
'All outcomes probability total = {0:N2}' -f $totalProbability
