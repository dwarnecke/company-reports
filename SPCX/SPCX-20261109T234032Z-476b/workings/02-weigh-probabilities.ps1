$ErrorActionPreference = 'Stop'

# Valuation date and period convention
$valuationDate = [datetime]'2026-11-09'

# TTM baseline inputs, USD millions
$ttmRevenue = [decimal]32043
$ttmNetIncomeCommon = [decimal]-3431
$ttmDA = [decimal]10851
$ttmCapex = [decimal]54960
$ttmWorkingCapitalInvestment = [decimal]-2009
$ttmOtherReinvestment = [decimal]866
$ttmNetBorrowing = [decimal]16253

# Nine-month 2026 segment inputs, USD millions
$segments = @(
    [pscustomobject]@{ Segment = 'Space'; Revenue = [decimal]3348; OperatingIncome = [decimal]-1211; DA = [decimal]509; Capex = [decimal]3832 },
    [pscustomobject]@{ Segment = 'Connectivity'; Revenue = [decimal]12796; OperatingIncome = [decimal]5211; DA = [decimal]2574; Capex = [decimal]4242 },
    [pscustomobject]@{ Segment = 'Solutions and Infrastructure'; Revenue = [decimal]10939; OperatingIncome = [decimal]-3295; DA = [decimal]5851; Capex = [decimal]39995 }
)

# Subjective unconditional probabilities set from the evidence; not empirical frequencies.
$outcomes = @(
    [pscustomobject]@{ ID = 'O1'; Name = 'Orbital platform'; Probability = [decimal]'0.18'; EarlyMarginLow = [decimal]-70; EarlyMarginHigh = [decimal]-20; P10MarginLow = [decimal]20; P10MarginHigh = [decimal]30 },
    [pscustomobject]@{ ID = 'O2'; Name = 'Terrestrial platform'; Probability = [decimal]'0.37'; EarlyMarginLow = [decimal]-60; EarlyMarginHigh = [decimal]-10; P10MarginLow = [decimal]15; P10MarginHigh = [decimal]25 },
    [pscustomobject]@{ ID = 'O3'; Name = 'Connectivity core'; Probability = [decimal]'0.26'; EarlyMarginLow = [decimal]-40; EarlyMarginHigh = [decimal]-10; P10MarginLow = [decimal]15; P10MarginHigh = [decimal]25 },
    [pscustomobject]@{ ID = 'O4'; Name = 'Capital trap'; Probability = [decimal]'0.15'; EarlyMarginLow = [decimal]-70; EarlyMarginHigh = [decimal]-20; P10MarginLow = [decimal]-15; P10MarginHigh = [decimal]5 },
    [pscustomobject]@{ ID = 'O5'; Name = 'Restructuring'; Probability = [decimal]'0.04'; EarlyMarginLow = [decimal]-100; EarlyMarginHigh = [decimal]-50; P10MarginLow = $null; P10MarginHigh = $null }
)

Write-Output 'DECIMAL TEST'
Write-Output ('2 + 3 = {0}' -f ([decimal]2 + [decimal]3))

Write-Output "`nFORECAST PERIOD ENDS"
1..10 | ForEach-Object {
    Write-Output ('P{0}: {1:yyyy-MM-dd}' -f $_, $valuationDate.AddYears($_))
}

Write-Output "`nBASELINE OWNER-CASH-FLOW MARGINS"
$ownerCashBeforeNetBorrowing = $ttmNetIncomeCommon + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment
$ownerCashAfterNetBorrowing = $ownerCashBeforeNetBorrowing + $ttmNetBorrowing
Write-Output ('Before net borrowing: {0} + {1} - {2} - ({3}) - {4} = {5}; margin={6:N3}%' -f $ttmNetIncomeCommon, $ttmDA, $ttmCapex, $ttmWorkingCapitalInvestment, $ttmOtherReinvestment, $ownerCashBeforeNetBorrowing, ([decimal]100 * $ownerCashBeforeNetBorrowing / $ttmRevenue))
Write-Output ('After net borrowing: {0} + {1} = {2}; margin={3:N3}%' -f $ownerCashBeforeNetBorrowing, $ttmNetBorrowing, $ownerCashAfterNetBorrowing, ([decimal]100 * $ownerCashAfterNetBorrowing / $ttmRevenue))

Write-Output "`nNINE-MONTH SEGMENT CAPITAL-CASH PROXIES"
Write-Output 'Proxy = operating income + D&A - capex; it excludes tax, working capital, other reinvestment, and net borrowing.'
foreach ($segment in $segments) {
    $proxy = $segment.OperatingIncome + $segment.DA - $segment.Capex
    $margin = [decimal]100 * $proxy / $segment.Revenue
    Write-Output ('{0}: {1} + {2} - {3} = {4}; margin={5:N3}%' -f $segment.Segment, $segment.OperatingIncome, $segment.DA, $segment.Capex, $proxy, $margin)
}

Write-Output "`nOUTCOME PROBABILITY CHECK"
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    if ($null -eq $outcome.P10MarginLow) {
        Write-Output ('{0} {1}: {2:P2}; owner-cash margin P1-P3 {3}% to {4}%, P10 not meaningful after restructuring' -f $outcome.ID, $outcome.Name, $outcome.Probability, $outcome.EarlyMarginLow, $outcome.EarlyMarginHigh)
    }
    else {
        Write-Output ('{0} {1}: {2:P2}; owner-cash margin P1-P3 {3}% to {4}%, P10 {5}% to {6}%' -f $outcome.ID, $outcome.Name, $outcome.Probability, $outcome.EarlyMarginLow, $outcome.EarlyMarginHigh, $outcome.P10MarginLow, $outcome.P10MarginHigh)
    }
}
Write-Output ('Probability sum = {0:N12}' -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw 'Outcome probabilities do not sum to one within 1e-9.'
}
