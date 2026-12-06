$ErrorActionPreference = 'Stop'

# LULU stage 05 comparison calculations. Monetary amounts are USD millions
# except per-share values. Decimal arithmetic is used throughout.
[decimal]$KnownTest = [decimal]1 / [decimal]8
if ($KnownTest -ne [decimal]0.125) { throw 'Decimal arithmetic test failed.' }

# Import the refute-stage definitions and corrected schedules without printing
# that script's report. This preserves the exact corrected model as the base.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Outside consensus, QDD Research aggregator, retrieved 2026-11-09.
# Its year labels 2027/2028/2029 correspond to LULU fiscal years ending in
# January 2027/2028/2029. Revenue is USD millions; EPS is USD/share.
$ConsensusAnnual = @(
    [pscustomobject]@{ Fiscal='FY2026'; End='2027-01-31'; Revenue=(D '10462'); EPS=(D '9.58') },
    [pscustomobject]@{ Fiscal='FY2027'; End='2028-01-31'; Revenue=(D '10365'); EPS=(D '8.54') },
    [pscustomobject]@{ Fiscal='FY2028'; End='2029-01-31'; Revenue=(D '10666'); EPS=(D '9.42') }
)

# Direct Q4 consensus from Yahoo Finance on 2026-11-09. Using the direct future
# quarter prevents the $0.86 H1 tariff-refund EPS benefit embedded in FY2026
# consensus from being spread mechanically into the post-valuation period.
[decimal]$ConsensusQ4Revenue = D '3260.000'
[decimal]$ConsensusQ4EPS = D '4.04'

# Latest complete actual fiscal-year seasonality (FY2025), from SEC filings.
# Q1 = H1 less Q2; Q4 = FY less nine months. Net income seasonality is used
# after rebasing every consensus EPS estimate to the run's constant share count.
[decimal[]]$RevenueQuarters = @((D '2370.660'),(D '2525.219'),(D '2565.920'),(D '3640.801'))
[decimal[]]$IncomeQuarters = @((D '314.572'),(D '370.905'),(D '306.835'),(D '586.871'))
[decimal]$RevenueFY25 = ($RevenueQuarters | Measure-Object -Sum).Sum
[decimal]$IncomeFY25 = ($IncomeQuarters | Measure-Object -Sum).Sum
[decimal[]]$RevenueWeights = @($RevenueQuarters | ForEach-Object { $_ / $RevenueFY25 })
[decimal[]]$IncomeWeights = @($IncomeQuarters | ForEach-Object { $_ / $IncomeFY25 })

# Convert annual EPS to net income on the run's 110.731025m diluted shares.
$ConsensusDetail = @()
foreach ($x in $ConsensusAnnual) {
    [decimal]$ni = $x.EPS * $Shares
    $ConsensusDetail += [pscustomobject]@{
        Fiscal=$x.Fiscal; End=$x.End; Revenue=$x.Revenue; NetIncome=$ni; EPS=$x.EPS
        RevQ=@($RevenueWeights | ForEach-Object { $_ * $x.Revenue })
        NIQ=@($IncomeWeights | ForEach-Object { $_ * $ni })
    }
}

# Each valuation period contains 84/91 of the ending fiscal Q4, Q1-Q3 of the
# following fiscal year, and 7/91 of that following year's Q4.
function Rebase-Period($current,$next) {
    [decimal]$rev = $current.RevQ[3]*(D '84')/(D '91') + $next.RevQ[0]+$next.RevQ[1]+$next.RevQ[2] + $next.RevQ[3]*(D '7')/(D '91')
    [decimal]$ni = $current.NIQ[3]*(D '84')/(D '91') + $next.NIQ[0]+$next.NIQ[1]+$next.NIQ[2] + $next.NIQ[3]*(D '7')/(D '91')
    [pscustomobject]@{Revenue=$rev;NetIncome=$ni;EPS=$ni/$Shares}
}
[decimal]$CurrentQ4Revenue = $ConsensusQ4Revenue
[decimal]$CurrentQ4NetIncome = $ConsensusQ4EPS*$Shares
[decimal]$ConsensusP1Revenue = $CurrentQ4Revenue*(D '84')/(D '91') + $ConsensusDetail[1].RevQ[0]+$ConsensusDetail[1].RevQ[1]+$ConsensusDetail[1].RevQ[2] + $ConsensusDetail[1].RevQ[3]*(D '7')/(D '91')
[decimal]$ConsensusP1NetIncome = $CurrentQ4NetIncome*(D '84')/(D '91') + $ConsensusDetail[1].NIQ[0]+$ConsensusDetail[1].NIQ[1]+$ConsensusDetail[1].NIQ[2] + $ConsensusDetail[1].NIQ[3]*(D '7')/(D '91')
$ConsensusP1 = [pscustomobject]@{Revenue=$ConsensusP1Revenue;NetIncome=$ConsensusP1NetIncome;EPS=$ConsensusP1NetIncome/$Shares}
$ConsensusP2 = Rebase-Period $ConsensusDetail[1] $ConsensusDetail[2]

# Corrected model comparison series: probability-weighted path and O2, the
# highest-probability representative outcome. The equity floor does not affect
# income-statement series.
function Get-WeightedModelRow([int]$index) {
    [decimal]$rev=0;[decimal]$ni=0
    foreach($m in $TimingFix){$rev += $m.Rows[$index].Revenue*$m.Probability;$ni += $m.Rows[$index].NI*$m.Probability}
    [pscustomobject]@{Revenue=$rev;NetIncome=$ni;EPS=$ni/$Shares}
}
$WeightedP1 = Get-WeightedModelRow 0
$WeightedP2 = Get-WeightedModelRow 1
$O2P1 = [pscustomobject]@{Revenue=$TimingFix[1].Rows[0].Revenue;NetIncome=$TimingFix[1].Rows[0].NI;EPS=$TimingFix[1].Rows[0].NI/$Shares}
$O2P2 = [pscustomobject]@{Revenue=$TimingFix[1].Rows[1].Revenue;NetIncome=$TimingFix[1].Rows[1].NI;EPS=$TimingFix[1].Rows[1].NI/$Shares}

# Split consensus minus O2 net-income gap into basis, scale and residual margin.
# Basis is the after-tax Q2 normalized other-income run rate excluded from the
# model: ($13.698m reported other income - $4.1m tariff-refund interest) * 4.
[decimal]$NormalizedOtherIncomePretax = ((D '13.698')-(D '4.100'))*(D '4')
function Get-Gap($consensus,$o2,[decimal]$taxRate) {
    [decimal]$gap = $consensus.NetIncome-$o2.NetIncome
    [decimal]$basis = $NormalizedOtherIncomePretax*(1-$taxRate)
    [decimal]$o2Margin = $o2.NetIncome/$o2.Revenue
    [decimal]$scale = ($consensus.Revenue-$o2.Revenue)*$o2Margin
    [decimal]$margin = $gap-$basis-$scale
    [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;O2NetMargin=$o2Margin}
}
$GapP1 = Get-Gap $ConsensusP1 $O2P1 (D '0.30')
$GapP2 = Get-Gap $ConsensusP2 $O2P2 (D '0.295')

# Outside-method diagnostics, changing one convention at a time from the
# corrected probability-weighted model. Minivaluator states 10% discounting
# and 2% perpetual FCF growth; neither is applied.
function Build-CorrectedAt([decimal]$rate,[decimal]$growth) {
    [decimal]$savedG=$G
    $script:G=$growth
    $set=@($Scenarios|ForEach-Object{Build (Copy-Scenario $_) $FY25Filed $OpeningNWCRolled $OpeningLeaseRolled $ExcessAssetsRolled $rate})
    $script:G=$savedG
    return $set
}
$At10 = Build-CorrectedAt (D '0.10') (D '0.03')
$At2G = Build-CorrectedAt $R (D '0.02')

# Five-year explicit-horizon diagnostic. It changes only the terminal date from
# P10 to P5, retaining the model's 3% perpetuity convention and each outcome's
# P5 ratios; it does not import MiniValuator's unspecified 8.26x exit metric.
function Get-FiveYearValue($m,$s) {
    [decimal]$pv=0
    for($i=0;$i -lt 5;$i++){$pv += $m.Rows[$i].OwnerCash*$m.Rows[$i].DF}
    [decimal]$tvPV=0
    if($s.EventPeriod -eq 0){
        $z=$m.Rows[4]
        [decimal]$a6=$z.A*(1+$G);[decimal]$c6=$z.C*(1+$G);[decimal]$w6=$z.W*(1+$G);[decimal]$rev6=$a6+$c6+$w6
        [decimal]$op6=$a6*$s.MA[4]+$c6*$s.MC[4]+$w6*$s.MW[4]-$rev6*$s.Corp[4]
        [decimal]$ni6=$op6*(1-$s.Tax[4]);[decimal]$da6=$rev6*$s.DA[4];[decimal]$capex6=$rev6*$s.Capex[4]
        [decimal]$nwc6=$rev6*$s.NWC[4];[decimal]$lease6=$rev6*$s.Lease[4]
        [decimal]$owner6=$ni6+$da6-$capex6-($nwc6-$z.NWC)-($lease6-$z.Lease)
        [decimal]$tv=$owner6/($R-$G)
        $tvPV=$tv*$z.DF
    }
    [decimal]$unfloored=$ExcessAssetsRolled+$pv+$tvPV
    [decimal]$equity=if($unfloored -gt 0){$unfloored}else{0}
    [pscustomobject]@{PerShare=$equity/$Shares;PV=$pv;TVPV=$tvPV;Unfloored=$unfloored/$Shares}
}
$At5=@()
for($i=0;$i -lt 4;$i++){$At5 += Get-FiveYearValue $TimingFix[$i] $Scenarios[$i]}

function Weighted-Value($set){[decimal](($set|ForEach-Object{$_.PerShare*$_.Probability}|Measure-Object -Sum).Sum)}
[decimal]$CorrectedWeighted=Weighted-Value $TimingFix
[decimal]$At10Weighted=Weighted-Value $At10
[decimal]$At2GWeighted=Weighted-Value $At2G

Write-Output "TEST|1/8=$KnownTest|prob=$((($Scenarios|Measure-Object Probability -Sum).Sum))|revweights=$(($RevenueWeights|Measure-Object -Sum).Sum)|niweights=$(($IncomeWeights|Measure-Object -Sum).Sum)"
foreach($x in $ConsensusDetail){Write-Output ("ANNUAL|{0}|End={1}|Revenue={2:N6}|NetIncomeRebased={3:N6}|EPS={4:N6}" -f $x.Fiscal,$x.End,$x.Revenue,$x.NetIncome,$x.EPS)}
Write-Output ("CURRENT_BRIDGE|Q4ConsensusRevenue={0:N6}|Q4ConsensusNIRebased={1:N6}|Q4ConsensusEPS={2:N6}" -f $CurrentQ4Revenue,$CurrentQ4NetIncome,$ConsensusQ4EPS)
for($i=0;$i -lt 4;$i++){Write-Output ("SEASON|Q{0}|RevWeight={1:P8}|NIWeight={2:P8}" -f ($i+1),$RevenueWeights[$i],$IncomeWeights[$i])}
$rows=@(
    [pscustomobject]@{Period='P1';Series='Consensus';X=$ConsensusP1},[pscustomobject]@{Period='P1';Series='Weighted';X=$WeightedP1},[pscustomobject]@{Period='P1';Series='O2';X=$O2P1},
    [pscustomobject]@{Period='P2';Series='Consensus';X=$ConsensusP2},[pscustomobject]@{Period='P2';Series='Weighted';X=$WeightedP2},[pscustomobject]@{Period='P2';Series='O2';X=$O2P2}
)
foreach($row in $rows){Write-Output ("COMPARE|{0}|{1}|Revenue={2:N8}|NetIncome={3:N8}|EPS={4:N8}" -f $row.Period,$row.Series,$row.X.Revenue,$row.X.NetIncome,$row.X.EPS)}
Write-Output ("GAP|P1|Total={0:N8}|Basis={1:N8}|Scale={2:N8}|Margin={3:N8}|Check={4:N8}|O2Margin={5:P8}" -f $GapP1.Gap,$GapP1.Basis,$GapP1.Scale,$GapP1.Margin,($GapP1.Basis+$GapP1.Scale+$GapP1.Margin),$GapP1.O2NetMargin)
Write-Output ("GAP|P2|Total={0:N8}|Basis={1:N8}|Scale={2:N8}|Margin={3:N8}|Check={4:N8}|O2Margin={5:P8}" -f $GapP2.Gap,$GapP2.Basis,$GapP2.Scale,$GapP2.Margin,($GapP2.Basis+$GapP2.Scale+$GapP2.Margin),$GapP2.O2NetMargin)
for($i=0;$i -lt 4;$i++){
    Write-Output ("BRIDGE|{0}|Base={1:N8}|Rate10={2:N8}|RateEffect={3:N8}|Growth2={4:N8}|GrowthEffect={5:N8}|Horizon5={6:N8}|HorizonEffect={7:N8}" -f $TimingFix[$i].Id,$TimingFix[$i].PerShare,$At10[$i].PerShare,($At10[$i].PerShare-$TimingFix[$i].PerShare),$At2G[$i].PerShare,($At2G[$i].PerShare-$TimingFix[$i].PerShare),$At5[$i].PerShare,($At5[$i].PerShare-$TimingFix[$i].PerShare))
}
[decimal]$At5Weighted=0
for($i=0;$i -lt 4;$i++){$At5Weighted += $At5[$i].PerShare*$Scenarios[$i].Probability}
Write-Output ("BRIDGE_WEIGHTED|Base={0:N8}|Rate10={1:N8}|RateEffect={2:N8}|Growth2={3:N8}|GrowthEffect={4:N8}|Horizon5={5:N8}|HorizonEffect={6:N8}" -f $CorrectedWeighted,$At10Weighted,($At10Weighted-$CorrectedWeighted),$At2GWeighted,($At2GWeighted-$CorrectedWeighted),$At5Weighted,($At5Weighted-$CorrectedWeighted))
