# Opendoor Technologies Inc. report-stage table checks
# Amounts are USD millions except per-share values and percentages.
# Inputs are solely the refute/review-corrected valuation records.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Report-Dec([string]$Value) {
    [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

[decimal]$futureTax = (Report-Dec '1') * (Report-Dec '51') / (Report-Dec '92')
[decimal]$futureTaxPv = $futureTax / ((Report-Dec '1') + $r)

Write-Output 'Arithmetic test'
Write-Output ("2 + 3 = {0}; pass={1}" -f ((Report-Dec '2') + (Report-Dec '3')),((((Report-Dec '2') + (Report-Dec '3'))) -eq (Report-Dec '5')))

Write-Output ''
Write-Output 'Corrected valuation bridge'
Write-Output 'ID | PV explicit | PV terminal/recovery | excess assets | post-BS adjustment | unfloored equity | floored/share'
foreach ($scenario in $scenarios) {
    $id = $scenario.ID
    $base = $auditBase[$id]
    [decimal]$pvExplicit = $base.PvExplicit - $futureTaxPv
    [decimal]$unfloored = $base.UnflooredEquityValue - $futureTaxPv
    [decimal]$perShare = if ($unfloored -gt 0) {$unfloored / $dilutedShares} else {0}
    Write-Output ("{0} | {1:N12} | {2:N12} | {3:N12} | {4:N12} | {5:N12} | {6:N12}" -f $id,$pvExplicit,$base.PvTerminal,$excessAssets,$postBalanceSheetOwnerCashAdjustment,$unfloored,$perShare)
}

Write-Output ''
Write-Output 'Key-year schedules'
Write-Output 'ID | Period | Revenue | Owner cash | Owner cash margin | PV owner cash'
foreach ($scenario in $scenarios) {
    $id = $scenario.ID
    $base = $auditBase[$id]
    foreach ($period in @(1,5,10)) {
        $row = $base.Rows[$period-1]
        [decimal]$ownerCash = $row.OwnerCash
        [decimal]$pvOwnerCash = $row.PvOwnerCash
        if ($period -eq 1) {
            $ownerCash -= $futureTax
            $pvOwnerCash -= $futureTaxPv
        }
        [decimal]$margin = if ($row.Revenue -ne 0) {$ownerCash / $row.Revenue} else {0}
        Write-Output ("{0} | P{1} | {2:N12} | {3:N12} | {4:P9} | {5:N12}" -f $id,$period,$row.Revenue,$ownerCash,$margin,$pvOwnerCash)
    }
    $modelBase = ($results | Where-Object {$_.Base.Scenario.ID -eq $id}).Base
    $terminalMarginText = if ($modelBase.TerminalRevenue -ne 0) {
        '{0:P9}' -f ($modelBase.TerminalOwnerCash/$modelBase.TerminalRevenue)
    } else {
        'N/A'
    }
    Write-Output ("{0} | Terminal | {1:N12} | {2:N12} | {3} | {4:N12}" -f $id,$modelBase.TerminalRevenue,$modelBase.TerminalOwnerCash,$terminalMarginText,$modelBase.PvTerminal)
}

[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
foreach ($scenario in $scenarios) {
    $base = $auditBase[$scenario.ID]
    [decimal]$unfloored = $base.UnflooredEquityValue - $futureTaxPv
    [decimal]$perShare = if ($unfloored -gt 0) {$unfloored / $dilutedShares} else {0}
    $probabilityTotal += $scenario.Probability
    $weightedValue += $scenario.Probability * $perShare
}
Write-Output ''
Write-Output ("Probability total={0:N12}; weighted value={1:N12}" -f $probabilityTotal,$weightedValue)
