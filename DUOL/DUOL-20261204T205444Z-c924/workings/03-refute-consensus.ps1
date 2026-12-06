$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

# MarketScreener, annual and quarterly income-statement rows, retrieved 2026-12-04.
# These are diagnostics and this script has no write access to model inputs.
$fy = @{
    2027=@{ Revenue=1396d; EBIT=165.7d; NetIncome=175.7d }
    2028=@{ Revenue=1617d; EBIT=211.8d; NetIncome=233.3d }
}
$q4 = @{
    2026=@{ Revenue=322.5d; EBIT=30.42d; NetIncome=33.77d }
    2027=@{ Revenue=369.2d; EBIT=49.66d; NetIncome=48.87d }
    2028=@{}
}
$measures = @('Revenue','EBIT','NetIncome')
$anniversary = [datetime]'2026-12-04'
$normalModelTax = .24d
$dilutedShares = 50.829260d
$weights = [ordered]@{A=.55d; B=.20d; C=.20d; E=.04d; D=.01d}
$names = @{A='Language Compounding'; B='Multi-Subject Platform'; C='AI Substitution'; E='Distribution Break'; D='Business Failure'}

if (100d * (27d / 90d) -ne 30d) { throw 'Known prorating check.' }
# Published US quarter forecasts stop in 2027, so use the 2027 Q4 share for each 2028 annual line.
foreach ($field in $measures) { $q4[2028][$field] = $fy[2028][$field] * $q4[2027][$field] / $fy[2027][$field] }
$stub = [decimal]([datetime]'2026-12-31' - $anniversary).Days / 92d

$operating = @{}
foreach ($id in @('A','B','C','E')) {
    $operating[$id] = @(Import-Csv (Join-Path $root "03-refute-$id-recompute.csv"))
}
$periodRows = [Collections.Generic.List[object]]::new()
$gaps = for ($period = 1; $period -le 2; $period++) {
    $fiscal = 2026 + $period
    $consensus = @{}
    $weighted = @{Revenue=0d;NetIncome=0d}
    foreach ($field in $measures) {
        $consensus[$field] = $fy[$fiscal][$field] + $stub * ($q4[$fiscal - 1][$field] - $q4[$fiscal][$field])
    }
    foreach ($id in $weights.Keys) {
        # The period-six failure has no period-1/2 operating schedule. C is a comparison-only proxy.
        $diagnosticID = $id
        if ($id -eq 'D') { $diagnosticID = 'C' }
        foreach ($field in @('Revenue','NetIncome')) {
            $weighted[$field] += [decimal]$operating[$diagnosticID][$period - 1].$field * $weights[$id]
        }
    }
    $central = $operating.A[$period - 1]
    $centralRevenue = [decimal]$central.Revenue
    $centralIncome = [decimal]$central.NetIncome
    $gap = $consensus.NetIncome - $centralIncome
    # From vendor EBIT and net income. This is an aggregate below-EBIT bridge;
    # no standalone allocation to forecast interest, taxes and other items is disclosed.
    $netBasis = $consensus.NetIncome - (1d - $normalModelTax) * $consensus.EBIT
    $scale = ($consensus.Revenue - $centralRevenue) * $centralIncome / $centralRevenue
    $margin = $gap - $netBasis - $scale
    if ([Math]::Abs($gap - ($netBasis + $scale + $margin)) -gt .000000001d) { throw 'Gap does not add.' }
    foreach ($entry in @(
        @{Name='MarketScreener rebased'; Revenue=$consensus.Revenue; NI=$consensus.NetIncome}
        @{Name='Probability weighted, D proxied by C'; Revenue=$weighted.Revenue; NI=$weighted.NetIncome}
        @{Name='Most likely A'; Revenue=$centralRevenue; NI=$centralIncome}
    )) {
        $periodRows.Add([pscustomobject]@{
            Period=$period; Series=$entry.Name; Revenue=$entry.Revenue; NetIncome=$entry.NI; EPS=$entry.NI/$dilutedShares
        })
    }
    [pscustomobject]@{
        Period=$period; ConsensusEBIT=$consensus.EBIT; NetIncomeGap=$gap; AggregateBelowEBIT=$netBasis
        Scale=$scale; Margin=$margin
    }
}
$results = @(Import-Csv (Join-Path $root '03-refute-workings.csv'))
$expectedIDs = @('A','B','C','E','D')
$final = foreach ($id in $expectedIDs) {
    $found = @($results | Where-Object ID -eq $id)
    if ($found.Count -ne 1 -or !$names.ContainsKey($id)) { throw "Unexpected result count for $id." }
    [pscustomobject][ordered]@{
        name=$names[$id]; probability=[decimal]$found[0].Probability
        fair_value=[decimal]::Round([decimal]$found[0].Recomputed,2)
    }
}
$invariant = [Globalization.CultureInfo]::InvariantCulture
$jsonRows = foreach ($outcome in $final) {
    $escapedName = ConvertTo-Json -InputObject $outcome.name -Compress
    $probability = $outcome.probability.ToString('0.00',$invariant)
    $fairValue = $outcome.fair_value.ToString('0.00',$invariant)
    '  {"name": ' + $escapedName + ', "probability": ' + $probability + ', "fair_value": ' + $fairValue + '}'
}
$json = "[" + [Environment]::NewLine + ($jsonRows -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + "]"
[object[]]$parsed = ConvertFrom-Json -InputObject $json
$probabilityTotal = 0d
$weightedPrinted = 0d
if (!$json.TrimStart().StartsWith('[') -or $parsed.Count -ne $expectedIDs.Count) { throw 'Wrong outcome count in JSON.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]
    $shape = @($row.PSObject.Properties.Name) -join ','
    if ($shape -ne 'name,probability,fair_value') { throw 'Incorrect JSON fields.' }
    if ($row.name -ne $final[$i].name -or [decimal]$row.probability -ne $final[$i].probability -or
        [decimal]$row.fair_value -ne $final[$i].fair_value) { throw 'JSON differs from table.' }
    if ([decimal]$row.probability -ge .10d -and [decimal]$row.probability % .05d -ne 0d) {
        throw 'Invalid step for an outcome with probability of at least 10%.'
    }
    if ([decimal]$row.probability % .01d -ne 0d) { throw 'Invalid probability precision.' }
    $probabilityTotal += [decimal]$row.probability
    $weightedPrinted += [decimal]$row.probability * [decimal]$row.fair_value
}
if ([Math]::Abs($probabilityTotal - 1d) -gt .000000001d) { throw 'Invalid total probability.' }
$periodRows | Export-Csv (Join-Path $root '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $root '03-refute-gaps.csv') -NoTypeInformation
Set-Content -LiteralPath (Join-Path $root '03-refute-outcomes.json') -Value $json -Encoding UTF8
$periodRows | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
"Probability sum: $probabilityTotal. Weighted from printed values: $weightedPrinted. Fair value: $([decimal]::Round($weightedPrinted,2))."
$json
