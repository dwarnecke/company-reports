
$all = Import-Csv -LiteralPath '02-model-final-schedules.csv'
$values = Import-Csv -LiteralPath '02-model-final-values.csv'
if ($all.Count -ne 60) { throw 'Expected 60 going-concern periods.' }
foreach ($row in $all) {
    $residual = [decimal]$row.Assets - [decimal]$row.Liabilities - [decimal]$row.Debt - [decimal]$row.Equity - [decimal]34.066
    if ([math]::Abs($residual) -gt [decimal]0.00001) { throw 'Operating balance audit failed.' }
    $calculatedCash = [decimal]$row.NI + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.WCInvestment - [decimal]$row.OtherInvestment + [decimal]$row.NetBorrow
    if ([math]::Abs($calculatedCash - [decimal]$row.OCF) -gt [decimal]0.00001) { throw 'Owner cash audit failed.' }
}
foreach ($id in @('A','B','C','D')) {
    $segment = @($all | Where-Object ID -eq $id)
    $cycle = ([decimal]$segment[3].Wafer / [decimal]$segment[2].Wafer)
    if ([math]::Abs($cycle - [decimal]0.87) -gt [decimal]0.001) { throw "Cycle check failed for $id." }
    $summary = $values | Where-Object ID -eq $id
    $ops = [decimal]$summary.PVExplicit + [decimal]$summary.PVTerminal + [decimal]$summary.FiniteTaxPV
    if ($ops -lt 0) { throw "Operating path is uneconomic for $id." }
    'Outcome {0} operating PV {1:N2}; wafer trough {2:P1} of prior year.' -f $id,$ops,$cycle
}
'Verified 60 balances and cash schedules, the wafer downturn, and positive middle-case operating PV.'

