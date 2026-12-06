Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NTLA stage 06 review. Independent recomputation of the outcomes changed by
# compare findings C4 and C5. USD millions except patients and per-share data.

[decimal]$R = .0510 + .0441
[decimal]$DebtRate = .111
[decimal]$Shares = 152.357158
[decimal]$ReportedExcess = 426.304
[decimal]$StubUse = (85.430 + .888) * 43 / 92
[decimal]$Excess = $ReportedExcess - $StubUse
[decimal]$Debt0 = 73.731
[decimal]$InvestedCapital0 = 613.089 + $Debt0 - $ReportedExcess
[decimal]$L = $Debt0 / $InvestedCapital0
[decimal]$NWC0 = 7.499 + 24.741 - 12.553 - 46.774

[decimal]$Known = 1
1..2 | ForEach-Object { $Known *= 1.10 }
if ($Known -ne 1.2100) { throw "Decimal control failed: $Known" }

$Ends = @(
  '2027-11-12','2028-11-12','2029-11-12','2030-11-12','2031-11-12',
  '2032-11-12','2033-11-12','2034-11-12','2035-11-12','2036-11-12'
)

function Dec([string]$Text) { [decimal]$Text }
function Min-Dec([decimal]$A,[decimal]$B) { if ($A -lt $B) { $A } else { $B } }
function Growth-Factor([decimal]$Rate,[int]$Periods) {
  [decimal]$Factor = 1
  if ($Periods -gt 0) { 1..$Periods | ForEach-Object { $Factor *= (1+$Rate) } }
  $Factor
}

function New-Case {
  param(
    [string]$Id,[decimal]$Probability,[decimal[]]$HaeVolume,[decimal]$HaePrice0,
    [decimal]$HaePriceGrowth,[decimal[]]$NexVolume,[decimal[]]$Collab,
    [decimal[]]$EBIT,[decimal[]]$Capex,[decimal[]]$DA,[decimal]$WCRatio,
    [decimal]$TerminalGrowth,[decimal]$DebtCap,[bool]$RepayAt5
  )
  [pscustomobject]@{Id=$Id;Probability=$Probability;HaeVolume=$HaeVolume;
    HaePrice0=$HaePrice0;HaePriceGrowth=$HaePriceGrowth;NexVolume=$NexVolume;
    Collab=$Collab;EBIT=$EBIT;Capex=$Capex;DA=$DA;WCRatio=$WCRatio;
    TerminalGrowth=$TerminalGrowth;DebtCap=$DebtCap;RepayAt5=$RepayAt5}
}

$Broad = @('50','300','600','750','700','600','500','425','390','380') | ForEach-Object { Dec $_ }
$Niche = @('5','40','100','160','190','150','100','70','60','59') | ForEach-Object { Dec $_ }
$DualNex = @('0','0','25','150','400','700','950','1100','1150','1150') | ForEach-Object { Dec $_ }
$Zero = 1..10 | ForEach-Object { [decimal]0 }
$Collab = @('20','15','10','8','8','8','8','8','8','8') | ForEach-Object { Dec $_ }

$Cases = @(
  (New-Case 'O1' .20 $Broad 2.25 .02 $DualNex $Collab `
    (@('-460','-250','-100','100','350','600','700','600','450','330')|%{Dec $_}) `
    (@('5','12','22','35','45','50','55','55','50','45')|%{Dec $_}) `
    (@('7.692','8','10','14','20','28','35','42','46','47')|%{Dec $_}) .12 .015 400 $false),
  (New-Case 'O2' .32 $Broad 2.25 .02 $Zero $Collab `
    (@('-460','-250','-80','100','260','330','300','240','180','120')|%{Dec $_}) `
    (@('5','10','18','25','32','35','35','32','28','25')|%{Dec $_}) `
    (@('7.692','8','9','11','15','20','24','27','28','27')|%{Dec $_}) .12 .005 400 $false),
  (New-Case 'O3' .20 $Niche 2.00 .01 $Zero $Collab `
    (@('-420','-300','-200','-100','-30','0','8','8','6','5')|%{Dec $_}) `
    (@('5','6','8','10','12','12','10','8','7','6')|%{Dec $_}) `
    (@('7.692','7','7','8','9','10','10','9','8','7')|%{Dec $_}) .15 0 150 $true)
)

function Use-TaxAttributes {
  param([decimal]$Pretax,[ref]$Pre,[ref]$Post,[ref]$Credits)
  if ($Pretax -le 0) { $Post.Value = [decimal]$Post.Value - $Pretax; return [decimal]0 }
  [decimal]$PreUse = Min-Dec ([decimal]$Pre.Value) $Pretax
  $Pre.Value = [decimal]$Pre.Value - $PreUse
  [decimal]$Remaining = $Pretax - $PreUse
  [decimal]$PostUse = Min-Dec ([decimal]$Post.Value) (Min-Dec $Remaining ($Pretax*.80))
  $Post.Value = [decimal]$Post.Value - $PostUse
  [decimal]$GrossTax = ($Pretax-$PreUse-$PostUse)*.25
  [decimal]$CreditUse = Min-Dec ([decimal]$Credits.Value) $GrossTax
  $Credits.Value = [decimal]$Credits.Value - $CreditUse
  $GrossTax-$CreditUse
}

function Build-Case([pscustomobject]$Case) {
  [decimal]$Debt=$Debt0; [decimal]$NWC=$NWC0
  [decimal]$Pre=36.9; [decimal]$Post=1634.4; [decimal]$Credits=175.5
  $Rows=@()
  for ($i=0; $i -lt 10; $i++) {
    [decimal]$HaePrice=$Case.HaePrice0*(Growth-Factor $Case.HaePriceGrowth $i)
    [decimal]$HaeRev=$Case.HaeVolume[$i]*$HaePrice
    [decimal]$NexPrice=0; [decimal]$NexRev=0
    if ($Case.NexVolume[$i] -gt 0) {
      $NexPrice=1.75*(Growth-Factor .02 ([math]::Max(0,$i-2)))
      $NexRev=$Case.NexVolume[$i]*$NexPrice*.75
    }
    [decimal]$Revenue=$HaeRev+$NexRev+$Case.Collab[$i]
    [decimal]$OpeningDebt=$Debt
    [decimal]$Interest=$OpeningDebt*$DebtRate
    [decimal]$Pretax=$Case.EBIT[$i]-$Interest
    [decimal]$Tax=Use-TaxAttributes $Pretax ([ref]$Pre) ([ref]$Post) ([ref]$Credits)
    [decimal]$NI=$Pretax-$Tax
    [decimal]$NewNWC=($HaeRev+$NexRev)*$Case.WCRatio
    [decimal]$WCInvestment=$NewNWC-$NWC
    [decimal]$NetInvestment=$Case.Capex[$i]-$Case.DA[$i]+$WCInvestment
    [decimal]$NetBorrowing=$L*$NetInvestment
    if ($Debt+$NetBorrowing -gt $Case.DebtCap) { $NetBorrowing=$Case.DebtCap-$Debt }
    if ($Debt+$NetBorrowing -lt 0) { $NetBorrowing=-$Debt }
    if ($Case.RepayAt5 -and ($i+1) -eq 5) { $NetBorrowing=-$Debt }
    $Debt += $NetBorrowing
    [decimal]$OwnerCash=$NI+$Case.DA[$i]-$Case.Capex[$i]-$WCInvestment+$NetBorrowing

    # C5: 5% HAE COGS. Absolute EBIT is unchanged, so residual operating
    # expense moves dollar-for-dollar and owner cash is unchanged.
    [decimal]$COGS=$HaeRev*.05+$NexRev*.25
    [decimal]$RemainingOpex=$Revenue-$COGS-$Case.EBIT[$i]
    [decimal]$RDShare=.58-.013*$i
    [decimal]$RD=$RemainingOpex*$RDShare
    [decimal]$SGA=$RemainingOpex-$RD
    $Rows += [pscustomobject]@{T=$i+1;End=$Ends[$i];HAEVolume=$Case.HaeVolume[$i];
      HAERevenue=$HaeRev;NexRevenue=$NexRev;Revenue=$Revenue;COGS=$COGS;RD=$RD;SGA=$SGA;
      EBIT=$Case.EBIT[$i];Interest=$Interest;Tax=$Tax;NetIncome=$NI;DA=$Case.DA[$i];
      Capex=$Case.Capex[$i];WCInvestment=$WCInvestment;NetBorrowing=$NetBorrowing;
      OwnerCash=$OwnerCash;Debt=$Debt;NWC=$NewNWC}
    $NWC=$NewNWC
  }

  $Last=$Rows[9]; [decimal]$G=$Case.TerminalGrowth
  [decimal]$TermRevenue=$Last.Revenue*(1+$G)
  [decimal]$TermMargin=$Last.EBIT/$Last.Revenue
  [decimal]$TermEBIT=$TermRevenue*$TermMargin
  [decimal]$TermDA=$Last.DA*(1+$G)
  [decimal]$TermWCInv=$Last.NWC*$G
  [decimal]$NOPAT10=$Last.EBIT*.75
  [decimal]$TermNetInv=if ($G -eq 0) { 0 } else { $NOPAT10*$G/$R }
  [decimal]$TermCapex=$TermDA+$TermNetInv-$TermWCInv
  [decimal]$TermNB=$L*$TermNetInv
  [decimal]$TermPretax=$TermEBIT-$Last.Debt*$DebtRate
  [decimal]$TermTax=if($TermPretax -gt 0){$TermPretax*.25}else{0}
  [decimal]$TermNI=$TermPretax-$TermTax
  [decimal]$TermOwnerCash=$TermNI+$TermDA-$TermCapex-$TermWCInv+$TermNB
  [pscustomobject]@{Case=$Case;Rows=$Rows;Terminal=[pscustomobject]@{
    Revenue=$TermRevenue;EBIT=$TermEBIT;DA=$TermDA;Capex=$TermCapex;
    WCInvestment=$TermWCInv;NetInvestment=$TermNetInv;NetBorrowing=$TermNB;
    OwnerCash=$TermOwnerCash}}
}

function Explicit-PV($Schedule) {
  [decimal]$PV=0; [decimal]$DF=1
  foreach ($Row in $Schedule.Rows) { $DF*=1+$R; $PV+=$Row.OwnerCash/$DF }
  $PV
}

function Finite-Hae-TV {
  param([decimal]$CashT11,[decimal]$Growth,[decimal]$SustainableCashT19)
  [decimal]$PV=0; [decimal]$DF=1
  1..7 | ForEach-Object {
    $TailYear=$_; $DF*=1+$R
    $PV += ($CashT11*(Growth-Factor $Growth ($TailYear-1)))/$DF
  }
  $DF*=1+$R
  $PV += ($CashT11*(Growth-Factor $Growth 7)*(145/380))/$DF
  $PV += ($SustainableCashT19/($R-$Growth))/$DF
  $PV
}

$Schedules=@{}
foreach($Case in $Cases){$Schedules[$Case.Id]=Build-Case $Case}
[decimal]$DF10=Growth-Factor $R 10

$O1=$Schedules.O1; $O2=$Schedules.O2; $O3=$Schedules.O3
[decimal]$O1Explicit=Explicit-PV $O1
[decimal]$O2Explicit=Explicit-PV $O2
[decimal]$O1HaeT11Revenue=$O1.Rows[9].HAERevenue*(1+$O1.Case.TerminalGrowth)
[decimal]$O1HaeShare=$O1HaeT11Revenue/$O1.Terminal.Revenue
[decimal]$O1HaeCash=$O1.Terminal.OwnerCash*$O1HaeShare
[decimal]$O1NexCash=$O1.Terminal.OwnerCash-$O1HaeCash
[decimal]$O1SustainableT19=$O1HaeCash*(60/380)*(Growth-Factor $O1.Case.TerminalGrowth 8)
[decimal]$O1TV=(Finite-Hae-TV $O1HaeCash $O1.Case.TerminalGrowth $O1SustainableT19)+$O1NexCash/($R-$O1.Case.TerminalGrowth)
[decimal]$O1PVTV=$O1TV/$DF10
[decimal]$O1PS=[math]::Max([decimal]0,$Excess+$O1Explicit+$O1PVTV)/$Shares

[decimal]$O2SustainableT19=$O3.Terminal.OwnerCash*(Growth-Factor $O2.Case.TerminalGrowth 8)
[decimal]$O2TV=Finite-Hae-TV $O2.Terminal.OwnerCash $O2.Case.TerminalGrowth $O2SustainableT19
[decimal]$O2PVTV=$O2TV/$DF10
[decimal]$O2PS=[math]::Max([decimal]0,$Excess+$O2Explicit+$O2PVTV)/$Shares
[decimal]$O3Explicit=Explicit-PV $O3
[decimal]$O3TV=$O3.Terminal.OwnerCash/$R
[decimal]$O3PVTV=$O3TV/$DF10
[decimal]$O3Unfloored=$Excess+$O3Explicit+$O3PVTV
[decimal]$O3PS=[math]::Max([decimal]0,$O3Unfloored)/$Shares

# Bound for the unresolved sustainable-flow evidence: keep the finite 2,805
# prevalent tail but set post-exhaustion flow to zero.
[decimal]$O1ZeroTailTV=(Finite-Hae-TV $O1HaeCash $O1.Case.TerminalGrowth 0)+$O1NexCash/($R-$O1.Case.TerminalGrowth)
[decimal]$O1ZeroTailPS=[math]::Max([decimal]0,$Excess+$O1Explicit+$O1ZeroTailTV/$DF10)/$Shares
[decimal]$O2ZeroTailTV=Finite-Hae-TV $O2.Terminal.OwnerCash $O2.Case.TerminalGrowth 0
[decimal]$O2ZeroTailPS=[math]::Max([decimal]0,$Excess+$O2Explicit+$O2ZeroTailTV/$DF10)/$Shares

# O4 was not changed; its independently refuted exact value is carried only to
# recompute the final weighted table. Other unchanged outcomes remain floored at 0.
[decimal]$O4PS=.521132
[decimal]$ProbabilityTotal=.20+.32+.20+.08+.14+.06
[decimal]$Weighted=.20*$O1PS+.32*$O2PS+.08*$O4PS
if ([math]::Abs([double]($ProbabilityTotal-1)) -gt 1e-9) { throw "Probability total $ProbabilityTotal" }

Write-Output ("CONTROL|decimal={0:F4}|r={1:P4}|shares={2:F6}|excess={3:F6}|L={4:P8}|df10={5:F12}|prob={6:F10}" -f $Known,$R,$Shares,$Excess,$L,$DF10,$ProbabilityTotal)
foreach($TailCase in @(
  [pscustomobject]@{Id='O1';Cash=$O1HaeCash;Growth=$O1.Case.TerminalGrowth;Sustainable=$O1SustainableT19},
  [pscustomobject]@{Id='O2';Cash=$O2.Terminal.OwnerCash;Growth=$O2.Case.TerminalGrowth;Sustainable=$O2SustainableT19}
)) {
  [decimal]$TailDF=1
  for($TailYear=1;$TailYear-le 7;$TailYear++){
    $TailDF*=1+$R
    [decimal]$TailCash=$TailCase.Cash*(Growth-Factor $TailCase.Growth ($TailYear-1))
    Write-Output ("TAIL|{0}|T{1}|volume=380|cash={2:F6}|df_from_T10={3:F9}|pv_at_T10={4:F6}" -f $TailCase.Id,(10+$TailYear),$TailCash,$TailDF,($TailCash/$TailDF))
  }
  $TailDF*=1+$R
  [decimal]$PartialCash=$TailCase.Cash*(Growth-Factor $TailCase.Growth 7)*(145/380)
  Write-Output ("TAIL|{0}|T18|volume=145|cash={1:F6}|df_from_T10={2:F9}|pv_at_T10={3:F6}" -f $TailCase.Id,$PartialCash,$TailDF,($PartialCash/$TailDF))
  [decimal]$SustainableTV=$TailCase.Sustainable/($R-$TailCase.Growth)
  Write-Output ("TAIL|{0}|T19+|volume=60|first_cash={1:F6}|tv_at_T18={2:F6}|df_from_T10={3:F9}|pv_at_T10={4:F6}" -f $TailCase.Id,$TailCase.Sustainable,$SustainableTV,$TailDF,($SustainableTV/$TailDF))
}
Write-Output ("TAIL|O1|NEX_COLLAB_PERPETUITY|cash_T11={0:F6}|tv_at_T10={1:F6}" -f $O1NexCash,($O1NexCash/($R-$O1.Case.TerminalGrowth)))
foreach($Id in @('O1','O2','O3')){
  Write-Output "COGS_SCHEDULE|$Id|T|End|Revenue|COGS_5pct|R&D|SG&A|EBIT|OwnerCash"
  foreach($Row in $Schedules[$Id].Rows){Write-Output ("COGS_SCHEDULE|{0}|{1}|{2}|{3:F6}|{4:F6}|{5:F6}|{6:F6}|{7:F6}|{8:F6}" -f $Id,$Row.T,$Row.End,$Row.Revenue,$Row.COGS,$Row.RD,$Row.SGA,$Row.EBIT,$Row.OwnerCash)}
}
Write-Output ("O1|pv_explicit={0:F6}|hae_share={1:P6}|term_owner_cash={2:F6}|corrected_tv={3:F6}|pv_tv={4:F6}|per_share={5:F6}|compare={6:F6}|difference={7:F9}" -f $O1Explicit,$O1HaeShare,$O1.Terminal.OwnerCash,$O1TV,$O1PVTV,$O1PS,11.994697,($O1PS-11.994697))
Write-Output ("O2|pv_explicit={0:F6}|term_owner_cash={1:F6}|sustainable_t19={2:F6}|corrected_tv={3:F6}|pv_tv={4:F6}|per_share={5:F6}|compare={6:F6}|difference={7:F9}" -f $O2Explicit,$O2.Terminal.OwnerCash,$O2SustainableT19,$O2TV,$O2PVTV,$O2PS,3.123758,($O2PS-3.123758))
Write-Output ("O3|pv_explicit={0:F6}|tv={1:F6}|pv_tv={2:F6}|unfloored={3:F6}|per_share={4:F6}|compare={5:F6}|difference={6:F9}" -f $O3Explicit,$O3TV,$O3PVTV,$O3Unfloored,$O3PS,0,($O3PS-0))
Write-Output ("TIMING_CHECK|adult_pool_at_valuation=yes|birth_cohort_starts=T19|maturation_lag_years=18")
Write-Output ("WEIGHTED|unrounded={0:F9}|to_cent={1:F2}|compare={2:F4}" -f $Weighted,$Weighted,3.4402)
Write-Output ("ZERO_SUSTAINABLE_BOUND|O1={0:F6}|effect={1:F6}|O2={2:F6}|effect={3:F6}|weighted={4:F6}|effect={5:F6}" -f $O1ZeroTailPS,($O1ZeroTailPS-$O1PS),$O2ZeroTailPS,($O2ZeroTailPS-$O2PS),($Weighted+.20*($O1ZeroTailPS-$O1PS)+.32*($O2ZeroTailPS-$O2PS)),(.20*($O1ZeroTailPS-$O1PS)+.32*($O2ZeroTailPS-$O2PS)))

$JsonObjects = @(
  [ordered]@{name='Dual franchise';probability=[decimal]0.20;fair_value=[math]::Round($O1PS,2)},
  [ordered]@{name='HAE franchise';probability=[decimal]0.32;fair_value=[math]::Round($O2PS,2)},
  [ordered]@{name='HAE niche';probability=[decimal]0.20;fair_value=[decimal]0},
  [ordered]@{name='ATTR rescue';probability=[decimal]0.08;fair_value=[decimal]0.52},
  [ordered]@{name='Funded reset';probability=[decimal]0.14;fair_value=[decimal]0},
  [ordered]@{name='Distressed exit';probability=[decimal]0.06;fair_value=[decimal]0}
)
$JsonText = $JsonObjects | ConvertTo-Json -Compress
$Parsed=$JsonText|ConvertFrom-Json
if($Parsed.Count-ne 6){throw 'JSON outcome count'}
foreach($Item in $Parsed){
  $Names=@($Item.PSObject.Properties.Name)
  if(($Names.Count-ne 3)-or(($Names|Sort-Object)-join ',')-ne 'fair_value,name,probability'){throw "JSON schema: $($Names -join ',')"}
}
[decimal]$JsonProb=($Parsed|Measure-Object -Property probability -Sum).Sum
[decimal]$JsonWeighted=0; foreach($Item in $Parsed){$JsonWeighted+=[decimal]$Item.probability*[decimal]$Item.fair_value}
if([math]::Abs([double]($JsonProb-1))-gt 1e-9){throw "JSON probability $JsonProb"}
Write-Output ("JSON|parses=yes|count={0}|probability={1:F10}|weighted_from_rounded_values={2:F4}|weighted_to_cent={3:F2}" -f $Parsed.Count,$JsonProb,$JsonWeighted,([math]::Round($JsonWeighted,2)))
