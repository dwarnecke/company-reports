$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Report-only mechanical views from the existing model drivers. No assumptions
# or source inputs are changed.
$discarded = . "$PSScriptRoot\03-model-dcf.ps1" 6>&1

$finalRate = [decimal]0.0929
$minus100 = [decimal]0.0829
$plus100 = [decimal]0.1029

function Margin([decimal]$Cash, [decimal]$Revenue) {
    if ($Revenue -eq 0) { return $null }
    return $Cash / $Revenue
}

$probabilityTotal = [decimal]0
$weighted = [decimal]0

'SENSITIVITIES'
foreach ($scenario in $scenarios) {
    $base = Get-ScenarioModel -Scenario $scenario -DiscountRate $finalRate -ZeroNetBorrowing $false
    $low = Get-ScenarioModel -Scenario $scenario -DiscountRate $minus100 -ZeroNetBorrowing $false
    $high = Get-ScenarioModel -Scenario $scenario -DiscountRate $plus100 -ZeroNetBorrowing $false
    $zero = Get-ScenarioModel -Scenario $scenario -DiscountRate $finalRate -ZeroNetBorrowing $true
    $probabilityTotal += [decimal]$scenario.Probability
    $weighted += [decimal]$scenario.Probability * [decimal]$base.PerShare
    '{0} Base={1:F9} Minus100={2:F9} Plus100={3:F9} ZeroBorrow={4:F9}' -f $scenario.ID,$base.PerShare,$low.PerShare,$high.PerShare,$zero.PerShare
}
'ProbabilityTotal={0:F12}; Weighted={1:F9}' -f $probabilityTotal,$weighted

'KEY_YEARS'
foreach ($scenario in $scenarios) {
    $model = Get-ScenarioModel -Scenario $scenario -DiscountRate $finalRate -ZeroNetBorrowing $false
    foreach ($index in @(0,4,9)) {
        $row = $model.Rows[$index]
        $margin = Margin -Cash $row.OwnerCash -Revenue $row.Revenue
        $marginText = if ($null -eq $margin) {'NM'} else {'{0:F9}' -f $margin}
        '{0} P{1} Revenue={2:F6} Margin={3} OCF={4:F6} PV={5:F6}' -f $scenario.ID,$row.Period,$row.Revenue,$marginText,$row.OwnerCash,$row.PV
    }
    if ($null -eq $model.Terminal) {
        '{0} Terminal Revenue=0 Margin=NM OCF=0 TerminalPV=0' -f $scenario.ID
    } else {
        $tm = Margin -Cash $model.Terminal.OwnerCash -Revenue $model.Terminal.Revenue
        '{0} Terminal Revenue={1:F6} Margin={2:F9} OCF={3:F6} TerminalPV={4:F6}' -f $scenario.ID,$model.Terminal.Revenue,$tm,$model.Terminal.OwnerCash,$model.TerminalPV
    }
}
