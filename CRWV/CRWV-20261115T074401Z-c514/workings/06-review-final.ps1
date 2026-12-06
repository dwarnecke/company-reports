# CRWV review-stage independent recomputation and final JSON validation
# Monetary amounts are USD billions except per-share values; shares are billions.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import only the recorded outcome-driver objects. Suppress the refute report.
$null = . .\04-refute-recompute.ps1

function RevDec([string]$Value) { return [decimal]::Parse($Value,[Globalization.CultureInfo]::InvariantCulture) }
function RF([decimal]$Value,[int]$Digits=6) { return $Value.ToString("N$Digits",[Globalization.CultureInfo]::InvariantCulture) }
function RMin([decimal]$A,[decimal]$B) { if($A -lt $B){return $A}; return $B }

[decimal]$ReviewR=(RevDec '0.0515')+(RevDec '0.0441')
[decimal]$ReviewG=RevDec '0.035'
[decimal]$ReviewShares=RevDec '0.614125724'
[decimal]$ReviewExcess=RevDec '2.540'
[decimal]$ReviewEquity=RevDec '4.025'
[decimal]$ReviewNol=RevDec '4.300'
[decimal]$ReviewTaxRate=RevDec '0.25'
[decimal]$ReviewQ4Revenue=RevDec '4.836'
[decimal]$ReviewQ3Da=RevDec '1.900'
[decimal]$ReviewStub=RevDec '0.5'
[decimal]$ReviewFy27Share=(RevDec '319')/(RevDec '365')

function Review-Tax {
    param([decimal]$Pretax,[decimal]$Nol)
    [decimal]$tax=0; [decimal]$ending=$Nol
    if($Pretax -gt 0){
        [decimal]$offset=RMin $Nol ($Pretax*(RevDec '0.80'))
        $tax=($Pretax-$offset)*$ReviewTaxRate
        $ending=$Nol-$offset
    }
    return [pscustomobject]@{Tax=$tax;Nol=$ending}
}

function Review-BuildInputs {
    param($Outcome,[decimal]$FullQ4Capex)
    [decimal[]]$revenue=@(0)*10
    [decimal[]]$daRatio=@($Outcome.DaRatio)
    [decimal[]]$capex=@(0)*10
    [decimal[]]$wc=@(0)*10
    [decimal]$fy27=$Outcome.ActiveGW[0]*$Outcome.RevPerGW[0]
    $revenue[0]=$ReviewQ4Revenue*$ReviewStub+$fy27*$ReviewFy27Share
    for($i=1;$i -lt 10;$i++){$revenue[$i]=$Outcome.ActiveGW[$i]*$Outcome.RevPerGW[$i]}
    [decimal]$p1Da=$ReviewQ3Da*$ReviewStub+($fy27*$daRatio[0])*$ReviewFy27Share
    $daRatio[0]=$p1Da/$revenue[0]
    $capex[0]=$FullQ4Capex*$ReviewStub+$Outcome.Fy27Capex*$ReviewFy27Share
    for($i=1;$i -le 6;$i++){$capex[$i]=$Outcome.CapexP2P7[$i-1]}
    for($i=0;$i -le 6;$i++){$wc[$i]=$Outcome.WcP1P7[$i]}
    for($i=7;$i -le 9;$i++){$wc[$i]=$Outcome.TerminalNwcRatio*($revenue[$i]-$revenue[$i-1])}
    [decimal]$terminalEbit=$revenue[9]*($Outcome.EbitdaRatio[9]-$daRatio[9])
    [decimal]$terminalNopat=$(if($terminalEbit -gt 0){$terminalEbit*((RevDec '1')-$ReviewTaxRate)}else{RevDec '0'})
    [decimal]$terminalNetInvestment=$terminalNopat*$ReviewG/$ReviewR
    [decimal]$targetCapex=$revenue[9]*$daRatio[9]+$terminalNetInvestment-$wc[9]-$revenue[9]*$Outcome.OtherRatio[9]
    [decimal]$ratio7=$capex[6]/$revenue[6]
    [decimal]$ratio10=$targetCapex/$revenue[9]
    for($i=7;$i -le 9;$i++){
        [decimal]$step=[decimal]($i-6)/(RevDec '3')
        $capex[$i]=$revenue[$i]*($ratio7+($ratio10-$ratio7)*$step)
    }
    return [pscustomobject]@{Revenue=$revenue;DaRatio=$daRatio;Capex=$capex;Wc=$wc}
}

function Review-TerminalPv {
    param($Outcome,$Inputs,[decimal]$Debt,[decimal]$Nol,[decimal]$Df,[decimal]$L,[bool]$AllowBorrowing,[bool]$BuggedDebtRoll)
    [decimal]$revenue=$Inputs.Revenue[9]
    [decimal]$factor=1; [decimal]$pvAt10=0; [decimal]$last=0
    for($k=1;$k -le 400;$k++){
        $revenue*=((RevDec '1')+$ReviewG)
        [decimal]$ebit=$revenue*($Outcome.EbitdaRatio[9]-$Inputs.DaRatio[9])
        [decimal]$pretax=$ebit-$Debt*$Outcome.InterestRate[9]
        $taxResult=Review-Tax -Pretax $pretax -Nol $Nol; $Nol=$taxResult.Nol
        [decimal]$ni=$pretax-$taxResult.Tax
        [decimal]$nopat=$(if($ebit -gt 0){$ebit*((RevDec '1')-$ReviewTaxRate)}else{RevDec '0'})
        [decimal]$netInvestment=$nopat*$ReviewG/$ReviewR
        [decimal]$netBorrow=$(if($AllowBorrowing){$L*$netInvestment}else{RevDec '0'})
        $last=$ni-$netInvestment+$netBorrow
        if($AllowBorrowing -or $BuggedDebtRoll){$Debt+=$L*$netInvestment}
        $factor*=((RevDec '1')+$ReviewR)
        $pvAt10+=$last/$factor
    }
    $pvAt10+=($last*((RevDec '1')+$ReviewG)/($ReviewR-$ReviewG))/$factor
    return $pvAt10/$Df
}

function Review-Outcome {
    param($Outcome,[decimal]$DebtInput,[decimal]$FullQ4Capex,[bool]$CorrectTerminal,[bool]$AllowBorrowing=$true,[bool]$BuggedDebtRoll=$false)
    [decimal]$ic=$DebtInput+$ReviewEquity-$ReviewExcess
    [decimal]$l=$DebtInput/$ic
    $inputs=Review-BuildInputs -Outcome $Outcome -FullQ4Capex $FullQ4Capex
    [decimal]$debt=$DebtInput; [decimal]$nol=$ReviewNol; [decimal]$df=1; [decimal]$pv=0; [decimal]$maxBalanceError=0
    for($i=0;$i -lt 10;$i++){
        [decimal]$rev=$inputs.Revenue[$i]
        [decimal]$da=$rev*$inputs.DaRatio[$i]
        [decimal]$ebit=$rev*($Outcome.EbitdaRatio[$i]-$inputs.DaRatio[$i])
        [decimal]$pretax=$ebit-$debt*$Outcome.InterestRate[$i]
        $taxResult=Review-Tax -Pretax $pretax -Nol $nol; $nol=$taxResult.Nol
        [decimal]$ni=$pretax-$taxResult.Tax
        [decimal]$netInvestment=$inputs.Capex[$i]-$da+$inputs.Wc[$i]+$rev*$Outcome.OtherRatio[$i]
        [decimal]$netBorrow=$(if($AllowBorrowing){$l*$netInvestment}else{RevDec '0'})
        [decimal]$ownerCash=$ni-$netInvestment+$netBorrow
        $ic+=$netInvestment
        if($AllowBorrowing -or $BuggedDebtRoll){$debt+=$l*$netInvestment}
        [decimal]$bookEquity=$ic-$debt
        [decimal]$err=$ic-$debt-$bookEquity; if($err -lt 0){$err=-$err}; if($err -gt $maxBalanceError){$maxBalanceError=$err}
        $df*=((RevDec '1')+$ReviewR); $pv+=$ownerCash/$df
    }
    [decimal]$terminalPv=0
    if($CorrectTerminal){
        $terminalPv=Review-TerminalPv -Outcome $Outcome -Inputs $inputs -Debt $debt -Nol $nol -Df $df -L $l -AllowBorrowing $AllowBorrowing -BuggedDebtRoll $BuggedDebtRoll
    }else{
        [decimal]$rev11=$inputs.Revenue[9]*((RevDec '1')+$ReviewG)
        [decimal]$ebit11=$rev11*($Outcome.EbitdaRatio[9]-$inputs.DaRatio[9])
        [decimal]$pretax11=$ebit11-$debt*$Outcome.InterestRate[9]
        $tax11=Review-Tax -Pretax $pretax11 -Nol $nol
        [decimal]$ni11=$pretax11-$tax11.Tax
        [decimal]$nopat11=$(if($ebit11 -gt 0){$ebit11*((RevDec '1')-$ReviewTaxRate)}else{RevDec '0'})
        [decimal]$netInvestment11=$nopat11*$ReviewG/$ReviewR
        [decimal]$netBorrow11=$(if($AllowBorrowing){$l*$netInvestment11}else{RevDec '0'})
        [decimal]$owner11=$ni11-$netInvestment11+$netBorrow11
        $terminalPv=($owner11/($ReviewR-$ReviewG))/$df
    }
    [decimal]$unfloored=($pv+$terminalPv+$ReviewExcess)/$ReviewShares
    [decimal]$floored=$(if($unfloored -gt 0){$unfloored}else{RevDec '0'})
    return [pscustomobject]@{Floored=$floored;Unfloored=$unfloored;ExplicitPv=$pv;TerminalPv=$terminalPv;EndingDebt=$debt;MaxBalanceError=$maxBalanceError;L=$l}
}

Write-Output ('Known decimal test: 100 / 4 = {0}' -f ((RevDec '100')/(RevDec '4')))
Write-Output ('r={0:P6}; period dates:' -f $ReviewR)
$valuationDate=[datetime]'2026-11-15'
for($i=1;$i -le 10;$i++){Write-Output ('P{0} ends {1:yyyy-MM-dd}' -f $i,$valuationDate.AddYears($i))}

$StageResults=@{}
foreach($outcome in $Outcomes){
    $s0=Review-Outcome -Outcome $outcome -DebtInput (RevDec '46.873') -FullQ4Capex (RevDec '14.442') -CorrectTerminal $false
    $s1=Review-Outcome -Outcome $outcome -DebtInput (RevDec '46.873') -FullQ4Capex (RevDec '14.442') -CorrectTerminal $true
    $s2=Review-Outcome -Outcome $outcome -DebtInput (RevDec '47.522') -FullQ4Capex (RevDec '14.442') -CorrectTerminal $true
    $s3=Review-Outcome -Outcome $outcome -DebtInput (RevDec '47.522') -FullQ4Capex (RevDec '7.350') -CorrectTerminal $true
    $fixedNoBorrow=Review-Outcome -Outcome $outcome -DebtInput (RevDec '47.522') -FullQ4Capex (RevDec '7.350') -CorrectTerminal $true -AllowBorrowing $false
    $buggedNoBorrow=Review-Outcome -Outcome $outcome -DebtInput (RevDec '47.522') -FullQ4Capex (RevDec '7.350') -CorrectTerminal $true -AllowBorrowing $false -BuggedDebtRoll $true
    $StageResults[$outcome.ID]=[pscustomobject]@{Original=$s0;R1=$s1;R2=$s2;Final=$s3;FixedNoBorrow=$fixedNoBorrow;BuggedNoBorrow=$buggedNoBorrow}
    Write-Output ('{0}: original={1} ({2} unfloored); R1={3} ({4}); R2={5} ({6}); final={7} ({8}); terminalPV={9}; explicitPV={10}; debt={11}; balanceError={12}' -f $outcome.ID,(RF $s0.Floored),(RF $s0.Unfloored),(RF $s1.Floored),(RF $s1.Unfloored),(RF $s2.Floored),(RF $s2.Unfloored),(RF $s3.Floored),(RF $s3.Unfloored),(RF $s3.TerminalPv),(RF $s3.ExplicitPv),(RF $s3.EndingDebt),$s3.MaxBalanceError)
    Write-Output ('{0} effects: R1={1} floor/{2} unfloored; R2={3}/{4}; R3={5}/{6}; R5 sensitivity fixed-minus-bugged={7} floor/{8} unfloored' -f $outcome.ID,(RF ($s1.Floored-$s0.Floored)),(RF ($s1.Unfloored-$s0.Unfloored)),(RF ($s2.Floored-$s1.Floored)),(RF ($s2.Unfloored-$s1.Unfloored)),(RF ($s3.Floored-$s2.Floored)),(RF ($s3.Unfloored-$s2.Unfloored)),(RF ($fixedNoBorrow.Floored-$buggedNoBorrow.Floored)),(RF ($fixedNoBorrow.Unfloored-$buggedNoBorrow.Unfloored)))
}

# O5 is a recovery calculation rather than an operating schedule.
[decimal]$o5Unfloored=($ReviewExcess-(RevDec '4')/((RevDec '1')+$ReviewR)-(RevDec '2')/(((RevDec '1')+$ReviewR)*((RevDec '1')+$ReviewR)))/$ReviewShares
[decimal]$o5Floored=$(if($o5Unfloored -gt 0){$o5Unfloored}else{RevDec '0'})
Write-Output ('O5 unfloored={0}; floored={1}' -f (RF $o5Unfloored),(RF $o5Floored))

# R4 TTM baseline check from the recorded filing inputs.
[decimal]$wcReported=(RevDec '0.632')+(RevDec '1.623')-(RevDec '-0.215')
[decimal]$wcCorrected=((RevDec '0.632')-(RevDec '-0.262'))+((RevDec '1.623')-(RevDec '-0.295'))-((RevDec '-0.215')-(RevDec '-0.181'))
[decimal]$ocBeforeOld=(RevDec '-2.527')+(RevDec '5.250')-(RevDec '27.618')+$wcReported-(RevDec '1.210')
[decimal]$ocBeforeNew=(RevDec '-2.527')+(RevDec '5.250')-(RevDec '27.618')+$wcCorrected-(RevDec '1.210')
[decimal]$ocAfterNew=$ocBeforeNew+(RevDec '23.377')
Write-Output ('R4 baseline: WC source {0}->{1}; owner cash before borrow {2}->{3}; after borrow={4}; effect={5}' -f (RF $wcReported),(RF $wcCorrected),(RF $ocBeforeOld),(RF $ocBeforeNew),(RF $ocAfterNew),(RF ($ocBeforeNew-$ocBeforeOld)))

# Final table and weighted-value checks, using the unrounded final values.
$FinalRows=@(
    [pscustomobject]@{ID='O1';Name='Scarcity Flywheel';Probability=(RevDec '0.27');Value=$StageResults['O1'].Final.Floored;Reported=(RevDec '299.84')},
    [pscustomobject]@{ID='O2';Name='Contracted Buildout';Probability=(RevDec '0.38');Value=$StageResults['O2'].Final.Floored;Reported=(RevDec '102.94')},
    [pscustomobject]@{ID='O3';Name='Delivery Impairment';Probability=(RevDec '0.12');Value=$StageResults['O3'].Final.Floored;Reported=(RevDec '0.00')},
    [pscustomobject]@{ID='O4';Name='Demand Reset';Probability=(RevDec '0.14');Value=$StageResults['O4'].Final.Floored;Reported=(RevDec '0.00')},
    [pscustomobject]@{ID='O5';Name='Capital Restructuring';Probability=(RevDec '0.09');Value=$o5Floored;Reported=(RevDec '0.00')}
)
[decimal]$probTotal=($FinalRows|Measure-Object -Property Probability -Sum).Sum
[decimal]$weightedExact=0; [decimal]$weightedRoundedTable=0
foreach($row in $FinalRows){
    $weightedExact+=$row.Probability*$row.Value
    $weightedRoundedTable+=$row.Probability*$row.Reported
    if([math]::Round([double]$row.Value,2)-ne [double]$row.Reported){throw "Reported value mismatch for $($row.ID)"}
}
if([math]::Abs([double]($probTotal-(RevDec '1')))-gt 1e-9){throw 'Probability check failed'}
if([math]::Round([double]$weightedExact,2)-ne 120.07){throw 'Weighted exact value failed'}
if([math]::Round([double]$weightedRoundedTable,2)-ne 120.07){throw 'Weighted rounded-table value failed'}
Write-Output ('Probability total={0}; weighted exact={1}; weighted from rounded table={2}; both round={3:N2}' -f (RF $probTotal 9),(RF $weightedExact 9),(RF $weightedRoundedTable 9),$weightedExact)

# Exact final JSON requested by the review deliverable.
$jsonText=@'
[
  {"name": "Scarcity Flywheel", "probability": 0.27, "fair_value": 299.84},
  {"name": "Contracted Buildout", "probability": 0.38, "fair_value": 102.94},
  {"name": "Delivery Impairment", "probability": 0.12, "fair_value": 0.00},
  {"name": "Demand Reset", "probability": 0.14, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.09, "fair_value": 0.00}
]
'@
$parsed=$jsonText|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON outcome count failed'}
for($i=0;$i -lt $parsed.Count;$i++){
    $props=@($parsed[$i].PSObject.Properties.Name|Sort-Object)
    if(($props -join ',') -ne 'fair_value,name,probability'){throw "JSON property check failed at $i"}
    if($parsed[$i].name -ne $FinalRows[$i].Name){throw "JSON name mismatch at $i"}
    if([decimal]$parsed[$i].probability -ne $FinalRows[$i].Probability){throw "JSON probability mismatch at $i"}
    if([decimal]$parsed[$i].fair_value -ne $FinalRows[$i].Reported){throw "JSON value mismatch at $i"}
}
Write-Output 'JSON parse/schema/table check=PASS'
Write-Output $jsonText

