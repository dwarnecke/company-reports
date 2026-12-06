$ErrorActionPreference = 'Stop'

# DKNG compare-stage calculations. USD millions except per-share data.
# Import the independently corrected outcome schedules and values from Refute.
. .\04-refute-recompute.ps1 | Out-Null

[decimal]$C_Shares = 545.37809
[decimal]$C_Actual9MRevenue = 4418.374
[decimal]$C_Actual9MNI = -515.260

# Simply Wall St's 2026-11-10 S&P Global consensus table: Revenue and "Earnings."
# The provider identifies the underlying data as normalized and does not publish
# analyst-level estimates; the table nevertheless supplies GAAP-style net earnings,
# rather than the normalized-basic-EPS series shown by QDD.
$C_Consensus = @{
    FY2026 = [pscustomobject]@{ Revenue=[decimal]6484; NI=[decimal]-444 }
    FY2027 = [pscustomobject]@{ Revenue=[decimal]7548; NI=[decimal]240 }
    FY2028 = [pscustomobject]@{ Revenue=[decimal]8478; NI=[decimal]607 }
}

# Alternative current aggregation from QDD, used only to measure feed dispersion.
$C_QDD = @{
    FY2026 = [pscustomobject]@{ Revenue=[decimal]6674; NormalizedBasicEPS=[decimal]-0.05 }
    FY2027 = [pscustomobject]@{ Revenue=[decimal]7596; NormalizedBasicEPS=[decimal]0.88 }
    FY2028 = [pscustomobject]@{ Revenue=[decimal]8528; NormalizedBasicEPS=[decimal]1.57 }
}

function C-RebaseP1([decimal]$FY2026,[decimal]$Actual9M,[decimal]$FY2027) {
    # 51 of 92 Q4 days after 2026-11-10 plus 314 of 365 days in 2027.
    return (($FY2026-$Actual9M)*([decimal]51/[decimal]92)) +
           ($FY2027*([decimal]314/[decimal]365))
}

function C-RebaseP2([decimal]$FY2027,[decimal]$FY2028) {
    # 51 days of 2027 plus 315 of 366 days through 2028-11-10.
    return ($FY2027*([decimal]51/[decimal]365)) +
           ($FY2028*([decimal]315/[decimal]366))
}

$C_ConsP1 = [pscustomobject]@{
    Period='P1 ending 2027-11-10'
    Revenue=(C-RebaseP1 $C_Consensus.FY2026.Revenue $C_Actual9MRevenue $C_Consensus.FY2027.Revenue)
    NI=(C-RebaseP1 $C_Consensus.FY2026.NI $C_Actual9MNI $C_Consensus.FY2027.NI)
}
$C_ConsP1 | Add-Member -NotePropertyName EPS -NotePropertyValue ($C_ConsP1.NI/$C_Shares)

$C_ConsP2 = [pscustomobject]@{
    Period='P2 ending 2028-11-10'
    Revenue=(C-RebaseP2 $C_Consensus.FY2027.Revenue $C_Consensus.FY2028.Revenue)
    NI=(C-RebaseP2 $C_Consensus.FY2027.NI $C_Consensus.FY2028.NI)
}
$C_ConsP2 | Add-Member -NotePropertyName EPS -NotePropertyValue ($C_ConsP2.NI/$C_Shares)

$C_QDDP1Revenue = C-RebaseP1 $C_QDD.FY2026.Revenue $C_Actual9MRevenue $C_QDD.FY2027.Revenue
$C_QDDP2Revenue = C-RebaseP2 $C_QDD.FY2027.Revenue $C_QDD.FY2028.Revenue

# Corrected representative-path model series. O5 contributes only through its event.
$C_ModelRows = @()
foreach($C_A in $audit) {
    foreach($C_P in 1..2) {
        $C_R = $C_A.Corrected.Rows[$C_P-1]
        $C_ModelRows += [pscustomobject]@{Id=$C_A.Id; Probability=$C_A.Probability; P=$C_P; Revenue=$C_R.Revenue; NI=$C_R.NI; AdjEBITDA=$C_R.AdjEBITDA}
    }
}
$C_ModelRows += [pscustomobject]@{Id='O5';Probability=[decimal]0.03;P=1;Revenue=$o5Revenue1;NI=$o5NI1;AdjEBITDA=$o5Adj1}
$C_ModelRows += [pscustomobject]@{Id='O5';Probability=[decimal]0.03;P=2;Revenue=($o5Revenue1*$correctStub);NI=($o5NI1*$correctStub);AdjEBITDA=($o5Adj1*$correctStub)}

function C-ModelSeries([int]$P,[string]$Id='Weighted') {
    $C_Set = $C_ModelRows | Where-Object {$_.P -eq $P}
    if($Id -eq 'Weighted') {
        [decimal]$C_Rev=0;[decimal]$C_NI=0
        foreach($C_X in $C_Set){$C_Rev += $C_X.Probability*$C_X.Revenue;$C_NI += $C_X.Probability*$C_X.NI}
    } else {
        $C_X = $C_Set | Where-Object {$_.Id -eq $Id}
        [decimal]$C_Rev=$C_X.Revenue;[decimal]$C_NI=$C_X.NI
    }
    return [pscustomobject]@{Revenue=$C_Rev;NI=$C_NI;EPS=($C_NI/$C_Shares)}
}

$C_WeightedP1=C-ModelSeries 1
$C_WeightedP2=C-ModelSeries 2
$C_O2P1=C-ModelSeries 1 'O2'
$C_O2P2=C-ModelSeries 2 'O2'

# Consensus-minus-O2 net-income gap. "B" is the unobservable basis difference.
# Scale is observable; the margin component is algebraically residual minus B.
function C-Gap($Consensus,$O2) {
    [decimal]$C_Gap=$Consensus.NI-$O2.NI
    [decimal]$C_Scale=($Consensus.Revenue-$O2.Revenue)*($O2.NI/$O2.Revenue)
    [decimal]$C_Residual=$C_Gap-$C_Scale
    return [pscustomobject]@{Gap=$C_Gap;Scale=$C_Scale;BasisPlusMargin=$C_Residual}
}
$C_GapP1=C-Gap $C_ConsP1 $C_O2P1
$C_GapP2=C-Gap $C_ConsP2 $C_O2P2

# Current sell-side issue: management's FY2027 core guide implies unusually high
# EBITDA flow-through compared with the latest completed fiscal-year comparison.
[decimal]$C_Core2026RevenueMid=6450
[decimal]$C_Core2027RevenueMid=6850
[decimal]$C_Core2026EBITDAMid=900
[decimal]$C_Core2027EBITDAMid=1200
[decimal]$C_GuideFlowThrough=($C_Core2027EBITDAMid-$C_Core2026EBITDAMid)/($C_Core2027RevenueMid-$C_Core2026RevenueMid)
[decimal]$C_Hist2024Revenue=4767.699
[decimal]$C_Hist2025Revenue=6054.525
[decimal]$C_Hist2024EBITDA=181.307
[decimal]$C_Hist2025EBITDA=619.987
[decimal]$C_HistFlowThrough=($C_Hist2025EBITDA-$C_Hist2024EBITDA)/($C_Hist2025Revenue-$C_Hist2024Revenue)

# Outside-method convention diagnostics. Only a convention is changed at a time.
[decimal]$C_SWSRate=0.0911
[decimal]$C_SWSRateWeighted=0
foreach($C_A in $audit) {
    $C_O = $outcomes | Where-Object {$_.Id -eq $C_A.Id}
    $C_SWSRateWeighted += $C_A.Probability*(R-RateValue $C_A.Corrected $C_O $C_SWSRate)
}
[decimal]$C_SWSRateEffect=$C_SWSRateWeighted-$correctWeighted
[decimal]$C_FiniteMoatEffect=$noMoatW-$correctWeighted
[decimal]$C_MorningstarFV=39.00
[decimal]$C_SWSFV=33.23
[decimal]$C_BlackBoxFV=1.44
[decimal]$C_ValueInvestingShares=496
[decimal]$C_ValueInvestingShareCountValue=$correctWeighted*($C_Shares/$C_ValueInvestingShares)
[decimal]$C_ValueInvestingShareCountEffect=$C_ValueInvestingShareCountValue-$correctWeighted

function C-HorizonValue($Corrected,$O,[int]$Horizon) {
    # Truncate the explicit forecast at H and capitalize the next year's owner cash
    # using the H-year operating ratios and the original perpetual growth rate.
    [decimal]$C_PV=0
    foreach($C_Row in ($Corrected.Rows | Where-Object {$_.P -le $Horizon})){$C_PV += $C_Row.OCF/$C_Row.DF}
    $C_Last=$Corrected.Rows[$Horizon-1]
    [int]$C_I=$Horizon-1
    [decimal]$C_Rev=$C_Last.Revenue*(1+$O.G)
    [decimal]$C_Adj=$C_Rev*$O.AdjEBITDAMargin[$C_I]
    [decimal]$C_SBC=$C_Rev*$O.SBCRatio[$C_I]
    [decimal]$C_DA=$C_Rev*$O.DARatio[$C_I]
    [decimal]$C_EBIT=$C_Adj-$C_SBC-$C_DA
    [int]$C_RateIndex=$Horizon;if($C_RateIndex-gt9){$C_RateIndex=9}
    [decimal]$C_Interest=$C_Last.Debt*$DebtRate[$C_RateIndex]
    [decimal]$C_Pretax=$C_EBIT-$C_Interest
    $C_TS=R-TaxCorrected $C_Pretax $C_Last.PreNOL $C_Last.PostNOL
    [decimal]$C_NI=$C_Pretax-$C_TS.Tax
    [decimal]$C_Capex=$C_Rev*$O.CapexRatio[$C_I]
    [decimal]$C_NWC=$C_Rev*$O.NWCRatio[$C_I]
    [decimal]$C_WC=$C_NWC-$C_Last.NWC
    [decimal]$C_Other=$C_Rev*$O.OtherReinvestRatio[$C_I]
    [decimal]$C_NetInvest=$C_Capex-$C_DA+$C_WC+$C_Other
    [decimal]$C_Borrow=$R_L*$C_NetInvest
    [decimal]$C_OCF=$C_NI+$C_DA-$C_Capex-$C_WC-$C_Other+$C_Borrow
    [decimal]$C_TV=$C_OCF/($R_Hurdle-$O.G)
    [decimal]$C_Value=($C_PV+$C_TV/(R-DF $R_Hurdle $Horizon)+$R_ExcessAssets)/$R_Shares
    if($C_Value-lt0){$C_Value=0}
    return $C_Value
}

[decimal]$C_Horizon5Weighted=0;[decimal]$C_Horizon7Weighted=0
foreach($C_A in $audit){
    $C_O=$outcomes|Where-Object{$_.Id-eq$C_A.Id}
    [decimal]$C_H5=C-HorizonValue $C_A.Corrected $C_O 5
    [decimal]$C_H7=C-HorizonValue $C_A.Corrected $C_O 7
    $C_Horizon5Weighted += $C_A.Probability*$C_H5
    $C_Horizon7Weighted += $C_A.Probability*$C_H7
    $C_A | Add-Member -NotePropertyName CompareH5 -NotePropertyValue $C_H5 -Force
    $C_A | Add-Member -NotePropertyName CompareH7 -NotePropertyValue $C_H7 -Force
}

# Probability-weighted P10 operating mix, for comparison with outside terminal margins.
[decimal]$C_P10Revenue=0;[decimal]$C_P10AdjEBITDA=0
foreach($C_A in $audit){
    $C_P10Revenue += $C_A.Probability*$C_A.Corrected.Rows[9].Revenue
    $C_P10AdjEBITDA += $C_A.Probability*$C_A.Corrected.Rows[9].AdjEBITDA
}
[decimal]$C_P10Margin=$C_P10AdjEBITDA/$C_P10Revenue

Write-Output ('KNOWN TEST 1.25 + 2.75 = {0:N2}' -f ([decimal]1.25+[decimal]2.75))
Write-Output 'CONSENSUS|PERIOD|REVENUE|NI|EPS'
foreach($C_X in @($C_ConsP1,$C_ConsP2)){Write-Output ('S&P_GLOBAL_VIA_SWS|{0}|{1:N6}|{2:N6}|{3:N9}' -f $C_X.Period,$C_X.Revenue,$C_X.NI,$C_X.EPS)}
foreach($C_P in 1..2){
    $C_W=if($C_P-eq1){$C_WeightedP1}else{$C_WeightedP2}
    $C_B=if($C_P-eq1){$C_O2P1}else{$C_O2P2}
    Write-Output ('MODEL_WEIGHTED|P{0}|{1:N6}|{2:N6}|{3:N9}' -f $C_P,$C_W.Revenue,$C_W.NI,$C_W.EPS)
    Write-Output ('MODEL_O2|P{0}|{1:N6}|{2:N6}|{3:N9}' -f $C_P,$C_B.Revenue,$C_B.NI,$C_B.EPS)
}
Write-Output ('ALT_CONSENSUS_REVENUE|QDD_P1={0:N6}|SWS_P1={1:N6}|DIFF={2:N6}|QDD_P2={3:N6}|SWS_P2={4:N6}|DIFF={5:N6}' -f $C_QDDP1Revenue,$C_ConsP1.Revenue,($C_QDDP1Revenue-$C_ConsP1.Revenue),$C_QDDP2Revenue,$C_ConsP2.Revenue,($C_QDDP2Revenue-$C_ConsP2.Revenue))
Write-Output ('GAP_P1|NI_GAP={0:N6}|SCALE={1:N6}|BASIS_PLUS_MARGIN={2:N6}' -f $C_GapP1.Gap,$C_GapP1.Scale,$C_GapP1.BasisPlusMargin)
Write-Output ('GAP_P2|NI_GAP={0:N6}|SCALE={1:N6}|BASIS_PLUS_MARGIN={2:N6}' -f $C_GapP2.Gap,$C_GapP2.Scale,$C_GapP2.BasisPlusMargin)
Write-Output ('FLOW_THROUGH|GUIDE={0:P6}|HIST_2024_2025={1:P6}' -f $C_GuideFlowThrough,$C_HistFlowThrough)
Write-Output ('BRIDGE|MODEL={0:N6}|SWS_RATE_9.11={1:N6}|EFFECT={2:N6}|FINITE_MOAT={3:N6}|EFFECT={4:N6}' -f $correctWeighted,$C_SWSRateWeighted,$C_SWSRateEffect,$noMoatW,$C_FiniteMoatEffect)
Write-Output ('BRIDGE_SHARE_COUNT|OUTSIDE_SHARES={0:N3}|VALUE={1:N6}|EFFECT={2:N6}' -f $C_ValueInvestingShares,$C_ValueInvestingShareCountValue,$C_ValueInvestingShareCountEffect)
Write-Output ('BRIDGE_HORIZON|H5_VALUE={0:N6}|H5_EFFECT={1:N6}|H7_VALUE={2:N6}|H7_EFFECT={3:N6}' -f $C_Horizon5Weighted,($C_Horizon5Weighted-$correctWeighted),$C_Horizon7Weighted,($C_Horizon7Weighted-$correctWeighted))
foreach($C_A in $audit){Write-Output ('HORIZON_EFFECT|{0}|H5={1:N6}|H5_EFFECT={2:N6}|H7={3:N6}|H7_EFFECT={4:N6}' -f $C_A.Id,$C_A.CompareH5,($C_A.CompareH5-$C_A.Corrected.Value),$C_A.CompareH7,($C_A.CompareH7-$C_A.Corrected.Value))}
foreach($C_A in $audit){
    [decimal]$C_OutsideShareValue=$C_A.Corrected.Value*($C_Shares/$C_ValueInvestingShares)
    Write-Output ('SHARE_COUNT_EFFECT|{0}|VALUE={1:N6}|EFFECT={2:N6}' -f $C_A.Id,$C_OutsideShareValue,($C_OutsideShareValue-$C_A.Corrected.Value))
}
Write-Output ('OUTSIDE_FAIR_VALUES|MORNINGSTAR={0:N2}|GAP={1:N6}|SWS={2:N2}|GAP={3:N6}|BLACK_BOX={4:N2}|GAP={5:N6}' -f $C_MorningstarFV,($C_MorningstarFV-$correctWeighted),$C_SWSFV,($C_SWSFV-$correctWeighted),$C_BlackBoxFV,($C_BlackBoxFV-$correctWeighted))
Write-Output ('MODEL_P10|WEIGHTED_REVENUE={0:N6}|WEIGHTED_ADJ_EBITDA={1:N6}|MARGIN={2:P6}' -f $C_P10Revenue,$C_P10AdjEBITDA,$C_P10Margin)
