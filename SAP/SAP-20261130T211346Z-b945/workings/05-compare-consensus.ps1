$ErrorActionPreference = 'Stop'
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

# November 30, 2026 capture of MarketScreener's annual and quarterly income statements, EUR million.
$marketRevenueFy27 = [decimal]45322
$marketRevenueFy28 = [decimal]50864
$marketRevenueQ426 = [decimal]10764
$marketRevenueQ427 = [decimal]11934
$marketRevenueQ128ToQ328 = [decimal[]](11814, 12191, 12719)
$marketIncomeFy27 = [decimal]9451
$marketIncomeFy28 = [decimal]11133
$marketIncomeQ426 = [decimal]2180
$marketIncomeQ427 = [decimal]2592
$marketIncomeQ128ToQ328 = [decimal[]](2545, 2557, 2774)

# SAP Investor Relations / Visible Alpha, November 10, 2026. Revenue and licenses in EUR million.
$visibleRevenueFy26 = [decimal]40454
$filedRevenueYtd26 = [decimal]29703
$visibleRevenueFy27 = [decimal]45226
$visibleRevenueFy28 = [decimal]50513
$visibleQuarterRevenue = [decimal]10749
$visibleLicensesFy26 = [decimal]733
$filedLicensesYtd26 = [decimal]395
$visibleLicensesFy27 = [decimal]533
$visibleLicensesFy28 = [decimal]400
$visibleQuarterEps = [decimal]1.93
$visibleEpsFy27 = [decimal]8.39
$visibleEpsFy28 = [decimal]9.77

function Get-NovemberYear([decimal]$calendarYear, [decimal]$priorDecember, [decimal]$currentDecember) {
    return $calendarYear + $priorDecember - $currentDecember
}

if ((Get-NovemberYear ([decimal]120) ([decimal]3) ([decimal]10)) -ne [decimal]113) {
    throw 'Known calendar rebasing check failed.'
}

$marketRevenueQ428 = $marketRevenueFy28 - $marketRevenueQ128ToQ328[0] - $marketRevenueQ128ToQ328[1] - $marketRevenueQ128ToQ328[2]
$marketIncomeQ428 = $marketIncomeFy28 - $marketIncomeQ128ToQ328[0] - $marketIncomeQ128ToQ328[1] - $marketIncomeQ128ToQ328[2]
$marketRevenue = @(
    (Get-NovemberYear $marketRevenueFy27 ($marketRevenueQ426 / 3) ($marketRevenueQ427 / 3))
    (Get-NovemberYear $marketRevenueFy28 ($marketRevenueQ427 / 3) ($marketRevenueQ428 / 3))
)
$marketIncome = @(
    (Get-NovemberYear $marketIncomeFy27 ($marketIncomeQ426 / 3) ($marketIncomeQ427 / 3))
    (Get-NovemberYear $marketIncomeFy28 ($marketIncomeQ427 / 3) ($marketIncomeQ428 / 3))
)

# The IR page's quarterly heading is ambiguous. Use fiscal year less filed nine months
# for Q4 revenue and its license component.
$visibleRevenueQ426 = $visibleRevenueFy26 - $filedRevenueYtd26
$visibleLicensesQ426 = $visibleLicensesFy26 - $filedLicensesYtd26
$visibleDec26 = $visibleRevenueQ426 / 3 + $visibleLicensesQ426 / 6
$visibleDec27 = $visibleRevenueFy27 / 12 + $visibleLicensesFy27 / 6
$visibleDec28 = $visibleRevenueFy28 / 12 + $visibleLicensesFy28 / 6
$visibleRevenue = @(
    (Get-NovemberYear $visibleRevenueFy27 $visibleDec26 $visibleDec27)
    (Get-NovemberYear $visibleRevenueFy28 $visibleDec27 $visibleDec28)
)
# These basic, non-IFRS EPS diagnostics retain the publisher's implicit basic share basis.
$visibleEps = @(
    (Get-NovemberYear $visibleEpsFy27 ($visibleQuarterEps / 3) ($visibleEpsFy27 / 12))
    (Get-NovemberYear $visibleEpsFy28 ($visibleEpsFy27 / 12) ($visibleEpsFy28 / 12))
)

$weightedRevenue = [decimal[]](0, 0)
$weightedIncome = [decimal[]](0, 0)
foreach ($id in $cases.Keys) {
    if ($id -eq 'E') { continue }
    $forecast = Forecast $cases[$id] $discount $excess $false $false
    $probability = [decimal]$cases[$id].Probability
    if ($id -eq 'A') { $base = $forecast.Audit }
    for ($i = 0; $i -lt 2; $i++) {
        $weightedRevenue[$i] += $probability * $forecast.Audit[$i].Revenue
        $weightedIncome[$i] += $probability * $forecast.Audit[$i].CommonIncome
    }
}

$formatRows = @()
for ($i = 0; $i -lt 2; $i++) {
    $marketIncomeGap = ($marketIncome[$i] - $base[$i].CommonIncome) * $fx
    $baseMargin = $base[$i].CommonIncome / $base[$i].Revenue
    $marketScale = ($marketRevenue[$i] - $base[$i].Revenue) * $fx * $baseMargin
    $marketBasisAndMargin = $marketIncomeGap - $marketScale
    $formatRows += [PSCustomObject]@{
        Period = $i + 1
        VisibleRevenueUsdM = $visibleRevenue[$i] * $fx
        VisibleEpsPublisherBasisUsd = $visibleEps[$i] * $fx
        MarketRevenueUsdM = $marketRevenue[$i] * $fx
        MarketIncomeUsdM = $marketIncome[$i] * $fx
        MarketEpsModelSharesUsd = $marketIncome[$i] * $fx / $shares
        WeightedRevenueUsdM = $weightedRevenue[$i] * $fx
        WeightedIncomeUsdM = $weightedIncome[$i] * $fx
        WeightedEpsUsd = $weightedIncome[$i] * $fx / $shares
        BaseRevenueUsdM = $base[$i].Revenue * $fx
        BaseIncomeUsdM = $base[$i].CommonIncome * $fx
        BaseEpsUsd = $base[$i].CommonIncome * $fx / $shares
        BaseNetMargin = $baseMargin
        MarketIncomeGapUsdM = $marketIncomeGap
        MarketScaleUsdM = $marketScale
        MarketBasisPlusMarginUsdM = $marketBasisAndMargin
    }
}

'MarketScreener implied Q4 2028 in EUR million. Revenue {0}, net income {1}' -f $marketRevenueQ428, $marketIncomeQ428
'Visible Alpha implied Q4 2026 revenue in EUR million {0}, shown quarterly figure {1}' -f $visibleRevenueQ426, $visibleQuarterRevenue
$formatRows | Format-List
