param([switch]$WriteTables)
$ErrorActionPreference='Stop'
$root=$PSScriptRoot
$shares=[decimal]'176.273893'
# The public consensus source reports independently averaged line items.
$forecasts=@{
    2026=@([decimal]6140,[decimal]'185.26',[decimal]'1.05')
    2027=@([decimal]6530,[decimal]'291.00',[decimal]'1.66')
    2028=@([decimal]6870,[decimal]'386.95',[decimal]'2.24')
}
$frc=@{CF=[decimal]'201.3'; Growth=[decimal]'.409'; R=[decimal]'.10'; G=[decimal]'.03'; AnnualPeriods=5; Cash=[decimal]360; Debt=[decimal]'393.2'; Shares=[decimal]'176.3'}
$rows=[ordered]@{
    A=@('Fleet Continuity',[decimal]'.55',[decimal]'12.71')
    B=@('Rail Conversion',[decimal]'.20',[decimal]'18.22')
    C=@('Fleet Insourcing',[decimal]'.15',[decimal]'9.45')
    D=@('Rail Squeeze',[decimal]'.06',[decimal]'9.40')
    E=@('Autonomous Commoditization',[decimal]'.03',[decimal]'8.50')
    F=@('Financial Restructuring',[decimal]'.01',[decimal]'0.00')
}
if ([decimal]121 / ([decimal]'1.1' * [decimal]'1.1') -ne 100) { throw 'Discount unit check failed.' }

$fcf=$frc.CF
$disc=[decimal]1
$pv=[decimal]0
foreach ($p in 1..$frc.AnnualPeriods) {
    $fcf *= 1+$frc.Growth
    $disc /= 1+$frc.R
    $pv += $fcf*$disc
}
$frcRebuilt=($pv+$fcf*(1+$frc.G)/($frc.R-$frc.G)*$disc+$frc.Cash-$frc.Debt)/$frc.Shares
"FRC conditional reproduction | P5 cash flow {0:F3} | estimate {1:F4}" -f $fcf,$frcRebuilt

$calc=Import-Csv -LiteralPath (Join-Path $root '03-refute-rebuilt-periods.csv')
$aSchedule=@($calc | Where-Object ID -eq 'A')
foreach ($i in 1,4,9) {
    $deltaRevenue=[decimal]$aSchedule[$i].Revenue-[decimal]$aSchedule[$i-1].Revenue
    $deltaEBIT=[decimal]$aSchedule[$i].EBIT-[decimal]$aSchedule[$i-1].EBIT
    'A incremental P{0} revenue {1:F3}, EBIT {2:F3}, EBIT per unit of revenue {3:P3}' -f ($i+1),$deltaRevenue,$deltaEBIT,($deltaEBIT/$deltaRevenue)
}
$sum=[decimal]0
$weighted=[decimal]0
$fmt=[cultureinfo]::InvariantCulture
$jsonLines=@()
$seen=@{}
foreach ($id in $rows.Keys) {
    $name,$prob,$value=$rows[$id]
    if ($seen.ContainsKey($name) -or [string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($name)) { throw 'An outcome ID or name is invalid.' }
    $seen[$name]=$true
    if ($prob -le 0 -or $value -lt 0 -or $prob % [decimal]'.01' -ne 0 -or ($prob -ge [decimal]'.10' -and $prob % [decimal]'.05' -ne 0)) { throw 'An outcome has an invalid probability or value.' }
    $sum+=$prob
    $weighted+=$prob*$value
    $jsonLines+='  {"name": '+($name | ConvertTo-Json -Compress)+', "probability": '+$prob.ToString('0.00',$fmt)+', "fair_value": '+$value.ToString('0.00',$fmt)+'}'
}
if ([math]::Abs($sum-1) -gt [decimal]'.000000001') { throw 'Probabilities do not sum to 1.' }
$json="[`n"+($jsonLines -join ",`n")+"`n]"
$rebuilt=Import-Csv -LiteralPath (Join-Path $root '03-refute-rebuilt-summary.csv')
$log=Import-Csv -LiteralPath (Join-Path $root '03-refute-changes.csv')
if ($rebuilt.Count -ne $rows.Count) { throw 'The last full re-run has missing outcomes.' }
foreach ($item in $rebuilt) {
    $id=$item.ID
    if ($rows[$id][0] -cne $item.Name -or $rows[$id][1] -ne [decimal]$item.Probability -or $rows[$id][2] -ne [decimal]::Round([decimal]$item.FinalValue,2,[MidpointRounding]::AwayFromZero)) { throw "Last full re-run differs for $id." }
    $last=[decimal]$item.PriorValue
    foreach ($change in ($log | Where-Object ID -eq $id)) {
        if ($last -ne [decimal]$change.Before -or [decimal]$change.ProbabilityAfter -ne $rows[$id][1]) { throw "Wrong change log sequence for $id." }
        $last=[decimal]$change.After
    }
    if ($last -ne [decimal]$item.FinalValue) { throw "Change log incomplete for $id." }
}
$decoded=ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $rows.Count) { throw 'Invalid JSON outcome count.' }
$index=0
foreach ($id in $rows.Keys) {
    $entry=$decoded[$index]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $entry.name -cne $rows[$id][0] -or [decimal]$entry.probability -ne $rows[$id][1] -or [decimal]$entry.fair_value -ne $rows[$id][2]) { throw 'Outcome JSON failed cross-check.' }
    $index++
}
"Probabilities $sum | weighted from the printed table $weighted | rounded $([decimal]::Round($weighted,2))"
$consensusRows=@()
$gaps=@()
foreach ($p in 1,2) {
    $endOfStub=[datetime]::new(2026+$p-1,12,31)
    $previousYear=$endOfStub.AddYears(-1)
    $previousDate=[datetime]::new(2026+$p-1,12,16)
    $currentDate=$previousDate.AddYears(1)
    $firstWeight=[decimal]($endOfStub-$previousDate).Days/[decimal]($endOfStub-$previousYear).Days
    $secondWeight=[decimal]($currentDate-$endOfStub).Days/[decimal]($endOfStub.AddYears(1)-$endOfStub).Days
    $rev=$forecasts[(2026+$p-1)][0]*$firstWeight+$forecasts[(2026+$p)][0]*$secondWeight
    $ni=$forecasts[(2026+$p-1)][1]*$firstWeight+$forecasts[(2026+$p)][1]*$secondWeight
    $sourceEps=$forecasts[(2026+$p-1)][2]*$firstWeight+$forecasts[(2026+$p)][2]*$secondWeight
    $a=$calc | Where-Object { $_.Period -eq $p -and $_.ID -eq 'A' }
    $wRev=[decimal]0
    $wNi=[decimal]0
    foreach ($id in $rows.Keys) {
        $modelRow=$a
        if ($id -ne 'F') { $modelRow=$calc | Where-Object { $_.Period -eq $p -and $_.ID -eq $id } }
        $wRev+=[decimal]$modelRow.Revenue*$rows[$id][1]
        $wNi+=[decimal]$modelRow.NI*$rows[$id][1]
    }
    $gap=$ni-[decimal]$a.NI
    $scale=($rev-[decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    $unallocated=$gap-$scale
    if ($scale+$unallocated -ne $gap) { throw 'Gap identity failed.' }
    $consensusRows+='| {0} | Consensus | {1:F2} | {2:F2} | {3:F3} |' -f $p,$rev,$ni,($ni/$shares)
    $consensusRows+='| {0} | Probability-weighted model | {1:F2} | {2:F2} | {3:F3} |' -f $p,$wRev,$wNi,($wNi/$shares)
    $consensusRows+='| {0} | A, Fleet Continuity | {1:F2} | {2:F2} | {3:F3} |' -f $p,[decimal]$a.Revenue,[decimal]$a.NI,([decimal]$a.NI/$shares)
    $gaps+='| {0} | +{1:F2} | Not computable | +{2:F2} | Not computable |' -f $p,$gap,$scale
    "P$p reported-EPS splice $sourceEps | common-share splice $($ni/$shares) | gap $gap | scale $scale | margin plus unknown basis $unallocated"
}
$consensusRows
$gaps
$json
if ($WriteTables) {
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $root '03-refute-outcomes-check.json')
    @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')+$consensusRows+@('','| Period | Net income gap | Basis | Scale | Margin |','|---|---:|---|---:|---|')+$gaps | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $root '03-refute-consensus-tables.md')
}



