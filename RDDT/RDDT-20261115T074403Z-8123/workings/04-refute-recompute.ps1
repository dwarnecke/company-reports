# Independent refutation/recomputation of the RDDT research, weigh and model stages.
# Valuation date: 2026-11-15. USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]$Value }
function A([string[]]$Values) { [decimal[]]$Result=@(); foreach($Value in $Values){$Result += D $Value}; $Result }
function F([decimal]$Value,[int]$Places=6){$Value.ToString("N$Places",[Globalization.CultureInfo]::InvariantCulture)}

# Arithmetic check, rate and independently re-entered filing facts.
$Known=(D '7')/(D '8')
$Treasury=(D '5.15')/(D '100')
$Erp=(D '4.41')/(D '100')
$R=$Treasury+$Erp
$Shares=D '206.3'

$FyRevenue=D '2202.506'; $YtdRevenue=D '2363.273'; $PriorYtdRevenue=D '1476.899'
$FyNetIncome=D '529.721'; $YtdNetIncome=D '740.093'; $PriorYtdNetIncome=D '278.118'
$FyDa=D '15.948'; $YtdDa=D '12.728'; $PriorYtdDa=D '11.797'
$FyCapex=D '6.706'; $YtdCapex=D '3.453'; $PriorYtdCapex=D '3.542'
$FyWc=D '169.581'
$YtdWc=(D '139.278')+(D '26.020')-(D '44.964')-(D '14.611')
$PriorYtdWc=(D '138.754')+(D '23.424')-(D '26.940')-(D '33.963')
$TtmRevenue=$FyRevenue+$YtdRevenue-$PriorYtdRevenue
$TtmNetIncome=$FyNetIncome+$YtdNetIncome-$PriorYtdNetIncome
$TtmDa=$FyDa+$YtdDa-$PriorYtdDa
$TtmCapex=$FyCapex+$YtdCapex-$PriorYtdCapex
$TtmWc=$FyWc+$YtdWc-$PriorYtdWc
$TtmOwnerCash=$TtmNetIncome+$TtmDa-$TtmCapex-$TtmWc
$BaseAd=D '2923.014'; $BaseOther=$TtmRevenue-$BaseAd

# Opening operating balance sheet, independently reconstructed from the 10-Q.
$BaseNwc=(D '730.083')+(D '93.009')-(D '110.246')-(D '238.598')
$BaseFixed=(D '11.489')+(D '28.030')+(D '10.086')+(D '42.174')+(D '13.726')-(D '8.364')-(D '23.045')-(D '0.068')
$OpeningOperatingCash=D '600'
$BaseInvestedCapital=$OpeningOperatingCash+$BaseNwc+$BaseFixed
$Debt=D '0'; $L=$Debt/$BaseInvestedCapital

# The research-stage $600m operating-cash judgment equaled this share of TTM
# cash operating costs. R2 carries that same coverage ratio forward.
$TtmCosts=D '2180.838'; $TtmSbc=D '385.772'
$CashOperatingCosts=$TtmCosts-$TtmSbc-$TtmDa
$CashCoverageRatio=$OpeningOperatingCash/$CashOperatingCosts
$CashCoverageMonths=$CashCoverageRatio*(D '12')

# Rebuild valuation-date excess assets from the model's stated inputs.
$ReportedExcess=D '2433.432'
$Q4Revenue=D '1015'; $Q4AdjEbitda=D '495'; $Q3SbcPayroll=D '136.419'; $Q3Revenue=D '894.957'
$Q4Da=$Q4Revenue*(D '0.005'); $Q4Capex=$Q4Revenue*(D '0.0035')
$Q4Wc=($Q4Revenue-(D '725.607'))*(D '0.16')
$Q4OpIncome=$Q4AdjEbitda-$Q4Revenue*($Q3SbcPayroll/$Q3Revenue)-$Q4Da
$Q4Tax=$Q4OpIncome*(D '0.05')
$Q4OwnerCash=($Q4OpIncome-$Q4Tax)+$Q4Da-$Q4Capex-$Q4Wc
$Excess=$ReportedExcess+$Q4OwnerCash/(D '2')

$Q1=D '663.411'; $Q2=D '804.905'; $Q3=D '894.957'; $HalfQ4=$Q4Revenue/(D '2')
$NormalTax=D '0.24'

$Scenarios=@(
 [ordered]@{Id='O1';Name='Direct Destination';Probability=(D '0.34');Q=(A @('0.35','0.30','0.26','0.22'));P1Other=(D '190');
 Vol=(A @('0.14','0.08','0.07','0.06','0.05','0.06','0.05','0.04','0.035','0.03')); Price=(A @('0','0.05','0.04','0.03','0.025','0.04','0.04','0.04','0.035','0.03')); OtherGrowth=(A @('0','0.10','0.08','0.06','0.05','0.06','0.05','0.05','0.04','0.04'));
 Gross=(A @('0.915','0.917','0.919','0.920','0.921','0.922','0.923','0.924','0.925','0.925')); Op=(A @('0.300','0.330','0.350','0.370','0.380','0.380','0.382','0.384','0.385','0.385')); Tax=(A @('0.05','0.12','0.18','0.22','0.24','0.24','0.24','0.24','0.24','0.24')); Sbc=(A @('0.150','0.130','0.120','0.110','0.100','0.100','0.095','0.095','0.090','0.090')); Da=(A @('0.0055','0.0054','0.0053','0.0052','0.0051','0.0050','0.0050','0.0050','0.0050','0.0050')); Capex=(A @('0.0035','0.0038','0.0040','0.0042','0.0045','0.0047','0.0049','0.0051','0.0053','0.0055')); Wc=(D '0.16');G=(D '0.04');PreFade=6;Y1To5=(D '0.15');Y6To10=(D '0.08');TargetM5=(D '0.27');TargetM10=(D '0.28');Stated=(D '158.89')},
 [ordered]@{Id='O2';Name='Search Symbiosis';Probability=(D '0.31');Q=(A @('0.20','0.16','0.12','0.10'));P1Other=(D '175');
 Vol=(A @('0.05','0.03','0.025','0.02','0.015','0.015','0.015','0.01','0.01','0.01')); Price=(A @('0','0.05','0.045','0.04','0.035','0.035','0.035','0.035','0.035','0.035')); OtherGrowth=(A @('0','0.05','0.04','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
 Gross=(A @('0.912','0.912','0.913','0.913','0.914','0.914','0.914','0.915','0.915','0.915')); Op=(A @('0.290','0.290','0.290','0.290','0.290','0.292','0.294','0.296','0.298','0.300')); Tax=(A @('0.05','0.10','0.15','0.20','0.23','0.24','0.24','0.24','0.24','0.24')); Sbc=(A @('0.150','0.140','0.130','0.120','0.115','0.110','0.105','0.105','0.100','0.100')); Da=(A @('0.0055','0.0054','0.0053','0.0052','0.0051','0.0050','0.0050','0.0050','0.0050','0.0050')); Capex=(A @('0.0035','0.0037','0.0039','0.0041','0.0043','0.0045','0.0047','0.0048','0.0049','0.0050')); Wc=(D '0.15');G=(D '0.03');PreFade=5;Y1To5=(D '0.09');Y6To10=(D '0.05');TargetM5=(D '0.21');TargetM10=(D '0.22');Stated=(D '87.65')},
 [ordered]@{Id='O3';Name='Data Utility';Probability=(D '0.11');Q=(A @('0.40','0.35','0.30','0.28'));P1Other=(D '280');
 Vol=(A @('0.12','0.08','0.07','0.06','0.05','0.05','0.04','0.035','0.03','0.025')); Price=(A @('0','0.0556','0.0467','0.0377','0.0286','0.05','0.05','0.045','0.035','0.035')); OtherGrowth=(A @('0','0.50','0.45','0.40','0.35','0.25','0.20','0.15','0.10','0.06'));
 Gross=(A @('0.920','0.923','0.927','0.930','0.932','0.934','0.936','0.938','0.940','0.940')); Op=(A @('0.310','0.340','0.370','0.400','0.420','0.430','0.435','0.435','0.435','0.435')); Tax=(A @('0.08','0.15','0.20','0.24','0.24','0.24','0.24','0.24','0.24','0.24')); Sbc=(A @('0.150','0.130','0.110','0.100','0.090','0.085','0.080','0.080','0.080','0.080')); Da=(A @('0.0060','0.0059','0.0058','0.0057','0.0056','0.0055','0.0055','0.0055','0.0055','0.0055')); Capex=(A @('0.0040','0.0043','0.0046','0.0050','0.0054','0.0058','0.0062','0.0065','0.0068','0.0070')); Wc=(D '0.16');G=(D '0.04');PreFade=5;Y1To5=(D '0.17');Y6To10=(D '0.10');TargetM5=(D '0.30');TargetM10=(D '0.32');Stated=(D '211.39')},
 [ordered]@{Id='O4';Name='Extracted Forum';Probability=(D '0.24');Q=(A @('0.05','0','-0.05','-0.08'));P1Other=(D '100');
 Vol=(A @('-0.05','-0.08','-0.06','-0.04','0','0.01','0.015','0.02','0.02','0.02')); Price=(A @('0','0.02','0.02','0.02','0.01','0.01','0.01','0.01','0.01','0.01')); OtherGrowth=(A @('0','-0.40','-0.20','0','0.02','0.02','0.02','0.02','0.02','0.02'));
 Gross=(A @('0.900','0.895','0.890','0.880','0.870','0.870','0.872','0.875','0.880','0.880')); Op=(A @('0.230','0.150','0.100','0.070','0.085','0.100','0.115','0.125','0.132','0.135')); Tax=(A @('0','0','0','0.05','0.10','0.15','0.20','0.22','0.23','0.24')); Sbc=(A @('0.150','0.140','0.130','0.120','0.110','0.100','0.090','0.090','0.090','0.090')); Da=(A @('0.0055','0.0052','0.0049','0.0046','0.0043','0.0040','0.0038','0.0036','0.0035','0.0035')); Capex=(A @('0.0020','0.0018','0.0018','0.0020','0.0024','0.0027','0.0030','0.0032','0.0034','0.0035')); Wc=(D '0.10');G=(D '0.025');PreFade=5;Y1To5=$null;Y6To10=(D '0.03');First3=(D '-0.04');Y4To5=(D '0.02');TargetM5=(D '0.07');TargetM10=(D '0.10');Stated=(D '33.23')}
)

function Compound([decimal]$Value,[decimal]$Rate,[int]$Periods){$Out=$Value;1..$Periods|ForEach-Object{$Out=$Out*((D '1')+$Rate)};$Out}

function Get-Targets($S){
 if($S.Id -eq 'O4'){$Y5=Compound (Compound $TtmRevenue ([decimal]$S.First3) 3) ([decimal]$S.Y4To5) 2}else{$Y5=Compound $TtmRevenue ([decimal]$S.Y1To5) 5}
 $Y10=Compound $Y5 ([decimal]$S.Y6To10) 5
 [ordered]@{Y5=$Y5;Y10=$Y10}
}

function Get-UnscaledRevenue($S){
 $P1=$HalfQ4+$Q1*((D '1')+$S.Q[0])+$Q2*((D '1')+$S.Q[1])+$Q3*((D '1')+$S.Q[2])+($Q4Revenue*((D '1')+$S.Q[3])/(D '2'))
 [decimal[]]$Ad=@();[decimal[]]$Other=@();[decimal[]]$Total=@()
 $Ad1=$P1-[decimal]$S.P1Other
 $S.Price[0]=(($Ad1/$BaseAd)/((D '1')+$S.Vol[0]))-(D '1')
 for($I=0;$I -lt 10;$I++){
  if($I -eq 0){$A1=$Ad1;$O1=[decimal]$S.P1Other}else{$A1=$Ad[$I-1]*((D '1')+$S.Vol[$I])*((D '1')+$S.Price[$I]);$O1=$Other[$I-1]*((D '1')+$S.OtherGrowth[$I])}
  $Ad+=$A1;$Other+=$O1;$Total+=($A1+$O1)
 }
 [ordered]@{Ad=$Ad;Other=$Other;Total=$Total}
}

function Get-Value([decimal[]]$Cash,[decimal]$TerminalCash,[decimal]$G){
 $Factor=D '1';$Pv=D '0';foreach($Flow in $Cash){$Factor=$Factor*((D '1')+$R);$Pv+=$Flow/$Factor}
 $Tv=$TerminalCash/($R-$G);$OpValue=$Pv+$Tv/$Factor
 [ordered]@{ExplicitPv=$Pv;Terminal=$Tv;TerminalPv=$Tv/$Factor;Operating=$OpValue;PerShare=($OpValue+$Excess)/$Shares}
}

function Build-Schedule($S,[decimal[]]$Scale,[decimal[]]$OpAdjust,[bool]$DynamicCash){
 $Raw=Get-UnscaledRevenue $S
 $Rows=@();[decimal[]]$Cash=@();$CumWc=D '0';$CumFixed=D '0';$PriorCash=$OpeningOperatingCash;$MaxRollResidual=D '0';$MaxIncomeResidual=D '0'
 for($I=0;$I -lt 10;$I++){
  $Revenue=$Raw.Total[$I]*$Scale[$I];$Ad=$Raw.Ad[$I]*$Scale[$I];$Other=$Raw.Other[$I]*$Scale[$I]
  $PriorRevenue=if($I -eq 0){$TtmRevenue}else{[decimal]$Rows[$I-1].Revenue}
  $OpMargin=$S.Op[$I]+$OpAdjust[$I];$OpIncome=$Revenue*$OpMargin;$Sbc=$Revenue*$S.Sbc[$I];$Da=$Revenue*$S.Da[$I];$Capex=$Revenue*$S.Capex[$I]
  $Tax=$OpIncome*$S.Tax[$I];$NetIncome=$OpIncome-$Tax;$Wc=($Revenue-$PriorRevenue)*$S.Wc
  $CashOpCost=($Revenue-$OpIncome)-$Sbc-$Da
  $RequiredCash=if($DynamicCash){$CashOpCost*$CashCoverageRatio}else{$OpeningOperatingCash}
  $OtherReinvestment=$RequiredCash-$PriorCash
  $Owner=$NetIncome+$Da-$Capex-$Wc-$OtherReinvestment
  $Cash+=$Owner;$CumWc+=$Wc;$CumFixed+=($Capex-$Da)
  $Invested=$RequiredCash+($BaseNwc+$CumWc)+($BaseFixed+$CumFixed)
  $PriorInvested=if($I -eq 0){$BaseInvestedCapital}else{[decimal]$Rows[$I-1].Invested}
  $RollResidual=$Invested-$PriorInvested-($Wc+$Capex-$Da+$OtherReinvestment);if([math]::Abs([double]$RollResidual)-gt [double]$MaxRollResidual){$MaxRollResidual=[decimal][math]::Abs([double]$RollResidual)}
  $GrossProfit=$Revenue*$S.Gross[$I];$CostRevenue=$Revenue-$GrossProfit;$Opex=$GrossProfit-$OpIncome
  $IncomeResidual=$Revenue-$CostRevenue-$Opex-$OpIncome;if([math]::Abs([double]$IncomeResidual)-gt [double]$MaxIncomeResidual){$MaxIncomeResidual=[decimal][math]::Abs([double]$IncomeResidual)}
  $Rows += [pscustomobject]@{Revenue=$Revenue;Ad=$Ad;Other=$Other;OpMargin=$OpMargin;OpIncome=$OpIncome;Tax=$Tax;NetIncome=$NetIncome;Sbc=$Sbc;Da=$Da;Capex=$Capex;Wc=$Wc;OtherReinvestment=$OtherReinvestment;OwnerCash=$Owner;OwnerMargin=$Owner/$Revenue;OperatingCash=$RequiredCash;Invested=$Invested;RevenueGrowth=$Revenue/$PriorRevenue-(D '1')}
  $PriorCash=$RequiredCash
 }
 $Last=$Rows[9];$TerminalRevenue=$Last.Revenue*((D '1')+$S.G);$TerminalOp=$TerminalRevenue*($S.Op[9]+$OpAdjust[9]);$TerminalTax=$TerminalOp*$NormalTax;$TerminalNi=$TerminalOp-$TerminalTax
 $TerminalDa=$TerminalRevenue*$S.Da[9];$TerminalCapex=$TerminalRevenue*$S.Capex[9];$TerminalWc=($TerminalRevenue-$Last.Revenue)*$S.Wc
 $TerminalCashOpCost=($TerminalRevenue-$TerminalOp)-($TerminalRevenue*$S.Sbc[9])-$TerminalDa
 $TerminalRequiredCash=if($DynamicCash){$TerminalCashOpCost*$CashCoverageRatio}else{$OpeningOperatingCash}
 $TerminalOther=$TerminalRequiredCash-$Last.OperatingCash;$TerminalNetInvestment=$TerminalCapex-$TerminalDa+$TerminalWc+$TerminalOther;$TerminalOwner=$TerminalNi-$TerminalNetInvestment
 $TerminalReinvestmentRate=$TerminalNetInvestment/$TerminalNi;$TerminalRonic=[decimal]$S.G/$TerminalReinvestmentRate;$TerminalBalanceRonic=($TerminalNi-$Last.NetIncome)/$TerminalNetInvestment
 $Value=Get-Value $Cash $TerminalOwner ([decimal]$S.G)
 [ordered]@{Rows=$Rows;TerminalRevenue=$TerminalRevenue;TerminalNetIncome=$TerminalNi;TerminalOwner=$TerminalOwner;TerminalOperatingCash=$TerminalRequiredCash;TerminalOther=$TerminalOther;TerminalNetInvestment=$TerminalNetInvestment;TerminalReinvestmentRate=$TerminalReinvestmentRate;TerminalRonic=$TerminalRonic;TerminalBalanceRonic=$TerminalBalanceRonic;Value=$Value;MaxRollResidual=$MaxRollResidual;MaxIncomeResidual=$MaxIncomeResidual}
}

function Get-NoFadeOriginal($S,$Original){
 $K=[int]$S.PreFade-1;[decimal[]]$Cash=@();for($I=0;$I -le $K;$I++){$Cash += [decimal]$Original.Rows[$I].OwnerCash}
 $Revenue=[decimal]$Original.Rows[$K].Revenue;$HeldGrowth=[decimal]$Original.Rows[$K].RevenueGrowth;$HeldOp=[decimal]$S.Op[$K];$HeldDa=[decimal]$S.Da[$K];$HeldCapex=[decimal]$S.Capex[$K]
 for($I=$K+1;$I -lt 10;$I++){$Prior=$Revenue;$Revenue=$Prior*((D '1')+$HeldGrowth);$Ni=$Revenue*$HeldOp*((D '1')-$S.Tax[$I]);$Da=$Revenue*$HeldDa;$Capex=$Revenue*$HeldCapex;$Wc=($Revenue-$Prior)*$S.Wc;$Cash += $Ni+$Da-$Capex-$Wc}
 $TerminalRevenue=$Revenue*((D '1')+$S.G);$TerminalNi=$TerminalRevenue*$HeldOp*((D '1')-$NormalTax);$TerminalDa=$TerminalRevenue*$HeldDa;$TerminalCapex=$TerminalRevenue*$HeldCapex;$TerminalWc=($TerminalRevenue-$Revenue)*$S.Wc;$TerminalOwner=$TerminalNi+$TerminalDa-$TerminalCapex-$TerminalWc
 $Value=Get-Value $Cash $TerminalOwner ([decimal]$S.G)
 [ordered]@{PerShare=[decimal]$Value.PerShare;HeldGrowth=$HeldGrowth}
}

function Get-EndpointScales($S,$Raw,$Targets){
 [decimal[]]$Scale=@();$F5=[decimal]$Targets.Y5/[decimal]$Raw.Total[4];$F10=[decimal]$Targets.Y10/[decimal]$Raw.Total[9]
 for($I=0;$I -lt 10;$I++){
  if($I -eq 0){$Factor=D '1'}elseif($I -le 4){$Factor=(D '1')+($F5-(D '1'))*([decimal]$I/(D '4'))}else{$Factor=$F5+($F10-$F5)*([decimal]($I-4)/(D '5'))}
  $Scale+=$Factor
 }
 $Scale
}

function Get-OpAdjustments($S,[decimal[]]$Scale,$Targets){
 [decimal[]]$Zero=A @('0','0','0','0','0','0','0','0','0','0')
 $Pre=Build-Schedule $S $Scale $Zero $false
 $P5=$Pre.Rows[4];$P10=$Pre.Rows[9]
 $NeedOp5=(([decimal]$Targets.Y5*[decimal]$S.TargetM5)-$P5.Da+$P5.Capex+$P5.Wc)/([decimal]$Targets.Y5*((D '1')-$S.Tax[4]))
 $NeedOp10=(([decimal]$Targets.Y10*[decimal]$S.TargetM10)-$P10.Da+$P10.Capex+$P10.Wc)/([decimal]$Targets.Y10*((D '1')-$S.Tax[9]))
 $Delta5=$NeedOp5-$S.Op[4];$Delta10=$NeedOp10-$S.Op[9]
 [decimal[]]$Adj=@();for($I=0;$I -lt 10;$I++){
  if($I -eq 0){$Delta=D '0'}elseif($I -le 4){$Delta=$Delta5*([decimal]$I/(D '4'))}else{$Delta=$Delta5+($Delta10-$Delta5)*([decimal]($I-4)/(D '5'))}
  $Adj+=$Delta
 }
 $Adj
}

Write-Output "CHECK known_7_8=$(F $Known 3) r=$(F $R 6)"
Write-Output "TTM revenue=$(F $TtmRevenue 3) net_income=$(F $TtmNetIncome 3) DA=$(F $TtmDa 3) capex=$(F $TtmCapex 3) WC=$(F $TtmWc 3) owner_cash=$(F $TtmOwnerCash 3)"
Write-Output "OPENING NWC=$(F $BaseNwc 3) fixed=$(F $BaseFixed 3) cash=$(F $OpeningOperatingCash 3) IC=$(F $BaseInvestedCapital 3) L=$(F $L 6)"
Write-Output "CASH COVERAGE ratio=$(F $CashCoverageRatio 9) months=$(F $CashCoverageMonths 6) excess=$(F $Excess 6)"

$Audit=@();$WeightedOriginal=D '0';$WeightedR1=D '0';$WeightedFinal=D '0'
foreach($S in $Scenarios){
 $Raw=Get-UnscaledRevenue $S;$Targets=Get-Targets $S
 [decimal[]]$One=A @('1','1','1','1','1','1','1','1','1','1');[decimal[]]$Zero=A @('0','0','0','0','0','0','0','0','0','0')
 $Original=Build-Schedule $S $One $Zero $false
 $NoFade=Get-NoFadeOriginal $S $Original
 $Scale=Get-EndpointScales $S $Raw $Targets;$Adj=Get-OpAdjustments $S $Scale $Targets
 $R1=Build-Schedule $S $Scale $Adj $false
 $Final=Build-Schedule $S $Scale $Adj $true
 $EffectR1=[decimal]$R1.Value.PerShare-[decimal]$Original.Value.PerShare
 $EffectR2=[decimal]$Final.Value.PerShare-[decimal]$R1.Value.PerShare
 $WeightedOriginal+=$S.Probability*[decimal]$Original.Value.PerShare;$WeightedR1+=$S.Probability*[decimal]$R1.Value.PerShare;$WeightedFinal+=$S.Probability*[decimal]$Final.Value.PerShare
 $Audit += [pscustomobject]@{Id=$S.Id;Name=$S.Name;Probability=$S.Probability;Stated=$S.Stated;Original=[decimal]$Original.Value.PerShare;NoFade=[decimal]$NoFade.PerShare;HeldGrowth=[decimal]$NoFade.HeldGrowth;R1=[decimal]$R1.Value.PerShare;Final=[decimal]$Final.Value.PerShare;EffectR1=$EffectR1;EffectR2=$EffectR2;TargetY5=[decimal]$Targets.Y5;TargetY10=[decimal]$Targets.Y10;OriginalY5=[decimal]$Original.Rows[4].Revenue;OriginalY10=[decimal]$Original.Rows[9].Revenue;R1M5=[decimal]$R1.Rows[4].OwnerMargin;R1M10=[decimal]$R1.Rows[9].OwnerMargin;FinalY5=[decimal]$Final.Rows[4].Revenue;FinalY10=[decimal]$Final.Rows[9].Revenue;FinalM5=[decimal]$Final.Rows[4].OwnerMargin;FinalM10=[decimal]$Final.Rows[9].OwnerMargin;Cash1=[decimal]$Final.Rows[0].OperatingCash;Cash5=[decimal]$Final.Rows[4].OperatingCash;Cash10=[decimal]$Final.Rows[9].OperatingCash;TerminalCash=[decimal]$Final.TerminalOperatingCash;TerminalOther=[decimal]$Final.TerminalOther;TerminalNetInvestment=[decimal]$Final.TerminalNetInvestment;TerminalReinvestmentRate=[decimal]$Final.TerminalReinvestmentRate;TerminalRonic=[decimal]$Final.TerminalRonic;TerminalBalanceRonic=[decimal]$Final.TerminalBalanceRonic;TerminalOwner=[decimal]$Final.TerminalOwner;TerminalValue=[decimal]$Final.Value.Terminal;ExplicitPv=[decimal]$Final.Value.ExplicitPv;TerminalPv=[decimal]$Final.Value.TerminalPv;OperatingValue=[decimal]$Final.Value.Operating;RollResidual=[decimal]$Final.MaxRollResidual;IncomeResidual=[decimal]$Final.MaxIncomeResidual}
}
$EffectR1Weighted=$WeightedR1-$WeightedOriginal;$EffectR2Weighted=$WeightedFinal-$WeightedR1
Write-Output "WEIGHTED original=$(F $WeightedOriginal 6) R1=$(F $WeightedR1 6) final=$(F $WeightedFinal 6) R1_effect=$(F $EffectR1Weighted 6) R2_effect=$(F $EffectR2Weighted 6)"
foreach($X in $Audit){
 Write-Output "$($X.Id) stated=$(F $X.Stated 2) recomputed=$(F $X.Original 6) R1=$(F $X.R1 6) final=$(F $X.Final 6) effect_R1=$(F $X.EffectR1 6) effect_R2=$(F $X.EffectR2 6)"
 Write-Output "  no_fade=$(F $X.NoFade 6) held_growth=$(F $X.HeldGrowth 6) R1_owner_margin_Y5=$(F $X.R1M5 6) R1_owner_margin_Y10=$(F $X.R1M10 6)"
 Write-Output "  revenue original_Y5=$(F $X.OriginalY5 3) target_Y5=$(F $X.TargetY5 3) final_Y5=$(F $X.FinalY5 3) original_Y10=$(F $X.OriginalY10 3) target_Y10=$(F $X.TargetY10 3) final_Y10=$(F $X.FinalY10 3)"
 Write-Output "  final owner_margin_Y5=$(F $X.FinalM5 6) Y10=$(F $X.FinalM10 6) operating_cash P1=$(F $X.Cash1 3) P5=$(F $X.Cash5 3) P10=$(F $X.Cash10 3) terminal=$(F $X.TerminalCash 3)"
 Write-Output "  final explicit_PV=$(F $X.ExplicitPv 3) terminal_cash=$(F $X.TerminalOwner 3) TV=$(F $X.TerminalValue 3) terminal_PV=$(F $X.TerminalPv 3) operating_value=$(F $X.OperatingValue 3) roll_residual=$(F $X.RollResidual 9) income_residual=$(F $X.IncomeResidual 9)"
 Write-Output "  terminal cash_reinvestment=$(F $X.TerminalOther 3) net_investment=$(F $X.TerminalNetInvestment 3) reinvestment_rate=$(F $X.TerminalReinvestmentRate 6) RONIC=$(F $X.TerminalRonic 6) balance_RONIC=$(F $X.TerminalBalanceRonic 6)"
}
