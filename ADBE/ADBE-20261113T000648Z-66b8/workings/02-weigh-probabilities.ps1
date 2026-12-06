# Adobe weigh-stage calculations.
# All monetary inputs are USD millions unless stated otherwise.
# Sources: Adobe FY2025 Form 10-K, Q3 FY2026 Form 10-Q and prepared remarks,
# and Adobe's September 23, 2026 Topaz Labs closing announcement.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) { return [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$num, [decimal]$den) { return (D '100') * $num / $den }
function F2([decimal]$value) { return $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function F3([decimal]$value) { return $value.ToString('N3', [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic sanity check.
$known = (D '1.25') + (D '2.75')
if ($known -ne (D '4.00')) { throw "Decimal arithmetic test failed: $known" }
Write-Output "Decimal test: 1.25 + 2.75 = $(F2 $known) [PASS]"

# Research-stage TTM baseline.
$ttmRevenue = D '25970'
$ttmNetIncome = D '7284'
$ttmDA = D '766'
$ttmCapex = D '214'
$ttmWCInvestment = D '-467'
$ttmNetBorrowing = D '243'
$ttmAcquisitionsNetCash = D '1560'
$ttmOneOffsPretax = D '187'
$normalizationTaxRate = D '0.225' # FY2026 company GAAP tax-rate guidance.

$reportedOwnerCashBeforeAcquisitions = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment + $ttmNetBorrowing
$reportedOwnerCashAfterAcquisitions = $reportedOwnerCashBeforeAcquisitions - $ttmAcquisitionsNetCash
$normalizedNetIncome = $ttmNetIncome + $ttmOneOffsPretax * ((D '1') - $normalizationTaxRate)
# Starting operating anchor: no assumption that the TTM working-capital release or
# net borrowing recurs, and no recurring acquisition spend is imposed.
$normalizedOwnerCashAnchor = $normalizedNetIncome + $ttmDA - $ttmCapex

Write-Output ''
Write-Output 'Owner-cash anchors:'
Write-Output ("Reported pre-acquisition owner cash: {0}; margin {1}%" -f (F2 $reportedOwnerCashBeforeAcquisitions),(F2 (Pct $reportedOwnerCashBeforeAcquisitions $ttmRevenue)))
Write-Output ("Reported after-acquisition owner cash: {0}; margin {1}%" -f (F2 $reportedOwnerCashAfterAcquisitions),(F2 (Pct $reportedOwnerCashAfterAcquisitions $ttmRevenue)))
Write-Output ("Normalized NI using 22.5% tax on identified one-offs: {0}" -f (F3 $normalizedNetIncome))
Write-Output ("Normalized operating owner-cash anchor with zero WC investment and zero net borrowing: {0}; margin {1}%" -f (F3 $normalizedOwnerCashAnchor),(F2 (Pct $normalizedOwnerCashAnchor $ttmRevenue)))

# Correct the research-stage balance sheet for Topaz Labs, which closed after the
# latest reported balance-sheet date. The $340m consideration was described as
# approximate and primarily cash, so this is a pro-forma estimate, not a reported balance.
$reportedCashAndInvestments = D '5639'
$minimumOperatingCash = D '2000'
$topazApproxConsideration = D '340'
$proFormaCashAndInvestments = $reportedCashAndInvestments - $topazApproxConsideration
$proFormaExcessCash = $proFormaCashAndInvestments - $minimumOperatingCash
Write-Output ''
Write-Output ("Topaz pro-forma cash/investments: {0} - {1} = {2}" -f (F2 $reportedCashAndInvestments),(F2 $topazApproxConsideration),(F2 $proFormaCashAndInvestments))
Write-Output ("Topaz pro-forma excess cash: {0} - {1} = {2}" -f (F2 $proFormaCashAndInvestments),(F2 $minimumOperatingCash),(F2 $proFormaExcessCash))

# Current operating evidence scale checks.
$fy25Revenue = D '23769'
$fy26GuidanceMid = ((D '26576') + (D '26626')) / (D '2')
$q3EndingARR = D '27500'
$aiFirstARRFloor = D '650'
Write-Output ''
Write-Output ("FY2026 guidance-midpoint growth over FY2025: {0}%" -f (F2 (Pct ($fy26GuidanceMid-$fy25Revenue) $fy25Revenue)))
Write-Output ("AI-first ARR floor as share of Q3 total ARR: {0}% (actual is slightly higher because AI-first ARR exceeded the floor)" -f (F2 (Pct $aiFirstARRFloor $q3EndingARR)))

# Final unconditional subjective probabilities. These are judgments based on the
# evidence discussed in the weigh-stage report, not empirical frequencies.
$outcomes = @(
    [ordered]@{ ID='W1'; Name='Agent Platform'; Probability=D '0.28'; Years1to5Growth='10%-13%'; Years6to10Growth='7%-9%'; OwnerCashMargin='32%-35%' },
    [ordered]@{ ID='W2'; Name='Core Compounding'; Probability=D '0.42'; Years1to5Growth='7%-10%'; Years6to10Growth='4%-6%'; OwnerCashMargin='28%-32%' },
    [ordered]@{ ID='W3'; Name='Enterprise Refuge'; Probability=D '0.20'; Years1to5Growth='4%-7%'; Years6to10Growth='3%-5%'; OwnerCashMargin='23%-28%' },
    [ordered]@{ ID='W4'; Name='Interface Displacement'; Probability=D '0.10'; Years1to5Growth='0%-3%'; Years6to10Growth='-3%-1%'; OwnerCashMargin='14%-22%' }
)
[decimal]$probabilitySum = D '0'
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne (D '1.00')) { throw "Outcome probabilities must sum to 1.00; actual $probabilitySum" }

Write-Output ''
Write-Output 'Outcome inputs:'
Write-Output 'ID | Name | Probability | Years 1-5 revenue CAGR | Years 6-10 revenue CAGR | Owner-cash margin'
foreach ($outcome in $outcomes) {
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5}" -f $outcome.ID,$outcome.Name,(F2 $outcome.Probability),$outcome.Years1to5Growth,$outcome.Years6to10Growth,$outcome.OwnerCashMargin)
}
Write-Output ("Probability sum: {0} [PASS; deviation from 1.00 = {1}]" -f (F2 $probabilitySum),(F3 ($probabilitySum-(D '1.00'))))
