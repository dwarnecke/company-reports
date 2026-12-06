# Sandisk (SNDK) stage 05 outside-research comparison calculations
# All monetary amounts are USD millions except per-share values.
# Period 1 is 2026-11-11 to 2027-11-10; period 2 is the next twelve months.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function N([decimal]$Value, [int]$Digits = 2) {
    return $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}

# Required decimal-arithmetic check.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

# Load the independently recomputed and Refute-corrected schedules. Suppress that
# script's report output, but retain its functions, inputs and $corrected models.
. .\04-refute-recompute.ps1 | Out-Null

# Consensus inputs. Tenet Investing's Nov. 10, 2026 snapshot supplies fiscal-year
# revenue and Street-basis net income. Benzinga supplies Q2 FY2027 revenue and EPS.
# The company supplies actual Q1 FY2027 non-GAAP net income and Q2 guided shares.
$consensus = [ordered]@{
    FY27Revenue = D '49900'
    FY27NetIncome = D '34200'
    FY28Revenue = D '61100'
    FY28NetIncome = D '41200'
    FY29Revenue = D '62300'
    FY29NetIncome = D '38600'
    Q1FY27Revenue = D '11031'
    Q1FY27NonGaapNetIncome = D '7624'
    Q2FY27Revenue = D '12500'
    Q2FY27StreetEPS = D '56.92'
    Q2FY27GuidedShares = D '151'
}
$consensus.Q2FY27NetIncome = $consensus.Q2FY27StreetEPS * $consensus.Q2FY27GuidedShares
$q3q4Revenue = $consensus.FY27Revenue - $consensus.Q1FY27Revenue - $consensus.Q2FY27Revenue
$q3q4NetIncome = $consensus.FY27NetIncome - $consensus.Q1FY27NonGaapNetIncome - $consensus.Q2FY27NetIncome

# Calendarization: 52/91 of Q2 FY2027 remains after the valuation date. The known
# Q3+Q4 FY2027 residual is included in full. The annual FY2028/FY2029 estimates
# are spread evenly by day because no complete quarterly consensus is published.
$p1ConsensusRevenue = $consensus.Q2FY27Revenue*(D '52')/(D '91') + $q3q4Revenue + $consensus.FY28Revenue*(D '133')/(D '366')
$p1ConsensusNetIncome = $consensus.Q2FY27NetIncome*(D '52')/(D '91') + $q3q4NetIncome + $consensus.FY28NetIncome*(D '133')/(D '366')
$p2ConsensusRevenue = $consensus.FY28Revenue*(D '233')/(D '366') + $consensus.FY29Revenue*(D '133')/(D '365')
$p2ConsensusNetIncome = $consensus.FY28NetIncome*(D '233')/(D '366') + $consensus.FY29NetIncome*(D '133')/(D '365')

$modelPeriods = [ordered]@{}
foreach ($p in 0..1) {
    $wr=[decimal]0; $wn=[decimal]0
    foreach ($id in $cfg.Keys) {
        $wr += $cfg[$id].Probability * $corrected[$id].Rows[$p].Revenue
        $wn += $cfg[$id].Probability * $corrected[$id].Rows[$p].NI
    }
    $modelPeriods["P$($p+1)"] = [pscustomobject]@{
        WeightedRevenue=$wr
        WeightedNI=$wn
        O6Revenue=$corrected.O6.Rows[$p].Revenue
        O6NI=$corrected.O6.Rows[$p].NI
    }
}

$consensusPeriods = [ordered]@{
    P1=[pscustomobject]@{Revenue=$p1ConsensusRevenue;NI=$p1ConsensusNetIncome}
    P2=[pscustomobject]@{Revenue=$p2ConsensusRevenue;NI=$p2ConsensusNetIncome}
}

# Gap decomposition against the highest-probability outcome O6.
# Basis estimates only the named SBC convention: consensus excludes it, while the
# policy model expenses it. The TTM filing ratio is 270 / 28,971; investment gains
# are removed from both bases. Margin is the residual, so the three parts add.
$sbcRatio = (D '270')/(D '28971')
$gaps = [ordered]@{}
foreach ($key in @('P1','P2')) {
    $period = if ($key -eq 'P1') { 0 } else { 1 }
    $tax = if ($key -eq 'P1') { D '0.143' } else { D '0.15' }
    $c = $consensusPeriods[$key]
    $m = $modelPeriods[$key]
    $o6Margin = $m.O6NI/$m.O6Revenue
    $gap = $c.NI-$m.O6NI
    $basis = $c.Revenue*$sbcRatio*([decimal]1-$tax)
    $scale = ($c.Revenue-$m.O6Revenue)*$o6Margin
    $margin = $gap-$basis-$scale
    $gaps[$key]=[pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;O6NetMargin=$o6Margin}
}

function Get-ValuesAtRate([decimal]$NewRate) {
    $values=[ordered]@{}; $weighted=[decimal]0
    foreach($id in $cfg.Keys) {
        $m=$corrected[$id]; $pv=[decimal]0; $df=[decimal]1
        foreach($row in $m.Rows) { $df *= ([decimal]1+$NewRate); $pv += $row.OCF/$df }
        if($cfg[$id].Terminal) { $pv += ($m.TerminalOCF/($NewRate-$g))/$df }
        $pv += $excessAssets
        if($pv -lt 0){$pv=[decimal]0}
        $values[$id]=$pv/$shares
        $weighted += $cfg[$id].Probability*$values[$id]
    }
    return [pscustomobject]@{Values=$values;Weighted=$weighted}
}

function Get-WeightedValueAtTerminalGrowth([decimal]$NewGrowth) {
    # Growth changes while the Refute model's terminal return on new capital stays
    # at r. P10 and P11 reinvestment are therefore recomputed; P1-P9 stay fixed.
    $weighted=[decimal]0
    foreach($id in $cfg.Keys) {
        $m=$corrected[$id]; $pv=[decimal]0; $df=[decimal]1
        foreach($i in 0..8){$df *= ([decimal]1+$r); $pv += $m.Rows[$i].OCF/$df}
        $df *= ([decimal]1+$r)
        if($cfg[$id].Terminal) {
            $c=$cfg[$id]; $gross=Corrected-Gross $id $c.Gross; $p10=$m.Rows[9]
            $required10=if($p10.NI -gt 0){$p10.NI*$NewGrowth/$r}else{[decimal]0}
            $other10=$required10-($p10.Capex-$p10.DA+$p10.WC); if($other10 -lt 0){$other10=[decimal]0}
            $ocf10=$p10.NI+$p10.DA-$p10.Capex-$p10.WC-$other10
            $pv += $ocf10/$df

            $rev11=$p10.Revenue*([decimal]1+$NewGrowth)
            $ebit11=$rev11*($gross[9]-$c.Opex[9])
            $tax11=if($ebit11 -gt 0){$ebit11*$c.Tax[9]}else{[decimal]0}
            $ni11=$ebit11-$tax11; $da11=$rev11*$c.DA[9]; $capex11=$rev11*$c.Capex[9]
            $nwc11=$rev11*$c.Nwc[9]; $wc11=$nwc11-$p10.NWC
            $required11=if($ni11 -gt 0){$ni11*$NewGrowth/$r}else{[decimal]0}
            $other11=$required11-($capex11-$da11+$wc11); if($other11 -lt 0){$other11=[decimal]0}
            $ocf11=$ni11+$da11-$capex11-$wc11-$other11
            $pv += ($ocf11/($r-$NewGrowth))/$df
        } else {
            $pv += $m.Rows[9].OCF/$df
        }
        $pv += $excessAssets; if($pv -lt 0){$pv=[decimal]0}
        $weighted += $cfg[$id].Probability*($pv/$shares)
    }
    return $weighted
}

$central=$weightedCorrected
$fundRate=Get-ValuesAtRate (D '0.085')
$jlRate=Get-ValuesAtRate (D '0.163')
$fundRateValue=$fundRate.Weighted
$jlRateValue=$jlRate.Weighted
$fundGrowthValue=Get-WeightedValueAtTerminalGrowth (D '0.025')
$fundSharesValue=$central*$shares/(D '155')

Write-Output "DECIMAL_TEST|1+2=$known"
Write-Output ("CONSENSUS_INPUT|Q2FY27NI={0}|Q3Q4Revenue={1}|Q3Q4NI={2}" -f (N $consensus.Q2FY27NetIncome 3),(N $q3q4Revenue 3),(N $q3q4NetIncome 3))
Write-Output 'CONSENSUS|Period|Series|Revenue|NetIncome|EPS'
foreach($key in @('P1','P2')) {
    $c=$consensusPeriods[$key];$m=$modelPeriods[$key]
    Write-Output ("CONSENSUS|{0}|Street rebased|{1}|{2}|{3}" -f $key,(N $c.Revenue 1),(N $c.NI 1),(N ($c.NI/$shares) 2))
    Write-Output ("CONSENSUS|{0}|Probability-weighted model|{1}|{2}|{3}" -f $key,(N $m.WeightedRevenue 1),(N $m.WeightedNI 1),(N ($m.WeightedNI/$shares) 2))
    Write-Output ("CONSENSUS|{0}|O6 Contracted Incumbent|{1}|{2}|{3}" -f $key,(N $m.O6Revenue 1),(N $m.O6NI 1),(N ($m.O6NI/$shares) 2))
}
Write-Output 'GAPS|Period|NetIncomeGap|BasisSBC|Scale|MarginResidual|O6NetMargin'
foreach($key in @('P1','P2')){$x=$gaps[$key];Write-Output ("GAPS|{0}|{1}|{2}|{3}|{4}|{5}" -f $key,(N $x.Gap 1),(N $x.Basis 1),(N $x.Scale 1),(N $x.Margin 1),(N $x.O6NetMargin 6))}
Write-Output 'BRIDGE|Method|Convention|Central|ChangedValue|PerShareEffect'
Write-Output ("BRIDGE|Fundamentalytics|Discount 9.39% to 8.50%|{0}|{1}|{2}" -f (N $central 2),(N $fundRateValue 2),(N ($fundRateValue-$central) 2))
Write-Output ("BRIDGE|Fundamentalytics|Terminal growth 3.00% to 2.50%|{0}|{1}|{2}" -f (N $central 2),(N $fundGrowthValue 2),(N ($fundGrowthValue-$central) 2))
Write-Output ("BRIDGE|Fundamentalytics|Shares 150.289365m to 155m|{0}|{1}|{2}" -f (N $central 2),(N $fundSharesValue 2),(N ($fundSharesValue-$central) 2))
Write-Output ("BRIDGE|JLPascual|Discount 9.39% to 16.30%|{0}|{1}|{2}" -f (N $central 2),(N $jlRateValue 2),(N ($jlRateValue-$central) 2))
Write-Output 'RATE_EFFECT|ID|Fundamentalytics8.50%|JLPascual16.30%'
foreach($id in $cfg.Keys){Write-Output ("RATE_EFFECT|{0}|{1}|{2}" -f $id,(N ($fundRate.Values[$id]-$corrected[$id].PerShare) 2),(N ($jlRate.Values[$id]-$corrected[$id].PerShare) 2))}
Write-Output ("RATE_EFFECT|Weighted|{0}|{1}" -f (N ($fundRateValue-$central) 2),(N ($jlRateValue-$central) 2))
