$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation of the stated ALB outcome drivers.
# USD millions except shares (millions), lithium volume (kt), and prices ($/kg).

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal test failed.' }

function D([string[]]$x) { $a=@(); foreach($v in $x){$a += [decimal]$v}; return $a }
function SumD($x) { [decimal]$s=0; foreach($v in $x){$s += [decimal]$v}; return $s }
function Assert-Close([decimal]$a,[decimal]$b,[decimal]$tol,[string]$label) {
    if ([math]::Abs([double]($a-$b)) -gt [double]$tol) { throw "$label failed: $a versus $b" }
}

# Re-derived TTM baseline: FY2025 + 9M26 - 9M25.
$ttm = [ordered]@{}
$ttm.Revenue = [decimal]'5142.733' + [decimal]'4725.141' - [decimal]'3714.702'
$ttm.CommonNI = [decimal]'-677.378' + [decimal]'970.747' - [decimal]'-221.512'
$ttm.DandA = [decimal]'658.678' + [decimal]'482.010' - [decimal]'494.968'
$ttm.Capex = [decimal]'589.801' + [decimal]'250.781' - [decimal]'434.416'
$ttm.WCInvestment = [decimal]'-355.085' + [decimal]'135.859' - [decimal]'-46.478'
$ttm.SBC = [decimal]'40.271' + [decimal]'24.220' - [decimal]'28.048'
$ttm.NetBorrowing = [decimal]'-454.665' + [decimal]'-1291.593' - [decimal]'-13.309'
$ttm.OwnerBeforeOtherAndBorrowing = $ttm.CommonNI + $ttm.DandA - $ttm.Capex - $ttm.WCInvestment
$ttm.OwnerAfterBorrowing = $ttm.OwnerBeforeOtherAndBorrowing + $ttm.NetBorrowing

Write-Output 'TTM RECOMPUTATION'
foreach($k in $ttm.Keys){ Write-Output ("{0}={1:N3}" -f $k,$ttm[$k]) }

$valuationDate=[datetime]'2026-11-09'
$shares=[decimal]'137.136849'
$excessAssets=[decimal]'1345.999'
$openingDebt=[decimal]'1881.352'
$openingPPE=[decimal]'8383.981'
$deprRate=[decimal]'0.078'
$interestRates=D @('0.065','0.063','0.062','0.061','0.060','0.060','0.060','0.060','0.060','0.060')

# Correct September working capital. Current deferred revenue of 96.373 is
# already included in accrued expenses and therefore is not subtracted twice.
$correctNWC = [decimal]'606.375' + [decimal]'145.065' + [decimal]'1392.595' - [decimal]'684.046' - [decimal]'330.110' - [decimal]'530.903'
$originalNWC=[decimal]'502.603'
$correctEquity=[decimal]'10541.570'
$originalEquity=[decimal]'10533.854'
$correctPreferredDividend=[decimal]'2.299769' * [decimal]'18.125' * [decimal]2
$originalPreferredDividend=[decimal]'51.000'

# Original stated outcome drivers, independently re-entered.
$S=@()
function Add-Spec($id,$name,$p,$g,$vol,$price,$mix,$specRev,$otherRev,$esM,$specM,$corp,$capex,$nwcR,$otherInv,$tax,$impair,$receipt,$payoff,$restruct){
    $script:S += [pscustomobject]@{ID=$id;Name=$name;Probability=[decimal]$p;G=[decimal]$g;Vol=(D $vol);Price=(D $price);Mix=(D $mix);SpecRev=(D $specRev);OtherRev=(D $otherRev);ESMargin=(D $esM);SpecMargin=(D $specM);Corp=(D $corp);Capex=(D $capex);NWCRatio=(D $nwcR);OtherInv=(D $otherInv);Tax=(D $tax);Impair=(D $impair);Receipt=(D $receipt);Payoff=$payoff;Restructure=$restruct}
}
$zeros=@('0','0','0','0','0','0','0','0','0','0'); $none=@(0,0,0,0,0,0,0,0,0,0)
Add-Spec 'O1' 'Resource expansion' '.29' '.025' `
 @('248','255','265','285','305','320','330','339','347','355') @('16.5','15.5','15.75','16','16.25','16.5','16.7','16.85','17','17.15') @('.9','.9','.9','.9','.9','.9','.9','.9','.9','.9') `
 @('1550','1612','1676','1735','1787','1841','1893','1944','1995','2045') @('50','50','51','52','53','54','55','56','57','58') @('.39','.37','.385','.405','.43','.445','.45','.45','.445','.44') @('.24','.24','.235','.232','.23','.228','.226','.224','.222','.22') @('-40','-40','-40','-41','-41','-42','-42','-43','-43','-44') `
 @('425','500','700','900','800','650','700','775','850','925') @('.085','.088','.09','.092','.092','.09','.089','.088','.087','.086') @('75','75','100','125','100','75','75','75','75','75') @('.18','.18','.18','.19','.19','.20','.20','.20','.20','.20') $zeros $zeros $none 0
Add-Spec 'O2' 'Core harvest' '.43' '.025' `
 @('248','250','252','254','256','258','260','262','264','266') @('15','14.5','14.75','15','15.2','15.4','15.6','15.8','16','16.2') @('.9','.9','.9','.9','.9','.9','.9','.9','.9','.9') `
 @('1530','1576','1623','1668','1713','1756','1798','1841','1883','1925') @('50','50','51','52','53','54','55','56','57','58') @('.36','.335','.345','.355','.362','.368','.372','.374','.372','.37') @('.24','.238','.235','.232','.23','.228','.226','.224','.222','.22') @('-40','-40','-40','-41','-41','-42','-42','-43','-43','-44') `
 @('360','390','450','525','600','650','675','700','725','750') @('.08','.08','.081','.081','.082','.082','.083','.083','.084','.084') @('75','50','50','50','50','50','50','50','50','50') @('.18','.18','.18','.19','.19','.2','.2','.2','.2','.2') $zeros $zeros $none 0
Add-Spec 'O3' 'Conversion retreat' '.18' '.015' `
 @('225','205','200','202','204','206','208','210','212','214') @('14','12.5','13','13.4','13.7','14','14.25','14.5','14.75','15') @('.88','.86','.86','.86','.86','.86','.86','.86','.86','.86') `
 @('1480','1502','1525','1548','1571','1595','1619','1643','1668','1693') @('50','45','45','46','47','48','49','50','51','52') @('.30','.22','.245','.265','.28','.29','.295','.30','.30','.30') @('.225','.22','.22','.22','.218','.216','.214','.212','.21','.208') @('-50','-55','-50','-48','-47','-46','-46','-45','-45','-45') `
 @('300','250','300','400','500','575','625','675','700','700') @('.09','.09','.085','.082','.08','.08','.08','.08','.08','.08') @('750','450','250','125','100','75','50','50','50','50') @('.17','.17','.17','.18','.18','.19','.19','.2','.2','.2') @('0','500','300','0','0','0','0','0','0','0') $zeros $none 0
Add-Spec 'O4' 'Portfolio transaction' '.08' '.02' `
 @('248','250','252','254','256','258','260','262','264','266') @('15','14.75','15','15.2','15.4','15.6','15.8','16','16.2','16.4') @('.9','.9','.9','.9','.9','.9','.9','.9','.9','.9') `
 @('1530','1576','1623','0','0','0','0','0','0','0') @('50','50','20','20','20','21','21','22','22','23') @('.36','.34','.35','.36','.368','.375','.38','.382','.38','.378') @('.24','.238','.235','0','0','0','0','0','0','0') @('-40','-40','-100','-60','-58','-56','-54','-52','-50','-50') `
 @('360','390','470','350','425','500','550','600','650','700') @('.08','.08','.081','.07','.07','.071','.071','.072','.072','.073') @('75','30','175','30','50','50','50','50','50','50') @('.18','.18','.2','.19','.19','.2','.2','.2','.2','.2') $zeros @('0','0','2600','0','0','0','0','0','0','0') @(0,0,1,0,0,0,0,0,0,0) 0
Add-Spec 'O5' 'Financial restructuring' '.02' '0' `
 @('210','175','0','0','0','0','0','0','0','0') @('11','9','0','0','0','0','0','0','0','0') @('.86','.82','0','0','0','0','0','0','0','0') `
 @('1400','1200','0','0','0','0','0','0','0','0') @('40','20','0','0','0','0','0','0','0','0') @('.12','.02','0','0','0','0','0','0','0','0') @('.12','.08','0','0','0','0','0','0','0','0') @('-100','-120','0','0','0','0','0','0','0','0') `
 @('180','100','0','0','0','0','0','0','0','0') @('.143','.167','0','0','0','0','0','0','0','0') @('600','900','0','0','0','0','0','0','0','0') @('0','0','0','0','0','0','0','0','0','0') @('0','1200','0','0','0','0','0','0','0','0') $zeros $none 2

function Run-Model($cfg) {
    [decimal]$r=$cfg.R
    [decimal]$openingIC=$openingDebt + $cfg.Equity - $excessAssets
    [decimal]$L=$openingDebt/$openingIC
    [decimal]$openingOtherIC=$openingIC-$openingPPE-$cfg.NWC
    $out=@()
    foreach($sp in $S){
        [decimal]$debt=$openingDebt; [decimal]$ppe=$openingPPE; [decimal]$nwc=$cfg.NWC; [decimal]$otherIC=$openingOtherIC
        [decimal]$df=1; [decimal]$pv=0; $rows=@()
        for($i=0;$i -lt 10;$i++){
            $p=$i+1
            if($sp.Restructure -gt 0 -and $p -gt $sp.Restructure){
                $rows += [pscustomobject]@{P=$p;Revenue=[decimal]0;Owner=[decimal]0;PV=[decimal]0;Debt=$debt;PPE=$ppe;NWC=$nwc;OtherIC=$otherIC;IC=$ppe+$nwc+$otherIC;NI=[decimal]0;NOPAT=[decimal]0;DF=$df}
                continue
            }
            [decimal]$esRev=$sp.Vol[$i]*$sp.Price[$i]*$sp.Mix[$i]
            [decimal]$rev=$esRev+$sp.SpecRev[$i]+$sp.OtherRev[$i]
            [decimal]$ebitda=$esRev*$sp.ESMargin[$i]+$sp.SpecRev[$i]*$sp.SpecMargin[$i]+$sp.Corp[$i]
            [decimal]$da=$ppe*$deprRate
            [decimal]$ebit=$ebitda-$da
            [decimal]$interest=$debt*$interestRates[$i]
            [decimal]$pretax=$ebit-$interest
            [decimal]$tax=0; if($pretax -gt 0){$tax=$pretax*$sp.Tax[$i]}
            [decimal]$pref=0; if($p -eq 1){$pref=$cfg.PreferredDividend}
            [decimal]$ni=$pretax-$tax-$pref
            [decimal]$nwcEnd=$rev*$sp.NWCRatio[$i]
            [decimal]$wc=$nwcEnd-$nwc
            [decimal]$netInv=$sp.Capex[$i]-$da+$wc+$sp.OtherInv[$i]
            [decimal]$nb=$L*$netInv
            if($sp.ID -eq 'O5'){$nb=0}
            if($sp.Payoff[$i] -eq 1){$nb=-$debt}
            if($debt+$nb -lt 0){$nb=-$debt}
            [decimal]$owner=$ni+$da-$sp.Capex[$i]-$wc-$sp.OtherInv[$i]+$nb
            [decimal]$receipt=$sp.Receipt[$i]
            $df=$df*(1+$r); [decimal]$pvcash=($owner+$receipt)/$df; $pv+=$pvcash
            [decimal]$ppeEnd=$ppe+$sp.Capex[$i]-$da-$sp.Impair[$i]
            [decimal]$otherEnd=$otherIC+$sp.OtherInv[$i]
            [decimal]$debtEnd=$debt+$nb

            # Correct the O4 sale balance sheet at the P3 closing date.
            if($cfg.RemoveO4Assets -and $sp.ID -eq 'O4' -and $p -eq 3){
                [decimal]$scale=$sp.SpecRev[$i]/[decimal]'1366.435'
                [decimal]$soldAssets=[decimal]'2067.191'*$scale
                [decimal]$soldPPE=([decimal]'105.390'/$deprRate)*$scale
                [decimal]$soldNWC=$sp.SpecRev[$i]*$sp.NWCRatio[$i]
                [decimal]$soldOther=$soldAssets-$soldPPE-$soldNWC
                $ppeEnd-=$soldPPE; $nwcEnd-=$soldNWC; $otherEnd-=$soldOther
                if($ppeEnd -lt 0 -or $nwcEnd -lt 0 -or $otherEnd -lt 0){throw 'O4 sold-asset allocation exceeds balances'}
            }
            [decimal]$nopat=$ebit; if($ebit -gt 0){$nopat=$ebit*(1-$sp.Tax[$i])}
            [decimal]$icEnd=$ppeEnd+$nwcEnd+$otherEnd
            Assert-Close $rev ($esRev+$sp.SpecRev[$i]+$sp.OtherRev[$i]) ([decimal]'0.000001') "$($sp.ID) revenue P$p"
            Assert-Close $ebit ($ebitda-$da) ([decimal]'0.000001') "$($sp.ID) EBIT P$p"
            Assert-Close ($debtEnd-$debt) $nb ([decimal]'0.000001') "$($sp.ID) debt roll P$p"
            Assert-Close $owner ($ni+$da-$sp.Capex[$i]-$wc-$sp.OtherInv[$i]+$nb) ([decimal]'0.000001') "$($sp.ID) bridge P$p"
            Assert-Close $icEnd ($ppeEnd+$nwcEnd+$otherEnd) ([decimal]'0.000001') "$($sp.ID) operating balance P$p"
            $rows += [pscustomobject]@{P=$p;Revenue=$rev;ESRevenue=$esRev;EBITDA=$ebitda;DA=$da;EBIT=$ebit;Interest=$interest;Tax=$tax;NI=$ni;Capex=$sp.Capex[$i];WC=$wc;OtherInv=$sp.OtherInv[$i];NB=$nb;Owner=$owner;Receipt=$receipt;PV=$pvcash;Debt=$debtEnd;PPE=$ppeEnd;NWC=$nwcEnd;OtherIC=$otherEnd;IC=$icEnd;NOPAT=$nopat;DF=$df}
            $debt=$debtEnd;$ppe=$ppeEnd;$nwc=$nwcEnd;$otherIC=$otherEnd
        }
        [decimal]$pvTV=0;[decimal]$terminalCash=0;[decimal]$tv=0
        if($sp.Restructure -eq 0){
            $last=$rows[9];[decimal]$g=$sp.G
            [decimal]$es11=$last.ESRevenue*(1+$g);[decimal]$spec11=$sp.SpecRev[9]*(1+$g);[decimal]$otherRev11=$sp.OtherRev[9]*(1+$g)
            [decimal]$ebitda11=$es11*$sp.ESMargin[9]+$spec11*$sp.SpecMargin[9]+$sp.Corp[9]*(1+$g)
            [decimal]$da11=$last.DA*(1+$g);[decimal]$ebit11=$ebitda11-$da11
            [decimal]$pretax11=$ebit11-$last.Debt*$interestRates[9];[decimal]$tax11=0;if($pretax11 -gt 0){$tax11=$pretax11*$sp.Tax[9]}
            [decimal]$ni11=$pretax11-$tax11
            [decimal]$fixedInv=$last.PPE*$g;[decimal]$wc11=$last.NWC*$g;[decimal]$other11=$last.OtherIC*$g
            [decimal]$netInv11=$fixedInv+$wc11+$other11;[decimal]$nb11=$L*$netInv11
            [decimal]$capex11=$da11+$fixedInv
            $terminalCash=$ni11+$da11-$capex11-$wc11-$other11+$nb11
            $tv=$terminalCash/($r-$g);$pvTV=$tv/$last.DF
        }
        [decimal]$unfloored=$pv+$pvTV+$excessAssets;[decimal]$value=$unfloored/$shares
        if($sp.ID -eq 'O5' -or $value -lt 0){$value=0}
        $out += [pscustomobject]@{ID=$sp.ID;Name=$sp.Name;Probability=$sp.Probability;Value=$value;PVExplicit=$pv;PVTerminal=$pvTV;Unfloored=$unfloored;Rows=$rows;L=$L;OpeningIC=$openingIC;OpeningOtherIC=$openingOtherIC;TerminalCash=$terminalCash;TV=$tv}
    }
    [decimal]$weighted=0;foreach($o in $out){$weighted += $o.Probability*$o.Value}
    return [pscustomobject]@{Outcomes=$out;Weighted=$weighted;L=$L;OpeningIC=$openingIC;OpeningOtherIC=$openingOtherIC}
}

$configs=@(
 [pscustomobject]@{Name='Modeled';R=[decimal]'.0908';Equity=$originalEquity;NWC=$originalNWC;PreferredDividend=$originalPreferredDividend;RemoveO4Assets=$false},
 [pscustomobject]@{Name='R1-rate';R=[decimal]'.0906';Equity=$originalEquity;NWC=$originalNWC;PreferredDividend=$originalPreferredDividend;RemoveO4Assets=$false},
 [pscustomobject]@{Name='R2-equity';R=[decimal]'.0906';Equity=$correctEquity;NWC=$originalNWC;PreferredDividend=$originalPreferredDividend;RemoveO4Assets=$false},
 [pscustomobject]@{Name='R3-NWC';R=[decimal]'.0906';Equity=$correctEquity;NWC=$correctNWC;PreferredDividend=$originalPreferredDividend;RemoveO4Assets=$false},
 [pscustomobject]@{Name='R4-preferred';R=[decimal]'.0906';Equity=$correctEquity;NWC=$correctNWC;PreferredDividend=$correctPreferredDividend;RemoveO4Assets=$false},
 [pscustomobject]@{Name='R5-O4-assets';R=[decimal]'.0906';Equity=$correctEquity;NWC=$correctNWC;PreferredDividend=$correctPreferredDividend;RemoveO4Assets=$true}
)
$runs=@();foreach($c in $configs){$runs += [pscustomobject]@{Name=$c.Name;Result=(Run-Model $c)}}

Write-Output ''
Write-Output 'RECOMPUTATION WATERFALL'
Write-Output 'Run|O1|O2|O3|O4|O5|Weighted|L|OpeningIC|OpeningOtherIC'
foreach($run in $runs){
    $x=$run.Result.Outcomes
    Write-Output ("{0}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N4}|{6:N4}|{7:P6}|{8:N3}|{9:N3}" -f $run.Name,$x[0].Value,$x[1].Value,$x[2].Value,$x[3].Value,$x[4].Value,$run.Result.Weighted,$run.Result.L,$run.Result.OpeningIC,$run.Result.OpeningOtherIC)
}

Write-Output ''
Write-Output 'SEQUENTIAL EFFECTS'
Write-Output 'Finding|O1|O2|O3|O4|O5|Weighted'
for($i=1;$i -lt $runs.Count;$i++){
    $a=$runs[$i-1].Result;$b=$runs[$i].Result
    Write-Output ("{0}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N4}|{6:N4}" -f $runs[$i].Name,($b.Outcomes[0].Value-$a.Outcomes[0].Value),($b.Outcomes[1].Value-$a.Outcomes[1].Value),($b.Outcomes[2].Value-$a.Outcomes[2].Value),($b.Outcomes[3].Value-$a.Outcomes[3].Value),($b.Outcomes[4].Value-$a.Outcomes[4].Value),($b.Weighted-$a.Weighted))
}

# Project-specific observable cash check: incremental O1 owner cash versus the
# otherwise comparable O2 harvest path. It is negative in P4 and positive P5-P10.
$final=$runs[-1].Result
$o1=$final.Outcomes|Where-Object ID -eq 'O1';$o2=$final.Outcomes|Where-Object ID -eq 'O2'
Write-Output ''
Write-Output 'O1 INCREMENTAL PROJECT OWNER CASH CHECK'
Write-Output 'Period|O1 owner cash less O2 owner cash|Positive'
foreach($p in 4..10){[decimal]$inc=$o1.Rows[$p-1].Owner-$o2.Rows[$p-1].Owner;Write-Output ("{0}|{1:N3}|{2}" -f $p,$inc,([int]($inc -gt 0)))}

# O4 sold-asset estimate used in the applied correction.
[decimal]$saleScale=[decimal]'1623'/[decimal]'1366.435'
[decimal]$saleAssets=[decimal]'2067.191'*$saleScale
[decimal]$salePPE=([decimal]'105.390'/$deprRate)*$saleScale
[decimal]$saleNWC=[decimal]'1623'*[decimal]'.081'
[decimal]$saleOther=$saleAssets-$salePPE-$saleNWC
Write-Output ''
Write-Output ("O4 SOLD ASSETS|scale={0:N6}|total={1:N3}|PPE={2:N3}|NWC={3:N3}|other={4:N3}" -f $saleScale,$saleAssets,$salePPE,$saleNWC,$saleOther)

# Original model must reproduce to rounding before corrections.
$base=$runs[0].Result
Assert-Close $base.Outcomes[0].Value ([decimal]'121.56') ([decimal]'.01') 'Base O1'
Assert-Close $base.Outcomes[1].Value ([decimal]'73.86') ([decimal]'.01') 'Base O2'
Assert-Close $base.Outcomes[2].Value ([decimal]'25.57') ([decimal]'.01') 'Base O3'
Assert-Close $base.Outcomes[3].Value ([decimal]'68.44') ([decimal]'.01') 'Base O4'
Assert-Close $base.Weighted ([decimal]'77.09') ([decimal]'.01') 'Base weighted'

Write-Output ''
Write-Output 'FINAL WORKINGS'
foreach($o in $final.Outcomes){Write-Output ("{0}|PV explicit={1:N3}|PV terminal={2:N3}|unfloored equity={3:N3}|per share={4:N4}" -f $o.ID,$o.PVExplicit,$o.PVTerminal,$o.Unfloored,$o.Value)}
Write-Output ("Weighted={0:N4}; probability={1:N10}; r={2:P4}; correct NWC={3:N3}; preferred dividends={4:N3}" -f $final.Weighted,(SumD ($S|ForEach-Object Probability)),([decimal]'.0906'),$correctNWC,$correctPreferredDividend)
