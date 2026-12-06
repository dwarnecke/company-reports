$ErrorActionPreference = 'Stop'
$valuePath = Join-Path $PSScriptRoot '02-model-valuation.csv'
$sensitivityPath = Join-Path $PSScriptRoot '02-model-sensitivities.csv'
$valuations = Import-Csv $valuePath
$sensitivity = Import-Csv $sensitivityPath
$growth = [decimal]0.032
$totals = [ordered]@{
    Base = [decimal]0
    Minus100bp = [decimal]0
    Plus100bp = [decimal]0
    NoNewBorrowing = [decimal]0
    Freeze = [decimal]0
}

$checks = foreach ($result in $valuations) {
    $schedulePath = Join-Path $PSScriptRoot "02-model-outcome-$($result.ID).csv"
    $schedule = @(Import-Csv $schedulePath)
    if ($schedule.Count -ne 10) { throw "Wrong period count for $($result.ID)." }
    if ([math]::Abs([decimal]$result.Comparison5) -gt [decimal]0.25 -or
        [math]::Abs([decimal]$result.Comparison10) -gt [decimal]0.25) {
        throw "Research size threshold failed for $($result.ID)."
    }
    $last = $schedule[-1]
    if ([math]::Abs([decimal]$last.Growth - $growth) -gt [decimal]0.02) {
        throw "Growth has not converged for $($result.ID)."
    }
    foreach ($period in $schedule) {
        $balance = [decimal]$period.Capital - [decimal]$period.DebtClose - [decimal]$period.OperatingEquity
        $cash = [decimal]$period.NetIncome + [decimal]$period.DA - [decimal]$period.Capex -
            [decimal]$period.DeltaWC - [decimal]$period.External + [decimal]$period.NetBorrowing
        if ([math]::Abs($balance) -gt [decimal]0.000003 -or
            [math]::Abs($cash - [decimal]$period.OwnerCF) -gt [decimal]0.000005) {
            throw "Rounded export fails to reconcile for $($result.ID) P$($period.Period)."
        }
    }
    $terminalPhysicalNet = ([decimal]$last.Capex - [decimal]$last.DA) * (1 + $growth)
    $terminalWorkingInvestment = [decimal]$last.WorkingCapital * $growth
    $terminalOther = [decimal]$result.TerminalInvestment - $terminalPhysicalNet - $terminalWorkingInvestment
    [pscustomobject][ordered]@{
        ID=$result.ID
        TerminalNetCapex=[decimal]::Round($terminalPhysicalNet, 3)
        TerminalWorkingInvestment=[decimal]::Round($terminalWorkingInvestment, 3)
        TerminalImpliedOther=[decimal]::Round($terminalOther, 3)
    }
    $caseSensitivity = $sensitivity | Where-Object ID -eq $result.ID
    foreach ($name in @($totals.Keys)) {
        $totals[$name] += [decimal]$caseSensitivity.$name * [decimal]$caseSensitivity.Probability
    }
}
$checks | Format-Table -AutoSize
[pscustomobject]$totals | Format-List
Write-Output 'All 50 exported balance and owner cash rows reconcile. All five taper and size checks passed.'
