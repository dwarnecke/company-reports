[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
# MarketScreener, Projected Income Statement, retrieved 2026-12-04. USD millions.
$vendor = @{
    FY27Revenue = [decimal]1343; FY27Income = [decimal]-67.36
    FY28Revenue = [decimal]1762; FY28Income = [decimal]51.5
    Q426Revenue = [decimal]282.7; Q426Income = [decimal]-19.81
    Q427Revenue = [decimal]385.1; Q427Income = [decimal]-7.412
    Q1to3FY27Revenue = [decimal]284.4 + [decimal]321.9 + [decimal]337.1
    Q1to3FY27Income = [decimal]-35.21 - [decimal]26.02 - [decimal]18.67
    Q1to3FY28Revenue = [decimal]394.6 + [decimal]441.2 + [decimal]459.7
    Q1to3FY28Income = [decimal]0.4125 + [decimal]17.73 + [decimal]24.12
}
$printed = @(
    @{ ID='A'; name='Integrated Expansion'; probability=[decimal]0.45; fair_value=[decimal]4.43 },
    @{ ID='B'; name='Launch Led'; probability=[decimal]0.10; fair_value=[decimal]3.33 },
    @{ ID='C'; name='Network Led'; probability=[decimal]0.25; fair_value=[decimal]4.67 },
    @{ ID='D'; name='Systems Pivot'; probability=[decimal]0.07; fair_value=[decimal]3.59 },
    @{ ID='E'; name='Independent Expansion'; probability=[decimal]0.07; fair_value=[decimal]7.37 },
    @{ ID='F'; name='Independent Manufacturer'; probability=[decimal]0.05; fair_value=[decimal]7.65 },
    @{ ID='G'; name='Financial Restructuring'; probability=[decimal]0.01; fair_value=[decimal]0.00 }
)
$knownStub = [decimal]3 * ([decimal]27 / 92) + [decimal]3 * ([decimal]65 / 92)
if ([math]::Abs($knownStub - 3) -gt [decimal]0.000000001) { throw 'Stub calculation did not reconcile.' }
$null = . (Join-Path $PSScriptRoot '03-refute-audit.ps1')
$stub = [decimal]27 / 92
$residualQ428Sales = $vendor.FY28Revenue - $vendor.Q1to3FY28Revenue
$residualQ428Profit = $vendor.FY28Income - $vendor.Q1to3FY28Income
$rebasedSales = @(
    ($vendor.FY27Revenue + $stub * ($vendor.Q426Revenue - $vendor.Q427Revenue)),
    ($vendor.FY28Revenue + $stub * ($vendor.Q427Revenue - $residualQ428Sales))
)
$rebasedProfit = @(
    ($vendor.FY27Income + $stub * ($vendor.Q426Income - $vendor.Q427Income)),
    ($vendor.FY28Income + $stub * ($vendor.Q427Income - $residualQ428Profit))
)
'Consensus residual Q4 2028: revenue {0:F5}, net income {1:F5}' -f $residualQ428Sales,$residualQ428Profit
'FY27 sum of four quarters: revenue {0:F5}, net income {1:F5}' -f ($vendor.Q1to3FY27Revenue+$vendor.Q427Revenue),($vendor.Q1to3FY27Income+$vendor.Q427Income)
foreach ($i in 0..1) {
    $top = $all[4][0].Rows[$i]
    $gap = $rebasedProfit[$i] - $top.NI
    $scale = ($rebasedSales[$i] - $top.Revenue) * $top.NI / $top.Revenue
    'P{0}: revenue {1:F6}, NI {2:F6}, EPS {3:F6}; gap {4:F6}, scale {5:F6}, basis plus margin {6:F6}; A sales gap {7:F6}; E standalone sales {8:F6}, NI {9:F6}' -f ($i+1),$rebasedSales[$i],$rebasedProfit[$i],($rebasedProfit[$i]/$cfg.Shares),$gap,$scale,($gap-$scale),($rebasedSales[$i]-$top.Revenue),$all[4][4].Rows[$i].Revenue,$all[4][4].Rows[$i].NI
}

$weightedPrint = $probabilitiesPrint = [decimal]0
$invariant = [Globalization.CultureInfo]::InvariantCulture
$jsonRows = for ($i=0; $i -lt $printed.Count; $i++) {
    $p = $printed[$i]
    $actual = if ($p.ID -eq 'G') { [math]::Max([decimal]0,$recoveryRaw) } else { $all[4][$i].Value }
    if ($p.fair_value -ne [math]::Round($actual,2)) { throw "Printed value differs from rerun: $($p.ID)" }
    if ($p.probability -ge [decimal]0.10 -and $p.probability % [decimal]0.05 -ne 0) { throw 'Invalid probability step.' }
    if ($p.probability % [decimal]0.01 -ne 0) { throw 'Invalid probability precision.' }
    $weightedPrint += $p.probability * $p.fair_value
    $probabilitiesPrint += $p.probability
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $p.name,$p.probability.ToString('0.00',$invariant),$p.fair_value.ToString('0.00',$invariant)
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$decoded = ConvertFrom-Json $json
if ($decoded.Count -ne $printed.Count -or [math]::Abs($probabilitiesPrint-1) -gt [decimal]0.000000001 -or [math]::Round($weightedPrint,2) -ne [decimal]4.64) { throw 'Publication totals did not reconcile.' }
for ($i=0; $i -lt $decoded.Count; $i++) {
    $fieldNames = $decoded[$i].PSObject.Properties.Name -join ','
    if ($fieldNames -ne 'name,probability,fair_value' -or $decoded[$i].name -cne $printed[$i].name -or [decimal]$decoded[$i].probability -ne $printed[$i].probability -or [decimal]$decoded[$i].fair_value -ne $printed[$i].fair_value) { throw 'JSON row differs from the publication table.' }
}
'Published probability {0:F9}, published weighted sum {1:F8}, rounded {2:F2}' -f $probabilitiesPrint,$weightedPrint,[math]::Round($weightedPrint,2)
$json
