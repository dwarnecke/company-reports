# TELUS Corporation (TU) weigh-stage calculations
# CAD millions except ratios, percentages, and per-share amounts.
# Primary-source inputs are cited in the weigh-stage document. This script
# reproduces derived amounts, probability checks, and scenario boundary math.

$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return ($numerator / $denominator) * (D '100') }
function F([decimal]$value, [int]$decimals = 2) { return $value.ToString("N$decimals", [Globalization.CultureInfo]::InvariantCulture) }
function Assert-Eq([string]$name, [decimal]$actual, [decimal]$expected) {
    if ($actual -ne $expected) { throw "$name failed: actual=$actual expected=$expected" }
}

# Required arithmetic sanity check.
$known = (D '2') + (D '3')
Assert-Eq 'Known 2 + 3 test' $known (D '5')
Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"

# Inherited research-stage baseline.
$ttmRevenue = D '20159'
$reportedOwnerCashFlow = D '-751'
$ttmImpairment = D '2935'
$ttmImpairmentTaxAdjustment = D '-234'
$ttmNetBorrowing = D '198'

# Impairment-only normalization. Restructuring is deliberately not added back
# because it has recurred. The tax adjustment is signed as in management's
# reconciliation: 2,935 - 234 = 2,701 after tax.
$afterTaxImpairment = $ttmImpairment + $ttmImpairmentTaxAdjustment
$impairmentOnlyOwnerCashFlow = $reportedOwnerCashFlow + $afterTaxImpairment
$impairmentOnlyOwnerCashBeforeBorrowing = $impairmentOnlyOwnerCashFlow - $ttmNetBorrowing

Write-Output ''
Write-Output 'Starting owner-cash benchmark'
Write-Output ("TTM revenue                                      {0}" -f (F $ttmRevenue))
Write-Output ("Reported mechanical owner cash flow              {0}" -f (F $reportedOwnerCashFlow))
Write-Output ("After-tax impairment normalization                {0}" -f (F $afterTaxImpairment))
Write-Output ("Impairment-only owner cash flow                   {0}" -f (F $impairmentOnlyOwnerCashFlow))
Write-Output ("Impairment-only policy owner-cash margin          {0}%" -f (F (Pct $impairmentOnlyOwnerCashFlow $ttmRevenue)))
Write-Output ("Before-net-borrowing owner-cash margin            {0}%" -f (F (Pct $impairmentOnlyOwnerCashBeforeBorrowing $ttmRevenue)))

# Transformation target: Q3 call described approximately 55% as EBITDA-
# enhancing and the remainder as capex efficiency. The calculation is a
# mechanical upper bound if all savings are incremental and persistent.
$cashSavingsTarget = D '900'
$ebitdaSavingsShare = D '0.55'
$capexSavingsShare = D '0.45'
$illustrativeCashTaxRate = D '0.25'
$ebitdaSavings = $cashSavingsTarget * $ebitdaSavingsShare
$capexSavings = $cashSavingsTarget * $capexSavingsShare
$afterTaxSavingsUplift = ($ebitdaSavings * ((D '1') - $illustrativeCashTaxRate)) + $capexSavings
$marginPointUplift = Pct $afterTaxSavingsUplift $ttmRevenue

Write-Output ''
Write-Output 'Transformation target mechanics (upper-bound diagnostic)'
Write-Output ("Annualized cash-savings target                   {0}" -f (F $cashSavingsTarget))
Write-Output ("EBITDA-enhancing portion (55%)                   {0}" -f (F $ebitdaSavings))
Write-Output ("Capex-efficiency portion (45%)                   {0}" -f (F $capexSavings))
Write-Output ("After-tax owner-cash uplift at 25% tax           {0}" -f (F $afterTaxSavingsUplift))
Write-Output ("Uplift as points of TTM revenue                   {0}" -f (F $marginPointUplift))

# Guidance reset diagnostic.
$original2026FCF = D '2450'
$current2026FCF = D '1800'
$fcfReduction = $original2026FCF - $current2026FCF
Write-Output ''
Write-Output '2026 guidance reset'
Write-Output ("Original free-cash-flow target                   {0}" -f (F $original2026FCF))
Write-Output ("Current free-cash-flow target                    {0}" -f (F $current2026FCF))
Write-Output ("Reduction                                         {0} ({1}%)" -f (F $fcfReduction),(F (Pct $fcfReduction $original2026FCF)))

# Leverage bridge. This shows how much net debt reduction is mechanically
# required if EBITDA is unchanged, and if the full EBITDA savings portion is
# achieved. It is not a forecast of asset-sale proceeds.
$netDebt = D '25981'
$ttmAdjustedEBITDA = D '7213'
$targetLeverage = D '3.0'
$targetDebtFlatEBITDA = $ttmAdjustedEBITDA * $targetLeverage
$debtReductionFlatEBITDA = $netDebt - $targetDebtFlatEBITDA
$proFormaEBITDAFullSavings = $ttmAdjustedEBITDA + $ebitdaSavings
$targetDebtFullSavings = $proFormaEBITDAFullSavings * $targetLeverage
$debtReductionFullSavings = $netDebt - $targetDebtFullSavings

Write-Output ''
Write-Output 'Leverage target mechanics'
Write-Output ("September 2026 net debt                         {0}" -f (F $netDebt))
Write-Output ("TTM adjusted EBITDA                              {0}" -f (F $ttmAdjustedEBITDA))
Write-Output ("Debt consistent with 3.0x, flat EBITDA          {0}" -f (F $targetDebtFlatEBITDA))
Write-Output ("Required reduction, flat EBITDA                 {0}" -f (F $debtReductionFlatEBITDA))
Write-Output ("Pro forma EBITDA with full 55% savings portion  {0}" -f (F $proFormaEBITDAFullSavings))
Write-Output ("Debt consistent with 3.0x, full savings         {0}" -f (F $targetDebtFullSavings))
Write-Output ("Required reduction, full savings                {0}" -f (F $debtReductionFullSavings))

# AI-infrastructure sizing: management's presentation says approximately
# $500 million cumulative revenue over three years, not a year-three run rate.
$threeYearAIRevenue = D '500'
$averageAnnualAIRevenue = $threeYearAIRevenue / (D '3')
Write-Output ''
Write-Output 'AI-infrastructure sizing'
Write-Output ("Cumulative three-year revenue                    {0}" -f (F $threeYearAIRevenue))
Write-Output ("Simple annual average                            {0}" -f (F $averageAnnualAIRevenue))
Write-Output ("Annual average as % of current TTM revenue       {0}%" -f (F (Pct $averageAnnualAIRevenue $ttmRevenue)))

# Economic size of the durable-erosion test and platform separation. The
# TTech and platform amounts are 2025 adjusted EBITDA less capex from the
# research baseline, not owner cash flow; they are used only to translate the
# partition's observable operating tests into current-revenue scale.
$ttechEBITDALessCapex = D '4350'
$durableErosionThreshold = D '0.15'
$coreCashProxyDecline = $ttechEBITDALessCapex * $durableErosionThreshold
$healthEBITDALessCapex = D '111'
$digitalEBITDALessCapex = D '333'
$platformCashProxy = $healthEBITDALessCapex + $digitalEBITDALessCapex

Write-Output ''
Write-Output 'Partition-test economic scale'
Write-Output ("2025 TTech adjusted EBITDA less capex            {0}" -f (F $ttechEBITDALessCapex))
Write-Output ("15% durable-erosion threshold                    {0}" -f (F $coreCashProxyDecline))
Write-Output ("Threshold as % of current TTM revenue             {0}%" -f (F (Pct $coreCashProxyDecline $ttmRevenue)))
Write-Output ("2025 Health plus Digital EBITDA less capex        {0}" -f (F $platformCashProxy))
Write-Output ("Platform cash proxy as % of current TTM revenue   {0}%" -f (F (Pct $platformCashProxy $ttmRevenue)))

# Unconditional subjective probabilities. These are evidence judgments, not
# empirical frequencies, and are not rescaled by the script.
$probabilities = [ordered]@{
    O1_IntegratedRenewal = D '0.24'
    O2_FocusedCore = D '0.29'
    O3_ManagedStagnation = D '0.28'
    O4_CompetitiveErosion = D '0.16'
    O5_FinancingBreak = D '0.03'
}
$probabilitySum = D '0'
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
Assert-Eq 'Probability sum' $probabilitySum (D '1')

Write-Output ''
Write-Output 'Outcome probabilities'
foreach ($name in $probabilities.Keys) {
    Write-Output ("{0,-26} {1}%" -f $name,(F (Pct $probabilities[$name] (D '1'))))
}
Write-Output ("Sum                        {0} (PASS)" -f (F $probabilitySum 9))

# Policy owner-cash margin boundaries used in the outcome definitions. These
# include net borrowing/repayment and therefore differ from company free cash
# flow. Divestiture proceeds matched by debt repayment are excluded from the
# recurring margin because the two bridge lines offset and are non-recurring.
$marginRanges = @(
    [pscustomobject]@{ ID='O1'; P1toP3='5%-9%';   P4toP6='11%-15%'; P7toP10='13%-16%' }
    [pscustomobject]@{ ID='O2'; P1toP3='3%-8%';   P4toP6='10%-14%'; P7toP10='10%-14%' }
    [pscustomobject]@{ ID='O3'; P1toP3='7%-10%';  P4toP6='8%-11%';  P7toP10='7%-10%' }
    [pscustomobject]@{ ID='O4'; P1toP3='3%-7%';   P4toP6='0%-5%';   P7toP10='-2%-4%' }
    [pscustomobject]@{ ID='O5'; P1toP3='-5%-3%*'; P4toP6='n/m*';    P7toP10='n/m*' }
)

Write-Output ''
Write-Output 'Policy owner-cash margin boundaries'
$marginRanges | Format-Table -AutoSize | Out-String -Width 120 | Write-Output
Write-Output '* O5 ranges apply only before the trigger; after a restructuring, going-concern owner-cash margin is not meaningful.'

Write-Output 'All primary arithmetic and probability checks PASS.'
