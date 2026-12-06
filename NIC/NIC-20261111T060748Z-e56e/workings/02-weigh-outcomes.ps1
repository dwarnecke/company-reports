$ErrorActionPreference = 'Stop'

# Nicolet Bankshares (NIC) - Weigh-stage reproducible calculations
# Valuation date: 2026-11-11
# Units are USD millions unless stated otherwise.

# Decimal arithmetic smoke test required by the analytical policy.
$smoke = [decimal]10 + [decimal]20 / [decimal]2
if ($smoke -ne [decimal]20) { throw 'Decimal arithmetic smoke test failed.' }

# Latest-quarter operating benchmark (3Q26 earnings release).
$q3NetInterestIncome = [decimal]142.230
$q3NoninterestIncome = [decimal]32.200
$q3CoreNetIncome = [decimal]67.790
$q3PurchaseAccretionPretax = [decimal]7.876
$taxRate = [decimal]0.215

# Merger assumptions in the October 2025 merger presentation/proxy.
$annualPretaxCostSaves = [decimal]38.0
$annualPretaxDurbin = [decimal]8.5
$transactionCreditMark = [decimal]73.0

$q3Revenue = $q3NetInterestIncome + $q3NoninterestIncome
$q3CoreMargin = $q3CoreNetIncome / $q3Revenue
$q3AccretionAfterTax = $q3PurchaseAccretionPretax * ([decimal]1 - $taxRate)
$q3CoreExAccretion = $q3CoreNetIncome - $q3AccretionAfterTax
$q3CoreExAccretionMargin = $q3CoreExAccretion / $q3Revenue
$annualDurbinAfterTax = $annualPretaxDurbin * ([decimal]1 - $taxRate)
$quarterlyDurbinAfterTax = $annualDurbinAfterTax / [decimal]4
$q3CoreExAccretionAndDurbin = $q3CoreExAccretion - $quarterlyDurbinAfterTax
$q3CoreExAccretionAndDurbinMargin = $q3CoreExAccretionAndDurbin / $q3Revenue
$annualCostSavesAfterTax = $annualPretaxCostSaves * ([decimal]1 - $taxRate)

# Outcome probabilities are unconditional subjective judgments.
$probabilities = [ordered]@{
    O1_PlatformCompounding = [decimal]0.33
    O2_MatureRegional = [decimal]0.45
    O3_FranchiseErosion = [decimal]0.12
    O4_CreditImpairment = [decimal]0.08
    O5_RecapResolution = [decimal]0.02
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

# Twelve-month forecast periods counted from the valuation date.
$valuationDate = [datetime]'2026-11-11'
$periodEnds = 1..10 | ForEach-Object {
    [pscustomobject]@{ Period = $_; EndDate = $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }
}

Write-Output 'DECIMAL SMOKE TEST'
Write-Output $smoke
Write-Output ''
Write-Output 'LATEST-QUARTER NORMALIZED BENCHMARK'
[pscustomobject]@{
    Q3Revenue = [math]::Round($q3Revenue, 3)
    Q3CoreNetIncome = [math]::Round($q3CoreNetIncome, 3)
    Q3CoreNetIncomeMarginPct = [math]::Round($q3CoreMargin * 100, 3)
    Q3PurchaseAccretionAfterTax = [math]::Round($q3AccretionAfterTax, 3)
    Q3CoreExAccretion = [math]::Round($q3CoreExAccretion, 3)
    Q3CoreExAccretionMarginPct = [math]::Round($q3CoreExAccretionMargin * 100, 3)
    AnnualDurbinAfterTax = [math]::Round($annualDurbinAfterTax, 3)
    Q3CoreExAccretionAndFullDurbin = [math]::Round($q3CoreExAccretionAndDurbin, 3)
    Q3CoreExAccretionAndFullDurbinMarginPct = [math]::Round($q3CoreExAccretionAndDurbinMargin * 100, 3)
    AnnualCostSavesAfterTax = [math]::Round($annualCostSavesAfterTax, 3)
    TransactionCreditMark = $transactionCreditMark
} | Format-List

Write-Output 'PROBABILITY CHECK'
$probabilities.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{ Outcome = $_.Key; Probability = $_.Value }
} | Format-Table -AutoSize
Write-Output "Sum = $probabilitySum"

Write-Output ''
Write-Output 'FORECAST PERIOD ENDS'
$periodEnds | Format-Table -AutoSize
