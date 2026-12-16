param([switch]$Export)
$ErrorActionPreference = 'Stop'

# External inputs are only used for this diagnostic. USD millions, registered shares in millions.
$shares = [decimal]193.902983
$vendor = @{
    Revenue = [decimal[]](93380,94990,94920)
    NetIncome = [decimal[]](1580,1840,2010)
    EPS = [decimal[]](9.50,11.04,12.05)
}
$qdd = @{ Revenue=[decimal[]](93864,96805,97996); EPS=[decimal[]](9.34,10.82,11.64) }
$yahoo = @{ Q426Revenue=[decimal]24270; Q426EPS=[decimal]3.17; FY27Revenue=[decimal]95660; FY27EPS=[decimal]10.95 }
$mch = @{ DCF=[decimal]74.63; QuarterlyWeightedShares=[decimal]194.049; Dilution=[decimal]0.015; StaleNetDebt=[decimal]14426 }
$companyNetDebt = [decimal](16746-524-366)
$periods = @(
    @{ Period=1; First=0; Second=1; EarlierFraction=[decimal]16/365; LaterFraction=[decimal]349/365 }
    @{ Period=2; First=1; Second=2; EarlierFraction=[decimal]16/365; LaterFraction=[decimal]350/366 }
)
$results = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$forecast = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$p = @{}
foreach ($line in $results) { $p[$line.ID]=[decimal]$line.Probability }

function Blend($values, $period) {
    $values[$period.First]*$period.EarlierFraction+$values[$period.Second]*$period.LaterFraction
}

if ((Blend ([decimal[]](365,365)) $periods[0]) -ne 365) { throw 'Known stub blend did not reconcile.' }

$comparison = foreach ($period in $periods) {
    $number = $period.Period
    $window = @($forecast | Where-Object Year -eq $number)
    $likely = $window | Where-Object ID -eq 'A'
    [decimal]$revenue = $likely.Revenue
    [decimal]$ni = $likely.NetIncome
    $outsideRevenue = Blend $vendor.Revenue $period
    $outsideNI = Blend $vendor.NetIncome $period
    $outsideDatedEPS = Blend $vendor.EPS $period
    $scale = ($outsideRevenue-$revenue)*$ni/$revenue
    $gap = $outsideNI-$ni
    $rest = $gap-$scale
    if ([math]::Abs($gap-$scale-$rest) -gt [decimal]0.000000001) { throw 'Difference did not reconcile.' }
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    [decimal]$survival = 0
    foreach ($line in $window) {
        $weightedRevenue += $p[$line.ID]*[decimal]$line.Revenue
        $weightedNI += $p[$line.ID]*[decimal]$line.NetIncome
        $survival += $p[$line.ID]
    }
    [pscustomobject]@{
        Period=$number; ARevenue=$revenue; ANetIncome=$ni; AEPS=$ni/$shares
        SolventRevenueContribution=$weightedRevenue; SolventNIContribution=$weightedNI; SolventEPSContribution=$weightedNI/$shares
        ConditionalRevenue=$weightedRevenue/$survival; ConditionalNI=$weightedNI/$survival; ConditionalEPS=$weightedNI/($shares*$survival)
        VendorRevenue=$outsideRevenue; VendorRebasedNI=$outsideNI; VendorEPSAtOurShares=$outsideNI/$shares; VendorDatedEPSUnrebasedShares=$outsideDatedEPS
        QDDRevenue=(Blend $qdd.Revenue $period); QDDEPSUnrebasedShares=(Blend $qdd.EPS $period)
        IncomeGap=$gap; Scale=$scale; BasisPlusMargin=$rest
    }
}

$invariant = [Globalization.CultureInfo]::InvariantCulture
[decimal]$printedWeighted = 0
[decimal]$probTotal = 0
$entries = foreach ($line in $results) {
    $probability = [decimal]$line.Probability
    $fairValue = [decimal]::Round([decimal]$line.Corrected,2)
    $probTotal += $probability
    $printedWeighted += $probability*$fairValue
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json $line.Name -Compress),$probability.ToString('0.00',$invariant),$fairValue.ToString('0.00',$invariant)
}
$json = "[`n"+($entries -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $results.Count -or [math]::Abs($probTotal-1) -gt [decimal]0.000000001) { throw 'Outcome count or probability check failed.' }
[decimal]$jsonWeighted = 0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $properties = @($item.PSObject.Properties.Name)
    if (($properties -join ',') -cne 'name,probability,fair_value') { throw 'Unexpected outcome JSON fields.' }
    if ($item.name -cne $results[$i].Name -or [decimal]$item.probability -ne [decimal]$results[$i].Probability -or [decimal]$item.fair_value -ne [decimal]::Round([decimal]$results[$i].Corrected,2)) { throw 'Outcome JSON does not match the outcome table.' }
    $jsonWeighted += [decimal]$item.probability*[decimal]$item.fair_value
}
if ($jsonWeighted -ne $printedWeighted) { throw 'JSON weighted value differs from printed table.' }

$mchShares = $mch.QuarterlyWeightedShares*(1+$mch.Dilution)
$mchShareOnly = $mch.DCF*$mchShares/$shares
$mchDebtAndShare = ($mch.DCF*$mchShares-($companyNetDebt-$mch.StaleNetDebt))/$shares
$impliedVendorShares = for ($i=0; $i -lt 3; $i++) { $vendor.NetIncome[$i]/$vendor.EPS[$i] }
$yahooP1Revenue = $yahoo.Q426Revenue*([decimal]16/92)+$yahoo.FY27Revenue*([decimal]349/365)
$yahooP1EPS = $yahoo.Q426EPS*([decimal]16/92)+$yahoo.FY27EPS*([decimal]349/365)
'Published-cent weighted value {0:F5} -> {1:F2}' -f $printedWeighted,$printedWeighted
'MCH source shares {0:F6}, share-only diagnostic {1:F2}, debt and share diagnostic {2:F2}; dated net debt comparison {3} vs {4} millions.' -f $mchShares,$mchShareOnly,$mchDebtAndShare,$mch.StaleNetDebt,$companyNetDebt
'Implied vendor denominators from separate headline NI/EPS: {0:N2}m / {1:N2}m / {2:N2}m.' -f $impliedVendorShares[0],$impliedVendorShares[1],$impliedVendorShares[2]
'Yahoo P1 quarter-stub diagnostic, sales {0:N2}m and EPS {1:N4} before share-denominator adjustment.' -f $yahooP1Revenue,$yahooP1EPS
$comparison | Format-List
$json
if ($Export) {
    $comparison | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8
}
