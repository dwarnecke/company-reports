# Walmart compare-stage calculations
# Outside inputs are as available on 2026-11-24. USD millions except per-share data.

[decimal]$RunShares = 7952
[decimal]$MCHShares = 7998
[decimal]$RunDiscountRate = 0.0932
[decimal]$MCHDiscountRate = 0.0800
[decimal]$MCHTerminalGrowth = 0.0250
[decimal]$GuruDiscountRate = 0.1100
[decimal]$DaysFromQ4FY27InP1 = 68
[decimal]$DaysFromQ4FY28InP1 = 24
[decimal]$DaysInQuarter = 92

# MarketScreener consensus. The source labels revenue as net sales.
# FY2027 actual Q1-Q3 and consensus Q4; FY2028 consensus Q1-Q4;
# FY2029 consensus annual, Q1 and Q2.
[decimal]$FY27Q4Sales = 200238
[decimal]$FY27Q4NI = 6122
[decimal]$FY28Q1Sales = 185214
[decimal]$FY28Q2Sales = 196058
[decimal]$FY28Q3Sales = 196788
[decimal]$FY28Q4Sales = 209278
[decimal]$FY28Q1NI = 5854
[decimal]$FY28Q2NI = 6722
[decimal]$FY28Q3NI = 5885
[decimal]$FY28Q4NI = 7024
[decimal]$FY29Sales = 822320
[decimal]$FY29NI = 28157
[decimal]$FY29Q1Sales = 195413
[decimal]$FY29Q2Sales = 207075
[decimal]$FY29Q1NI = 6679
[decimal]$FY29Q2NI = 7789

[decimal]$KnownCalculation = [decimal]2 + [decimal]2
if ($KnownCalculation -ne [decimal]4) { throw 'Known decimal check failed.' }

# Reuse the corrected model engine and its source inputs. Suppress its report output.
. .\03-model-dcf.ps1 | Out-Null

function Get-PeriodValue(
    [decimal]$OpeningQ4,
    [decimal]$Q1,
    [decimal]$Q2,
    [decimal]$Q3,
    [decimal]$ClosingQ4
) {
    return ($OpeningQ4 * $DaysFromQ4FY27InP1 / $DaysInQuarter) +
        $Q1 + $Q2 + $Q3 +
        ($ClosingQ4 * $DaysFromQ4FY28InP1 / $DaysInQuarter)
}

# FY2029 Q3 and Q4 are not published separately. Allocate the FY2029 H2
# consensus by the FY2028 Q3/Q4 seasonal split, separately for sales and NI.
[decimal]$FY29H2Sales = $FY29Sales - $FY29Q1Sales - $FY29Q2Sales
[decimal]$FY29H2NI = $FY29NI - $FY29Q1NI - $FY29Q2NI
[decimal]$FY28H2Sales = $FY28Q3Sales + $FY28Q4Sales
[decimal]$FY28H2NI = $FY28Q3NI + $FY28Q4NI
[decimal]$FY29Q3Sales = $FY29H2Sales * $FY28Q3Sales / $FY28H2Sales
[decimal]$FY29Q4Sales = $FY29H2Sales - $FY29Q3Sales
[decimal]$FY29Q3NI = $FY29H2NI * $FY28Q3NI / $FY28H2NI
[decimal]$FY29Q4NI = $FY29H2NI - $FY29Q3NI

[decimal]$ConsensusP1Sales = Get-PeriodValue $FY27Q4Sales $FY28Q1Sales $FY28Q2Sales $FY28Q3Sales $FY28Q4Sales
[decimal]$ConsensusP1NI = Get-PeriodValue $FY27Q4NI $FY28Q1NI $FY28Q2NI $FY28Q3NI $FY28Q4NI
[decimal]$ConsensusP2Sales = Get-PeriodValue $FY28Q4Sales $FY29Q1Sales $FY29Q2Sales $FY29Q3Sales $FY29Q4Sales
[decimal]$ConsensusP2NI = Get-PeriodValue $FY28Q4NI $FY29Q1NI $FY29Q2NI $FY29Q3NI $FY29Q4NI

[decimal]$WeightedP1Sales = 0
[decimal]$WeightedP1NI = 0
[decimal]$WeightedP2Sales = 0
[decimal]$WeightedP2NI = 0
foreach ($Model in $Models) {
    $WeightedP1Sales += $Model.Rows[0].NetSales * $Model.Outcome.Probability
    $WeightedP1NI += $Model.Rows[0].NetIncomeCommon * $Model.Outcome.Probability
    $WeightedP2Sales += $Model.Rows[1].NetSales * $Model.Outcome.Probability
    $WeightedP2NI += $Model.Rows[1].NetIncomeCommon * $Model.Outcome.Probability
}
# O5 has zero operating results and a 1% probability, so no additional amount is added.

$O2Model = $Models | Where-Object { $_.Outcome.ID -eq 'O2' }
[decimal]$O2P1Sales = $O2Model.Rows[0].NetSales
[decimal]$O2P1NI = $O2Model.Rows[0].NetIncomeCommon
[decimal]$O2P2Sales = $O2Model.Rows[1].NetSales
[decimal]$O2P2NI = $O2Model.Rows[1].NetIncomeCommon

[decimal]$GapP1 = $ConsensusP1NI - $O2P1NI
[decimal]$GapP2 = $ConsensusP2NI - $O2P2NI
[decimal]$ScaleP1 = ($ConsensusP1Sales - $O2P1Sales) * ($O2P1NI / $O2P1Sales)
[decimal]$ScaleP2 = ($ConsensusP2Sales - $O2P2Sales) * ($O2P2NI / $O2P2Sales)
[decimal]$IdentifiableBasisP1 = 0
[decimal]$IdentifiableBasisP2 = 0
[decimal]$MarginP1 = $GapP1 - $IdentifiableBasisP1 - $ScaleP1
[decimal]$MarginP2 = $GapP2 - $IdentifiableBasisP2 - $ScaleP2

function Get-WeightedValueAtRate([decimal]$Rate) {
    [decimal]$Value = 0
    foreach ($Outcome in $Outcomes) {
        $M = Invoke-OutcomeModel -Outcome $Outcome -Rate $Rate
        $Value += $M.PerShare * $Outcome.Probability
    }
    return $Value
}

function Get-WeightedFiveYearValue([decimal]$Rate) {
    [decimal]$Value = 0
    foreach ($Outcome in $Outcomes) {
        $M = Invoke-OutcomeModel -Outcome $Outcome -Rate $Rate
        [decimal]$PV = 0
        [decimal]$DiscountFactor = 1
        for ($i = 0; $i -lt 5; $i++) {
            $DiscountFactor *= ([decimal]1 + $Rate)
            $PV += $M.Rows[$i].OwnerCashFlow / $DiscountFactor
        }
        $Last = $M.Rows[4]
        [decimal]$Revenue6 = $Last.Revenue * ([decimal]1 + $Outcome.G)
        [decimal]$OperatingIncome6 = $Revenue6 * $Last.OperatingMargin
        [decimal]$NOPAT6 = $OperatingIncome6 * ([decimal]1 - $TaxRate)
        [decimal]$TerminalR = $Outcome.R
        if ($Outcome.RIsDiscount) { $TerminalR = $Rate }
        [decimal]$NetInvestment6 = ($Outcome.G / $TerminalR) * $NOPAT6
        [decimal]$Interest6 = $Last.Debt * $Outcome.InterestRate
        [decimal]$Pretax6 = $OperatingIncome6 - $Interest6
        [decimal]$Tax6 = 0
        if ($Pretax6 -gt 0) { $Tax6 = $Pretax6 * $TaxRate }
        [decimal]$ConsolidatedNI6 = $Pretax6 - $Tax6
        [decimal]$NCI6 = 0
        if ($ConsolidatedNI6 -gt 0) { $NCI6 = $ConsolidatedNI6 * $NCIIncomeShare }
        [decimal]$NICommon6 = $ConsolidatedNI6 - $NCI6
        [decimal]$NetBorrowing6 = $DebtShare * $NetInvestment6
        [decimal]$OwnerCF6 = $NICommon6 - $NetInvestment6 + $NetBorrowing6
        [decimal]$TV5 = $OwnerCF6 / ($Rate - $Outcome.G)
        [decimal]$Equity = $PV + ($TV5 / $DiscountFactor) + $ExcessAssets
        if ($Equity -lt 0) { $Equity = 0 }
        $Value += ($Equity / $RunShares) * $Outcome.Probability
    }
    return $Value
}

[decimal]$BaseWeighted = Get-WeightedValueAtRate $RunDiscountRate
[decimal]$MCHRateOnly = Get-WeightedValueAtRate $MCHDiscountRate

$OriginalGrowth = @{}
foreach ($Outcome in $Outcomes) {
    $OriginalGrowth[$Outcome.ID] = $Outcome.G
    $Outcome.G = $MCHTerminalGrowth
}
[decimal]$MCHRateAndGrowth = Get-WeightedValueAtRate $MCHDiscountRate
[decimal]$MCHFiveYear = Get-WeightedFiveYearValue $MCHDiscountRate
[decimal]$MCHShareBasis = $MCHFiveYear * $RunShares / $MCHShares
foreach ($Outcome in $Outcomes) { $Outcome.G = [decimal]$OriginalGrowth[$Outcome.ID] }

[decimal]$GuruRateOnly = Get-WeightedValueAtRate $GuruDiscountRate

'Known decimal check: {0}' -f $KnownCalculation
'Consensus rebase (USD millions; EPS uses 7,952m shares)'
'Series | P1 sales | P1 NI | P1 EPS | P2 sales | P2 NI | P2 EPS'
'PW model | {0:N0} | {1:N0} | {2:N3} | {3:N0} | {4:N0} | {5:N3}' -f $WeightedP1Sales,$WeightedP1NI,($WeightedP1NI/$RunShares),$WeightedP2Sales,$WeightedP2NI,($WeightedP2NI/$RunShares)
'O2 | {0:N0} | {1:N0} | {2:N3} | {3:N0} | {4:N0} | {5:N3}' -f $O2P1Sales,$O2P1NI,($O2P1NI/$RunShares),$O2P2Sales,$O2P2NI,($O2P2NI/$RunShares)
'Consensus | {0:N0} | {1:N0} | {2:N3} | {3:N0} | {4:N0} | {5:N3}' -f $ConsensusP1Sales,$ConsensusP1NI,($ConsensusP1NI/$RunShares),$ConsensusP2Sales,$ConsensusP2NI,($ConsensusP2NI/$RunShares)
''
'Gap decomposition: consensus NI minus O2 NI'
'Period | Gap | Identifiable basis | Scale | Margin/residual | Check'
'P1 | {0:N0} | {1:N0} | {2:N0} | {3:N0} | {4:N0}' -f $GapP1,$IdentifiableBasisP1,$ScaleP1,$MarginP1,($IdentifiableBasisP1+$ScaleP1+$MarginP1)
'P2 | {0:N0} | {1:N0} | {2:N0} | {3:N0} | {4:N0}' -f $GapP2,$IdentifiableBasisP2,$ScaleP2,$MarginP2,($IdentifiableBasisP2+$ScaleP2+$MarginP2)
''
'Bridge diagnostics'
'Base 9.32% / 10-year / outcome g / 7,952 shares: {0:N2}' -f $BaseWeighted
'MCH r=8.0% only: {0:N2} (effect {1:N2})' -f $MCHRateOnly,($MCHRateOnly-$BaseWeighted)
'Then all g=2.5%: {0:N2} (incremental effect {1:N2})' -f $MCHRateAndGrowth,($MCHRateAndGrowth-$MCHRateOnly)
'Then 5-year horizon: {0:N2} (incremental effect {1:N2})' -f $MCHFiveYear,($MCHFiveYear-$MCHRateAndGrowth)
'Then 7,998 shares: {0:N2} (incremental effect {1:N2})' -f $MCHShareBasis,($MCHShareBasis-$MCHFiveYear)
'Guru r=11.0% only: {0:N2} (effect {1:N2})' -f $GuruRateOnly,($GuruRateOnly-$BaseWeighted)
