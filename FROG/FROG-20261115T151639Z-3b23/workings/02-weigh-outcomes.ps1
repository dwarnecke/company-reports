$ErrorActionPreference = 'Stop'

# JFrog weigh-stage operating-path calculations.
# USD millions except percentages. This is not a DCF and computes no value.
# Sourced starting points:
#   FY2026 company revenue guidance midpoint: $681m (2026 Q3 earnings release)
#   TTM 9/30/26 raw owner cash flow: $48.157m on $642.225m revenue
# Outcome growth rates, owner-cash bridge margins, and probabilities are judgments.

$test = [decimal]1.20 + [decimal]2.30
if ($test -ne [decimal]3.50) { throw 'Decimal arithmetic test failed.' }
Write-Output ('Arithmetic test: 1.20 + 2.30 = {0:N2}' -f $test)

$ttmRevenue = [decimal]642.225
$ttmOwnerCash = [decimal]48.157
$ttmInterestIncome = [decimal]30.400
$fy2026RevenueBase = [decimal]681.000
$initialFy2026GuideMidpoint = [decimal]625.500
$fy2027TargetLow = [decimal]775.000
$fy2027TargetHigh = [decimal]825.000
$q3Rpo = [decimal]812.400
$largeDealTcv = [decimal]76.000

Write-Output ('Raw TTM owner-cash margin: {0:N2}%' -f (($ttmOwnerCash / $ttmRevenue) * 100))
Write-Output ('TTM interest income is {0:N2}% of revenue and remains in raw net income; later modelling must remove its after-tax amount if excess assets are separately valued.' -f (($ttmInterestIncome / $ttmRevenue) * 100))
Write-Output ('FY2026 guidance midpoint increase from Feb-2026 to Nov-2026: {0:N2}%' -f ((($fy2026RevenueBase / $initialFy2026GuideMidpoint) - 1) * 100))
Write-Output ('Feb-2026 FY2027 revenue target implies {0:N2}% to {1:N2}% growth from the current FY2026 guidance midpoint.' -f ((($fy2027TargetLow / $fy2026RevenueBase) - 1) * 100),((($fy2027TargetHigh / $fy2026RevenueBase) - 1) * 100))
Write-Output ('$76m large-deal TCV as a share of Q3 RPO: {0:N2}% (TCV is not current-period revenue).' -f (($largeDealTcv / $q3Rpo) * 100))

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='AI control plane'; Probability=[decimal]0.30
        Growth=@([decimal]0.20,[decimal]0.18,[decimal]0.16,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06)
        # Owner cash margin = NI margin + D&A - capex - WC investment + net borrowing.
        Checkpoints=@(
            [pscustomobject]@{Year=1; NetIncome=[decimal]0.02; DA=[decimal]0.03; Capex=[decimal]0.015; WCInvestment=[decimal]-0.045; NetBorrowing=[decimal]0},
            [pscustomobject]@{Year=5; NetIncome=[decimal]0.13; DA=[decimal]0.025; Capex=[decimal]0.015; WCInvestment=[decimal]-0.035; NetBorrowing=[decimal]0},
            [pscustomobject]@{Year=10; NetIncome=[decimal]0.18; DA=[decimal]0.02; Capex=[decimal]0.015; WCInvestment=[decimal]-0.030; NetBorrowing=[decimal]0}
        )
    },
    [pscustomobject]@{
        ID='O2'; Name='Artifact specialist'; Probability=[decimal]0.50
        Growth=@([decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.04)
        Checkpoints=@(
            [pscustomobject]@{Year=1; NetIncome=[decimal]0.00; DA=[decimal]0.03; Capex=[decimal]0.015; WCInvestment=[decimal]-0.040; NetBorrowing=[decimal]0},
            [pscustomobject]@{Year=5; NetIncome=[decimal]0.08; DA=[decimal]0.025; Capex=[decimal]0.015; WCInvestment=[decimal]-0.030; NetBorrowing=[decimal]0},
            [pscustomobject]@{Year=10; NetIncome=[decimal]0.12; DA=[decimal]0.02; Capex=[decimal]0.015; WCInvestment=[decimal]-0.020; NetBorrowing=[decimal]0}
        )
    },
    [pscustomobject]@{
        ID='O3'; Name='Suite displacement'; Probability=[decimal]0.20
        Growth=@([decimal]0.05,[decimal]0.02,[decimal]0.00,[decimal]-0.03,[decimal]-0.05,[decimal]-0.03,[decimal]0.00,[decimal]0.02,[decimal]0.03,[decimal]0.03)
        Checkpoints=@(
            [pscustomobject]@{Year=1; NetIncome=[decimal]-0.08; DA=[decimal]0.03; Capex=[decimal]0.015; WCInvestment=[decimal]-0.030; NetBorrowing=[decimal]0},
            [pscustomobject]@{Year=5; NetIncome=[decimal]-0.12; DA=[decimal]0.025; Capex=[decimal]0.010; WCInvestment=[decimal]0.010; NetBorrowing=[decimal]0},
            [pscustomobject]@{Year=10; NetIncome=[decimal]0.03; DA=[decimal]0.02; Capex=[decimal]0.010; WCInvestment=[decimal]0.000; NetBorrowing=[decimal]0}
        )
    }
)

$probabilitySum = [decimal]0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
if ($probabilitySum -ne [decimal]1.00) { throw "Outcome probabilities do not sum to one: $probabilitySum" }
Write-Output ('Probability check: {0:N9}' -f $probabilitySum)

foreach ($o in $outcomes) {
    $revenue = $fy2026RevenueBase
    $revenueAt = @{}
    for ($i = 0; $i -lt $o.Growth.Count; $i++) {
        $revenue = $revenue * ([decimal]1 + $o.Growth[$i])
        $year = $i + 1
        if ($year -in 1,5,10) { $revenueAt[$year] = $revenue }
    }

    Write-Output "`n$($o.ID) $($o.Name); probability=$($o.Probability)"
    foreach ($c in $o.Checkpoints) {
        $ownerCashMargin = $c.NetIncome + $c.DA - $c.Capex - $c.WCInvestment + $c.NetBorrowing
        $ownerCashAmount = $revenueAt[$c.Year] * $ownerCashMargin
        Write-Output (('Year {0}: revenue={1:N3}; growth={2:N2}%; NI margin={3:N2}%; D&A={4:N2}%; capex={5:N2}%; ' +
            'WC investment={6:N2}%; net borrowing={7:N2}%; owner-cash margin={8:N2}%; owner cash={9:N3}') -f
            $c.Year,$revenueAt[$c.Year],($o.Growth[$c.Year-1]*100),($c.NetIncome*100),($c.DA*100),
            ($c.Capex*100),($c.WCInvestment*100),($c.NetBorrowing*100),($ownerCashMargin*100),$ownerCashAmount)
    }
}
