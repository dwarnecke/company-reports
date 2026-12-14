$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$shares = 132.533708d+0.295d
$quarterWeight = 20d/92d
$federalRate = 0.21d
$openingTaxAsset = 13.208d

# MarketScreener Projected Income Statement, annual and quarterly, retrieved December 11.
$salesAnnual = 976.3d,1223d
$niAnnual = 121.4d,175.5d
$ebitAnnual = 216.7d,283.2d
$interestAnnual = 60.55d,49.15d
$salesQ4 = 223.2d,277.5d,($salesAnnual[1]-269.9d-301.8d-327.7d)
$niQ4 = 25.97d,38.63d,($niAnnual[1]-30.39d-34.55d-39.82d)
$ebitQ4 = 47.33d,63.09d,($ebitAnnual[1]-61.73d-68.13d-76.23d)
$interestQ4 = 16.85d,14.33d,($interestAnnual[1]-14.98d-14.98d-14.98d)

$rows = Import-Csv -LiteralPath (Join-Path $dir '03-refute-final-schedules.csv')
$cards = Get-Content -LiteralPath (Join-Path $dir '03-refute-valuation-checks.json') -Raw | ConvertFrom-Json
$final = @($cards | Where-Object Stage -eq 'Final')
$ids = 'A','B','C','E','D'
$total = 0d
$precise = 0d
$printed = 0d
$serialized = [System.Collections.Generic.List[string]]::new()
$audit = [System.Collections.Generic.List[string]]::new()
foreach ($id in $ids) {
    $entry = @($final | Where-Object Id -eq $id)
    if ($entry.Count -ne 1 -or !$entry[0].Name) { throw "Missing or duplicate case $id" }
    $entry = $entry[0]
    $p = [decimal]$entry.P
    if ($p -ge 0.10d -and $p % 0.05d -ne 0d) { throw "Invalid probability increment for $id" }
    if ($p % 0.01d -ne 0d -or $p -lt 0d) { throw "Invalid probability for $id" }
    $value = [decimal]$entry.Value
    $shown = [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero)
    $total += $p
    $precise += $p*$value
    $printed += $p*$shown
    $name = ConvertTo-Json -InputObject $entry.Name -Compress
    $object = '  {"name": ' + $name + ', "probability": ' + $p.ToString('0.00',[cultureinfo]::InvariantCulture) + ', "fair_value": ' + $shown.ToString('0.00',[cultureinfo]::InvariantCulture) + '}'
    $serialized.Add($object)
    $audit.Add(('{0} {1} {2:F2} {3:F2}' -f $id,$entry.Name,$p,$shown))
}
if ([math]::Abs(1d-$total) -gt 0.000000001d) { throw 'Probabilities do not sum to 1' }
if ([decimal]::Round($printed,2) -ne [decimal]::Round($precise,2)) { throw 'Printed and unrounded weighted values disagree to the cent' }
$json = "[`n"+($serialized -join ",`n")+"`n]"
$check = ConvertFrom-Json -InputObject $json
if ($check.Count -ne $ids.Count) { throw 'Invalid JSON array' }
for ($i=0; $i -lt $ids.Count; $i++) {
    $card = $final | Where-Object Id -eq $ids[$i]
    if (($check[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $check[$i].name -ne $card.Name -or [decimal]$check[$i].probability -ne [decimal]$card.P -or
        [decimal]$check[$i].fair_value -ne [decimal]::Round([decimal]$card.Value,2,[MidpointRounding]::AwayFromZero)) { throw 'JSON and outcome table differ' }
}
$json | Set-Content -LiteralPath (Join-Path $dir '03-refute-outcome-check.json') -Encoding UTF8
Write-Output ('Weighted unrounded {0:F9}; from printed {1:F6}; final {2:F2}' -f $precise,$printed,$printed)
$audit | Write-Output

$comparisons = for ($i=0; $i -lt 2; $i++) {
    $period = $i+1
    $consSales = $salesAnnual[$i]+$quarterWeight*($salesQ4[$i]-$salesQ4[$i+1])
    $consNi = $niAnnual[$i]+$quarterWeight*($niQ4[$i]-$niQ4[$i+1])
    $consEbit = $ebitAnnual[$i]+$quarterWeight*($ebitQ4[$i]-$ebitQ4[$i+1])
    $consInterest = $interestAnnual[$i]+$quarterWeight*($interestQ4[$i]-$interestQ4[$i+1])
    $mostLikely = $rows | Where-Object { $_.Id -eq 'A' -and [int]$_.Period -eq $period }
    $aRevenue = [decimal]$mostLikely.Sales
    $aIncome = [decimal]$mostLikely.NI
    $knownInterestTax = [decimal]$mostLikely.TaxAsset-$openingTaxAsset
    $knownGoodwillTax = -[decimal]$mostLikely.GoodwillTaxDeduction*$federalRate
    $openingTaxAsset = [decimal]$mostLikely.TaxAsset
    $expectedSales = 0d
    $expectedIncome = 0d
    $coverage = 0d
    foreach ($scenario in $rows | Where-Object { [int]$_.Period -eq $period }) {
        $p = [decimal]($final | Where-Object Id -eq $scenario.Id).P
        $expectedSales += $p*[decimal]$scenario.Sales
        $expectedIncome += $p*[decimal]$scenario.NI
        $coverage += $p
    }
    $gap = $consNi-$aIncome
    $basis = $knownGoodwillTax+$knownInterestTax
    $scale = ($consSales-$aRevenue)*$aIncome/$aRevenue
    $residual = $gap-$basis-$scale
    if ([math]::Abs($gap-($basis+$scale+$residual)) -gt 0.000000001d) { throw 'Net income bridge does not add up' }
    [pscustomobject][ordered]@{
        Period=$period;ConsensusSales=$consSales;ConsensusNI=$consNi;ConsensusEPS=$consNi/$shares;ConsensusEBIT=$consEbit;ConsensusInterest=$consInterest
        CaseASales=$aRevenue;CaseANI=$aIncome;CaseAEPS=$aIncome/$shares;CaseAEBIT=[decimal]$mostLikely.EBIT;CaseAInterest=[decimal]$mostLikely.Interest
        Coverage=$coverage;WeightedSales=$expectedSales;WeightedNI=$expectedIncome;WeightedEPS=$expectedIncome/$shares
        ConditionalSales=$expectedSales/$coverage;ConditionalNI=$expectedIncome/$coverage;ConditionalEPS=$expectedIncome/$coverage/$shares
        Gap=$gap;GoodwillBookAdjustment=$knownGoodwillTax;InterestBookAdjustment=$knownInterestTax;KnownBasis=$basis;Scale=$scale;Residual=$residual
    }
}
$comparisons | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $dir '03-refute-consensus.csv')
$comparisons | Format-List | Out-String | Write-Output
