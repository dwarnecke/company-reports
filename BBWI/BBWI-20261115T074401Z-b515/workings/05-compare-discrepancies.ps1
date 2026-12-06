# BBWI stage 05 outside-comparison calculations. USD millions except per-share amounts.
# Reuses the independently reconstructed stage-04 driver definitions, then performs new calculations here.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
. .\04-refute-audit.ps1 | Out-Null

function Get-ModelMetrics([object]$o) {
    [decimal]$debt=$openingDebt
    [decimal]$priorRevenue=0
    [decimal[]]$revenues=@(); [decimal[]]$netIncome=@(); [decimal[]]$eps=@()
    for($i=0;$i-lt 10;$i++){
        [decimal]$revenue=if($i-eq 0){$o.Start}else{$priorRevenue*(1+$o.Growth[$i])}
        [decimal]$op=$revenue*$o.Margin[$i]
        [decimal]$pretax=$op-($debt*$o.Interest[$i])
        [decimal]$ni=if($pretax-gt 0){$pretax*(1-$o.Tax[$i])}else{$pretax}
        [decimal]$netInvestment=$revenue*($o.Capex[$i]-$o.DA[$i]+$o.WC[$i]+$o.Other[$i])
        $debt += $L*$netInvestment
        $revenues += $revenue; $netIncome += $ni; $eps += $ni/$shares; $priorRevenue=$revenue
    }
    [pscustomobject]@{Revenue=$revenues;NetIncome=$netIncome;EPS=$eps}
}

function Get-O5Metrics {
    [decimal]$start=$fy26MidExact*(D '0.90')
    [decimal[]]$revenue=@($start,($start*(D '0.88')),($start*(D '0.88')*(D '0.85')))
    [decimal[]]$margin=A @('0.030','0','-0.030')
    [decimal[]]$interest=A @('0.070','0.100','0.120')
    [decimal[]]$ni=@()
    for($i=0;$i-lt 3;$i++){$ni += ($revenue[$i]*$margin[$i])-($openingDebt*$interest[$i])}
    [pscustomobject]@{Revenue=$revenue;NetIncome=$ni;EPS=[decimal[]]($ni|ForEach-Object{$_/$shares})}
}

$outcomes=Build-Outcomes $true
$metrics=@{}
foreach($o in $outcomes){$metrics[$o.Id]=Get-ModelMetrics $o}
$metrics['O5']=Get-O5Metrics
$prob=[ordered]@{O1=D '0.25';O2=D '0.44';O3=D '0.21';O4=D '0.08';O5=D '0.02'}

[decimal[]]$weightedRevenue=@(0,0); [decimal[]]$weightedNi=@(0,0); [decimal[]]$weightedEps=@(0,0)
foreach($id in $prob.Keys){
    for($i=0;$i-lt 2;$i++){
        $weightedRevenue[$i]+=$prob[$id]*$metrics[$id].Revenue[$i]
        $weightedNi[$i]+=$prob[$id]*$metrics[$id].NetIncome[$i]
    }
}
for($i=0;$i-lt 2;$i++){$weightedEps[$i]=$weightedNi[$i]/$shares}

# Consensus source inputs: S&P Global data shown by StockAnalysis as of 2026-11-13,
# plus QDD's disclosed FY2029 consensus because StockAnalysis hides that year.
$consFy27Revenue=D '7110'; $consFy28Revenue=D '7230'; $consFy29Revenue=D '7411'
$consFy27Eps=D '2.71'; $consFy28Eps=D '2.78'; $consFy29Eps=D '3.05'
$consQ3Fy27Revenue=D '1550'; $consQ3Fy27Eps=D '0.11'
$reportedH1Revenue=D '2892'; $reportedH1AdjustedEps=D '0.94'
$fy25Q4RevenueShare=(D '2724')/(D '7291')
$fy25Q4AdjustedEpsShare=(D '2.05')/(D '3.21')
$currentQ4Revenue=$consFy27Revenue-$reportedH1Revenue-$consQ3Fy27Revenue
$currentQ4Eps=$consFy27Eps-$reportedH1AdjustedEps-$consQ3Fy27Eps
$nextQ4Revenue=$consFy28Revenue*$fy25Q4RevenueShare
$followingQ4Revenue=$consFy29Revenue*$fy25Q4RevenueShare
$nextQ4Eps=$consFy28Eps*$fy25Q4AdjustedEpsShare
$followingQ4Eps=$consFy29Eps*$fy25Q4AdjustedEpsShare

# Same timing convention as the DCF: 90% of current Q4 remains and 10% of the following Q4 is included.
[decimal[]]$consRevenue=@(
    (((D '0.90')*$currentQ4Revenue)+$consFy28Revenue-((D '0.90')*$nextQ4Revenue)),
    (((D '0.90')*$nextQ4Revenue)+$consFy29Revenue-((D '0.90')*$followingQ4Revenue))
)
[decimal[]]$consEps=@(
    (((D '0.90')*$currentQ4Eps)+$consFy28Eps-((D '0.90')*$nextQ4Eps)),
    (((D '0.90')*$nextQ4Eps)+$consFy29Eps-((D '0.90')*$followingQ4Eps))
)
[decimal[]]$consNi=@(($consEps[0]*$shares),($consEps[1]*$shares))

$o2m=$metrics['O2']
for($i=0;$i-lt 2;$i++){
    [decimal]$gap=$consNi[$i]-$o2m.NetIncome[$i]
    [decimal]$o2Margin=$o2m.NetIncome[$i]/$o2m.Revenue[$i]
    [decimal]$scale=($consRevenue[$i]-$o2m.Revenue[$i])*$o2Margin
    [decimal]$marginResidual=$gap-$scale
    Write-Output ("GAP P{0}: total={1:N6}; scale={2:N6}; marginResidual={3:N6}; check={4:N6}" -f ($i+1),$gap,$scale,$marginResidual,($scale+$marginResidual))
}

Write-Output ("SEASONAL_INPUTS: revenueQ4share={0:N8}; epsQ4share={1:N8}; currentQ4rev={2:N6}; currentQ4eps={3:N6}" -f $fy25Q4RevenueShare,$fy25Q4AdjustedEpsShare,$currentQ4Revenue,$currentQ4Eps)
for($i=0;$i-lt 2;$i++){
    Write-Output ("CONSENSUS P{0}: revenue={1:N6}; NI={2:N6}; EPS={3:N6}" -f ($i+1),$consRevenue[$i],$consNi[$i],$consEps[$i])
    Write-Output ("WEIGHTED P{0}: revenue={1:N6}; NI={2:N6}; EPS={3:N6}" -f ($i+1),$weightedRevenue[$i],$weightedNi[$i],$weightedEps[$i])
    Write-Output ("O2 P{0}: revenue={1:N6}; NI={2:N6}; EPS={3:N6}" -f ($i+1),$o2m.Revenue[$i],$o2m.NetIncome[$i],$o2m.EPS[$i])
}

function Weighted-Value([decimal]$rate){
    [decimal]$value=0
    foreach($o in $outcomes){$value += $o.P*(Value-Outcome $o $rate $L).PerShare}
    $value # O5 remains floored at zero.
}

function Value-FiveYear([object]$o){
    $v=Value-Outcome $o
    [decimal]$pv=0
    for($i=0;$i-lt 5;$i++){$pv += $v.Cash[$i]/(Factor $r ($i+1))}
    [decimal]$rev6=$v.Revenue[4]*(1+$o.G)
    [decimal]$op6=$rev6*$o.Margin[4]
    [decimal]$pt6=$op6-($v.Debt[4]*$o.Interest[4])
    [decimal]$ni6=if($pt6-gt 0){$pt6*(1-$o.Tax[4])}else{$pt6}
    [decimal]$netInv6=$rev6*($o.Capex[4]-$o.DA[4]+$o.WC[4]+$o.Other[4])
    [decimal]$cash6=$ni6-$netInv6+($L*$netInv6)
    [decimal]$tv=$cash6/($r-$o.G)
    ($pv+($tv/(Factor $r 5))+$excessAssets)/$shares
}

[decimal]$central=Weighted-Value $r
[decimal]$rate85=Weighted-Value (D '0.085')
[decimal]$rate10=Weighted-Value (D '0.10')
[decimal]$fiveYear=0
foreach($o in $outcomes){$fiveYear += $o.P*(Value-FiveYear $o)}

# Morningstar no-moat diagnostic: keep O1 growth, but raise terminal reinvestment until g/reinvestment equals r.
$o1=($outcomes|Where-Object Id -eq 'O1')[0]
$o1v=Value-Outcome $o1
[decimal]$nopat11=$o1v.Revenue[9]*(1+$o1.G)*$o1.Margin[9]*(1-$o1.Tax[9])
[decimal]$requiredReinvestment=($o1.G/$r)*$nopat11
[decimal]$extraReinvestment=$requiredReinvestment-$o1v.TerminalReinvestment
[decimal]$terminalOwnerReduction=(1-$L)*$extraReinvestment
[decimal]$o1NoMoatEffect=-$terminalOwnerReduction/(Factor $r 10)/($r-$o1.G)/$shares
[decimal]$weightedNoMoatEffect=$o1.P*$o1NoMoatEffect

Write-Output ("BRIDGE: central={0:N8}; rate8.5={1:N8}; effect={2:N8}; rate10={3:N8}; effect={4:N8}; fiveYear={5:N8}; effect={6:N8}" -f $central,$rate85,($rate85-$central),$rate10,($rate10-$central),$fiveYear,($fiveYear-$central))
Write-Output ("NO_MOAT: requiredReinvestment={0:N8}; extra={1:N8}; O1effect={2:N8}; weightedEffect={3:N8}" -f $requiredReinvestment,$extraReinvestment,$o1NoMoatEffect,$weightedNoMoatEffect)
