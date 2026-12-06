# Alibaba Group Holding Limited (BABA) refute-stage independent audit.
# Currency is RMB millions except per-ADS values in US dollars.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function R2([decimal]$x) { [math]::Round([double]$x,2) }
function P2([decimal]$x) { [math]::Round([double](100*$x),2) }

$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw 'Decimal test failed' }
"Known calculation|2+3=$known"

# Independently transcribed primary-source inputs for the common TTM baseline.
$ttm = [ordered]@{
  Revenue = @((D '1023670'),(D '268953'),(D '247652'))
  NetIncomeCommon = @((D '105904'),(D '10537'),(D '43116'))
  DaProxy = @((D '47118'),(D '12479'),(D '7698'))
  Capex = @((D '126937'),(D '67678'),(D '38676'))
  CashFromOperations = @((D '76213'),(D '22945'),(D '20672'))
  Sbc = @((D '14821'),(D '3304'),(D '3545'))
}
"TTM re-derivation|Line|FY2026|Jun-2026|Jun-2025|TTM"
foreach ($line in $ttm.Keys) {
  $v=$ttm[$line]; $result=$v[0]+$v[1]-$v[2]
  "TTM|$line|$($v[0])|$($v[1])|$($v[2])|$result"
}

# Independently transcribed constants.
$treasury = D '0.0515'
$erp = D '0.0441'
$r = $treasury + $erp
$g = D '0.03'
$fx = D '6.6760'
$shares = D '2515.205947875'
$excessLiquidity = D '324505'
$otherInvestments = D '254210'
$equityMethodInvestments = D '203207'
$excessAssets = $excessLiquidity + $otherInvestments + $equityMethodInvestments
$debt0 = D '266530'
$reportedEquity = D '1049038'
$hkdPlacement = D '79700'
$cnyPerUsdAtPlacement = D '6.7225'
$hkdPerUsdAtPlacement = D '7.8384'
$placement = $hkdPlacement / $hkdPerUsdAtPlacement * $cnyPerUsdAtPlacement
$ic0 = $reportedEquity + $debt0 - $excessAssets + $placement
$L = $debt0 / $ic0
$taxRate = D '0.22'
$interestRates = @('0.035','0.037','0.039','0.041','0.043','0.045','0.045','0.045','0.045','0.045') | ForEach-Object { D $_ }
"Rate audit|Treasury=$treasury|ERP=$erp|r=$r"
"Capital audit|Excess=$excessAssets|IC0=$ic0|Debt0=$debt0|L=$L"
"Discount factors|Period|Factor"
[decimal]$auditFactor=D '1'
1..10 | ForEach-Object { $auditFactor *= (D '1')+$r; "DF|$_|$auditFactor" }

# Latest-quarter segment bases, before a constant intersegment elimination rate.
$base = [ordered]@{ Commerce=D '823448'; Cloud=D '193748'; AiLabs=D '13352'; Other=D '118344' }
$baseGross = D '0'; foreach($x in $base.Values){$baseGross += $x}
$elimRate = (D '73080')/$baseGross

function Seq([string]$s) { @($s.Split(',') | ForEach-Object { D $_ }) }
function Outcome($id,$name,$prob,$cg,$clg,$ag,$og,$om,$da,$cx,$wc) {
  [pscustomobject]@{Id=$id;Name=$name;Probability=(D $prob);Commerce=(Seq $cg);Cloud=(Seq $clg);AiLabs=(Seq $ag);Other=(Seq $og);OM=(Seq $om);DA=(Seq $da);Capex=(Seq $cx);WC=(Seq $wc)}
}

# These are copied from the model's stated driver register, not from its calculated schedules.
$outcomes = @(
  Outcome 'O1' 'AI Flywheel' '0.24' `
    '0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035' `
    '0.47,0.45,0.42,0.38,0.30,0.22,0.15,0.10,0.07,0.05' `
    '0.60,0.50,0.40,0.30,0.25,0.20,0.15,0.10,0.07,0.05' `
    '0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.035,0.035,0.035' `
    '0.10,0.12,0.14,0.16,0.17,0.18,0.185,0.185,0.185,0.185' `
    '0.06,0.07,0.08,0.08,0.075,0.07,0.065,0.06,0.06,0.06' `
    '0.18,0.16,0.14,0.12,0.10,0.085,0.075,0.07,0.07,0.07' `
    '0.015,0.015,0.015,0.013,0.012,0.011,0.01,0.01,0.01,0.01'
  Outcome 'O2' 'Disciplined Core' '0.31' `
    '0.06,0.06,0.06,0.055,0.05,0.045,0.04,0.038,0.035,0.033' `
    '0.32,0.28,0.24,0.20,0.16,0.12,0.09,0.07,0.05,0.04' `
    '0.30,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04' `
    '0.02,0.02,0.02,0.02,0.025,0.03,0.03,0.03,0.03,0.03' `
    '0.09,0.11,0.125,0.14,0.15,0.155,0.157,0.158,0.158,0.158' `
    '0.055,0.06,0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05' `
    '0.13,0.11,0.09,0.08,0.07,0.065,0.065,0.065,0.065,0.065' `
    '0.018,0.018,0.017,0.016,0.015,0.015,0.015,0.015,0.015,0.015'
  Outcome 'O3' 'Investment Treadmill' '0.25' `
    '0.07,0.07,0.06,0.06,0.05,0.05,0.045,0.04,0.035,0.032' `
    '0.42,0.40,0.35,0.30,0.25,0.20,0.15,0.10,0.07,0.05' `
    '0.45,0.40,0.35,0.30,0.25,0.20,0.15,0.10,0.07,0.05' `
    '0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.035,0.03,0.03' `
    '0.075,0.09,0.10,0.11,0.12,0.125,0.125,0.125,0.125,0.125' `
    '0.06,0.07,0.08,0.08,0.075,0.07,0.065,0.06,0.06,0.06' `
    '0.18,0.18,0.16,0.14,0.125,0.115,0.11,0.11,0.11,0.11' `
    '0.02,0.02,0.018,0.016,0.015,0.015,0.015,0.015,0.015,0.015'
  Outcome 'O4' 'Cloud Overbuild' '0.12' `
    '0.04,0.04,0.04,0.04,0.04,0.04,0.035,0.035,0.032,0.03' `
    '0.15,0.05,-0.10,-0.05,0,0.05,0.07,0.06,0.05,0.04' `
    '0.10,0,-0.10,-0.10,-0.05,0,0.05,0.05,0.04,0.03' `
    '0,0,-0.02,-0.02,0,0.01,0.02,0.025,0.03,0.03' `
    '0.05,0.04,0.02,0.03,0.05,0.07,0.08,0.085,0.085,0.085' `
    '0.06,0.08,0.10,0.10,0.09,0.08,0.07,0.07,0.07,0.07' `
    '0.16,0.13,0.08,0.05,0.06,0.07,0.08,0.09,0.095,0.095' `
    '0.015,0.01,0,-0.005,0,0.005,0.01,0.01,0.01,0.01'
  Outcome 'O5' 'Commerce Erosion' '0.08' `
    '-0.05,-0.06,-0.05,-0.03,-0.01,0,0.01,0.02,0.025,0.03' `
    '0.25,0.22,0.20,0.17,0.15,0.12,0.10,0.08,0.06,0.04' `
    '0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.04,0.03' `
    '-0.03,-0.03,-0.02,-0.01,0,0.01,0.02,0.02,0.025,0.03' `
    '0.03,0.02,0.02,0.03,0.04,0.05,0.055,0.06,0.06,0.06' `
    '0.055,0.06,0.06,0.06,0.055,0.05,0.05,0.05,0.05,0.05' `
    '0.12,0.10,0.08,0.06,0.05,0.05,0.055,0.06,0.065,0.07' `
    '0,-0.01,-0.005,0,0.005,0.01,0.012,0.015,0.015,0.015'
)

function Forecast($o,[bool]$holdYear5Ratios,[decimal]$assets,[bool]$holdYear5Growth=$false) {
  $seg=[ordered]@{Commerce=$base.Commerce;Cloud=$base.Cloud;AiLabs=$base.AiLabs;Other=$base.Other}
  [decimal]$debt=$debt0; [decimal]$ic=$ic0; [decimal]$pv=D '0'; [decimal]$df=D '1'
  $rows=@()
  for($i=0;$i -lt 10;$i++){
    $growthIndex=if($holdYear5Growth -and $i -ge 5){4}else{$i}
    $seg.Commerce *= (D '1')+$o.Commerce[$growthIndex]
    $seg.Cloud *= (D '1')+$o.Cloud[$growthIndex]
    $seg.AiLabs *= (D '1')+$o.AiLabs[$growthIndex]
    $seg.Other *= (D '1')+$o.Other[$growthIndex]
    [decimal]$gross=D '0'; foreach($x in $seg.Values){$gross += $x}
    $revenue=$gross*((D '1')-$elimRate)
    $j=if($holdYear5Ratios -and $i -ge 5){4}else{$i}
    $opIncome=$revenue*$o.OM[$j]
    $interest=$debt*$interestRates[$i]
    $pretax=$opIncome-$interest
    $tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'}
    $ni=$pretax-$tax
    $da=$revenue*$o.DA[$j]; $capex=$revenue*$o.Capex[$j]; $wc=$revenue*$o.WC[$j]
    $netInv=$capex-$da+$wc; $borrow=$L*$netInv
    $ocf=$ni+$da-$capex-$wc+$borrow
    $endDebt=$debt+$borrow; $endIc=$ic+$netInv
    $df *= (D '1')+$r; $pv += $ocf/$df
    $rows += [pscustomobject]@{P=$i+1;Commerce=$seg.Commerce;Cloud=$seg.Cloud;AiLabs=$seg.AiLabs;Other=$seg.Other;Gross=$gross;Revenue=$revenue;OM=$o.OM[$j];OperatingIncome=$opIncome;NI=$ni;DA=$da;Capex=$capex;WC=$wc;NetInv=$netInv;Borrow=$borrow;OCF=$ocf;Debt=$endDebt;IC=$endIc;DF=$df}
    # Three independent identities: cash bridge, debt roll, and invested-capital roll.
    $bridgeDiff=($ni+$da-$capex-$wc+$borrow)-$ocf; if($bridgeDiff -lt 0){$bridgeDiff=-$bridgeDiff}
    $debtDiff=($debt+$borrow)-$endDebt; if($debtDiff -lt 0){$debtDiff=-$debtDiff}
    $capitalDiff=($ic+$netInv)-$endIc; if($capitalDiff -lt 0){$capitalDiff=-$capitalDiff}
    if($bridgeDiff -gt (D '0.000000001')){throw "$($o.Id) bridge"}
    if($debtDiff -gt (D '0.000000001')){throw "$($o.Id) debt"}
    if($capitalDiff -gt (D '0.000000001')){throw "$($o.Id) capital"}
    $debt=$endDebt; $ic=$endIc
  }
  $last=$rows[9]; $j=if($holdYear5Ratios){4}else{9}
  $tr=$last.Revenue*((D '1')+$g); $toi=$tr*$o.OM[$j]; $ti=$debt*$interestRates[9]
  $tpt=$toi-$ti; $ttax=if($tpt -gt 0){$tpt*$taxRate}else{D '0'}; $tni=$tpt-$ttax
  $tda=$tr*$o.DA[$j]; $tcx=$tr*$o.Capex[$j]; $twc=$tr*$o.WC[$j]
  $tnet=$tcx-$tda+$twc; $tborrow=$L*$tnet; $tocf=$tni+$tda-$tcx-$twc+$tborrow
  $tnopat=$toi*((D '1')-$taxRate); $priorNopat=$last.OperatingIncome*((D '1')-$taxRate)
  $reinvestmentRate=if($tnopat -ne 0){$tnet/$tnopat}else{D '0'}
  $ronicRate=if($reinvestmentRate -ne 0){$g/$reinvestmentRate}else{D '0'}
  $ronicBs=if($tnet -ne 0){($tnopat-$priorNopat)/$tnet}else{D '0'}
  $totalRoic=if($last.IC -ne 0){$tnopat/$last.IC}else{D '0'}
  $tv=$tocf/($r-$g); $pvt=$tv/$df; $eq=$pv+$pvt+$assets; $per=$eq/$shares/$fx
  [pscustomobject]@{Rows=$rows;PV=$pv;TV=$tv;PVTV=$pvt;Equity=$eq;PerADS=$per;TerminalOCF=$tocf;
    TerminalRevenue=$tr;TerminalNI=$tni;TerminalDA=$tda;TerminalCapex=$tcx;TerminalWC=$twc;
    TerminalNetInv=$tnet;TerminalBorrow=$tborrow;ReinvestmentRate=$reinvestmentRate;
    RonicRate=$ronicRate;RonicBs=$ronicBs;TotalRoic=$totalRoic}
}

$modeled=[ordered]@{O1=D '288.95';O2=D '173.01';O3=D '124.71';O4=D '79.29';O5=D '61.15'}
[decimal]$probSum=D '0'; [decimal]$weighted=D '0'; [decimal]$weightedFade=D '0'; [decimal]$weightedAssetBound=D '0'
"Independent valuation|ID|Modeled|Recomputed|Difference|Correct P5-ratios-held P6-10|Contested-assets-excluded bound"
foreach($o in $outcomes){
  $main=Forecast $o $false $excessAssets
  $fade=Forecast $o $true $excessAssets
  $assetBound=Forecast $o $false $excessLiquidity
  $diff=$main.PerADS-$modeled[$o.Id]
  "Valuation|$($o.Id)|$(R2 $modeled[$o.Id])|$(R2 $main.PerADS)|$(R2 $diff)|$(R2 $fade.PerADS)|$(R2 $assetBound.PerADS)"
  $probSum += $o.Probability; $weighted += $o.Probability*$main.PerADS
  $weightedFade += $o.Probability*$fade.PerADS; $weightedAssetBound += $o.Probability*$assetBound.PerADS
}
"Totals|Probability=$probSum|Weighted=$(R2 $weighted)|CorrectFadeSensitivity=$(R2 $weightedFade)|AssetBound=$(R2 $weightedAssetBound)"
$reportedFade=[ordered]@{O1=D '261.49';O2=D '167.93';O3=D '120.51';O4=D '84.27';O5=D '63.31'}
[decimal]$reportedFadeWeighted=D '0'; [decimal]$correctedFadeWeighted=D '0'
"Fade correction|ID|Reported terminal-only substitution|Correct hold P5 ratios in P6-10 and terminal|Delta"
foreach($o in $outcomes){
  $correct=(Forecast $o $true $excessAssets).PerADS
  $delta=$correct-$reportedFade[$o.Id]
  $reportedFadeWeighted += $o.Probability*$reportedFade[$o.Id]
  $correctedFadeWeighted += $o.Probability*$correct
  "Fade|$($o.Id)|$(R2 $reportedFade[$o.Id])|$(R2 $correct)|$(R2 $delta)"
}
"Fade|Weighted|$(R2 $reportedFadeWeighted)|$(R2 $correctedFadeWeighted)|$(R2 ($correctedFadeWeighted-$reportedFadeWeighted))"
"Full fade test|ID|Hold P5 growth plus operating ratios in P6-10; terminal growth remains 3%"
[decimal]$fullFadeWeighted=D '0'
foreach($o in $outcomes){
  $allFade=Forecast $o $true $excessAssets $true
  $fullFadeWeighted += $o.Probability*$allFade.PerADS
  "FullFade|$($o.Id)|$(R2 $allFade.PerADS)"
}
"FullFade|Weighted|$(R2 $fullFadeWeighted)"
"Terminal audit|ID|PV explicit|TV at P10|PV TV|Terminal revenue|NI|DA|Capex|WC|Net investment|Net borrowing|OCF|Reinvest %|RONIC g/reinvest %|RONIC BS %|Total ROIC %"
foreach($o in $outcomes){
  $a=Forecast $o $false $excessAssets
  $moatSegmentShare=($a.Rows[9].Commerce+$a.Rows[9].Cloud)/$a.Rows[9].Gross
  "Terminal|$($o.Id)|$(R2 $a.PV)|$(R2 $a.TV)|$(R2 $a.PVTV)|$(R2 $a.TerminalRevenue)|$(R2 $a.TerminalNI)|$(R2 $a.TerminalDA)|$(R2 $a.TerminalCapex)|$(R2 $a.TerminalWC)|$(R2 $a.TerminalNetInv)|$(R2 $a.TerminalBorrow)|$(R2 $a.TerminalOCF)|$(P2 $a.ReinvestmentRate)|$(P2 $a.RonicRate)|$(P2 $a.RonicBs)|$(P2 $a.TotalRoic)|Moat-segment gross revenue share=$(P2 $moatSegmentShare)%"
}

# The valuation interval contains exactly four quarter-equivalents, centered one year after
# the June-2026 base. This tests the annual-driver shortcut by quarterly compounding each P1 rate.
function QuarterlyComponentRevenue($o){
  [decimal]$sum=D '0'
  foreach($name in @('Commerce','Cloud','AiLabs','Other')){
    $annual=$o.$name[0]
    [decimal]$q=[decimal]([math]::Pow([double]((D '1')+$annual),0.25)-1)
    $segmentBase=$base[$name]
    $weights=@(
      [pscustomobject]@{Exponent=2;Weight=(D '47')/(D '92')},
      [pscustomobject]@{Exponent=3;Weight=D '1'},
      [pscustomobject]@{Exponent=4;Weight=D '1'},
      [pscustomobject]@{Exponent=5;Weight=D '1'},
      [pscustomobject]@{Exponent=6;Weight=(D '45')/(D '92')}
    )
    foreach($pair in $weights){
      [decimal]$factor=D '1'; for($n=1;$n -le $pair.Exponent;$n++){$factor *= (D '1')+$q}
      $sum += $segmentBase/(D '4')*$pair.Weight*$factor
    }
  }
  $sum*((D '1')-$elimRate)
}
"Period-1 timing|ID|Annual-shortcut revenue|Quarter-component revenue|Difference %"
foreach($o in $outcomes){
  $p1=(Forecast $o $false $excessAssets).Rows[0]
  $annual=$p1.Revenue
  $component=QuarterlyComponentRevenue $o
  "P1|$($o.Id)|$(R2 $annual)|$(R2 $component)|$(P2 ($component/$annual-(D '1')))"
}
"Period-1 bridge|ID|NI|DA proxy|Capex|WC investment|Net borrowing|Owner cash"
foreach($o in $outcomes){
  $p1=(Forecast $o $false $excessAssets).Rows[0]
  "P1Bridge|$($o.Id)|$(R2 $p1.NI)|$(R2 $p1.DA)|$(R2 $p1.Capex)|$(R2 $p1.WC)|$(R2 $p1.Borrow)|$(R2 $p1.OCF)"
}

$contested=$otherInvestments+$equityMethodInvestments
$contestedPerAds=$contested/$shares/$fx
$awardsOrdinary=D '219.688069'; $awardsAds=$awardsOrdinary/(D '8')
$basicAds=(D '19901.959514')/(D '8')
$noAwardsShares=$basicAds
"Bounds|Contested investments RMB=$contested|Per ADS=$(R2 $contestedPerAds)"
"Shares|Basic ADS m=$basicAds|Awards ADS m=$awardsAds|Modeled diluted ADS m=$shares|No-award denominator effect %=$(P2 ($shares/$noAwardsShares-(D '1')))"

if($probSum -ne (D '1')){throw "Probability sum $probSum"}
