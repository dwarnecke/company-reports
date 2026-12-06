# INTU Stage 04 refutation audit. All money is USD millions except per-share values.
# Inputs are restated here rather than importing the stage-03 script. Calculations use [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Arr([string[]]$x) { [decimal[]]$z=@(); foreach($v in $x){$z+=(D $v)}; $z }
function N([decimal]$x) { '{0:N2}' -f [double]$x }
function P([decimal]$x) { '{0:N3}%' -f [double](100*$x) }

# Independent arithmetic test.
[decimal]$test=(D '100')/((D '1')+(D '0.10'))
if ([math]::Abs([double]($test-(D '90.90909090909090909090909091'))) -gt 0.000000001){throw 'decimal test failed'}

# Common valuation inputs.
[decimal]$treasury=D '0.0510'
[decimal]$erp=D '0.0441'
[decimal]$r=$treasury+$erp
[decimal]$shares=D '268.236'
[decimal]$excess=D '3298.21432'
[decimal]$openDebt0=D '5949'
[decimal]$openIC0=D '21243'
[decimal]$L=$openDebt0/$openIC0
[decimal]$taxRate=D '0.24'
[decimal]$perBillionAssets=(D '1000')/$shares
[decimal[]]$interestRate=Arr @('0.0487','0.0513','0.0513','0.0522','0.0549','0.0554','0.0556','0.0563','0.0563','0.0565')
[decimal[]]$daRatio=Arr @('0.0355','0.0325','0.0300','0.0275','0.0250','0.0230','0.0220','0.0210','0.0200','0.0200')

# Re-derived TTM baseline. No interim report was filed after FY2026 by the valuation date,
# so FY2026 + current YTD - prior YTD is FY2026 + 0 - 0.
$ttm=@(
 [pscustomobject]@{Line='Revenue';FY26=D '21448';CurrentYTD=D '0';PriorYTD=D '0'},
 [pscustomobject]@{Line='Net income';FY26=D '4566';CurrentYTD=D '0';PriorYTD=D '0'},
 [pscustomobject]@{Line='D&A';FY26=D '846';CurrentYTD=D '0';PriorYTD=D '0'},
 [pscustomobject]@{Line='Capex';FY26=D '221';CurrentYTD=D '0';PriorYTD=D '0'},
 [pscustomobject]@{Line='Working-capital investment';FY26=D '4';CurrentYTD=D '0';PriorYTD=D '0'}
)
foreach($x in $ttm){$x|Add-Member TTM ($x.FY26+$x.CurrentYTD-$x.PriorYTD)}

# Correct operating-funding evidence. The filing rounds business HFI to $1.5bn; consumer HFI is
# $94m and business HFS is $179m. The model omitted the consumer asset from its denominator.
[decimal]$loanAssetsModel=D '1679'
[decimal]$loanAssetsCorrected=(D '1500')+(D '94')+(D '179')
[decimal]$spvDebt=D '970'
[decimal]$fundedShareModel=$spvDebt/$loanAssetsModel
[decimal]$fundedShareCorrected=$spvDebt/$loanAssetsCorrected

# History needed to check that "other reinvestment" is owner-funded after SPV operating funding.
# Net notes investment = purchases - sales - repayments. Owner-funded = net notes investment -
# net SPV borrowing; a negative SPV borrowing means owner funding rises.
$loanHistory=@(
 [pscustomobject]@{Year='FY2024';Revenue=D '16285';Purchases=D '2538';Sales=D '234';Repayments=D '2068';SpvBorrow=D '180';SpvRepay=D '25'},
 [pscustomobject]@{Year='FY2025';Revenue=D '18831';Purchases=D '3992';Sales=D '562';Repayments=D '2706';SpvBorrow=D '429';SpvRepay=D '0'},
 [pscustomobject]@{Year='FY2026';Revenue=D '21448';Purchases=D '6755';Sales=D '2210';Repayments=D '4253';SpvBorrow=D '186';SpvRepay=D '230'}
)
foreach($x in $loanHistory){
 [decimal]$netAsset=$x.Purchases-$x.Sales-$x.Repayments
 [decimal]$netFunding=$x.SpvBorrow-$x.SpvRepay
 $x|Add-Member NetAsset $netAsset
 $x|Add-Member NetFunding $netFunding
 $x|Add-Member OwnerFunded ($netAsset-$netFunding)
 $x|Add-Member OwnerPct (($netAsset-$netFunding)/$x.Revenue)
}
[decimal]$ttmOtherReinvestment=$loanHistory[-1].OwnerFunded
[decimal]$ttmCorporateNetBorrowing=D '1736'
[decimal]$ttmOwnerCash=(D '4566')+(D '846')-(D '221')-(D '4')-$ttmOtherReinvestment+$ttmCorporateNetBorrowing

# FY2026 bases and Nov-12 stub shares, independently restated from filed quarterly segment revenue.
[decimal]$baseBizCustomers=D '7.9'
[decimal]$baseBizOnline=D '8652'
[decimal]$baseBizArpc=$baseBizOnline/$baseBizCustomers
[decimal]$baseBizDesktop=D '2946'
[decimal]$baseConVolume=D '1'
[decimal]$baseConArpc=D '8584'
[decimal]$baseMc=D '1266'
[decimal]$mcQuarter=$baseMc/(D '4')
[decimal]$stub=(D '12')/(D '92')
[decimal]$earlyBiz=((D '2991')-$mcQuarter+$stub*((D '3164')-$mcQuarter))/(D '11598')
[decimal]$earlyCon=((D '894')+$stub*(D '1487'))/(D '8584')
[decimal]$earlyMc=($mcQuarter+$stub*$mcQuarter)/$baseMc

$outcomes=@(
 [pscustomobject]@{ID='O1';Name='Platform flywheel';Prob=D '0.25';G=D '0.038';FY27Biz=D '13158';FY27Con=D '9088';FY27Mc=D '1266';FY28Biz=D '0.14';FY28Con=D '0.08';FY28Mc=D '0.05';
  BizCust=Arr @('0.07','0.075','0.07','0.06','0.05','0.045','0.04','0.035','0.03','0.025');BizArpc=Arr @('0.08','0.075','0.07','0.06','0.055','0.05','0.045','0.04','0.035');BizDesk=Arr @('-0.02','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03','-0.03');ConVol=Arr @('0.02','0.02','0.02','0.018','0.015','0.012','0.01','0.01','0.008','0.008');ConArpc=Arr @('0.06','0.055','0.05','0.045','0.04','0.035','0.03','0.025','0.022');Mc=Arr @('0.05','0.06','0.06','0.05','0.05','0.04','0.04','0.035','0.03');
  Margin=Arr @('0.323','0.335','0.345','0.355','0.362','0.368','0.373','0.376','0.378','0.380');Capex=Arr @('0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020');WC=Arr @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002');Other=Arr @('0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013','0.013');CorrectGrowth=Arr @('0','0.11','0.11','0.11','0.11','0.08','0.08','0.065','0.055','0.048')},
 [pscustomobject]@{ID='O2';Name='Business-led growth';Prob=D '0.30';G=D '0.035';FY27Biz=D '13113';FY27Con=D '9021.5';FY27Mc=D '1261';FY28Biz=D '0.11';FY28Con=D '0.025';FY28Mc=D '0';
  BizCust=Arr @('0.05','0.05','0.045','0.04','0.035','0.03','0.025','0.022','0.02','0.018');BizArpc=Arr @('0.06','0.055','0.05','0.045','0.04','0.035','0.032','0.03','0.028');BizDesk=Arr @('-0.03','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04','-0.04');ConVol=Arr @('0','0','0','0.005','0.005','0.005','0.005','0.005','0.005','0.005');ConArpc=Arr @('0.03','0.03','0.028','0.025','0.023','0.022','0.02','0.02','0.02');Mc=Arr @('0','0.01','0.015','0.02','0.02','0.02','0.02','0.02','0.02');
  Margin=Arr @('0.3184','0.325','0.332','0.338','0.342','0.345','0.347','0.348','0.349','0.350');Capex=Arr @('0.0105','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.020');WC=Arr @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002');Other=Arr @('0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012');CorrectGrowth=Arr @('0','0.08','0.08','0.08','0.08','0.06','0.06','0.05','0.045','0.04')},
 [pscustomobject]@{ID='O3';Name='Consumer-led recovery';Prob=D '0.12';G=D '0.030';FY27Biz=D '13068';FY27Con=D '9088';FY27Mc=D '1261';FY28Biz=D '0.06';FY28Con=D '0.09';FY28Mc=D '0.02';
  BizCust=Arr @('0.04','0.03','0.03','0.025','0.025','0.02','0.018','0.015','0.012','0.01');BizArpc=Arr @('0.03','0.03','0.03','0.028','0.025','0.022','0.02','0.018','0.015');BizDesk=Arr @('-0.04','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05','-0.05');ConVol=Arr @('0.03','0.03','0.03','0.025','0.02','0.018','0.015','0.012','0.01','0.01');ConArpc=Arr @('0.06','0.055','0.05','0.045','0.04','0.035','0.03','0.028','0.025');Mc=Arr @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02');
  Margin=Arr @('0.312','0.315','0.320','0.325','0.330','0.333','0.335','0.336','0.337','0.338');Capex=Arr @('0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018','0.019','0.020');WC=Arr @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003');Other=Arr @('0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007','0.007');CorrectGrowth=Arr @('0','0.06','0.06','0.06','0.06','0.05','0.05','0.04','0.035','0.03')},
 [pscustomobject]@{ID='O4';Name='Installed-base harvest';Prob=D '0.25';G=D '0.020';FY27Biz=D '13068';FY27Con=D '9049';FY27Mc=D '1261';FY28Biz=D '0.05';FY28Con=D '0.02';FY28Mc=D '-0.02';
  BizCust=Arr @('0.03','0.01','0.01','0.008','0.008','0.006','0.006','0.005','0.005','0.005');BizArpc=Arr @('0.03','0.03','0.028','0.025','0.023','0.02','0.02','0.018','0.015');BizDesk=Arr @('-0.05','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06','-0.06');ConVol=Arr @('-0.01','-0.01','-0.01','-0.008','-0.005','-0.003','0','0','0','0');ConArpc=Arr @('0.03','0.03','0.028','0.025','0.022','0.02','0.02','0.02','0.02');Mc=Arr @('-0.02','-0.02','-0.02','-0.01','-0.01','0','0','0','0');
  Margin=Arr @('0.315','0.325','0.335','0.345','0.352','0.357','0.360','0.362','0.363','0.364');Capex=Arr @('0.009','0.010','0.011','0.012','0.013','0.014','0.015','0.016','0.017','0.018');WC=Arr @('0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001');Other=Arr @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005');CorrectGrowth=Arr @('0','0.045','0.045','0.045','0.045','0.03','0.03','0.027','0.024','0.022')},
 [pscustomobject]@{ID='O5';Name='Workflow displacement';Prob=D '0.08';G=D '0.015';FY27Biz=D '12294';FY27Con=D '8927';FY27Mc=D '1266';FY28Biz=D '-0.02';FY28Con=D '-0.04';FY28Mc=D '-0.08';
  BizCust=Arr @('0','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.005','0.005');BizArpc=Arr @('0.01','0.01','0.01','0.01','0.01','0.01','0.012','0.015','0.015');BizDesk=Arr @('-0.08','-0.10','-0.10','-0.08','-0.05','-0.03','-0.02','-0.01','0','0');ConVol=Arr @('-0.03','-0.05','-0.05','-0.04','-0.03','-0.02','-0.01','0','0.005','0.005');ConArpc=Arr @('0','0','0.01','0.01','0.01','0.015','0.015','0.02','0.02');Mc=Arr @('-0.10','-0.10','-0.08','-0.05','-0.03','-0.02','-0.01','0','0.01');
  Margin=Arr @('0.250','0.200','0.160','0.130','0.120','0.130','0.145','0.160','0.170','0.180');Capex=Arr @('0.013','0.015','0.017','0.018','0.020','0.023','0.026','0.029','0.032','0.035');WC=Arr @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005');Other=Arr @('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002');CorrectGrowth=Arr @('0','-0.005','-0.005','-0.005','-0.005','0.015','0.015','0.018','0.020','0.020')}
)

function Get-Revenue([object]$o){
 [decimal]$p1Biz=$o.FY27Biz*((D '1')+$earlyBiz*$o.FY28Biz)
 [decimal]$p1Con=$o.FY27Con*((D '1')+$earlyCon*$o.FY28Con)
 [decimal]$p1Mc=$o.FY27Mc*((D '1')+$earlyMc*$o.FY28Mc)
 [decimal]$bizCust=$baseBizCustomers; [decimal]$bizArpc=$baseBizArpc; [decimal]$bizDesk=$baseBizDesktop
 [decimal]$conVol=$baseConVolume; [decimal]$conArpc=$baseConArpc; [decimal]$mc=$baseMc
 $rows=@()
 for($i=0;$i-lt 10;$i++){
  $bizCust*=((D '1')+$o.BizCust[$i]); $bizDesk*=((D '1')+$o.BizDesk[$i]); $conVol*=((D '1')+$o.ConVol[$i])
  if($i-eq 0){$bizArpc=($p1Biz-$bizDesk)/$bizCust;$conArpc=$p1Con/$conVol;$mc=$p1Mc}
  else{$bizArpc*=((D '1')+$o.BizArpc[$i-1]);$conArpc*=((D '1')+$o.ConArpc[$i-1]);$mc*=((D '1')+$o.Mc[$i-1])}
  [decimal]$business=$bizCust*$bizArpc+$bizDesk
  [decimal]$consumer=$conVol*$conArpc
  $rows += [pscustomobject]@{Business=$business;Consumer=$consumer;Mailchimp=$mc;Revenue=$business+$consumer+$mc}
 }
 $rows
}

function Get-DCF([object]$o,[object[]]$revs,[decimal[]]$margin,[decimal[]]$capex,[decimal[]]$wc,[decimal[]]$other,[decimal[]]$da){
 [decimal]$openDebt=$openDebt0;[decimal]$openIC=$openIC0;[decimal]$factor=D '1';[decimal]$pv=D '0';[decimal]$pvNoNB=D '0';$rows=@()
 for($i=0;$i-lt 10;$i++){
  [decimal]$rev=$revs[$i].Revenue;[decimal]$ebit=$rev*$margin[$i];[decimal]$interest=$openDebt*$interestRate[$i]
  [decimal]$ni=($ebit-$interest)*((D '1')-$taxRate);[decimal]$dav=$rev*$da[$i];[decimal]$cap=$rev*$capex[$i]
  [decimal]$wcv=$rev*$wc[$i];[decimal]$oth=$rev*$other[$i];[decimal]$netInv=$cap-$dav+$wcv+$oth;[decimal]$nb=$L*$netInv
  [decimal]$ocf=$ni+$dav-$cap-$wcv-$oth+$nb;[decimal]$closeDebt=$openDebt+$nb;[decimal]$closeIC=$openIC+$netInv
  $factor*=((D '1')+$r);$pv+=$ocf/$factor
  [decimal]$niNoNB=($ebit-$openDebt0*$interestRate[$i])*((D '1')-$taxRate);[decimal]$ocfNoNB=$niNoNB+$dav-$cap-$wcv-$oth;$pvNoNB+=$ocfNoNB/$factor
  [decimal]$closeOpEquity=$closeIC-$closeDebt;[decimal]$openOpEquity=$openIC-$openDebt
  $rows += [pscustomobject]@{Period=$i+1;Revenue=$rev;Growth=if($i-eq 0){$null}else{$rev/$revs[$i-1].Revenue-(D '1')};Margin=$margin[$i];NI=$ni;DA=$dav;Capex=$cap;WC=$wcv;Other=$oth;NetInv=$netInv;NB=$nb;OwnerCash=$ocf;OpenDebt=$openDebt;CloseDebt=$closeDebt;OpenIC=$openIC;CloseIC=$closeIC;EquityCheck=$closeOpEquity-$openOpEquity-((D '1')-$L)*$netInv}
  $openDebt=$closeDebt;$openIC=$closeIC
 }
 $last=$rows[-1];[decimal]$termRev=$last.Revenue*((D '1')+$o.G);[decimal]$termEbit=$termRev*$margin[9]
 [decimal]$termNI=($termEbit-$last.CloseDebt*$interestRate[9])*((D '1')-$taxRate);[decimal]$termDA=$termRev*$da[9];[decimal]$termCap=$termRev*$capex[9]
 [decimal]$termWC=$termRev*$wc[9];[decimal]$termOther=$termRev*$other[9];[decimal]$termInv=$termCap-$termDA+$termWC+$termOther;[decimal]$termNB=$L*$termInv
 [decimal]$termCash=$termNI+$termDA-$termCap-$termWC-$termOther+$termNB;[decimal]$tv=$termCash/($r-$o.G);[decimal]$value=($pv+$tv/$factor+$excess)/$shares
 [decimal]$termNINoNB=($termEbit-$openDebt0*$interestRate[9])*((D '1')-$taxRate);[decimal]$termCashNoNB=$termNINoNB+$termDA-$termCap-$termWC-$termOther
 [decimal]$tvNoNB=$termCashNoNB/($r-$o.G);[decimal]$valueNoNB=($pvNoNB+$tvNoNB/$factor+$excess)/$shares
 [decimal]$lowR=$r-(D '0.01');[decimal]$highR=$r+(D '0.01');[decimal]$fLow=D '1';[decimal]$fHigh=D '1';[decimal]$pvLow=D '0';[decimal]$pvHigh=D '0'
 foreach($z in $rows){$fLow*=((D '1')+$lowR);$fHigh*=((D '1')+$highR);$pvLow+=$z.OwnerCash/$fLow;$pvHigh+=$z.OwnerCash/$fHigh}
 [decimal]$valueLowR=($pvLow+($termCash/($lowR-$o.G))/$fLow+$excess)/$shares;[decimal]$valueHighR=($pvHigh+($termCash/($highR-$o.G))/$fHigh+$excess)/$shares
 [decimal]$nopat=$termEbit*((D '1')-$taxRate);[decimal]$reinvRate=$termInv/$nopat
 $ronic=$null;$bsRonic=$null
 if([math]::Abs([double]$termInv)-gt 0.0000001){$ronic=$o.G/$reinvRate;$bsRonic=($nopat-$last.Revenue*$margin[9]*((D '1')-$taxRate))/$termInv}
 [pscustomobject]@{Rows=$rows;TerminalRevenue=$termRev;TerminalMargin=$margin[9];TerminalNI=$termNI;TerminalDA=$termDA;TerminalCapex=$termCap;TerminalWC=$termWC;TerminalOther=$termOther;TerminalNB=$termNB;TerminalCash=$termCash;TerminalNetInv=$termInv;ReinvRate=$reinvRate;RONIC=$ronic;BSRONIC=$bsRonic;PV10=$pv;TV=$tv;PVTV=$tv/$factor;Equity=$pv+$tv/$factor+$excess;Value=$value;ValueNoNB=$valueNoNB;ValueLowR=$valueLowR;ValueHighR=$valueHighR;BalanceMax=($rows|ForEach-Object{[math]::Abs([double]$_.EquityCheck)}|Measure-Object -Maximum).Maximum}
}

function Get-CorrectedRevenue([object]$o,[object[]]$original){
 $z=@();[decimal]$rev=$original[0].Revenue
 for($i=0;$i-lt 10;$i++){
  if($i-gt 0){$rev*=((D '1')+$o.CorrectGrowth[$i])}
  [decimal]$scale=$rev/$original[$i].Revenue
  $z += [pscustomobject]@{Business=$original[$i].Business*$scale;Consumer=$original[$i].Consumer*$scale;Mailchimp=$original[$i].Mailchimp*$scale;Revenue=$rev}
 }
 $z
}

function Get-BadPrefade([object]$o,[object]$main){
 [decimal]$termRev=$main.Rows[-1].Revenue*((D '1')+$o.G);[decimal]$termEbit=$termRev*$o.Margin[4]
 [decimal]$termNI=($termEbit-$main.Rows[-1].CloseDebt*$interestRate[9])*((D '1')-$taxRate);[decimal]$termDA=$termRev*$daRatio[4];[decimal]$termCap=$termRev*$o.Capex[4]
 [decimal]$termWC=$termRev*$o.WC[4];[decimal]$termOther=$termRev*$o.Other[4];[decimal]$termInv=$termCap-$termDA+$termWC+$termOther;[decimal]$termNB=$L*$termInv
 [decimal]$termCash=$termNI+$termDA-$termCap-$termWC-$termOther+$termNB;[decimal]$factor=D '1';1..10|ForEach-Object{$factor*=((D '1')+$r)}
 ($main.PV10+$termCash/($r-$o.G)/$factor+$excess)/$shares
}

function Get-FullPrefade([object]$o,[object[]]$original){
 [decimal]$g5=$original[4].Revenue/$original[3].Revenue-(D '1');$rev=@()
 for($i=0;$i-lt 10;$i++){
  if($i-lt 5){$rev+=$original[$i]}
  else{[decimal]$v=$rev[-1].Revenue*((D '1')+$g5);$rev += [pscustomobject]@{Business=D '0';Consumer=D '0';Mailchimp=D '0';Revenue=$v}}
 }
 [decimal[]]$m=@();[decimal[]]$c=@();[decimal[]]$w=@();[decimal[]]$oth=@();[decimal[]]$da=@()
 for($i=0;$i-lt 10;$i++){if($i-lt 5){$m+=$o.Margin[$i];$c+=$o.Capex[$i];$w+=$o.WC[$i];$oth+=$o.Other[$i];$da+=$daRatio[$i]}else{$m+=$o.Margin[4];$c+=$o.Capex[4];$w+=$o.WC[4];$oth+=$o.Other[4];$da+=$daRatio[4]}}
 Get-DCF $o $rev $m $c $w $oth $da
}

$audit=@();[decimal]$prob=D '0';[decimal]$weightedOriginal=D '0';[decimal]$weightedCorrected=D '0';[decimal]$weightedBadPF=D '0';[decimal]$weightedFullPF=D '0';[decimal]$weightedCorrectedFullPF=D '0'
foreach($o in $outcomes){
 $originalRev=Get-Revenue $o
 $original=Get-DCF $o $originalRev $o.Margin $o.Capex $o.WC $o.Other $daRatio
 $correctedRev=Get-CorrectedRevenue $o $originalRev
 $corrected=Get-DCF $o $correctedRev $o.Margin $o.Capex $o.WC $o.Other $daRatio
 [decimal]$bad=Get-BadPrefade $o $original
 $full=Get-FullPrefade $o $originalRev
 $correctedFull=Get-FullPrefade $o $correctedRev
 $audit += [pscustomobject]@{ID=$o.ID;Name=$o.Name;Prob=$o.Prob;Original=$original;Corrected=$corrected;BadPrefade=$bad;FullPrefade=$full.Value;CorrectedFullPrefade=$correctedFull.Value}
 $prob+=$o.Prob;$weightedOriginal+=$o.Prob*$original.Value;$weightedCorrected+=$o.Prob*$corrected.Value;$weightedBadPF+=$o.Prob*$bad;$weightedFullPF+=$o.Prob*$full.Value;$weightedCorrectedFullPF+=$o.Prob*$correctedFull.Value
}
if($prob-ne(D '1')){throw "probability=$prob"}

Write-Output "DECIMAL_TEST=$test RATE=$r PROBABILITY=$prob L=$L"
Write-Output "PER_BILLION_EXCESS_ASSETS=$(N $perBillionAssets) per share"
Write-Output "TTM"
$ttm|Format-Table -AutoSize|Out-String|Write-Output
Write-Output "SPV funded share: model=$(P $fundedShareModel) corrected=$(P $fundedShareCorrected)"
Write-Output "OWNER-FUNDED NOTES REINVESTMENT"
$loanHistory|Select-Object Year,NetAsset,NetFunding,OwnerFunded,@{n='OwnerPct';e={P $_.OwnerPct}}|Format-Table -AutoSize|Out-String|Write-Output
Write-Output "CORRECTED TTM BRIDGE: NI=4566 DA=846 capex=-221 WC=-4 other=-$ttmOtherReinvestment corporate-net-borrowing=+$ttmCorporateNetBorrowing owner-cash=$ttmOwnerCash"
foreach($a in $audit){
 Write-Output "`n$($a.ID) $($a.Name): original=$(N $a.Original.Value) corrected=$(N $a.Corrected.Value) effect=$(N ($a.Corrected.Value-$a.Original.Value)) noNB=$(N $a.Corrected.ValueNoNB)"
 Write-Output "original terminal rev=$(N $a.Original.TerminalRevenue) corrected terminal rev=$(N $a.Corrected.TerminalRevenue) corrected RONIC=$(P $a.Corrected.RONIC) BS=$(P $a.Corrected.BSRONIC) balance max=$($a.Corrected.BalanceMax)"
 Write-Output "corrected terminal: margin=$(P $a.Corrected.TerminalMargin) NI=$(N $a.Corrected.TerminalNI) DA=$(N $a.Corrected.TerminalDA) capex=$(N $a.Corrected.TerminalCapex) WC=$(N $a.Corrected.TerminalWC) other=$(N $a.Corrected.TerminalOther) netInv=$(N $a.Corrected.TerminalNetInv) NB=$(N $a.Corrected.TerminalNB) ownerCash=$(N $a.Corrected.TerminalCash) reinvest=$(P $a.Corrected.ReinvRate)"
 Write-Output "valuation: PV10=$(N $a.Corrected.PV10) TV=$(N $a.Corrected.TV) PVTV=$(N $a.Corrected.PVTV) excess=$(N $excess) equity=$(N $a.Corrected.Equity)"
 Write-Output "rate sensitivity: r-100=$(N $a.Corrected.ValueLowR) r+100=$(N $a.Corrected.ValueHighR)"
 Write-Output "bad pre-fade=$(N $a.BadPrefade) full pre-fade=$(N $a.FullPrefade) sensitivity correction=$(N ($a.FullPrefade-$a.BadPrefade))"
 Write-Output "full pre-fade on corrected path=$(N $a.CorrectedFullPrefade)"
 $a.Corrected.Rows|Select-Object Period,@{n='Revenue';e={N $_.Revenue}},@{n='Growth';e={if($_.Growth-eq$null){'-'}else{P $_.Growth}}},@{n='Margin';e={P $_.Margin}},@{n='NI';e={N $_.NI}},@{n='DA';e={N $_.DA}},@{n='Capex';e={N $_.Capex}},@{n='WC';e={N $_.WC}},@{n='Other';e={N $_.Other}},@{n='NB';e={N $_.NB}},@{n='OwnerCash';e={N $_.OwnerCash}}|Format-Table -AutoSize|Out-String|Write-Output
}
Write-Output "WEIGHTED original=$(N $weightedOriginal) corrected=$(N $weightedCorrected) effect=$(N ($weightedCorrected-$weightedOriginal))"
Write-Output "WEIGHTED pre-fade bad=$(N $weightedBadPF) full=$(N $weightedFullPF) correction=$(N ($weightedFullPF-$weightedBadPF))"
Write-Output "WEIGHTED full pre-fade on corrected path=$(N $weightedCorrectedFullPF)"
[decimal]$weightedLowR=D '0';[decimal]$weightedHighR=D '0';foreach($a in $audit){$weightedLowR+=$a.Prob*$a.Corrected.ValueLowR;$weightedHighR+=$a.Prob*$a.Corrected.ValueHighR};Write-Output "WEIGHTED rate sensitivity: r-100=$(N $weightedLowR) r+100=$(N $weightedHighR)"
Write-Output "PERIOD-1 TESTS"
[decimal]$fy27GuideMid=D '23395.5';[decimal]$q4RevenueRunRate=D '17416';[decimal]$fy27MarginMid=(D '7449')/$fy27GuideMid;[decimal]$q4NormalizedMargin=(D '768')/(D '4354');[decimal]$q4CapexRunRate=D '154';[decimal]$q4DARunRate=D '872'
foreach($a in $audit){$p1=$a.Corrected.Rows[0];Write-Output "$($a.ID): rev=$(N $p1.Revenue), vs-guide=$(P ($p1.Revenue/$fy27GuideMid-(D '1'))), vs-Q4-run=$(P ($p1.Revenue/$q4RevenueRunRate-(D '1'))); margin=$(P $p1.Margin), guide=$(P $fy27MarginMid), Q4norm=$(P $q4NormalizedMargin); capex=$(N $p1.Capex), Q4run=$q4CapexRunRate; DA=$(N $p1.DA), Q4run=$q4DARunRate"}
Write-Output "COMPACT CORRECTED ROWS"
$inv=[Globalization.CultureInfo]::InvariantCulture
foreach($a in $audit){foreach($z in $a.Corrected.Rows){$gs='-';if($z.Growth-ne$null){$gs=$z.Growth.ToString('0.0000',$inv)};Write-Output ("ROW|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $a.ID,$z.Period,$z.Revenue.ToString('0.00',$inv),$gs,$z.Margin.ToString('0.0000',$inv),$z.NI.ToString('0.00',$inv),$z.DA.ToString('0.00',$inv),$z.Capex.ToString('0.00',$inv),$z.WC.ToString('0.00',$inv),$z.Other.ToString('0.00',$inv),$z.NB.ToString('0.00',$inv),$z.OwnerCash.ToString('0.00',$inv))}}
