Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# INTC review-stage independent rebuild. USD millions except per-share values.
# The segment drivers are loaded from the corrected refute input register, but
# all statements, cash flows, discounting, terminal values and review checks
# below are independently recalculated.

. .\04-refute-check.ps1 | Out-Null

[decimal]$ReviewR = [decimal]0.0956
[decimal]$ReviewShares = 5440
[decimal]$ReviewOldShares = 5378
[decimal]$ReviewExcessAssets = 52803
[decimal]$ReviewDebt0 = 50134
[decimal]$ReviewNwc0 = 3590
[decimal]$ReviewPpe0 = 105314
[decimal]$ReviewOther0 = 33136
[decimal]$ReviewL = $ReviewDebt0 / ($ReviewNwc0+$ReviewPpe0+$ReviewOther0)
[decimal]$ReviewNciShare = 0.057
[decimal]$ReviewQ4Nci = 250
[decimal]$ReviewFy27Nci = 1100
[decimal]$ReviewFy28Nci = 1100
[decimal]$ReviewP1Nci = $ReviewQ4Nci*41/91 + $ReviewFy27Nci*324/364
[decimal]$ReviewP2Nci = $ReviewFy27Nci*40/364 + $ReviewFy28Nci*324/364

[decimal]$DecimalTest = [decimal]0.1+[decimal]0.2
if ($DecimalTest -ne [decimal]0.3) { throw 'Decimal arithmetic test failed.' }
if ($ReviewR -ne [decimal]0.0956) { throw 'Rate check failed.' }
if ($ReviewP2Nci -ne [decimal]1100) { throw 'NCI timing check failed.' }

function Review-OperatingCase([System.Collections.IDictionary]$c) {
    [decimal]$debt=$ReviewDebt0
    [decimal]$nwc=$ReviewNwc0
    [decimal]$ppe=$ReviewPpe0
    [decimal]$other=$ReviewOther0
    [decimal]$df=1
    [decimal]$pv=0
    [decimal]$cumNetInv=0
    [decimal]$cumImpair=0
    $rows=[System.Collections.Generic.List[object]]::new()

    for($i=0;$i-lt 10;$i++) {
        [decimal]$revenue=$c.C[$i]+$c.D[$i]+$c.F[$i]+$c.O[$i]
        [decimal]$ebit=$revenue*($c.GM[$i]-$c.Op[$i])
        [decimal]$interest=$debt*$InterestRates[$i]
        [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax-gt 0){$pretax*$c.Tax[$i]}else{0}
        [decimal]$conNi=$pretax-$tax
        [decimal]$nci=if($i-eq 0){$ReviewP1Nci}elseif($i-eq 1){$ReviewP2Nci}elseif($conNi-gt 0){$conNi*$ReviewNciShare}else{0}
        [decimal]$commonNi=$conNi-$nci
        [decimal]$da=$revenue*$c.DA[$i]
        [decimal]$capex=$revenue*$c.Cap[$i]
        [decimal]$endNwc=$revenue*$c.WC[$i]
        [decimal]$dWc=$endNwc-$nwc
        [decimal]$otherInv=$revenue*$c.Other[$i]
        [decimal]$netInv=$capex-$da+$dWc+$otherInv
        [decimal]$borrow=$ReviewL*$netInv
        [decimal]$ownerCash=$commonNi+$da-$capex-$dWc-$otherInv+$borrow
        $debt+=$borrow
        $ppe+=$capex-$da-$c.Imp[$i]
        $other+=$otherInv
        [decimal]$ic=$endNwc+$ppe+$other
        $cumNetInv+=$netInv
        $cumImpair+=$c.Imp[$i]
        [decimal]$balanceResidual=$ic-(($ReviewNwc0+$ReviewPpe0+$ReviewOther0)+$cumNetInv-$cumImpair)
        $df*=(1+$ReviewR)
        [decimal]$periodPv=$ownerCash/$df
        $pv+=$periodPv
        $rows.Add([pscustomobject]@{
            Period=$i+1
            EndDate=([datetime]'2027-11-15').AddYears($i).ToString('yyyy-MM-dd')
            Revenue=$revenue; EBIT=$ebit; Interest=$interest; Tax=$tax; NCI=$nci; CommonNI=$commonNi
            DA=$da; Capex=$capex; dWC=$dWc; Other=$otherInv; NetInvestment=$netInv; NetBorrowing=$borrow
            OwnerCash=$ownerCash; DiscountFactor=$df; PV=$periodPv; Debt=$debt; PPE=$ppe; IC=$ic
            Impairment=$c.Imp[$i]; BalanceResidual=$balanceResidual
        })
        $nwc=$endNwc
    }

    $last=$rows[9]
    [decimal]$termRevenue=$last.Revenue*(1+$c.g)
    [decimal]$termEbit=$termRevenue*($c.GM[9]-$c.Op[9])
    [decimal]$termNopat=$termEbit*(1-$c.Tax[9])
    [decimal]$termInterest=$last.Debt*$InterestRates[9]
    [decimal]$termPretax=$termEbit-$termInterest
    [decimal]$termTax=if($termPretax-gt 0){$termPretax*$c.Tax[9]}else{0}
    [decimal]$termConNi=$termPretax-$termTax
    [decimal]$termNci=if($termConNi-gt 0){$termConNi*$ReviewNciShare}else{0}
    [decimal]$termCommonNi=$termConNi-$termNci
    [decimal]$termDA=$termRevenue*$c.DA[9]
    [decimal]$termCapex=$termRevenue*$c.Cap[9]
    [decimal]$termDwc=$c.WC[9]*($termRevenue-$last.Revenue)
    [decimal]$termOther=$termRevenue*$c.Other[9]
    [decimal]$reportedTermNetInv=$termCapex-$termDA+$termDwc+$termOther
    [decimal]$termNetInv=$reportedTermNetInv
    [string]$terminalAdjustment='none'
    if($c.ID-in @('O2','O3')) {
        $termNetInv=$termNopat*$c.g/$ReviewR
        $terminalAdjustment='RONIC capped at r'
    }
    [decimal]$termBorrow=$ReviewL*$termNetInv
    [decimal]$termOwnerCash=$termCommonNi-(1-$ReviewL)*$termNetInv
    [decimal]$terminalValue=$termOwnerCash/($ReviewR-$c.g)
    [decimal]$terminalPv=$terminalValue/$last.DiscountFactor
    [decimal]$unfloored=$pv+$terminalPv+$ReviewExcessAssets
    [decimal]$equity=if($unfloored-gt 0){$unfloored}else{0}
    [decimal]$perShare=$equity/$ReviewShares
    return [pscustomobject]@{
        ID=$c.ID;Name=$c.Name;Probability=$c.P;Rows=$rows;PVFlows=$pv;TerminalRevenue=$termRevenue
        TerminalEBIT=$termEbit;TerminalNOPAT=$termNopat;TerminalCommonNI=$termCommonNi
        ReportedTerminalNetInvestment=$reportedTermNetInv;TerminalNetInvestment=$termNetInv
        TerminalNetBorrowing=$termBorrow;TerminalOwnerCash=$termOwnerCash;TerminalValue=$terminalValue
        TerminalPV=$terminalPv;UnflooredEquity=$unfloored;Equity=$equity;PerShare=$perShare
        Discount10=$last.DiscountFactor;TerminalAdjustment=$terminalAdjustment
        MaxBalanceResidual=($rows|ForEach-Object{[math]::Abs([double]$_.BalanceResidual)}|Measure-Object -Maximum).Maximum
    }
}

function Review-O5 {
    [decimal[]]$rev=@(58500,52000)
    [decimal[]]$gm=@([decimal]0.32,[decimal]0.25)
    [decimal[]]$op=@([decimal]0.44773,[decimal]0.37108)
    [decimal[]]$cap=@(9800,8320)
    [decimal[]]$da=@(11700,10400)
    [decimal[]]$other=@(1170,1040)
    [decimal[]]$nwcRatio=@([decimal]0.0613675213675213675213675214,[decimal]0.0690384615384615384615384615)
    [decimal]$nwc=$ReviewNwc0
    [decimal]$df=1
    [decimal]$pv=0
    for($i=0;$i-lt 2;$i++) {
        [decimal]$ebit=$rev[$i]*($gm[$i]-$op[$i])
        [decimal]$ni=$ebit-$ReviewDebt0*$InterestRates[$i]
        [decimal]$endNwc=$rev[$i]*$nwcRatio[$i]
        [decimal]$dWc=$endNwc-$nwc
        [decimal]$ownerCash=$ni+$da[$i]-$cap[$i]-$dWc-$other[$i]
        $df*=(1+$ReviewR)
        $pv+=$ownerCash/$df
        $nwc=$endNwc
    }
    [decimal]$unfloored=$pv
    return [pscustomobject]@{Unfloored=$unfloored;PerShare=$(if($unfloored-gt 0){$unfloored/$ReviewShares}else{[decimal]0})}
}

$ReviewResults=[ordered]@{}
foreach($c in $Cases){$ReviewResults[$c.ID]=Review-OperatingCase $c}
$ReviewO5=Review-O5

$Published=[ordered]@{
    O1=[decimal]27.842536540
    O2=[decimal]20.339421629
    O3=[decimal]17.208900333
    O4=[decimal]0.231596770
    O5=[decimal]0
}
$Probability=[ordered]@{O1=[decimal]0.18;O2=[decimal]0.32;O3=[decimal]0.25;O4=[decimal]0.20;O5=[decimal]0.05}
$FinalName=[ordered]@{O1='External scale';O2='Product engine';O3='Fab-lite reset';O4='Capital drag';O5='Forced restructuring'}

[decimal]$probabilitySum=0
[decimal]$weighted=0
foreach($id in @('O1','O2','O3','O4')) {
    if([math]::Abs([double]($ReviewResults[$id].PerShare-$Published[$id]))-gt 0.0000005){throw "$id does not reproduce"}
    $probabilitySum+=$Probability[$id]
    $weighted+=$Probability[$id]*$ReviewResults[$id].PerShare
}
if($ReviewO5.PerShare-ne 0){throw 'O5 floor check failed'}
$probabilitySum+=$Probability.O5
$weighted+=$Probability.O5*$ReviewO5.PerShare
if([math]::Abs([double]($probabilitySum-1))-gt 0.000000001){throw "Probability sum failed: $probabilitySum"}

# Reproduce the compare-stage applied-finding ledger and change-log sequence.
$RefuteBefore=[ordered]@{O1=[decimal]28.418597170;O2=[decimal]20.853107127;O3=[decimal]17.741490988;O4=[decimal]0.589956750;O5=[decimal]0}
$AfterNci=[ordered]@{O1=[decimal]28.163517809;O2=[decimal]20.573903619;O3=[decimal]17.407292267;O4=[decimal]0.234266722;O5=[decimal]0}
[decimal]$refuteWeighted=0
[decimal]$afterNciWeighted=0
foreach($id in @('O1','O2','O3','O4','O5')) {
    $refuteWeighted+=$Probability[$id]*$RefuteBefore[$id]
    $afterNciWeighted+=$Probability[$id]*$AfterNci[$id]
    [decimal]$shareRecalc=$AfterNci[$id]*$ReviewOldShares/$ReviewShares
    if([math]::Abs([double]($shareRecalc-$Published[$id]))-gt 0.0000005){throw "$id share change-log failed"}
}

# Exact JSON that will be emitted in the report. It must contain only the three
# required fields and repeat rounded table values.
$JsonText=@'
[
  {"name": "External scale", "probability": 0.18, "fair_value": 27.84},
  {"name": "Product engine", "probability": 0.32, "fair_value": 20.34},
  {"name": "Fab-lite reset", "probability": 0.25, "fair_value": 17.21},
  {"name": "Capital drag", "probability": 0.20, "fair_value": 0.23},
  {"name": "Forced restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@
$ParsedJson=$JsonText|ConvertFrom-Json
if($ParsedJson.Count-ne 5){throw 'JSON outcome count failed'}
[decimal]$jsonProbability=0
[decimal]$jsonWeighted=0
for($i=0;$i-lt 5;$i++) {
    $id=@('O1','O2','O3','O4','O5')[$i]
    $propertyNames=@($ParsedJson[$i].PSObject.Properties.Name)
    if($propertyNames.Count-ne 3-or $propertyNames[0]-ne'name'-or $propertyNames[1]-ne'probability'-or $propertyNames[2]-ne'fair_value'){throw "JSON form failed at $id"}
    if($ParsedJson[$i].name-ne$FinalName[$id]){throw "JSON name failed at $id"}
    if([decimal]$ParsedJson[$i].probability-ne$Probability[$id]){throw "JSON probability failed at $id"}
    [decimal]$rounded=[math]::Round($Published[$id],2)
    if([decimal]$ParsedJson[$i].fair_value-ne$rounded){throw "JSON value failed at $id"}
    $jsonProbability+=[decimal]$ParsedJson[$i].probability
    $jsonWeighted+=[decimal]$ParsedJson[$i].probability*[decimal]$ParsedJson[$i].fair_value
}
if($jsonProbability-ne 1){throw 'JSON probability sum failed'}

Write-Output ("CHECKS|decimal={0}|r={1}|P1 NCI={2:F9}|P2 NCI={3:F9}|probability={4:F12}" -f $DecimalTest,$ReviewR,$ReviewP1Nci,$ReviewP2Nci,$probabilitySum)
Write-Output ("WEIGHTED|unrounded={0:F12}|to-cent={1:F2}|rounded-JSON-weighted={2:F12}|JSON-to-cent={3:F2}" -f $weighted,[math]::Round($weighted,2),$jsonWeighted,[math]::Round($jsonWeighted,2))
Write-Output ("CHANGELOG|C2 weighted {0:F9}->{1:F9}|effect={2:F9}" -f $refuteWeighted,$afterNciWeighted,($afterNciWeighted-$refuteWeighted))
Write-Output ("CHANGELOG|C3 weighted {0:F9}->{1:F9}|effect={2:F9}" -f $afterNciWeighted,$weighted,($weighted-$afterNciWeighted))
Write-Output "RECOMPUTED|Outcome|Published|Review|Difference|PV flows|PV terminal|Equity|DF10|Max BS residual"
foreach($id in @('O1','O2','O3','O4')) {
    $z=$ReviewResults[$id]
    Write-Output ("RECOMPUTED|{0}|{1:F9}|{2:F9}|{3:F12}|{4:F6}|{5:F6}|{6:F6}|{7:F12}|{8:F12}" -f $id,$Published[$id],$z.PerShare,($z.PerShare-$Published[$id]),$z.PVFlows,$z.TerminalPV,$z.Equity,$z.Discount10,$z.MaxBalanceResidual)
}
Write-Output ("RECOMPUTED|O5|{0:F9}|{1:F9}|{2:F12}|unfloored={3:F6}" -f $Published.O5,$ReviewO5.PerShare,($ReviewO5.PerShare-$Published.O5),$ReviewO5.Unfloored)
Write-Output "CHANGED SCHEDULES|Outcome|P|End|Revenue|EBIT|NCI|NI common|D&A|Capex|dWC|Other reinv|Net borrow|Owner cash|DF|PV|Debt|PPE|IC|Impairment"
foreach($id in @('O1','O2','O3','O4')) {
    foreach($row in $ReviewResults[$id].Rows) {
        Write-Output ("SCHEDULE|{0}|{1}|{2}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}|{9:F6}|{10:F6}|{11:F6}|{12:F6}|{13:F12}|{14:F6}|{15:F6}|{16:F6}|{17:F6}|{18:F6}" -f $id,$row.Period,$row.EndDate,$row.Revenue,$row.EBIT,$row.NCI,$row.CommonNI,$row.DA,$row.Capex,$row.dWC,$row.Other,$row.NetBorrowing,$row.OwnerCash,$row.DiscountFactor,$row.PV,$row.Debt,$row.PPE,$row.IC,$row.Impairment)
    }
    $z=$ReviewResults[$id]
    Write-Output ("TERMINAL|{0}|Revenue={1:F6}|EBIT={2:F6}|NOPAT={3:F6}|NI common={4:F6}|reported net inv={5:F6}|used net inv={6:F6}|net borrow={7:F6}|owner cash={8:F6}|TV={9:F6}|PV terminal={10:F6}|adjustment={11}" -f $id,$z.TerminalRevenue,$z.TerminalEBIT,$z.TerminalNOPAT,$z.TerminalCommonNI,$z.ReportedTerminalNetInvestment,$z.TerminalNetInvestment,$z.TerminalNetBorrowing,$z.TerminalOwnerCash,$z.TerminalValue,$z.TerminalPV,$z.TerminalAdjustment)
}
Write-Output "JSON"
Write-Output $JsonText

