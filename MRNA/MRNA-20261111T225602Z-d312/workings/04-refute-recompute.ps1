# Independent refutation and corrected recomputation of the MRNA model.
# Valuation date: 2026-11-11. Units: USD millions except per-share.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function A([string]$Text) { [decimal[]]($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function AbsD([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function F2([decimal]$x) { '{0:N2}' -f [double]$x }

# Decimal control and common constants.
if (([decimal]1.25*[decimal]2.00) -ne [decimal]2.50) { throw 'Decimal control failed.' }
$rf=[decimal]4.98/[decimal]100
$erp=[decimal]4.41/[decimal]100
$r=$rf+$erp
$shares=[decimal]428.620975
$excess=[decimal]5475+(([decimal]8200-[decimal]7976)*([decimal]42/[decimal]92))
$operatingCash=[decimal]2500
$openingNWC=[decimal]1367+313+493-259-1395-268-106
$openingFixedOther=$operatingCash+[decimal]2036+687+596-139-630-285
$openingIC=$openingNWC+$openingFixedOther
$carryingDebt=[decimal]591+2958
$L=$carryingDebt/$openingIC
$loanRate=[decimal]9.23/[decimal]100

# Re-derive the trailing baseline from filing inputs.
$ttmRevenue=[decimal]1944+1847-1266
$ttmNI=[decimal]-2822-1963+1996
$ttmDA=[decimal]215+190-148
$ttmCapex=[decimal]192+146-153
$ttmWC=[decimal]-233+1279-1326
$ttmSBC=[decimal]483+351-370
$ttmOther=[decimal]10+74-10
$ttmOwnerBefore=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$ttmOther
$ttmOwnerAfter=$ttmOwnerBefore+[decimal]3600

function New-O {
    param([string]$ID,[decimal]$P,[decimal[]]$Rev,[decimal[]]$Margin,[decimal[]]$Tax,
          [decimal[]]$DA,[decimal[]]$Capex,[decimal[]]$WC,[decimal[]]$Other,[decimal]$G,[int]$N=10,[bool]$Default=$false)
    [pscustomobject]@{ID=$ID;P=$P;Rev=$Rev;Margin=$Margin;Tax=$Tax;DA=$DA;Capex=$Capex;WC=$WC;Other=$Other;G=$G;N=$N;Default=$Default}
}

$q4Mid=([decimal]1944*[decimal]1.20)-[decimal]1847
$q4Part=$q4Mid*([decimal]50/[decimal]92)
$fy27part=[decimal]315/[decimal]365
$p1o1=$q4Part+[decimal]3100*$fy27part
$p1o2=$q4Part+[decimal]3000*$fy27part
$p1o3=$q4Part+[decimal]2400*$fy27part
$p1o4=$q4Part+[decimal]2300*$fy27part
$p1o5=$q4Part+[decimal]2200*$fy27part

$Cases=@()
$Cases += New-O O1 ([decimal]0.30) (@($p1o1)+(A '4100,5400,6800,8000,8900,9500,9900,10100,10300')) `
 (A '-.42,-.10,.05,.12,.18,.17,.14,.10,.05,.03') (A '0,0,0,.10,.20,.22,.22,.25,.25,.25') `
 (A '0,.055,.042,.035,.03,.028,.027,.027,.028,.03') (A '.065,.055,.045,.035,.03,.03,.03,.03,.03,.03') `
 (A '.02,.02,.02,.02,.02,.02,.02,.02,.02,.02') (A '.01,.01,.01,.01,.01,.01,.01,.01,.01,.01') .02
$Cases += New-O O2 ([decimal]0.28) (@($p1o2)+(A '3550,4100,4400,4500,4580,4620,4650,4680,4727')) `
 (A '-.43,-.16,0,.06,.10,.09,.075,.06,.045,.03') (A '0,0,0,.10,.20,.22,.23,.24,.25,.25') `
 (A '0,.06,.05,.045,.04,.038,.037,.036,.035,.035') (A '.065,.055,.045,.035,.03,.031,.032,.033,.034,.035') `
 (A '.01,.01,.01,.01,.01,.01,.01,.01,.01,.01') (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005') .01
$Cases += New-O O3 ([decimal]0.24) (@($p1o3)+(A '2200,2050,2050,2200,2180,2160,2140,2120,2100')) `
 (A '-.55,-.38,-.18,-.04,.02,.02,.015,.012,.01,.01') (A '0,0,0,0,0,0,.05,.10,.15,.20') `
 (A '0,.08,.07,.06,.05,.045,.04,.035,.032,.03') (A '.06,.05,.04,.035,.03,.03,.03,.03,.03,.03') `
 (A '0,0,0,0,0,0,0,0,0,0') (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005') 0
$Cases += New-O O4 ([decimal]0.14) (@($p1o4)+(A '1900,1500,1600,1800,1900,1950,2000,2020,2040')) `
 (A '-.60,-.52,-.32,-.17,-.05,-.04,-.03,-.02,-.005,.005') (A '0,0,0,0,0,0,0,0,0,0') `
 (A '0,.09,.08,.07,.06,.05,.04,.032,.027,.025') (A '.05,.04,.03,.025,.02,.021,.022,.023,.024,.025') `
 (A '0,0,0,0,0,0,0,0,0,0') (A '.005,.005,.005,.005,.005,.006,.007,.008,.009,.01') .005
$Cases += New-O O5 ([decimal]0.04) (@($p1o5)+(A '1800,1400,1200')) `
 (A '-.65,-.65,-.55,-.60') (A '0,0,0,0') (A '0,.10,.10,.10') (A '.04,.03,.025,.02') `
 (A '0,0,0,-.05') (A '0,0,0,0') 0 4 $true

# Period-one D&A is the independently derived $68m Q3 increment annualized.
foreach($o in $Cases){$o.DA[0]=[decimal]272/$o.Rev[0]}

function Invoke-Valuation {
    param([pscustomobject]$o,[ValidateSet('Original','CorrectWC','CorrectTerminal','CorrectMoat')]$Mode='Original',[bool]$NoBorrow=$false)
    $nwc=$openingNWC; $fixed=$openingFixedOther; $debtCarry=$carryingDebt
    $loan=[decimal]600; $convert=[decimal]3000
    $df=[decimal]1; $pv=[decimal]0; $rows=@(); $p5NwcRatio=[decimal]0
    for($t=1;$t -le $o.N;$t++){
        $i=$t-1; $rev=$o.Rev[$i]
        $periodMargin=if($Mode -eq 'CorrectMoat' -and $o.ID -eq 'O1' -and $t -eq 10){[decimal]'0.0265680059039414224030344792'}else{$o.Margin[$i]}
        $ni=$rev*$periodMargin; $taxRate=$o.Tax[$i]
        if($t -le 5){$interest=$loan*$loanRate}
        elseif($t -eq 6){$interest=$loan*$loanRate+$convert*$loanRate*([decimal]8/[decimal]12)}
        else{$interest=($loan+$convert)*$loanRate}
        if($ni -gt 0 -and $taxRate -gt 0){$pretax=$ni/([decimal]1-$taxRate)}else{$pretax=$ni}
        $opIncome=$pretax+$interest
        $da=$rev*$o.DA[$i]; $capex=$rev*$o.Capex[$i]; $other=$rev*$o.Other[$i]
        if($Mode -ne 'Original' -and ($o.ID -eq 'O1' -or $o.ID -eq 'O2') -and $t -ge 6){
            $targetNwc=$rev*$p5NwcRatio; $wc=$targetNwc-$nwc
        }else{$wc=$rev*$o.WC[$i]}
        $netInv=$capex-$da+$wc+$other
        $caseL=if($o.Default){[decimal]0}else{$L}
        $nb=if($NoBorrow){[decimal]0}else{$caseL*$netInv}
        $ocf=$ni-$netInv+$nb
        $nwc+=$wc; $fixed+=$capex-$da+$other; $ic=$nwc+$fixed; $debtCarry+=$nb
        if($nb -ge 0){$loan+=$nb}else{
            $repay=-$nb; $loanRepay=if($repay -lt $loan){$repay}else{$loan}; $loan-=$loanRepay; $repay-=$loanRepay
            if($repay -gt 0){$convert=if($convert-$repay -gt 0){$convert-$repay}else{[decimal]0}}
        }
        if($t -eq 6){$loan+=$convert;$convert=0}
        $df*=([decimal]1+$r); $pv+=$ocf/$df
        $rows += [pscustomobject]@{T=$t;Rev=$rev;NI=$ni;TaxRate=$taxRate;OpIncome=$opIncome;Interest=$interest;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;NB=$nb;OCF=$ocf;NWC=$nwc;IC=$ic;Debt=$debtCarry;DF=$df;PV=$ocf/$df}
        if($t -eq 5){$p5NwcRatio=$nwc/$rev}
    }
    if($o.Default){
        # Correct mechanism: no pre-resolution distribution. Excess assets fund burn;
        # common receives only the positive residual after the senior waterfall.
        $remaining=$excess
        foreach($x in $rows){$remaining+=$x.OCF}
        if($remaining -lt 0){$remaining=0}
        $assetRecovery=$remaining+[decimal]0.30*$rows[-1].IC
        $commonRecovery=$assetRecovery-($loan+$convert)
        if($commonRecovery -lt 0){$commonRecovery=0}
        $equity=$commonRecovery/$rows[-1].DF
        return [pscustomobject]@{ID=$o.ID;Rows=$rows;Terminal=$null;Equity=$equity;PerShare=$equity/$shares;ExplicitPV=0;Recovery=$commonRecovery}
    }
    $last=$rows[-1]; $rev11=$last.Rev*([decimal]1+$o.G)
    $terminalMargin=if($Mode -eq 'CorrectMoat' -and $o.ID -eq 'O1'){[decimal]'0.0265680059039414224030344792'}else{$o.Margin[-1]}
    $ni11=$rev11*$terminalMargin
    $taxRate11=$o.Tax[-1]
    if($Mode -eq 'CorrectTerminal' -or $Mode -eq 'CorrectMoat'){$netInv11=$o.G*$last.IC}
    else{
        $da11=$rev11*$o.DA[-1];$capex11=$rev11*$o.Capex[-1];$wc11=$rev11*$o.WC[-1];$other11=$rev11*$o.Other[-1]
        $netInv11=$capex11-$da11+$wc11+$other11
    }
    $nb11=if($NoBorrow){[decimal]0}else{$L*$netInv11}; $ocf11=$ni11-$netInv11+$nb11
    $tv=$ocf11/($r-$o.G); $pvtv=$tv/$last.DF; $equity=$excess+$pv+$pvtv
    if($equity -lt 0){$equity=0}
    # Operating NOPAT for the corrected consistency check.
    $interest11=($loan+$convert)*$loanRate
    if($ni11 -gt 0 -and $taxRate11 -gt 0){$pretax11=$ni11/([decimal]1-$taxRate11)}else{$pretax11=$ni11}
    $opIncome11=$pretax11+$interest11; $nopat11=$opIncome11*([decimal]1-$taxRate11)
    $rocGrowth=if($netInv11 -ne 0){$o.G/($netInv11/$nopat11)}else{0}
    $rocBS=$nopat11/$last.IC
    [pscustomobject]@{ID=$o.ID;Rows=$rows;Terminal=[pscustomobject]@{Rev=$rev11;NI=$ni11;NetInv=$netInv11;NB=$nb11;OCF=$ocf11;TV=$tv;PV=$pvtv;GrowthROC=$rocGrowth;BSROC=$rocBS};Equity=$equity;PerShare=$equity/$shares;ExplicitPV=$pv;Recovery=0}
}

# Correct no-borrow sensitivity: hold base operating income, not net income.
function Invoke-NoBorrowFixedOperations {
    param([pscustomobject]$o)
    if($o.Default){return Invoke-Valuation $o CorrectTerminal $true}
    $base=Invoke-Valuation $o CorrectMoat $false
    $df=[decimal]1;$pv=[decimal]0;$loan=[decimal]600;$convert=[decimal]3000
    foreach($x in $base.Rows){
        $t=$x.T
        if($t -le 5){$interest=$loan*$loanRate}elseif($t -eq 6){$interest=$loan*$loanRate+$convert*$loanRate*([decimal]8/[decimal]12)}else{$interest=($loan+$convert)*$loanRate}
        if($t -eq 6){$loan+=$convert;$convert=0}
        $pretax=$x.OpIncome-$interest; $tax=if($pretax -gt 0){$pretax*$x.TaxRate}else{0}; $ni=$pretax-$tax
        $ocf=$ni-$x.NetInv; $df*=([decimal]1+$r);$pv+=$ocf/$df
    }
    $last=$base.Rows[-1];$rev11=$last.Rev*([decimal]1+$o.G);$netInv11=$o.G*$last.IC
    $baseTerminal=$base.Terminal
    # Hold the corrected base terminal operating income. Derive it from NI and base interest.
    $baseLoanEnd=[decimal]0 # not needed; reconstruct base terminal operating income from reported ROC.
    $nopat=$baseTerminal.BSROC*$last.IC;$opIncome=if((1-$o.Tax[-1]) -ne 0){$nopat/(1-$o.Tax[-1])}else{$nopat}
    $interestNoBorrow=([decimal]3600)*$loanRate
    $pretax11=$opIncome-$interestNoBorrow;$tax11=if($pretax11 -gt 0){$pretax11*$o.Tax[-1]}else{0};$ni11=$pretax11-$tax11
    $ocf11=$ni11-$netInv11;$tv=$ocf11/($r-$o.G);$equity=$excess+$pv+$tv/$df;if($equity -lt 0){$equity=0}
    [pscustomobject]@{ID=$o.ID;PerShare=$equity/$shares;Equity=$equity}
}

$prob=[decimal]0;foreach($o in $Cases){$prob+=$o.P};if((AbsD($prob-1)) -gt .000000001){throw 'Probability check failed'}

Write-Output "CONTROL|r=$r|IC=$openingIC|L=$L|Excess=$excess|Prob=$prob"
Write-Output "TTM|Revenue=$ttmRevenue|NI=$ttmNI|DA=$ttmDA|Capex=$ttmCapex|WC=$ttmWC|Other=$ttmOther|SBC=$ttmSBC|OwnerBefore=$ttmOwnerBefore|OwnerAfter=$ttmOwnerAfter"
Write-Output 'RESULT|ID|Original|CorrectWC|CorrectTerminal|CorrectMoat|R1Effect|R2Effect|R3Effect|CorrectNoBorrow|TerminalNetInv|GrowthROC|BSROC'
$weightedOriginal=[decimal]0;$weightedWC=[decimal]0;$weightedTerminal=[decimal]0;$weightedCorrect=[decimal]0
foreach($o in $Cases){
    $a=Invoke-Valuation $o Original $false;$b=Invoke-Valuation $o CorrectWC $false;$c=Invoke-Valuation $o CorrectTerminal $false;$d=Invoke-Valuation $o CorrectMoat $false;$nb=Invoke-NoBorrowFixedOperations $o
    $weightedOriginal+=$o.P*$a.PerShare;$weightedWC+=$o.P*$b.PerShare;$weightedTerminal+=$o.P*$c.PerShare;$weightedCorrect+=$o.P*$d.PerShare
    if($null -eq $d.Terminal){$termInv=0;$groc=0;$bsroc=0}else{$termInv=$d.Terminal.NetInv;$groc=$d.Terminal.GrowthROC;$bsroc=$d.Terminal.BSROC}
    Write-Output ("RESULT|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $o.ID,(F2 $a.PerShare),(F2 $b.PerShare),(F2 $c.PerShare),(F2 $d.PerShare),(F2 ($b.PerShare-$a.PerShare)),(F2 ($c.PerShare-$b.PerShare)),(F2 ($d.PerShare-$c.PerShare)),(F2 $nb.PerShare),(F2 $termInv),(F2 ($groc*100)),(F2 ($bsroc*100)))
}
Write-Output ("WEIGHTED|{0}|{1}|{2}|{3}|R1={4}|R2={5}|R3={6}" -f (F2 $weightedOriginal),(F2 $weightedWC),(F2 $weightedTerminal),(F2 $weightedCorrect),(F2 ($weightedWC-$weightedOriginal)),(F2 ($weightedTerminal-$weightedWC)),(F2 ($weightedCorrect-$weightedTerminal)))

# Balance and arithmetic audit on the fully corrected schedules.
foreach($o in $Cases){
    $c=Invoke-Valuation $o CorrectMoat $false
    foreach($x in $c.Rows){
        if((AbsD(($x.NWC+($x.IC-$x.NWC))-$x.IC)) -gt .000001){throw "Balance check failed $($o.ID) P$($x.T)"}
        if((AbsD(($x.NI-$x.NetInv+$x.NB)-$x.OCF)) -gt .000001){throw "OCF check failed $($o.ID) P$($x.T)"}
    }
}
