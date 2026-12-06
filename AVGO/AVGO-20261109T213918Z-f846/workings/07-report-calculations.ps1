$ErrorActionPreference = 'Stop'

# Report-only extraction from the completed AVGO valuation model. Currency is
# USD millions except per-share values. This file changes no model input.

[decimal]$smoke = [decimal]2 + [decimal]3
if ($smoke -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }
$null = . "$PSScriptRoot\03-model-dcf.ps1"

function Get-ReportDiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

Write-Output ('Known check: {0}' -f $smoke)
Write-Output 'VALUATION_BRIDGE'
Write-Output 'Outcome|PV explicit/pre-event|PV terminal/common recovery|Excess assets|Equity value|Per share'
foreach ($o in $outcomes) {
    $m = $results[$o.Id].Base
    [decimal]$pvTerminal = if ($m.TerminalValue -ne 0) { $m.TerminalValue / (Get-ReportDiscountFactor $r 10) } else { [decimal]0 }
    [decimal]$pvExplicit = $m.PvFuture - $pvTerminal
    Write-Output ('{0}|{1:N9}|{2:N9}|{3:N9}|{4:N9}|{5:N9}' -f $o.Name,$pvExplicit,$pvTerminal,$excessAssets,$m.Equity,$m.PerShare)
}

Write-Output 'KEY_YEARS'
foreach ($o in $outcomes) {
    $m = $results[$o.Id].Base
    Write-Output ('OUTCOME|{0}' -f $o.Name)
    Write-Output 'Metric|P1|P5|P10|Terminal'
    $key = @($m.Rows[0],$m.Rows[4],$m.Rows[9])
    $terminalRevenue = if ($null -ne $m.Terminal) { $m.Terminal.Revenue } else { [decimal]0 }
    $terminalOwnerCash = if ($null -ne $m.Terminal) { $m.Terminal.OwnerCash } else { [decimal]0 }
    $terminalOwnerMargin = if ($terminalRevenue -ne 0) { $terminalOwnerCash / $terminalRevenue } else { [decimal]0 }
    [decimal]$terminalPv = if ($m.TerminalValue -ne 0) { $m.TerminalValue / (Get-ReportDiscountFactor $r 10) } else { [decimal]0 }
    $revenues = @($key[0].Revenue,$key[1].Revenue,$key[2].Revenue,$terminalRevenue)
    [decimal]$ownerMarginP1 = if ($key[0].Revenue -ne 0) { $key[0].OwnerCash/$key[0].Revenue } else { [decimal]0 }
    [decimal]$ownerMarginP5 = if ($key[1].Revenue -ne 0) { $key[1].OwnerCash/$key[1].Revenue } else { [decimal]0 }
    [decimal]$ownerMarginP10 = if ($key[2].Revenue -ne 0) { $key[2].OwnerCash/$key[2].Revenue } else { [decimal]0 }
    $ownerMargins = @($ownerMarginP1,$ownerMarginP5,$ownerMarginP10,$terminalOwnerMargin)
    $ownerCash = @($key[0].OwnerCash,$key[1].OwnerCash,$key[2].OwnerCash,$terminalOwnerCash)
    [decimal]$pvP1 = $key[0].OwnerCash/(Get-ReportDiscountFactor $r 1)
    [decimal]$pvP5 = $key[1].OwnerCash/(Get-ReportDiscountFactor $r 5)
    [decimal]$pvP10 = $key[2].OwnerCash/(Get-ReportDiscountFactor $r 10)
    $presentValues = @($pvP1,$pvP5,$pvP10,$terminalPv)
    Write-Output ('Revenue|{0:N9}|{1:N9}|{2:N9}|{3:N9}' -f $revenues[0],$revenues[1],$revenues[2],$revenues[3])
    Write-Output ('Owner margin|{0:P9}|{1:P9}|{2:P9}|{3:P9}' -f $ownerMargins[0],$ownerMargins[1],$ownerMargins[2],$ownerMargins[3])
    Write-Output ('Owner cash|{0:N9}|{1:N9}|{2:N9}|{3:N9}' -f $ownerCash[0],$ownerCash[1],$ownerCash[2],$ownerCash[3])
    Write-Output ('Present value|{0:N9}|{1:N9}|{2:N9}|{3:N9}' -f $presentValues[0],$presentValues[1],$presentValues[2],$presentValues[3])
}

Write-Output 'DISCOUNT_FACTORS'
1..10 | ForEach-Object { Write-Output ('P{0}|{1:N12}' -f $_,(Get-ReportDiscountFactor $r $_)) }

Write-Output 'CHECKS'
[decimal]$probabilityCheck = 0
[decimal]$weightedCheck = 0
foreach ($o in $outcomes) {
    $probabilityCheck += $o.Probability
    $weightedCheck += $o.Probability * $results[$o.Id].Base.PerShare
    Write-Output ('{0}|{1:N9}' -f $o.Name,$results[$o.Id].Base.PerShare)
}
Write-Output ('Probability|{0:N12}' -f $probabilityCheck)
Write-Output ('Weighted|{0:N12}' -f $weightedCheck)
