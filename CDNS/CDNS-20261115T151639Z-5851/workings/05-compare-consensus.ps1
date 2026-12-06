Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Compare-stage calculations for CDNS. Monetary figures are USD millions,
# except EPS and per-share values. Percentages are decimal values.
# The corrected Refute-stage DCF is dot-sourced as the model input; its
# verbose output is captured and discarded while its variables remain here.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

# Decimal arithmetic check required by the analytical policy.
[decimal]$DecimalTest = ([decimal]1 + [decimal]2) / [decimal]3

# QDD Research data-aggregator consensus, report dated 2026-11-13.
# Its historical FY2025 EPS of 7.14 identifies the EPS series as normalized /
# non-GAAP; QDD does not disclose a GAAP net-income consensus.
$Consensus = @(
    [pscustomobject]@{FY=2026; Revenue=[decimal]'6407'; AdjustedEPS=[decimal]'8.42'},
    [pscustomobject]@{FY=2027; Revenue=[decimal]'7337'; AdjustedEPS=[decimal]'9.90'},
    [pscustomobject]@{FY=2028; Revenue=[decimal]'8376'; AdjustedEPS=[decimal]'11.67'}
)

# Filing and management-guide inputs used to align the annual consensus with
# the model's November-to-November periods and GAAP earnings basis.
[decimal]$NineMonth2026Revenue = [decimal]'4691.982'
[decimal]$NineMonth2026AdjustedEPS = [decimal]'6.18'
[decimal]$FY2026GuideRevenueMidpoint = [decimal]'6402'
[decimal]$FY2026GaapEPSMidpoint = [decimal]'4.87'
[decimal]$FY2026NonGaapEPSMidpoint = [decimal]'8.40'
[decimal]$Q42026GaapEPSMidpoint = [decimal]'1.26'
[decimal]$Q42026NonGaapEPSMidpoint = [decimal]'2.22'

[decimal]$FY2026BasisEPS = $FY2026NonGaapEPSMidpoint - $FY2026GaapEPSMidpoint
[decimal]$Q42026BasisEPS = $Q42026NonGaapEPSMidpoint - $Q42026GaapEPSMidpoint
[decimal]$FY2027BasisEPS = $FY2026BasisEPS * $Consensus[1].Revenue / $FY2026GuideRevenueMidpoint
[decimal]$FY2028BasisEPS = $FY2026BasisEPS * $Consensus[2].Revenue / $FY2026GuideRevenueMidpoint

# Re-base the fiscal-year consensus onto the exact timing convention used in
# the model: one-half of Q4 2026 plus the seasonality-weighted portion of 2027
# for P1; the complementary 2027 portion plus the same fraction of 2028 for P2.
$ConsensusPeriods = @()
[decimal]$P1Revenue = (($Consensus[0].Revenue-$NineMonth2026Revenue)*$Q4Stub) + ($Consensus[1].Revenue*$CY27Future)
[decimal]$P1AdjustedEPS = (($Consensus[0].AdjustedEPS-$NineMonth2026AdjustedEPS)*$Q4Stub) + ($Consensus[1].AdjustedEPS*$CY27Future)
[decimal]$P1Basis = (($Q42026BasisEPS*$Q4Stub) + ($FY2027BasisEPS*$CY27Future))*$Shares
$ConsensusPeriods += [pscustomobject]@{P=1;End='2027-11-15';Revenue=$P1Revenue;AdjustedEPS=$P1AdjustedEPS;AdjustedNI=$P1AdjustedEPS*$Shares;Basis=$P1Basis}

[decimal]$P2Revenue = ($Consensus[1].Revenue*([decimal]1-$CY27Future)) + ($Consensus[2].Revenue*$CY27Future)
[decimal]$P2AdjustedEPS = ($Consensus[1].AdjustedEPS*([decimal]1-$CY27Future)) + ($Consensus[2].AdjustedEPS*$CY27Future)
[decimal]$P2Basis = (($FY2027BasisEPS*([decimal]1-$CY27Future)) + ($FY2028BasisEPS*$CY27Future))*$Shares
$ConsensusPeriods += [pscustomobject]@{P=2;End='2028-11-15';Revenue=$P2Revenue;AdjustedEPS=$P2AdjustedEPS;AdjustedNI=$P2AdjustedEPS*$Shares;Basis=$P2Basis}
foreach($p in $ConsensusPeriods){
    $p | Add-Member GaapRebasedNI ($p.AdjustedNI-$p.Basis)
    $p | Add-Member GaapRebasedEPS (($p.AdjustedNI-$p.Basis)/$Shares)
}

# Probability-weighted model and highest-probability (O2) comparators.
$ModelPeriods = foreach($period in 1..2){
    [decimal]$weightedRevenue=0; [decimal]$weightedNI=0
    foreach($i in 0..($Outcomes.Count-1)){
        $weightedRevenue += $Outcomes[$i].P*$Corrected[$i].Rows[$period-1].Revenue
        $weightedNI += $Outcomes[$i].P*$Corrected[$i].Rows[$period-1].NI
    }
    $o2 = @($Corrected | Where-Object {$_.ID -eq 'O2'})[0]
    [pscustomobject]@{P=$period;End=$o2.Rows[$period-1].End;WeightedRevenue=$weightedRevenue;WeightedNI=$weightedNI;WeightedEPS=$weightedNI/$Shares;O2Revenue=$o2.Rows[$period-1].Revenue;O2NI=$o2.Rows[$period-1].NI;O2EPS=$o2.Rows[$period-1].NI/$Shares;O2NetMargin=$o2.Rows[$period-1].NI/$o2.Rows[$period-1].Revenue}
}

# Split adjusted-consensus minus O2 GAAP net income into basis, scale and
# margin. The basis is an estimate: Cadence's 2026 guided GAAP/non-GAAP EPS
# difference is carried at a constant percentage of revenue into FY2027-28.
$GapRows = foreach($period in 1..2){
    $c=$ConsensusPeriods[$period-1]; $m=$ModelPeriods[$period-1]
    [decimal]$gap=$c.AdjustedNI-$m.O2NI
    [decimal]$scale=($c.Revenue-$m.O2Revenue)*$m.O2NetMargin
    [decimal]$margin=$gap-$c.Basis-$scale
    [decimal]$check=$gap-$c.Basis-$scale-$margin
    if([math]::Abs([double]$check)-gt 0.0000001){throw "Gap split failed P${period}: $check"}
    [pscustomobject]@{P=$period;End=$c.End;Gap=$gap;Basis=$c.Basis;Scale=$scale;Margin=$margin;GaapRebasedGap=$c.GaapRebasedNI-$m.O2NI;Check=$check}
}

# Outside valuation conventions from Fundamentalytics, 2026-11-06.
[decimal]$OutsideFirmRate = [decimal]'0.085'
[decimal]$OutsideTerminalGrowth = [decimal]'0.025'

function ValueFiveYearHorizon($m,$o) {
    [decimal]$df=1; [decimal]$explicit=0
    foreach($row in @($m.Rows | Select-Object -First 5)){$df*=([decimal]1+$script:R);$explicit+=$row.Owner/$df}
    $p5=$m.Rows[4]
    [decimal]$termRevenue=$p5.Revenue*([decimal]1+$script:G)
    [decimal]$termOp=$termRevenue*$p5.Margin
    [decimal]$termNI=($termOp-($p5.Debt*[decimal]'.059'))*([decimal]1-[decimal]'.25')
    [decimal]$termNopat=$termOp*([decimal]1-[decimal]'.25')
    [decimal]$termNetInvestment=($script:G/$o.Ronic)*$termNopat
    [decimal]$termOwner=$termNI-(([decimal]1-$script:L)*$termNetInvestment)
    [decimal]$pvTerminal=($termOwner/($script:R-$script:G))/$df
    return ($explicit+$pvTerminal+$script:ExcessAssets)/$script:Shares
}

function ValueTerminalGrowth($m,$o,[decimal]$growth) {
    [decimal]$df=1; [decimal]$explicit=0
    foreach($row in $m.Rows){$df*=([decimal]1+$script:R);$explicit+=$row.Owner/$df}
    $p10=$m.Rows[9]
    [decimal]$termRevenue=$p10.Revenue*([decimal]1+$growth)
    [decimal]$termOp=$termRevenue*$p10.Margin
    [decimal]$termNI=($termOp-($p10.Debt*[decimal]'.059'))*([decimal]1-[decimal]'.25')
    [decimal]$termNopat=$termOp*([decimal]1-[decimal]'.25')
    [decimal]$termNetInvestment=($growth/$o.Ronic)*$termNopat
    [decimal]$termOwner=$termNI-(([decimal]1-$script:L)*$termNetInvestment)
    [decimal]$pvTerminal=($termOwner/($script:R-$growth))/$df
    return ($explicit+$pvTerminal+$script:ExcessAssets)/$script:Shares
}

$BridgeRows=@()
[decimal]$BlogTerminalGrowth = [decimal]'0.03'
[decimal]$WeightedCentral=0; [decimal]$WeightedOutsideRate=0; [decimal]$WeightedFiveYear=0; [decimal]$WeightedOutsideG=0; [decimal]$WeightedBlogG=0
foreach($i in 0..($Outcomes.Count-1)){
    $o=$Outcomes[$i]; $m=$Corrected[$i]
    [decimal]$rateValue=ValueAt $m $OutsideFirmRate
    [decimal]$fiveYearValue=ValueFiveYearHorizon $m $o
    [decimal]$outsideGValue=ValueTerminalGrowth $m $o $OutsideTerminalGrowth
    [decimal]$blogGValue=ValueTerminalGrowth $m $o $BlogTerminalGrowth
    $WeightedCentral += $o.P*$m.PerShare
    $WeightedOutsideRate += $o.P*$rateValue
    $WeightedFiveYear += $o.P*$fiveYearValue
    $WeightedOutsideG += $o.P*$outsideGValue
    $WeightedBlogG += $o.P*$blogGValue
    $BridgeRows += [pscustomobject]@{ID=$o.ID;Central=$m.PerShare;Rate85=$rateValue;RateEffect=$rateValue-$m.PerShare;Horizon5=$fiveYearValue;HorizonEffect=$fiveYearValue-$m.PerShare;G25=$outsideGValue;G25Effect=$outsideGValue-$m.PerShare;G30=$blogGValue;G30Effect=$blogGValue-$m.PerShare}
}
if([math]::Abs([double]($WeightedCentral-[decimal]'106.427455035'))-gt 0.000001){throw "Central weighted value changed: $WeightedCentral"}

"DECIMAL TEST: (1+2)/3 = {0:N12}" -f $DecimalTest
"TIMING: Q4 stub={0:P8}; seasonality-weighted next-year share={1:P8}" -f $Q4Stub,$CY27Future
"CONSENSUS FISCAL-YEAR INPUTS (USDm except EPS)"
$Consensus | Format-Table -AutoSize | Out-String -Width 120
"CONSENSUS PERIOD REBASE"
$ConsensusPeriods | Select-Object P,End,Revenue,AdjustedNI,AdjustedEPS,Basis,GaapRebasedNI,GaapRebasedEPS | Format-Table -AutoSize | Out-String -Width 200
"MODEL COMPARATORS"
$ModelPeriods | Format-Table -AutoSize | Out-String -Width 220
"NET-INCOME GAP SPLIT"
$GapRows | Format-Table -AutoSize | Out-String -Width 180
"OUTSIDE-METHOD ONE-CONVENTION BRIDGE BY OUTCOME"
$BridgeRows | Format-Table -AutoSize | Out-String -Width 220
"WEIGHTED BRIDGE: central={0:N9}; rate 8.5%={1:N9} (effect {2:N9}); five-year horizon={3:N9} (effect {4:N9}); terminal g 2.5%={5:N9} (effect {6:N9}); terminal g 3.0%={7:N9} (effect {8:N9})" -f $WeightedCentral,$WeightedOutsideRate,($WeightedOutsideRate-$WeightedCentral),$WeightedFiveYear,($WeightedFiveYear-$WeightedCentral),$WeightedOutsideG,($WeightedOutsideG-$WeightedCentral),$WeightedBlogG,($WeightedBlogG-$WeightedCentral)
