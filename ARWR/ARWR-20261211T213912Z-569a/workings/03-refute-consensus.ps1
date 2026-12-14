param([switch]$Write)
$ErrorActionPreference = 'Stop'
$valuation = [datetime]'2026-12-11'
$shares = 150.207109d

# MarketScreener September-labeled annual and October-December boundary estimates.
$annualSales = @(310.7d, 520.8d, 965.1d)
$annualNI = @(-784.5d,-515.4d,-325.4d)
$boundarySales = @(49d,37.61d)
$boundaryNI = @(-298.4d,-251.6d)

# Zacks Small-Cap Research, November 18 2026, p. 6, post-transition calendar.
$zacksTransition = @(50d,-197d,191d,46d)
$zacksDec27 = @(57d,-226.7d,205d,65d)
$zacksAnnual27 = @(214d,-824.5d,800d,222d)
$zacksAnnual28 = @(360d,-674.8d,740d,275d)
$ids = @('A','B','C','R','L','D')
$names = @('Competitive Access','Persistent Step Therapy','Cardiovascular Expansion','Label Setback','Patent Impairment','Financial Restructuring')
$results = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$officialWeights = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-weights.csv'))

function Rebase([decimal]$base, [decimal]$first, [decimal]$last, [decimal]$frac) {
    $base + ($last - $first) * $frac
}
if ((Rebase 100d 30d 50d 0.5d) -ne 110d) { throw 'Date rebasing known calculation failed.' }

$elapsed = [decimal]($valuation - [datetime]'2026-09-30').Days
$quarterDays = [decimal]([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$projectedNextFiscalDays = [decimal]([datetime]'2029-09-30' - [datetime]'2028-09-30').Days
$quarterFrac = $elapsed / $quarterDays
$consSales = @( (Rebase $annualSales[0] $boundarySales[0] $boundarySales[1] $quarterFrac),
    (Rebase $annualSales[1] $boundarySales[1] ($annualSales[2] * $quarterDays / $projectedNextFiscalDays) $quarterFrac) )
$consNI = @( (Rebase $annualNI[0] $boundaryNI[0] $boundaryNI[1] $quarterFrac),
    (Rebase $annualNI[1] $boundaryNI[1] ($annualNI[2] * $quarterDays / $projectedNextFiscalDays) $quarterFrac) )

$schedules = @{}
foreach ($id in $ids[0..4]) {
    $schedules[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
}
$gaps = @()
$comparison = @(for ($p = 0; $p -lt 2; $p++) {
    $weightedRevenue = 0d
    $weightedNI = 0d
    foreach ($result in $results[0..4]) {
        $id = $result.ID
        $weightedRevenue += [decimal]$result.Probability * [decimal]$schedules[$id][$p].Revenue
        $weightedNI += [decimal]$result.Probability * [decimal]$schedules[$id][$p].NI
    }
    $aRevenue = [decimal]$schedules['A'][$p].Revenue
    $aNI = [decimal]$schedules['A'][$p].NI
    $period = $valuation.AddYears($p + 1).ToString('yyyy-MM-dd')
    [pscustomobject]@{Period=$period; Series='Consensus, rebased'; Revenue=$consSales[$p]; NI=$consNI[$p]; EPS=$consNI[$p]/$shares}
    [pscustomobject]@{Period=$period; Series='Weighted model'; Revenue=$weightedRevenue; NI=$weightedNI; EPS=$weightedNI/$shares}
    [pscustomobject]@{Period=$period; Series='Competitive Access'; Revenue=$aRevenue; NI=$aNI; EPS=$aNI/$shares}
    $gap = $consNI[$p] - $aNI
    $scale = ($consSales[$p] - $aRevenue) * ($aNI / $aRevenue)
    $gaps += [pscustomobject]@{Period=$period; NetIncomeGap=$gap; A_NetMargin=$aNI/$aRevenue; Scale=$scale; CombinedBasisAndMargin=$gap-$scale}
})
$comparison | Format-Table -AutoSize
$gaps | Format-Table -AutoSize

$zacksFirst = @(foreach ($j in 0..3) { Rebase $zacksAnnual27[$j] $zacksDec27[$j] $zacksTransition[$j] (1d-$quarterFrac) })
$zacksSecond = @(foreach ($j in 0..3) {
    $zacksAnnual28[$j] * 346d / 366d + $zacksDec27[$j] * (1d-$quarterFrac)
})
'Zacks P1 sales/NI/RD/SGA: {0:N2} / {1:N2} / {2:N2} / {3:N2}' -f $zacksFirst
'Zacks P2 sales/NI/RD/SGA: {0:N2} / {1:N2} / {2:N2} / {3:N2}' -f $zacksSecond

# Build the exact JSON payload for the report and verify the round trip.
$rows = @()
$jsonRows = @()
$sumP = 0d
$weighted = 0d
for ($i = 0; $i -lt $results.Count; $i++) {
    $result = $results[$i]
    if ($result.ID -ne $ids[$i] -or -not $names[$i]) { throw 'Outcome ID or name is missing.' }
    $p = [decimal]$result.Probability
    $fair = [Math]::Round([decimal]$result.Value, 2, [MidpointRounding]::AwayFromZero)
    if ($p -lt 0d -or $p -gt 1d -or ($p -ge 0.10d -and $p % 0.05d -ne 0d) -or $p % 0.01d -ne 0d) {
        throw 'Probability step failed.'
    }
    $sumP += $p
    $weighted += $p * $fair
    $rows += [pscustomobject]@{ID=$result.ID; Name=$names[$i]; Probability=$p; PerShare=$fair}
    $pText = $p.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture)
    $fairText = $fair.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture)
    $jsonRows += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$i],$pText,$fairText)
}
$json = ("[" + [Environment]::NewLine + ($jsonRows -join (','+[Environment]::NewLine)) + [Environment]::NewLine + "]")
$parsed = @(ConvertFrom-Json -InputObject $json | ForEach-Object { $_ })
if ($parsed.Count -ne 6 -or [Math]::Abs($sumP - 1d) -gt 0.000000001d) { throw 'JSON length or probability total failed.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name)
    if (($keys -join ',') -cne 'name,probability,fair_value' -or $parsed[$i].name -cne $rows[$i].Name -or [decimal]$parsed[$i].probability -ne $rows[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $rows[$i].PerShare) {
        throw 'JSON and printed table disagree.'
    }
}
$roundWeighted = [Math]::Round($weighted, 2, [MidpointRounding]::AwayFromZero)
$roundUnrounded = [Math]::Round([decimal]$officialWeights[-1].W, 2, [MidpointRounding]::AwayFromZero)
if ($roundWeighted -ne $roundUnrounded) { throw 'Rounded table and model differ at the cent.' }
$rows | Format-Table -AutoSize
'Printed-input weighted value {0:N4}; reported weighted value {1:N2}' -f $weighted,$roundWeighted
$json

if ($Write) {
    $comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
    $rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-outcome-table.csv') -NoTypeInformation
    $json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json')
}

