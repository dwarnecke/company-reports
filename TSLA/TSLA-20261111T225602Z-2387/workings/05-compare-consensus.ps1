Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# TSLA compare-stage calculations. Monetary amounts are USD millions except per-share values.
# Valuation date and fixed model inputs
[datetime]$valuationDate = [datetime]'2026-11-11'
[decimal]$modelShares = 3541
[decimal]$outsideOutstandingShares = 3953

# S&P Global analyst consensus exposed by Simply Wall St on 2026-11-10.
# Calendar fiscal years; "Earnings" is treated as GAAP common net income because its
# historical figures reconcile to Tesla's reported common net income (subject to rounding).
$consensusAnnual = @{
    2026 = [pscustomobject]@{ Revenue = [decimal]107865; NetIncome = [decimal]3410 }
    2027 = [pscustomobject]@{ Revenue = [decimal]122407; NetIncome = [decimal]5178 }
    2028 = [pscustomobject]@{ Revenue = [decimal]146146; NetIncome = [decimal]7911 }
}

# Days strictly after the valuation date through each period end.
# Period 1 is 2026-11-12 through 2027-11-11 (50 days of 2026, 315 of 2027).
# Period 2 is 2027-11-12 through 2028-11-11 (50 days of 2027, 316 of leap-year 2028).
[decimal]$p1Days2026 = 50
[decimal]$p1Days2027 = 315
[decimal]$p2Days2027 = 50
[decimal]$p2Days2028 = 316
[decimal]$days2026 = 365
[decimal]$days2027 = 365
[decimal]$days2028 = 366

# Probabilities retained from the refute stage.
$probability = @{
    O1 = [decimal]0.15
    O2 = [decimal]0.23
    O3 = [decimal]0.05
    O4 = [decimal]0.17
    O5 = [decimal]0.25
    O6 = [decimal]0.12
    O7 = [decimal]0.03
}

# Small known arithmetic test required by the analytical policy.
if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }

# Load the corrected refute-stage schedules without retyping their drivers.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

function Get-ConsensusPeriod {
    param([int]$Period)
    if ($Period -eq 1) {
        [decimal]$revenue = $consensusAnnual[2026].Revenue * $p1Days2026 / $days2026 +
            $consensusAnnual[2027].Revenue * $p1Days2027 / $days2027
        [decimal]$netIncome = $consensusAnnual[2026].NetIncome * $p1Days2026 / $days2026 +
            $consensusAnnual[2027].NetIncome * $p1Days2027 / $days2027
        [datetime]$endDate = [datetime]'2027-11-11'
    } elseif ($Period -eq 2) {
        [decimal]$revenue = $consensusAnnual[2027].Revenue * $p2Days2027 / $days2027 +
            $consensusAnnual[2028].Revenue * $p2Days2028 / $days2028
        [decimal]$netIncome = $consensusAnnual[2027].NetIncome * $p2Days2027 / $days2027 +
            $consensusAnnual[2028].NetIncome * $p2Days2028 / $days2028
        [datetime]$endDate = [datetime]'2028-11-11'
    } else {
        throw "Unsupported consensus period $Period"
    }
    [pscustomobject]@{
        Period = $Period
        EndDate = $endDate
        Revenue = $revenue
        NetIncome = $netIncome
        EPS = $netIncome / $modelShares
    }
}

# Reconstruct O7 period income exactly from the refute-stage stated drivers.
function Get-O7Period {
    param([int]$Period)
    [decimal[]]$revenue = @([decimal]85000, [decimal]70000)
    [decimal[]]$margin = @([decimal]-0.08, [decimal]-0.15)
    [decimal[]]$openingDebt = @([decimal]5968, [decimal]2968)
    [decimal]$fundingCost = [decimal]167.163
    [decimal]$interestRate = [decimal]0.05
    [decimal]$netIncome = $revenue[$Period - 1] * $margin[$Period - 1] - $fundingCost -
        $openingDebt[$Period - 1] * $interestRate
    [pscustomobject]@{ Revenue = $revenue[$Period - 1]; NetIncome = $netIncome }
}

function Get-ModelPeriod {
    param([int]$Period)
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    $outcomeRows = @()
    foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
        $entry = $audit | Where-Object { $_.ID -eq $id }
        $row = $entry.Final.Rows | Where-Object { $_.Period -eq $Period }
        $outcomeRows += [pscustomobject]@{ ID = $id; Revenue = [decimal]$row.Revenue; NetIncome = [decimal]$row.NI }
    }
    $o7 = Get-O7Period -Period $Period
    $outcomeRows += [pscustomobject]@{ ID = 'O7'; Revenue = [decimal]$o7.Revenue; NetIncome = [decimal]$o7.NetIncome }
    foreach ($row in $outcomeRows) {
        $weightedRevenue += $row.Revenue * $probability[$row.ID]
        $weightedNetIncome += $row.NetIncome * $probability[$row.ID]
    }
    $o5 = $outcomeRows | Where-Object { $_.ID -eq 'O5' }
    [pscustomobject]@{
        Period = $Period
        WeightedRevenue = $weightedRevenue
        WeightedNetIncome = $weightedNetIncome
        WeightedEPS = $weightedNetIncome / $modelShares
        O5Revenue = [decimal]$o5.Revenue
        O5NetIncome = [decimal]$o5.NetIncome
        O5EPS = [decimal]$o5.NetIncome / $modelShares
        O5NetMargin = [decimal]$o5.NetIncome / [decimal]$o5.Revenue
    }
}

$consensus = @(Get-ConsensusPeriod 1; Get-ConsensusPeriod 2)
$model = @(Get-ModelPeriod 1; Get-ModelPeriod 2)

$gaps = @()
foreach ($period in 1..2) {
    $c = $consensus | Where-Object { $_.Period -eq $period }
    $m = $model | Where-Object { $_.Period -eq $period }
    [decimal]$gap = $c.NetIncome - $m.O5NetIncome
    [decimal]$scale = ($c.Revenue - $m.O5Revenue) * $m.O5NetMargin
    # No separately disclosed basis forecast exists in the aggregator. Zero here means
    # "none separately identified"; the residual therefore includes any hidden basis difference.
    [decimal]$identifiedBasis = 0
    [decimal]$marginResidual = $gap - $identifiedBasis - $scale
    if ([math]::Abs([double]($gap - $identifiedBasis - $scale - $marginResidual)) -gt 0.000000001) {
        throw "Gap split failed for period $period"
    }
    $gaps += [pscustomobject]@{
        Period = $period
        Gap = $gap
        IdentifiedBasis = $identifiedBasis
        Scale = $scale
        MarginResidual = $marginResidual
    }
}

# Mechanical share-count diagnostic. This is not applied: 3,953m includes unearned
# restricted shares, whereas the model uses Tesla's Q3 GAAP diluted count of 3,541m.
$correctedValues = @{
    O1 = [decimal]'30.035176'
    O2 = [decimal]'98.031462'
    O3 = [decimal]'70.642415'
    O4 = [decimal]'46.972214'
    O5 = [decimal]'31.807280'
    O6 = [decimal]'10.053347'
    O7 = [decimal]0
}
$shareDiagnostic = @()
[decimal]$weightedOld = 0
[decimal]$weightedNew = 0
foreach ($id in @('O1','O2','O3','O4','O5','O6','O7')) {
    [decimal]$old = $correctedValues[$id]
    [decimal]$new = $old * $modelShares / $outsideOutstandingShares
    [decimal]$effect = $new - $old
    $weightedOld += $old * $probability[$id]
    $weightedNew += $new * $probability[$id]
    $shareDiagnostic += [pscustomobject]@{ ID = $id; Model = $old; At3953 = $new; Effect = $effect }
}

[decimal]$probabilitySum = 0
foreach ($id in $probability.Keys) { $probabilitySum += $probability[$id] }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probability total is $probabilitySum"
}

Write-Output 'CONSENSUS REBASE (USD millions except EPS)'
foreach ($c in $consensus) {
    Write-Output ('P{0} end={1:yyyy-MM-dd} Revenue={2:N6} NetIncome={3:N6} EPS={4:N6}' -f $c.Period,$c.EndDate,$c.Revenue,$c.NetIncome,$c.EPS)
}
Write-Output 'MODEL COMPARISON (USD millions except EPS)'
foreach ($m in $model) {
    Write-Output ('P{0} Weighted Revenue={1:N6} NI={2:N6} EPS={3:N6}; O5 Revenue={4:N6} NI={5:N6} EPS={6:N6} margin={7:P6}' -f $m.Period,$m.WeightedRevenue,$m.WeightedNetIncome,$m.WeightedEPS,$m.O5Revenue,$m.O5NetIncome,$m.O5EPS,$m.O5NetMargin)
}
Write-Output 'NET-INCOME GAP: consensus minus O5 (USD millions)'
foreach ($gapRow in $gaps) {
    Write-Output ('P{0} Gap={1:N6} IdentifiedBasis={2:N6} Scale={3:N6} MarginResidual={4:N6} Check={5:N6}' -f $gapRow.Period,$gapRow.Gap,$gapRow.IdentifiedBasis,$gapRow.Scale,$gapRow.MarginResidual,($gapRow.IdentifiedBasis+$gapRow.Scale+$gapRow.MarginResidual))
}
Write-Output 'REJECTED 3,953m SHARE-DENOMINATOR DIAGNOSTIC (USD/share)'
foreach ($s in $shareDiagnostic) {
    Write-Output ('{0} Model={1:N6} At3953={2:N6} Effect={3:N6}' -f $s.ID,$s.Model,$s.At3953,$s.Effect)
}
Write-Output ('Weighted Model={0:N6} At3953={1:N6} Effect={2:N6}; Probability={3:N12}' -f $weightedOld,$weightedNew,($weightedNew-$weightedOld),$probabilitySum)
