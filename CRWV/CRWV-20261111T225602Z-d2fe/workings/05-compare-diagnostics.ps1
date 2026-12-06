# CRWV Compare-stage diagnostics. USD billions except per-share amounts.
# Reuses the independently corrected Refute-stage schedules, then changes one
# outside convention at a time. None of the diagnostics is applied to fair value.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

. "$PSScriptRoot\04-refute-check.ps1" | Out-Null

if (([decimal]2+[decimal]3) -ne [decimal]5) { throw 'decimal arithmetic failed' }

# Consensus snapshot: FMP consensus displayed by PerpEquities on 2026-11-11.
# Revenue is USD bn; EPS is the provider's estimate series (often adjusted).
[decimal]$Fy26Revenue=12.9
[decimal]$Fy27Revenue=26.4
[decimal]$Fy28Revenue=43.3
[decimal]$Fy26Eps=-3.98
[decimal]$Fy27Eps=-2.02
[decimal]$Fy28Eps=1.01
[decimal]$NineMonth26Revenue=8.314
[decimal]$Q1Eps=-1.11
[decimal]$Q2Eps=-1.03
[decimal]$Q3Eps=-1.27
[decimal]$Q4Revenue=$Fy26Revenue-$NineMonth26Revenue
[decimal]$Q4Eps=$Fy26Eps-$Q1Eps-$Q2Eps-$Q3Eps

# Period 1: 50/92 of Q4 2026 + 315/365 of FY2027.
[decimal]$ConsensusP1Revenue=$Q4Revenue*50/92+$Fy27Revenue*315/365
[decimal]$ConsensusP1Eps=$Q4Eps*50/92+$Fy27Eps*315/365
[decimal]$ConsensusP1Ni=$ConsensusP1Eps*$Shares

# Period 2: 50/365 of FY2027 + 316/366 of leap-year FY2028.
# Quarterly 2027/2028 post-result consensus was unavailable, so annual amounts
# are spread evenly by day. This is a diagnostic interpolation, not a forecast.
[decimal]$ConsensusP2Revenue=$Fy27Revenue*50/365+$Fy28Revenue*316/366
[decimal]$ConsensusP2Eps=$Fy27Eps*50/365+$Fy28Eps*316/366
[decimal]$ConsensusP2Ni=$ConsensusP2Eps*$Shares

# Model series, including the two-year P5 pre-event path.
[decimal]$P5P1Revenue=19.930-4.836/92
[decimal]$P5P1Ni=$P5P1Revenue*.16-46.873*.12
[decimal]$P5P1Debt=46.873-$P5P1Revenue*.20
[decimal]$P5P2Revenue=15
[decimal]$P5P2Ni=$P5P2Revenue*.28-$P5P1Debt*.14

[decimal]$WeightedP1Revenue=.08*$P5P1Revenue
[decimal]$WeightedP1Ni=.08*$P5P1Ni
[decimal]$WeightedP2Revenue=.08*$P5P2Revenue
[decimal]$WeightedP2Ni=.08*$P5P2Ni
foreach($o in $CorrectedOs){
  $WeightedP1Revenue += $o.Prob*$Corrected[$o.Id].Rows[0].Rev
  $WeightedP1Ni += $o.Prob*$Corrected[$o.Id].Rows[0].Ni
  $WeightedP2Revenue += $o.Prob*$Corrected[$o.Id].Rows[1].Rev
  $WeightedP2Ni += $o.Prob*$Corrected[$o.Id].Rows[1].Ni
}
$P2P1=$Corrected['P2'].Rows[0]
$P2P2=$Corrected['P2'].Rows[1]

# Gap = consensus net income - P2 net income.
[decimal]$Gap1=$ConsensusP1Ni-$P2P1.Ni
[decimal]$Scale1=($ConsensusP1Revenue-$P2P1.Rev)*($P2P1.Ni/$P2P1.Rev)
[decimal]$MarginResidual1=$Gap1-$Scale1
[decimal]$Gap2=$ConsensusP2Ni-$P2P2.Ni
[decimal]$Scale2=($ConsensusP2Revenue-$P2P2.Rev)*($P2P2.Ni/$P2P2.Rev)
[decimal]$MarginResidual2=$Gap2-$Scale2

function Invoke-ConventionDcf {
 param(
   [object]$O,
   [decimal]$Rate=$R,
   [Nullable[decimal]]$Growth=$null,
   [int]$Horizon=10,
   [decimal]$ShareDenom=$Shares,
   [switch]$CapexEqualsDa
 )
 [decimal]$g=if($null-ne$Growth){[decimal]$Growth}else{$O.G}
 [decimal]$debt=$OpeningDebt;[decimal]$ic=$OpeningIc;[decimal]$df=1;[decimal]$pv=0
 for($i=0;$i-lt$Horizon;$i++){
   [decimal]$rev=$O.Rev[$i];[decimal]$ebit=$rev*$O.Margin[$i];[decimal]$interest=$debt*$O.Interest[$i]
   [decimal]$pretax=$ebit-$interest;[decimal]$tax=if($pretax-gt0){$pretax*$O.Tax[$i]}else{0};[decimal]$ni=$pretax-$tax
   [decimal]$da=$rev*$O.Da[$i];[decimal]$capex=$rev*$O.Capex[$i];[decimal]$wc=$rev*$O.Wc[$i];[decimal]$other=$rev*$O.Other[$i]
   [decimal]$netInv=$capex-$da+$wc+$other;[decimal]$borrow=$L*$netInv;[decimal]$ownerCash=$ni-$netInv+$borrow
   $ic+=$netInv;$debt+=$borrow;$df*=1+$Rate;$pv+=$ownerCash/$df
 }
 [decimal]$tRev=$O.Rev[$Horizon-1]*(1+$g)
 [decimal]$tEbit=$tRev*$O.TermMargin
 [decimal]$tInterest=$debt*$O.Interest[$Horizon-1]
 [decimal]$tPretax=$tEbit-$tInterest
 [decimal]$tTax=if($tPretax-gt0){$tPretax*.25}else{0}
 [decimal]$tNi=$tPretax-$tTax
 [decimal]$tNetInv=if($CapexEqualsDa){$tRev*$O.Wc[$Horizon-1]+$tRev*$O.Other[$Horizon-1]}else{$g*$ic}
 [decimal]$tBorrow=$L*$tNetInv
 [decimal]$tOwnerCash=$tNi-$tNetInv+$tBorrow
 [decimal]$tv=$tOwnerCash/($Rate-$g)
 [decimal]$unfloored=$pv+$tv/$df+$Excess
 [decimal]$equity=if($unfloored-gt0){$unfloored}else{0}
 return $equity/$ShareDenom
}

function WeightedConvention {
 param(
   [decimal]$Rate=$R,
   [Nullable[decimal]]$Growth=$null,
   [int]$Horizon=10,
   [decimal]$ShareDenom=$Shares,
   [switch]$CapexEqualsDa
 )
 [decimal]$w=0
 foreach($o in $CorrectedOs){$w+=$o.Prob*(Invoke-ConventionDcf -O $o -Rate $Rate -Growth $Growth -Horizon $Horizon -ShareDenom $ShareDenom -CapexEqualsDa:$CapexEqualsDa)}
 return $w # P5 remains at the equity floor under all listed diagnostics.
}

[decimal]$Base=WeightedConvention
$Diagnostics=[ordered]@{
 'JT rate 12.1%'=(WeightedConvention -Rate .121)
 'JT terminal capex=D&A'=(WeightedConvention -CapexEqualsDa)
 'Sonde rate 9.0%'=(WeightedConvention -Rate .09)
 'Sonde g=3.0% all outcomes'=(WeightedConvention -Growth .03)
 'Sonde shares=545.6m'=(WeightedConvention -ShareDenom .5456)
 'TON618 rate 12.0%'=(WeightedConvention -Rate .12)
 'TON618 g=4.0% all outcomes'=(WeightedConvention -Growth .04)
 'TON618 shares=560m'=(WeightedConvention -ShareDenom .560)
 'TON618 horizon=7 years'=(WeightedConvention -Horizon 7)
}

Write-Output 'CONSENSUS REBASE'
Write-Output ("P1 consensus revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $ConsensusP1Revenue,$ConsensusP1Ni,$ConsensusP1Eps)
Write-Output ("P2 consensus revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $ConsensusP2Revenue,$ConsensusP2Ni,$ConsensusP2Eps)
Write-Output ("Model weighted P1 revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $WeightedP1Revenue,$WeightedP1Ni,($WeightedP1Ni/$Shares))
Write-Output ("Model weighted P2 revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $WeightedP2Revenue,$WeightedP2Ni,($WeightedP2Ni/$Shares))
Write-Output ("P2 P1 revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $P2P1.Rev,$P2P1.Ni,($P2P1.Ni/$Shares))
Write-Output ("P2 P2 revenue={0:N6}; NI={1:N6}; EPS={2:N6}" -f $P2P2.Rev,$P2P2.Ni,($P2P2.Ni/$Shares))
Write-Output 'GAPS VS P2'
Write-Output ("P1 gap={0:N6}; scale={1:N6}; margin/basis residual={2:N6}; sum={3:N6}" -f $Gap1,$Scale1,$MarginResidual1,($Scale1+$MarginResidual1))
Write-Output ("P2 gap={0:N6}; scale={1:N6}; margin/basis residual={2:N6}; sum={3:N6}" -f $Gap2,$Scale2,$MarginResidual2,($Scale2+$MarginResidual2))
Write-Output ("BASE={0:N6}" -f $Base)
foreach($k in $Diagnostics.Keys){Write-Output ("{0}: value={1:N6}; effect={2:N6}" -f $k,$Diagnostics[$k],($Diagnostics[$k]-$Base))}
