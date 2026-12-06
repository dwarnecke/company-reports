$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# QXO stage 05 comparison calculations. USD millions except per-share values.
# Consensus inputs are adjusted/non-GAAP estimates from accessible aggregators:
#   Q4 2026: revenue 4,230; EPS 0.07 (DailyIQ, retrieved 2026-11-15)
#   FY2027: revenue 18,440; EPS 0.50 (QDD Research, 2026-11-13)
#   FY2028: revenue 21,993; EPS 0.90 (QDD Research, 2026-11-13)
# The aggregators do not disclose their diluted share paths. QXO's latest
# adjusted diluted weighted-average share count, 1,192.9m for Q3 2026, is used
# only as an explicit proxy to derive an adjusted-net-income diagnostic. EPS is
# then re-based to the run's policy diluted count of 1,717.159m.

. .\04-refute-recompute.ps1 | Out-Null

function CF4([decimal]$Value) { return ('{0:F4}' -f $Value) }
function WeightedValue($Set) {
    [decimal]$Value = D '0'
    foreach ($x in $Set) { $Value += $x.Probability * $x.PerShare }
    return $Value
}

# Consensus period re-basing to November 15 year ends.
$ConsensusQ4Revenue = D '4230'
$ConsensusQ4Eps = D '0.07'
$ConsensusFy27Revenue = D '18440'
$ConsensusFy27Eps = D '0.50'
$ConsensusFy28Revenue = D '21993'
$ConsensusFy28Eps = D '0.90'
$ConsensusProxyShares = D '1192.9'

$Consensus = @(
    [pscustomobject]@{
        Period=1; EndDate='2027-11-15'
        Revenue=($ConsensusQ4Revenue*(D '46')/(D '92')) + ($ConsensusFy27Revenue*(D '319')/(D '365'))
        RawEps=($ConsensusQ4Eps*(D '46')/(D '92')) + ($ConsensusFy27Eps*(D '319')/(D '365'))
    },
    [pscustomobject]@{
        Period=2; EndDate='2028-11-15'
        Revenue=($ConsensusFy27Revenue*(D '46')/(D '365')) + ($ConsensusFy28Revenue*(D '320')/(D '366'))
        RawEps=($ConsensusFy27Eps*(D '46')/(D '365')) + ($ConsensusFy28Eps*(D '320')/(D '366'))
    }
)
foreach ($x in $Consensus) {
    $x | Add-Member -NotePropertyName NetIncome -NotePropertyValue ($x.RawEps*$ConsensusProxyShares)
    $x | Add-Member -NotePropertyName RebasedEps -NotePropertyValue (($x.RawEps*$ConsensusProxyShares)/$Shares)
}

# Probability-weighted model and the highest-probability outcome, O2.
$ModelComparison = @()
foreach ($i in 0..1) {
    [decimal]$Revenue = D '0'
    [decimal]$NetIncome = D '0'
    foreach ($x in $Final) {
        $Revenue += $x.Probability * $x.Rows[$i].Revenue
        $NetIncome += $x.Probability * $x.Rows[$i].Ni
    }
    $ModelComparison += [pscustomobject]@{
        Period=$i+1; EndDate=$Consensus[$i].EndDate
        WeightedRevenue=$Revenue; WeightedNetIncome=$NetIncome; WeightedEps=$NetIncome/$Shares
        O2Revenue=$Final[1].Rows[$i].Revenue; O2NetIncome=$Final[1].Rows[$i].Ni; O2Eps=$Final[1].Rows[$i].Ni/$Shares
    }
}

# The accessible consensus is adjusted: QXO excludes amortization and SBC and
# the related tax effect. Split the consensus-minus-O2 net-income gap into the
# identified basis difference, revenue scale at O2's net margin, and residual
# margin/convention difference. Preferred-security treatment is not disclosed
# by consensus and therefore remains inside the labeled residual.
function ForecastAmortization([int]$Period) {
    switch ($Period) {
        1 { return ((D '288')*(D '46')/(D '92')) + ((D '1152')*(D '319')/(D '365')) }
        2 { return ((D '1152')*(D '46')/(D '365')) + ((D '1100')*(D '320')/(D '366')) }
        default { throw 'ForecastAmortization supports periods 1 and 2.' }
    }
}
$Gaps = @()
foreach ($i in 0..1) {
    [decimal]$Gap = $Consensus[$i].NetIncome - $ModelComparison[$i].O2NetIncome
    [decimal]$Amortization = ForecastAmortization ($i+1)
    [decimal]$Sbc = $ModelComparison[$i].O2Revenue * $Outcomes[1].Sbc[$i]
    [decimal]$Basis = ($Amortization + $Sbc) * ((D '1') - $TaxRates[$i])
    [decimal]$O2NetMargin = $ModelComparison[$i].O2NetIncome / $ModelComparison[$i].O2Revenue
    [decimal]$Scale = ($Consensus[$i].Revenue - $ModelComparison[$i].O2Revenue) * $O2NetMargin
    [decimal]$Margin = $Gap - $Basis - $Scale
    $Gaps += [pscustomobject]@{Period=$i+1;Gap=$Gap;Basis=$Basis;Scale=$Scale;Margin=$Margin;Check=$Gap-$Basis-$Scale-$Margin}
}

# D.A. Davidson's October method, reported second-hand by Investing.com, used
# 12x FY2030 EBITDA of 4,500, 3x leverage and a 10% discount rate. This bridge
# changes one convention at a time. The source does not disclose its share
# count, precise target date or interim-cash treatment, so the final level is a
# diagnostic under this run's dates, cash flows and 1,717.159m shares.
$OutsideRate = D '0.10'
$OutsideMultiple = D '12'
$OutsideEbitda = D '4500'
$OutsideDebt = (D '3') * $OutsideEbitda
$CorrectedWeighted = WeightedValue $Final

function RevalueAtRate($Set, [decimal]$Rate) {
    [decimal]$Weighted = D '0'
    foreach ($x in $Set) {
        [decimal]$Pv = D '0'
        foreach ($row in $x.Rows) { $Pv += $row.OwnerCash/(DF $Rate $row.Period) }
        if (-not $Outcomes[[array]::IndexOf($Final,$x)].Special) {
            $Pv += ($x.Terminal.OwnerCash/($Rate-$G))/(DF $Rate 10)
        }
        [decimal]$Value = [math]::Max((D '0'),($Pv+$CorrectedExcess)/$Shares)
        $Weighted += $x.Probability*$Value
    }
    return $Weighted
}

function ExplicitPvThroughFour($Result, [decimal]$Rate) {
    [decimal]$Pv = D '0'
    foreach ($row in $Result.Rows) {
        if ($row.Period -le 4) { $Pv += $row.OwnerCash/(DF $Rate $row.Period) }
    }
    return $Pv
}

function FourYearPerpetuityValue([int]$Index, [decimal]$Rate) {
    $Result = $Final[$Index]
    $Outcome = $Outcomes[$Index]
    [decimal]$Explicit = ExplicitPvThroughFour $Result $Rate
    if ($Outcome.Special) { return [math]::Max((D '0'),($Explicit+$CorrectedExcess)/$Shares) }

    $Row = $Result.Rows[3]
    [decimal]$RevenueT = $Row.Revenue*((D '1')+$G)
    [decimal]$EbitdaT = $RevenueT*$Outcome.Margin[3]
    [decimal]$SbcT = $RevenueT*$Outcome.Sbc[3]
    [decimal]$DaRatio = $Row.Da/$Row.Revenue
    [decimal]$DaT = $RevenueT*$DaRatio
    [decimal]$EbitT = $EbitdaT-$SbcT-$DaT
    [decimal]$InterestT = $Row.EndDebt*$InterestRates[3]
    [decimal]$PretaxT = $EbitT-$InterestT
    [decimal]$Nol = $Row.Nol
    [decimal]$TaxT = CashTax $PretaxT $TaxRates[3] ([ref]$Nol) $true
    [decimal]$NiT = $PretaxT-$TaxT
    [decimal]$CapexT = $RevenueT*$Outcome.Capex[3]
    [decimal]$PriorNwc = $Row.Revenue*$Outcome.Nwc[3]
    [decimal]$NewNwc = $RevenueT*$Outcome.Nwc[3]
    [decimal]$WcT = $NewNwc-$PriorNwc
    [decimal]$OtherT = $RevenueT*$Outcome.Other[3]
    [decimal]$NetInvestmentT = $CapexT-$DaT+$WcT+$OtherT
    [decimal]$BorrowT = $L*$NetInvestmentT
    [decimal]$OwnerCashT = $NiT+$DaT-$CapexT-$WcT-$OtherT+$BorrowT
    [decimal]$PvTerminal = ($OwnerCashT/($Rate-$G))/(DF $Rate 4)
    return [math]::Max((D '0'),($Explicit+$PvTerminal+$CorrectedExcess)/$Shares)
}

function WeightedFourYearPerpetuity([decimal]$Rate) {
    [decimal]$Value = D '0'
    foreach ($i in 0..($Final.Count-1)) { $Value += $Final[$i].Probability*(FourYearPerpetuityValue $i $Rate) }
    return $Value
}

function WeightedFourYearExit([decimal]$Rate, [bool]$UseOutsideEbitda, [bool]$UseOutsideDebt) {
    [decimal]$Value = D '0'
    foreach ($i in 0..($Final.Count-1)) {
        $Result = $Final[$i]
        $Outcome = $Outcomes[$i]
        [decimal]$Explicit = ExplicitPvThroughFour $Result $Rate
        if ($Outcome.Special) {
            [decimal]$SpecialValue = [math]::Max((D '0'),($Explicit+$CorrectedExcess)/$Shares)
            $Value += $Result.Probability*$SpecialValue
            continue
        }
        [decimal]$Ebitda = if ($UseOutsideEbitda) { $OutsideEbitda } else { $Result.Rows[3].Revenue*$Outcome.Margin[3] }
        [decimal]$Debt = if ($UseOutsideDebt) { $OutsideDebt } else { $Result.Rows[3].EndDebt }
        [decimal]$TerminalEquity = [math]::Max((D '0'),($OutsideMultiple*$Ebitda)-$Debt)
        [decimal]$PerShare = [math]::Max((D '0'),($Explicit+($TerminalEquity/(DF $Rate 4))+$CorrectedExcess)/$Shares)
        $Value += $Result.Probability*$PerShare
    }
    return $Value
}

$BridgeRate = RevalueAtRate $Final $OutsideRate
$BridgeHorizon = WeightedFourYearPerpetuity $OutsideRate
$BridgeMultiple = WeightedFourYearExit $OutsideRate $false $false
$BridgeEbitda = WeightedFourYearExit $OutsideRate $true $false
$BridgeDebt = WeightedFourYearExit $OutsideRate $true $true

# Sortino Research's July 2026 $22 base case disclosed a 4.55% terminal-growth
# cap and said terminal value was 71% of total value. Isolate only that growth
# convention while retaining this run's ten-year horizon, r, cash flows, debt,
# shares and outcome probabilities.
$SortinoGrowth = D '0.0455'
function RevalueAtGrowth($Set, [decimal]$TerminalGrowth) {
    [decimal]$Weighted = D '0'
    foreach ($i in 0..($Set.Count-1)) {
        $Result = $Set[$i]
        $Outcome = $Outcomes[$i]
        if ($Outcome.Special) {
            $Weighted += $Result.Probability*$Result.PerShare
            continue
        }
        $Row = $Result.Rows[9]
        [decimal]$RevenueT = $Row.Revenue*((D '1')+$TerminalGrowth)
        [decimal]$EbitdaT = $RevenueT*$Outcome.Margin[9]
        [decimal]$SbcT = $RevenueT*$Outcome.Sbc[9]
        [decimal]$DaT = $RevenueT*$Outcome.Da[9]
        [decimal]$EbitT = $EbitdaT-$SbcT-$DaT
        [decimal]$InterestT = $Row.EndDebt*$InterestRates[9]
        [decimal]$PretaxT = $EbitT-$InterestT
        [decimal]$Nol = $Row.Nol
        [decimal]$TaxT = CashTax $PretaxT $TaxRates[9] ([ref]$Nol) $true
        [decimal]$NiT = $PretaxT-$TaxT
        [decimal]$CapexT = $RevenueT*$Outcome.Capex[9]
        [decimal]$PriorNwc = $Row.Revenue*$Outcome.Nwc[9]
        [decimal]$NewNwc = $RevenueT*$Outcome.Nwc[9]
        [decimal]$WcT = $NewNwc-$PriorNwc
        [decimal]$OtherT = $RevenueT*$Outcome.Other[9]
        [decimal]$NetInvestmentT = $CapexT-$DaT+$WcT+$OtherT
        [decimal]$BorrowT = $L*$NetInvestmentT
        [decimal]$OwnerCashT = $NiT+$DaT-$CapexT-$WcT-$OtherT+$BorrowT
        [decimal]$PvTerminal = ($OwnerCashT/($R-$TerminalGrowth))/(DF $R 10)
        [decimal]$PerShare = [math]::Max((D '0'),($Result.PvExplicit+$PvTerminal+$CorrectedExcess)/$Shares)
        $Weighted += $Result.Probability*$PerShare
    }
    return $Weighted
}
$SortinoGrowthValue = RevalueAtGrowth $Final $SortinoGrowth

Write-Output ('CONSTANTS|shares='+(CF4 $Shares)+'|consensusProxyShares='+(CF4 $ConsensusProxyShares)+'|correctedWeighted='+(CF4 $CorrectedWeighted))
Write-Output 'CONSENSUS|period|endDate|revenue|rawAdjustedEPS|proxyAdjustedNI|rebasedEPS'
foreach ($x in $Consensus) { Write-Output ('CONSENSUS|'+$x.Period+'|'+$x.EndDate+'|'+(CF4 $x.Revenue)+'|'+(CF4 $x.RawEps)+'|'+(CF4 $x.NetIncome)+'|'+(CF4 $x.RebasedEps)) }
Write-Output 'MODEL|period|weightedRevenue|weightedNI|weightedEPS|O2Revenue|O2NI|O2EPS'
foreach ($x in $ModelComparison) { Write-Output ('MODEL|'+$x.Period+'|'+(CF4 $x.WeightedRevenue)+'|'+(CF4 $x.WeightedNetIncome)+'|'+(CF4 $x.WeightedEps)+'|'+(CF4 $x.O2Revenue)+'|'+(CF4 $x.O2NetIncome)+'|'+(CF4 $x.O2Eps)) }
Write-Output 'GAP|period|consensusMinusO2|basis|scale|marginResidual|check'
foreach ($x in $Gaps) { Write-Output ('GAP|'+$x.Period+'|'+(CF4 $x.Gap)+'|'+(CF4 $x.Basis)+'|'+(CF4 $x.Scale)+'|'+(CF4 $x.Margin)+'|'+(CF4 $x.Check)) }
Write-Output 'BRIDGE|step|level|incrementalEffect'
Write-Output ('BRIDGE|corrected model|'+(CF4 $CorrectedWeighted)+'|0.0000')
Write-Output ('BRIDGE|discount rate 9.56% to 10.00%|'+(CF4 $BridgeRate)+'|'+(CF4 ($BridgeRate-$CorrectedWeighted)))
Write-Output ('BRIDGE|explicit horizon 10 years to 4 years|'+(CF4 $BridgeHorizon)+'|'+(CF4 ($BridgeHorizon-$BridgeRate)))
Write-Output ('BRIDGE|P4 perpetuity to 12x EBITDA less model debt|'+(CF4 $BridgeMultiple)+'|'+(CF4 ($BridgeMultiple-$BridgeHorizon)))
Write-Output ('BRIDGE|model P4 EBITDA to outside 4,500 in every nondefault outcome|'+(CF4 $BridgeEbitda)+'|'+(CF4 ($BridgeEbitda-$BridgeMultiple)))
Write-Output ('BRIDGE|model debt to 3x outside EBITDA|'+(CF4 $BridgeDebt)+'|'+(CF4 ($BridgeDebt-$BridgeEbitda)))
Write-Output ('BRIDGE|outside share count and target-date convention|NC|NC')
Write-Output ('BRIDGE_TOTAL|run-share diagnostic effect='+(CF4 ($BridgeDebt-$CorrectedWeighted)))
Write-Output ('SORTINO|terminal growth 3.8360% to 4.5500%|'+(CF4 $SortinoGrowthValue)+'|'+(CF4 ($SortinoGrowthValue-$CorrectedWeighted)))
