Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent refute-stage reconstruction of the CDNS baseline and DCF.
# All monetary figures are USD millions; percentages are decimals.

function D([string[]]$x) {
    [decimal[]]$a = @()
    foreach ($v in $x) { $a += [decimal]$v }
    return $a
}

function Fade([decimal]$start, [decimal]$terminal) {
    [decimal[]]$a = @($start,$start,$start,$start,$start)
    foreach ($n in 1..5) { $a += $start + (($terminal-$start)*[decimal]$n/[decimal]5) }
    return $a
}

# Test decimal arithmetic before the substantive calculations.
[decimal]$DecimalTest = ([decimal]1 + [decimal]2) / [decimal]3

# Filing inputs for the independent TTM reconstruction.
$TtmLines = @(
    [pscustomobject]@{Line='Revenue'; FY=[decimal]'5296.759'; CYTD=[decimal]'4691.982'; PYTD=[decimal]'3856.645'},
    [pscustomobject]@{Line='Net income'; FY=[decimal]'1108.888'; CYTD=[decimal]'992.483'; PYTD=[decimal]'720.752'},
    [pscustomobject]@{Line='D&A'; FY=[decimal]'227.828'; CYTD=[decimal]'320.159'; PYTD=[decimal]'163.269'},
    [pscustomobject]@{Line='Capex'; FY=[decimal]'141.871'; CYTD=[decimal]'163.254'; PYTD=[decimal]'100.830'},
    [pscustomobject]@{Line='Working-capital investment'; FY=[decimal]'73.251'; CYTD=[decimal]'363.276'; PYTD=[decimal]'124.782'},
    [pscustomobject]@{Line='SBC'; FY=[decimal]'455.175'; CYTD=[decimal]'429.836'; PYTD=[decimal]'342.011'},
    [pscustomobject]@{Line='Operating income'; FY=[decimal]'1492.042'; CYTD=[decimal]'1310.360'; PYTD=[decimal]'1028.707'}
)
foreach ($line in $TtmLines) { $line | Add-Member TTM ($line.FY+$line.CYTD-$line.PYTD) }
[decimal]$TtmOwnerBeforeAcquisitions = [decimal]'1380.619'+[decimal]'384.718'-[decimal]'204.295'-[decimal]'311.745'+[decimal]'150.000'
[decimal]$TtmAcquisitionCash = [decimal]'2322.272'
[decimal]$TtmOwnerAfterAcquisitions = $TtmOwnerBeforeAcquisitions-$TtmAcquisitionCash

# Rate and valuation inputs.
[decimal]$Treasury = [decimal]'0.0515'
[decimal]$Erp = [decimal]'0.0441'
[decimal]$R = $Treasury + $Erp
[decimal]$G = [decimal]'0.038'
[decimal]$Shares = [decimal]'275.909'
[decimal]$ExcessAssets = [decimal]'688.213'
$ValuationDate = [datetime]'2026-11-15'

# September 30, 2026 filed balance sheet.
[decimal]$TotalAssets = [decimal]'12224.774'
[decimal]$TotalLiabilities = [decimal]'2466.479' + [decimal]'2883.044'
[decimal]$Debt = [decimal]'2633.242'
[decimal]$OperatingLiabilities = $TotalLiabilities - $Debt
[decimal]$OpeningIC = $TotalAssets - $ExcessAssets - $OperatingLiabilities
[decimal]$L = $Debt / $OpeningIC
[decimal]$OpeningWC = [decimal]'1110.591' + [decimal]'448.824' + [decimal]'342.452' - [decimal]'805.365' - [decimal]'1012.305'
[decimal]$OpeningFixed = $OpeningIC - $OpeningWC

# Revenue timing and management baseline.
[decimal]$FY26 = [decimal]'6402'
[decimal]$Q4FY26 = [decimal]'1710'
[decimal]$CoreMix = [decimal]'0.69'
[decimal]$IPMix = [decimal]'0.15'
[decimal]$SDAMix = [decimal]'0.16'
[decimal]$Q4Stub = [decimal]'46'/[decimal]'92'
[decimal]$CY27Future = ([decimal]'1474'+[decimal]'1584'+[decimal]'1633'+($Q4FY26*$Q4Stub))/([decimal]'1474'+[decimal]'1584'+[decimal]'1633'+$Q4FY26)
[decimal[]]$TaxRates = D @('0.27','0.265','0.26','0.255','0.25','0.25','0.25','0.25','0.25','0.25')
[decimal[]]$InterestRates = D @('0.046','0.048','0.050','0.059','0.059','0.059','0.059','0.059','0.059','0.059')

$Outcomes = @(
 [pscustomobject]@{ID='O1';Name='Agentic platform';P=[decimal]'.24';Ronic=[decimal]'.30';StartOther=[decimal]'.01';
 Core=D @('.14','.14','.135','.13','.13','.10','.09','.08','.065','.048'); IP=D @('.13','.13','.125','.125','.125','.095','.085','.075','.06','.046'); SDA=D @('.18','.17','.16','.15','.145','.11','.10','.09','.07','.05');
 Margin=D @('.305','.315','.325','.33','.335','.338','.34','.34','.34','.34'); DA=D @('.062','.060','.057','.054','.052','.050','.048','.047','.046','.045'); Capex=D @('.0375','.04','.04','.04','.038','.037','.036','.035','.035','.035'); WC=D @('.01','.01','.01','.01','.01','.01','.01','.01','.01','.01')},
 [pscustomobject]@{ID='O2';Name='Renewal engine';P=[decimal]'.43';Ronic=[decimal]'.25';StartOther=[decimal]'.015';
 Core=D @('.095','.09','.085','.08','.08','.065','.06','.055','.05','.046'); IP=D @('.09','.085','.08','.08','.08','.065','.06','.055','.05','.045'); SDA=D @('.11','.10','.09','.085','.085','.07','.065','.06','.055','.048');
 Margin=D @('.295','.297','.299','.30','.30','.30','.30','.30','.30','.30'); DA=D @('.064','.061','.058','.055','.052','.050','.048','.047','.046','.045'); Capex=D @('.0375','.0375','.037','.037','.036','.036','.035','.035','.035','.035'); WC=D @('.015','.015','.015','.015','.015','.015','.015','.015','.015','.015')},
 [pscustomobject]@{ID='O3';Name='Acquisition treadmill';P=[decimal]'.15';Ronic=[decimal]'.12';StartOther=[decimal]'.04';
 Core=D @('.06','.058','.055','.052','.05','.048','.046','.044','.042','.04'); IP=D @('.05','.05','.048','.046','.045','.044','.043','.042','.041','.04'); SDA=D @('.04','.045','.05','.05','.048','.046','.044','.042','.041','.04');
 Margin=D @('.275','.27','.265','.255','.25','.25','.25','.25','.25','.25'); DA=D @('.066','.064','.062','.060','.058','.056','.054','.052','.051','.05'); Capex=D @('.0375','.0375','.037','.037','.036','.036','.035','.035','.035','.035'); WC=D @('.015','.015','.015','.015','.015','.015','.015','.015','.015','.015')},
 [pscustomobject]@{ID='O4';Name='Open workflow shift';P=[decimal]'.10';Ronic=$R;StartOther=[decimal]'.015';
 Core=D @('.01','0','-.01','0','.005','.01','.015','.02','.02','.02'); IP=D @('.02','.01','0','.005','.01','.015','.02','.02','.02','.02'); SDA=D @('.03','.02','.01','.01','.015','.02','.02','.02','.02','.02');
 Margin=D @('.27','.25','.23','.21','.19','.19','.19','.19','.19','.19'); DA=D @('.068','.064','.060','.056','.052','.049','.046','.044','.042','.04'); Capex=D @('.0375','.037','.036','.035','.035','.035','.035','.035','.035','.035'); WC=D @('.005','.005','.005','.005','.005','.005','.005','.005','.005','.005')},
 [pscustomobject]@{ID='O5';Name='China decoupling';P=[decimal]'.08';Ronic=[decimal]'.22';StartOther=[decimal]'.015';
 Core=D @('-.02','-.01','.02','.06','.065','.06','.055','.05','.045','.042'); IP=D @('-.03','-.02','.02','.06','.065','.06','.055','.05','.045','.041'); SDA=D @('.01','0','.02','.07','.07','.065','.06','.055','.05','.045');
 Margin=D @('.25','.21','.21','.22','.23','.24','.25','.26','.26','.26'); DA=D @('.068','.066','.063','.060','.057','.054','.051','.048','.046','.045'); Capex=D @('.0375','.0375','.037','.037','.036','.036','.035','.035','.035','.035'); WC=D @('.005','.005','.0075','.01','.0125','.015','.015','.015','.015','.015')}
)

function TerminalOtherRatio($o,[string]$WCConvention,[decimal]$RonicOverride) {
    [decimal]$ronic = if ($RonicOverride -gt [decimal]0) { $RonicOverride } else { $o.Ronic }
    [decimal]$required = ($script:G/$ronic) * ($o.Margin[9]*([decimal]1-[decimal]'.25'))
    [decimal]$terminalWCUse = if ($WCConvention -eq 'AnnualExpense') { $o.WC[9] } else { $o.WC[9]*$script:G/([decimal]1+$script:G) }
    return $required - $o.Capex[9] + $o.DA[9] - $terminalWCUse
}

function Model($o,[string]$WCConvention,[bool]$HoldP5,[decimal]$RonicOverride) {
    [decimal[]]$otherRatios = Fade $o.StartOther (TerminalOtherRatio $o $WCConvention $RonicOverride)
    [decimal]$core=0; [decimal]$ip=0; [decimal]$sda=0
    [decimal]$openingDebt=$script:Debt; [decimal]$wcBalance=$script:OpeningWC; [decimal]$fixed=$script:OpeningFixed
    [object[]]$rows=@()
    foreach ($i in 0..9) {
        [int]$idx = if ($HoldP5 -and $i -ge 5) { 4 } else { $i }
        if ($i -eq 0) {
            $core=($script:Q4FY26*$script:Q4Stub*$script:CoreMix)+($script:FY26*$script:CoreMix*([decimal]1+$o.Core[0])*$script:CY27Future)
            $ip=($script:Q4FY26*$script:Q4Stub*$script:IPMix)+($script:FY26*$script:IPMix*([decimal]1+$o.IP[0])*$script:CY27Future)
            $sda=($script:Q4FY26*$script:Q4Stub*$script:SDAMix)+($script:FY26*$script:SDAMix*([decimal]1+$o.SDA[0])*$script:CY27Future)
        } else {
            $core*=([decimal]1+$o.Core[$idx]); $ip*=([decimal]1+$o.IP[$idx]); $sda*=([decimal]1+$o.SDA[$idx])
        }
        [decimal]$rev=$core+$ip+$sda
        [decimal]$op=$rev*$o.Margin[$idx]
        [decimal]$interest=$openingDebt*$script:InterestRates[$i]
        [decimal]$ni=($op-$interest)*([decimal]1-$script:TaxRates[$idx])
        [decimal]$da=$rev*$o.DA[$idx]; [decimal]$capex=$rev*$o.Capex[$idx]
        [decimal]$wcEnding=0; [decimal]$wcInv=0
        if ($WCConvention -eq 'AnnualExpense') { $wcInv=$rev*$o.WC[$idx]; $wcEnding=$wcBalance+$wcInv }
        else { $wcEnding=$rev*$o.WC[$idx]; $wcInv=$wcEnding-$wcBalance }
        [decimal]$other=$rev*$otherRatios[$idx]
        [decimal]$netInv=$capex-$da+$wcInv+$other
        [decimal]$borrow=$script:L*$netInv
        [decimal]$owner=$ni+$da-$capex-$wcInv-$other+$borrow
        $fixed += $capex-$da+$other
        [decimal]$ic=$wcEnding+$fixed
        [decimal]$endingDebt=$openingDebt+$borrow
        [decimal]$priorIC = if ($rows.Count -eq 0) { $script:OpeningIC } else { $rows[-1].IC }
        [decimal]$identityError=$ic-($priorIC+$netInv)
        $rows += [pscustomobject]@{P=$i+1;End=$script:ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$rev;Margin=$o.Margin[$idx];OpIncome=$op;Interest=$interest;Tax=$script:TaxRates[$idx];NI=$ni;DA=$da;Capex=$capex;WCInv=$wcInv;WCEnding=$wcEnding;Other=$other;NetInv=$netInv;Borrow=$borrow;Owner=$owner;IC=$ic;Debt=$endingDebt;BalanceError=$identityError}
        $wcBalance=$wcEnding; $openingDebt=$endingDebt
    }
    $last=$rows[-1]; [int]$ti=if($HoldP5){4}else{9}
    [decimal]$termRev=$last.Revenue*([decimal]1+$script:G)
    [decimal]$termOp=$termRev*$o.Margin[$ti]
    [decimal]$termInterest=$last.Debt*$script:InterestRates[9]
    [decimal]$termNI=($termOp-$termInterest)*([decimal]1-[decimal]'.25')
    [decimal]$termDA=$termRev*$o.DA[$ti]; [decimal]$termCapex=$termRev*$o.Capex[$ti]
    [decimal]$termWCEnd=0; [decimal]$termWCInv=0
    if($WCConvention -eq 'AnnualExpense'){ $termWCInv=$termRev*$o.WC[$ti]; $termWCEnd=$last.WCEnding+$termWCInv }
    else { $termWCEnd=$termRev*$o.WC[$ti]; $termWCInv=$termWCEnd-$last.WCEnding }
    [decimal]$termOther=$termRev*$otherRatios[$ti]
    [decimal]$termNetInv=$termCapex-$termDA+$termWCInv+$termOther
    [decimal]$termBorrow=$script:L*$termNetInv
    [decimal]$termOwner=$termNI+$termDA-$termCapex-$termWCInv-$termOther+$termBorrow
    [decimal]$df=1; [decimal]$explicit=0
    foreach($row in $rows){$df*=([decimal]1+$script:R);$explicit+=$row.Owner/$df}
    [decimal]$tv=$termOwner/($script:R-$script:G); [decimal]$pvTv=$tv/$df
    [decimal]$value=($explicit+$pvTv+$script:ExcessAssets)/$script:Shares
    [decimal]$termNopat=$termOp*([decimal]1-[decimal]'.25')
    [decimal]$ronic=$script:G/($termNetInv/$termNopat)
    return [pscustomobject]@{ID=$o.ID;Name=$o.Name;P=$o.P;Rows=$rows;TerminalRevenue=$termRev;TerminalWCInv=$termWCInv;TerminalWCEnding=$termWCEnd;TerminalOther=$termOther;TerminalNetInv=$termNetInv;TerminalBorrow=$termBorrow;TerminalOwner=$termOwner;TerminalRonic=$ronic;ExplicitPV=$explicit;TV=$tv;PVTV=$pvTv;PerShare=$value}
}

function ValueAt($m,[decimal]$rate) {
    [decimal]$df=1; [decimal]$pv=0
    foreach($row in $m.Rows){$df*=([decimal]1+$rate);$pv+=$row.Owner/$df}
    [decimal]$pvTerminal=($m.TerminalOwner/($rate-$script:G))/$df
    return ($pv+$pvTerminal+$script:ExcessAssets)/$script:Shares
}

$Original=@(); $Corrected=@(); $Held=@(); $CorrectedHeld=@()
foreach($o in $Outcomes){
    $Original += Model $o 'AnnualExpense' $false ([decimal]0)
    $Corrected += Model $o 'BalanceTarget' $false ([decimal]0)
    $Held += Model $o 'AnnualExpense' $true ([decimal]0)
    $CorrectedHeld += Model $o 'BalanceTarget' $true ([decimal]0)
}

[decimal]$pSum=0; [decimal]$oldWeighted=0; [decimal]$newWeighted=0
foreach($o in $Outcomes){
    $pSum+=$o.P
    $oldMatch = @($Original | Where-Object { $_.ID -eq $o.ID })[0]
    $newMatch = @($Corrected | Where-Object { $_.ID -eq $o.ID })[0]
    $oldWeighted += $o.P*$oldMatch.PerShare
    $newWeighted += $o.P*$newMatch.PerShare
}
if($pSum-ne[decimal]1){throw "Probability sum $pSum"}
foreach($m in @($Original+$Corrected)){
    foreach($row in $m.Rows){if([math]::Abs([double]$row.BalanceError)-gt 0.0000001){throw "Balance error $($m.ID) P$($row.P): $($row.BalanceError)"}}
}

"DECIMAL TEST: (1+2)/3 = {0:N12}" -f $DecimalTest
"TTM RECOMPUTATION"
$TtmLines | Select-Object Line,FY,CYTD,PYTD,TTM | Format-Table -AutoSize | Out-String -Width 140
"TTM OWNER CASH: NI 1,380.619 + D&A 384.718 - capex 204.295 - WC investment 311.745 + net borrowing 150.000 = {0:N3}; less acquisition cash 2,322.272 = {1:N3}" -f $TtmOwnerBeforeAcquisitions,$TtmOwnerAfterAcquisitions
"RATE: Treasury={0:P4}; ERP={1:P4}; r={2:P4}; probabilities={3:N10}" -f $Treasury,$Erp,$R,$pSum
"OPENING: IC={0:N6}; debt={1:N6}; L={2:P8}; current operating WC={3:N6}; WC/TTM revenue={4:P6}; fixed/other={5:N6}" -f $OpeningIC,$Debt,$L,$OpeningWC,($OpeningWC/[decimal]'6132.096'),$OpeningFixed
"P1 timing: Q4 stub={0:P8}; CY2027 future share={1:P8}" -f $Q4Stub,$CY27Future
"P1 COMPARATOR AUDIT"
$p1Rows = foreach($m in $Original){
    $x=$m.Rows[0]
    [pscustomobject]@{ID=$m.ID;Revenue=$x.Revenue;VsGuide=($x.Revenue/[decimal]'6402')-1;VsRunRate=($x.Revenue/[decimal]'6533.244')-1;Margin=$x.Margin;MarginVsGuidePpt=($x.Margin-[decimal]'.287')*100;MarginVsRunPpt=($x.Margin-[decimal]'.303')*100;Capex=$x.Capex;CapexVsGuide=($x.Capex/[decimal]'240')-1;DA=$x.DA;DAVsRunRate=($x.DA/[decimal]'474.192')-1;Tax=$x.Tax}
}
$p1Rows | Format-Table -AutoSize | Out-String -Width 240
""
"RECOMPUTATION AND CORRECTION"
"P5-HOLD CHECK COUNT={0}; IDs={1}" -f @($Held).Count,((@($Held) | ForEach-Object { $_.ID }) -join ',')
$comparisonRows = foreach($o in $Outcomes){
    $old = @($Original | Where-Object { $_.ID -eq $o.ID })[0]
    $new = @($Corrected | Where-Object { $_.ID -eq $o.ID })[0]
    [pscustomobject]@{ID=$o.ID;Modeled=$old.PerShare;Corrected=$new.PerShare;Effect=$new.PerShare-$old.PerShare;OldP10WC=$old.Rows[-1].WCEnding;OldP10WCtoRevenue=$old.Rows[-1].WCEnding/$old.Rows[-1].Revenue;OldTerminalWC=$old.TerminalWCInv;NewTerminalWC=$new.TerminalWCInv;NewTerminalOther=$new.TerminalOther;NewTerminalRONIC=$new.TerminalRonic}
}
$comparisonRows | Format-Table -AutoSize | Out-String -Width 220
"CORRECTED RATE SENSITIVITY"
$rateRows=foreach($j in 0..4){[pscustomobject]@{ID=$Outcomes[$j].ID;Minus100bp=(ValueAt $Corrected[$j] ($R-[decimal]'.01'));Central=$Corrected[$j].PerShare;Plus100bp=(ValueAt $Corrected[$j] ($R+[decimal]'.01'))}}
$rateRows | Format-Table -AutoSize | Out-String -Width 140
"P5-RATIO HOLD RECOMPUTATION"
$heldRows = foreach($j in 0..4){[pscustomobject]@{ID=$Outcomes[$j].ID;ModeledConvention=$Held[$j].PerShare;CorrectedConvention=$CorrectedHeld[$j].PerShare}}
$heldRows | Format-Table -AutoSize | Out-String -Width 100
"Weighted: old={0:N9}; corrected={1:N9}; effect={2:N9}" -f $oldWeighted,$newWeighted,($newWeighted-$oldWeighted)
""
foreach($m in $Corrected){
    "CORRECTED {0} {1}" -f $m.ID,$m.Name
    $m.Rows | Select-Object P,End,@{n='Revenue';e={'{0:N3}'-f$_.Revenue}},@{n='WCInv';e={'{0:N3}'-f$_.WCInv}},@{n='WCEnd';e={'{0:N3}'-f$_.WCEnding}},@{n='Other';e={'{0:N3}'-f$_.Other}},@{n='NetInv';e={'{0:N3}'-f$_.NetInv}},@{n='Borrow';e={'{0:N3}'-f$_.Borrow}},@{n='Owner';e={'{0:N3}'-f$_.Owner}},@{n='IC';e={'{0:N3}'-f$_.IC}},@{n='Debt';e={'{0:N3}'-f$_.Debt}} | Format-Table -AutoSize | Out-String -Width 220
    "Terminal: Revenue={0:N3}; WC investment={1:N3}; WC balance={2:N3}; other reinvestment={3:N3}; net investment={4:N3}; net borrowing={5:N3}; owner cash={6:N3}; RONIC={7:P6}; explicit PV={8:N3}; TV@P10={9:N3}; PVTV={10:N3}; per share={11:N9}" -f $m.TerminalRevenue,$m.TerminalWCInv,$m.TerminalWCEnding,$m.TerminalOther,$m.TerminalNetInv,$m.TerminalBorrow,$m.TerminalOwner,$m.TerminalRonic,$m.ExplicitPV,$m.TV,$m.PVTV,$m.PerShare
}
