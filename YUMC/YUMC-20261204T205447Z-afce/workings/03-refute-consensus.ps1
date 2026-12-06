[CmdletBinding()]
param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# MarketScreener annual and quarterly projected income statements, retrieved Dec 4, 2026.
# Consensus is a diagnostic. No inputs here feed the valuation engine.
$fiscal = @{
    '2026' = @{Revenue=12945; NI=1021; EBIT=1471; EBT=1499}
    '2027' = @{Revenue=13879; NI=1142; EBIT=1643; EBT=1671}
    '2028' = @{Revenue=14607; NI=1236; EBIT=1775; EBT=1808}
}
$q4Sales = @{'2026'=[decimal]3058; '2027'=[decimal]3054; '2028'=[decimal](14607-3606-3479-3851)}
$q4Income = @{'2026'=[decimal]'162.6'; '2027'=[decimal]1142*[decimal]'.145'; '2028'=[decimal]1236*[decimal]'.145'}
$q4Operating = @{'2026'=[decimal]'219.8'; '2027'=[decimal]'228.5'; '2028'=1775-[decimal]'540.2'-[decimal]'440.8'-[decimal]'541.2'}
$q4Pretax = @{'2026'=[decimal]'228.4'; '2027'=[decimal]'233.4'; '2028'=1808-[decimal]'544.6'-[decimal]'445.1'-[decimal]'545.5'}
$quarters27Revenue = @(3436,3308,3671,3054)
$shares = [decimal]'335.321733'
$taxForBridge = [decimal]'.27'
$stub = [decimal]27/92
$rebaseCheck = [decimal]100+([decimal]1/4)*(20-40)
if ($rebaseCheck -ne 95) { throw 'Rebase sanity check.' }

$corrected = (Import-Csv (Join-Path $PSScriptRoot '03-refute-waterfall.csv') | Where-Object Stage -eq 4)
$names = [ordered]@{
    G1='Chain Conversion'; G2='Additional Occasions'; G3='Competitive Convergence'
    G4='KFC Rights Loss'; G5='Tax Assessment'; D1='Creditor Restructuring'; G6='Spin-off Indemnity'
}
$annualResults = @{}
foreach ($id in $names.Keys) {
    if ($id -eq 'D1') { continue }
    $annualResults[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv"))
}
$gapRows = @()
$consensusRows = foreach ($p in 1..2) {
    $next = [string](2026+$p)
    $prior = [string](2025+$p)
    $consensusSales = [decimal]$fiscal[$next].Revenue+$stub*($q4Sales[$prior]-$q4Sales[$next])
    $consensusNI = [decimal]$fiscal[$next].NI+$stub*($q4Income[$prior]-$q4Income[$next])
    $consensusEBIT = [decimal]$fiscal[$next].EBIT+$stub*($q4Operating[$prior]-$q4Operating[$next])
    $consensusEBT = [decimal]$fiscal[$next].EBT+$stub*($q4Pretax[$prior]-$q4Pretax[$next])
    $main = $annualResults.G1[$p-1]
    $mainSales = [decimal]$main.Revenue
    $mainNI = [decimal]$main.NI
    $expectedSales = [decimal]0
    $expectedNI = [decimal]0
    foreach ($item in $corrected) {
        if ($item.ID -eq 'D1') { continue }
        $line = $annualResults[$item.ID][$p-1]
        $expectedSales += [decimal]$item.Prob*[decimal]$line.Revenue
        $expectedNI += [decimal]$item.Prob*[decimal]$line.NI
    }
    $gap = $consensusNI-$mainNI
    $scale = ($consensusSales-$mainSales)*$mainNI/$mainSales
    $consensusNonOperating = $consensusEBT-$consensusEBIT
    $basis = ($consensusNonOperating+[decimal]$main.Interest)*(1-$taxForBridge)
    $residual = $gap-$scale-$basis
    if ([math]::Abs($gap-$scale-$basis-$residual) -gt [decimal]'.000000001') { throw 'Consensus bridge failed.' }
    $displayResidual = [decimal]::Round($gap,2)-[decimal]::Round($basis,2)-[decimal]::Round($scale,2)
    $gapRows += [pscustomobject]@{
        Period=$p; NIGap=$gap; IdentifiedBasis=$basis; Scale=$scale
        MarginResidual=$residual; DisplayResidual=$displayResidual; ProviderEBIT=$consensusEBIT; ProviderEBT=$consensusEBT
        ProviderNonOp=$consensusNonOperating; G1NonOp=-[decimal]$main.Interest
    }
    [pscustomobject]@{Period=$p; Series='Rebased consensus'; Revenue=$consensusSales; NI=$consensusNI; EPS=$consensusNI/$shares}
    [pscustomobject]@{Period=$p; Series='Weighted model'; Revenue=$expectedSales; NI=$expectedNI; EPS=$expectedNI/$shares}
    [pscustomobject]@{Period=$p; Series='G1'; Revenue=$mainSales; NI=$mainNI; EPS=$mainNI/$shares}
}

$format = [System.Globalization.CultureInfo]::InvariantCulture
$jsonLines = @('[')
$printed = [decimal]0
$odds = [decimal]0
foreach ($i in 0..($corrected.Count-1)) {
    $item = $corrected[$i]
    $weight = [decimal]$item.Prob
    if ($weight -ge [decimal]'.10' -and $weight % [decimal]'.05' -ne 0) { throw 'Probability increment.' }
    if ($weight % [decimal]'.01' -ne 0) { throw 'Probability precision.' }
    $value = [decimal]::Round([decimal]$item.Value,2,[MidpointRounding]::AwayFromZero)
    $odds += $weight
    $printed += $weight*$value
    $separator = ','
    if ($i -eq $corrected.Count-1) { $separator = '' }
    $jsonLines += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}{3}' -f
        $names[$item.ID],$weight.ToString('0.00',$format),$value.ToString('0.00',$format),$separator)
}
$jsonLines += ']'
$json = [string]::Join([Environment]::NewLine,$jsonLines)
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $corrected.Count -or [math]::Abs($odds-1) -gt [decimal]'.000000001') { throw "Output validation: entries $($parsed.Count), expected $($corrected.Count), odds $odds." }
foreach ($i in 0..($parsed.Count-1)) {
    $entry = $parsed[$i]
    $source = $corrected[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $entry.name -ne $names[$source.ID] -or [decimal]$entry.probability -ne [decimal]$source.Prob -or
        [decimal]$entry.fair_value -ne [decimal]::Round([decimal]$source.Value,2,[MidpointRounding]::AwayFromZero)) {
        throw 'JSON table mismatch.'
    }
}
$consensusRows | Format-Table Period,Series,@{N='Revenue';E={'{0:N2}' -f $_.Revenue}},@{N='Net income';E={'{0:N2}' -f $_.NI}},@{N='EPS';E={'{0:N2}' -f $_.EPS}} -AutoSize
$gapRows | Format-Table Period,@{N='Gap';E={'{0:N2}' -f $_.NIGap}},@{N='Identified basis';E={'{0:N2}' -f $_.IdentifiedBasis}},@{N='Scale';E={'{0:N2}' -f $_.Scale}},@{N='Margin residual';E={'{0:N2}' -f $_.DisplayResidual}},@{N='Provider non-op';E={'{0:N2}' -f $_.ProviderNonOp}},@{N='G1 non-op';E={'{0:N2}' -f $_.G1NonOp}} -AutoSize
'FY2027 annual consensus revenue {0:N0}; separately surveyed quarterly sum {1:N0}' -f $fiscal['2027'].Revenue,($quarters27Revenue | Measure-Object -Sum).Sum
'Probability sum {0:N2}; weighted from printed values {1:N6}; to cent {1:N2}' -f $odds,$printed
$json
if ($WriteTables) {
    $consensusRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
    $gapRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation -Encoding UTF8
    $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Encoding UTF8
}
