# Sandisk (SNDK) stage 04 independent recomputation and corrections
# All monetary amounts are USD millions except per-share values.
# Inputs are copied from the reported filings and the driver register, not from
# the stage-03 calculated schedules. Periods end each November 10, P1-P10.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function A([string[]]$Values) {
    $r = @(); foreach ($v in $Values) { $r += (Dec $v) }; return ,$r
}
function P([string[]]$Values) {
    $r = @(); foreach ($v in $Values) { $r += (Dec $v) / (Dec '100') }; return ,$r
}
function F([decimal]$Value, [int]$Digits = 2) {
    return $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}

# Required decimal-arithmetic check.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

# Filing baseline: FY2026 + Q1 FY2027 - Q1 FY2026.
$baseline = [ordered]@{
    Revenue = A @('20248','11031','2308')
    NetIncome = A @('11433','8101','112')
    DA = A @('149','43','36')
    Capex = A @('177','54','50')
    WorkingCapitalInvestment = A @('-212','1347','-250')
    SBC = A @('232','91','53')
}
$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
}
$fvOther = (Dec '275') + (Dec '148') - (Dec '-10')
$netBorrowing = (Dec '-1900') + (Dec '0') - (Dec '-500')
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex -
    $ttm.WorkingCapitalInvestment - $fvOther + $netBorrowing

# Rate, shares, assets and opening operating balance sheet.
$treasury = Dec '0.0498'
$erp = Dec '0.0441'
$r = $treasury + $erp
$g = Dec '0.03'
$shares = Dec '150.289365'
$excessAssets = Dec '5995'
$operatingCash = Dec '1500'
$openingNwc = Dec '4537'
$openingCapital = Dec '2902'
$goodwill = Dec '4995'
$debt = Dec '0'
$openingInvestedCapital = $operatingCash + $openingNwc + $openingCapital + $goodwill
$L = $debt / $openingInvestedCapital

# Five filed fiscal years of gross margin. The exact five-year median is FY2025.
$histRevenue = A @('9754','6086','6663','7355','20248')
$histGrossProfit = A @('3244','430','1072','2212','14472')
$histGrossMargin = @()
foreach ($i in 0..4) { $histGrossMargin += $histGrossProfit[$i] / $histRevenue[$i] }
$terminalGross = $histGrossMargin[3] # 2,212 / 7,355 = exact median after sorting

# Driver inputs. The five P1 quarter amounts are Q2 FY27 through Q2 FY28; P1
# takes 52/91, 1, 1, 1 and 40/91 respectively. Growth is by end market.
$cfg = [ordered]@{}
$cfg.O1 = [ordered]@{
    Name='Formal Restructuring'; Probability=Dec '0.01'; Q=A @('12400','11800','11600','11800','12000'); Mix=P @('43','53','4')
    DG=P @('0','5','-25','-100','0','0','0','0','0','0'); EG=P @('0','3','-25','-100','0','0','0','0','0','0'); CG=P @('0','0','-25','-100','0','0','0','0','0','0')
    Gross=P @('75','40','5','0','0','0','0','0','0','0'); Opex=P @('9','15','25','0','0','0','0','0','0','0'); Tax=P @('14.3','15','0','0','0','0','0','0','0','0')
    DA=P @('0.5','0.7','1','0','0','0','0','0','0','0'); Capex=P @('0.8','1','1','0','0','0','0','0','0','0'); Other=P @('2','3','5','0','0','0','0','0','0','0'); Nwc=P @('12','12','12','0','0','0','0','0','0','0'); Terminal=$false
}
$cfg.O2 = [ordered]@{
    Name='Supply Fracture'; Probability=Dec '0.04'; Q=A @('12400','12600','13000','13500','14000'); Mix=P @('46','50','4')
    DG=P @('0','18','16','14','10','8','7','6','-40','1'); EG=P @('0','10','9','8','7','6','5','4','-40','1'); CG=P @('0','2','2','2','2','2','2','2','-40','1')
    Gross=P @('84','82','80','78','75','70','64','58','5','10'); Opex=P @('6','6','6.5','7','7.5','8','8.5','9','15','14'); Tax=P @('14.3','15','16','17','18','19','20','20','0','0')
    DA=P @('0.5','0.6','0.7','0.8','0.9','1','1','1','1.5','2'); Capex=P @('0.8','1','1.2','1.4','1.5','1.7','1.8','1.9','8','5'); Other=P @('1.5','2','2.5','3','3','3','3','3','10','5'); Nwc=P @('10','10','10','10','10','10','10','10','15','15'); Terminal=$true
}
$cfg.O3 = [ordered]@{
    Name='HBF Platform'; Probability=Dec '0.14'; Q=A @('12400','12600','13000','13500','14000'); Mix=P @('46','50','4')
    DG=P @('0','20','28','28','28','26','18','14','10','4'); EG=P @('0','10','10','9','8','7','6','5','4','3'); CG=P @('0','2','2','2','2','2','2','2','2','2')
    Gross=P @('84','82','81','80','78','74','68','60','54','49'); Opex=P @('6','6.5','7','7.5','8','8.5','9','9.5','10','11'); Tax=P @('14.3','15','16','17','18','19','20','20','20','20')
    DA=P @('0.5','0.6','0.8','1','1.2','1.4','1.5','1.5','1.4','1.2'); Capex=P @('1','1.3','2','2.5','3','3.2','3','2.8','2.5','2.2'); Other=P @('2','3','5','7','8','8','7','6','5','0'); Nwc=P @('10','10','11','11','11','11','11','10.5','10','10'); Terminal=$true
}
$cfg.O4 = [ordered]@{
    Name='Competitive Displacement'; Probability=Dec '0.09'; Q=A @('12400','12200','12300','12700','13000'); Mix=P @('44','52','4')
    DG=P @('0','8','-3','-12','-12','-10','-7','-4','0','2'); EG=P @('0','3','-5','-10','-10','-7','-5','-2','1','2'); CG=P @('0','0','-3','-5','-5','-3','0','1','2','2')
    Gross=P @('80','70','55','40','30','25','24','25','28','31'); Opex=P @('8','9','10','12','14','15','15','14','13','13'); Tax=P @('14.3','15','16','17','18','19','20','20','20','20')
    DA=P @('0.5','0.7','0.9','1.1','1.2','1.2','1.1','1','1','1'); Capex=P @('1','1.2','1.5','2','2','1.8','1.5','1.3','1.2','1.2'); Other=P @('2','3','3','3','2.5','2','1.8','1.5','1.5','0'); Nwc=P @('11','11','12','12','12','12','12','12','12','12'); Terminal=$true
}
$cfg.O5 = [ordered]@{
    Name='Contract Reset'; Probability=Dec '0.22'; Q=A @('12400','12400','12600','13200','13500'); Mix=P @('45','51','4')
    DG=P @('0','14','6','-20','22','-14','18','-10','12','4'); EG=P @('0','10','3','-15','18','-10','12','-6','8','4'); CG=P @('0','2','0','-10','10','-5','5','-2','3','2')
    Gross=P @('82','72','50','18','45','25','40','28','38','36'); Opex=P @('7','8','9','11','10','12','11','12','11','12'); Tax=P @('14.3','15','16','17','18','19','20','20','20','20')
    DA=P @('0.5','0.7','0.9','1','1','1','1','1','1','1'); Capex=P @('1','1.2','1.5','1.2','2.5','1.2','2','1.2','1.8','1.5'); Other=P @('2','2.5','3','1.5','4','1.5','3','1.5','2.5','0'); Nwc=P @('11','11','11','12','11','12','11','12','11','11'); Terminal=$true
}
$cfg.O6 = [ordered]@{
    Name='Contracted Incumbent'; Probability=Dec '0.50'; Q=A @('12400','12600','13000','13500','14000'); Mix=P @('46','50','4')
    DG=P @('0','18','16','14','10','8','7','6','5','4'); EG=P @('0','10','9','8','7','6','5','4','3','3'); CG=P @('0','2','2','2','2','2','2','2','2','2')
    Gross=P @('84','82','80','78','75','70','64','58','52','47'); Opex=P @('6','6','6.5','7','7.5','8','8.5','9','9.5','10'); Tax=P @('14.3','15','16','17','18','19','20','20','20','20')
    DA=P @('0.5','0.6','0.7','0.8','0.9','1','1','1','1','1'); Capex=P @('0.8','1','1.2','1.4','1.5','1.7','1.8','1.9','2','2'); Other=P @('1.5','2','2.5','3','3','3','3','3','3','0'); Nwc=P @('10','10','10','10','10','10','10','10','10','10'); Terminal=$true
}

function Copy-Array([decimal[]]$InputArray) {
    $x=@(); foreach($v in $InputArray){$x += $v}; return ,$x
}

function Build-Revenue($c) {
    $p1 = $c.Q[0]*(Dec '52')/(Dec '91') + $c.Q[1] + $c.Q[2] + $c.Q[3] + $c.Q[4]*(Dec '40')/(Dec '91')
    $dc=@($p1*$c.Mix[0]); $edge=@($p1*$c.Mix[1]); $consumer=@($p1*$c.Mix[2]); $total=@($p1)
    foreach($i in 1..9){
        if($c.Name -eq 'Formal Restructuring' -and $i -ge 3){
            $dc += [decimal]0; $edge += [decimal]0; $consumer += [decimal]0; $total += [decimal]0
        } else {
            $dc += $dc[-1]*([decimal]1+$c.DG[$i]); $edge += $edge[-1]*([decimal]1+$c.EG[$i]); $consumer += $consumer[-1]*([decimal]1+$c.CG[$i]); $total += $dc[-1]+$edge[-1]+$consumer[-1]
        }
    }
    return ,$total
}

function Corrected-Gross([string]$Id, [decimal[]]$Original) {
    $x = Copy-Array $Original
    if($Id -eq 'O2'){
        # The path remains supplied through P8, but the currently executed NBM
        # barrier expires earlier; fade P6-P8 to the cycle reference before the
        # separate P9 supply-fracture mechanism takes over.
        $start=$x[4]
        foreach($i in 5..7){ $x[$i] = $start + ($terminalGross-$start)*(Dec (($i-4).ToString()))/(Dec '3') }
    } elseif($Id -eq 'O3' -or $Id -eq 'O6'){
        $start=$x[4]
        foreach($i in 5..9){ $x[$i] = $start + ($terminalGross-$start)*(Dec (($i-4).ToString()))/(Dec '5') }
    } elseif($Id -eq 'O4' -or $Id -eq 'O5') {
        $x[9]=$terminalGross
    }
    return ,$x
}

function Build-Model([string]$Id, [bool]$CorrectTiming, [bool]$CorrectMoat) {
    $c=$cfg[$Id]; $revenue=Build-Revenue $c
    $gross = if($CorrectMoat){Corrected-Gross $Id $c.Gross}else{Copy-Array $c.Gross}
    $rows=@(); $priorNwc=$openingNwc; $priorCapital=$openingCapital

    # Estimate the valuation-date operating balances by straight-line accrual
    # over the 404 days from Oct. 3, 2026 to Nov. 10, 2027. This removes the 39
    # days before valuation that the original Oct. 2 opening balance embedded.
    if($CorrectTiming){
        $targetNwc=$revenue[0]*$c.Nwc[0]
        $priorNwc=$openingNwc+($targetNwc-$openingNwc)*(Dec '39')/(Dec '404')
        $futureCapitalFlow=$revenue[0]*($c.Capex[0]+$c.Other[0]-$c.DA[0])
        $priorCapital=$openingCapital+$futureCapitalFlow*(Dec '39')/(Dec '365')
    }

    foreach($i in 0..9){
        if($Id -eq 'O1' -and $i -ge 3){
            $rows += [pscustomobject]@{P=$i+1;Revenue=[decimal]0;Gross=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;OCF=[decimal]0;NWC=[decimal]0;Capital=[decimal]0;IC=[decimal]0}
            continue
        }
        $rev=$revenue[$i]; $ebit=$rev*($gross[$i]-$c.Opex[$i]); $tax=if($ebit -gt 0){$ebit*$c.Tax[$i]}else{[decimal]0}; $ni=$ebit-$tax
        $da=$rev*$c.DA[$i]; $capex=$rev*$c.Capex[$i]; $nwc=$rev*$c.Nwc[$i]; $wc=$nwc-$priorNwc; $other=$rev*$c.Other[$i]
        if($i -eq 9 -and $c.Terminal -and $ni -gt 0){
            $required=$ni*$g/$r; $other=$required-($capex-$da+$wc); if($other -lt 0){$other=[decimal]0}
        }
        $ocf=$ni+$da-$capex-$wc-$other
        $capital=$priorCapital+$capex+$other-$da
        $ic=$operatingCash+$nwc+$capital+$goodwill
        $rows += [pscustomobject]@{P=$i+1;Revenue=$rev;Gross=$gross[$i];NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;OCF=$ocf;NWC=$nwc;Capital=$capital;IC=$ic}
        $priorNwc=$nwc; $priorCapital=$capital
    }
    $terminalValue=[decimal]0; $terminalOcf=[decimal]0
    if($c.Terminal){
        $p10=$rows[9]; $rev11=$p10.Revenue*([decimal]1+$g); $ebit11=$rev11*($gross[9]-$c.Opex[9]); $tax11=if($ebit11 -gt 0){$ebit11*$c.Tax[9]}else{[decimal]0}; $ni11=$ebit11-$tax11
        $da11=$rev11*$c.DA[9]; $capex11=$rev11*$c.Capex[9]; $nwc11=$rev11*$c.Nwc[9]; $wc11=$nwc11-$p10.NWC
        if($ni11 -gt 0){$required11=$ni11*$g/$r; $other11=$required11-($capex11-$da11+$wc11); if($other11 -lt 0){$other11=[decimal]0}}else{$other11=$rev11*$c.Other[9]}
        $terminalOcf=$ni11+$da11-$capex11-$wc11-$other11
        $terminalValue=$terminalOcf/($r-$g)
    }
    $pvExplicit=[decimal]0; $df=[decimal]1
    foreach($i in 0..9){$df=$df*([decimal]1+$r); $pvExplicit += $rows[$i].OCF/$df}
    $pvTerminal=if($c.Terminal){$terminalValue/$df}else{[decimal]0}
    $equity=$pvExplicit+$pvTerminal+$excessAssets; if($equity -lt 0){$equity=[decimal]0}
    return [pscustomobject]@{ID=$Id;Name=$c.Name;Probability=$c.Probability;Rows=$rows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;PerShare=$equity/$shares;TerminalOCF=$terminalOcf;TerminalValue=$terminalValue}
}

function Build-FullPreFadeSensitivity([string]$Id) {
    $c=$cfg[$Id]; if(-not $c.Terminal){return $null}
    $pf=if($Id -eq 'O2'){7}else{4} # zero-based: P8 for O2, P5 otherwise
    $revenue=Build-Revenue $c; $priorNwc=$openingNwc; $rows=@()
    foreach($i in 0..9){
        $j=if($i -gt $pf){$pf}else{$i}; $rev=$revenue[$i]
        $ebit=$rev*($c.Gross[$j]-$c.Opex[$j]); $tax=if($ebit -gt 0){$ebit*$c.Tax[$j]}else{[decimal]0}; $ni=$ebit-$tax
        $da=$rev*$c.DA[$j]; $capex=$rev*$c.Capex[$j]; $nwc=$rev*$c.Nwc[$j]; $wc=$nwc-$priorNwc; $other=$rev*$c.Other[$j]
        $ocf=$ni+$da-$capex-$wc-$other; $rows += [pscustomobject]@{Revenue=$rev;NI=$ni;DA=$da;Capex=$capex;NWC=$nwc;WC=$wc;Other=$other;OCF=$ocf}; $priorNwc=$nwc
    }
    $p10=$rows[9]; $rev11=$p10.Revenue*([decimal]1+$g); $ebit11=$rev11*($c.Gross[$pf]-$c.Opex[$pf]); $tax11=if($ebit11 -gt 0){$ebit11*$c.Tax[$pf]}else{[decimal]0}; $ni11=$ebit11-$tax11
    $da11=$rev11*$c.DA[$pf]; $capex11=$rev11*$c.Capex[$pf]; $nwc11=$rev11*$c.Nwc[$pf]; $wc11=$nwc11-$p10.NWC; $other11=$rev11*$c.Other[$pf]
    $ocf11=$ni11+$da11-$capex11-$wc11-$other11; $tv=$ocf11/($r-$g)
    $pv=[decimal]0;$df=[decimal]1;foreach($i in 0..9){$df=$df*([decimal]1+$r);$pv += $rows[$i].OCF/$df};$pv += $tv/$df+$excessAssets;if($pv -lt 0){$pv=[decimal]0}
    return $pv/$shares
}

$original=[ordered]@{}; $timingOnly=[ordered]@{}; $corrected=[ordered]@{}
foreach($id in $cfg.Keys){
    $original[$id]=Build-Model $id $false $false
    $timingOnly[$id]=Build-Model $id $true $false
    $corrected[$id]=Build-Model $id $true $true
}

$weightedOriginal=[decimal]0; $weightedTiming=[decimal]0; $weightedCorrected=[decimal]0; $probabilitySum=[decimal]0
foreach($id in $cfg.Keys){
    $probabilitySum += $cfg[$id].Probability
    $weightedOriginal += $cfg[$id].Probability*$original[$id].PerShare
    $weightedTiming += $cfg[$id].Probability*$timingOnly[$id].PerShare
    $weightedCorrected += $cfg[$id].Probability*$corrected[$id].PerShare
}
if($probabilitySum -ne [decimal]1){throw 'Probability sum failed.'}

Write-Output "DECIMAL_TEST|1+2=$known"
Write-Output ("BASELINE|Line|FY2026|Q1FY27|Q1FY26|TTM")
foreach($line in $baseline.Keys){$v=$baseline[$line]; Write-Output ("BASELINE|{0}|{1}|{2}|{3}|{4}" -f $line,(F $v[0] 0),(F $v[1] 0),(F $v[2] 0),(F $ttm[$line] 0))}
Write-Output ("OWNER_CASH|NI={0}|DA={1}|Capex={2}|WC={3}|Other={4}|Borrow={5}|OCF={6}" -f (F $ttm.NetIncome 0),(F $ttm.DA 0),(F $ttm.Capex 0),(F $ttm.WorkingCapitalInvestment 0),(F $fvOther 0),(F $netBorrowing 0),(F $ttmOwnerCash 0))
Write-Output ("CONSTANTS|Treasury={0}|ERP={1}|r={2}|g={3}|Shares={4}|ExcessAssets={5}|OpeningIC={6}|L={7}|HistoricalMedianGross={8}" -f (F $treasury 4),(F $erp 4),(F $r 4),(F $g 4),(F $shares 6),(F $excessAssets 0),(F $openingInvestedCapital 0),(F $L 4),(F $terminalGross 8))
Write-Output 'VALUES|ID|ModeledRecomputed|TimingOnly|Corrected|TimingEffect|MoatEffect|TotalEffect|PostSplitCorrected'
foreach($id in $cfg.Keys){
    $a=$original[$id].PerShare; $b=$timingOnly[$id].PerShare; $c=$corrected[$id].PerShare
    Write-Output ("VALUES|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $id,(F $a 2),(F $b 2),(F $c 2),(F ($b-$a) 2),(F ($c-$b) 2),(F ($c-$a) 2),(F ($c/(Dec '8')) 2))
}
Write-Output ("WEIGHTED|ModeledRecomputed={0}|TimingOnly={1}|Corrected={2}|TimingEffect={3}|MoatEffect={4}|TotalEffect={5}|PostSplitCorrected={6}|Probability={7}" -f (F $weightedOriginal 2),(F $weightedTiming 2),(F $weightedCorrected 2),(F ($weightedTiming-$weightedOriginal) 2),(F ($weightedCorrected-$weightedTiming) 2),(F ($weightedCorrected-$weightedOriginal) 2),(F ($weightedCorrected/(Dec '8')) 2),(F $probabilitySum 9))
Write-Output 'CORRECTED_TERMINAL|ID|P10Revenue|P10Gross|P10NI|P10OCF|P10OCMargin|TerminalOCF|TerminalValue|P10IC'
foreach($id in @('O2','O3','O4','O5','O6')){$m=$corrected[$id];$z=$m.Rows[9];Write-Output ("CORRECTED_TERMINAL|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $id,(F $z.Revenue 1),(F $z.Gross 6),(F $z.NI 1),(F $z.OCF 1),(F ($z.OCF/$z.Revenue) 6),(F $m.TerminalOCF 1),(F $m.TerminalValue 1),(F $z.IC 1))}
Write-Output 'TIMING|ID|OriginalP1WC|CorrectedP1WC|PredateAmountRemoved|CorrectedP1IC'
foreach($id in $cfg.Keys){$a=$original[$id].Rows[0];$b=$corrected[$id].Rows[0];Write-Output ("TIMING|{0}|{1}|{2}|{3}|{4}" -f $id,(F $a.WC 3),(F $b.WC 3),(F ($a.WC-$b.WC) 3),(F $b.IC 3))}
Write-Output 'PREFADE|ID|PublishedSensitivity|FullExplicitAndTerminalSensitivity'
$publishedPreFade=[ordered]@{O2=Dec '2206.15';O3=Dec '5242.51';O4=Dec '690.98';O5=Dec '1304.54';O6=Dec '3830.25'}
foreach($id in $publishedPreFade.Keys){Write-Output ("PREFADE|{0}|{1}|{2}" -f $id,(F $publishedPreFade[$id] 2),(F (Build-FullPreFadeSensitivity $id) 2))}

# Automated bridge and balance checks on the corrected schedules.
$maxBridgeError=[decimal]0;$maxBalanceError=[decimal]0
foreach($id in $cfg.Keys){foreach($z in $corrected[$id].Rows){
    $bridge=$z.OCF-($z.NI+$z.DA-$z.Capex-$z.WC-$z.Other);if($bridge -lt 0){$bridge=-$bridge};if($bridge -gt $maxBridgeError){$maxBridgeError=$bridge}
    if($z.IC -ne 0){$balance=$z.IC-($operatingCash+$z.NWC+$z.Capital+$goodwill);if($balance -lt 0){$balance=-$balance};if($balance -gt $maxBalanceError){$maxBalanceError=$balance}}
}}
Write-Output ("CHECKS|MaxOwnerCashBridgeError={0}|MaxBalanceAdditionError={1}|TerminalReinvestmentRate={2}|NOPAT_RONIC_GrowthMethod={3}|NOPAT_RONIC_BalanceTiming={4}" -f (F $maxBridgeError 8),(F $maxBalanceError 8),(F ($g/$r) 8),(F $r 8),(F ($r/([decimal]1+$g)) 8))
