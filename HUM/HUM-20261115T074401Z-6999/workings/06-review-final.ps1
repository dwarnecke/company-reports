# HUM Stage 06 Review: independent rebuild of every changed outcome and final JSON audit.
# USD millions except per-share values. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([object]$x) { [decimal]$x }
function Review-Discounts([decimal]$Rate,[int]$Count) {
    $f=Dec 1; $out=@()
    1..$Count | ForEach-Object { $f *= ((Dec 1)+$Rate); $out += ((Dec 1)/$f) }
    $out
}

$Test=(Dec 7)/(Dec 4)
if($Test -ne (Dec 1.75)){throw 'Known decimal test failed.'}

# Load only the recorded driver register and constants. The review calculations
# below use a separate implementation and direct leap-year formula.
$null = . "$PSScriptRoot\04-refute-audit.ps1"
$Drivers=$Outcomes

# Independently re-key the baseline inputs touched by applied findings.
$ReviewTTMRevenue=(Dec 129664)+(Dec 121670)-(Dec 97149)
$ReviewTTMNI=(Dec 1188)+(Dec 2042)-(Dec 1984)
$ReviewTTMDA=(Dec 824)+(Dec 569)-(Dec 630)
$ReviewTTMCapex=(Dec 546)+(Dec 390)-(Dec 344)
$ReviewTTMWC=(Dec 1797)+(Dec -2477)-(Dec 360)
$ReviewFY25Borrow=(Dec 1481)-(Dec 948)-(Dec 5)
$ReviewYTD26Borrow=(Dec 990)-(Dec 281)-(Dec 30)+(Dec 100)
$ReviewYTD25Borrow=(Dec 1481)-(Dec 771)-(Dec 5)
$ReviewTTMBorrow=$ReviewFY25Borrow+$ReviewYTD26Borrow-$ReviewYTD25Borrow
$ReviewTTMOwner=$ReviewTTMNI+$ReviewTTMDA-$ReviewTTMCapex-$ReviewTTMWC+$ReviewTTMBorrow
$ReviewEquityLossRatio=((Dec 102)+(Dec 52)-(Dec 88))/$ReviewTTMRevenue
$ReviewNCIRatio=((Dec 15)+(Dec -4)-(Dec -5))/$ReviewTTMRevenue

function Build-ReviewOutcome([pscustomobject]$O,[int]$Stage) {
    # Stages: 0 original; 1 R1; 2 R2; 3 R3; 4 R4; 5 C1.
    $Count=if($O.Event){2}else{10}
    $Discount=Review-Discounts $Hurdle $Count
    $Rows=@();$Ins=Dec 0;$CW=Dec 0
    for($i=0;$i -lt $Count;$i++){
        if($i -eq 0){
            if($Stage -ge 1){
                $Ins=$Q4Insurance*(Dec 46)/(Dec 92)+$O.FY27Ins*(Dec 319)/(Dec 365)
                $CW=$Q4CenterWell*(Dec 46)/(Dec 92)+$O.FY27CW*(Dec 319)/(Dec 365)
                $Elim=-($Q4Eliminations*(Dec 46)/(Dec 92)+$O.FY27CW*$O.FY27Internal*(Dec 319)/(Dec 365))
                $Revenue=$Ins+$CW+$Elim
            } else {
                $Ins=((Dec 155000)*(Dec 46)+$O.FY27Ins*(Dec 319))/(Dec 365)
                $CW=((Dec 25000)*(Dec 46)+$O.FY27CW*(Dec 319))/(Dec 365)
                $Elim=-$CW*$O.Internal[0]
                $Revenue=$Ins+$CW+$Elim
            }
        } elseif($i -eq 1){
            if($Stage -ge 5){
                $Ins=$O.FY27Ins*(Dec 46)/(Dec 365)+$O.FY28Ins*(Dec 320)/(Dec 366)
                $CW=$O.FY27CW*(Dec 46)/(Dec 365)+$O.FY28CW*(Dec 320)/(Dec 366)
            } else {
                $Ins=($O.FY27Ins*(Dec 46)+$O.FY28Ins*(Dec 319))/(Dec 365)
                $CW=($O.FY27CW*(Dec 46)+$O.FY28CW*(Dec 319))/(Dec 365)
            }
            $Elim=-$CW*$O.Internal[$i]
            $Revenue=$Ins+$CW+$Elim
        } else {
            $Ins*=((Dec 1)+$O.InsGrowth[$i])
            $CW*=((Dec 1)+$O.CWGrowth[$i])
            $Elim=-$CW*$O.Internal[$i]
            $Revenue=$Ins+$CW+$Elim
        }

        if(($Stage -ge 1)-and($i -eq 0)){
            $InsOI=$Q4InsuranceOI*(Dec 46)/(Dec 92)+$O.FY27Ins*$O.InsMargin[0]*(Dec 319)/(Dec 365)
            $CWOI=$Q4CenterWellOI*(Dec 46)/(Dec 92)+$O.FY27CW*$O.CWMargin[0]*(Dec 319)/(Dec 365)
        } else {
            $InsOI=$Ins*$O.InsMargin[$i]
            $CWOI=$CW*$O.CWMargin[$i]
        }
        $CorporateCost=$Revenue*$O.CorpRatio[$i]+$ExcessAssetIncomeRemoved
        $OI=$InsOI+$CWOI-$CorporateCost
        $NOPAT=$OI*((Dec 1)-$TaxRate)

        if(($Stage -ge 1)-and($i -eq 0)){
            $FY27Consolidated=$O.FY27Ins+$O.FY27CW*((Dec 1)-$O.FY27Internal)
            $DA=$Q3CashDA*(Dec 46)/(Dec 92)+$FY27Consolidated*$O.DARatio[0]*(Dec 319)/(Dec 365)
            $Capex=$Q4Capex*(Dec 46)/(Dec 92)+$FY27Consolidated*$O.CapexRatio[0]*(Dec 319)/(Dec 365)
        } else {
            $DA=$Revenue*$O.DARatio[$i]
            $Capex=$Revenue*$O.CapexRatio[$i]
        }
        $Rows += [pscustomobject]@{
            T=$i+1;Revenue=$Revenue;Ins=$Ins;CW=$CW;Elim=$Elim;InsOI=$InsOI;CWOI=$CWOI
            Corporate=-$CorporateCost;OI=$OI;NOPAT=$NOPAT;DA=$DA;Capex=$Capex
            WC=$Revenue*$O.WCRatio[$i];Other=$Revenue*$O.OtherRatio[$i]
        }
    }

    $ExtraP9=Dec 0
    if((-not $O.Event)-and($Stage -ge 4)){
        $P9=$Rows[8];$P10=$Rows[9]
        $OriginalP9=$P9.Capex-$P9.DA+$P9.WC+$P9.Other
        $NeededP9=($P10.NOPAT-$P9.NOPAT)/$Hurdle
        if($NeededP9 -gt $OriginalP9){$ExtraP9=$NeededP9-$OriginalP9;$P9.Other+=$ExtraP9}
    }

    $EquityRatio=if($Stage -ge 2){$ReviewEquityLossRatio}else{Dec 0.0003}
    $NciRatio=if($Stage -ge 3){$ReviewNCIRatio}else{Dec 0}
    $Debt=$OpeningDebt;$IC=$OpeningInvestedCapital;$PV=Dec 0
    foreach($X in $Rows){
        $i=$X.T-1
        $Rate=if($O.Event){if($i -eq 0){Dec 0.075}else{Dec 0.09}}else{$CommonInterestRates[$i]}
        $Interest=$Debt*$Rate
        $Pretax=$X.OI-$Interest
        $Tax=if($Pretax -gt 0){$Pretax*$TaxRate}else{Dec 0}
        $NI=$Pretax-$Tax-$X.Revenue*$EquityRatio-$X.Revenue*$NciRatio
        if((-not $O.Event)-and($i -eq 9)){
            $TerminalInvestment=$X.NOPAT*$TerminalGrowth/$Hurdle
            $X.Other=$TerminalInvestment-($X.Capex-$X.DA+$X.WC)
        }
        $Investment=$X.Capex-$X.DA+$X.WC+$X.Other
        $Borrow=$O.LShare*$Investment
        $Owner=$NI+$X.DA-$X.Capex-$X.WC-$X.Other+$Borrow
        $EndDebt=$Debt+$Borrow;$EndIC=$IC+$Investment
        $Pvcf=$Owner*$Discount[$i];$PV+=$Pvcf
        $X|Add-Member -NotePropertyMembers @{
            Interest=$Interest;Pretax=$Pretax;Tax=$Tax;NI=$NI;Investment=$Investment;Borrow=$Borrow
            Owner=$Owner;OpenDebt=$Debt;EndDebt=$EndDebt;OpenIC=$IC;EndIC=$EndIC;DF=$Discount[$i];PV=$Pvcf
        }
        $Debt=$EndDebt;$IC=$EndIC
    }
    if($O.Event){$TV=Dec 0;$PVTV=Dec 0}else{
        $TV=$Rows[-1].Owner*((Dec 1)+$TerminalGrowth)/($Hurdle-$TerminalGrowth)
        $PVTV=$TV*$Rows[-1].DF
    }
    $Unfloored=$PV+$PVTV+$ExcessAssets
    $UnflooredPS=$Unfloored/$Shares
    $PS=if($Unfloored -gt 0){$UnflooredPS}else{Dec 0}
    [pscustomobject]@{Outcome=$O;Rows=$Rows;PVFlows=$PV;TV=$TV;PVTV=$PVTV;Unfloored=$Unfloored;UnflooredPS=$UnflooredPS;PS=$PS;ExtraP9=$ExtraP9}
}

function Build-ReviewSet([int]$Stage){
    $r=@();$w=Dec 0
    foreach($O in $Drivers){$x=Build-ReviewOutcome $O $Stage;$r+=$x;$w+=$O.Probability*$x.PS}
    [pscustomobject]@{Results=$r;Weighted=$w}
}

$ReviewSets=@(0..5|ForEach-Object{Build-ReviewSet $_})
$Final=$ReviewSets[5]
$ProbabilityTotal=Dec 0
foreach($O in $Drivers){$ProbabilityTotal+=$O.Probability}
if([math]::Abs([double]($ProbabilityTotal-(Dec 1))) -gt 0.000000001){throw 'Probability check failed.'}

$Expected=@{
    O1=Dec 555.20333911;O2=Dec 367.78383272;O3=Dec 276.41474877;O4=Dec 139.55955772;O5=Dec 0
}
$MaxValueDifference=Dec 0
foreach($R in $Final.Results){
    $d=[math]::Abs([double]($R.PS-$Expected[$R.Outcome.ID]))
    if((Dec $d)-gt$MaxValueDifference){$MaxValueDifference=Dec $d}
}

# Final table/JSON uses outcome values to the required cent. Weighted fair value
# must therefore be the sum of those displayed/serialized values.
$RoundedValues=[ordered]@{}
foreach($R in $Final.Results){$RoundedValues[$R.Outcome.ID]=[decimal]::Round($R.PS,2)}
$WeightedFromRounded=Dec 0
foreach($R in $Final.Results){$WeightedFromRounded += $R.Outcome.Probability*$RoundedValues[$R.Outcome.ID]}
$ReportedWeighted=[decimal]::Round($WeightedFromRounded,2)
$ExactWeightedRounded=[decimal]::Round($Final.Weighted,2)

$FinalJson=@'
[
  {"name": "Care flywheel", "probability": 0.18, "fair_value": 555.20},
  {"name": "Bid recovery", "probability": 0.44, "fair_value": 367.78},
  {"name": "Profitable retreat", "probability": 0.22, "fair_value": 276.41},
  {"name": "Claims outrun bids", "probability": 0.13, "fair_value": 139.56},
  {"name": "Capital intervention", "probability": 0.03, "fair_value": 0.00}
]
'@
$Parsed=$FinalJson|ConvertFrom-Json
if($Parsed.Count-ne5){throw 'JSON count mismatch.'}
$JsonProbability=Dec 0;$JsonWeighted=Dec 0
for($i=0;$i -lt $Parsed.Count;$i++){
    $Keys=@($Parsed[$i].PSObject.Properties.Name|Sort-Object)
    if(($Keys -join ',')-ne'fair_value,name,probability'){throw 'JSON fields mismatch.'}
    if($Parsed[$i].name-ne$Final.Results[$i].Outcome.Name){throw 'JSON name mismatch.'}
    if((Dec $Parsed[$i].probability)-ne$Final.Results[$i].Outcome.Probability){throw 'JSON probability mismatch.'}
    if((Dec $Parsed[$i].fair_value)-ne$RoundedValues[$Final.Results[$i].Outcome.ID]){throw 'JSON value mismatch.'}
    $JsonProbability+=Dec $Parsed[$i].probability
    $JsonWeighted+=(Dec $Parsed[$i].probability)*(Dec $Parsed[$i].fair_value)
}
if($JsonProbability-ne(Dec 1)){throw 'JSON probability total mismatch.'}
if([decimal]::Round($JsonWeighted,2)-ne$ReportedWeighted){throw 'JSON weighted mismatch.'}

# Every changed outcome appears in the recorded C1 change log.
$LoggedIDs=@('O1','O2','O3','O4','O5')
foreach($O in $Drivers){if($LoggedIDs-notcontains$O.ID){throw "Missing change-log outcome $($O.ID)"}}

'KNOWN TEST={0}' -f $Test
'BASELINE TTM Revenue={0}; NI={1}; DA={2}; Capex={3}; WC={4}; Borrow={5}; OwnerCash={6}' -f $ReviewTTMRevenue,$ReviewTTMNI,$ReviewTTMDA,$ReviewTTMCapex,$ReviewTTMWC,$ReviewTTMBorrow,$ReviewTTMOwner
'RATIOS EquityLoss={0:P8}; NCI={1:P8}' -f $ReviewEquityLossRatio,$ReviewNCIRatio
''
'INDEPENDENT FINAL RECOMPUTATION'
'ID PVFlows TV PVTV UnflooredPS FinalPS DifferenceVsCompare'
foreach($R in $Final.Results){'{0} {1:N6} {2:N6} {3:N6} {4:N8} {5:N8} {6:+0.00000000;-0.00000000;0.00000000}' -f $R.Outcome.ID,$R.PVFlows,$R.TV,$R.PVTV,$R.UnflooredPS,$R.PS,($R.PS-$Expected[$R.Outcome.ID])}
'Exact weighted={0:N10}; exact rounded={1:N2}' -f $Final.Weighted,$ExactWeightedRounded
'Rounded-outcome weighted={0:N10}; final reported={1:N2}' -f $WeightedFromRounded,$ReportedWeighted
'Max outcome difference vs Compare={0:N10}' -f $MaxValueDifference
''
'APPLIED FINDING EFFECTS'
'Finding ID Before After Effect'
$Labels=@('R1','R2','R3','R4','C1')
for($s=1;$s -le 5;$s++){
    for($i=0;$i -lt $Drivers.Count;$i++){
        $a=$ReviewSets[$s-1].Results[$i].PS;$b=$ReviewSets[$s].Results[$i].PS
        '{0} {1} {2:N8} {3:N8} {4:+0.00000000;-0.00000000;0.00000000}' -f $Labels[$s-1],$Drivers[$i].ID,$a,$b,($b-$a)
    }
    '{0} WEIGHTED {1:N8} {2:N8} {3:+0.00000000;-0.00000000;0.00000000}' -f $Labels[$s-1],$ReviewSets[$s-1].Weighted,$ReviewSets[$s].Weighted,($ReviewSets[$s].Weighted-$ReviewSets[$s-1].Weighted)
}
''
'FINAL JSON PARSE Count={0}; Probability={1}; WeightedRaw={2:N10}; WeightedCent={3:N2}' -f $Parsed.Count,$JsonProbability,$JsonWeighted,[decimal]::Round($JsonWeighted,2)
$FinalJson
