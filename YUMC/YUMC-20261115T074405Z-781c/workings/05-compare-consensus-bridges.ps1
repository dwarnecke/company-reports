# YUMC compare-stage consensus rebasing and outside-method diagnostics
# Valuation date: 2026-11-15
# Units: USD millions except per-share amounts, shares (millions), and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the corrected refute-stage schedules and inputs. Output is suppressed;
# this script prints only compare-stage calculations.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

[decimal]$known = (D '7') / (D '2')
if ($known -ne (D '3.5')) { throw 'Decimal arithmetic sanity check failed.' }

# Current consensus inputs retrieved 2026-11-15.
# FY revenue and net income: Simply Wall St/S&P Global, updated 2026-11-09.
# Q4 2026 revenue and GAAP EPS: Yahoo Finance, retrieved 2026-11-15.
$consensusAnnual = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue = D '12931'; NetIncome = D '1021' }
    FY2027 = [pscustomobject]@{ Revenue = D '13824'; NetIncome = D '1143' }
    FY2028 = [pscustomobject]@{ Revenue = D '14601'; NetIncome = D '1239' }
}
[decimal]$q4Revenue2026 = D '3060'
[decimal]$q4GaapEps2026 = D '0.46'
[decimal]$q4NetIncome2026Rebased = $q4GaapEps2026 * $latestDilutedShares
[decimal]$q4RevenueShare = $q4Revenue2026 / $consensusAnnual.FY2026.Revenue
[decimal]$q4NetIncomeShare = $q4NetIncome2026Rebased / $consensusAnnual.FY2026.NetIncome
[decimal]$halfQuarter = (D '46') / (D '92')

function Rebase-AnnualPair {
    param(
        [decimal]$CurrentQ4,
        [decimal]$NextAnnual,
        [decimal]$NextQ4
    )
    return $CurrentQ4 * $halfQuarter + $NextAnnual - $NextQ4 * $halfQuarter
}

[decimal]$q4Revenue2027 = $consensusAnnual.FY2027.Revenue * $q4RevenueShare
[decimal]$q4Revenue2028 = $consensusAnnual.FY2028.Revenue * $q4RevenueShare
[decimal]$q4NetIncome2027 = $consensusAnnual.FY2027.NetIncome * $q4NetIncomeShare
[decimal]$q4NetIncome2028 = $consensusAnnual.FY2028.NetIncome * $q4NetIncomeShare

$consensusPeriods = [ordered]@{
    P1 = [pscustomobject]@{
        Revenue = Rebase-AnnualPair -CurrentQ4 $q4Revenue2026 -NextAnnual $consensusAnnual.FY2027.Revenue -NextQ4 $q4Revenue2027
        NetIncome = Rebase-AnnualPair -CurrentQ4 $q4NetIncome2026Rebased -NextAnnual $consensusAnnual.FY2027.NetIncome -NextQ4 $q4NetIncome2027
    }
    P2 = [pscustomobject]@{
        Revenue = Rebase-AnnualPair -CurrentQ4 $q4Revenue2027 -NextAnnual $consensusAnnual.FY2028.Revenue -NextQ4 $q4Revenue2028
        NetIncome = Rebase-AnnualPair -CurrentQ4 $q4NetIncome2027 -NextAnnual $consensusAnnual.FY2028.NetIncome -NextQ4 $q4NetIncome2028
    }
}
$consensusPeriods.P1 | Add-Member -NotePropertyName EPS -NotePropertyValue ($consensusPeriods.P1.NetIncome / $latestDilutedShares)
$consensusPeriods.P2 | Add-Member -NotePropertyName EPS -NotePropertyValue ($consensusPeriods.P2.NetIncome / $latestDilutedShares)

function Get-ModelPeriod {
    param([int]$Index)
    [decimal]$weightedRevenue = D '0'
    [decimal]$weightedNetIncome = D '0'
    foreach ($outcome in $Outcomes) {
        $row = $corrected[$outcome.Id].Rows[$Index]
        $weightedRevenue += $outcome.Probability * $row.Revenue
        $weightedNetIncome += $outcome.Probability * $row.NetIncomeCommon
    }
    return [pscustomobject]@{
        Revenue = $weightedRevenue
        NetIncome = $weightedNetIncome
        EPS = $weightedNetIncome / $latestDilutedShares
    }
}

$weightedPeriods = [ordered]@{
    P1 = Get-ModelPeriod -Index 0
    P2 = Get-ModelPeriod -Index 1
}
$w2Periods = [ordered]@{
    P1 = [pscustomobject]@{
        Revenue = $corrected.W2.Rows[0].Revenue
        NetIncome = $corrected.W2.Rows[0].NetIncomeCommon
        EPS = $corrected.W2.Rows[0].NetIncomeCommon / $latestDilutedShares
    }
    P2 = [pscustomobject]@{
        Revenue = $corrected.W2.Rows[1].Revenue
        NetIncome = $corrected.W2.Rows[1].NetIncomeCommon
        EPS = $corrected.W2.Rows[1].NetIncomeCommon / $latestDilutedShares
    }
}

# Gap decomposition against highest-probability W2. The consensus providers do
# not disclose line-item build-ups. UOB Kay Hian's 2027/2028 net-profit forecasts
# are within $1.5m/$8.1m of the Bloomberg consensus printed in its 2026-11-04
# report and disclose positive net interest income. That line is used as a
# labeled basis proxy, re-based by calendar days because interest accrues rather
# than following restaurant seasonality. The remaining margin term is exact
# arithmetically but inherits uncertainty from this proxy.
$uobNetInterestAnnual = [ordered]@{
    FY2026 = D '65.6'
    FY2027 = D '91.5'
    FY2028 = D '123.9'
}
[decimal]$daysStub = D '46'
[decimal]$daysMain = D '319'
[decimal]$daysYear = D '365'
$uobNetInterestPeriods = [ordered]@{
    P1 = ($daysStub / $daysYear) * $uobNetInterestAnnual.FY2026 + ($daysMain / $daysYear) * $uobNetInterestAnnual.FY2027
    P2 = ($daysStub / $daysYear) * $uobNetInterestAnnual.FY2027 + ($daysMain / $daysYear) * $uobNetInterestAnnual.FY2028
}
$w2InterestPeriods = [ordered]@{
    P1 = (D '1549') * $InterestRates[0]
    P2 = $corrected.W2.Rows[0].EndingDebt * $InterestRates[1]
}
[decimal]$netIncomeFactor = ((D '1') - (D '0.272')) * ((D '1') - (D '0.052'))

$gaps = [ordered]@{}
foreach ($period in @('P1','P2')) {
    [decimal]$gap = $consensusPeriods[$period].NetIncome - $w2Periods[$period].NetIncome
    [decimal]$w2NetMargin = $w2Periods[$period].NetIncome / $w2Periods[$period].Revenue
    [decimal]$scale = ($consensusPeriods[$period].Revenue - $w2Periods[$period].Revenue) * $w2NetMargin
    [decimal]$basis = ($uobNetInterestPeriods[$period] + $w2InterestPeriods[$period]) * $netIncomeFactor
    [decimal]$margin = $gap - $basis - $scale
    $gaps[$period] = [pscustomobject]@{
        Gap = $gap
        Basis = $basis
        Scale = $scale
        Margin = $margin
        UobNetInterest = $uobNetInterestPeriods[$period]
        W2InterestExpense = $w2InterestPeriods[$period]
        W2NetMargin = $w2NetMargin
    }
}

# Bounded value effect if only the two disclosed consensus net-income gaps
# replaced W2's first two periods, with no continuation effect.
[decimal]$df1 = (D '1') + $rCheck
[decimal]$df2 = $df1 * ((D '1') + $rCheck)
[decimal]$w2TwoYearGapEffect = (($gaps.P1.Gap / $df1) + ($gaps.P2.Gap / $df2)) / $latestDilutedShares
[decimal]$weightedTwoYearGapEffect = $w2TwoYearGapEffect * $Outcomes[1].Probability
[decimal]$w2TwoYearBasisEffect = (($gaps.P1.Basis / $df1) + ($gaps.P2.Basis / $df2)) / $latestDilutedShares
[decimal]$weightedTwoYearBasisEffect = $w2TwoYearBasisEffect * $Outcomes[1].Probability

function Get-WeightedValueAtRate {
    param([decimal]$Rate)
    [decimal]$weighted = D '0'
    foreach ($outcome in $Outcomes) {
        $x = $corrected[$outcome.Id]
        [decimal]$factor = D '1'
        [decimal]$pvExplicit = D '0'
        foreach ($row in $x.Rows) {
            $factor *= ((D '1') + $Rate)
            $pvExplicit += $row.OwnerCash / $factor
        }
        [decimal]$pvTerminal = ($x.TerminalOwnerCash / ($Rate - $outcome.TerminalGrowth)) / $factor
        [decimal]$value = ($pvExplicit + $pvTerminal + $sunnerAssets) / $latestDilutedShares
        $weighted += $outcome.Probability * $value
    }
    return $weighted
}

function Get-OutcomeValueAtRate {
    param(
        [pscustomobject]$Outcome,
        [pscustomobject]$Dcf,
        [decimal]$Rate
    )
    [decimal]$factor = D '1'
    [decimal]$pvExplicit = D '0'
    foreach ($row in $Dcf.Rows) {
        $factor *= ((D '1') + $Rate)
        $pvExplicit += $row.OwnerCash / $factor
    }
    [decimal]$pvTerminal = ($Dcf.TerminalOwnerCash / ($Rate - $Outcome.TerminalGrowth)) / $factor
    return ($pvExplicit + $pvTerminal + $sunnerAssets) / $latestDilutedShares
}

function Get-TerminalOwnerCashAtGrowth {
    param(
        [pscustomobject]$Outcome,
        [pscustomobject]$Dcf,
        [decimal]$Growth
    )
    $last = $Dcf.Rows[9]
    [decimal]$revenue = $last.Revenue * ((D '1') + $Growth)
    [decimal]$op = $revenue * $last.OpMargin
    [decimal]$interest = $last.EndingDebt * $InterestRates[9]
    [decimal]$pretax = $op - $interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax * (D '0.272') } else { D '0' }
    [decimal]$afterTax = $pretax - $tax
    [decimal]$nci = if ($afterTax -gt 0) { $afterTax * (D '0.052') } else { D '0' }
    [decimal]$ni = $afterTax - $nci
    [decimal]$da = $revenue * ($last.DA / $last.Revenue)
    [decimal]$capex = $revenue * ($last.Capex / $last.Revenue)
    [decimal]$wc = $revenue * ($last.WC / $last.Revenue)
    [decimal]$other = $revenue * ($last.OtherReinvestment / $last.Revenue)
    [decimal]$netInvestment = $capex - $da + $wc + $other
    [decimal]$netBorrowing = $lCheck * $netInvestment
    return $ni + $da - $capex - $wc - $other + $netBorrowing
}

function Get-WeightedValueAtTerminalGrowth {
    param([decimal]$Growth)
    [decimal]$weighted = D '0'
    foreach ($outcome in $Outcomes) {
        $x = $corrected[$outcome.Id]
        [decimal]$factor = D '1'
        1..10 | ForEach-Object { $factor *= ((D '1') + $rCheck) }
        [decimal]$terminalOwnerCash = Get-TerminalOwnerCashAtGrowth -Outcome $outcome -Dcf $x -Growth $Growth
        [decimal]$pvTerminal = ($terminalOwnerCash / ($rCheck - $Growth)) / $factor
        [decimal]$value = ($x.PvCash + $pvTerminal + $sunnerAssets) / $latestDilutedShares
        $weighted += $outcome.Probability * $value
    }
    return $weighted
}

[decimal]$weightedCorrected = Weighted $corrected
[decimal]$morningstarCostEquityValue = Get-WeightedValueAtRate -Rate (D '0.090')
[decimal]$morningstarWaccValue = Get-WeightedValueAtRate -Rate (D '0.088')
[decimal]$fundamentalyticsRateValue = Get-WeightedValueAtRate -Rate (D '0.085')
[decimal]$valueRayRateValue = Get-WeightedValueAtRate -Rate (D '0.0835')
[decimal]$allTerminalGrowth25Value = Get-WeightedValueAtTerminalGrowth -Growth (D '0.025')
[decimal]$morningstarShareValue = ($weightedCorrected * $latestDilutedShares) / (D '346')
[decimal]$valueRayShareValue = ($weightedCorrected * $latestDilutedShares) / (D '342.9')

"DECIMAL TEST 7/2=$known"
"BASE weighted=$(F6 $weightedCorrected) shares=$(F6 $latestDilutedShares) r=$(F6 $rCheck)"
"CONSENSUS ANNUAL"
"FY|Revenue|NetIncome"
foreach ($fy in $consensusAnnual.Keys) { "$fy|$(F6 $consensusAnnual[$fy].Revenue)|$(F6 $consensusAnnual[$fy].NetIncome)" }
"CONSENSUS SEASONAL INPUTS q4Revenue2026=$(F6 $q4Revenue2026) q4GaapEps2026=$(F6 $q4GaapEps2026) q4NIrebased=$(F6 $q4NetIncome2026Rebased) q4RevenueShare=$(F6 $q4RevenueShare) q4NIShare=$(F6 $q4NetIncomeShare) halfQuarter=$(F6 $halfQuarter)"

"`nPERIOD COMPARISON"
"Period|Series|Revenue|NetIncome|EPS"
foreach ($period in @('P1','P2')) {
    "$period|Consensus|$(F6 $consensusPeriods[$period].Revenue)|$(F6 $consensusPeriods[$period].NetIncome)|$(F6 $consensusPeriods[$period].EPS)"
    "$period|ProbabilityWeightedModel|$(F6 $weightedPeriods[$period].Revenue)|$(F6 $weightedPeriods[$period].NetIncome)|$(F6 $weightedPeriods[$period].EPS)"
    "$period|W2|$(F6 $w2Periods[$period].Revenue)|$(F6 $w2Periods[$period].NetIncome)|$(F6 $w2Periods[$period].EPS)"
}

"`nGAPS VERSUS W2"
"Period|NIGap|UobNetInterest|W2InterestExpense|BasisAfterTaxNci|W2NetMargin|Scale|MarginResidual"
foreach ($period in @('P1','P2')) {
    $x = $gaps[$period]
    "$period|$(F6 $x.Gap)|$(F6 $x.UobNetInterest)|$(F6 $x.W2InterestExpense)|$(F6 $x.Basis)|$(F6 $x.W2NetMargin)|$(F6 $x.Scale)|$(F6 $x.Margin)"
}
"Two-year-only W2 gap PV/share=$(F6 $w2TwoYearGapEffect); weighted=$(F6 $weightedTwoYearGapEffect)"
"Two-year-only W2 basis-proxy PV/share=$(F6 $w2TwoYearBasisEffect); weighted=$(F6 $weightedTwoYearBasisEffect)"

"`nOUTSIDE METHOD BRIDGES"
"Method|Convention|Value|Effect"
"Morningstar|r 9.56% to cost of equity 9.0%|$(F6 $morningstarCostEquityValue)|$(F6 ($morningstarCostEquityValue-$weightedCorrected))"
"Morningstar|r 9.56% to WACC 8.8% on unchanged FCFE (basis mismatch diagnostic)|$(F6 $morningstarWaccValue)|$(F6 ($morningstarWaccValue-$weightedCorrected))"
"Morningstar|shares 337.266576 to 346|$(F6 $morningstarShareValue)|$(F6 ($morningstarShareValue-$weightedCorrected))"
"Fundamentalytics|r 9.56% to firm rate 8.5% on unchanged FCFE (basis mismatch diagnostic)|$(F6 $fundamentalyticsRateValue)|$(F6 ($fundamentalyticsRateValue-$weightedCorrected))"
"Fundamentalytics|all terminal growth rates to 2.5%|$(F6 $allTerminalGrowth25Value)|$(F6 ($allTerminalGrowth25Value-$weightedCorrected))"
"ValueRay|r 9.56% to firm rate 8.35% on unchanged FCFE (basis mismatch diagnostic)|$(F6 $valueRayRateValue)|$(F6 ($valueRayRateValue-$weightedCorrected))"
"ValueRay|shares 337.266576 to 342.9|$(F6 $valueRayShareValue)|$(F6 ($valueRayShareValue-$weightedCorrected))"
"Morningstar 9.0% cost-of-equity effects by outcome"
foreach ($outcome in $Outcomes) {
    [decimal]$rateValue = Get-OutcomeValueAtRate -Outcome $outcome -Dcf $corrected[$outcome.Id] -Rate (D '0.090')
    "$($outcome.Id)|$(F6 $rateValue)|$(F6 ($rateValue-$corrected[$outcome.Id].PerShare))"
}
