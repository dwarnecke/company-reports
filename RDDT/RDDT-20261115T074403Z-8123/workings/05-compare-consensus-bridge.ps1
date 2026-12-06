# Compare-stage calculations for RDDT.
# Valuation date: 2026-11-15. USD millions except per-share values.
#
# New outside inputs, observed/retrieved 2026-11-15:
# - Revenue consensus: FY2027 $4,350m and FY2028 $5,390m (InsiderStreet
#   aggregation); quarterly shapes from BusinessQuant; Q4 2026 $1,020m from
#   Twelve Data. FY totals control and the quarterly shapes are normalized.
# - GAAP diluted EPS consensus: FY2027 $6.73 and FY2028 $8.46, with quarterly
#   estimates through Q4 2027 from The Right Trader; FY totals control.
# - Outside five-year DCF conventions: 12.79% discount rate, 2% terminal
#   growth, 203.37m shares and $953.57m cash (Binghamon Investment Fund).
#
# This script imports the refute-stage model so later stages can change either
# the consensus inputs below or the corrected outcome schedules and rerun.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\04-refute-recompute.ps1"

# -------------------- Outside inputs --------------------
$ConsensusQ426Revenue = D '1020'
$ConsensusFy27Revenue = D '4350'
$ConsensusFy28Revenue = D '5390'
$RevenueShape27 = A @('923.46','1030','1060','1320')
$RevenueShape28Known = A @('1140','1170','1420')

$ConsensusFy27Eps = D '6.73'
$ConsensusFy28Eps = D '8.46'
$ConsensusQ426Eps = D '1.76'
$EpsShape27 = A @('1.23','1.46','1.73','2.30')
$EpsShape28Known = A @('1.68','2.06','2.02')

$OutsideRate = D '0.1279'
$OutsideG = D '0.02'
$OutsideShares = D '203.37'
$OutsideCash = D '953.57'

# Latest reported investment-income proxy. The Q3 10-Q reports $75.398m of
# other income in 9M26, primarily interest on cash and investments.
$AnnualizedInvestmentIncome = (D '75.398')/(D '9')*(D '12')

function Sum-Decimal([decimal[]]$Values){$Out=D '0';foreach($Value in $Values){$Out+=$Value};$Out}

function Normalize-ToTotal([decimal[]]$Values,[decimal]$Total){
 $Scale=$Total/(Sum-Decimal $Values)
 [decimal[]]$Out=@();foreach($Value in $Values){$Out += $Value*$Scale};$Out
}

function Get-CorrectedSchedule($S){
 $Raw=Get-UnscaledRevenue $S
 $Targets=Get-Targets $S
 $Scale=Get-EndpointScales $S $Raw $Targets
 $Adj=Get-OpAdjustments $S $Scale $Targets
 Build-Schedule $S $Scale $Adj $true
}

function Get-ValueAtRate([decimal[]]$Cash,[decimal]$TerminalCash,[decimal]$G,[decimal]$Rate,[decimal]$ShareCount,[decimal]$ExcessAssets){
 $Factor=D '1';$Pv=D '0'
 foreach($Flow in $Cash){$Factor=$Factor*((D '1')+$Rate);$Pv+=$Flow/$Factor}
 $Tv=$TerminalCash/($Rate-$G)
 $OpValue=$Pv+$Tv/$Factor
 [ordered]@{ExplicitPv=$Pv;TerminalPv=$Tv/$Factor;Operating=$OpValue;PerShare=($OpValue+$ExcessAssets)/$ShareCount}
}

function Get-TerminalOwnerAtGrowth($S,$Schedule,[decimal]$Growth,[int]$RowIndex){
 $Last=$Schedule.Rows[$RowIndex]
 $Revenue=[decimal]$Last.Revenue*((D '1')+$Growth)
 $OpMargin=[decimal]$Last.OpMargin
 $OpIncome=$Revenue*$OpMargin
 $NetIncome=$OpIncome*((D '1')-$NormalTax)
 $DaRatio=[decimal]$Last.Da/[decimal]$Last.Revenue
 $CapexRatio=[decimal]$Last.Capex/[decimal]$Last.Revenue
 $SbcRatio=[decimal]$Last.Sbc/[decimal]$Last.Revenue
 $Da=$Revenue*$DaRatio
 $Capex=$Revenue*$CapexRatio
 $Wc=($Revenue-[decimal]$Last.Revenue)*[decimal]$S.Wc
 $CashOpCost=($Revenue-$OpIncome)-($Revenue*$SbcRatio)-$Da
 $RequiredCash=$CashOpCost*$CashCoverageRatio
 $OtherReinvestment=$RequiredCash-[decimal]$Last.OperatingCash
 $Owner=$NetIncome+$Da-$Capex-$Wc-$OtherReinvestment
 [ordered]@{Revenue=$Revenue;NetIncome=$NetIncome;Da=$Da;Capex=$Capex;Wc=$Wc;OtherReinvestment=$OtherReinvestment;OwnerCash=$Owner}
}

# -------------------- Consensus rebasing --------------------
$Revenue27=Normalize-ToTotal $RevenueShape27 $ConsensusFy27Revenue
$ImpliedQ428Revenue=$ConsensusFy28Revenue-(Sum-Decimal $RevenueShape28Known)
$Revenue28=$RevenueShape28Known + @($ImpliedQ428Revenue)

$Eps27=Normalize-ToTotal $EpsShape27 $ConsensusFy27Eps
$ImpliedQ428Eps=$ConsensusFy28Eps-(Sum-Decimal $EpsShape28Known)
$Eps28=$EpsShape28Known + @($ImpliedQ428Eps)

$ConsensusP1Revenue=$ConsensusQ426Revenue/(D '2')+$Revenue27[0]+$Revenue27[1]+$Revenue27[2]+$Revenue27[3]/(D '2')
$ConsensusP2Revenue=$Revenue27[3]/(D '2')+$Revenue28[0]+$Revenue28[1]+$Revenue28[2]+$Revenue28[3]/(D '2')
$ConsensusP1Eps=$ConsensusQ426Eps/(D '2')+$Eps27[0]+$Eps27[1]+$Eps27[2]+$Eps27[3]/(D '2')
$ConsensusP2Eps=$Eps27[3]/(D '2')+$Eps28[0]+$Eps28[1]+$Eps28[2]+$Eps28[3]/(D '2')
$ConsensusP1NetIncome=$ConsensusP1Eps*$Shares
$ConsensusP2NetIncome=$ConsensusP2Eps*$Shares

# -------------------- Corrected model comparison --------------------
$Compare=@();$WeightedP1Revenue=D '0';$WeightedP1Ni=D '0';$WeightedP2Revenue=D '0';$WeightedP2Ni=D '0';$WeightedValue=D '0'
foreach($S in $Scenarios){
 $Schedule=Get-CorrectedSchedule $S
 $P1=$Schedule.Rows[0];$P2=$Schedule.Rows[1]
 [decimal[]]$Cash=@();foreach($Row in $Schedule.Rows){$Cash += [decimal]$Row.OwnerCash}

 $AtOutsideRate=Get-ValueAtRate $Cash ([decimal]$Schedule.TerminalOwner) ([decimal]$S.G) $OutsideRate $Shares $Excess
 $TerminalAt2=Get-TerminalOwnerAtGrowth $S $Schedule $OutsideG 9
 $AtOutsideG=Get-ValueAtRate $Cash ([decimal]$TerminalAt2.OwnerCash) $OutsideG $R $Shares $Excess
 $AtOutsideShares=Get-ValueAtRate $Cash ([decimal]$Schedule.TerminalOwner) ([decimal]$S.G) $R $OutsideShares $Excess
 $AtOutsideCash=Get-ValueAtRate $Cash ([decimal]$Schedule.TerminalOwner) ([decimal]$S.G) $R $Shares $OutsideCash

 [decimal[]]$Cash5=@();for($I=0;$I -lt 5;$I++){$Cash5 += [decimal]$Schedule.Rows[$I].OwnerCash}
 $TerminalAt5=Get-TerminalOwnerAtGrowth $S $Schedule ([decimal]$S.G) 4
 $AtFiveYears=Get-ValueAtRate $Cash5 ([decimal]$TerminalAt5.OwnerCash) ([decimal]$S.G) $R $Shares $Excess

 $WeightedP1Revenue+=[decimal]$S.Probability*[decimal]$P1.Revenue
 $WeightedP1Ni+=[decimal]$S.Probability*[decimal]$P1.NetIncome
 $WeightedP2Revenue+=[decimal]$S.Probability*[decimal]$P2.Revenue
 $WeightedP2Ni+=[decimal]$S.Probability*[decimal]$P2.NetIncome
 $WeightedValue+=[decimal]$S.Probability*[decimal]$Schedule.Value.PerShare
 $Compare += [pscustomobject]@{Id=$S.Id;Name=$S.Name;Probability=$S.Probability;Value=[decimal]$Schedule.Value.PerShare;P1Revenue=[decimal]$P1.Revenue;P1Ni=[decimal]$P1.NetIncome;P2Revenue=[decimal]$P2.Revenue;P2Ni=[decimal]$P2.NetIncome;OutsideRate=[decimal]$AtOutsideRate.PerShare;OutsideG=[decimal]$AtOutsideG.PerShare;OutsideShares=[decimal]$AtOutsideShares.PerShare;OutsideCash=[decimal]$AtOutsideCash.PerShare;FiveYears=[decimal]$AtFiveYears.PerShare}
}

$WeightedOutsideRate=D '0';$WeightedOutsideG=D '0';$WeightedOutsideShares=D '0';$WeightedOutsideCash=D '0';$WeightedFiveYears=D '0'
foreach($X in $Compare){
 $WeightedOutsideRate+=$X.Probability*$X.OutsideRate
 $WeightedOutsideG+=$X.Probability*$X.OutsideG
 $WeightedOutsideShares+=$X.Probability*$X.OutsideShares
 $WeightedOutsideCash+=$X.Probability*$X.OutsideCash
 $WeightedFiveYears+=$X.Probability*$X.FiveYears
}

$O1=$Compare | Where-Object Id -eq 'O1'
$GapP1=$ConsensusP1NetIncome-$O1.P1Ni
$GapP2=$ConsensusP2NetIncome-$O1.P2Ni
$BasisP1=$AnnualizedInvestmentIncome*((D '1')-(D '0.05'))
$BasisP2=$AnnualizedInvestmentIncome*((D '1')-(D '0.12'))
$ScaleP1=($ConsensusP1Revenue-$O1.P1Revenue)*($O1.P1Ni/$O1.P1Revenue)
$ScaleP2=($ConsensusP2Revenue-$O1.P2Revenue)*($O1.P2Ni/$O1.P2Revenue)
$MarginP1=$GapP1-$BasisP1-$ScaleP1
$MarginP2=$GapP2-$BasisP2-$ScaleP2

Write-Output "COMPARE CONSENSUS REBASE"
Write-Output "  FY27 revenue=$(F (Sum-Decimal $Revenue27) 3) EPS=$(F (Sum-Decimal $Eps27) 3) FY28 revenue=$(F (Sum-Decimal $Revenue28) 3) EPS=$(F (Sum-Decimal $Eps28) 3)"
Write-Output "  P1 revenue=$(F $ConsensusP1Revenue 3) net_income=$(F $ConsensusP1NetIncome 3) EPS=$(F $ConsensusP1Eps 3)"
Write-Output "  P2 revenue=$(F $ConsensusP2Revenue 3) net_income=$(F $ConsensusP2NetIncome 3) EPS=$(F $ConsensusP2Eps 3)"
Write-Output "MODEL"
Write-Output "  Weighted P1 revenue=$(F $WeightedP1Revenue 3) net_income=$(F $WeightedP1Ni 3) EPS=$(F ($WeightedP1Ni/$Shares) 3)"
Write-Output "  Weighted P2 revenue=$(F $WeightedP2Revenue 3) net_income=$(F $WeightedP2Ni 3) EPS=$(F ($WeightedP2Ni/$Shares) 3)"
Write-Output "  O1 P1 revenue=$(F $O1.P1Revenue 3) net_income=$(F $O1.P1Ni 3) EPS=$(F ($O1.P1Ni/$Shares) 3)"
Write-Output "  O1 P2 revenue=$(F $O1.P2Revenue 3) net_income=$(F $O1.P2Ni 3) EPS=$(F ($O1.P2Ni/$Shares) 3)"
Write-Output "GAPS consensus_minus_O1"
Write-Output "  P1 gap=$(F $GapP1 3) basis=$(F $BasisP1 3) scale=$(F $ScaleP1 3) margin=$(F $MarginP1 3) check=$(F ($BasisP1+$ScaleP1+$MarginP1) 3)"
Write-Output "  P2 gap=$(F $GapP2 3) basis=$(F $BasisP2 3) scale=$(F $ScaleP2 3) margin=$(F $MarginP2 3) check=$(F ($BasisP2+$ScaleP2+$MarginP2) 3)"
Write-Output "BRIDGES weighted_base=$(F $WeightedValue 6)"
Write-Output "  discount_12.79=$(F $WeightedOutsideRate 6) effect=$(F ($WeightedOutsideRate-$WeightedValue) 6)"
Write-Output "  terminal_growth_2=$(F $WeightedOutsideG 6) effect=$(F ($WeightedOutsideG-$WeightedValue) 6)"
Write-Output "  explicit_horizon_5=$(F $WeightedFiveYears 6) effect=$(F ($WeightedFiveYears-$WeightedValue) 6)"
Write-Output "  shares_203.37=$(F $WeightedOutsideShares 6) effect=$(F ($WeightedOutsideShares-$WeightedValue) 6)"
Write-Output "  excess_assets_953.57=$(F $WeightedOutsideCash 6) effect=$(F ($WeightedOutsideCash-$WeightedValue) 6)"
foreach($X in $Compare){
 Write-Output "  $($X.Id) base=$(F $X.Value 6) rate=$(F $X.OutsideRate 6) g2=$(F $X.OutsideG 6) five=$(F $X.FiveYears 6) shares=$(F $X.OutsideShares 6) cash=$(F $X.OutsideCash 6)"
 Write-Output "    effects rate=$(F ($X.OutsideRate-$X.Value) 6) g2=$(F ($X.OutsideG-$X.Value) 6) five=$(F ($X.FiveYears-$X.Value) 6) shares=$(F ($X.OutsideShares-$X.Value) 6) cash=$(F ($X.OutsideCash-$X.Value) 6)"
}
