Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions. Margin inputs are fractions of revenue.
# Probabilities are unconditional subjective judgments based only on primary evidence.
function D([string]$Text) { [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$Value, [int]$Places = 2) { ('{0:N' + $Places + '}%') -f ($Value * (D '100')) }
function N([decimal]$Value, [int]$Places = 3) { ('{0:N' + $Places + '}') -f $Value }

$selfTest = ((D '10') + (D '2')) / (D '4')
if ($selfTest -ne (D '3')) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "DECIMAL SELF-TEST: (10 + 2) / 4 = $selfTest [PASS]"

# Research-stage TTM baseline, year ended August 31, 2026.
$ttmRevenue = D '31973.076'
$ttmNetIncome = D '1308.268'
$ttmDA = D '139.594'
$ttmCapex = D '126.034'
$ttmWorkingCapitalInvestment = D '1148.711'
$ttmOtherReinvestment = D '-90.001'
$ttmNetBorrowing = D '497.548'
$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
$ttmOwnerCashMargin = $ttmOwnerCash / $ttmRevenue

Write-Output "`nTTM BASELINE"
Write-Output "Revenue: $(N $ttmRevenue)"
Write-Output "Owner cash: $(N $ttmOwnerCash)"
Write-Output "Owner-cash margin: $(P $ttmOwnerCashMargin)"

# Representative mature/steady-state bridge for each retained operating mechanism.
# The later model stage may convert these mechanisms into annual schedules; no DCF is run here.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Manufacturing Flywheel'; Probability=(D '0.27')
        NetIncomeMargin=(D '0.090'); DAMargin=(D '0.004'); CapexMargin=(D '0.005')
        WorkingCapitalInvestmentMargin=(D '0.012'); OtherReinvestmentMargin=(D '0.002')
        NetBorrowingMargin=(D '0.000')
    },
    [pscustomobject]@{
        Id='O2'; Name='Incentive Equilibrium'; Probability=(D '0.50')
        NetIncomeMargin=(D '0.055'); DAMargin=(D '0.004'); CapexMargin=(D '0.005')
        WorkingCapitalInvestmentMargin=(D '0.025'); OtherReinvestmentMargin=(D '0.002')
        NetBorrowingMargin=(D '0.000')
    },
    [pscustomobject]@{
        Id='O3'; Name='Land-Bank Unwind'; Probability=(D '0.21')
        NetIncomeMargin=(D '0.015'); DAMargin=(D '0.004'); CapexMargin=(D '0.004')
        WorkingCapitalInvestmentMargin=(D '0.040'); OtherReinvestmentMargin=(D '0.002')
        NetBorrowingMargin=(D '0.020')
    },
    [pscustomobject]@{
        Id='O4'; Name='Funding Break'; Probability=(D '0.02')
        NetIncomeMargin=(D '-0.100'); DAMargin=(D '0.005'); CapexMargin=(D '0.002')
        WorkingCapitalInvestmentMargin=(D '-0.020'); OtherReinvestmentMargin=(D '0.000')
        NetBorrowingMargin=(D '-0.030')
    }
)

Write-Output "`nOUTCOME OWNER-CASH BRIDGES"
Write-Output 'ID | Name | Probability | NI | +D&A | -Capex | -WC investment | -Other reinvestment | +Net borrowing | Owner-cash margin | Pre-borrowing margin'
foreach ($outcome in $outcomes) {
    $ownerCashMargin = $outcome.NetIncomeMargin + $outcome.DAMargin - $outcome.CapexMargin - $outcome.WorkingCapitalInvestmentMargin - $outcome.OtherReinvestmentMargin + $outcome.NetBorrowingMargin
    $preBorrowingMargin = $ownerCashMargin - $outcome.NetBorrowingMargin
    Write-Output "$($outcome.Id) | $($outcome.Name) | $(P $outcome.Probability) | $(P $outcome.NetIncomeMargin) | $(P $outcome.DAMargin) | $(P $outcome.CapexMargin) | $(P $outcome.WorkingCapitalInvestmentMargin) | $(P $outcome.OtherReinvestmentMargin) | $(P $outcome.NetBorrowingMargin) | $(P $ownerCashMargin) | $(P $preBorrowingMargin)"
}

$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum
Write-Output "`nPROBABILITY CHECK"
Write-Output "Sum: $(N $probabilitySum 9)"
$probabilityDifference = $probabilitySum - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt (D '0.000000001')) { throw 'Probabilities do not sum to 1 within 1e-9.' }
Write-Output 'Tolerance: within 1e-9 [PASS]'

# Size the disclosed Millrose completed-home channel against Lennar's FY2025 scale.
$millroseHomesAcquired = D '1233'
$millroseAdditionalHomes = D '620'
$lennarFY2025Deliveries = D '82583'
$millroseAcquisitionCost = D '332.651'
$lennarFY2025Revenue = D '34186.934'

Write-Output "`nMILLROSE RENTAL-PURCHASE SCALE"
Write-Output "1,233 homes acquired / FY2025 Lennar deliveries: $(P ($millroseHomesAcquired / $lennarFY2025Deliveries))"
Write-Output "1,853 acquired + contracted / FY2025 Lennar deliveries: $(P (($millroseHomesAcquired + $millroseAdditionalHomes) / $lennarFY2025Deliveries))"
Write-Output "USD 332.651m acquired property cost / FY2025 Lennar revenue: $(P ($millroseAcquisitionCost / $lennarFY2025Revenue))"
