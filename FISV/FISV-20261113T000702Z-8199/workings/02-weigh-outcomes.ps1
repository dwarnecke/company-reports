$ErrorActionPreference = 'Stop'

# Fiserv weigh-stage probability and owner-cash-margin calculations.
# Dollar inputs are USD millions; outcome bridge inputs are percentages of revenue.
# Source baseline: 01-research-baseline.ps1, using FY2025 + 9M2026 - 9M2025.
# Outcome percentages are weigh-stage judgments anchored to the sources discussed in the report.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x) { return [math]::Round($x, 2) }

# Required arithmetic smoke test.
$test = (D '0.1') + (D '0.2')
if ($test -ne (D '0.3')) { throw "Decimal arithmetic test failed: $test" }
Write-Output "Decimal test: 0.1 + 0.2 = $test"

# TTM source facts from the research-stage bridge.
$revenue = D '20799'
$mappedNetIncome = D '2709'
$operatingDA = D '3321'
$capex = D '1880'
$workingCapitalInvestment = D '258'
$advanceReinvestment = D '-205'
$acquisitionReinvestment = D '451'
$netBorrowing = D '-3457'
$otherReinvestment = $advanceReinvestment + $acquisitionReinvestment

$ownerCashBeforeNetBorrowing = $mappedNetIncome + $operatingDA - $capex - $workingCapitalInvestment - $otherReinvestment
$ownerCashAfterNetBorrowing = $ownerCashBeforeNetBorrowing + $netBorrowing

Write-Output "`nTTM normalization anchor (USD millions)"
Write-Output ("Mapped NI {0} + operating D&A {1} - capex {2} - WC investment {3} - other reinvestment {4} = owner cash before net borrowing {5}" -f $mappedNetIncome,$operatingDA,$capex,$workingCapitalInvestment,$otherReinvestment,$ownerCashBeforeNetBorrowing)
Write-Output ("Owner cash before net borrowing margin = {0}%" -f (Pct (($ownerCashBeforeNetBorrowing / $revenue) * (D '100'))))
Write-Output ("After net borrowing of {0}, owner cash = {1}, or {2}%" -f $netBorrowing,$ownerCashAfterNetBorrowing,(Pct (($ownerCashAfterNetBorrowing / $revenue) * (D '100'))))

# Each outcome is a distinct operating mechanism, not a variable sensitivity band.
# NI is normalized common income after interest, minority claims, and SBC expense.
# Acquired-intangible amortization is not added to NI; it is included once in operating D&A.
# Net borrowing is zero in steady state. The distress outcome assumes refinancing is unavailable;
# any later rescue/DIP financing belongs to the model-stage recovery analysis.
$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Converged renewal'; Probability=D '0.38'; NI=D '18.0'; DA=D '14.0'; Capex=D '8.0'; WC=D '0.8'; Other=D '0.5'; NetBorrowing=D '0.0'},
    [pscustomobject]@{ID='O2'; Name='Core-led recovery'; Probability=D '0.17'; NI=D '16.5'; DA=D '14.5'; Capex=D '8.5'; WC=D '0.5'; Other=D '0.5'; NetBorrowing=D '0.0'},
    [pscustomobject]@{ID='O3'; Name='Commerce-led recovery'; Probability=D '0.22'; NI=D '14.5'; DA=D '14.0'; Capex=D '8.5'; WC=D '0.8'; Other=D '0.7'; NetBorrowing=D '0.0'},
    [pscustomobject]@{ID='O4'; Name='Dual erosion'; Probability=D '0.21'; NI=D '7.0'; DA=D '15.0'; Capex=D '10.0'; WC=D '0.0'; Other=D '0.5'; NetBorrowing=D '0.0'},
    [pscustomobject]@{ID='O5'; Name='Balance-sheet break'; Probability=D '0.02'; NI=D '-3.0'; DA=D '16.0'; Capex=D '12.0'; WC=D '1.0'; Other=D '1.0'; NetBorrowing=D '0.0'}
)

Write-Output "`nOutcome owner-cash margins"
Write-Output "ID | Probability | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner-cash margin"
foreach ($o in $outcomes) {
    $ownerCashMargin = $o.NI + $o.DA - $o.Capex - $o.WC - $o.Other + $o.NetBorrowing
    Add-Member -InputObject $o -NotePropertyName OwnerCashMargin -NotePropertyValue $ownerCashMargin
    '{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}% | {7}% | {8}%' -f $o.ID,($o.Probability*(D '100')),$o.NI,$o.DA,$o.Capex,$o.WC,$o.Other,$o.NetBorrowing,$o.OwnerCashMargin
}

$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 0.000000001) { throw "Probability sum failed: $probabilitySum" }

$financialRecovery = (($outcomes | Where-Object ID -in @('O1','O2') | ForEach-Object Probability | Measure-Object -Sum).Sum)
$merchantRecovery = (($outcomes | Where-Object ID -in @('O1','O3') | ForEach-Object Probability | Measure-Object -Sum).Sum)
$jointIfIndependent = $financialRecovery * $merchantRecovery

Write-Output "`nProbability sum = $probabilitySum"
Write-Output ("Implied Financial recovery probability = {0}%" -f ($financialRecovery*(D '100')))
Write-Output ("Implied Merchant recovery probability = {0}%" -f ($merchantRecovery*(D '100')))
Write-Output ("Independent joint-recovery check = {0}% versus assigned O1 = {1}% (positive shared-execution dependence)" -f (Pct ($jointIfIndependent*(D '100'))),(($outcomes | Where-Object ID -eq 'O1').Probability*(D '100')))

