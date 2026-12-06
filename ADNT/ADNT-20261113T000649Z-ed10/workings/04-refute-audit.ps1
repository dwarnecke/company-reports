$ErrorActionPreference = 'Stop'

# Adient refute-stage independent recomputation. USD millions except per-share
# values and decimal ratios. This script does not call the model-stage script.
# It rebuilds the TTM baseline and the DCF from the disclosed driver arrays.

function D([string]$x) { [decimal]$x }
function A([string]$x) { @($x.Split(',') | ForEach-Object { D $_ }) }
function R2([decimal]$x) { [math]::Round($x,2) }
function Pct([decimal]$x,[decimal]$y) { if($y -eq 0){D '0'}else{[math]::Round(($x/$y)*(D '100'),4)} }

if ((D '2') + (D '3') -ne (D '5')) { throw 'Decimal test failed' }

# Filing-based TTM, FY2025 + nine months FY2026 - nine months FY2025.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY=D '14535'; CYTD=D '11438'; PYTD=D '10847'},
    [pscustomobject]@{Line='Net income attributable to Adient'; FY=D '-281'; CYTD=D '30'; PYTD=D '-299'},
    [pscustomobject]@{Line='D&A'; FY=D '325'; CYTD=D '246'; PYTD=D '242'},
    [pscustomobject]@{Line='Capital expenditures'; FY=D '245'; CYTD=D '205'; PYTD=D '166'},
    [pscustomobject]@{Line='Working-capital investment'; FY=D '45'; CYTD=D '-10'; PYTD=D '142'}
)

Write-Output 'TTM INDEPENDENT RECOMPUTATION'
$ttmInputs | ForEach-Object {
    [pscustomobject]@{Line=$_.Line; FY2025=$_.FY; Current9M=$_.CYTD; Prior9M=$_.PYTD; TTM=$_.FY+$_.CYTD-$_.PYTD}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

# Constants independently transcribed from the primary-source observations.
$treasury = D '0.0510'
$erp = D '0.0441'
$r = $treasury + $erp
$shares = D '76.1'
$excessCash = D '86'
$openingDebt = D '2352'
$openingCash = D '800'
$openingPPE = D '1401'
$openingNWC = (D '1975')+(D '690')+(D '495')-(D '3058')-(D '656')
$openingOtherNOA = D '2634'
$openingIC = $openingCash+$openingPPE+$openingNWC+$openingOtherNOA
$L = $openingDebt/$openingIC
$w1 = (D '322')/(D '365')
$w2 = (D '43')/(D '365')

if ($r -ne (D '0.0951')) { throw 'Rate check failed' }
if ($openingIC -ne (D '4281')) { throw 'Opening IC check failed' }

function Config {
    param([string]$ID,[string]$Name,[decimal]$Probability,[hashtable]$Growth,[hashtable]$Margin,
        [decimal[]]$Corp,[decimal[]]$DA,[decimal[]]$Capex,[decimal[]]$WC,[decimal[]]$Other,
        [decimal[]]$SBC,[decimal[]]$NCI,[decimal[]]$TaxRate,[decimal[]]$TaxFloor,
        [decimal[]]$InterestRate,[decimal]$G,[int]$DefaultPeriod)
    [pscustomobject]@{ID=$ID;Name=$Name;Probability=$Probability;Growth=$Growth;Margin=$Margin;Corp=$Corp;
        DA=$DA;Capex=$Capex;WC=$WC;Other=$Other;SBC=$SBC;NCI=$NCI;TaxRate=$TaxRate;
        TaxFloor=$TaxFloor;InterestRate=$InterestRate;G=$G;DefaultPeriod=$DefaultPeriod}
}

$o1 = Config 'O1' 'Localized renewal' (D '.27') @{
    Americas=A '-.008,.030,.032,.030,.025,.020,.018,.016,.015,.014,.013';
    EMEA=A '-.020,-.005,0,.005,.010,.010,.012,.012,.013,.013,.012';
    Asia=A '.030,.070,.070,.060,.050,.040,.035,.030,.025,.022,.020';
    Corp=A '.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010'
} @{
    Americas=A '.058,.061,.063,.065,.066,.067,.066,.065,.065,.064,.064';
    EMEA=A '.030,.036,.041,.046,.049,.050,.050,.050,.049,.049,.048';
    Asia=A '.140,.138,.133,.127,.122,.120,.118,.117,.116,.115,.115'
} (A '-92,-94,-96,-98,-100,-102,-104,-106,-108,-110,-112') `
  (A '.0220,.0218,.0216,.0214,.0212,.0210,.0210,.0210,.0210,.0210,.0210') `
  (A '.0210,.0210,.0210,.0210,.0210,.0210,.0212,.0214,.0216,.0218,.0220') `
  (A '.001,.001,.001,.001,.001,.001,.001,.001,.001,.001,.001') `
  (A '.0065,.0055,.0045,.0038,.0033,.0030,.0030,.0030,.0030,.0030,.0030') `
  (A '.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022') `
  (A '.026,.025,.024,.023,.022,.021,.020,.020,.020,.020,.020') `
  (A '.25,.25,.25,.25,.25,.25,.25,.25,.25,.25,.25') `
  (A '110,105,100,95,90,85,80,75,70,65,60') `
  (A '.0775,.0775,.0775,.0775,.075,.075,.075,.075,.075,.075,.075') (D '.015') 0

$o2 = Config 'O2' 'Managed stagnation' (D '.48') @{
    Americas=A '-.015,0,.005,.005,.007,.008,.008,.009,.010,.011,.011';
    EMEA=A '-.020,-.010,-.005,0,.003,.005,.007,.008,.009,.010,.010';
    Asia=A '.020,.030,.025,.025,.023,.020,.020,.018,.017,.016,.015';
    Corp=A '.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010'
} @{
    Americas=A '.055,.056,.057,.058,.059,.059,.059,.058,.058,.057,.057';
    EMEA=A '.027,.028,.029,.030,.031,.031,.030,.030,.029,.029,.028';
    Asia=A '.137,.135,.133,.132,.131,.130,.129,.128,.127,.126,.125'
} (A '-92,-94,-96,-98,-100,-102,-104,-106,-108,-110,-112') `
  (A '.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022') `
  (A '.0205,.0200,.0195,.0192,.0190,.0190,.0192,.0194,.0196,.0198,.0200') `
  (A '.001,.001,.001,.001,.001,.001,.001,.001,.001,.001,.001') `
  (A '.0070,.0065,.0060,.0055,.0050,.0045,.0043,.0042,.0041,.0040,.0040') `
  (A '.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022') `
  (A '.026,.026,.026,.026,.026,.026,.026,.026,.026,.026,.026') `
  (A '.28,.28,.28,.28,.28,.28,.28,.28,.28,.28,.28') `
  (A '110,105,100,95,90,85,80,75,70,65,60') `
  (A '.0775,.0775,.0775,.0775,.080,.080,.080,.080,.080,.080,.080') (D '.010') 0

$o3 = Config 'O3' 'Customer squeeze' (D '.22') @{
    Americas=A '-.030,-.060,-.050,-.040,-.020,-.010,0,.005,.007,.008,.009';
    EMEA=A '-.040,-.070,-.060,-.050,-.030,-.020,-.010,0,.005,.008,.010';
    Asia=A '0,-.040,-.040,-.020,0,.010,.015,.015,.015,.015,.015';
    Corp=A '.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010'
} @{
    Americas=A '.050,.045,.042,.040,.039,.040,.041,.042,.043,.044,.045';
    EMEA=A '.018,.012,.008,.005,.005,.007,.010,.012,.014,.015,.016';
    Asia=A '.125,.120,.115,.110,.105,.103,.103,.103,.102,.102,.102'
} (A '-92,-93,-94,-95,-96,-97,-98,-99,-100,-101,-102') `
  (A '.022,.022,.022,.022,.022,.022,.022,.022,.022,.022,.022') `
  (A '.0185,.0180,.0175,.0170,.0170,.0172,.0174,.0176,.0178,.0180,.0180') `
  (A '-.002,-.001,0,0,0,0,0,0,0,0,0') `
  (A '.009,.009,.0085,.008,.0075,.007,.007,.007,.007,.007,.007') `
  (A '.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022,.0022') `
  (A '.025,.025,.025,.025,.025,.025,.025,.025,.025,.025,.025') `
  (A '.25,.25,.25,.25,.25,.25,.25,.25,.25,.25,.25') `
  (A '90,75,60,50,50,50,50,50,50,50,50') `
  (A '.080,.0825,.085,.0875,.095,.095,.095,.095,.095,.095,.095') (D '0') 0

$o4 = Config 'O4' 'Refinancing failure' (D '.03') @{
    Americas=A '-.050,-.100,-.100,-.080,-.050,0,0,0,0,0,0';
    EMEA=A '-.060,-.100,-.100,-.080,-.050,0,0,0,0,0,0';
    Asia=A '-.020,-.080,-.080,-.060,-.040,0,0,0,0,0,0';
    Corp=A '.010,.010,.010,.010,.010,0,0,0,0,0,0'
} @{
    Americas=A '.045,.030,.015,0,-.010,0,0,0,0,0,0';
    EMEA=A '.010,0,-.010,-.020,-.030,0,0,0,0,0,0';
    Asia=A '.110,.080,.050,.030,.020,0,0,0,0,0,0'
} (A '-92,-93,-94,-95,-96,0,0,0,0,0,0') `
  (A '.022,.022,.022,.022,.022,0,0,0,0,0,0') `
  (A '.018,.016,.014,.012,.010,0,0,0,0,0,0') `
  (A '-.003,-.004,-.004,-.003,-.002,0,0,0,0,0,0') `
  (A '.010,.012,.014,.016,.018,0,0,0,0,0,0') `
  (A '.0022,.0022,.0022,.0022,.0022,0,0,0,0,0,0') `
  (A '.025,.025,.025,.025,.025,0,0,0,0,0,0') `
  (A '.25,.25,.25,.25,.25,0,0,0,0,0,0') `
  (A '80,60,40,30,20,0,0,0,0,0,0') `
  (A '.0825,.090,.100,.115,.130,.130,.130,.130,.130,.130,.130') (D '0') 5

$configs=@($o1,$o2,$o3,$o4)
$openingSegments=@{Americas=D '7369';EMEA=D '4742';Asia=D '3148';Corp=D '-91'}

function FiscalSeries($c) {
    $s=@{}
    foreach($seg in @('Americas','EMEA','Asia','Corp')) {
        $a=@(); $v=$openingSegments[$seg]
        foreach($g in $c.Growth[$seg]) { $v=$v*((D '1')+$g); $a+=$v }
        $s[$seg]=$a
    }
    $s
}
function W($a,[int]$i) { $a[$i]*$w1+$a[$i+1]*$w2 }

function Build {
    param($c,[bool]$CorrectTiming,[bool]$RebuildTerminal)
    $f=FiscalSeries $c
    $rows=@(); $debt=$openingDebt; $ppe=$openingPPE; $nwc=$openingNWC; $other=$openingOtherNOA
    $df=D '1'; $pv=D '0'
    for($i=0;$i -lt 10;$i++) {
        $p=$i+1
        if($c.DefaultPeriod -gt 0 -and $p -ge $c.DefaultPeriod) {
            $df=$df*((D '1')+$r)
            $rows += [pscustomobject]@{P=$p;Revenue=D '0';EBITDA=D '0';DA=D '0';SBC=D '0';EBIT=D '0';Interest=D '0';Tax=D '0';NCI=D '0';NI=D '0';Capex=D '0';WC=D '0';Other=D '0';NetInv=D '0';Borrow=D '0';OCF=D '0';PV=D '0';IC=D '0';Debt=D '0';DF=$df}
            continue
        }
        $revA=W $f.Americas $i; $revE=W $f.EMEA $i; $revS=W $f.Asia $i; $revC=W $f.Corp $i
        $rev=$revA+$revE+$revS+$revC
        $ebA=@();$ebE=@();$ebS=@();$daF=@();$capF=@();$wcF=@();$othF=@();$sbcF=@();$nciF=@()
        for($j=0;$j -lt 11;$j++) {
            $fyRev=$f.Americas[$j]+$f.EMEA[$j]+$f.Asia[$j]+$f.Corp[$j]
            $ebA += $f.Americas[$j]*$c.Margin.Americas[$j]
            $ebE += $f.EMEA[$j]*$c.Margin.EMEA[$j]
            $ebS += $f.Asia[$j]*$c.Margin.Asia[$j]
            $daF += $fyRev*$c.DA[$j]; $capF += $fyRev*$c.Capex[$j]
            $wcF += $fyRev*$c.WC[$j]; $othF += $fyRev*$c.Other[$j]
            $sbcF += $fyRev*$c.SBC[$j]; $nciF += $f.Asia[$j]*$c.NCI[$j]
        }
        $ebitda=(W $ebA $i)+(W $ebE $i)+(W $ebS $i)+(W $c.Corp $i)
        $da=W $daF $i; $cap=W $capF $i; $wc=W $wcF $i; $oth=W $othF $i
        $sbc=W $sbcF $i; $nci=W $nciF $i
        if($CorrectTiming) {
            $interestRate=$c.InterestRate[$i]*$w1+$c.InterestRate[$i+1]*$w2
            $taxRate=$c.TaxRate[$i]*$w1+$c.TaxRate[$i+1]*$w2
            $taxFloor=$c.TaxFloor[$i]*$w1+$c.TaxFloor[$i+1]*$w2
        } else {
            $interestRate=$c.InterestRate[$i]; $taxRate=$c.TaxRate[$i]; $taxFloor=$c.TaxFloor[$i]
        }
        $interest=$debt*$interestRate; $ebit=$ebitda-$da-$sbc; $pretax=$ebit-$interest
        $tax=$taxFloor; if($pretax -gt 0 -and $pretax*$taxRate -gt $tax){$tax=$pretax*$taxRate}
        $ni=$pretax-$tax-$nci; $netInv=$cap-$da+$wc+$oth; $borrow=$L*$netInv
        $ocf=$ni+$da-$cap-$wc-$oth+$borrow
        $debt+=$borrow; $ppe+=$cap-$da; $nwc+=$wc; $other+=$oth; $ic=$openingCash+$ppe+$nwc+$other
        $df=$df*((D '1')+$r); $pvCF=$ocf/$df; $pv+=$pvCF
        $rows += [pscustomobject]@{P=$p;Revenue=$rev;EBITDA=$ebitda;DA=$da;SBC=$sbc;EBIT=$ebit;Interest=$interest;Tax=$tax;NCI=$nci;NI=$ni;Capex=$cap;WC=$wc;Other=$oth;NetInv=$netInv;Borrow=$borrow;OCF=$ocf;PV=$pvCF;IC=$ic;Debt=$debt;DF=$df}
    }
    $tv=D '0';$pvTV=D '0';$term=$null
    if($c.DefaultPeriod -eq 0) {
        $last=$rows[9];$g=$c.G
        $tr=$last.Revenue*((D '1')+$g);$te=$last.EBITDA*((D '1')+$g);$td=$last.DA*((D '1')+$g)
        $ts=$last.SBC*((D '1')+$g);$tc=$last.Capex*((D '1')+$g);$tw=$last.WC*((D '1')+$g);$to=$last.Other*((D '1')+$g)
        $tNetInv=$tc-$td+$tw+$to;$tBorrow=$L*$tNetInv
        if($RebuildTerminal) {
            $tEBIT=$te-$td-$ts; $tInterest=$last.Debt*$c.InterestRate[10]; $tPretax=$tEBIT-$tInterest
            $tTax=$c.TaxFloor[10]; if($tPretax -gt 0 -and $tPretax*$c.TaxRate[10] -gt $tTax){$tTax=$tPretax*$c.TaxRate[10]}
            $tNCI=$last.NCI*((D '1')+$g); $tNI=$tPretax-$tTax-$tNCI
        } else {
            $tEBIT=$last.EBIT*((D '1')+$g);$tInterest=$last.Interest*((D '1')+$g);$tTax=$last.Tax*((D '1')+$g);$tNCI=$last.NCI*((D '1')+$g);$tNI=$last.NI*((D '1')+$g)
        }
        $tOCF=$tNI+$td-$tc-$tw-$to+$tBorrow;$tv=$tOCF/($r-$g);$pvTV=$tv/$last.DF
        $nopat=$tEBIT*((D '1')-$c.TaxRate[10]);$lastNopat=$last.EBIT*((D '1')-$c.TaxRate[10])
        $incrementalROIC=if($tNetInv -ne 0){($nopat-$lastNopat)/$tNetInv}else{D '0'}
        $growthROIC=if($nopat -ne 0 -and $tNetInv -ne 0){$g/($tNetInv/$nopat)}else{D '0'}
        $term=[pscustomobject]@{Revenue=$tr;EBIT=$tEBIT;Interest=$tInterest;Tax=$tTax;NI=$tNI;NetInv=$tNetInv;Borrow=$tBorrow;OCF=$tOCF;NOPAT=$nopat;IncrementalROIC=$incrementalROIC;GrowthROIC=$growthROIC}
    }
    $unfloored=$pv+$pvTV+$excessCash;$equity=if($unfloored -lt 0){D '0'}else{$unfloored}
    [pscustomobject]@{Rows=$rows;PV=$pv;PVTV=$pvTV;TV=$tv;Unfloored=$unfloored;PerShare=$equity/$shares;Terminal=$term}
}

$reported=@{O1=D '46.09';O2=D '20.36';O3=D '0';O4=D '0'}
$base=@{};$timed=@{};$correct=@{}
foreach($c in $configs) {
    $base[$c.ID]=Build $c $false $false
    $timed[$c.ID]=Build $c $true $false
    $correct[$c.ID]=Build $c $true $true
}

Write-Output 'INDEPENDENT RECOMPUTATION AND CORRECTIONS'
$table=foreach($c in $configs){
    [pscustomobject]@{Outcome=$c.ID;Modeled=$reported[$c.ID];Independent=R2 $base[$c.ID].PerShare;
        TimingCorrected=R2 $timed[$c.ID].PerShare;FullyCorrected=R2 $correct[$c.ID].PerShare;
        UnflooredCorrected=R2 $correct[$c.ID].Unfloored}
}
$table | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

$sum=($configs|Measure-Object Probability -Sum).Sum
$weightedBase=D '0';$weightedCorrect=D '0'
foreach($c in $configs){$weightedBase += $c.Probability*$base[$c.ID].PerShare;$weightedCorrect += $c.Probability*$correct[$c.ID].PerShare}
Write-Output "Probability sum=$sum"
Write-Output "Weighted independent=$(R2 $weightedBase)"
Write-Output "Weighted corrected=$(R2 $weightedCorrect)"
Write-Output 'CORRECTION EFFECTS (UNROUNDED INPUTS, CENT OUTPUT)'
$weightedTimingEffect=D '0';$weightedTerminalEffect=D '0';$weightedTotalEffect=D '0'
$effectRows=@(foreach($c in $configs){
    $timingEffect=$timed[$c.ID].PerShare-$base[$c.ID].PerShare
    $terminalEffect=$correct[$c.ID].PerShare-$timed[$c.ID].PerShare
    $totalEffect=$correct[$c.ID].PerShare-$base[$c.ID].PerShare
    $weightedTimingEffect += $c.Probability*$timingEffect
    $weightedTerminalEffect += $c.Probability*$terminalEffect
    $weightedTotalEffect += $c.Probability*$totalEffect
    [pscustomobject]@{Outcome=$c.ID;TimingEffect=R2 $timingEffect;TerminalRebuildEffect=R2 $terminalEffect;TotalEffect=R2 $totalEffect;
        ExactBase=$base[$c.ID].PerShare;ExactCorrect=$correct[$c.ID].PerShare}
})
$effectRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
[pscustomobject]@{WeightedTimingEffect=R2 $weightedTimingEffect;WeightedTerminalEffect=R2 $weightedTerminalEffect;
    WeightedTotalEffect=R2 $weightedTotalEffect;ExactWeightedBase=$weightedBase;ExactWeightedCorrect=$weightedCorrect} |
    Format-List | Out-String | Write-Output

Write-Output 'TERMINAL NOPAT RETURN TEST'
$nopatRows=@(foreach($c in $configs | Where-Object DefaultPeriod -eq 0) {
    $t=$correct[$c.ID].Terminal
    [pscustomobject]@{Outcome=$c.ID;TerminalNOPAT=R2 $t.NOPAT;NetInvestment=R2 $t.NetInv;
        GrowthROICPct=Pct $t.GrowthROIC (D '1');IncrementalROICPct=Pct $t.IncrementalROIC (D '1');HurdlePct=Pct $r (D '1')}
})
$nopatRows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output 'BALANCE SHEET AND TOTAL CHECKS'
foreach($c in $configs) {
    foreach($row in $correct[$c.ID].Rows | Where-Object {$_.IC -ne 0}) {
        $expectedIC=$openingIC+($correct[$c.ID].Rows | Where-Object {$_.P -le $row.P} | Measure-Object NetInv -Sum).Sum
        if([math]::Abs([double]($expectedIC-$row.IC)) -gt 0.000001){throw "IC roll-forward failed $($c.ID) P$($row.P)"}
        if([math]::Abs([double](($openingDebt+$L*($row.IC-$openingIC))-$row.Debt)) -gt 0.000001){throw "Debt share failed $($c.ID) P$($row.P)"}
    }
}
Write-Output 'All operating balance-sheet roll-forwards and debt-share checks pass.'

# O4 partial-period test: January 31, 2031 event, 80 days into period 5.
# The exact event date is a judgment; this quantifies the omission without
# changing the common-equity floor.
$o4NoDefault= $o4.PSObject.Copy(); $o4NoDefault.DefaultPeriod=0
$o4Operating=Build $o4NoDefault $true $true
$partialFraction=(D '80')/(D '365')
$partialP5=$o4Operating.Rows[4].OCF*$partialFraction/$o4Operating.Rows[4].DF
$o4PartialUnfloored=$correct.O4.Unfloored+$partialP5
Write-Output 'O4 PARTIAL PERIOD BOUND'
[pscustomobject]@{AssumedEvent='2031-01-31';DaysInP5=80;P5FullOwnerCash=R2 $o4Operating.Rows[4].OCF;
    PartialPV=R2 $partialP5;UnflooredBefore=R2 $correct.O4.Unfloored;UnflooredAfter=R2 $o4PartialUnfloored;PerShareAfterFloor=D '0'} |
    Format-List | Out-String | Write-Output

# Stand-alone non-applied sensitivities for ledger disclosure.
Write-Output 'NON-APPLIED STAND-ALONE EFFECTS'
$sensitivityRows=@(foreach($id in @('O1','O2','O3','O4')) {
    $v=$correct[$id]
    $zeroExcess=[math]::Max([double]0,[double]($v.Unfloored-$excessCash))/(D '76.1')
    $share774=[math]::Max([double]0,[double]$v.Unfloored)/(D '77.4')
    [pscustomobject]@{Outcome=$id;ZeroExcessEffect=R2 ($zeroExcess-$v.PerShare);Shares77_4Effect=R2 ($share774-$v.PerShare)}
})
$sensitivityRows | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

Write-Output 'PERIOD 1 CHECKS (CORRECTED TIMING)'
$period1Rows=@(foreach($c in $configs) {
    $x=$correct[$c.ID].Rows[0]
    [pscustomobject]@{Outcome=$c.ID;Revenue=R2 $x.Revenue;EBITDAMarginPct=Pct $x.EBITDA $x.Revenue;
        Capex=R2 $x.Capex;DA=R2 $x.DA;Tax=R2 $x.Tax;Interest=R2 $x.Interest;OwnerCash=R2 $x.OCF}
})
$period1Rows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

function Hold-PreFade($c) {
    $x=$c.PSObject.Copy()
    $g=@{}; foreach($seg in @('Americas','EMEA','Asia','Corp')){ $g[$seg]=@(); for($i=0;$i -lt 11;$i++){ $g[$seg]+=if($i -le 5){$c.Growth[$seg][$i]}else{$c.Growth[$seg][5]} } }
    $m=@{}; foreach($seg in @('Americas','EMEA','Asia')){ $m[$seg]=@(); for($i=0;$i -lt 11;$i++){ $m[$seg]+=if($i -le 5){$c.Margin[$seg][$i]}else{$c.Margin[$seg][5]} } }
    $x.Growth=$g;$x.Margin=$m
    foreach($prop in @('Corp','DA','Capex','WC','Other')){ $a=@(); for($i=0;$i -lt 11;$i++){ $a+=if($i -le 5){$c.$prop[$i]}else{$c.$prop[5]} };$x.$prop=$a }
    $x
}
Write-Output 'HOLD FY2032 PRE-FADE TEST (STATED OPERATING RATIOS ONLY)'
$holdRows=@(foreach($c in $configs | Where-Object DefaultPeriod -eq 0){
    $h=Build (Hold-PreFade $c) $true $true
    [pscustomobject]@{Outcome=$c.ID;CorrectedFadeValue=R2 $correct[$c.ID].PerShare;HoldPreFadeValue=R2 $h.PerShare}
})
$holdRows | Format-Table -AutoSize | Out-String -Width 140 | Write-Output

function Hold-AllOriginal($c) {
    # Reproduce the model script's broader implementation, which also held
    # SBC, NCI, tax and interest assumptions despite the report's narrower label.
    $x=Hold-PreFade $c
    foreach($prop in @('SBC','NCI','TaxRate','TaxFloor','InterestRate')){
        $a=@(); for($i=0;$i -lt 11;$i++){ $a+=if($i -le 5){$c.$prop[$i]}else{$c.$prop[5]} };$x.$prop=$a
    }
    $x
}
Write-Output 'HOLD PRE-FADE DISCLOSURE-MISMATCH ISOLATION (CORRECTED BASIS)'
$holdIsolation=@(foreach($c in $configs | Where-Object DefaultPeriod -eq 0){
    $stated=Build (Hold-PreFade $c) $true $true
    $broad=Build (Hold-AllOriginal $c) $true $true
    [pscustomobject]@{Outcome=$c.ID;OriginalBroadHold=R2 $broad.PerShare;StatedOperatingHold=R2 $stated.PerShare;
        IsolatedEffect=R2 ($stated.PerShare-$broad.PerShare)}
})
$holdIsolation | Format-Table -AutoSize | Out-String -Width 140 | Write-Output

Get-FileHash -Algorithm SHA256 $PSCommandPath | Format-List | Out-String | Write-Output
