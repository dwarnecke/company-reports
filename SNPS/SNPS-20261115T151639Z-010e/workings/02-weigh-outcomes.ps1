$ErrorActionPreference = 'Stop'

# Synopsys weigh-stage calculations. Monetary inputs are USD millions.
# This script sizes outcome economics but deliberately does not build a DCF.

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$num, [decimal]$den) { ($num / $den) * (D '100') }
function Fmt([decimal]$x) { $x.ToString('N3', [Globalization.CultureInfo]::InvariantCulture) }

# Required decimal control.
$control = (D '0.1') + (D '0.2')
if ($control -ne (D '0.3')) { throw 'Decimal control failed' }
Write-Output "Decimal control: 0.1 + 0.2 = $control"

# Primary-source sizing inputs.
$ttmRevenue = D '9416.465'
$fy25DesignAutomationRevenue = D '5302.340'
$fy25DesignIpRevenue = D '1751.838'
$ansysRevenueSynergyFy29 = D '400'
$amazonLicenseHeadline = D '1000'
$fy27RevenueMidpoint = ((D '11100') + (D '11200')) / (D '2')
$fy27GaapExpensesMidpoint = ((D '8765') + (D '8905')) / (D '2')
$fy27NonGaapExpensesMidpoint = ((D '6215') + (D '6275')) / (D '2')

$fy27GaapOperatingIncome = $fy27RevenueMidpoint - $fy27GaapExpensesMidpoint
$fy27NonGaapOperatingIncome = $fy27RevenueMidpoint - $fy27NonGaapExpensesMidpoint
$fy27ExcludedExpenseGap = $fy27GaapExpensesMidpoint - $fy27NonGaapExpensesMidpoint

Write-Output "`nPrimary-source sizing cross-checks:"
Write-Output ("FY2029 Ansys revenue-synergy target / TTM revenue: {0:N2}%" -f [double](Pct $ansysRevenueSynergyFy29 $ttmRevenue))
Write-Output ("FY2029 Ansys revenue-synergy target / FY2025 Design Automation revenue: {0:N2}%" -f [double](Pct $ansysRevenueSynergyFy29 $fy25DesignAutomationRevenue))
Write-Output ("Amazon headline license / FY2025 Design IP revenue: {0:N2}% (multi-year, multi-generation; not annual revenue)" -f [double](Pct $amazonLicenseHeadline $fy25DesignIpRevenue))
Write-Output ("FY2027 guidance midpoint revenue: {0}" -f (Fmt $fy27RevenueMidpoint))
Write-Output ("FY2027 GAAP operating margin midpoint: {0:N2}%" -f [double](Pct $fy27GaapOperatingIncome $fy27RevenueMidpoint))
Write-Output ("FY2027 non-GAAP operating margin midpoint: {0:N2}%" -f [double](Pct $fy27NonGaapOperatingIncome $fy27RevenueMidpoint))
Write-Output ("FY2027 excluded-expense gap: {0}, or {1:N2}% of revenue" -f (Fmt $fy27ExcludedExpenseGap),[double](Pct $fy27ExcludedExpenseGap $fy27RevenueMidpoint))

# Unconditional subjective probabilities chosen from primary evidence.
$outcomes = @(
    [ordered]@{Id='O1'; Name='Converged platform'; Probability=D '0.20'; NetIncomeMargin=D '22.5'; DA=D '6.5'; Capex=D '3.0'; WC=D '1.0'; OtherReinvestment=D '0.5'; NetBorrowing=D '-2.0'; OwnerCashRange='19%-24% during deleveraging; 22%-27% thereafter'},
    [ordered]@{Id='O2'; Name='IP royalty engine'; Probability=D '0.18'; NetIncomeMargin=D '20.0'; DA=D '6.5'; Capex=D '3.0'; WC=D '1.0'; OtherReinvestment=D '0.5'; NetBorrowing=D '-1.5'; OwnerCashRange='17%-22% during deleveraging; 20%-24% thereafter'},
    [ordered]@{Id='O3'; Name='Durable franchise'; Probability=D '0.37'; NetIncomeMargin=D '17.5'; DA=D '6.5'; Capex=D '2.75'; WC=D '1.0'; OtherReinvestment=D '0.5'; NetBorrowing=D '-1.25'; OwnerCashRange='15%-20% during deleveraging; 18%-22% thereafter'},
    [ordered]@{Id='O4'; Name='Integration overreach'; Probability=D '0.17'; NetIncomeMargin=D '10.5'; DA=D '7.0'; Capex=D '2.5'; WC=D '0.5'; OtherReinvestment=D '0.5'; NetBorrowing=D '-1.5'; OwnerCashRange='6%-12% during deleveraging; 10%-15% after refinancing/deleveraging'},
    [ordered]@{Id='O5'; Name='Toolchain commoditization'; Probability=D '0.08'; NetIncomeMargin=D '3.0'; DA=D '7.0'; Capex=D '2.0'; WC=D '0.5'; OtherReinvestment=D '1.0'; NetBorrowing=D '0.5'; OwnerCashRange='0%-7%, including refinancing; pre-financing cash is lower'}
)

$probabilitySum = D '0'
Write-Output "`nOutcome probability and owner-cash midpoint checks:"
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $preFinancing = $o.NetIncomeMargin + $o.DA - $o.Capex - $o.WC - $o.OtherReinvestment
    $ownerCash = $preFinancing + $o.NetBorrowing
    Write-Output ("{0} {1}: probability {2:P2}; pre-financing owner-cash margin {3:N2}%; policy owner-cash margin {4:N2}%; range {5}" -f $o.Id,$o.Name,[double]$o.Probability,[double]$preFinancing,[double]$ownerCash,$o.OwnerCashRange)
}

if ($probabilitySum -ne (D '1')) { throw "Probabilities sum to $probabilitySum instead of 1" }
Write-Output ("Probability sum: {0:N9}" -f [double]$probabilitySum)

