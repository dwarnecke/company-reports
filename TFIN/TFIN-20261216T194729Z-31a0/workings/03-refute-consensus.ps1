[CmdletBinding()]
param([switch]$ExportFinal)
$ErrorActionPreference='Stop'

# USDm, except EPS. MarketScreener Projected Income Statement and Ratios.
# Use direct Q4 rows for FY26–27 and derive FY28 Q4 from FY28 less its first three quarters.
$annualRevenue=@{2027=529.7d;2028=562.7d}
$annualCommon=@{2027=83.83d;2028=99.56d}
$fourthRevenue=@{2026=128.6d;2027=138.9d;2028=(562.7d-134.8d-139.6d-144.1d)}
$fourthCommon=@{2026=18.41d;2027=24.42d;2028=(99.56d-22.17d-24.17d-26.67d)}
$annualEPS=@{2026=1.95d;2027=3.465d;2028=4.105d}
$annualCommon[2026]=46.95d
$stub=15d/92d
$comparisonStart='2026-12-16'
$comparisonBalance='03-refute-checks.json'
$nolTaxRate=.21d

if(20d*2.5d -ne 50d){throw 'Known multiplication failed'}
$audit=Get-Content -LiteralPath (Join-Path $PSScriptRoot $comparisonBalance) -Raw | ConvertFrom-Json
$cases=$audit.Corrected
$likely=$cases | Where-Object ID -eq 'B'
function Cents([decimal]$amount){[decimal]::Round($amount,2,[MidpointRounding]::AwayFromZero)}
$diagnostics=@()
foreach($period in 1,2){
    $newYear=2026+$period
    $oldYear=$newYear-1
    $cRevenue=$annualRevenue[$newYear]+$stub*($fourthRevenue[$oldYear]-$fourthRevenue[$newYear])
    $cNet=$annualCommon[$newYear]+$stub*($fourthCommon[$oldYear]-$fourthCommon[$newYear])
    $b=$likely.Rows[$period-1]
    $bRevenue=$b.Revenue-$b.ParentInterest
    $weightedRev=0d
    $weightedNet=0d
    foreach($outcome in $cases){
        $row=$b
        if($outcome.Rows){$row=$outcome.Rows[$period-1]}
        $weightedRev+=$outcome.Probability*($row.Revenue-$row.ParentInterest)
        $weightedNet+=$outcome.Probability*$row.Net
    }
    $netGap=$cNet-$b.Net
    $knownTaxBasis=-$nolTaxRate*$b.NOL
    $scale=($cRevenue-$bRevenue)*$b.Net/$bRevenue
    $residual=$netGap-$knownTaxBasis-$scale
    $diagnostics+=[pscustomobject]@{
        Date=([datetime]$comparisonStart).AddYears($period).ToString('yyyy-MM-dd')
        ConsensusRevenue=$cRevenue;ConsensusNet=$cNet;ConsensusEPS=$cNet/$audit.Shares
        WeightedRevenue=$weightedRev;WeightedNet=$weightedNet;WeightedEPS=$weightedNet/$audit.Shares
        BRevenue=$bRevenue;BNet=$b.Net;BEPS=$b.Net/$audit.Shares
        NetGap=$netGap;KnownTaxBasis=$knownTaxBasis;Scale=$scale;Residual=$residual
    }
}
$diagnostics | Format-List
foreach($year in 2026,2027,2028){
    [pscustomobject]@{FiscalYear=$year;PublishedEPS=$annualEPS[$year];ImpliedShares=$annualCommon[$year]/$annualEPS[$year]}
}

if($ExportFinal){
    $outcomes=@()
    $sum=0d
    $weighted=0d
    foreach($outcome in $cases){
        $value=Cents $outcome.Value
        $prob=[decimal]$outcome.Probability
        if($prob -ge .10d -and $prob % .05d -ne 0d){throw 'Probability step'}
        if($prob % .01d -ne 0d){throw 'Probability precision'}
        if([string]::IsNullOrWhiteSpace($outcome.ID) -or [string]::IsNullOrWhiteSpace($outcome.Name)){throw 'Missing outcome field'}
        $sum+=$prob
        $weighted+=$prob*$value
        $outcomes+='  {"name": '+(ConvertTo-Json -InputObject $outcome.Name -Compress)+', "probability": '+$prob.ToString('0.00',[cultureinfo]::InvariantCulture)+', "fair_value": '+$value.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'
    }
    if([math]::Abs($sum-1d) -gt .000000001d){throw 'Probability sum'}
    $json="[`n"+($outcomes -join ",`n")+"`n]"
    $readback=$json | ConvertFrom-Json
    for($i=0;$i -lt $readback.Count;$i++){
        $properties=$readback[$i].PSObject.Properties | ForEach-Object Name
        if(($properties -join ',') -ne 'name,probability,fair_value'){throw 'JSON shape'}
        if($readback[$i].name -ne $cases[$i].Name -or [decimal]$readback[$i].probability -ne [decimal]$cases[$i].Probability -or [decimal]$readback[$i].fair_value -ne (Cents $cases[$i].Value)){throw 'JSON outcome mismatch'}
    }
    if($readback.Count -ne $cases.Count -or $weighted -ne $audit.Weighted){throw 'JSON count or weighted mismatch'}
    "Printed weighted sum: $weighted; rounded: $(Cents $weighted)"
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-verified.json') -Encoding utf8
    $json
}
