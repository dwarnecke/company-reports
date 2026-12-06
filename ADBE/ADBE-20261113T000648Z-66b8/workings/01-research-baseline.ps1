# Adobe research-stage baseline calculations.
# All monetary inputs are USD millions unless stated otherwise.
# Sources: Adobe FY2025 Form 10-K and Q3 FY2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) { return [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$num, [decimal]$den) { return [decimal]100 * $num / $den }
function F2([decimal]$value) { return $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function F3([decimal]$value) { return $value.ToString('N3', [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic sanity check before the substantive calculations.
$known = (D '1.25') + (D '2.75')
if ($known -ne (D '4.00')) { throw "Decimal arithmetic test failed: $known" }
Write-Output "Decimal test: 1.25 + 2.75 = $(F2 $known) [PASS]"

# TTM inputs: FY2025 + nine months FY2026 - nine months FY2025.
$fy25 = [ordered]@{
    Revenue = D '23769'; NetIncome = D '7130'; DA = D '818'; Capex = D '179'; SBC = D '1942'
    Receivables = D '-275'; PrepaidsOther = D '-90'; Payables = D '64'; Accrued = D '180'; TaxesPayable = D '-45'; DeferredRevenue = D '771'
    DebtIssued = D '1997'; DebtRepaid = D '1500'; Acquisitions = D '17'; OtherLongTermPurchases = D '134'
}
$ytd26 = [ordered]@{
    Revenue = D '19776'; NetIncome = D '5428'; DA = D '582'; Capex = D '180'; SBC = D '1584'
    Receivables = D '278'; PrepaidsOther = D '-497'; Payables = D '67'; Accrued = D '-196'; TaxesPayable = D '3'; DeferredRevenue = D '71'
    DebtIssued = D '493'; DebtRepaid = D '250'; Acquisitions = D '1560'; OtherLongTermPurchases = D '80'
}
$ytd25 = [ordered]@{
    Revenue = D '17575'; NetIncome = D '5274'; DA = D '634'; Capex = D '145'; SBC = D '1453'
    Receivables = D '-25'; PrepaidsOther = D '-157'; Payables = D '-23'; Accrued = D '-195'; TaxesPayable = D '-11'; DeferredRevenue = D '275'
    DebtIssued = D '1997'; DebtRepaid = D '1500'; Acquisitions = D '17'; OtherLongTermPurchases = D '216'
}

$ttm = [ordered]@{}
foreach ($key in $fy25.Keys) { $ttm[$key] = $fy25[$key] + $ytd26[$key] - $ytd25[$key] }

$wcKeys = @('Receivables','PrepaidsOther','Payables','Accrued','TaxesPayable','DeferredRevenue')
function WorkingCapitalCashEffect($period) {
    [decimal]$sum = D '0'
    foreach ($key in $wcKeys) { $sum += $period[$key] }
    return $sum
}
$wcFy25 = WorkingCapitalCashEffect $fy25
$wcYtd26 = WorkingCapitalCashEffect $ytd26
$wcYtd25 = WorkingCapitalCashEffect $ytd25
$wcTtm = $wcFy25 + $wcYtd26 - $wcYtd25
$wcInvestmentTtm = -$wcTtm
$netBorrowingTtm = ($ttm.DebtIssued - $ttm.DebtRepaid)
$ownerCashBeforeOtherReinvestment = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $wcInvestmentTtm + $netBorrowingTtm
$ownerCashAfterAcquisitions = $ownerCashBeforeOtherReinvestment - $ttm.Acquisitions

Write-Output ''
Write-Output 'TTM baseline (FY2025 + 9M FY2026 - 9M FY2025):'
foreach ($key in @('Revenue','NetIncome','DA','Capex','SBC')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $key,(F2 $fy25[$key]),(F2 $ytd26[$key]),(F2 $ytd25[$key]),(F2 $ttm[$key]))
}
foreach ($key in $wcKeys) {
    Write-Output ("WC {0}: {1} + {2} - {3} = {4}" -f $key,(F2 $fy25[$key]),(F2 $ytd26[$key]),(F2 $ytd25[$key]),(F2 $ttm[$key]))
}
Write-Output ("WC cash effect: {0} + ({1}) - ({2}) = {3}; WC investment = {4}" -f (F2 $wcFy25),(F2 $wcYtd26),(F2 $wcYtd25),(F2 $wcTtm),(F2 $wcInvestmentTtm))
Write-Output ("Net borrowing: ({0}-{1}) + ({2}-{3}) - ({4}-{5}) = {6}" -f (F2 $fy25.DebtIssued),(F2 $fy25.DebtRepaid),(F2 $ytd26.DebtIssued),(F2 $ytd26.DebtRepaid),(F2 $ytd25.DebtIssued),(F2 $ytd25.DebtRepaid),(F2 $netBorrowingTtm))
Write-Output ("Mechanical owner-cash bridge before other reinvestment: NI {0} + D&A {1} - capex {2} - WC investment ({3}) + net borrowing {4} = {5}" -f (F2 $ttm.NetIncome),(F2 $ttm.DA),(F2 $ttm.Capex),(F2 $wcInvestmentTtm),(F2 $netBorrowingTtm),(F2 $ownerCashBeforeOtherReinvestment))
Write-Output ("After acquisition cash, net of cash acquired, {0}: {1} (not normalized)" -f (F2 $ttm.Acquisitions),(F2 $ownerCashAfterAcquisitions))
Write-Output ("Other long-term purchase formula result: {0}; not applied because a gross-purchases line cannot be negative, indicating an unreconciled presentation/reclassification mismatch" -f (F2 $ttm.OtherLongTermPurchases))
Write-Output ("TTM ratios: net margin {0}%; D&A/revenue {1}%; capex/revenue {2}%; WC investment/revenue {3}%; SBC/revenue {4}%" -f (F2 (Pct $ttm.NetIncome $ttm.Revenue)),(F2 (Pct $ttm.DA $ttm.Revenue)),(F2 (Pct $ttm.Capex $ttm.Revenue)),(F2 (Pct $wcInvestmentTtm $ttm.Revenue)),(F2 (Pct $ttm.SBC $ttm.Revenue)))

# Seven-year filed history, extending the five required latest years back through
# FY2019 to include a pre-pandemic base. SBC is income-statement expense from the
# SBC note.
$history = @(
    [ordered]@{ Year='FY2019'; Revenue=D '11171'; GrossProfit=D '9498'; OperatingIncome=D '3268'; NetIncome=D '2951'; DA=D '757'; Capex=D '395'; WCInvestment=D '43'; SBC=D '788' },
    [ordered]@{ Year='FY2020'; Revenue=D '12868'; GrossProfit=D '11146'; OperatingIncome=D '4237'; NetIncome=D '5260'; DA=D '757'; Capex=D '419'; WCInvestment=D '-186'; SBC=D '909' },
    [ordered]@{ Year='FY2021'; Revenue=D '15785'; GrossProfit=D '13920'; OperatingIncome=D '5802'; NetIncome=D '4822'; DA=D '788'; Capex=D '348'; WCInvestment=D '-292'; SBC=D '1090' },
    [ordered]@{ Year='FY2022'; Revenue=D '17606'; GrossProfit=D '15441'; OperatingIncome=D '6098'; NetIncome=D '4756'; DA=D '856'; Capex=D '442'; WCInvestment=D '-336'; SBC=D '1440' },
    [ordered]@{ Year='FY2023'; Revenue=D '19409'; GrossProfit=D '17055'; OperatingIncome=D '6650'; NetIncome=D '5428'; DA=D '872'; Capex=D '360'; WCInvestment=D '355'; SBC=D '1718' },
    [ordered]@{ Year='FY2024'; Revenue=D '21505'; GrossProfit=D '19147'; OperatingIncome=D '6741'; NetIncome=D '5560'; DA=D '857'; Capex=D '183'; WCInvestment=D '-144'; SBC=D '1833' },
    [ordered]@{ Year='FY2025'; Revenue=D '23769'; GrossProfit=D '21218'; OperatingIncome=D '8706'; NetIncome=D '7130'; DA=D '818'; Capex=D '179'; WCInvestment=D '-605'; SBC=D '1942' }
)

Write-Output ''
Write-Output 'Seven-year history ratios (% of revenue; negative WC investment means a cash release):'
Write-Output 'Year | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue'
foreach ($row in $history) {
    Write-Output ("{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}% | {7}%" -f $row.Year,(F2 (Pct $row.GrossProfit $row.Revenue)),(F2 (Pct $row.OperatingIncome $row.Revenue)),(F2 (Pct $row.NetIncome $row.Revenue)),(F2 (Pct $row.DA $row.Revenue)),(F2 (Pct $row.Capex $row.Revenue)),(F2 (Pct $row.WCInvestment $row.Revenue)),(F2 (Pct $row.SBC $row.Revenue)))
}

$revenueCagrFactor = (D '23769') / (D '15785')
[decimal]$guess = D '1'
# Four annual steps; Newton iteration avoids binary floating point.
for ($i=0; $i -lt 30; $i++) { $guess = ((D '3') * $guess + $revenueCagrFactor / ($guess * $guess * $guess)) / (D '4') }
$revenueCagr = ($guess - (D '1')) * (D '100')
Write-Output ("FY2021-FY2025 revenue CAGR (4 intervals): {0}%" -f (F2 $revenueCagr))
$revenueCagrFactor7 = (D '23769') / (D '11171')
[decimal]$guess7 = D '1'
# Six annual steps; Newton iteration for the sixth root.
for ($i=0; $i -lt 40; $i++) { $guess7 = ((D '5') * $guess7 + $revenueCagrFactor7 / ($guess7 * $guess7 * $guess7 * $guess7 * $guess7)) / (D '6') }
$revenueCagr7 = ($guess7 - (D '1')) * (D '100')
Write-Output ("FY2019-FY2025 revenue CAGR (6 intervals): {0}%" -f (F2 $revenueCagr7))
$fy24AdjustedOperatingMargin = Pct ((D '6741') + (D '1000') + (D '78')) (D '21505')
Write-Output ("FY2024 operating margin excluding the `$1,000m termination fee and `$78m lease impairment: {0}%" -f (F2 $fy24AdjustedOperatingMargin))

# FY2025 approximate ROIC, using average net invested capital including goodwill.
$beginNIC = (D '14105') + (D '5628') - (D '7886')
$endNIC = (D '11623') + (D '6210') - (D '6595')
$avgNIC = ($beginNIC + $endNIC) / (D '2')
$taxRate = (D '1604') / (D '8734')
$nopat = (D '8706') * ((D '1') - $taxRate)
$roic = Pct $nopat $avgNIC
Write-Output ''
Write-Output ("FY2025 approximate ROIC: begin NIC {0}; end NIC {1}; average {2}; tax rate {3}%; NOPAT {4}; ROIC {5}%" -f (F2 $beginNIC),(F2 $endNIC),(F2 $avgNIC),(F2 (100*$taxRate)),(F2 $nopat),(F2 $roic))

# Balance sheet and share-count judgments.
$cashAndShortInvestments = D '5639'
$minimumOperatingCash = D '2000'
$excessCash = $cashAndShortInvestments - $minimumOperatingCash
$coverShares = D '389.2'
$q3Dilution = D '0.5'
$dilutedShares = $coverShares + $q3Dilution
Write-Output ("Excess cash judgment: {0} - minimum operating balance {1} = {2}" -f (F2 $cashAndShortInvestments),(F2 $minimumOperatingCash),(F2 $excessCash))
Write-Output ("Diluted share-count proxy: cover shares {0} + recent dilution {1} = {2} million" -f (F2 $coverShares),(F2 $q3Dilution),(F2 $dilutedShares))

# Capital allocation and per-share repurchase arithmetic.
$buybacks = @(
    [ordered]@{ Year='FY2021'; Dollars=D '3950'; Shares=$null },
    [ordered]@{ Year='FY2022'; Dollars=D '6550'; Shares=$null },
    [ordered]@{ Year='FY2023'; Dollars=D '4400'; Shares=D '11.5' },
    [ordered]@{ Year='FY2024'; Dollars=D '9500'; Shares=D '17.5' },
    [ordered]@{ Year='FY2025'; Dollars=D '11281'; Shares=D '30.8' },
    [ordered]@{ Year='9M FY2026'; Dollars=D '6821'; Shares=D '26.1' }
)
[decimal]$buybackTotal = D '0'
Write-Output ''
Write-Output 'Repurchases:'
foreach ($row in $buybacks) {
    $buybackTotal += $row.Dollars
    if ($null -ne $row.Shares) {
        Write-Output ('{0}: ${1}m / {2}m shares = ${3}/share' -f $row.Year,(F2 $row.Dollars),(F2 $row.Shares),(F2 ($row.Dollars/$row.Shares)))
    } else {
        Write-Output ('{0}: ${1}m' -f $row.Year,(F2 $row.Dollars))
    }
}
Write-Output ('FY2021 through 9M FY2026 repurchases: ${0}m' -f (F2 $buybackTotal))
$shares2021 = D '475'
$shareDecline = Pct ($shares2021 - $coverShares) $shares2021
Write-Output ("Approximate outstanding-share decline: {0}m to {1}m = {2}%" -f (F2 $shares2021),(F2 $coverShares),(F2 $shareDecline))

# Latest annual segment economics. Adobe disclosed gross profit, not operating profit, by segment.
$segments = @(
    [ordered]@{ Name='Digital Media'; Revenue25=D '17649'; Revenue24=D '15864'; Gross25=D '16808'; Gross24=D '15184' },
    [ordered]@{ Name='Digital Experience'; Revenue25=D '5864'; Revenue24=D '5366'; Gross25=D '4239'; Gross24=D '3777' },
    [ordered]@{ Name='Publishing & Advertising'; Revenue25=D '256'; Revenue24=D '275'; Gross25=D '171'; Gross24=D '186' }
)
Write-Output ''
Write-Output 'Latest annual segment data and gross margins:'
foreach ($row in $segments) {
    Write-Output ("{0}: revenue {1}/{2}; gross profit {3}/{4}; gross margin {5}%/{6}%" -f $row.Name,(F2 $row.Revenue25),(F2 $row.Revenue24),(F2 $row.Gross25),(F2 $row.Gross24),(F2 (Pct $row.Gross25 $row.Revenue25)),(F2 (Pct $row.Gross24 $row.Revenue24)))
}
$unallocated25 = (D '21218') - (D '8706')
$unallocated24 = (D '19147') - (D '6741')
Write-Output ("Unallocated operating expenses (derived): {0}/{1}" -f (F2 $unallocated25),(F2 $unallocated24))

# Guidance midpoints are supplied for auditability only; no scenario is chosen here.
$fy26RevenueMid = ((D '26576') + (D '26626')) / (D '2')
$fy26GaapEpsMid = ((D '18.12') + (D '18.17')) / (D '2')
Write-Output ''
Write-Output ("FY2026 guidance midpoints: revenue {0}; GAAP EPS {1}" -f (F2 $fy26RevenueMid),(F3 $fy26GaapEpsMid))
