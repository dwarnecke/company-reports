[CmdletBinding()]
param()

$ErrorActionPreference='Stop'
$invariant=[System.Globalization.CultureInfo]::InvariantCulture
$outcomes=@(
    [pscustomobject]@{ Id='A'; Name='Dealer Retention'; Probability=[decimal]0.65; Value=[decimal]266.50; Legacy=[decimal]266.866418752399; Portfolio=[decimal]266.45448517; Corrected=[decimal]266.49868304 }
    [pscustomobject]@{ Id='B'; Name='Precision Monetization'; Probability=[decimal]0.25; Value=[decimal]326.42; Legacy=[decimal]326.807892488155; Portfolio=[decimal]326.37620948; Corrected=[decimal]326.42150026 }
    [pscustomobject]@{ Id='C'; Name='Fleet Interoperability'; Probability=[decimal]0.08; Value=[decimal]189.09; Legacy=[decimal]189.41075747689; Portfolio=[decimal]189.04690608; Corrected=[decimal]189.09076207 }
    [pscustomobject]@{ Id='D'; Name='Funding Restructuring'; Probability=[decimal]0.02; Value=[decimal]0.00; Legacy=[decimal]0; Portfolio=[decimal]0; Corrected=[decimal]0 }
)

[decimal]$sum = 0
[decimal]$printedValue = 0
[decimal]$fullPrecision = 0
[decimal]$portfolioEffect = 0
[decimal]$calendarEffect = 0
foreach ($outcome in $outcomes) {
    if ($outcome.Probability -ge [decimal]0.10 -and $outcome.Probability % [decimal]0.05 -ne 0) { throw 'Invalid ordinary probability step.' }
    if ($outcome.Probability -lt [decimal]0.10 -and $outcome.Probability % [decimal]0.01 -ne 0) { throw 'Invalid unlikely probability step.' }
    if ([math]::Round($outcome.Corrected,2) -ne $outcome.Value) { throw "$($outcome.Id) does not round to the printed fair value." }
    $sum += $outcome.Probability
    $printedValue += $outcome.Probability*$outcome.Value
    $fullPrecision += $outcome.Probability*$outcome.Corrected
    $portfolioEffect += $outcome.Probability*($outcome.Portfolio-$outcome.Legacy)
    $calendarEffect += $outcome.Probability*($outcome.Corrected-$outcome.Portfolio)
}
if ([math]::Abs([decimal]($sum-1)) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to 1.' }
if ([math]::Round($printedValue,2) -ne [math]::Round($fullPrecision,2)) { throw 'Weighted fair values disagree at the cent.' }

$entries = foreach ($outcome in $outcomes) {
    $name = ConvertTo-Json -InputObject $outcome.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$outcome.Probability.ToString('F2',$invariant),$outcome.Value.ToString('F2',$invariant)
}
$json = "[`n" + ($entries -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON count mismatch.' }
for ($i=0;$i -lt $parsed.Count;$i++) {
    $case = $parsed[$i]
    if (($case.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected JSON keys.' }
    if ($case.name -cne $outcomes[$i].Name -or [decimal]$case.probability -ne $outcomes[$i].Probability -or [decimal]$case.fair_value -ne $outcomes[$i].Value) { throw 'JSON values disagree with the table.' }
}
'F1 weighted effect {0:F8}; F2 weighted effect {1:F8}; printed weighted {2:F8}; full-precision weighted {3:F8}' -f $portfolioEffect,$calendarEffect,$printedValue,$fullPrecision
$json
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
