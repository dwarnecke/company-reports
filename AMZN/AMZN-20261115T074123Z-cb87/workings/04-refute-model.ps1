Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMZN refute-stage independent DCF reconstruction. USD millions except per share.
if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw 'Decimal arithmetic control failed.' }
function Dec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Vec([string]$x) { @($x.Split(',') | ForEach-Object { Dec $_ }) }
function DF([decimal]$rate,[int]$n) { $f=[decimal]1; 1..$n | ForEach-Object { $f *= ([decimal]1+$rate) }; $f }

$r = [decimal]0.0515 + [decimal]0.0441
$g = [decimal]0.035
$tax = [decimal]0.21
$shares = [decimal]10945.138
$L = [decimal]205488 / [decimal]476768
$interest = Vec '0.033,0.035,0.037,0.039,0.041,0.043,0.044,0.045,0.045,0.045'
$fy26 = @{ NA=[decimal]475505; INTL=[decimal]176450; AWS=[decimal]175614 }
$q4 = @{ NA=[decimal]142333; INTL=[decimal]51356; AWS=[decimal]49811 }
$openingDebt = [decimal]205488 + $L * (([decimal]220000-[decimal]175670)/[decimal]2 - [decimal]20949/[decimal]2 + ([decimal]243500/[decimal]2*[decimal]0.005))
$openingWc = [decimal]-117108
$excess = [decimal]342321
$o5Excess = [decimal]47726 + [decimal]294595*[decimal]0.5

function Case($id,$name,$p,$ng,$ig,$ag,$nm,$im,$am,$cx,$da,$wc,$other,$assets) {
    [pscustomobject]@{ Id=$id;Name=$name;P=[decimal]$p;NG=Vec $ng;IG=Vec $ig;AG=Vec $ag;NM=Vec $nm;IM=Vec $im;AM=Vec $am;CX=Vec $cx;DA=Vec $da;WC=Vec $wc;OT=Vec $other;Assets=[decimal]$assets }
}

$cases = @(
    Case 'O1' 'AI platform scale' (Dec '0.30') `
      '0.10,0.09,0.08,0.08,0.07,0.07,0.06,0.06,0.055,0.05' '0.11,0.10,0.09,0.08,0.08,0.07,0.065,0.06,0.055,0.05' '0.42,0.40,0.28,0.22,0.18,0.15,0.12,0.09,0.07,0.055' `
      '0.085,0.090,0.095,0.100,0.105,0.108,0.110,0.112,0.114,0.115' '0.040,0.047,0.054,0.061,0.067,0.072,0.076,0.079,0.082,0.085' '0.370,0.360,0.360,0.365,0.370,0.375,0.375,0.375,0.375,0.375' `
      '0.280,0.260,0.230,0.200,0.160,0.150,0.140,0.130,0.120,0.110' '0.110,0.120,0.130,0.135,0.130,0.125,0.120,0.110,0.105,0.100' '0.020,0.018,0.016,0.015,0.015,0.013,0.012,0.011,0.010,0.010' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $excess
    Case 'O2' 'Capacity digestion' (Dec '0.35') `
      '0.08,0.08,0.07,0.07,0.065,0.06,0.055,0.05,0.048,0.045' '0.09,0.09,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045' '0.32,0.27,0.22,0.18,0.15,0.12,0.10,0.08,0.06,0.05' `
      '0.083,0.087,0.092,0.096,0.100,0.103,0.105,0.106,0.107,0.108' '0.038,0.042,0.048,0.053,0.058,0.062,0.065,0.068,0.070,0.072' '0.360,0.350,0.345,0.340,0.335,0.330,0.330,0.330,0.330,0.330' `
      '0.270,0.250,0.220,0.180,0.150,0.140,0.130,0.120,0.110,0.100' '0.110,0.120,0.125,0.125,0.120,0.110,0.105,0.100,0.095,0.090' '0.020,0.018,0.015,0.012,0.010,0.010,0.009,0.009,0.008,0.008' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $excess
    Case 'O3' 'Cloud commoditization' (Dec '0.15') `
      '0.07,0.065,0.06,0.055,0.05,0.048,0.045,0.042,0.040,0.038' '0.07,0.065,0.06,0.055,0.05,0.048,0.045,0.042,0.040,0.038' '0.18,0.14,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.038' `
      '0.080,0.082,0.083,0.085,0.085,0.085,0.085,0.085,0.085,0.085' '0.035,0.038,0.042,0.046,0.050,0.052,0.053,0.054,0.055,0.055' '0.340,0.320,0.300,0.280,0.270,0.265,0.260,0.260,0.260,0.260' `
      '0.250,0.220,0.180,0.140,0.110,0.100,0.095,0.090,0.087,0.085' '0.110,0.115,0.120,0.110,0.100,0.090,0.085,0.080,0.080,0.080' '0.015,0.012,0.010,0.008,0.006,0.006,0.005,0.005,0.005,0.005' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $excess
    Case 'O4' 'Regulatory unbundling' (Dec '0.12') `
      '0.03,0.03,0.03,0.03,0.032,0.035,0.035,0.035,0.035,0.035' '0.04,0.04,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035' '0.18,0.15,0.12,0.09,0.07,0.05,0.04,0.035,0.035,0.035' `
      '0.065,0.060,0.055,0.050,0.050,0.050,0.050,0.050,0.050,0.050' '0.025,0.025,0.025,0.025,0.027,0.028,0.029,0.030,0.030,0.030' '0.340,0.330,0.320,0.310,0.300,0.300,0.300,0.300,0.300,0.300' `
      '0.240,0.200,0.160,0.120,0.095,0.090,0.087,0.084,0.082,0.080' '0.105,0.110,0.105,0.100,0.090,0.085,0.080,0.078,0.076,0.075' '0.012,0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005,0.005' '0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $excess
    Case 'O5' 'Counterparty rupture' (Dec '0.08') `
      '0.05,0.05,0.055,0.055,0.05,0.048,0.045,0.042,0.040,0.038' '0.04,0.045,0.05,0.05,0.05,0.048,0.045,0.042,0.040,0.038' '-0.15,0.00,0.08,0.10,0.08,0.07,0.06,0.05,0.045,0.04' `
      '0.055,0.060,0.065,0.070,0.075,0.078,0.080,0.082,0.084,0.085' '0.005,0.015,0.025,0.035,0.040,0.043,0.045,0.047,0.049,0.050' '0.100,0.150,0.200,0.240,0.260,0.270,0.280,0.280,0.280,0.280' `
      '0.220,0.200,0.180,0.150,0.130,0.120,0.110,0.100,0.095,0.090' '0.120,0.130,0.130,0.120,0.110,0.105,0.100,0.095,0.090,0.085' '0.000,0.005,0.007,0.007,0.006,0.006,0.005,0.005,0.005,0.005' '0.020,0.015,0.010,0.0075,0.005,0.005,0.005,0.005,0.005,0.005' $o5Excess
)

function Run-Case([object]$c,[bool]$calendarTiming,[bool]$stableTerminalCapital,[bool]$fixO3Moat,[bool]$fullPrefade) {
    $ng=@($c.NG);$ig=@($c.IG);$ag=@($c.AG);$nm=@($c.NM);$im=@($c.IM);$am=@($c.AM);$cx=@($c.CX);$da=@($c.DA);$wc=@($c.WC);$ot=@($c.OT)
    if ($fullPrefade) { foreach($i in 5..9) { $ng[$i]=$ng[4];$ig[$i]=$ig[4];$ag[$i]=$ag[4];$nm[$i]=$nm[4];$im[$i]=$im[4];$am[$i]=$am[4];$cx[$i]=$cx[4];$da[$i]=$da[4];$wc[$i]=$wc[4];$ot[$i]=$ot[4] } }
    $fy=@{NA=@([decimal]$fy26.NA);INTL=@([decimal]$fy26.INTL);AWS=@([decimal]$fy26.AWS)}
    foreach($i in 0..9) { $fy.NA += $fy.NA[-1]*([decimal]1+$ng[$i]);$fy.INTL += $fy.INTL[-1]*([decimal]1+$ig[$i]);$fy.AWS += $fy.AWS[-1]*([decimal]1+$ag[$i]) }
    $na=$q4.NA/[decimal]2+$fy.NA[1]*([decimal]319/[decimal]365)
    $intl=$q4.INTL/[decimal]2+$fy.INTL[1]*([decimal]319/[decimal]365)
    $aws=$q4.AWS/[decimal]2+$fy.AWS[1]*([decimal]319/[decimal]365)
    $debt=$openingDebt;$rows=@()
    foreach($i in 0..9) {
        if($i -gt 0) {
            if($calendarTiming) { $na=$fy.NA[$i]*([decimal]46/[decimal]365)+$fy.NA[$i+1]*([decimal]319/[decimal]365);$intl=$fy.INTL[$i]*([decimal]46/[decimal]365)+$fy.INTL[$i+1]*([decimal]319/[decimal]365);$aws=$fy.AWS[$i]*([decimal]46/[decimal]365)+$fy.AWS[$i+1]*([decimal]319/[decimal]365) }
            else { $na*=([decimal]1+$ng[$i]);$intl*=([decimal]1+$ig[$i]);$aws*=([decimal]1+$ag[$i]) }
        }
        $rev=$na+$intl+$aws;$oi=$na*$nm[$i]+$intl*$im[$i]+$aws*$am[$i];$int=$debt*$interest[$i];$pretax=$oi-$int;$taxFactor=if($pretax -gt 0){[decimal]1-$tax}else{[decimal]1};$ni=$pretax*$taxFactor
        $d=$rev*$da[$i];$cap=$rev*$cx[$i];$w=$rev*$wc[$i];$o=$rev*$ot[$i];$net=$cap-$d+$w+$o;$borrow=$L*$net;$cash=$ni-$net+$borrow
        $rows += [pscustomobject]@{N=$i+1;NA=$na;INTL=$intl;AWS=$aws;Rev=$rev;OI=$oi;NI=$ni;D=$d;Cap=$cap;W=$w;O=$o;Net=$net;Borrow=$borrow;Cash=$cash;Debt=$debt}
        $debt += $borrow
    }
    $last=$rows[-1];$prev=$rows[-2];$tNA=$last.NA*([decimal]1+$g);$tI=$last.INTL*([decimal]1+$g);$tA=$last.AWS*([decimal]1+$g);$tRev=$tNA+$tI+$tA
    $tOi=$tNA*$nm[9]+$tI*$im[9]+$tA*$am[9];$tPretax=$tOi-$debt*$interest[9];$tTaxFactor=if($tPretax -gt 0){[decimal]1-$tax}else{[decimal]1};$tNi=$tPretax*$tTaxFactor;$tD=$tRev*$da[9];$tCap=$tRev*$cx[9];$tW=$tRev*$wc[9];$tO=$tRev*$ot[9]
    # Working-capital investment is the change in a balance.  In the corrected
    # terminal year, preserve Year 10's implied WC dollars per revenue dollar
    # added, rather than its WC-investment/revenue ratio as growth fades to g.
    if($stableTerminalCapital) { $scale=($tRev-$last.Rev)/($last.Rev-$prev.Rev);$tW=$last.W*$scale }
    $tNet=$tCap-$tD+$tW+$tO;$tNopat=$tOi*([decimal]1-$tax);$lastNopat=$last.OI*([decimal]1-$tax);$originalRonic=($tNopat-$lastNopat)/$tNet;$moatExtra=[decimal]0;$awsDeltaNopat=[decimal]0
    if($fixO3Moat -and $c.Id -eq 'O3') {
        $awsDeltaNopat=(($tA*$am[9])-($last.AWS*$am[9]))*([decimal]1-$tax)
        $retailDelta=($tNopat-$lastNopat)-$awsDeltaNopat
        $required=$retailDelta/$originalRonic+$awsDeltaNopat/$r
        $moatExtra=$required-$tNet
        $tNet=$required;$tO += $moatExtra
    }
    $tBorrow=$L*$tNet;$tCash=$tNi-$tNet+$tBorrow
    $pv=[decimal]0;foreach($row in $rows){$pv += $row.Cash/(DF $r $row.N)};$tv=$tCash/($r-$g);$pvTv=$tv/(DF $r 10);$eq=$pv+$pvTv+$c.Assets
    [pscustomobject]@{Id=$c.Id;Name=$c.Name;P=$c.P;Value=$eq/$shares;PV=$pv;PVTV=$pvTv;TV=$tv;Rows=$rows;TermCash=$tCash;TermNet=$tNet;TermW=$tW;TermO=$tO;Ronic=($tNopat-$lastNopat)/$tNet;OriginalRonic=$originalRonic;MoatExtra=$moatExtra;AwsDeltaNopat=$awsDeltaNopat}
}

$weighted=@{Base=[decimal]0;Timing=[decimal]0;Capital=[decimal]0;Final=[decimal]0;Prefade=[decimal]0}
foreach($c in $cases) {
    $base=Run-Case $c $false $false $false $false
    $timing=Run-Case $c $true $false $false $false
    $capital=Run-Case $c $true $true $false $false
    $final=Run-Case $c $true $true $true $false
    $prefade=Run-Case $c $true $true $true $true
    $weighted.Base += $c.P*$base.Value;$weighted.Timing += $c.P*$timing.Value;$weighted.Capital += $c.P*$capital.Value;$weighted.Final += $c.P*$final.Value;$weighted.Prefade += $c.P*$prefade.Value
    $awsOiShare=$final.Rows[-1].AWS*$c.AM[9]/$final.Rows[-1].OI
    Write-Output ("CASE|{0}|Base={1}|Timing={2}|Capital={3}|Final={4}|TimingEffect={5}|CapitalEffect={6}|MoatEffect={7}|BaseRONIC={8}|PreMoatRONIC={9}|FinalRONIC={10}|MoatExtra={11}|AwsOIShare={12}|AwsDeltaNOPAT={13}|PrefadeFull={14}" -f $c.Id,$base.Value,$timing.Value,$capital.Value,$final.Value,($timing.Value-$base.Value),($capital.Value-$timing.Value),($final.Value-$capital.Value),$base.Ronic,$final.OriginalRonic,$final.Ronic,$final.MoatExtra,$awsOiShare,$final.AwsDeltaNopat,$prefade.Value)
    Write-Output ("TERM|{0}|Year10Revenue={1}|TerminalWCBefore={2}|TerminalWCAfter={3}|Other={4}|NetInvestment={5}|Cash={6}|PVExplicit={7}|PVTV={8}" -f $c.Id,$final.Rows[-1].Rev,$timing.TermW,$final.TermW,$final.TermO,$final.TermNet,$final.TermCash,$final.PV,$final.PVTV)
}
$pSum=($cases|ForEach-Object{$_.P}|Measure-Object -Sum).Sum
Write-Output ("WEIGHTED|Base={0}|Timing={1}|Capital={2}|Final={3}|Prefade={4}|Probability={5}" -f $weighted.Base,$weighted.Timing,$weighted.Capital,$weighted.Final,$weighted.Prefade,$pSum)

# O5 private-asset recovery bound around the model's unsupported 50% judgment.
$o5Half=[decimal]294595*[decimal]0.5/$shares
Write-Output ("O5_RECOVERY_BOUND|ZeroMinusHalf={0}|FullMinusHalf={1}|WeightedBound={2}" -f (-$o5Half),$o5Half,([decimal]0.08*$o5Half))
