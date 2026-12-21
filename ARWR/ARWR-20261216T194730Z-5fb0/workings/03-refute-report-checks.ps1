$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$calculated = Import-Csv (Join-Path $root '03-refute-outcomes.csv')
$rebuilt = Import-Csv (Join-Path $root '03-refute-workings.csv')
$baseline = Import-Csv (Join-Path $root '02-model-values-final.csv')
$originalSensitivity = Import-Csv (Join-Path $root '02-model-sensitivities-final.csv')
$reproducedSensitivity = Import-Csv (Join-Path $root '03-refute-original-sensitivities.csv')
$oldAnnual = Import-Csv (Join-Path $root '03-refute-original-rebuilt-annual.csv')
$annual = Import-Csv (Join-Path $root '03-refute-corrected-annual.csv')
$term = Import-Csv (Join-Path $root '03-refute-terminal.csv')
$baselineTerm = Import-Csv (Join-Path $root '02-model-terminal-final.csv')
$denominator = 150.207109d
$rate = 0.0946d
$growth = 0.03d
$culture = [Globalization.CultureInfo]::InvariantCulture
$tolerance = 0.00000001d

foreach ($prior in $baseline) {
    $next = $rebuilt | Where-Object ID -eq $prior.ID
    foreach ($field in @('Value','Unfloored')) {
        $recomputed = if ($field -eq 'Value') { $next.ModelRebuilt } else { $next.PriorRaw }
        if ([math]::Abs([decimal]$prior.$field-[decimal]$recomputed) -gt $tolerance) { throw ('Original value differs for {0}' -f $prior.ID) }
    }
    $before = $originalSensitivity | Where-Object ID -eq $prior.ID
    $after = $reproducedSensitivity | Where-Object ID -eq $prior.ID
    foreach ($field in @('Minus100','Plus100','PreFade')) {
        if ([math]::Abs([decimal]$before.$field-[decimal]$after.$field) -gt $tolerance) { throw ('Sensitivity differs for {0}/{1}' -f $prior.ID,$field) }
    }
    if ([math]::Abs([decimal]$before.WithoutNewDebt-[decimal]$after.WithoutNewBorrowing) -gt $tolerance) { throw 'No-borrowing result differs.' }
}

foreach ($row in $annual) {
    $assets = [decimal]$row.Assets
    $finance = [decimal]$row.Liabilities + [decimal]$row.Debt + [decimal]$row.Equity
    if ([math]::Abs($assets-$finance) -gt $tolerance) { throw 'Assets differ from financing.' }
    $ownerCash = [decimal]$row.NI + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.DeltaWC - [decimal]$row.Other + [decimal]$row.Borrowing
    if ([math]::Abs($ownerCash-[decimal]$row.FCFE) -gt $tolerance) { throw 'Owner cash fails.' }
}
foreach ($row in $term) {
    $requiredInvestment = [decimal]$row.NOPAT*$growth/$rate
    if ([math]::Abs($requiredInvestment-[decimal]$row.Investment) -gt $tolerance) { throw 'Terminal growth reinvestment fails.' }
    $old = $baselineTerm | Where-Object ID -eq $row.ID
    if ($old -and [math]::Abs([decimal]$old.PV-[decimal]$row.TerminalPV) -gt $tolerance) { throw 'Unexpected difference in terminal value.' }
}

# Consensus is a diagnostic. MarketScreener's actual table labels the forecast years September.
# Move October 1 through December 16 (77 days) using annual daily averages.
$wallStreet = @{
    Revenue=@(310.7d,520.8d,965.1d); EBIT=@(-748.5d,-577.1d,-357.6d)
    Interest=@(-36.87d,-34.6d,-15.4d); EBT=@(-772.3d,-566.5d,-325.5d)
    NI=@(-767d,-515.4d,-325.4d); PublishedEPS=@(-5.316d,-3.447d,-2.058d)
}
$yearDays = @(365d,366d,365d)
$yearMix = foreach ($period in 1,2) {
    $p = $period-1
    $mapped = @{}
    foreach ($line in $wallStreet.Keys) {
        $mapped[$line] = $wallStreet[$line][$p]*(1d-77d/$yearDays[$p]) + $wallStreet[$line][$p+1]*77d/$yearDays[$p+1]
    }
    $a = $annual | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $period }
    $b = $annual | Where-Object { $_.ID -eq 'B' -and [int]$_.P -eq $period }
    $weightedRevenue = 0d
    $weightedEarnings = 0d
    foreach ($outcome in $calculated) {
        $row = $annual | Where-Object { $_.ID -eq $outcome.ID -and [int]$_.P -eq $period }
        # F has only a recovery valuation. Its short-term income statement is proxied
        # by B for this comparison, with no change to the capital recovery schedule.
        if ($outcome.ID -eq 'F') { $row = $b }
        $weightedRevenue += [decimal]$outcome.Probability*[decimal]$row.Revenue
        $weightedEarnings += [decimal]$outcome.Probability*[decimal]$row.NI
    }
    $delta = $mapped.NI-[decimal]$a.NI
    $netMargin = [decimal]$a.NI/[decimal]$a.Revenue
    $size = ($mapped.Revenue-[decimal]$a.Revenue)*$netMargin
    $cashInterest = $mapped.Interest+[decimal]$a.Interest
    $remainingBelowEbit = ($mapped.NI-$mapped.EBIT-$mapped.Interest) - ([decimal]$a.NI-[decimal]$a.EBIT+[decimal]$a.Interest)
    [pscustomobject]@{
        P=$period; ConsensusRevenue=$mapped.Revenue; ConsensusNI=$mapped.NI; ConsensusEPS=$mapped.NI/$denominator; PublishedEPSMix=$mapped.PublishedEPS
        ARevenue=[decimal]$a.Revenue; ANI=[decimal]$a.NI; AEPS=[decimal]$a.NI/$denominator
        WeightedRevenue=$weightedRevenue; WeightedNI=$weightedEarnings; WeightedEPS=$weightedEarnings/$denominator
        Gap=$delta; InterestGap=$cashInterest; Scale=$size; UnexplainedBasisAndMargin=$delta-$cashInterest-$size
        BasisBelowEBIT=$cashInterest+$remainingBelowEbit; RemainingBelowEBIT=$remainingBelowEbit
        OperatingResidual=$delta-($cashInterest+$remainingBelowEbit)-$size
        ConsensusEBIT=$mapped.EBIT; ConsensusEBT=$mapped.EBT; ConsensusInterest=$mapped.Interest
    }
}
$yearMix | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $root '03-refute-consensus.csv')

$changed = foreach ($row in $annual) {
    if ($row.ID -eq 'I') { continue }
    $before = $oldAnnual | Where-Object { $_.ID -eq $row.ID -and $_.P -eq $row.P }
    $cashChange = [decimal]$row.FCFE-[decimal]$before.FCFE
    if ([math]::Abs($cashChange) -le $tolerance) { continue }
    [pscustomobject]@{ ID=$row.ID; P=$row.P; InterestBefore=[decimal]$before.Interest; InterestAfter=[decimal]$row.Interest; FeeBefore=[decimal]$before.Fee; FeeAfter=[decimal]$row.Fee; DeltaNI=[decimal]$row.NI-[decimal]$before.NI; CashBefore=[decimal]$before.FCFE; CashAfter=[decimal]$row.FCFE }
}
$changed | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $root '03-refute-changed-debt-schedules.csv')

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('[')
$weight = 0d
$total = 0d
for ($index = 0; $index -lt $calculated.Count; $index++) {
    $entry = $calculated[$index]
    $p = [decimal]$entry.Probability
    $v = [decimal]$entry.FairValue
    if (!$entry.ID -or !$entry.Name -or $v -lt 0d) { throw 'Invalid outcome.' }
    if ($p -ge 0.1d -and $p%0.05d -ne 0d) { throw 'Large probability outside the required increment.' }
    if ($p%0.01d -ne 0d) { throw 'Probability outside cent increments.' }
    $weight += $p
    $total += $p*$v
    $comma = if ($index -lt $calculated.Count-1) { ',' } else { '' }
    $lines.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}{3}' -f (ConvertTo-Json -InputObject $entry.Name -Compress),$p.ToString('0.00',$culture),$v.ToString('0.00',$culture),$comma))
}
$lines.Add(']')
$json = $lines -join [Environment]::NewLine
$parsed = ConvertFrom-Json $json
if ($parsed.Count -ne $calculated.Count -or $weight -ne 1d) { throw 'JSON length or weight differs from outcome table.' }
for ($index=0; $index -lt $parsed.Count; $index++) {
    $row = $parsed[$index]
    $expected = $calculated[$index]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $expected.Name -or [decimal]$row.probability -ne [decimal]$expected.Probability -or [decimal]$row.fair_value -ne [decimal]$expected.FairValue) { throw 'JSON outcome differs from table.' }
}
[System.IO.File]::WriteAllText((Join-Path $root '03-refute-outcome-check.json'),$json)
'Baseline and sensitivities reproduced. Assets, owner cash flow, terminal reinvestment and JSON verified.'
'Printed weighted fair value {0:F2}, before rounding {1:F6}.' -f $total,$total
