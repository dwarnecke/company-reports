# Inputs: all dollars are USD millions except per-share figures and multiples.
# Consensus revenue is available publicly only to the displayed $0.1 billion precision.
[decimal]$ConsensusFY2026Revenue = 7400
[decimal]$ConsensusFY2026NetIncome = 422
[decimal]$ConsensusFY2027Revenue = 7400
[decimal]$ConsensusFY2027NetIncome = 479.4
[decimal]$ConsensusFY2028Revenue = 7600
[decimal]$ConsensusFY2028NetIncome = 586.9
[decimal]$DaysFY2026InPeriod1 = 35
[decimal]$DaysFY2027InPeriod1 = 330
[decimal]$DaysFY2027InPeriod2 = 35
[decimal]$DaysFY2028InPeriod2 = 331
[decimal]$Period1Days = 365
[decimal]$Period2Days = 366
[decimal]$GoldmanEvEbitdaMultiple = 10.5
[decimal]$GoldmanPredecessorLiabilityNpv = 1750
[decimal]$GoldmanOctoberTarget = 20
[decimal]$BmoEvEbitdaMultiple = 8
[decimal]$BmoOctoberTarget = 15

# Reuse the corrected Refute-stage model exactly as left by that stage.
$RefuteScriptOutput = . .\04-refute-recompute.ps1

function Rebase-AnnualSeries {
    param(
        [decimal]$OldFiscalYear,
        [decimal]$NewFiscalYear,
        [decimal]$OldDays,
        [decimal]$NewDays,
        [decimal]$TotalDays
    )
    return (($OldFiscalYear * $OldDays) + ($NewFiscalYear * $NewDays)) / $TotalDays
}

function Get-ExpectedMetric {
    param(
        [int]$PeriodIndex,
        [string]$Metric
    )
    [decimal]$result = 0
    foreach ($id in @('A','B','C','D')) {
        $outcome = $Corrected[$id]
        $row = $outcome.Rows[$PeriodIndex]
        [decimal]$metricValue = 0
        if ($Metric -eq 'EBITDA') {
            $metricValue = [decimal]$row.EBIT + [decimal]$row.DA
        } else {
            $metricValue = if ($Metric -eq 'Revenue') { [decimal]$row.Sales } else { [decimal]$row.$Metric }
        }
        $result += [decimal]$Cases[$id].P * $metricValue
    }
    # Outcome E has zero operating value and therefore contributes zero here.
    return $result
}

[decimal]$ConsensusP1Revenue = Rebase-AnnualSeries $ConsensusFY2026Revenue $ConsensusFY2027Revenue $DaysFY2026InPeriod1 $DaysFY2027InPeriod1 $Period1Days
[decimal]$ConsensusP1NetIncome = Rebase-AnnualSeries $ConsensusFY2026NetIncome $ConsensusFY2027NetIncome $DaysFY2026InPeriod1 $DaysFY2027InPeriod1 $Period1Days
[decimal]$ConsensusP2Revenue = Rebase-AnnualSeries $ConsensusFY2027Revenue $ConsensusFY2028Revenue $DaysFY2027InPeriod2 $DaysFY2028InPeriod2 $Period2Days
[decimal]$ConsensusP2NetIncome = Rebase-AnnualSeries $ConsensusFY2027NetIncome $ConsensusFY2028NetIncome $DaysFY2027InPeriod2 $DaysFY2028InPeriod2 $Period2Days

[decimal]$ExpectedP1Revenue = Get-ExpectedMetric 0 'Revenue'
[decimal]$ExpectedP1NetIncome = Get-ExpectedMetric 0 'NI'
[decimal]$ExpectedP2Revenue = Get-ExpectedMetric 1 'Revenue'
[decimal]$ExpectedP2NetIncome = Get-ExpectedMetric 1 'NI'
[decimal]$ExpectedP1Ebitda = Get-ExpectedMetric 0 'EBITDA'
[decimal]$ExpectedP2Ebitda = Get-ExpectedMetric 1 'EBITDA'

$MostLikelyP1 = $Corrected['B'].Rows[0]
$MostLikelyP2 = $Corrected['B'].Rows[1]
[decimal]$P1NetIncomeGap = $ConsensusP1NetIncome - [decimal]$MostLikelyP1.NI
[decimal]$P2NetIncomeGap = $ConsensusP2NetIncome - [decimal]$MostLikelyP2.NI
[decimal]$P1Scale = ($ConsensusP1Revenue - [decimal]$MostLikelyP1.Sales) * ([decimal]$MostLikelyP1.NI / [decimal]$MostLikelyP1.Sales)
[decimal]$P2Scale = ($ConsensusP2Revenue - [decimal]$MostLikelyP2.Sales) * ([decimal]$MostLikelyP2.NI / [decimal]$MostLikelyP2.Sales)
[decimal]$P1Basis = 0 # judgment: both series are presented as net income/earnings; exclusions are not disclosed
[decimal]$P2Basis = 0
[decimal]$P1Margin = $P1NetIncomeGap - $P1Basis - $P1Scale
[decimal]$P2Margin = $P2NetIncomeGap - $P2Basis - $P2Scale

# Outside-method diagnostics. These are not changes to the corrected DCF.
[decimal]$ValuationCashAndSecurities = $ValuationCash + [decimal]1
[decimal]$GoldmanEv = $GoldmanEvEbitdaMultiple * $ExpectedP2Ebitda
[decimal]$GoldmanEvPerShare = $GoldmanEv / $Shares
[decimal]$GoldmanAfterDebtPerShare = ($GoldmanEv - $OpeningDebt) / $Shares
[decimal]$GoldmanAfterCashPerShare = ($GoldmanEv - $OpeningDebt + $ValuationCashAndSecurities) / $Shares
[decimal]$GoldmanAfterLiabilityPerShare = ($GoldmanEv - $OpeningDebt + $ValuationCashAndSecurities - $GoldmanPredecessorLiabilityNpv) / $Shares
[decimal]$BmoEv = $BmoEvEbitdaMultiple * $ExpectedP1Ebitda
[decimal]$BmoEvPerShare = $BmoEv / $Shares
[decimal]$BmoAfterDebtPerShare = ($BmoEv - $OpeningDebt) / $Shares
[decimal]$BmoAfterCashPerShare = ($BmoEv - $OpeningDebt + $ValuationCashAndSecurities) / $Shares
[decimal]$GoldmanMethodEffect = $GoldmanEvPerShare - $CorrectedWeighted
[decimal]$GoldmanDebtEffect = $GoldmanAfterDebtPerShare - $GoldmanEvPerShare
[decimal]$GoldmanCashEffect = $GoldmanAfterCashPerShare - $GoldmanAfterDebtPerShare
[decimal]$GoldmanLiabilityEffect = $GoldmanAfterLiabilityPerShare - $GoldmanAfterCashPerShare
[decimal]$GoldmanResidual = $GoldmanOctoberTarget - $GoldmanAfterLiabilityPerShare
[decimal]$BmoMethodEffect = $BmoEvPerShare - $CorrectedWeighted
[decimal]$BmoDebtEffect = $BmoAfterDebtPerShare - $BmoEvPerShare
[decimal]$BmoCashEffect = $BmoAfterCashPerShare - $BmoAfterDebtPerShare
[decimal]$BmoResidual = $BmoOctoberTarget - $BmoAfterCashPerShare

$check = [decimal]100 / [decimal]4
if ($check -ne [decimal]25) { throw 'Decimal arithmetic check failed.' }

Write-Output ('Known check 100 / 4: {0:N2}' -f $check)
Write-Output ('Shares: {0:N3}' -f $Shares)
Write-Output ('Corrected weighted DCF: {0:N4}' -f $CorrectedWeighted)
Write-Output ''
Write-Output 'Period 1'
Write-Output ('Consensus revenue / NI / EPS: {0:N4} / {1:N4} / {2:N4}' -f $ConsensusP1Revenue,$ConsensusP1NetIncome,($ConsensusP1NetIncome/$Shares))
Write-Output ('Expected model revenue / NI / EPS: {0:N4} / {1:N4} / {2:N4}' -f $ExpectedP1Revenue,$ExpectedP1NetIncome,($ExpectedP1NetIncome/$Shares))
Write-Output ('Most-likely B revenue / NI / EPS: {0:N4} / {1:N4} / {2:N4}' -f $MostLikelyP1.Sales,$MostLikelyP1.NI,([decimal]$MostLikelyP1.NI/$Shares))
Write-Output ('NI gap / basis / scale / margin: {0:N4} / {1:N4} / {2:N4} / {3:N4}' -f $P1NetIncomeGap,$P1Basis,$P1Scale,$P1Margin)
Write-Output ''
Write-Output 'Period 2'
Write-Output ('Consensus revenue / NI / EPS: {0:N4} / {1:N4} / {2:N4}' -f $ConsensusP2Revenue,$ConsensusP2NetIncome,($ConsensusP2NetIncome/$Shares))
Write-Output ('Expected model revenue / NI / EPS: {0:N4} / {1:N4} / {2:N4}' -f $ExpectedP2Revenue,$ExpectedP2NetIncome,($ExpectedP2NetIncome/$Shares))
Write-Output ('Most-likely B revenue / NI / EPS: {0:N4} / {1:N4} / {2:N4}' -f $MostLikelyP2.Sales,$MostLikelyP2.NI,([decimal]$MostLikelyP2.NI/$Shares))
Write-Output ('NI gap / basis / scale / margin: {0:N4} / {1:N4} / {2:N4} / {3:N4}' -f $P2NetIncomeGap,$P2Basis,$P2Scale,$P2Margin)
Write-Output ''
Write-Output ('Expected P1 / P2 EBITDA: {0:N4} / {1:N4}' -f $ExpectedP1Ebitda,$ExpectedP2Ebitda)
Write-Output 'Goldman 10.5x sequence (EV only / less debt / plus cash / less stated predecessor liabilities)'
Write-Output ('{0:N4} / {1:N4} / {2:N4} / {3:N4}' -f $GoldmanEvPerShare,$GoldmanAfterDebtPerShare,$GoldmanAfterCashPerShare,$GoldmanAfterLiabilityPerShare)
Write-Output ('Effects: method {0:N4}; debt {1:N4}; cash {2:N4}; liability {3:N4}; residual to Oct target {4:N4}' -f $GoldmanMethodEffect,$GoldmanDebtEffect,$GoldmanCashEffect,$GoldmanLiabilityEffect,$GoldmanResidual)
Write-Output 'BMO 8x sequence (EV only / less debt / plus cash)'
Write-Output ('{0:N4} / {1:N4} / {2:N4}' -f $BmoEvPerShare,$BmoAfterDebtPerShare,$BmoAfterCashPerShare)
Write-Output ('Effects: method {0:N4}; debt {1:N4}; cash {2:N4}; residual to Oct target {3:N4}' -f $BmoMethodEffect,$BmoDebtEffect,$BmoCashEffect,$BmoResidual)
