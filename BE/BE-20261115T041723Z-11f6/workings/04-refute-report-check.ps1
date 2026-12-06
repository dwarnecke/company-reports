$ErrorActionPreference = 'Stop'

# Checks contradictions in the delivered Model-stage document. USD millions.
[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne [decimal]5) { throw 'Decimal control failed.' }

$reportedRows = @(
    [pscustomobject]@{Row='O2 P2'; NI=[decimal]969.4; DA=[decimal]118.1; Capex=[decimal]360.9; WC=[decimal]65.4; Other=[decimal]32.7; Borrow=[decimal]330.7; ReportedOCF=[decimal]957.7},
    [pscustomobject]@{Row='O3 P1'; NI=[decimal]214.5; DA=[decimal]72.8; Capex=[decimal]145.6; WC=[decimal]-98.1; Other=[decimal]-80.0; Borrow=[decimal]-102.5; ReportedOCF=[decimal]207.3},
    [pscustomobject]@{Row='O4 P1'; NI=[decimal]-360.3; DA=[decimal]65.6; Capex=[decimal]78.7; WC=[decimal]-363.3; Other=[decimal]-224.0; Borrow=[decimal]-557.1; ReportedOCF=[decimal]-334.2}
)

Write-Output "Decimal test: $control"
Write-Output "OWNER-CASH IDENTITIES IN DELIVERED TABLES"
@($reportedRows | ForEach-Object {
    [decimal]$recomputed=$_.NI+$_.DA-$_.Capex-$_.WC-$_.Other+$_.Borrow
    [pscustomobject]@{Row=$_.Row;Reported=$_.ReportedOCF;Recomputed=$recomputed;Error=$_.ReportedOCF-$recomputed}
}) | Format-Table -AutoSize

[decimal]$displayedWeighted = [decimal]0.35*[decimal]53.33 +
    [decimal]0.40*[decimal]22.61 + [decimal]0.15*[decimal]6.53 +
    [decimal]0.07*[decimal]0 + [decimal]0.03*[decimal]0
[decimal]$weighWeighted = [decimal]0.28*[decimal]53.33 +
    [decimal]0.42*[decimal]22.61 + [decimal]0.20*[decimal]6.53 +
    [decimal]0.08*[decimal]0 + [decimal]0.02*[decimal]0
Write-Output "`nPROBABILITY TABLE CHECK"
[pscustomobject]@{
    DeliveredTableArithmetic=[math]::Round($displayedWeighted,2)
    AuthoritativeWeighTableArithmetic=[math]::Round($weighWeighted,2)
    DeliveredStatedWeightedValue=[decimal]25.73
} | Format-List

[decimal]$guidanceMidpoint=[decimal]4500
[decimal]$q3Annualized=[decimal]4943.348
$period1Revenue=@(
    [pscustomobject]@{ID='O1';Revenue=[decimal]6271.000},
    [pscustomobject]@{ID='O2';Revenue=[decimal]5674.000},
    [pscustomobject]@{ID='O3';Revenue=[decimal]3638.950},
    [pscustomobject]@{ID='O4';Revenue=[decimal]2623.400},
    [pscustomobject]@{ID='O5';Revenue=[decimal]2207.500}
)
Write-Output "PERIOD-1 REVENUE CHECK"
@($period1Revenue | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID;Revenue=$_.Revenue
        VsGuidanceMidpointPct=[math]::Round([decimal]100*($_.Revenue/$guidanceMidpoint-[decimal]1),1)
        VsQ3AnnualizedPct=[math]::Round([decimal]100*($_.Revenue/$q3Annualized-[decimal]1),1)
    }
}) | Format-Table -AutoSize
