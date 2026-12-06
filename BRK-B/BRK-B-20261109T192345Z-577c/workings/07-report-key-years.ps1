# Berkshire Hathaway final-report table extraction.
# Currency inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\06-review-final.ps1" | Out-Null

function ReportPercent([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return ($Numerator / $Denominator) * [decimal]100
}

foreach ($item in $reviewFinal.Items) {
    Write-Output "`n$($item.ID) $($item.Name)"
    foreach ($period in @(1,5,10)) {
        $row = $item.Result.Rows[$period - 1]
        [pscustomobject]@{
            Period = "P$period"
            Revenue = [decimal]$row.Revenue
            OwnerCashMargin = ReportPercent ([decimal]$row.OwnerCash) ([decimal]$row.Revenue)
            OwnerCash = [decimal]$row.OwnerCash
            PresentValue = [decimal]$row.PV
        } | Format-Table -AutoSize
    }
    [pscustomobject]@{
        Period = 'Terminal'
        Revenue = [decimal]$item.Result.TerminalRevenue
        OwnerCashMargin = ReportPercent ([decimal]$item.Result.TerminalOwnerCash) ([decimal]$item.Result.TerminalRevenue)
        OwnerCash = [decimal]$item.Result.TerminalOwnerCash
        PresentValue = [decimal]$item.Result.PVTerminal
    } | Format-Table -AutoSize
}

$weightedFromRounded = [decimal]0
foreach ($entry in $parsedJson) {
    $weightedFromRounded += [decimal]$entry.probability * [decimal]$entry.fair_value
}
Write-Output ("`nProbability={0:N12}; weighted unrounded={1:N12}; weighted from displayed values={2:N12}" -f $probabilitySum,$reviewFinal.Weighted,$weightedFromRounded)
