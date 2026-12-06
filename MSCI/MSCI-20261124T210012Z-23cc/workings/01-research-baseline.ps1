# MSCI research-stage financial reconstruction
# Units are USD millions except per-share, share-count and ratio data.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----------------------------- Inputs ---------------------------------------
# Audited fiscal-year data: MSCI 2025 Form 10-K, pp. 64 and 67.
$fy = [ordered]@{
    '2025' = [ordered]@{
        Revenue = [decimal]3134.459; OperatingIncome = [decimal]1713.567; NetIncome = [decimal]1202.305
        IntangibleAmortization = [decimal]169.480; PpeDepreciationAmortization = [decimal]23.405
        Capex = [decimal]39.319; CapitalizedSoftware = [decimal]90.542; Acquisitions = [decimal]0
        Sbc = [decimal]111.343; Cfo = [decimal]1588.446
        # Signed cash-flow contributions from selected operating current accounts.
        Ar = [decimal](-164.236); Prepaids = [decimal](-7.591); Ap = [decimal]0.559
        AccruedComp = [decimal]20.612; OtherAccrued = [decimal]61.599; DeferredRevenue = [decimal]96.426
    }
    '2024' = [ordered]@{
        Revenue = [decimal]2856.128; OperatingIncome = [decimal]1528.518; NetIncome = [decimal]1109.128
        IntangibleAmortization = [decimal]164.037; PpeDepreciationAmortization = [decimal]16.978
        Capex = [decimal]33.762; CapitalizedSoftware = [decimal]81.356; Acquisitions = [decimal]27.467
        Sbc = [decimal]95.204; Cfo = [decimal]1501.627
        Ar = [decimal]10.226; Prepaids = [decimal](-9.622); Ap = [decimal]4.963
        AccruedComp = [decimal]6.445; OtherAccrued = [decimal]9.589; DeferredRevenue = [decimal]46.060
    }
    '2023' = [ordered]@{
        Revenue = [decimal]2528.920; OperatingIncome = [decimal]1384.609; NetIncome = [decimal]1148.592
        IntangibleAmortization = [decimal]114.429; PpeDepreciationAmortization = [decimal]21.009
        Capex = [decimal]22.757; CapitalizedSoftware = [decimal]68.094; Acquisitions = [decimal]727.342
        Sbc = [decimal]71.653; Cfo = [decimal]1236.029
        Ar = [decimal](-149.529); Prepaids = [decimal]1.564; Ap = [decimal](-6.044)
        AccruedComp = [decimal]23.218; OtherAccrued = [decimal]3.536; DeferredRevenue = [decimal]171.968
    }
}

# Unaudited year-to-date data: MSCI Q3 2026 Form 10-Q, pp. 5 and 9.
$ytd2026 = [ordered]@{
    Revenue = [decimal]2609.8; OperatingIncome = [decimal]1446.5; NetIncome = [decimal]1099.0
    IntangibleAmortization = [decimal]130.9; PpeDepreciationAmortization = [decimal]18.6
    Capex = [decimal]27.2; CapitalizedSoftware = [decimal]96.7; Acquisitions = [decimal]174.7
    Sbc = [decimal]100.6; Cfo = [decimal]1113.7
    Ar = [decimal]126.8; Prepaids = [decimal](-12.1); Ap = [decimal](-9.5)
    AccruedComp = [decimal](-23.5); OtherAccrued = [decimal](-14.0); DeferredRevenue = [decimal](-200.4)
    InterestExpense = [decimal]214.9
}
$ytd2025 = [ordered]@{
    Revenue = [decimal]2311.9; OperatingIncome = [decimal]1249.9; NetIncome = [decimal]917.6
    IntangibleAmortization = [decimal]128.6; PpeDepreciationAmortization = [decimal]15.9
    Capex = [decimal]26.9; CapitalizedSoftware = [decimal]66.7; Acquisitions = [decimal]0
    Sbc = [decimal]85.8; Cfo = [decimal]1087.3
    Ar = [decimal]79.3; Prepaids = [decimal](-1.0); Ap = [decimal]1.1
    AccruedComp = [decimal](-28.5); OtherAccrued = [decimal]27.3; DeferredRevenue = [decimal](-162.3)
    InterestExpense = [decimal]146.3
}

$fy2025InterestExpense = [decimal]209.889
$cash = [decimal]261.0
$debtPrincipal = [decimal]6760.0
$debtCarryingValue = [decimal]6716.9
$latestDilutedWeightedShares = [decimal]72.3
$latestActualShares = [decimal]71.5
$clients2025 = [decimal]6800
$blackRockRevenueShare2025 = [decimal]0.108
$reportedLeverageRatio = [decimal]2.90

# Segment inputs: FY 2025 audited; YTD 2026/2025 unaudited. Profit is the CODM's
# reported segment measure (Adjusted EBITDA), not GAAP segment operating income.
$segments = [ordered]@{
    'Index' = [ordered]@{ FY25Revenue=[decimal]1786.808; FY24Revenue=[decimal]1596.145; FY25Profit=[decimal]1366.008; Ytd26Revenue=[decimal]1539.9; Ytd25Revenue=[decimal]1307.7; Ytd26Profit=[decimal]1185.4; Ytd25Profit=[decimal]992.0 }
    'Analytics' = [ordered]@{ FY25Revenue=[decimal]714.397; FY24Revenue=[decimal]675.089; FY25Profit=[decimal]342.530; Ytd26Revenue=[decimal]570.4; Ytd25Revenue=[decimal]532.1; Ytd26Profit=[decimal]256.5; Ytd25Profit=[decimal]258.7 }
    'Sustainability and Climate' = [ordered]@{ FY25Revenue=[decimal]353.915; FY24Revenue=[decimal]326.601; FY25Profit=[decimal]128.477; Ytd26Revenue=[decimal]277.5; Ytd25Revenue=[decimal]263.6; Ytd26Profit=[decimal]106.8; Ytd25Profit=[decimal]90.2 }
    'All Other - Private Assets' = [ordered]@{ FY25Revenue=[decimal]279.339; FY24Revenue=[decimal]258.293; FY25Profit=[decimal]69.437; Ytd26Revenue=[decimal]222.0; Ytd25Revenue=[decimal]208.5; Ytd26Profit=[decimal]49.3; Ytd25Profit=[decimal]53.5 }
}

# Clearly identified unusual items. The 20% tax rate used for the investee loss
# and acquisition-cost normalization is an explicit judgment, not a sourced fact.
$taxRestructuringExpense2025 = [decimal]38.124
$taxRestructuringBenefit2026 = [decimal]88.0
$lossOnInvestee2025 = [decimal]11.768
$acquisitionCostsYtd2026 = [decimal]2.0
$normalizationTaxRateJudgment = [decimal]0.20

# --------------------------- Calculations -----------------------------------
function Get-Ttm([decimal]$fullYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fullYear + $currentYtd - $priorYtd
}

function Get-WorkingCapitalCashEffect($period) {
    return [decimal]$period.Ar + [decimal]$period.Prepaids + [decimal]$period.Ap +
        [decimal]$period.AccruedComp + [decimal]$period.OtherAccrued + [decimal]$period.DeferredRevenue
}

# Required small decimal/repeated-multiplication check. 1.10 squared must be 1.21.
[decimal]$knownCheck = 1
foreach ($i in 1..2) { $knownCheck *= [decimal]1.10 }
if ($knownCheck -ne [decimal]1.21) { throw "Decimal arithmetic check failed: $knownCheck" }

$metrics = 'Revenue','OperatingIncome','NetIncome','IntangibleAmortization','PpeDepreciationAmortization','Capex','CapitalizedSoftware','Acquisitions','Sbc','Cfo'
$ttm = [ordered]@{}
foreach ($metric in $metrics) {
    $ttm[$metric] = Get-Ttm ([decimal]$fy['2025'][$metric]) ([decimal]$ytd2026[$metric]) ([decimal]$ytd2025[$metric])
}
$ttm['DA'] = [decimal]$ttm.IntangibleAmortization + [decimal]$ttm.PpeDepreciationAmortization

foreach ($year in $fy.Keys) {
    $fy[$year]['DA'] = [decimal]$fy[$year].IntangibleAmortization + [decimal]$fy[$year].PpeDepreciationAmortization
    $fy[$year]['WorkingCapitalInvestment'] = -(Get-WorkingCapitalCashEffect $fy[$year])
    $fy[$year]['OtherReinvestment'] = [decimal]$fy[$year].CapitalizedSoftware + [decimal]$fy[$year].Acquisitions
    $fy[$year]['FcfAfterPpeAndSoftware'] = [decimal]$fy[$year].Cfo - [decimal]$fy[$year].Capex - [decimal]$fy[$year].CapitalizedSoftware
}

$ttmWcCashEffect = (Get-WorkingCapitalCashEffect $fy['2025']) + (Get-WorkingCapitalCashEffect $ytd2026) - (Get-WorkingCapitalCashEffect $ytd2025)
$ttm['WorkingCapitalInvestment'] = -$ttmWcCashEffect
$ttm['OtherReinvestment'] = [decimal]$ttm.CapitalizedSoftware + [decimal]$ttm.Acquisitions
$ttm['FcfAfterPpeAndSoftware'] = [decimal]$ttm.Cfo - [decimal]$ttm.Capex - [decimal]$ttm.CapitalizedSoftware
$ttm['FcfAfterPpeSoftwareAndAcquisitions'] = [decimal]$ttm.FcfAfterPpeAndSoftware - [decimal]$ttm.Acquisitions
$ttm['InterestExpense'] = Get-Ttm $fy2025InterestExpense $ytd2026.InterestExpense $ytd2025.InterestExpense

$netDebtPrincipal = $debtPrincipal - $cash
$operatingInterestCoverage = [decimal]$ttm.OperatingIncome / [decimal]$ttm.InterestExpense
$blackRockRevenue2025 = [decimal]$fy['2025'].Revenue * $blackRockRevenueShare2025
$revenuePerClient2025 = [decimal]$fy['2025'].Revenue / $clients2025
$operatingExpensePerClient2025 = ([decimal]$fy['2025'].Revenue - [decimal]$fy['2025'].OperatingIncome) / $clients2025
$revenuePerNonBlackRockClient2025 = ([decimal]$fy['2025'].Revenue - $blackRockRevenue2025) / ($clients2025 - [decimal]1)

$normalizedTtmNetIncome = [decimal]$ttm.NetIncome + $taxRestructuringExpense2025 - $taxRestructuringBenefit2026 +
    ($lossOnInvestee2025 * ([decimal]1 - $normalizationTaxRateJudgment)) +
    ($acquisitionCostsYtd2026 * ([decimal]1 - $normalizationTaxRateJudgment))

# ----------------------------- Output ---------------------------------------
"Known decimal/repeated-multiplication check: $knownCheck"
""
"Baseline (USD millions)"
$baselineRows = foreach ($line in 'Revenue','OperatingIncome','NetIncome','DA','Capex','WorkingCapitalInvestment','Sbc','OtherReinvestment','CapitalizedSoftware','Acquisitions','Cfo','FcfAfterPpeAndSoftware') {
    [pscustomobject]@{
        Line = $line
        TTM = [decimal]$ttm[$line]
        FY2025 = [decimal]$fy['2025'][$line]
        FY2024 = [decimal]$fy['2024'][$line]
        FY2023 = [decimal]$fy['2023'][$line]
    }
}
$baselineRows | Format-Table -AutoSize

"Segment reconstruction (USD millions)"
$segmentRows = foreach ($name in $segments.Keys) {
    $s = $segments[$name]
    [decimal]$ttmRevenue = Get-Ttm $s.FY25Revenue $s.Ytd26Revenue $s.Ytd25Revenue
    [decimal]$ttmProfit = Get-Ttm $s.FY25Profit $s.Ytd26Profit $s.Ytd25Profit
    [pscustomobject]@{
        Segment = $name
        TTMRevenue = $ttmRevenue
        TTMAdjustedEbitda = $ttmProfit
        TTMAdjustedEbitdaMarginPct = [decimal]100 * $ttmProfit / $ttmRevenue
        FY2025Revenue = $s.FY25Revenue
        FY2024Revenue = $s.FY24Revenue
        FY2025AdjustedEbitda = $s.FY25Profit
    }
}
$segmentRows | Format-Table -AutoSize

"Other derived facts"
[pscustomobject]@{
    TtmFcfAfterPpeSoftware = $ttm.FcfAfterPpeAndSoftware
    TtmFcfAfterPpeSoftwareAcquisitions = $ttm.FcfAfterPpeSoftwareAndAcquisitions
    DebtPrincipal = $debtPrincipal
    DebtCarryingValue = $debtCarryingValue
    Cash = $cash
    NetDebtPrincipal = $netDebtPrincipal
    ReportedCovenantLeverage = $reportedLeverageRatio
    TtmOperatingIncomeToInterest = $operatingInterestCoverage
    LatestDilutedWeightedShares = $latestDilutedWeightedShares
    LatestActualShares = $latestActualShares
    RevenuePerAggregatedClient2025 = $revenuePerClient2025
    OperatingExpensePerAggregatedClient2025 = $operatingExpensePerClient2025
    BlackRockRevenue2025 = $blackRockRevenue2025
    RevenuePerOtherAggregatedClient2025 = $revenuePerNonBlackRockClient2025
    IllustrativeNormalizedTtmNetIncome = $normalizedTtmNetIncome
} | Format-List

"Working-capital investment definition: negative of the cash-flow-statement contributions from A/R, prepaid and other current assets, A/P, accrued compensation, other accrued liabilities, and deferred revenue. Positive means cash invested/used; negative means a cash source. Income taxes, non-current accounts, and lease liabilities are excluded."
"Other reinvestment definition: capitalized software plus cash business acquisitions, net of cash acquired. PP&E capex is shown separately."
"Illustrative normalized TTM net income removes the 2025/2026 restructuring-tax effects and adds back the after-tax investee loss and acquisition costs at a judgmental 20% tax rate; it does not add back acquired-intangible amortization."
