$ErrorActionPreference='Stop'
$raw=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
$final=ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json'))
$segments=@(
    @{Name='Uranium';Current=1989.70;Past=1853.08;EBIT=550.68}
    @{Name='Fuel services';Current=389.38;Past=317.88;EBIT=123.99}
    @{Name='Westinghouse';Current=2393.80;Past=2002.52;EBIT=266.08}
)
function Number([decimal]$Amount,[int]$Precision) {
    $rounded=[decimal]::Round($Amount,$Precision,[MidpointRounding]::AwayFromZero)
    $rounded.ToString("F$Precision",[cultureinfo]::InvariantCulture)
}
function Price([decimal]$Amount) {
    if ($Amount -lt 5) {Number $Amount 2} else {Number $Amount 0}
}
if((Price 12.5) -ne '13' -or (Price 0) -ne '0.00'){throw 'Known rounding check failed'}
$segmentTotal=[decimal]0
foreach($s in $segments){$segmentTotal+=[decimal]$s.Current}
foreach($s in $segments){
    @($s.Name,(Number (100*[decimal]$s.Current/$segmentTotal) 1),(Number (100*([decimal]$s.Current/[decimal]$s.Past-1)) 1),(Number (100*[decimal]$s.EBIT/[decimal]$s.Current) 1)) -join '|'
}
$weighted=[decimal]0
for($i=0;$i -lt $final.Count;$i++){
    $outcome=$final[$i]
    $line=$raw[$i]
    if($outcome.name -ne $line.Name){throw 'Outcome order differs'}
    $weighted+=[decimal]$outcome.probability*[decimal]$outcome.fair_value
    $p10=$annual|Where-Object {$_.P -eq '10' -and $_.ID -eq $line.ID}
    @($outcome.name,(Price $outcome.fair_value),(Price $line.M100),(Price $line.P100),(Price $line.ZeroBorrow),(Price $line.Frozen),(Number ([decimal]$p10.Pr/1000) 2),(Number ([decimal]$p10.Wr/1000) 2)) -join '|'
}
'Weighted '+(Price $weighted)

