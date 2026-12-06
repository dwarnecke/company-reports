$ErrorActionPreference = 'Stop'

# Intel refute-stage independent recomputation. USD millions except per-share data.
# Inputs are copied from the stated research/model drivers, not from model output.
function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$x) { @($x.Split(',') | ForEach-Object { D $_.Trim() }) }
function R2([decimal]$x) { [decimal]::Round($x, 2) }

if (((D '9') * (D '7')) -ne (D '63')) { throw 'Decimal arithmetic smoke test failed' }

# Baseline inputs: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = A '52853,46218,39179'
    NICommon = A '-267,-11441,324'
    DA = A '11706,9592,8679'
    Capex = A '17672,11834,13651'
    WCInvestment = A '-498,1117,-413'
    OtherReinvestment = A '0,596,0'
    TermDebtNetBorrowing = A '-3750,4000,-3750'
    FinanceLeaseRepayment = A '105,951,103'
}
function TTM([decimal[]]$v) { $v[0] + $v[1] - $v[2] }
$ttm = [ordered]@{}
foreach ($k in $baseline.Keys) { $ttm[$k] = TTM $baseline[$k] }
$reportedMechanicalOCF = $ttm.NICommon + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttm.OtherReinvestment + $ttm.TermDebtNetBorrowing
$correctedCashCapitalReinvestment = $ttm.Capex + $ttm.FinanceLeaseRepayment
$correctedMechanicalOCF = $ttm.NICommon + $ttm.DA - $correctedCashCapitalReinvestment - $ttm.WCInvestment - $ttm.OtherReinvestment + $ttm.TermDebtNetBorrowing

# Common valuation inputs.
$valuationDate = [datetime]'2026-11-11'
$treasury = D '.0498'
$erp = D '.0441'
$r = $treasury + $erp
$oldShares = D '5378'
$correctedShares = D '5440' # Intel Q3 prepared remarks: expected Q4 fully diluted count.
$excessAssets = (D '44005') + (D '8798')
$openingDebt = D '50134'
$openingIntelEquity = D '114914'
$openingNCI = D '16642'
$openingIC = $openingDebt + $openingIntelEquity + $openingNCI - $excessAssets
$L = $openingDebt / $openingIC
$openingPPE = D '105314'
$openingNWC = (D '4093') + (D '13068') - (D '8831') - (D '3905')
$openingOtherCapital = $openingIC - $openingPPE - $openingNWC
$probs = [ordered]@{O1=D '.32';O2=D '.34';O3=D '.15';O4=D '.16';O5=D '.03'}

# Latest-quarter annualized checks, derived as Q3 YTD less Q2 YTD where needed.
$q3AnnualRevenue = (D '16513') * (D '4')
$q3AnnualDA = (((D '8933') - (D '5891')) + ((D '659') - (D '469'))) * (D '4')
$q3AnnualCapex = (((D '10216') - (D '6192')) + ((D '1618') - (D '1423'))) * (D '4')
$q3AnnualFinanceLeasePayments = ((D '951') - (D '832')) * (D '4')
$remainingQ4GuideRevenue = (D '15500') * (D '46') / (D '91')

function Cfg {
    param([string]$ID,[string]$Name,[decimal]$G,[decimal[]]$Start,[decimal[][]]$Growth,
          [decimal[]]$GM,[decimal[]]$OM,[decimal[]]$DA,[decimal[]]$Capex,[decimal[]]$WC,
          [decimal[]]$Tax,[decimal[]]$NCI,[decimal[]]$Interest,[decimal[]]$FoundryRevenue,
          [decimal[]]$FoundryOM,[decimal[]]$ProductOM,[decimal[]]$Designs,[decimal[]]$Designs14A,
          [decimal[]]$Separation,[decimal[]]$Restructuring,[int]$EventPeriod)
    [pscustomobject]@{ID=$ID;Name=$Name;G=$G;Start=$Start;Growth=$Growth;GM=$GM;OM=$OM;DA=$DA;Capex=$Capex;WC=$WC;Tax=$Tax;NCI=$NCI;Interest=$Interest;FoundryRevenue=$FoundryRevenue;FoundryOM=$FoundryOM;ProductOM=$ProductOM;Designs=$Designs;Designs14A=$Designs14A;Separation=$Separation;Restructuring=$Restructuring;EventPeriod=$EventPeriod}
}

$cfgs = @(
    Cfg 'O1' 'Foundry platform' (D '.03') (A '31000,27500,800,2000') @(
        (A '0,.02,.03,.04,.04,.04,.035,.03,.025,.025'),(A '0,.15,.12,.10,.09,.08,.07,.06,.05,.04'),(A '0,1.5,1,.75,.57142857142857142857,.36363636363636363636,.26666666666666666667,.21052631578947368421,.17391304347826086957,.11111111111111111111'),(A '0,.04,.04,.04,.04,.04,.035,.03,.03,.025')) `
        (A '.375,.40,.43,.46,.49,.51,.53,.54,.55,.55') (A '.04,.06,.09,.12,.15,.17,.19,.20,.205,.21') `
        (A '.22022838499184339315,.22,.215,.20,.18,.16,.145,.13,.12,.11') (A '.39967373572593800979,.38618640920906052729,.33714623245828152520,.28020394461367002964,.23068179983212955881,.19012430326947758444,.165,.16,.16,.159') `
        (A '.015,.014,.012,.011,.01,.009,.008,.008,.008,.008') (A '.31,.10,.14,.16,.18,.19,.19,.19,.19,.19') (A '1100,1100,1200,1300,1400,1500,1600,1700,1800,1900') (A '.048,.048,.048,.048,.048,.048,.048,.048,.048,.048') `
        (A '25000,28000,31000,35000,39000,43000,47000,51000,55000,58000') (A '-.25,-.18,-.12,-.06,-.02,.01,.04,.07,.09,.10') (A '.32,.33,.34,.35,.35,.35,.35,.35,.35,.35') `
        (A '0,0,1,2,2,2,2,3,3,3') (A '0,0,0,1,1,1,1,2,2,2') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') 0

    Cfg 'O2' 'Product-led IDM' (D '.02') (A '31000,27500,800,2000') @(
        (A '0,-.02,.02,.03,.03,.025,.025,.02,.02,.02'),(A '0,.08,.07,.06,.05,.05,.04,.04,.03,.03'),(A '0,.25,.20,.16666666666666666667,.07142857142857142857,0,0,0,0,0'),(A '0,.02,.02,.02,.02,.02,.02,.02,.02,.02')) `
        (A '.375,.40,.43,.45,.47,.48,.49,.495,.50,.50') (A '.04,.07,.10,.12,.14,.15,.16,.165,.17,.17') `
        (A '.22022838499184339315,.22,.21,.20,.19,.18,.17,.16,.15,.14') (A '.34257748776508972268,.30,.22,.13,.13,.14,.145,.15,.16,.17') `
        (A '.015,.012,.01,.008,.006,.005,.004,.004,.004,.004') (A '.31,.10,.15,.17,.18,.19,.19,.19,.19,.19') (A '1100,1100,900,800,700,600,500,450,425,400') (A '.048,.048,.048,.048,.048,.048,.048,.048,.048,.048') `
        (A '25000,26000,26000,25000,24000,23000,22000,21000,20000,19000') (A '-.25,-.20,-.15,-.10,-.08,-.06,-.05,-.04,-.03,-.02') (A '.32,.33,.34,.34,.34,.34,.33,.33,.32,.32') `
        (A '0,0,0,1,1,1,1,1,1,1') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') 0

    Cfg 'O3' 'Strategic separation' (D '.025') (A '31000,27500,800,2000') @(
        (A '0,-.02,.03,.035,.035,.03,.03,.025,.025,.02'),(A '0,.08,.08,.07,.06,.055,.05,.045,.04,.035'),(A '0,-.25,-1,0,0,0,0,0,0,0'),(A '0,0,.02,.02,.02,.02,.02,.02,.02,.02')) `
        (A '.375,.40,.44,.48,.51,.53,.54,.55,.55,.55') (A '.04,.06,.11,.15,.18,.20,.21,.22,.22,.22') `
        (A '.22022838499184339315,.21,.14,.10,.08,.07,.065,.06,.06,.06') (A '.32626427406199021207,.25,.14,.10,.09,.09,.095,.10,.11,.11') `
        (A '.015,.012,.009,.007,.006,.005,.005,.005,.005,.005') (A '.31,.10,.15,.17,.18,.19,.19,.19,.19,.19') (A '1100,800,300,250,225,200,200,200,200,200') (A '.048,.048,.048,.048,.048,.048,.048,.048,.048,.048') `
        (A '25000,24000,0,0,0,0,0,0,0,0') (A '-.25,-.20,0,0,0,0,0,0,0,0') (A '.32,.33,.34,.35,.35,.35,.35,.35,.35,.35') `
        (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '0,1,1,1,1,1,1,1,1,1') (A '0,0,0,0,0,0,0,0,0,0') 0

    Cfg 'O4' 'Integrated erosion' (D '0') (A '29000,26000,500,2000') @(
        (A '0,-.08,-.05,-.04,-.03,-.02,-.01,0,0,0'),(A '0,0,-.02,-.03,-.03,-.02,-.01,0,0,0'),(A '0,-.20,-.25,-.33333333333333333333,0,0,0,0,0,0'),(A '0,-.05,-.05,-.04,-.04,-.03,-.03,-.02,-.02,-.02')) `
        (A '.35,.33,.32,.31,.31,.31,.31,.31,.31,.31') (A '0,-.02,-.03,-.025,-.015,0,.015,.03,.045,.06') `
        (A '.23478260869565217391,.23,.22,.21,.20,.19,.18,.17,.16,.15') (A '.30434782608695652174,.26,.21,.18,.17,.16,.15,.14,.145,.15') `
        (A '.01,.006,.003,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '1100,900,800,700,650,600,550,525,500,500') (A '.05,.052,.054,.056,.058,.06,.06,.06,.06,.06') `
        (A '24000,23000,22000,21000,20000,19000,18000,17000,16000,15000') (A '-.30,-.32,-.34,-.35,-.35,-.34,-.33,-.32,-.31,-.30') (A '.30,.28,.25,.22,.20,.18,.16,.14,.12,.10') `
        (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') 0

    Cfg 'O5' 'Financial restructuring' (D '0') (A '28000,24500,500,2000') @(
        (A '0,-.10,-.15,-1,0,0,0,0,0,0'),(A '0,-.10,-.15,-1,0,0,0,0,0,0'),(A '0,-.20,-.50,-1,0,0,0,0,0,0'),(A '0,-.10,-.15,-1,0,0,0,0,0,0')) `
        (A '.32,.28,.24,0,0,0,0,0,0,0') (A '-.04,-.10,-.18,0,0,0,0,0,0,0') `
        (A '.23,.22,.20,0,0,0,0,0,0,0') (A '.32,.25,.18,0,0,0,0,0,0,0') `
        (A '.015,.01,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '1000,800,500,0,0,0,0,0,0,0') (A '.055,.062,.062,0,0,0,0,0,0,0') `
        (A '23000,20000,16000,0,0,0,0,0,0,0') (A '-.35,-.45,-.60,0,0,0,0,0,0,0') (A '.25,.18,.08,0,0,0,0,0,0,0') `
        (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,0,0,0,0,0,0,0') (A '0,0,0,1,1,1,1,1,1,1') 4
)

function DF([decimal]$rate,[int]$t) { $f=D '1'; for($j=1;$j -le $t;$j++){$f*=((D '1')+$rate)}; $f }

function BuildAudit([pscustomobject]$c,[bool]$preFade=$false,[bool]$zeroBorrowing=$false) {
    $seg=@($c.Start[0],$c.Start[1],$c.Start[2],$c.Start[3]); $debt=$openingDebt; $ppe=$openingPPE; $nwc=$openingNWC; $otherCap=$openingOtherCapital
    $rows=@(); $cumInv=D '0'; $cumOCF=D '0'; $cumBorrow=D '0'; $profitCount=0; $marginCount=0; $prevExt=$false; $maxBalanceError=D '0'
    for($i=0;$i -lt 10;$i++){
        $p=$i+1
        if($i -gt 0){for($s=0;$s -lt 4;$s++){$seg[$s]=$seg[$s]*((D '1')+$c.Growth[$s][$i])}}
        $event=($c.EventPeriod -gt 0 -and $p -ge $c.EventPeriod)
        $revenue=$seg[0]+$seg[1]+$seg[2]+$seg[3]
        $ri=if($preFade -and $p -ge 6){4}else{$i}
        if($event){$revenue=D '0';for($s=0;$s -lt 4;$s++){$seg[$s]=D '0'}}
        $om=if($event){D '0'}else{$c.OM[$ri]};$daPct=if($event){D '0'}else{$c.DA[$ri]};$capexPct=if($event){D '0'}else{$c.Capex[$ri]};$wcPct=if($event){D '0'}else{$c.WC[$ri]};$taxRate=if($event){D '0'}else{$c.Tax[$ri]}
        $oi=$revenue*$om;$interest=if($event){D '0'}else{$debt*$c.Interest[$i]};$pretax=$oi-$interest;$tax=if($pretax -gt 0){$pretax*$taxRate}else{D '0'};$nci=if($event){D '0'}else{$c.NCI[$i]};$ni=$pretax-$tax-$nci
        $da=$revenue*$daPct;$capex=$revenue*$capexPct;$wc=$revenue*$wcPct;$netInv=$capex-$da+$wc;$cumInv+=$netInv
        $fs=$L;if($c.ID -eq 'O5' -and $p -eq 2){$fs=$L/(D '2')};if($c.ID -eq 'O5' -and $p -ge 3){$fs=D '0'}
        $borrow=if($event -or $zeroBorrowing){D '0'}else{$fs*$netInv};$ocf=if($event){D '0'}else{$ni+$da-$capex-$wc+$borrow};$ocfMargin=if($revenue -ne 0){$ocf/$revenue}else{D '0'}
        $debt+=$borrow;$ppe+=$capex-$da;$nwc+=$wc;$ic=$ppe+$nwc+$otherCap
        $err=$ic-($openingIC+$cumInv);if($err -lt 0){$err=-$err};if($err -gt $maxBalanceError){$maxBalanceError=$err}
        $fRev=$c.FoundryRevenue[$i];$fOI=$fRev*$c.FoundryOM[$i];$extShare=if($fRev -gt 0){$seg[2]/$fRev}else{D '0'};$extPass=($extShare -ge (D '.20'));$twoYear=($extPass -and $prevExt);$prevExt=$extPass
        $o1=($c.Designs[$i] -ge 2 -and $c.Designs14A[$i] -ge 1 -and $twoYear -and $fOI -ge 0 -and $fRev -gt 0)
        $productOI=($seg[0]+$seg[1])*$c.ProductOM[$i]
        if($p -ge 4){$cumOCF+=$ocf;$cumBorrow+=$borrow};if($p -ge 6){if($productOI -gt 0){$profitCount++};if($ocfMargin -ge (D '.03')){$marginCount++}}
        $o2=($p -eq 10 -and $c.Separation[$i] -eq 0 -and -not $o1 -and $profitCount -ge 3 -and $cumOCF -gt 0 -and $marginCount -ge 3 -and $cumBorrow -le 0)
        $rows += [pscustomobject]@{P=$p;End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd');Revenue=$revenue;GM=$c.GM[$ri];OM=$om;OI=$oi;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Borrow=$borrow;OCF=$ocf;Debt=$debt;IC=$ic;O1=$o1;O2=$o2;Sep=$c.Separation[$i];Rest=$c.Restructuring[$i];CumOCF=$cumOCF;CumBorrow=$cumBorrow;MarginCount=$marginCount;ProfitCount=$profitCount}
    }
    $terminal=$null
    if($c.EventPeriod -eq 0){
        $x=$rows[9];$ri=if($preFade){4}else{9};$rev=$x.Revenue*((D '1')+$c.G);$oi=$rev*$c.OM[$ri];$interest=$x.Debt*$c.Interest[9];$pretax=$oi-$interest;$tax=if($pretax -gt 0){$pretax*$c.Tax[$ri]}else{D '0'};$ni=$pretax-$tax-$c.NCI[9]*((D '1')+$c.G);$da=$rev*$c.DA[$ri];$capex=$rev*$c.Capex[$ri];$wc=$rev*$c.WC[$ri];$netInv=$capex-$da+$wc;$borrow=if($zeroBorrowing){D '0'}else{$L*$netInv};$ocf=$ni+$da-$capex-$wc+$borrow;$nopat=$oi*((D '1')-$c.Tax[$ri]);$reRate=if($nopat -ne 0){$netInv/$nopat}else{D '0'};$implied=if($reRate -ne 0){$c.G/$reRate}else{D '0'};$p10Nopat=$x.OI*((D '1')-$c.Tax[9]);$bsReturn=if($netInv -ne 0){($nopat-$p10Nopat)/$netInv}else{D '0'}
        $terminal=[pscustomobject]@{Revenue=$rev;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Borrow=$borrow;OCF=$ocf;NOPAT=$nopat;ReinvestmentRate=$reRate;ImpliedRONC=$implied;BSRONC=$bsReturn}
    }
    [pscustomobject]@{Rows=$rows;Terminal=$terminal;MaxBalanceError=$maxBalanceError}
}

function ValueAudit([pscustomobject]$m,[pscustomobject]$c,[decimal]$shares){
    $pv=D '0';foreach($x in $m.Rows){$pv+=$x.OCF/(DF $r $x.P)};$pvTV=D '0';if($null -ne $m.Terminal){$pvTV=($m.Terminal.OCF/($r-$c.G))/(DF $r 10)};$equity=$pv+$pvTV+$excessAssets;if($equity -lt 0){$equity=D '0'}
    [pscustomobject]@{PVOCF=$pv;PVTV=$pvTV;Equity=$equity;PerShare=$equity/$shares}
}

Write-Output 'BASELINE RECOMPUTATION'
Write-Output ("TTM revenue {0}; NI common {1}; D&A {2}; capex {3}; WC {4}; other reinvestment {5}; term-debt net borrowing {6}; finance-lease repayments {7}" -f $ttm.Revenue,$ttm.NICommon,$ttm.DA,$ttm.Capex,$ttm.WCInvestment,$ttm.OtherReinvestment,$ttm.TermDebtNetBorrowing,$ttm.FinanceLeaseRepayment)
Write-Output ("Original mechanical owner cash {0}; corrected cash capital reinvestment {1}; corrected mechanical owner cash {2}" -f $reportedMechanicalOCF,$correctedCashCapitalReinvestment,$correctedMechanicalOCF)
Write-Output ("r={0}; probability total={1}; L={2}; old shares={3}; corrected shares={4}" -f $r,(($probs.Values|Measure-Object -Sum).Sum),$L,$oldShares,$correctedShares)
Write-Output ("Q3 annualized revenue {0}; D&A {1}; PP&E cash capex {2}; finance-lease payments {3}; remaining Q4 guide revenue {4}" -f $q3AnnualRevenue,$q3AnnualDA,$q3AnnualCapex,$q3AnnualFinanceLeasePayments,(R2 $remainingQ4GuideRevenue))

$audit=[ordered]@{};$weightedOld=D '0';$weightedCorrected=D '0'
Write-Output 'INDEPENDENT OUTCOME RECOMPUTATION'
Write-Output 'ID | PV OCF | PV terminal | equity | old/share | corrected/share | share effect | max BS error | O1@P10 | O2@P10 | Sep@P10 | Rest@P10 | zero-borrow/share | P5-ratios/share | RONC implied/BS'
foreach($c in $cfgs){
    $m=BuildAudit $c $false;$v=ValueAudit $m $c $oldShares;$vc=ValueAudit $m $c $correctedShares;$pf=BuildAudit $c $true;$pfv=ValueAudit $pf $c $correctedShares;$zb=BuildAudit $c $false $true;$zbv=ValueAudit $zb $c $correctedShares;$weightedOld+=$probs[$c.ID]*$v.PerShare;$weightedCorrected+=$probs[$c.ID]*$vc.PerShare;$audit[$c.ID]=[pscustomobject]@{Model=$m;Old=$v;Corrected=$vc;PreFade=$pfv;ZeroBorrow=$zbv}
    $last=$m.Rows[9];$ronc=if($null -eq $m.Terminal){'n.m.'}else{"{0}/{1}" -f (R2 ($m.Terminal.ImpliedRONC*100)),(R2 ($m.Terminal.BSRONC*100))}
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14}" -f $c.ID,(R2 $v.PVOCF),(R2 $v.PVTV),(R2 $v.Equity),(R2 $v.PerShare),(R2 $vc.PerShare),(R2 ($vc.PerShare-$v.PerShare)),(R2 $m.MaxBalanceError),[int]$last.O1,[int]$last.O2,[int]$last.Sep,[int]$last.Rest,(R2 $zbv.PerShare),(R2 $pfv.PerShare),$ronc)
}
Write-Output ("Weighted old/share {0}; corrected/share {1}; effect {2}" -f (R2 $weightedOld),(R2 $weightedCorrected),(R2 ($weightedCorrected-$weightedOld)))
Write-Output 'CORRECT PERIOD ENDS'
1..10 | ForEach-Object { Write-Output ("P{0} {1}" -f $_,$valuationDate.AddYears($_).ToString('yyyy-MM-dd')) }
