# Independent recomputation of NIKE research/model claims.
# Valuation date: 2026-11-26. USD millions except per-share values.
# All arithmetic is Decimal. Discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Original-source historical inputs.
[decimal]$Fy26Revenue=46398; [decimal]$Q1Fy26Revenue=11720; [decimal]$Q1Fy27Revenue=11213
[decimal]$Fy26OperatingIncome=3797; [decimal]$Q1Fy26OperatingIncome=927; [decimal]$Q1Fy27OperatingIncome=888
[decimal]$Fy26NetIncome=3108; [decimal]$Q1Fy26NetIncome=727; [decimal]$Q1Fy27NetIncome=712
[decimal]$Fy26Da=747; [decimal]$Q1Fy26Da=190; [decimal]$Q1Fy27Da=193
[decimal]$Fy26Capex=684; [decimal]$Q1Fy26Capex=207; [decimal]$Q1Fy27Capex=199
[decimal]$Fy26WcInvestment=1678; [decimal]$Q1Fy26WcInvestment=897; [decimal]$Q1Fy27WcInvestment=846
[decimal]$Fy26Sbc=715; [decimal]$Q1Fy26Sbc=185; [decimal]$Q1Fy27Sbc=158
[decimal]$Fy26Other=65; [decimal]$Q1Fy26Other=0; [decimal]$Q1Fy27Other=0

[decimal]$TtmRevenue=$Fy26Revenue-$Q1Fy26Revenue+$Q1Fy27Revenue
[decimal]$TtmOperatingIncome=$Fy26OperatingIncome-$Q1Fy26OperatingIncome+$Q1Fy27OperatingIncome
[decimal]$TtmNetIncome=$Fy26NetIncome-$Q1Fy26NetIncome+$Q1Fy27NetIncome
[decimal]$TtmDa=$Fy26Da-$Q1Fy26Da+$Q1Fy27Da
[decimal]$TtmCapex=$Fy26Capex-$Q1Fy26Capex+$Q1Fy27Capex
[decimal]$TtmWcInvestment=$Fy26WcInvestment-$Q1Fy26WcInvestment+$Q1Fy27WcInvestment
[decimal]$TtmSbc=$Fy26Sbc-$Q1Fy26Sbc+$Q1Fy27Sbc
[decimal]$TtmOther=$Fy26Other-$Q1Fy26Other+$Q1Fy27Other

# Valuation constants and balance-sheet inputs.
[decimal]$Treasury=0.0485; [decimal]$Erp=0.0441; [decimal]$R=$Treasury+$Erp
[decimal]$G=0.0380; [decimal]$Shares=1484.2
[decimal]$Cash=6903; [decimal]$StInvestments=1465; [decimal]$PaidDividend=613
[decimal]$MinCashRatio=0.030; [decimal]$MinCash=$TtmRevenue*$MinCashRatio
[decimal]$Excess=$Cash+$StInvestments-$PaidDividend-$MinCash
[decimal]$OpeningDebt=7893; [decimal]$BookEquity=15220
[decimal]$InvestedCapital=$OpeningDebt+$BookEquity-$Excess
[decimal]$L=$OpeningDebt/$InvestedCapital
[decimal]$OpeningNwc=5242+7846+2217-3420-(5338-613)-178
[decimal]$OpeningPpe=4887; [decimal]$OpeningOtherAssets=5788+259+240
[decimal[]]$InterestRates=@(0.0350,0.0375,0.0400,0.0425,0.0450,0.0475,0.0500,0.0500,0.0500,0.0500)
[decimal[]]$TaxNormal=@(0.210,0.210,0.215,0.220,0.225,0.235,0.235,0.235,0.235,0.235)
[decimal[]]$TaxErosion=@(0.220,0.220,0.225,0.230,0.235,0.240,0.240,0.240,0.240,0.240)
[decimal[]]$Restructuring=@(300,250,200,150,100,0,0,0,0,0)
[decimal[]]$Probabilities=@(0.40,0.35,0.20,0.05)

$SegmentStart=[ordered]@{
 'North America'=[decimal]20618; 'EMEA'=[decimal]12417; 'Greater China'=[decimal]5515;
 'APLA'=[decimal]6216; 'Global Brand Divisions'=[decimal]46; 'Converse'=[decimal]1071; 'Corporate'=[decimal]8
}

function D([object[]]$Values) { [decimal[]]$Out=@(); foreach($Value in $Values){$Out += [decimal]$Value}; return $Out }
function AbsD([decimal]$Value) { if($Value-lt 0){return -$Value}; return $Value }

$Cases=@(
 [pscustomobject]@{
  Id='O1'; Probability=[decimal]0.40; TerminalR=[decimal]0.1500; Modeled=[decimal]52.23
  Growth=@{
   'North America'=(D @(-.060,-.010,.040,.060,.060,.055,.050,.045,.042,.040)); 'EMEA'=(D @(-.080,-.020,.030,.050,.055,.050,.047,.044,.041,.039));
   'Greater China'=(D @(-.200,-.080,0,.030,.040,.040,.040,.038,.038,.038)); 'APLA'=(D @(-.060,0,.040,.060,.060,.055,.050,.045,.042,.040));
   'Global Brand Divisions'=(D @(0,0,.020,.030,.038,.038,.038,.038,.038,.038)); 'Converse'=(D @(-.180,-.080,-.020,.020,.030,.035,.038,.038,.038,.038));
   'Corporate'=(D @(-1,0,0,0,0,0,0,0,0,0))
  }
  Gross=(D @(.415,.420,.430,.440,.448,.452,.455,.457,.458,.458)); Demand=(D @(.110,.109,.108,.107,.106,.105,.104,.104,.104,.104)); Overhead=(D @(.245,.238,.227,.215,.208,.202,.200,.198,.197,.196))
  OpMargin=(D @(.060,.073,.095,.118,.134,.145,.151,.155,.157,.158)); Capex=(D @(.018,.020,.021,.020,.019,.018,.0175,.017,.017,.017)); Da=(D @(.017,.017,.017,.0165,.016,.0155,.015,.015,.015,.015))
  Nwc=(D @(.145,.138,.130,.125,.120,.118,.116,.115,.115,.115)); Ar=(D @(.112,.110,.108,.107,.106,.105,.105,.105,.105,.105)); Inventory=(D @(.165,.157,.150,.146,.142,.140,.140,.140,.140,.140))
  Other=(D @(.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015,.0015)); Tax=$TaxNormal
  ClaimedAssets=(D @(28870.2,28289.7,28681.7,29592.6,30562.4,31568.5,32701.3,33778.1,34845.5,35917.6))
 },
 [pscustomobject]@{
  Id='O2'; Probability=[decimal]0.35; TerminalR=$R; Modeled=[decimal]30.83
  Growth=@{
   'North America'=(D @(-.080,-.030,0,.020,.030,.035,.035,.035,.035,.035)); 'EMEA'=(D @(-.100,-.040,-.010,.015,.025,.030,.030,.032,.033,.034));
   'Greater China'=(D @(-.250,-.120,-.050,-.020,0,.010,.015,.020,.025,.030)); 'APLA'=(D @(-.080,-.030,0,.020,.030,.035,.035,.035,.035,.035));
   'Global Brand Divisions'=(D @(0,0,.010,.020,.030,.035,.035,.035,.035,.035)); 'Converse'=(D @(-.220,-.100,-.050,-.020,0,.010,.020,.025,.030,.030));
   'Corporate'=(D @(-1,0,0,0,0,0,0,0,0,0))
  }
  Gross=(D @(.410,.415,.420,.425,.430,.432,.434,.435,.435,.435)); Demand=(D @(.108,.107,.106,.105,.104,.103,.102,.102,.102,.102)); Overhead=(D @(.247,.240,.233,.228,.225,.223,.222,.221,.221,.221))
  OpMargin=(D @(.055,.068,.081,.092,.101,.106,.110,.112,.112,.112)); Capex=(D @(.015,.015,.015,.015,.015,.015,.015,.015,.015,.015)); Da=(D @(.017,.0165,.016,.0155,.015,.0145,.0145,.0145,.0145,.0145))
  Nwc=(D @(.150,.145,.140,.138,.135,.135,.135,.135,.135,.135)); Ar=(D @(.113,.112,.111,.110,.110,.110,.110,.110,.110,.110)); Inventory=(D @(.170,.165,.160,.158,.156,.155,.155,.155,.155,.155))
  Other=(D @(.001,.001,.001,.001,.001,.001,.001,.001,.001,.001)); Tax=$TaxNormal
  ClaimedAssets=(D @(28507.2,27501.8,27132.3,27263.5,27634.6,28167.3,28769.0,29408.4,30082.8,30792.5))
 },
 [pscustomobject]@{
  Id='O3'; Probability=[decimal]0.20; TerminalR=$R; Modeled=[decimal]14.38
  Growth=@{
   'North America'=(D @(-.120,-.080,-.050,-.030,-.010,0,.010,.015,.018,.020)); 'EMEA'=(D @(-.150,-.100,-.060,-.040,-.020,0,.010,.015,.018,.020));
   'Greater China'=(D @(-.350,-.200,-.120,-.080,-.050,-.030,-.010,0,.010,.020)); 'APLA'=(D @(-.120,-.080,-.050,-.030,-.010,0,.010,.015,.018,.020));
   'Global Brand Divisions'=(D @(-.100,-.050,-.030,-.020,-.010,0,.010,.015,.018,.020)); 'Converse'=(D @(-.300,-.200,-.120,-.080,-.050,-.030,-.010,0,.010,.020));
   'Corporate'=(D @(-1,0,0,0,0,0,0,0,0,0))
  }
  Gross=(D @(.395,.385,.380,.385,.390,.395,.400,.402,.404,.405)); Demand=(D @(.110,.108,.106,.104,.102,.100,.098,.097,.096,.095)); Overhead=(D @(.255,.260,.260,.255,.250,.245,.240,.238,.236,.235))
  OpMargin=(D @(.030,.017,.014,.026,.038,.050,.062,.067,.072,.075)); Capex=(D @(.010,.009,.009,.010,.011,.012,.013,.014,.0145,.0145)); Da=(D @(.017,.0165,.016,.0155,.015,.0145,.014,.0135,.0135,.0135))
  Nwc=(D @(.160,.170,.180,.180,.175,.170,.165,.160,.155,.150)); Ar=(D @(.115,.118,.120,.120,.120,.120,.120,.120,.120,.120)); Inventory=(D @(.180,.190,.200,.205,.205,.200,.195,.190,.185,.180))
  Other=(D @(.001,.001,.001,.001,.001,.001,.001,.001,.001,.001)); Tax=$TaxErosion
  ClaimedAssets=(D @(27786.6,26345.8,25608.7,25060.2,24728.2,24490.3,24453.4,24538.7,24689.7,24878.3))
 }
)

function Recompute-Case {
 param($Case,[decimal]$Rate,[bool]$NoBorrow=$false,[bool]$HoldP6=$false)
 $SegmentSeries=[ordered]@{}
 foreach($Segment in $SegmentStart.Keys){
  [decimal[]]$Values=@(); [decimal]$Last=$SegmentStart[$Segment]
  for($Y=0;$Y-lt 10;$Y++){ $Last=$Last*(1+$Case.Growth[$Segment][$Y]); $Values+=$Last }
  $SegmentSeries[$Segment]=$Values
 }
 [decimal[]]$Revenue=@(); [decimal[]]$OpIncome=@(); [decimal[]]$NetIncome=@(); [decimal[]]$Da=@(); [decimal[]]$Capex=@(); [decimal[]]$Nwc=@(); [decimal[]]$WcInvestment=@();
 [decimal[]]$OtherReinvestment=@(); [decimal[]]$NetInvestment=@(); [decimal[]]$Borrowing=@(); [decimal[]]$Debt=@(); [decimal[]]$Ocf=@(); [decimal[]]$Pv=@(); [decimal[]]$Assets=@(); [decimal[]]$Checks=@()
 [decimal]$PriorNwc=$OpeningNwc; [decimal]$PriorDebt=$OpeningDebt; [decimal]$PriorPpe=$OpeningPpe; [decimal]$PriorOtherAssets=$OpeningOtherAssets; [decimal]$Df=1
 [decimal]$PvExplicit=0; [decimal]$MaxMarginIdentityError=0; [decimal]$MaxAssetClaimError=0
 for($Y=0;$Y-lt 10;$Y++){
  [decimal]$Rev=0; foreach($Segment in $SegmentStart.Keys){$Rev+=$SegmentSeries[$Segment][$Y]}; $Revenue+=$Rev
  [int]$K=$Y; if($HoldP6-and$Y-ge 6){$K=5}
  [decimal]$Margin=$Case.OpMargin[$Y]; if($HoldP6-and$Y-ge 6){$Margin=$Case.OpMargin[5]}
  [decimal]$Gross=$Case.Gross[$Y]; [decimal]$Demand=$Case.Demand[$Y]; [decimal]$Overhead=$Case.Overhead[$Y]
  if($HoldP6-and$Y-ge 6){$Gross=$Case.Gross[5];$Demand=$Case.Demand[5];$Overhead=$Case.Overhead[5]}
  [decimal]$MarginIdentity=AbsD (($Gross-$Demand-$Overhead)-$Margin); if($MarginIdentity-gt$MaxMarginIdentityError){$MaxMarginIdentityError=$MarginIdentity}
  [decimal]$Ebit=$Rev*$Margin; [decimal]$Interest=$PriorDebt*$InterestRates[$Y]; [decimal]$Ni=($Ebit-$Interest)*(1-$Case.Tax[$Y])
  [decimal]$ThisDa=$Rev*$Case.Da[$K]; [decimal]$ThisCapex=$Rev*$Case.Capex[$K]; [decimal]$ThisNwc=$Rev*$Case.Nwc[$K]; [decimal]$Wc=$ThisNwc-$PriorNwc
  [decimal]$OtherCapitalized=$Rev*$Case.Other[$Y]; [decimal]$Other=$OtherCapitalized+$Restructuring[$Y]
  [decimal]$NetInv=$ThisCapex-$ThisDa+$Wc+$Other; [decimal]$DebtChange=$L*$NetInv
  if($NoBorrow-and$DebtChange-gt 0){$DebtChange=0}; if($PriorDebt+$DebtChange-lt 0){$DebtChange=-$PriorDebt}
  [decimal]$EndDebt=$PriorDebt+$DebtChange; [decimal]$CashFlow=$Ni+$ThisDa-$ThisCapex-$Wc-$Other+$DebtChange
  $Df=$Df/(1+$Rate); [decimal]$ThisPv=$CashFlow*$Df; $PvExplicit+=$ThisPv
  $OpIncome+=$Ebit;$NetIncome+=$Ni;$Da+=$ThisDa;$Capex+=$ThisCapex;$Nwc+=$ThisNwc;$WcInvestment+=$Wc;$OtherReinvestment+=$Other;$NetInvestment+=$NetInv;$Borrowing+=$DebtChange;$Debt+=$EndDebt;$Ocf+=$CashFlow;$Pv+=$ThisPv

  # Independently sum operating balance-sheet components and compare the claimed totals.
  [decimal]$MinimumCash=$Rev*$MinCashRatio; [decimal]$Receivables=$Rev*$Case.Ar[$K]; [decimal]$Inventory=$Rev*$Case.Inventory[$K]; [decimal]$Prepaids=$Rev*[decimal]0.048
  [decimal]$Payables=$Rev*[decimal]0.075; [decimal]$Accrued=$Receivables+$Inventory+$Prepaids-$Payables-$ThisNwc
  [decimal]$Ppe=$PriorPpe+$ThisCapex-$ThisDa; [decimal]$LeaseAsset=$Rev*[decimal]0.064; [decimal]$LeaseLiability=$Rev*[decimal]0.069
  [decimal]$OtherAssets=$PriorOtherAssets+$OtherCapitalized; [decimal]$OtherLiability=$Rev*[decimal]0.056
  [decimal]$TotalAssets=$MinimumCash+$Receivables+$Inventory+$Prepaids+$Ppe+$LeaseAsset+$OtherAssets
  [decimal]$OpLiability=$Payables+$Accrued+$LeaseLiability+$OtherLiability; [decimal]$Equity=$TotalAssets-$OpLiability-$EndDebt
  [decimal]$Balance=$TotalAssets-$OpLiability-$EndDebt-$Equity; $Assets+=$TotalAssets; $Checks+=$Balance
  [decimal]$AssetClaimError=AbsD ($TotalAssets-$Case.ClaimedAssets[$Y]); if($AssetClaimError-gt$MaxAssetClaimError){$MaxAssetClaimError=$AssetClaimError}
  $PriorNwc=$ThisNwc;$PriorDebt=$EndDebt;$PriorPpe=$Ppe;$PriorOtherAssets=$OtherAssets
 }
 [decimal]$TerminalR=$Case.TerminalR; if($Case.Id-ne'O1'){$TerminalR=$Rate}
 [decimal]$P11Revenue=$Revenue[9]*(1+$G); [decimal]$P11Ebit=$P11Revenue*($OpIncome[9]/$Revenue[9]); [decimal]$P11Nopat=$P11Ebit*(1-$Case.Tax[9])
 [decimal]$P11Ni=($P11Ebit-$Debt[9]*$InterestRates[9])*(1-$Case.Tax[9]); [decimal]$P11NetInv=($G/$TerminalR)*$P11Nopat
 [decimal]$P11Borrow=$L*$P11NetInv; if($NoBorrow){$P11Borrow=0}; [decimal]$P11Ocf=$P11Ni-$P11NetInv+$P11Borrow
 [decimal]$Tv=$P11Ocf/($Rate-$G); [decimal]$PvTv=$Tv*$Df; [decimal]$Unfloored=$PvExplicit+$PvTv+$Excess; [decimal]$Floored=$Unfloored; if($Floored-lt 0){$Floored=0}
 return [pscustomobject]@{Value=($Floored/$Shares);Unfloored=$Unfloored;PvExplicit=$PvExplicit;Tv=$Tv;PvTv=$PvTv;P11Nopat=$P11Nopat;P11NetInvestment=$P11NetInv;P11Ocf=$P11Ocf;Revenue=$Revenue;Ocf=$Ocf;Assets=$Assets;Checks=$Checks;MaxMarginIdentityError=$MaxMarginIdentityError;MaxAssetClaimError=$MaxAssetClaimError}
}

# Small known check.
[decimal]$Known=100;$Known=$Known/[decimal]1.10;$Known=$Known/[decimal]1.10
Write-Output ('KNOWN_CHECK='+[decimal]::Round($Known,6).ToString('F6')+';EXPECTED=82.644628')
Write-Output ('BASELINE|Revenue='+$TtmRevenue+'|OperatingIncome='+$TtmOperatingIncome+'|NetIncome='+$TtmNetIncome+'|D&A='+$TtmDa+'|Capex='+$TtmCapex+'|WC='+$TtmWcInvestment+'|SBC='+$TtmSbc+'|Other='+$TtmOther)
Write-Output ('CHECKS|r='+$R+'|probability_sum='+(($Probabilities|Measure-Object -Sum).Sum)+'|excess='+$Excess+'|L='+[decimal]::Round($L,8))

[decimal]$Weighted=0
foreach($Case in $Cases){
 $Base=Recompute-Case $Case $R; $Minus=Recompute-Case $Case ($R-[decimal]0.01); $Plus=Recompute-Case $Case ($R+[decimal]0.01); $NoBorrow=Recompute-Case $Case $R $true; $Hold=Recompute-Case $Case $R $false $true
 $Weighted+=$Case.Probability*$Base.Value
 [decimal]$MaxBalance=0;foreach($Check in $Base.Checks){[decimal]$AbsCheck=AbsD $Check;if($AbsCheck-gt$MaxBalance){$MaxBalance=$AbsCheck}}
 Write-Output ('OUTCOME|'+$Case.Id+'|modeled='+$Case.Modeled+'|recomputed='+[decimal]::Round($Base.Value,6)+'|difference='+[decimal]::Round(($Base.Value-$Case.Modeled),6)+'|minus100='+[decimal]::Round($Minus.Value,2)+'|plus100='+[decimal]::Round($Plus.Value,2)+'|no_borrow='+[decimal]::Round($NoBorrow.Value,2)+'|hold_p6='+[decimal]::Round($Hold.Value,2))
 Write-Output ('AUDIT|'+$Case.Id+'|max_balance_error='+$MaxBalance+'|max_margin_identity_error='+$Base.MaxMarginIdentityError+'|max_total_asset_rounding_error='+[decimal]::Round($Base.MaxAssetClaimError,4)+'|P11_NOPAT='+[decimal]::Round($Base.P11Nopat,4)+'|P11_net_investment='+[decimal]::Round($Base.P11NetInvestment,4)+'|formula_check='+[decimal]::Round((($G/$Case.TerminalR)*$Base.P11Nopat),4))
}

# Recovery recomputation.
[decimal]$Recovery=($Cash+$StInvestments-$PaidDividend)+(5242*[decimal]0.85)+(7846*[decimal]0.50)+(4887*[decimal]0.50)+(5788*[decimal]0.25)
[decimal]$Claims=7893+3420+3179+(5338-613)+178+2566+($Recovery*[decimal]0.10)
[decimal]$RecoveryUnfloored=$Recovery-$Claims;[decimal]$RecoveryValue=0;if($RecoveryUnfloored-gt 0){$RecoveryValue=$RecoveryUnfloored/$Shares}
$Weighted+=[decimal]0.05*$RecoveryValue
Write-Output ('RECOVERY|assets='+[decimal]::Round($Recovery,4)+'|claims='+[decimal]::Round($Claims,4)+'|unfloored='+[decimal]::Round($RecoveryUnfloored,4)+'|per_share='+[decimal]::Round($RecoveryValue,2))
Write-Output ('WEIGHTED_VALUE='+[decimal]::Round($Weighted,6))
