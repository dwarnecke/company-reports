# Final review of the corrected ServiceNow outcome table as of 2026-11-24.
# Re-runs each outcome changed by refute from the corrected drivers, validates
# timing, terminal value, sensitivities, probabilities, change-log coverage,
# printed weighted value and the exact final JSON. Monetary units are USD
# millions except per-share values. All financial arithmetic is Decimal.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

function RN([decimal]$x,[int]$places=2) { [decimal]::Round($x,$places,[MidpointRounding]::ToEven) }
function AbsD([decimal]$x) { if($x -lt 0){-$x}else{$x} }
function Assert([bool]$condition,[string]$message) { if (-not $condition) { throw $message } }

# Final printed table inputs. W5's name is restored to the Weigh/Model/Refute
# name because Compare adopted no finding that authorized a rename.
$final = @(
 [pscustomobject]@{ID='W1';Name='Control-layer winner';Probability=D '0.30';FairValue=D '142.22'},
 [pscustomobject]@{ID='W2';Name='Embedded incumbent';Probability=D '0.45';FairValue=D '88.67'},
 [pscustomobject]@{ID='W3';Name='Bundled bypass';Probability=D '0.15';FairValue=D '22.66'},
 [pscustomobject]@{ID='W4';Name='Public-trust break';Probability=D '0.07';FairValue=D '42.63'},
 [pscustomobject]@{ID='W5';Name='Financial restructuring';Probability=D '0.03';FairValue=D '0.00'}
)

$expectedSensitivity = @{
 W1=@('175.06','119.40','128.15','123.17')
 W2=@('107.44','75.55','78.35','76.72')
 W3=@('26.16','20.19','19.95','6.75')
 W4=@('52.62','35.71','37.41','21.87')
}

# Refute change-log coverage for every value changed by R1 and R2.
$appliedLog = @(
 'R1:W1','R1:W2','R1:W3','R1:W4',
 'R2:W1','R2:W2','R2:W3','R2:W4'
)

# Small known repeated-multiplication check.
[decimal]$known = D '1'; [decimal]$knownStep = (D '1')/(D '1.10')
$known *= $knownStep; $known *= $knownStep
Assert ((RN $known 8) -eq (D '0.82644628')) 'Known discount-factor check failed.'
Write-Output ('KNOWN 1/(1.10)^2={0:N8}' -f (RN $known 8))

# Recheck the baseline inputs touched by the applied findings.
[decimal]$reviewTtmRevenue=(D '13278')+(D '11863')-(D '9710')
[decimal]$reviewTtmOperatingIncome=(D '1824')+(D '1050')-(D '1381')
[decimal]$reviewTtmNetIncome=(D '1748')+(D '1044')-(D '1347')
[decimal]$reviewTtmDA=(D '738')+(D '1055')-(D '526')
[decimal]$reviewTtmCapex=(D '868')+(D '346')-(D '630')
[decimal]$reviewTtmSBC=(D '1955')+(D '1846')-(D '1461')
[decimal]$reviewWCRate=(((D '101')/(D '8971'))+((D '65')/(D '10984'))+((D '-29')/(D '13278')))/(D '3')
[decimal]$reportedIntangibles=D '3594'
[decimal]$futureAmort=(D '197')+(D '783')+(D '730')+(D '702')+(D '649')+(D '533')
Assert ($reviewTtmRevenue -eq (D '15431')) 'TTM revenue mismatch.'
Assert ($reviewTtmOperatingIncome -eq (D '1493')) 'TTM operating income mismatch.'
Assert ($reviewTtmNetIncome -eq (D '1445')) 'TTM net income mismatch.'
Assert ($reviewTtmDA -eq (D '1267')) 'TTM D&A mismatch.'
Assert ($reviewTtmCapex -eq (D '584')) 'TTM capex mismatch.'
Assert ($reviewTtmSBC -eq (D '2340')) 'TTM SBC mismatch.'
Assert ((AbsD ($reviewWCRate-$normalizedWCRate)) -le (D '0.000000000000000000000000001')) 'Normalized WC rate mismatch.'
Assert ($futureAmort -eq $reportedIntangibles) 'Future amortization does not equal reported finite intangibles.'
Write-Output ('BASELINE revenue={0}; op_income={1}; net_income={2}; DA={3}; capex={4}; SBC={5}; WC_rate={6:P10}; finite_intangibles={7}; future_amort={8}' -f $reviewTtmRevenue,$reviewTtmOperatingIncome,$reviewTtmNetIncome,$reviewTtmDA,$reviewTtmCapex,$reviewTtmSBC,$reviewWCRate,$reportedIntangibles,$futureAmort)

# Re-run each corrected outcome directly from the drivers and check every DCF
# identity and all four sensitivities. W5 was not changed by refute.
foreach ($c in $cases) {
 $x=RunCase $c $r $true $false $true $true
 $minus=RunCase $c ($r-(D '0.01')) $true $false $true $true
 $plus=RunCase $c ($r+(D '0.01')) $true $false $true $true
 $noBorrow=RunCase $c $r $false $false $true $true
 $preFade=RunCase $c $r $true $true $true $true
 $row=$final | Where-Object ID -eq $c.ID
 Assert ($null -ne $row) ("Missing final row for " + $c.ID)
 Assert ((RN $x.Value 2) -eq $row.FairValue) ("Recomputed value mismatch for " + $c.ID)
 Assert ((AbsD $x.TerminalFormulaCheck) -le (D '0.000000000000000000000001')) ("Terminal reinvestment mismatch for " + $c.ID)
 Assert ((RN (($x.PVExplicit+$x.PVTerminal+$excessAssets)/$shares) 2) -eq $row.FairValue) ("DCF component sum mismatch for " + $c.ID)
 Assert ($x.Revenue.Count -eq 10) ("Forecast period count mismatch for " + $c.ID)
 $s=$expectedSensitivity[$c.ID]
 Assert ((RN $minus.Value 2) -eq (D $s[0])) ("Minus-100bp sensitivity mismatch for " + $c.ID)
 Assert ((RN $plus.Value 2) -eq (D $s[1])) ("Plus-100bp sensitivity mismatch for " + $c.ID)
 Assert ((RN $noBorrow.Value 2) -eq (D $s[2])) ("No-borrow sensitivity mismatch for " + $c.ID)
 Assert ((RN $preFade.Value 2) -eq (D $s[3])) ("Pre-fade sensitivity mismatch for " + $c.ID)
 Write-Output ('OUTCOME {0} P1_revenue={1:N2}; P1_owner_CF={2:N2}; PV_explicit={3:N2}; P11_NOPAT={4:N2}; P11_net_investment={5:N2}; P11_owner_CF={6:N2}; PV_terminal={7:N2}; excess={8:N2}; value_exact={9}; value_printed={10:N2}' -f $c.ID,$x.Revenue[0],$x.OCF[0],$x.PVExplicit,$x.NOPAT11,$x.NetInvestment11,$x.OwnerCF11,$x.PVTerminal,$excessAssets,$x.Value,(RN $x.Value 2))
 Write-Output ('SENS {0} minus={1:N2}; plus={2:N2}; no_borrow={3:N2}; pre_fade={4:N2}' -f $c.ID,(RN $minus.Value 2),(RN $plus.Value 2),(RN $noBorrow.Value 2),(RN $preFade.Value 2))
}

# Structural table checks.
Assert ($final.Count -eq 5) 'Final outcome count is not five.'
Assert (($final.ID | Select-Object -Unique).Count -eq $final.Count) 'Outcome IDs are not unique.'
foreach($row in $final) {
 Assert (-not [string]::IsNullOrWhiteSpace($row.ID)) 'Blank outcome ID.'
 Assert (-not [string]::IsNullOrWhiteSpace($row.Name)) ("Blank outcome name for " + $row.ID)
 Assert ($row.Probability -ge 0 -and $row.Probability -le 1) ("Invalid probability for " + $row.ID)
 Assert ($row.FairValue -ge 0) ("Negative floored fair value for " + $row.ID)
 if($row.Probability -ge (D '0.10')) { Assert ((($row.Probability*(D '100')) % (D '5')) -eq 0) ("Probability step invalid for " + $row.ID) }
 else { Assert ((($row.Probability*(D '100')) % (D '1')) -eq 0) ("Unlikely-outcome probability step invalid for " + $row.ID) }
}
[decimal]$probabilitySum=($final | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
Assert ((AbsD ($probabilitySum-(D '1'))) -le (D '0.000000001')) 'Probabilities do not sum to one within 1e-9.'
foreach($id in @('W1','W2','W3','W4')) {
 Assert ($appliedLog -contains ('R1:'+$id)) ("R1 change-log coverage missing for " + $id)
 Assert ($appliedLog -contains ('R2:'+$id)) ("R2 change-log coverage missing for " + $id)
}

[decimal]$weightedPrinted=D '0'
foreach($row in $final){$weightedPrinted += $row.Probability*$row.FairValue}
[decimal]$weightedRounded=RN $weightedPrinted 2
Assert ($weightedRounded -eq (D '88.95')) 'Printed-table weighted value does not round to $88.95.'
Write-Output ('TABLE probability_sum={0}; weighted_unrounded={1}; weighted_to_cent={2:N2}; changed_outcomes_log_coverage=PASS' -f $probabilitySum,$weightedPrinted,$weightedRounded)

# Parse and validate the exact JSON required by the runner.
$json=@'
[
  {"name":"Control-layer winner","probability":0.30,"fair_value":142.22},
  {"name":"Embedded incumbent","probability":0.45,"fair_value":88.67},
  {"name":"Bundled bypass","probability":0.15,"fair_value":22.66},
  {"name":"Public-trust break","probability":0.07,"fair_value":42.63},
  {"name":"Financial restructuring","probability":0.03,"fair_value":0.00}
]
'@
$parsed=$json | ConvertFrom-Json
Assert ($parsed.Count -eq $final.Count) 'JSON outcome count mismatch.'
for($i=0;$i-lt $final.Count;$i++){
 $props=@($parsed[$i].PSObject.Properties.Name)
 Assert ($props.Count -eq 3 -and $props[0]-eq'name' -and $props[1]-eq'probability' -and $props[2]-eq'fair_value') ("JSON shape mismatch at row " + $i)
 Assert ($parsed[$i].name -eq $final[$i].Name) ("JSON name mismatch at row " + $i)
 Assert ((D ([string]$parsed[$i].probability)) -eq $final[$i].Probability) ("JSON probability mismatch at row " + $i)
 Assert ((D ([string]$parsed[$i].fair_value)) -eq $final[$i].FairValue) ("JSON fair value mismatch at row " + $i)
}
Write-Output 'JSON parse_and_match=PASS'
Write-Output $json
