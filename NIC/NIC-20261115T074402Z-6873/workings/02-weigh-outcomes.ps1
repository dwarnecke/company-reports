# Nicolet Bankshares (NIC) - Stage 02 Weigh calculations
# All dollar inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Baseline inputs from the 2026 Q3 Form 10-Q and the research-stage bridge.
[decimal]$ttmRevenue = 591.019
[decimal]$periodEndTangibleAssets = 14105.149
[decimal]$periodEndTangibleCommonEquityRatio = 0.0904
[decimal]$subordinatedDebt = 92.750
[decimal]$potentialProblemLoans = 184.000
[decimal]$periodEndLoans = 10882.410
[decimal]$estimatedUninsuredDeposits = 3700.000
[decimal]$totalDeposits = 12596.635
[decimal]$disclosedLiquidityAvailability = 5457.000
[decimal]$annualDurbinPreTaxCost = 8.500
[decimal]$announcedAnnualPreTaxCostSaves = 38.000
[decimal]$q3ReportedNetInterestMargin = 0.0419
[decimal]$q3PurchaseAccountingAccretionMargin = 0.0023

# Owner-cash bridge judgments for a normalized year. Net income is already after
# interest and SBC expense, so SBC is not added back. Bank capital retained to
# support balance-sheet growth is "other identified reinvestment."
[decimal]$normalizedDaPctRevenue = 0.040
[decimal]$normalizedCapexPctRevenue = 0.030
[decimal]$normalizedWorkingCapitalInvestmentPctRevenue = 0.005

$outcomes = @(
    [pscustomobject]@{
        Id = 'O1'
        Name = 'Integration compounds'
        Probability = [decimal]0.28
        AssetGrowth = [decimal]0.05
        NetIncomeMargin = [decimal]0.36
        CapitalRestorationPctRevenue = [decimal]0
    },
    [pscustomobject]@{
        Id = 'O2'
        Name = 'Accretion normalizes'
        Probability = [decimal]0.46
        AssetGrowth = [decimal]0.04
        NetIncomeMargin = [decimal]0.32
        CapitalRestorationPctRevenue = [decimal]0
    },
    [pscustomobject]@{
        Id = 'O3'
        Name = 'Franchise leakage'
        Probability = [decimal]0.15
        AssetGrowth = [decimal]0.01
        NetIncomeMargin = [decimal]0.22
        CapitalRestorationPctRevenue = [decimal]0
    },
    [pscustomobject]@{
        Id = 'O4'
        Name = 'Credit retrenchment'
        Probability = [decimal]0.10
        AssetGrowth = [decimal]0
        NetIncomeMargin = [decimal]0.10
        CapitalRestorationPctRevenue = [decimal]0.08
    },
    [pscustomobject]@{
        Id = 'O5'
        Name = 'Resolution event'
        Probability = [decimal]0.01
        AssetGrowth = [decimal]0
        NetIncomeMargin = [decimal]-0.20
        CapitalRestorationPctRevenue = [decimal]0.20
    }
)

function Get-Pct([decimal]$value) {
    return ('{0:N2}%' -f ($value * [decimal]100))
}

[decimal]$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
}

[decimal]$probabilityTolerance = [decimal]0.000000001
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt [double]$probabilityTolerance) {
    throw "Outcome probabilities sum to $probabilitySum, not 1."
}

"Probability sum: {0:N9}" -f $probabilitySum
''
'Owner-cash point anchors (normalized or stress-year, not valuation schedules):'
'ID | NI margin | Capital growth retention / revenue | Capital restoration / revenue | Owner-cash margin'

foreach ($outcome in $outcomes) {
    # TCE retained = tangible assets * asset growth * current TCE ratio. Dividing by
    # current TTM revenue expresses this reinvestment as a revenue margin.
    [decimal]$growthCapitalRetention =
        ($periodEndTangibleAssets * $outcome.AssetGrowth * $periodEndTangibleCommonEquityRatio) / $ttmRevenue

    [decimal]$ownerCashMargin =
        $outcome.NetIncomeMargin +
        $normalizedDaPctRevenue -
        $normalizedCapexPctRevenue -
        $normalizedWorkingCapitalInvestmentPctRevenue -
        $growthCapitalRetention -
        $outcome.CapitalRestorationPctRevenue

    "{0} | {1} | {2} | {3} | {4}" -f
        $outcome.Id,
        (Get-Pct $outcome.NetIncomeMargin),
        (Get-Pct $growthCapitalRetention),
        (Get-Pct $outcome.CapitalRestorationPctRevenue),
        (Get-Pct $ownerCashMargin)
}

''
'Cross-checks and common financing items:'
"Announced annual pretax cost saves / TTM revenue: {0}" -f (Get-Pct ($announcedAnnualPreTaxCostSaves / $ttmRevenue))
"Annual Durbin pretax cost / TTM revenue: {0}" -f (Get-Pct ($annualDurbinPreTaxCost / $ttmRevenue))
"Cost saves less Durbin / TTM revenue: {0}" -f (Get-Pct (($announcedAnnualPreTaxCostSaves - $annualDurbinPreTaxCost) / $ttmRevenue))
"Q3 NIM less disclosed purchase-accounting accretion: {0}" -f (Get-Pct ($q3ReportedNetInterestMargin - $q3PurchaseAccountingAccretionMargin))
"Potential-problem loans / period-end loans: {0}" -f (Get-Pct ($potentialProblemLoans / $periodEndLoans))
"Estimated uninsured deposits / total deposits: {0}" -f (Get-Pct ($estimatedUninsuredDeposits / $totalDeposits))
"Disclosed liquidity availability / estimated uninsured deposits: {0}" -f (Get-Pct ($disclosedLiquidityAvailability / $estimatedUninsuredDeposits))
"One-time subordinated-debt redemption / TTM revenue: {0}" -f (Get-Pct ($subordinatedDebt / $ttmRevenue))

''
'Illustrative credit-retrenchment severity checks (judgments, not forecasts):'
foreach ($creditCost in @([decimal]100, [decimal]150, [decimal]200)) {
    [decimal]$pctLoans = $creditCost / $periodEndLoans
    [decimal]$pctPotentialProblem = $creditCost / $potentialProblemLoans
    "Cumulative provision/charge-off {0:N0}: {1} of loans; {2} of current potential-problem loans" -f
        $creditCost,
        (Get-Pct $pctLoans),
        (Get-Pct $pctPotentialProblem)
}
