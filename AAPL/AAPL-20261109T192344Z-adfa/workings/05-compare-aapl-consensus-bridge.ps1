# AAPL Compare stage: consensus rebasing, gap decomposition, and outside-method bridges.
# Valuation date 2026-11-09. USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\03-model-aapl-dcf.ps1" | Out-Null

# Refute R1 correction, reproduced from the filed quarterly operating expenses
# and the midpoint of management's December-quarter guidance.
[decimal]$q1Fy26Opex = 10887+7492
[decimal]$q2Fy26Opex = (34035+22315)-$q1Fy26Opex-(11699+7376)
[decimal]$q3Fy26Opex = 11699+7376
[decimal]$q4Fy26Opex = (45765+29774)-(34035+22315)
[decimal]$guidedQ1Fy27Opex = 20600
[decimal]$guidedGrowth = $guidedQ1Fy27Opex/$q1Fy26Opex
[decimal]$correctedP1Opex = $guidedQ1Fy27Opex*7/13 + ($q2Fy26Opex+$q3Fy26Opex+$q4Fy26Opex)*$guidedGrowth + ($guidedQ1Fy27Opex*$guidedGrowth)*6/13

$R1DeltaNi = @{}
$CorrectedValue = @{}
foreach($outcome in $Outcomes) {
    $p1 = $Results[$outcome.Id].Rows[0]
    [decimal]$modeledOpex = $p1.RandD+$p1.Sga
    [decimal]$deltaNi = ($modeledOpex-$correctedP1Opex)*(1-$p1.TaxRate)
    $R1DeltaNi[$outcome.Id] = $deltaNi
    $CorrectedValue[$outcome.Id] = $Results[$outcome.Id].PerShare + $deltaNi/$p1.DiscountFactor/$Shares
}

# MarketScreener consensus as displayed 2026-11-09. Quarterly entries do not
# exactly sum to its broader-coverage annual series, so scale each fiscal year's
# quarters pro rata to the stated annual consensus before calendar rebasing.
$ConsensusAnnual = @{
    FY27 = [pscustomobject]@{ Revenue=[decimal]527224; NetIncome=[decimal]135499; Ebit=[decimal]162674; Ebt=[decimal]162458 }
    FY28 = [pscustomobject]@{ Revenue=[decimal]569242; NetIncome=[decimal]149603; Ebit=[decimal]180047; Ebt=[decimal]179160 }
    FY29 = [pscustomobject]@{ Revenue=[decimal]603921; NetIncome=[decimal]159644; Ebit=[decimal]191991; Ebt=[decimal]188978 }
}
$QuarterRevenue = @{
    FY27 = @([decimal]156459,[decimal]124000,[decimal]120214,[decimal]123666)
    FY28 = @([decimal]169524,[decimal]136651,[decimal]132134,[decimal]138226)
}
$QuarterNi = @{
    FY27 = @([decimal]42562,[decimal]31161,[decimal]29816,[decimal]31120)
    FY28 = @([decimal]46641,[decimal]34559,[decimal]32830,[decimal]35782)
}

function Scale-Quarters($values,[decimal]$annual) {
    [decimal]$sum = ($values | Measure-Object -Sum).Sum
    [decimal]$factor = $annual/$sum
    return ,@($values | ForEach-Object { [decimal]$_*$factor })
}
$Rev27 = Scale-Quarters $QuarterRevenue.FY27 $ConsensusAnnual.FY27.Revenue
$Rev28 = Scale-Quarters $QuarterRevenue.FY28 $ConsensusAnnual.FY28.Revenue
$Ni27 = Scale-Quarters $QuarterNi.FY27 $ConsensusAnnual.FY27.NetIncome
$Ni28 = Scale-Quarters $QuarterNi.FY28 $ConsensusAnnual.FY28.NetIncome
[decimal]$fy29Q1Revenue = $Rev28[0]*($ConsensusAnnual.FY29.Revenue/$ConsensusAnnual.FY28.Revenue)
[decimal]$fy29Q1Ni = $Ni28[0]*($ConsensusAnnual.FY29.NetIncome/$ConsensusAnnual.FY28.NetIncome)

function Rebase-PeriodOne($fy27,$fy28) {
    return [decimal]7/13*$fy27[0] + $fy27[1]+$fy27[2]+$fy27[3] + [decimal]6/13*$fy28[0]
}
function Rebase-PeriodTwo($fy28,[decimal]$fy29Q1) {
    return [decimal]7/13*$fy28[0] + $fy28[1]+$fy28[2]+$fy28[3] + [decimal]6/13*$fy29Q1
}
[decimal]$consensusP1Revenue = Rebase-PeriodOne $Rev27 $Rev28
[decimal]$consensusP1Ni = Rebase-PeriodOne $Ni27 $Ni28
[decimal]$consensusP2Revenue = Rebase-PeriodTwo $Rev28 $fy29Q1Revenue
[decimal]$consensusP2Ni = Rebase-PeriodTwo $Ni28 $fy29Q1Ni

Write-Output ('CONSENSUS_SCALE rev27={0:N9} rev28={1:N9} ni27={2:N9} ni28={3:N9}' -f ($ConsensusAnnual.FY27.Revenue/(($QuarterRevenue.FY27|Measure-Object -Sum).Sum)),($ConsensusAnnual.FY28.Revenue/(($QuarterRevenue.FY28|Measure-Object -Sum).Sum)),($ConsensusAnnual.FY27.NetIncome/(($QuarterNi.FY27|Measure-Object -Sum).Sum)),($ConsensusAnnual.FY28.NetIncome/(($QuarterNi.FY28|Measure-Object -Sum).Sum)))
Write-Output ('CONSENSUS P1 revenue={0:N6} ni={1:N6} eps={2:N8}' -f $consensusP1Revenue,$consensusP1Ni,($consensusP1Ni/$Shares))
Write-Output ('CONSENSUS P2 revenue={0:N6} ni={1:N6} eps={2:N8} derived_fy29q1_rev={3:N6} derived_fy29q1_ni={4:N6}' -f $consensusP2Revenue,$consensusP2Ni,($consensusP2Ni/$Shares),$fy29Q1Revenue,$fy29Q1Ni)

# Probability-weighted model series. O6 has no operating statements and is kept
# at zero, consistent with its event/recovery valuation path.
foreach($periodIndex in 0..1) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNi = 0
    foreach($outcome in $Outcomes) {
        $row = $Results[$outcome.Id].Rows[$periodIndex]
        [decimal]$ni = $row.NetIncome
        if($periodIndex -eq 0) { $ni += $R1DeltaNi[$outcome.Id] }
        $weightedRevenue += $outcome.Probability*$row.Revenue
        $weightedNi += $outcome.Probability*$ni
    }
    Write-Output ('MODEL_WEIGHTED P{0} revenue={1:N6} ni={2:N6} eps={3:N8}' -f ($periodIndex+1),$weightedRevenue,$weightedNi,($weightedNi/$Shares))
    $o2row = $Results.O2.Rows[$periodIndex]
    [decimal]$o2ni = $o2row.NetIncome
    if($periodIndex -eq 0) { $o2ni += $R1DeltaNi.O2 }
    Write-Output ('MODEL_O2 P{0} revenue={1:N6} ni={2:N6} eps={3:N8} interest={4:N6} margin={5:P6}' -f ($periodIndex+1),$o2row.Revenue,$o2ni,($o2ni/$Shares),$o2row.Interest,($o2ni/$o2row.Revenue))
}

# Net-income gap decomposition. Consensus OI&E is the annual EBIT-to-EBT
# difference, allocated in proportion to revenue and rebased to the run periods.
function Get-RebasedOie([int]$period) {
    [decimal]$rate27 = ($ConsensusAnnual.FY27.Ebt-$ConsensusAnnual.FY27.Ebit)/$ConsensusAnnual.FY27.Revenue
    [decimal]$rate28 = ($ConsensusAnnual.FY28.Ebt-$ConsensusAnnual.FY28.Ebit)/$ConsensusAnnual.FY28.Revenue
    [decimal]$rate29 = ($ConsensusAnnual.FY29.Ebt-$ConsensusAnnual.FY29.Ebit)/$ConsensusAnnual.FY29.Revenue
    if($period -eq 1) {
        return [decimal]7/13*$Rev27[0]*$rate27 + ($Rev27[1]+$Rev27[2]+$Rev27[3])*$rate27 + [decimal]6/13*$Rev28[0]*$rate28
    }
    return [decimal]7/13*$Rev28[0]*$rate28 + ($Rev28[1]+$Rev28[2]+$Rev28[3])*$rate28 + [decimal]6/13*$fy29Q1Revenue*$rate29
}
foreach($period in 1..2) {
    $row = $Results.O2.Rows[$period-1]
    [decimal]$modelNi = $row.NetIncome
    if($period -eq 1) { $modelNi += $R1DeltaNi.O2 }
    [decimal]$consRevenue = if($period -eq 1){$consensusP1Revenue}else{$consensusP2Revenue}
    [decimal]$consNi = if($period -eq 1){$consensusP1Ni}else{$consensusP2Ni}
    [decimal]$gap = $consNi-$modelNi
    [decimal]$basis = ($row.Interest + (Get-RebasedOie $period))*(1-[decimal]0.17)
    [decimal]$scale = ($consRevenue-$row.Revenue)*($modelNi/$row.Revenue)
    [decimal]$margin = $gap-$basis-$scale
    Write-Output ('GAP P{0} gap={1:N6} basis={2:N6} scale={3:N6} margin={4:N6} check={5:N12} consensus_oie={6:N6}' -f $period,$gap,$basis,$scale,$margin,($basis+$scale+$margin-$gap),(Get-RebasedOie $period))
}

# Corrected weighted base value after Refute R1.
[decimal]$weightedBase = 0
foreach($outcome in $Outcomes) { $weightedBase += $outcome.Probability*$CorrectedValue[$outcome.Id] }
Write-Output ('BRIDGE_BASE corrected_weighted={0:N8}' -f $weightedBase)

function Get-RateBridge([decimal]$rate) {
    $factors=@(); [decimal]$factor=1
    foreach($period in 1..10){$factor*=(1+$rate);$factors+=$factor}
    [decimal]$weighted=0
    foreach($outcome in $Outcomes) {
        $result=$Results[$outcome.Id]; [decimal]$pv=0
        foreach($i in 0..9) {
            [decimal]$cash=$result.Rows[$i].OwnerCash
            if($i -eq 0){$cash+=$R1DeltaNi[$outcome.Id]}
            $pv += $cash/$factors[$i]
        }
        [decimal]$pvTerminal=($result.TerminalOwnerCash/($rate-$outcome.TerminalGrowth))/$factors[9]
        [decimal]$value=($pv+$pvTerminal+$NetExcessAssets)/$Shares
        if($value -lt 0){$value=0}
        $weighted += $outcome.Probability*$value
    }
    return $weighted
}
[decimal]$henryRateValue=Get-RateBridge ([decimal]0.0976)

# One-at-a-time 6% terminal-growth bridge using the model's existing P10 ratios.
[decimal]$weightedSixGrowth=0
foreach($outcome in $Outcomes) {
    $clone=[ordered]@{}
    foreach($key in $outcome.Keys){$clone[$key]=$outcome[$key]}
    $clone.TerminalGrowth=[decimal]0.06
    $x=Invoke-Outcome $clone $L
    [decimal]$value=$x.PerShare+$R1DeltaNi[$outcome.Id]/$x.Rows[0].DiscountFactor/$Shares
    $weightedSixGrowth += $outcome.Probability*$value
}

# One-at-a-time terminal ROIC bridge to Henry's 110.16% CV-year ROIC.
[decimal]$henryRoc=[decimal]1.1016
[decimal]$weightedHenryRoc=0
foreach($outcome in $Outcomes) {
    $x=$Results[$outcome.Id]
    [decimal]$requiredInvestment=$x.TerminalNopat*$outcome.TerminalGrowth/$henryRoc
    [decimal]$newTerminalCash=$x.TerminalOwnerCash-(1-$L)*($requiredInvestment-$x.TerminalNetInvestment)
    [decimal]$newPvTerminal=($newTerminalCash/($R-$outcome.TerminalGrowth))/$x.Rows[9].DiscountFactor
    [decimal]$equity=$x.PvFlows + $R1DeltaNi[$outcome.Id]/$x.Rows[0].DiscountFactor + $newPvTerminal + $NetExcessAssets
    [decimal]$value=$equity/$Shares
    if($value -lt 0){$value=0}
    $weightedHenryRoc += $outcome.Probability*$value
}

# One-at-a-time five-year explicit horizon, using P5 ratios and each model g.
function Get-FiveYearValue($outcome) {
    $x=$Results[$outcome.Id]; $row=$x.Rows[4]; [decimal]$g=$outcome.TerminalGrowth
    [decimal]$terminalRevenue=$row.Revenue*(1+$g)
    [decimal]$terminalProduct=($row.iPhone+$row.Mac+$row.iPad+$row.Wearables)*(1+$g)
    [decimal]$terminalServices=$row.Services*(1+$g)
    [decimal]$gp=$terminalProduct*([decimal]$outcome.ProductGm[4]/100)+$terminalServices*([decimal]$outcome.ServiceGm[4]/100)
    [decimal]$opinc=$gp-$terminalRevenue*([decimal]$outcome.RandD[4]/100)-$terminalRevenue*([decimal]$outcome.Sga[4]/100)
    [decimal]$interest=$row.Debt*([decimal]0.0526)
    [decimal]$taxRate=[decimal]$outcome.Tax[4]/100
    [decimal]$pretax=$opinc-$interest
    [decimal]$ni=$pretax*(1-$taxRate)
    [decimal]$da=$terminalRevenue*([decimal]$outcome.Da[4]/100)
    [decimal]$capex=$terminalRevenue*([decimal]$outcome.Capex[4]/100)
    [decimal]$nwc=$terminalRevenue*([decimal]$outcome.NwcPct[4]/100)
    [decimal]$wc=$nwc-$row.Nwc
    [decimal]$other=$terminalRevenue*([decimal]$outcome.OtherReinv[4]/100)
    [decimal]$netInv=$capex-$da+$wc+$other
    [decimal]$terminalCash=$ni+$da-$capex-$wc-$other+$L*$netInv
    [decimal]$pv=0
    foreach($i in 0..4){[decimal]$cash=$x.Rows[$i].OwnerCash;if($i -eq 0){$cash+=$R1DeltaNi[$outcome.Id]};$pv+=$cash/$x.Rows[$i].DiscountFactor}
    [decimal]$pvTerminal=($terminalCash/($R-$g))/$row.DiscountFactor
    [decimal]$value=($pv+$pvTerminal+$NetExcessAssets)/$Shares
    if($value -lt 0){$value=0}
    return $value
}
[decimal]$weightedFiveYear=0
foreach($outcome in $Outcomes){$weightedFiveYear+=$outcome.Probability*(Get-FiveYearValue $outcome)}

[decimal]$weightedHenryShares=$weightedBase*$Shares/[decimal]14840
Write-Output ('BRIDGE Henry_rate_9.76 value={0:N8} effect={1:N8}' -f $henryRateValue,($henryRateValue-$weightedBase))
Write-Output ('BRIDGE Henry_horizon_5 value={0:N8} effect={1:N8}' -f $weightedFiveYear,($weightedFiveYear-$weightedBase))
Write-Output ('BRIDGE Henry_g_6 value={0:N8} effect={1:N8}' -f $weightedSixGrowth,($weightedSixGrowth-$weightedBase))
Write-Output ('BRIDGE Henry_roc_110.16 value={0:N8} effect={1:N8}' -f $weightedHenryRoc,($weightedHenryRoc-$weightedBase))
Write-Output ('BRIDGE Henry_shares_14840 value={0:N8} effect={1:N8}' -f $weightedHenryShares,($weightedHenryShares-$weightedBase))

