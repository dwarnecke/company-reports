[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Judgment probabilities as of November 30, 2026.
$outcomes = @(
    [pscustomobject]@{ Id = 'A'; Name = 'Selective Renewal'; Probability = [decimal]0.45 }
    [pscustomobject]@{ Id = 'B'; Name = 'Integrated Awards'; Probability = [decimal]0.20 }
    [pscustomobject]@{ Id = 'C'; Name = 'Network Erosion'; Probability = [decimal]0.20 }
    [pscustomobject]@{ Id = 'D'; Name = 'JV Reset'; Probability = [decimal]0.10 }
    [pscustomobject]@{ Id = 'E'; Name = 'Creditor Restructuring'; Probability = [decimal]0.05 }
)

$check = [decimal]0.15 + [decimal]0.35
if ($check -ne [decimal]0.50 -or $check.GetType() -ne [decimal]) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output "Decimal check passed: $check"

$total = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = $outcome.Probability
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability is out of range for outcome $($outcome.Id)."
    }
    $increment = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if (($probability % $increment) -ne [decimal]0) {
        throw "Probability is not a permitted increment for outcome $($outcome.Id)."
    }
    $total += $probability
}
if ($total -ne [decimal]1.00) {
    throw "Probabilities sum to $total."
}

$outcomes | Format-Table -AutoSize | Out-String | Write-Output
Write-Output "Total probability: $total"
