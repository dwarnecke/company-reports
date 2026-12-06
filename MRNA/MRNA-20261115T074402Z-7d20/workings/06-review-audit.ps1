# Moderna (MRNA) review-stage audit
# Recomputes every refute-changed outcome, applied finding effects, final weighting,
# and the exact bare-array JSON required by the Review deliverable.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$smoke = [decimal]'1.25' + [decimal]'2.75'
if ($smoke -ne [decimal]'4.00') { throw 'Decimal arithmetic smoke test failed.' }

# Load the stated drivers and independent refute-stage calculation functions.
$priorOutput = @(. .\04-refute-recompute.ps1)

# Recompute O1-O4 using the final corrected financing, timing, fade and share inputs.
$reviewValues=@{}
foreach($o in $outcomes){
    $reviewValues[$o.ID]=Evaluate $o $correctedL $correctedShares $true $true ([decimal]'5') ([decimal]'274')
}

# Recompute the separate O5 pre-event mechanism.
$reviewO5Rows=@(
    [pscustomobject]@{Period=1;NI=[decimal]'-2700';DA=[decimal]'250';Capex=[decimal]'100';WC=[decimal]'-50';Borrow=[decimal]'900'},
    [pscustomobject]@{Period=2;NI=[decimal]'-2550';DA=[decimal]'220';Capex=[decimal]'70';WC=[decimal]'-100';Borrow=[decimal]'0'},
    [pscustomobject]@{Period=3;NI=[decimal]'-1950';DA=[decimal]'180';Capex=[decimal]'40';WC=[decimal]'-10';Borrow=[decimal]'0'}
)
$reviewO5PV=[decimal]'0'
foreach($x in $reviewO5Rows){
    $fcfe=$x.NI+$x.DA-$x.Capex-$x.WC+$x.Borrow
    $reviewO5PV += $fcfe/(DF $r $x.Period)
}
$reviewO5Equity=$reviewO5PV+$excessAssets
$reviewO5Unfloored=$reviewO5Equity/$correctedShares
$reviewO5Value=if($reviewO5Unfloored -lt 0){[decimal]'0'}else{$reviewO5Unfloored}

$final=@(
    [pscustomobject]@{ID='O1';Name='Oncology Platform';Probability=[decimal]'0.34';Value=$reviewValues.O1.PerShare},
    [pscustomobject]@{ID='O2';Name='Melanoma Franchise';Probability=[decimal]'0.41';Value=$reviewValues.O2.PerShare},
    [pscustomobject]@{ID='O3';Name='Vaccine Pivot';Probability=[decimal]'0.17';Value=$reviewValues.O3.PerShare},
    [pscustomobject]@{ID='O4';Name='Funded Retrenchment';Probability=[decimal]'0.06';Value=$reviewValues.O4.PerShare},
    [pscustomobject]@{ID='O5';Name='Capital Restructuring';Probability=[decimal]'0.02';Value=$reviewO5Value}
)

$probabilityTotal=[decimal]'0'
$weighted=[decimal]'0'
foreach($x in $final){
    $probabilityTotal += $x.Probability
    $weighted += $x.Probability*$x.Value
}
if([math]::Abs([double]($probabilityTotal-[decimal]'1')) -gt 1e-9){throw 'Probability total failed.'}
if(($final.ID | Select-Object -Unique).Count -ne 5){throw 'Outcome IDs are not unique.'}
foreach($x in $final){if([string]::IsNullOrWhiteSpace($x.Name)){throw "Missing name for $($x.ID)."}}

# Independently verify the rounded table and the weighted result from rounded values.
$expectedRounded=@{O1=[decimal]'47.13';O2=[decimal]'15.26';O3=[decimal]'5.28';O4=[decimal]'0.00';O5=[decimal]'0.00'}
$weightedFromRounded=[decimal]'0'
foreach($x in $final){
    $rounded=[decimal]::Round($x.Value,2,[MidpointRounding]::AwayFromZero)
    if($rounded -ne $expectedRounded[$x.ID]){throw "Rounded value mismatch for $($x.ID)."}
    $weightedFromRounded += $x.Probability*$rounded
}
$weightedRounded=[decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
$weightedFromRoundedRounded=[decimal]::Round($weightedFromRounded,2,[MidpointRounding]::AwayFromZero)
if($weightedRounded -ne [decimal]'23.18' -or $weightedFromRoundedRounded -ne [decimal]'23.18'){throw 'Weighted value failed cent check.'}

# Recompute inputs and effects behind each applied refute finding.
$reviewDebt=[decimal]'591'+[decimal]'2958'+[decimal]'27'
$reviewInvestedCapital=$reviewDebt+[decimal]'6837'-[decimal]'3976'
$reviewL=$reviewDebt/$reviewInvestedCapital
if($reviewDebt -ne $balanceSheetDebt -or $reviewL -ne $correctedL){throw 'R1 input check failed.'}

$reviewPostMaturityFraction=[decimal](([datetime]'2032-11-15'-[datetime]'2032-03-01').Days)/[decimal](([datetime]'2032-11-15'-[datetime]'2031-11-15').Days)
if($reviewPostMaturityFraction -ne ([decimal]'259'/[decimal]'366')){throw 'R3 timing check failed.'}

function Review-Weighted([string]$Stage){
    $v=[decimal]'0'
    foreach($o in $outcomes){$v += $o.Probability*$results[$Stage][$o.ID].PerShare}
    return $v
}
$appliedEffects=@(
    [pscustomobject]@{Finding='R1';Before=(Review-Weighted 'Modeled');After=(Review-Weighted 'R1')},
    [pscustomobject]@{Finding='R2';Before=(Review-Weighted 'R1');After=(Review-Weighted 'R2')},
    [pscustomobject]@{Finding='R3';Before=(Review-Weighted 'R2');After=(Review-Weighted 'R3')},
    [pscustomobject]@{Finding='R6';Before=(Review-Weighted 'R3');After=$weighted}
)

# Build, parse and structurally validate the final JSON. Fair values deliberately use
# two decimal places in the generated text even though JSON numeric parsing drops zeros.
$jsonLines=@()
foreach($x in $final){
    $probabilityText=$x.Probability.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)
    $fairValueText=$expectedRounded[$x.ID].ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)
    $jsonLines += ('  {"name": "'+$x.Name+'", "probability": '+$probabilityText+', "fair_value": '+$fairValueText+'}')
}
$jsonText="[`n"+($jsonLines -join ",`n")+"`n]"
$parsed=$jsonText | ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON outcome count failed.'}
for($i=0;$i -lt 5;$i++){
    $properties=@($parsed[$i].PSObject.Properties.Name)
    if($properties.Count -ne 3 -or $properties[0] -ne 'name' -or $properties[1] -ne 'probability' -or $properties[2] -ne 'fair_value'){throw "JSON property shape failed at index $i."}
    if($parsed[$i].name -ne $final[$i].Name -or [decimal]$parsed[$i].probability -ne $final[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $expectedRounded[$final[$i].ID]){throw "JSON value mismatch at index $i."}
}

Write-Output 'FINAL OUTCOME RECOMPUTATION'
foreach($x in $final){
    $v=if($x.ID -eq 'O5'){$reviewO5Value}else{$reviewValues[$x.ID].PerShare}
    if($x.ID -eq 'O5'){
        Write-Output ("{0}|P={1}|ExplicitPV={2:N8}|TerminalPV=0.00000000|Unfloored={3:N8}|PerShare={4:N8}" -f $x.ID,$x.Probability,$reviewO5PV,$reviewO5Unfloored,$v)
    } else {
        $e=$reviewValues[$x.ID]
        Write-Output ("{0}|P={1}|ExplicitPV={2:N8}|TerminalPV={3:N8}|Unfloored={4:N8}|PerShare={5:N8}" -f $x.ID,$x.Probability,$e.ExplicitPV,$e.TerminalPV,$e.Unfloored,$v)
    }
}
Write-Output ("ProbabilityTotal={0:N12}|WeightedUnrounded={1:N12}|WeightedRounded={2:N2}|WeightedFromRounded={3:N4}" -f $probabilityTotal,$weighted,$weightedRounded,$weightedFromRounded)
Write-Output 'APPLIED EFFECT CHECKS'
foreach($x in $appliedEffects){Write-Output ("{0}|Before={1:N12}|After={2:N12}|Effect={3:N12}" -f $x.Finding,$x.Before,$x.After,($x.After-$x.Before))}
Write-Output ("R1|Debt={0:N8}|InvestedCapital={1:N8}|L={2:P10}" -f $reviewDebt,$reviewInvestedCapital,$reviewL)
Write-Output ("R3|PostMaturityFraction={0:N12}" -f $reviewPostMaturityFraction)
Write-Output 'JSON'
Write-Output $jsonText
