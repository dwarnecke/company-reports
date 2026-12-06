$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation of the FICO model. USD millions except per-share data.
# Primary inputs: FY2026 Form 10-K and FY2026 Q4 earnings release, both filed November 2026.

[decimal]$treasury10Y = 0.0488
[decimal]$erp = 0.0441
[decimal]$r = $treasury10Y + $erp
[decimal]$shares = 21.684871
[decimal]$alternativeShares = 21.505929
[decimal]$taxRate = 0.26
[decimal]$inflation = 0.02
[decimal]$minimumCash = 150.000
[decimal]$debt = 5285.000
[decimal]$balanceSheetDebt = 5259.104
[decimal]$scoresBase = 1652.222
[decimal]$platformFiled = 382.782
[decimal]$legacyFiled = 425.336
[decimal]$productTotal = 808.118
[decimal]$servicesBase = 74.533
[decimal]$platformARRBase = 452.600
[decimal]$legacyARRBase = 398.300
[decimal]$revenueBase = 2534.873
[decimal]$openingNWC = 602.946 + 43.199 - 34.672 - 122.267 - 85.912 - 222.074
[decimal]$openingPPE = 97.142

# Reproduce the model's original classifications.
[decimal]$modelPlatform = $productTotal * $platformARRBase / ($platformARRBase + $legacyARRBase)
[decimal]$modelLegacy = $productTotal - $modelPlatform
[decimal]$modelOtherOperatingAssets = (26.418 + 791.867 + 95.663 + 100.547) - (18.816 + 88.119)
[decimal]$modelIC = $minimumCash + $openingNWC + $openingPPE + $modelOtherOperatingAssets
[decimal]$modelL = $debt / $modelIC
[decimal]$modelExcess = (217.599 - $minimumCash) + (47.927 - 11.503)

# Corrections: remove the settlement DTA, add back the sale DTL already netted from the
# receivable, and deduct after-tax settlement and accrued-interest liabilities from equity.
[decimal]$settlementDTA = 65.000 * 0.24
[decimal]$operatingDTA = 95.663 - $settlementDTA + 11.503
[decimal]$correctedOtherOperatingAssets = (26.418 + 791.867 + $operatingDTA + 100.547) - (18.816 + 88.119)
[decimal]$correctedIC = $minimumCash + $openingNWC + $openingPPE + $correctedOtherOperatingAssets
[decimal]$correctedL = $balanceSheetDebt / $correctedIC
[decimal]$correctedExcess = (217.599 - $minimumCash) + (47.927 - 11.503) - (65.000 - $settlementDTA) - 52.269
[decimal]$filedOwnerCashBeforeBorrowing = 865.211 - 12.810

function D([string]$s) { return ,@($s.Split(',') | ForEach-Object { [decimal]$_ }) }
function P([decimal]$x) { return [decimal]100 * $x }

$cfg = [ordered]@{}
$cfg.O1 = @{
  Name='Direct expansion'; Probability=[decimal]0.18; G=[decimal]0.03
  ScoreVol=D '0,.03,.05,.04,.03,.025,.02,.015,.015,.015'; ScorePrice=D '.05,.06,.06,.05,.04,.035,.03,.025,.02,.015'
  PlatformGrowth=D '.35,.30,.25,.20,.18,.15,.12,.10,.08,.05'; LegacyGrowth=D '-.18,-.15,-.12,-.10,-.08,-.06,-.04,-.03,-.02,-.01'; ServicesGrowth=D '-.20,-.10,-.05,0,.02,.02,.02,.02,.02,.02'
  ScoreMargin=D '.90,.905,.91,.91,.91,.905,.90,.895,.89,.885'; SoftwareMargin=D '.30,.32,.34,.36,.38,.39,.40,.40,.39,.38'; CorpRatio=D '.145,.14,.135,.13,.125,.12,.12,.12,.115,.11'
  DA=D '.007,.007,.007,.007,.007,.007,.007,.007,.007,.007'; Capex=D '.018,.019,.019,.018,.017,.016,.015,.015,.015,.015'; NWC=D '.070,.068,.066,.064,.062,.061,.060,.060,.060,.060'
  Interest=D '.0564,.058,.059,.060,.060,.060,.060,.060,.060,.060'; Share=D '.65,.70,.75,.78,.80,.81,.82,.83,.84,.85'; Direct=@(0,0,1,1,1,1,1,1,1,1)
}
$cfg.O2 = @{
  Name='Contracted durability'; Probability=[decimal]0.44; G=[decimal]0.03
  ScoreVol=D '-.04,0,.01,.01,.015,.015,.015,.01,.01,.01'; ScorePrice=D '.02,.02,.025,.025,.025,.02,.02,.02,.015,.015'
  PlatformGrowth=D '.25,.22,.18,.15,.12,.10,.08,.07,.06,.04'; LegacyGrowth=D '-.18,-.15,-.12,-.10,-.08,-.06,-.04,-.03,-.02,-.01'; ServicesGrowth=D '-.25,-.10,-.05,0,.02,.02,.02,.02,.02,.02'
  ScoreMargin=D '.89,.885,.88,.875,.87,.87,.865,.865,.86,.86'; SoftwareMargin=D '.29,.31,.33,.35,.36,.36,.36,.35,.35,.34'; CorpRatio=D '.15,.145,.14,.135,.13,.128,.126,.125,.125,.125'
  DA=D '.007,.007,.007,.007,.007,.007,.007,.007,.007,.007'; Capex=D '.017,.017,.017,.016,.016,.015,.015,.014,.014,.014'; NWC=D '.072,.071,.070,.069,.068,.067,.066,.065,.065,.065'
  Interest=D '.0564,.059,.061,.0625,.0625,.0625,.0625,.0625,.0625,.0625'; Share=D '.62,.59,.58,.57,.56,.55,.54,.53,.52,.52'; Direct=@(0,0,0,0,0,0,0,0,0,0)
}
$cfg.O3 = @{
  Name='Software pivot'; Probability=[decimal]0.18; G=[decimal]0.03
  ScoreVol=D '-.10,-.12,-.10,-.08,-.05,-.02,0,0,.005,.005'; ScorePrice=D '-.02,-.03,-.02,0,.01,.01,.01,.01,.01,.01'
  PlatformGrowth=D '.40,.35,.30,.25,.22,.18,.15,.12,.09,.05'; LegacyGrowth=D '-.20,-.18,-.15,-.12,-.10,-.08,-.06,-.05,-.04,-.02'; ServicesGrowth=D '-.30,-.15,-.10,-.05,0,.01,.01,.01,.01,.01'
  ScoreMargin=D '.87,.84,.82,.80,.78,.76,.75,.74,.73,.72'; SoftwareMargin=D '.30,.33,.36,.39,.42,.44,.45,.46,.48,.51'; CorpRatio=D '.15,.145,.14,.13,.12,.115,.11,.11,.11,.105'
  DA=D '.008,.008,.009,.009,.010,.010,.010,.010,.010,.010'; Capex=D '.022,.023,.023,.022,.021,.020,.019,.018,.017,.016'; NWC=D '.080,.080,.079,.078,.076,.074,.072,.070,.070,.070'
  Interest=D '.0564,.061,.064,.066,.067,.068,.068,.068,.068,.068'; Share=D '.55,.45,.38,.32,.28,.25,.22,.20,.18,.15'; Direct=@(0,0,0,0,0,0,0,0,0,0)
}
$cfg.O4 = @{
  Name='Core erosion'; Probability=[decimal]0.17; G=[decimal]0.02
  ScoreVol=D '-.15,-.18,-.15,-.10,-.08,-.03,0,0,.01,0'; ScorePrice=D '-.08,-.10,-.08,-.05,-.03,0,.01,.01,.01,.01'
  PlatformGrowth=D '.15,.10,.08,.06,.05,.04,.03,.03,.025,.02'; LegacyGrowth=D '-.22,-.20,-.18,-.15,-.12,-.10,-.08,-.06,-.05,-.03'; ServicesGrowth=D '-.35,-.20,-.10,-.05,0,0,0,0,0,0'
  ScoreMargin=D '.85,.82,.78,.76,.74,.72,.71,.70,.70,.70'; SoftwareMargin=D '.24,.24,.25,.27,.29,.31,.33,.34,.35,.36'; CorpRatio=D '.17,.17,.16,.15,.145,.14,.135,.13,.13,.13'
  DA=D '.007,.007,.007,.007,.007,.007,.007,.007,.007,.007'; Capex=D '.012,.012,.011,.011,.010,.010,.010,.010,.010,.010'; NWC=D '.090,.092,.092,.090,.088,.086,.084,.082,.081,.080'
  Interest=D '.060,.0625,.0625,.0625,.0625,.0625,.0625,.0625,.0625,.0625'; Share=D '.50,.35,.25,.18,.15,.12,.10,.08,.07,.05'; Direct=@(0,0,0,0,0,0,0,0,0,0)
}

function New-Basis([decimal]$platform,[decimal]$legacy,[decimal]$other,[decimal]$leverage,[decimal]$excess,[decimal]$ownerBase) {
  return [pscustomobject]@{Platform=$platform;Legacy=$legacy;Other=$other;L=$leverage;Excess=$excess;OwnerBase=$ownerBase}
}

function Build-Outcome($c,$basis,[decimal]$discountRate,[bool]$zeroBorrowing,[bool]$holdYear5) {
  $scores=$scoresBase; $platform=$basis.Platform; $legacy=$basis.Legacy; $services=$servicesBase
  $platformARR=$platformARRBase; $legacyARR=$legacyARRBase; $openingDebt=$debt
  $priorNWC=$openingNWC; $priorPPE=$openingPPE; $df=[decimal]1; $pv=[decimal]0; $inflator=[decimal]1; $rows=@()
  for($i=0;$i-lt10;$i++) {
    $j=if($holdYear5 -and $i-ge5){4}else{$i}
    $scores=$scores*(1+$c.ScoreVol[$j])*(1+$c.ScorePrice[$j]); $platform=$platform*(1+$c.PlatformGrowth[$j]); $legacy=$legacy*(1+$c.LegacyGrowth[$j]); $services=$services*(1+$c.ServicesGrowth[$j])
    $software=$platform+$legacy+$services; $revenue=$scores+$software; $scoreOI=$scores*$c.ScoreMargin[$j]; $softwareOI=$software*$c.SoftwareMargin[$j]
    $opIncome=$scoreOI+$softwareOI-$revenue*$c.CorpRatio[$j]; $interest=$openingDebt*$c.Interest[$j]; $pretax=$opIncome-$interest; $tax=if($pretax-gt0){$pretax*$taxRate}else{[decimal]0}; $ni=$pretax-$tax
    $da=$revenue*$c.DA[$j]; $capex=$revenue*$c.Capex[$j]; $nwc=$revenue*$c.NWC[$j]; $wc=$nwc-$priorNWC; $netInvestment=$capex-$da+$wc; $borrowing=if($zeroBorrowing){[decimal]0}else{$basis.L*$netInvestment}
    $preBorrow=$ni+$da-$capex-$wc; $owner=$preBorrow+$borrowing; $endingDebt=$openingDebt+$borrowing; $ppe=$priorPPE+$capex-$da; $ic=$minimumCash+$nwc+$ppe+$basis.Other
    $platformARR=$platformARR*(1+$c.PlatformGrowth[$j]); $legacyARR=$legacyARR*(1+$c.LegacyGrowth[$j]); $inflator=$inflator*(1+$inflation); $df=$df*(1+$discountRate); $cashPV=$owner/$df; $pv+=$cashPV
    $rows += [pscustomobject]@{P=$i+1;Date=(([datetime]'2027-11-08').AddYears($i)).ToString('yyyy-MM-dd');Scores=$scores;Platform=$platform;Legacy=$legacy;Services=$services;Revenue=$revenue;ScoreOI=$scoreOI;SoftwareOI=$softwareOI;OpIncome=$opIncome;Margin=$opIncome/$revenue;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;NWC=$nwc;WC=$wc;NetInv=$netInvestment;Borrow=$borrowing;PreBorrow=$preBorrow;Owner=$owner;PV=$cashPV;PPE=$ppe;IC=$ic;Debt=$endingDebt;ARRShare=$platformARR/($platformARR+$legacyARR);FicoShare=$c.Share[$i];Direct=$c.Direct[$i];RealScores=($scores/$inflator)/$scoresBase;RealOCF=($preBorrow/$inflator)/$basis.OwnerBase}
    # Internal reproduction checks.
    if([math]::Abs([double](($scores+$platform+$legacy+$services)-$revenue))-gt0.000001){throw 'Revenue did not add'}
    if([math]::Abs([double](($minimumCash+$nwc+$ppe+$basis.Other)-$ic))-gt0.000001){throw 'Balance sheet did not add'}
    if([math]::Abs([double](($ni+$da-$capex-$wc+$borrowing)-$owner))-gt0.000001){throw 'Owner-cash bridge did not add'}
    $openingDebt=$endingDebt; $priorNWC=$nwc; $priorPPE=$ppe
  }
  $x=$rows[9]; $g=[decimal]$c.G; $tidx=if($holdYear5){4}else{9}; $ts=$x.Scores*(1+$g); $tp=$x.Platform*(1+$g); $tl=$x.Legacy*(1+$g); $tv=$x.Services*(1+$g); $tr=$ts+$tp+$tl+$tv
  $toi=$ts*$c.ScoreMargin[$tidx]+($tp+$tl+$tv)*$c.SoftwareMargin[$tidx]-$tr*$c.CorpRatio[$tidx]; $ti=$x.Debt*$c.Interest[$tidx]; $tpt=$toi-$ti; $tt=if($tpt-gt0){$tpt*$taxRate}else{[decimal]0}; $tni=$tpt-$tt
  $tda=$tr*$c.DA[$tidx]; $tcapex=$tr*$c.Capex[$tidx]; $tnwc=$tr*$c.NWC[$tidx]; $twc=$tnwc-$x.NWC; $tinv=$tcapex-$tda+$twc; $tb=if($zeroBorrowing){[decimal]0}else{$basis.L*$tinv}; $tocf=$tni+$tda-$tcapex-$twc+$tb
  $terminal=$tocf/($discountRate-$g); $pvTerminal=$terminal/$df; $unfloored=$pv+$pvTerminal+$basis.Excess; $equity=if($unfloored-gt0){$unfloored}else{[decimal]0}
  $terminalNOPAT=$toi*(1-$taxRate); $terminalIC=$minimumCash+$tnwc+($x.PPE+$tcapex-$tda)+$basis.Other; $lastNOPAT=$x.OpIncome*(1-$taxRate)
  return [pscustomobject]@{Rows=$rows;PVFlows=$pv;PVTerminal=$pvTerminal;Unfloored=$unfloored;PerShare=$equity/$shares;TerminalRevenue=$tr;TerminalOI=$toi;TerminalNI=$tni;TerminalDA=$tda;TerminalCapex=$tcapex;TerminalWC=$twc;TerminalNetInv=$tinv;TerminalBorrow=$tb;TerminalOCF=$tocf;TerminalValue=$terminal;ReinvestmentRate=$tinv/$terminalNOPAT;RONIC=$g/($tinv/$terminalNOPAT);BSRONIC=($terminalNOPAT-$lastNOPAT)/($terminalIC-$x.IC)}
}

function Build-Distress($basis,[bool]$scheduledRepayment) {
  $revenues=D '1832,1177'; $scores=D '1053,505'; $platform=D '451,451'; $legacy=D '284,199'; $services=D '44,22'; $margins=D '.15,-.065'; $rates=D '.08,.10'; $nwcRatios=D '.118,.15'; $capexRatios=D '.01,.005'; $daRatios=D '.01,.01'; $payments=D '337.5,847.5'
  $openingDebt=$debt; $priorNWC=$openingNWC; $priorPPE=$openingPPE; $df=[decimal]1; $pv=[decimal]0; $rows=@()
  for($i=0;$i-lt2;$i++) {
    $revenue=$revenues[$i];$oi=$revenue*$margins[$i];$interest=$openingDebt*$rates[$i];$ni=$oi-$interest;$da=$revenue*$daRatios[$i];$capex=$revenue*$capexRatios[$i];$nwc=$revenue*$nwcRatios[$i];$wc=$nwc-$priorNWC
    $borrow=if($scheduledRepayment){-$payments[$i]}else{[decimal]0};$pre=$ni+$da-$capex-$wc;$owner=$pre+$borrow;$endingDebt=$openingDebt+$borrow;$ppe=$priorPPE+$capex-$da;$ic=$minimumCash+$nwc+$ppe+$basis.Other;$df=$df*(1+$r);$cashPV=$owner/$df;$pv+=$cashPV
    $rows += [pscustomobject]@{P=$i+1;Date=(([datetime]'2027-11-08').AddYears($i)).ToString('yyyy-MM-dd');Revenue=$revenue;Scores=$scores[$i];Platform=$platform[$i];Legacy=$legacy[$i];Services=$services[$i];OpIncome=$oi;Margin=$margins[$i];Interest=$interest;Tax=0;NI=$ni;DA=$da;Capex=$capex;NWC=$nwc;WC=$wc;Borrow=$borrow;PreBorrow=$pre;Owner=$owner;PV=$cashPV;PPE=$ppe;IC=$ic;Debt=$endingDebt}
    $openingDebt=$endingDebt;$priorNWC=$nwc;$priorPPE=$ppe
  }
  $unfloored=$pv+$basis.Excess;$equity=if($unfloored-gt0){$unfloored}else{[decimal]0};return [pscustomobject]@{Rows=$rows;PVFlows=$pv;PVTerminal=0;Unfloored=$unfloored;PerShare=$equity/$shares}
}

$basisOriginal=New-Basis $modelPlatform $modelLegacy $modelOtherOperatingAssets $modelL $modelExcess 865.211
$basisSplit=New-Basis $platformFiled $legacyFiled $modelOtherOperatingAssets $modelL $modelExcess 865.211
$basisCarryingDebt=New-Basis $platformFiled $legacyFiled $modelOtherOperatingAssets ($balanceSheetDebt/$modelIC) $modelExcess 865.211
$basisCorrected=New-Basis $platformFiled $legacyFiled $correctedOtherOperatingAssets $correctedL $correctedExcess $filedOwnerCashBeforeBorrowing

$original=[ordered]@{};$split=[ordered]@{};$carrying=[ordered]@{};$corrected=[ordered]@{};$zero=[ordered]@{};$held=[ordered]@{};$lowRate=[ordered]@{};$highRate=[ordered]@{}
foreach($id in 'O1','O2','O3','O4') {
  $original[$id]=Build-Outcome $cfg[$id] $basisOriginal $r $false $false
  $split[$id]=Build-Outcome $cfg[$id] $basisSplit $r $false $false
  $carrying[$id]=Build-Outcome $cfg[$id] $basisCarryingDebt $r $false $false
  $corrected[$id]=Build-Outcome $cfg[$id] $basisCorrected $r $false $false
  $zero[$id]=Build-Outcome $cfg[$id] $basisCorrected $r $true $false
  $held[$id]=Build-Outcome $cfg[$id] $basisCorrected $r $false $true
  $lowRate[$id]=Build-Outcome $cfg[$id] $basisCorrected ($r-[decimal]0.01) $false $false
  $highRate[$id]=Build-Outcome $cfg[$id] $basisCorrected ($r+[decimal]0.01) $false $false
}
$original.O5=Build-Distress $basisOriginal $false
$split.O5=Build-Distress $basisSplit $false
$carrying.O5=Build-Distress $basisCarryingDebt $false
$corrected.O5=Build-Distress $basisCorrected $true
$distressWithoutRepayment=Build-Distress $basisCorrected $false
$zero.O5=$corrected.O5;$held.O5=$corrected.O5;$lowRate.O5=$corrected.O5;$highRate.O5=$corrected.O5

$prob=@{O1=[decimal]0.18;O2=[decimal]0.44;O3=[decimal]0.18;O4=[decimal]0.17;O5=[decimal]0.03}
[decimal]$probabilityTotal=0;foreach($id in 'O1','O2','O3','O4','O5'){$probabilityTotal+=$prob[$id]}
if($probabilityTotal-ne[decimal]1){throw 'Probabilities do not sum to one'}
function Weighted($set){$v=[decimal]0;foreach($id in 'O1','O2','O3','O4','O5'){$v+=$prob[$id]*$set[$id].PerShare};return $v}

Write-Output "Arithmetic control: $([decimal]2+[decimal]3) (expected 5)"
Write-Output ('Rate {0:N4}; model split {1:N3}/{2:N3}; filed split {3:N3}/{4:N3}' -f $r,$modelPlatform,$modelLegacy,$platformFiled,$legacyFiled)
Write-Output ('Original IC/L/excess {0:N3}/{1:N9}/{2:N3}; corrected {3:N3}/{4:N9}/{5:N3}; corrected L numerator {6:N3}' -f $modelIC,$modelL,$modelExcess,$correctedIC,$correctedL,$correctedExcess,$balanceSheetDebt)
Write-Output ('Owner cash baseline, filed after identified investment: {0:N3}' -f $filedOwnerCashBeforeBorrowing)
Write-Output 'ID | model reproduction | split-only | carrying-L | fully corrected | R1 effect | R2 effect | R3 effect | zero borrowing | held-year-5 fade'
foreach($id in 'O1','O2','O3','O4','O5'){Write-Output ('{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6} | {9:N6}' -f $id,$original[$id].PerShare,$split[$id].PerShare,$carrying[$id].PerShare,$corrected[$id].PerShare,($split[$id].PerShare-$original[$id].PerShare),($carrying[$id].PerShare-$split[$id].PerShare),($corrected[$id].PerShare-$carrying[$id].PerShare),$zero[$id].PerShare,$held[$id].PerShare)}
Write-Output ('Weighted | {0:N6} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6}' -f (Weighted $original),(Weighted $split),(Weighted $carrying),(Weighted $corrected),((Weighted $split)-(Weighted $original)),((Weighted $carrying)-(Weighted $split)),((Weighted $corrected)-(Weighted $carrying)))
Write-Output 'ID | r-100bp | r+100bp'
foreach($id in 'O1','O2','O3','O4','O5'){Write-Output ('{0} | {1:N6} | {2:N6}' -f $id,$lowRate[$id].PerShare,$highRate[$id].PerShare)}

foreach($id in 'O1','O2','O3','O4') {
  $m=$corrected[$id];Write-Output '';Write-Output "===== $id $($cfg[$id].Name) corrected =====";Write-Output 'P | End | Scores | Platform | Legacy | Services | Revenue | OpInc | Margin | Interest | Tax | NetIncome | DA | Capex | WCInv | NetBorrow | OwnerCash | NWC | PPE | IC | Debt'
  foreach($x in $m.Rows){Write-Output ('{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N2}%|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}' -f $x.P,$x.Date,$x.Scores,$x.Platform,$x.Legacy,$x.Services,$x.Revenue,$x.OpIncome,(P $x.Margin),$x.Interest,$x.Tax,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Borrow,$x.Owner,$x.NWC,$x.PPE,$x.IC,$x.Debt)}
  Write-Output ('Terminal|Revenue {0:N1}|OI {1:N1}|NI {2:N1}|DA {3:N1}|Capex {4:N1}|WCInv {5:N1}|NetInv {6:N1}|Borrow {7:N1}|OCF {8:N1}|TV {9:N1}|PV flows {10:N1}|PV TV {11:N1}|Unfloored {12:N1}|PerShare {13:N2}|Reinv {14:N2}%|RONIC {15:N2}%|BS RONIC {16:N2}%' -f $m.TerminalRevenue,$m.TerminalOI,$m.TerminalNI,$m.TerminalDA,$m.TerminalCapex,$m.TerminalWC,$m.TerminalNetInv,$m.TerminalBorrow,$m.TerminalOCF,$m.TerminalValue,$m.PVFlows,$m.PVTerminal,$m.Unfloored,$m.PerShare,(P $m.ReinvestmentRate),(P $m.RONIC),(P $m.BSRONIC))
  $p5=$m.Rows[4];$p10=$m.Rows[9];$ratio5=$p5.SoftwareOI/$p5.ScoreOI;$ratio10=$p10.SoftwareOI/$p10.ScoreOI
  Write-Output ('Tests P5: share {0:N2}% direct {1} realScores {2:N4} realOCF {3:N4} ARR {4:N2}% Soft/ScoreOI {5:N4}; P10: share {6:N2}% realScores {7:N4} realOCF {8:N4} ARR {9:N2}% Soft/ScoreOI {10:N4}' -f (P $p5.FicoShare),$p5.Direct,$p5.RealScores,$p5.RealOCF,(P $p5.ARRShare),$ratio5,(P $p10.FicoShare),$p10.RealScores,$p10.RealOCF,(P $p10.ARRShare),$ratio10)
}
Write-Output '';Write-Output '===== O5 corrected distress =====';foreach($x in $corrected.O5.Rows){Write-Output ('P{0}|{1}|Revenue {2:N1}|OI {3:N1}|Interest {4:N1}|NI {5:N1}|DA {6:N1}|Capex {7:N1}|WCInv {8:N1}|Repayment {9:N1}|Owner {10:N1}|Debt {11:N1}|PV {12:N1}' -f $x.P,$x.Date,$x.Revenue,$x.OpIncome,$x.Interest,$x.NI,$x.DA,$x.Capex,$x.WC,$x.Borrow,$x.Owner,$x.Debt,$x.PV)}
Write-Output ('O5 PV flows {0:N1}; excess {1:N1}; unfloored {2:N1}; reported per-share {3:N2}' -f $corrected.O5.PVFlows,$basisCorrected.Excess,$corrected.O5.Unfloored,$corrected.O5.PerShare)
Write-Output ('O5 repayment correction changes unfloored value by {0:N1}' -f ($corrected.O5.Unfloored-$distressWithoutRepayment.Unfloored))

# Additional audits.
[decimal]$q4Revenue=657.049;[decimal]$q4OI=266.552;[decimal]$q4Settlement=65.000;[decimal]$q4Restructuring=27.293
[decimal]$exactQ4NormalizedMargin=($q4OI+$q4Settlement+$q4Restructuring)/$q4Revenue
Write-Output ('Exact Q4 normalized margin {0:N8}%; model-stage rounded audit {1:N8}%; difference {2:N8} percentage points' -f (P $exactQ4NormalizedMargin),(P ((657-390+92)/657)),((P $exactQ4NormalizedMargin)-(P ((657-390+92)/657))))
Write-Output 'P1 audit: ID | revenue | delta vs annualized Q4 | operating margin | capex | D&A'
foreach($id in 'O1','O2','O3','O4'){$x=$corrected[$id].Rows[0];Write-Output ('{0}|{1:N1}|{2:N2}%|{3:N2}%|{4:N1}|{5:N1}' -f $id,$x.Revenue,(P($x.Revenue/($q4Revenue*4)-1)),(P $x.Margin),$x.Capex,$x.DA)}
Write-Output 'Alternative diluted-share effects (latest diluted weighted-average count instead of target-award count):'
foreach($id in 'O1','O2','O3','O4','O5'){$alt=($corrected[$id].Unfloored/$alternativeShares);if($corrected[$id].Unfloored-lt0){$alt=0};Write-Output ('{0}|target-count {1:N2}|alternative {2:N2}|effect {3:N2}' -f $id,$corrected[$id].PerShare,$alt,($alt-$corrected[$id].PerShare))}
[decimal]$altWeighted=0;foreach($id in 'O1','O2','O3','O4','O5'){$alt=if($corrected[$id].Unfloored-gt0){$corrected[$id].Unfloored/$alternativeShares}else{0};$altWeighted+=$prob[$id]*$alt};Write-Output ('Weighted alternative share-count effect {0:N2}' -f ($altWeighted-(Weighted $corrected)))
