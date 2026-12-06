$ErrorActionPreference = 'Stop'

# CRWV compare-stage calculations. Currency is USD billions except per-share
# values. Inputs are stated here or loaded from the independently recomputed
# corrected schedules in 04-refute-recompute.ps1. Arithmetic is decimal and
# discount factors are built by repeated multiplication.

function D([string]$x) { [decimal]$x }
function F([decimal]$x,[int]$n=4) { $x.ToString("N$n",[Globalization.CultureInfo]::InvariantCulture) }

# Known arithmetic check required by the common policy.
$Known = (D '100') / (D '4')
if ($Known -ne (D '25')) { throw 'Decimal arithmetic check failed' }

# Load the corrected cases, annual owner-cash schedules, terminal cash flows,
# probabilities, and valuation constants. Suppress that script's report output.
$null = . .\04-refute-recompute.ps1
$Final = $Sets | Where-Object Name -eq 'FINAL_WITH_LOSS_TAX'

# Period 1 and 2 corrected model figures from the refute-stage schedules.
$ModelWeighted = @()
foreach ($i in 0..1) {
    $rev = D '0'; $ni = D '0'
    foreach ($x in $Final.Results) {
        $rev += $x.Probability * $x.Rows[$i].Revenue
        $ni += $x.Probability * $x.Rows[$i].NI
    }
    $ModelWeighted += [pscustomobject]@{ P=$i+1; Revenue=$rev; NI=$ni; EPS=$ni/$Shares }
}
$O2 = $Final.Results | Where-Object Id -eq 'O2'

# Consensus inputs, snapshot 2026-11-09. Tenet/Intrinio/FMP consensus:
# Q4 2026 revenue $4.7bn and EPS -$0.71; FY2027 revenue $26.5bn and
# EPS -$2.19; FY2028 revenue $42.9bn and EPS $0.69. Tenet names Intrinio and
# FMP as providers; FMP says its analyst-estimates endpoint is non-GAAP, so the
# aggregate cannot be treated as a verified GAAP series. Rebase to the run's dates by a
# transparent time allocation and to the run's constant diluted share count.
$ConsensusInputs = [ordered]@{
    Q4_2026_Revenue = D '4.7'; Q4_2026_EPS = D '-.71'
    FY2027_Revenue = D '26.5'; FY2027_EPS = D '-2.19'
    FY2028_Revenue = D '42.9'; FY2028_EPS = D '.69'
}
$P1Q4_2026 = (D '52')/(D '92')
$P1FY2027 = (D '313')/(D '365')
$P2FY2027 = (D '52')/(D '365')
$P2FY2028 = (D '314')/(D '366')

$Consensus = @(
    [pscustomobject]@{
        P=1
        Revenue=$ConsensusInputs.Q4_2026_Revenue*$P1Q4_2026 + $ConsensusInputs.FY2027_Revenue*$P1FY2027
        EPS=$ConsensusInputs.Q4_2026_EPS*$P1Q4_2026 + $ConsensusInputs.FY2027_EPS*$P1FY2027
    },
    [pscustomobject]@{
        P=2
        Revenue=$ConsensusInputs.FY2027_Revenue*$P2FY2027 + $ConsensusInputs.FY2028_Revenue*$P2FY2028
        EPS=$ConsensusInputs.FY2027_EPS*$P2FY2027 + $ConsensusInputs.FY2028_EPS*$P2FY2028
    }
)
foreach ($z in $Consensus) { $z | Add-Member -NotePropertyName NI -NotePropertyValue ($z.EPS*$Shares) }

# Gap is accounting-basis-unknown consensus net income less O2 GAAP net income.
# At least one named source feed is non-GAAP. Scale uses the
# O2 GAAP net margin as requested. Because no forward GAAP/non-GAAP
# reconciliation exists, basis and margin cannot be separated; their joint
# residual is printed and exactly reconciles the gap with scale.
$Gaps = @()
foreach ($i in 0..1) {
    $c = $Consensus[$i]; $m = $O2.Rows[$i]
    $gap = $c.NI - $m.NI
    $scale = ($c.Revenue-$m.Revenue)*($m.NI/$m.Revenue)
    $joint = $gap-$scale
    $Gaps += [pscustomobject]@{P=$i+1;Gap=$gap;Scale=$scale;BasisPlusMargin=$joint;Check=$scale+$joint-$gap}
}

# Revalue the corrected owner-cash schedules at a different rate. This changes
# one convention only; it does not import an outside operating forecast.
function Value-AtRate([decimal]$Rate,[decimal]$ShareCount=$Shares) {
    $weighted=D '0'; $rows=@()
    foreach ($x in $Final.Results) {
        $factor=D '1'; $pv=D '0'
        foreach ($z in $x.Rows) { $factor *= ((D '1')+$Rate); $pv += $z.OwnerCash/$factor }
        $case = $Cases | Where-Object Id -eq $x.Id
        $pvtv=D '0'
        if ($x.Terminal) { $pvtv=($x.Terminal.OwnerCash/($Rate-$case.G))/$factor }
        $equity=$pv+$pvtv+$ExcessAssets
        $value=if($equity -lt 0){D '0'}else{$equity/$ShareCount}
        $weighted += $x.Probability*$value
        $rows += [pscustomobject]@{Id=$x.Id;Value=$value}
    }
    [pscustomobject]@{Weighted=$weighted;Rows=$rows}
}

# Apply a common terminal growth convention while holding the explicit years,
# terminal margins, terminal interest/tax assumptions and financing share.
function Value-AtTerminalGrowth([decimal]$Growth) {
    $weighted=D '0'
    foreach ($x in $Final.Results) {
        $case=$Cases | Where-Object Id -eq $x.Id
        $factor=D '1';$pv=D '0'
        foreach($z in $x.Rows){$factor*=((D '1')+$R);$pv+=$z.OwnerCash/$factor}
        $pvtv=D '0'
        if($case.RestructurePeriod -eq 0){
            $last=$x.Rows[9];$tr=$last.Revenue*((D '1')+$Growth)
            $tebit=$tr*$case.TerminalMargin;$ti=$last.Debt*$case.TerminalInterest;$tpt=$tebit-$ti
            $ttax=if($tpt -gt 0){$tpt*$case.TerminalTax}else{(-$tpt)*((D '.146')/(D '1.220'))}
            $tni=$tpt-$ttax;$tinv=$Growth*$last.IC;$tnb=$CorrectL*$tinv
            if(($last.Debt+$tnb)-lt 0){$tnb=-$last.Debt}
            $toc=$tni-$tinv+$tnb
            $pvtv=($toc/($R-$Growth))/$factor
        }
        $equity=$pv+$pvtv+$ExcessAssets;$value=if($equity-lt 0){D '0'}else{$equity/$Shares}
        $weighted+=$x.Probability*$value
    }
    $weighted
}

# Seven-year explicit horizon diagnostic: capitalize at each case's own terminal
# assumptions after P7. This deliberately changes timing only and is not an
# endorsement of the outside operating forecast.
function Value-AtHorizon([int]$Years) {
    if($Years -lt 1 -or $Years -gt 10){throw 'Horizon must be 1..10'}
    $weighted=D '0'
    foreach($x in $Final.Results){
        $case=$Cases|Where-Object Id -eq $x.Id;$factor=D '1';$pv=D '0'
        foreach($z in $x.Rows[0..($Years-1)]){$factor*=((D '1')+$R);$pv+=$z.OwnerCash/$factor}
        $pvtv=D '0'
        if($case.RestructurePeriod -eq 0){
            $last=$x.Rows[$Years-1];$tr=$last.Revenue*((D '1')+$case.G)
            $tebit=$tr*$case.TerminalMargin;$ti=$last.Debt*$case.TerminalInterest;$tpt=$tebit-$ti
            $ttax=if($tpt-gt 0){$tpt*$case.TerminalTax}else{(-$tpt)*((D '.146')/(D '1.220'))}
            $tni=$tpt-$ttax;$tinv=$case.G*$last.IC;$tnb=$CorrectL*$tinv
            if(($last.Debt+$tnb)-lt 0){$tnb=-$last.Debt}
            $toc=$tni-$tinv+$tnb;$pvtv=($toc/($R-$case.G))/$factor
        }
        $equity=$pv+$pvtv+$ExcessAssets;$value=if($equity-lt 0){D '0'}else{$equity/$Shares}
        $weighted+=$x.Probability*$value
    }
    $weighted
}

# JT Capital's disclosed terminal convention sets capex equal to D&A. Retain
# the model's terminal revenue, margin, working-capital and other-reinvestment
# ratios; this is a convention diagnostic, not an applied assumption.
function Value-AtMaintenanceCapex {
    $weighted=D '0'
    foreach($x in $Final.Results){
        $case=$Cases|Where-Object Id -eq $x.Id;$factor=D '1';$pv=D '0'
        foreach($z in $x.Rows){$factor*=((D '1')+$R);$pv+=$z.OwnerCash/$factor}
        $pvtv=D '0'
        if($case.RestructurePeriod -eq 0){
            $last=$x.Rows[9];$tr=$last.Revenue*((D '1')+$case.G)
            $tebit=$tr*$case.TerminalMargin;$ti=$last.Debt*$case.TerminalInterest;$tpt=$tebit-$ti
            $ttax=if($tpt-gt 0){$tpt*$case.TerminalTax}else{(-$tpt)*((D '.146')/(D '1.220'))}
            $tni=$tpt-$ttax
            $tda=$tr*($last.DA/$last.Revenue);$tcapex=$tda
            $twc=($tr-$last.Revenue)*($last.WC/$last.Revenue)
            $tother=$tr*($last.Other/$last.Revenue)
            $tinv=$tcapex-$tda+$twc+$tother;$tnb=$CorrectL*$tinv
            if(($last.Debt+$tnb)-lt 0){$tnb=-$last.Debt}
            $toc=$tni-$tinv+$tnb;$pvtv=($toc/($R-$case.G))/$factor
        }
        $equity=$pv+$pvtv+$ExcessAssets;$value=if($equity-lt 0){D '0'}else{$equity/$Shares}
        $weighted+=$x.Probability*$value
    }
    $weighted
}

$Rate090 = Value-AtRate (D '.09')
$Rate0965 = Value-AtRate (D '.0965')
$Rate110 = Value-AtRate (D '.11')
$Rate1156 = Value-AtRate (D '.1156')
$Rate1175 = Value-AtRate (D '.1175')
$Rate120 = Value-AtRate (D '.12')
$Rate121 = Value-AtRate (D '.121')
$Rate125 = Value-AtRate (D '.125')
$Shares600 = Value-AtRate $R (D '.600')
$OutsideShares = Value-AtRate $R (D '.560')
$Growth3 = Value-AtTerminalGrowth (D '.03')
$Growth4 = Value-AtTerminalGrowth (D '.04')
$Horizon5 = Value-AtHorizon 5
$Horizon7 = Value-AtHorizon 7
$MaintenanceCapex = Value-AtMaintenanceCapex

Write-Output "KNOWN 100/4=$(F $Known 2)"
Write-Output "BASE weighted_value=$(F $Final.Weighted 6) r=$(F $R 4) shares_bn=$(F $Shares 9)"
foreach($z in $ModelWeighted){Write-Output "MODEL_WEIGHTED P$($z.P) revenue=$(F $z.Revenue 6) ni=$(F $z.NI 6) eps=$(F $z.EPS 6)"}
foreach($i in 0..1){$z=$O2.Rows[$i];Write-Output "MODEL_O2 P$($i+1) revenue=$(F $z.Revenue 6) ni=$(F $z.NI 6) eps=$(F ($z.NI/$Shares) 6)"}
Write-Output "CONSENSUS_WEIGHTS p1_q4_2026=$(F $P1Q4_2026 9) p1_fy2027=$(F $P1FY2027 9) p2_fy2027=$(F $P2FY2027 9) p2_fy2028=$(F $P2FY2028 9)"
foreach($z in $Consensus){Write-Output "CONSENSUS P$($z.P) revenue=$(F $z.Revenue 6) ni=$(F $z.NI 6) eps=$(F $z.EPS 6)"}
foreach($z in $Gaps){Write-Output "GAP P$($z.P) total=$(F $z.Gap 6) scale=$(F $z.Scale 6) basis_plus_margin=$(F $z.BasisPlusMargin 6) check=$(F $z.Check 12)"}
Write-Output "BRIDGE rate_12 weighted=$(F $Rate120.Weighted 6) effect=$(F ($Rate120.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_12_1 weighted=$(F $Rate121.Weighted 6) effect=$(F ($Rate121.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_9 weighted=$(F $Rate090.Weighted 6) effect=$(F ($Rate090.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_9_65 weighted=$(F $Rate0965.Weighted 6) effect=$(F ($Rate0965.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_11 weighted=$(F $Rate110.Weighted 6) effect=$(F ($Rate110.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_11_56 weighted=$(F $Rate1156.Weighted 6) effect=$(F ($Rate1156.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_11_75 weighted=$(F $Rate1175.Weighted 6) effect=$(F ($Rate1175.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE rate_12_5 weighted=$(F $Rate125.Weighted 6) effect=$(F ($Rate125.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE terminal_g_3 weighted=$(F $Growth3 6) effect=$(F ($Growth3-$Final.Weighted) 6)"
Write-Output "BRIDGE terminal_g_4 weighted=$(F $Growth4 6) effect=$(F ($Growth4-$Final.Weighted) 6)"
Write-Output "BRIDGE horizon_5 weighted=$(F $Horizon5 6) effect=$(F ($Horizon5-$Final.Weighted) 6)"
Write-Output "BRIDGE horizon_7 weighted=$(F $Horizon7 6) effect=$(F ($Horizon7-$Final.Weighted) 6)"
Write-Output "BRIDGE shares_600m weighted=$(F $Shares600.Weighted 6) effect=$(F ($Shares600.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE shares_560m weighted=$(F $OutsideShares.Weighted 6) effect=$(F ($OutsideShares.Weighted-$Final.Weighted) 6)"
Write-Output "BRIDGE terminal_capex_equals_da weighted=$(F $MaintenanceCapex 6) effect=$(F ($MaintenanceCapex-$Final.Weighted) 6)"
foreach($id in @('O1','O2','O3','O4','O5')){
    $base=($Final.Results|Where-Object Id -eq $id).Value
    $r121=($Rate121.Rows|Where-Object Id -eq $id).Value
    $s560=($OutsideShares.Rows|Where-Object Id -eq $id).Value
    Write-Output "LEDGER_EFFECT $id rate_12_1=$(F ($r121-$base) 6) shares_560m=$(F ($s560-$base) 6)"
}

# Identity checks.
$prob=D '0';foreach($x in $Final.Results){$prob+=$x.Probability}
Write-Output "CHECK probability=$(F $prob 12)"
