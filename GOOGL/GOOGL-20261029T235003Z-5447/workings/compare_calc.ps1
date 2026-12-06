param([switch]$CompareLibrary)

$ErrorActionPreference = 'Stop'
. .\refute_calc.ps1 -Library

function F2([decimal]$x){'{0:N2}' -f $x}
function F3([decimal]$x){'{0:N3}' -f $x}

$oldInterest=[decimal]5.04472
$termSofr=[decimal]0.0406202
$waymoSpread=[decimal]0.0525
$waymoInterest=[decimal]5*($termSofr+$waymoSpread)
$newInterest=$oldInterest+$waymoInterest
$baseR=[decimal]0.0918
$baseG=[decimal]0.0380
$refuteO3=[decimal]107.59

function Set-Model([decimal]$rate,[decimal]$growth,[decimal]$interest){
    $script:r=$rate; $script:g=$growth; $script:interestExpense=$interest
}

function Final-Vector([decimal]$rate,[decimal]$growth,[decimal]$interest){
    Set-Model $baseR $baseG $oldInterest
    $oldCurrentO3=(Audit-Case $cases['O3']).Joint
    Set-Model $rate $growth $interest
    $o1=(Audit-Case $cases['O1']).Joint
    $o2=(Audit-Case $cases['O2']).Joint
    $currentO3=(Audit-Case $cases['O3']).Joint
    # Refute restored O3 is available only from rounded archived outputs.  Use the
    # exactly reproducible change in the extant schedule as the convention delta.
    $o3=$refuteO3+($currentO3-$oldCurrentO3)
    $weighted=[decimal]0.34*$o1+[decimal]0.37*$o2+[decimal]0.10*$o3
    [pscustomobject]@{O1=$o1;O2=$o2;O3=$o3;O4=[decimal]0;O5=[decimal]0;Weighted=$weighted}
}

function Uncapped-Vector([decimal]$rate,[decimal]$growth,[decimal]$interest){
    Set-Model $baseR $baseG $oldInterest
    $oldCurrentO3=(Audit-Case $cases['O3']).PerShare
    Set-Model $rate $growth $interest
    $o1=(Audit-Case $cases['O1']).PerShare
    $o2=(Audit-Case $cases['O2']).PerShare
    $currentO3=(Audit-Case $cases['O3']).PerShare
    $o3=[decimal]122.17+($currentO3-$oldCurrentO3)
    $weighted=[decimal]0.34*$o1+[decimal]0.37*$o2+[decimal]0.10*$o3
    [pscustomobject]@{O1=$o1;O2=$o2;O3=$o3;Weighted=$weighted}
}

function Calendar-Forecast($case){
    Set-Model $baseR $baseG $newInterest
    $rows=Build-Schedule $case
    $p1=$rows[0];$p2=$rows[1];$p3=$rows[2]
    $q4Days=[decimal]63;$quarterDays=[decimal]92;$year=[decimal]365
    $q4Rev=([decimal]127.577*4)*$q4Days/$year
    $q3Margin=[decimal]40.576/[decimal]127.577
    $q4Op=$q4Rev*$q3Margin
    $q4Pretax=$q4Op-$newInterest*$q4Days/$year
    if($q4Pretax -gt 0){$q4Tax=$q4Pretax*$case.Tax[0]}else{$q4Tax=[decimal]0}
    $q4Pref=[decimal]1.203125*$q4Days/$year
    $q4Ni=$q4Pretax-$q4Tax-$q4Pref
    $q4Cap=((([decimal]195+[decimal]205)/2)-[decimal]131.953)*$q4Days/$quarterDays
    $fy27Ni=$p1.NICommon-$q4Ni+$p2.NICommon*$q4Days/$year
    $fy28Ni=$p2.NICommon*([decimal]302/$year)+$p3.NICommon*$q4Days/$year
    $fy27Cap=$p1.Capex-$q4Cap+$p2.Capex*$q4Days/$year
    $fy28Cap=$p2.Capex*([decimal]302/$year)+$p3.Capex*$q4Days/$year
    [pscustomobject]@{P1NI=$p1.NICommon;P2NI=$p2.NICommon;P1EPS=$p1.NICommon/$shares;P2EPS=$p2.NICommon/$shares;
        FY27NI=$fy27Ni;FY28NI=$fy28Ni;FY27EPS=$fy27Ni/$shares;FY28EPS=$fy28Ni/$shares;
        FY27Cap=$fy27Cap;FY28Cap=$fy28Cap;P1Cloud=$p1.Cloud;P2Cloud=$p2.Cloud}
}

if(-not $CompareLibrary){
    Write-Output 'KNOWN TEST'
    Write-Output ('2+2={0}' -f ([decimal]2+[decimal]2))
    Write-Output ('Waymo interest=5*(0.0406202+0.0525)={0}; total interest={1}' -f (F3 $waymoInterest),(F3 $newInterest))

    $refuteVector=Final-Vector $baseR $baseG $oldInterest
    $waymo=Final-Vector $baseR $baseG $newInterest
    $msRate=Final-Vector ([decimal]0.09) $baseG $newInterest
    $trefisRate=Final-Vector ([decimal]0.094) $baseG $newInterest
    $trefisGrowth=Final-Vector $baseR ([decimal]0.025) $newInterest
    $uncap=Uncapped-Vector $baseR $baseG $newInterest
    $noPrefShares=$waymo.Weighted*$shares/$baseDilutedShares

    Write-Output 'VALUES'
    Write-Output 'Case|O1|O2|O3|Weighted'
    foreach($x in @(
        [pscustomobject]@{Name='Refute';V=$refuteVector},
        [pscustomobject]@{Name='Waymo';V=$waymo},
        [pscustomobject]@{Name='MorningstarRate9.0';V=$msRate},
        [pscustomobject]@{Name='TrefisRate9.4';V=$trefisRate},
        [pscustomobject]@{Name='TrefisGrowth2.5';V=$trefisGrowth},
        [pscustomobject]@{Name='NoTerminalCap';V=$uncap}
    )){"{0}|{1}|{2}|{3}|{4}" -f $x.Name,(F2 $x.V.O1),(F2 $x.V.O2),(F2 $x.V.O3),(F2 $x.V.Weighted)}
    Write-Output ('NoPreferredConversionDilution|Weighted={0}|Effect={1}' -f (F2 $noPrefShares),(F2 ($noPrefShares-$waymo.Weighted)))

    Write-Output 'PERIOD AND CALENDAR INCOME'
    Write-Output 'ID|P1NI|P1EPS|P2NI|P2EPS|FY27NI|FY27EPS|FY28NI|FY28EPS|FY27Capex|FY28Capex|P1P2Cloud'
    foreach($id in @('O1','O2','O3','O4','O5')){
        $x=Calendar-Forecast $cases[$id]
        "{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $id,(F2 $x.P1NI),(F2 $x.P1EPS),(F2 $x.P2NI),(F2 $x.P2EPS),(F2 $x.FY27NI),(F2 $x.FY27EPS),(F2 $x.FY28NI),(F2 $x.FY28EPS),(F2 $x.FY27Cap),(F2 $x.FY28Cap),(F2 ($x.P1Cloud+$x.P2Cloud))
    }

    # Rebase aggregator consensus onto the model's operating-income, financing and
    # share conventions: EBIT less model interest, consensus effective tax, preferred dividends.
    $c27Ebit=[decimal]221.554;$c27Ebt=[decimal]229.789;$c27Ni=[decimal]190.101
    $c28Ebit=[decimal]270.250;$c28Ebt=[decimal]276.011;$c28Ni=[decimal]229.295
    $c27Tax=1-$c27Ni/$c27Ebt;$c28Tax=1-$c28Ni/$c28Ebt
    $c27Rebased=($c27Ebit-$newInterest)*(1-$c27Tax)-[decimal]1.203125
    $c28Rebased=($c28Ebit-$newInterest)*(1-$c28Tax)-[decimal]1.203125
    Write-Output ('CONSENSUS|FY27ReportedNI={0}|FY27ReportedEPS=15.21|FY27RebasedNI={1}|FY27RebasedEPS={2}|FY28ReportedNI={3}|FY28ReportedEPS=18.32|FY28RebasedNI={4}|FY28RebasedEPS={5}' -f (F3 $c27Ni),(F3 $c27Rebased),(F2 ($c27Rebased/$shares)),(F3 $c28Ni),(F3 $c28Rebased),(F2 ($c28Rebased/$shares)))

    # Capex-only diagnostic: put the positive FY27/FY28 consensus excess into P1/P2,
    # with no D&A, tax, working-capital or terminal feedback.  This is an upper-bound
    # cash drag, not a model correction.
    $cons27Cap=[decimal]308.387;$cons28Cap=[decimal]353.589
    Write-Output 'CAPEX DIAGNOSTIC'
    $weightedCapEffect=[decimal]0
    foreach($id in @('O1','O2','O3','O4','O5')){
        $x=Calendar-Forecast $cases[$id]
        $d1=$cons27Cap-$x.FY27Cap;if($d1 -lt 0){$d1=[decimal]0}
        $d2=$cons28Cap-$x.FY28Cap;if($d2 -lt 0){$d2=[decimal]0}
        $f1=1+$baseR;$f2=$f1*(1+$baseR)
        $effect=-(($d1/$f1)+($d2/$f2))/$shares
        $weightedCapEffect+=$cases[$id].Probability*$effect
        "{0}|FY27Gap={1}|FY28Gap={2}|PS={3}" -f $id,(F2 $d1),(F2 $d2),(F2 $effect)
    }
    Write-Output ('WeightedCapexEffect={0}' -f (F2 $weightedCapEffect))

    Write-Output 'CUMULATIVE CAPEX P1-P5'
    foreach($id in @('O1','O2','O3','O4')){
        Set-Model $baseR $baseG $newInterest
        $rows=Build-Schedule $cases[$id];$sum=[decimal]0
        foreach($i in 0..4){$sum+=$rows[$i].Capex}
        "{0}|{1}" -f $id,(F2 $sum)
    }
}
