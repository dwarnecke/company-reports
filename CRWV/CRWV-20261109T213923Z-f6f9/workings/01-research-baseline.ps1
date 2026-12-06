$ErrorActionPreference = 'Stop'

# CoreWeave, Inc. (CRWV) research-stage calculations.
# Units are USD millions except ratios, per-share amounts, MW, and share counts.
$ValuationDate = [datetimeoffset]'2026-11-09T15:39:34-06:00'

function Ttm([decimal]$fy, [decimal]$cytd, [decimal]$pytd) {
    return $fy + $cytd - $pytd
}

function Pct([decimal]$numerator, [decimal]$denominator) {
    return 100 * $numerator / $denominator
}

# Sanity check required before relying on the arithmetic.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

# TTM inputs: FY 2025 + six months ended June 30, 2026 - six months ended June 30, 2025.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]5131, [decimal]4653, [decimal]2194)
    NetIncomeAttributableToCommon = @([decimal]-1196, [decimal]-1366, [decimal]-634)
    DepreciationAndAmortization = @([decimal]2454, [decimal]2540, [decimal]1003)
    CashCapex = @([decimal]10309, [decimal]14117, [decimal]3860)
    StockBasedCompensation = @([decimal]630, [decimal]318, [decimal]329)
}

# Cash-flow-statement working-capital contributions. A positive contribution is a cash source.
# Order: accounts receivable; prepaid/other assets; accounts payable/accrued expenses;
# deferred revenue; operating lease liabilities; other liabilities.
$wcCashSourceFY25 = [decimal]-2749 + [decimal]-784 + [decimal]253 + [decimal]4174 + [decimal]-262 + [decimal]0
$wcCashSource6M26 = [decimal]607 + [decimal]-611 + [decimal]304 + [decimal]1365 + [decimal]-182 + [decimal]0
$wcCashSource6M25 = [decimal]-1505 + [decimal]-70 + [decimal]-289 + [decimal]743 + [decimal]-110 + [decimal]0
$wcInvestmentFY25 = -$wcCashSourceFY25
$wcInvestment6M26 = -$wcCashSource6M26
$wcInvestment6M25 = -$wcCashSource6M25
$wcInvestmentTTM = Ttm $wcInvestmentFY25 $wcInvestment6M26 $wcInvestment6M25

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $values = $ttmInputs[$line]
    $ttm[$line] = Ttm $values[0] $values[1] $values[2]
}
$ttm['WorkingCapitalInvestment'] = $wcInvestmentTTM
$ttm['OperatingIncome'] = Ttm ([decimal]-46) ([decimal]-193) ([decimal]-8)

# Net borrowing: debt proceeds less debt repayments, excluding equity proceeds.
$netBorrowingFY25 = [decimal]11829 - [decimal]3399
$netBorrowing6M26 = [decimal]16747 - [decimal]5219
$netBorrowing6M25 = [decimal]4396 - [decimal]1575
$netBorrowingTTM = Ttm $netBorrowingFY25 $netBorrowing6M26 $netBorrowing6M25

# Owner-cash bridge before normalization and before deciding whether investments are separately valued.
$ownerCashBeforeOtherReinvestment = $ttm.NetIncomeAttributableToCommon + $ttm.DepreciationAndAmortization - $ttm.CashCapex - $ttm.WorkingCapitalInvestment + $netBorrowingTTM
$cashBusinessAcquisitionsTTM = Ttm ([decimal]108) ([decimal]0) ([decimal]46)
$ownerCashAfterBusinessAcquisitions = $ownerCashBeforeOtherReinvestment - $cashBusinessAcquisitionsTTM

# Wider identified investing uses, net of the prior-period $6m "other investing" inflow.
# These uses create assets: a later valuation must deduct them here or value the assets, not both.
$identifiedOtherReinvestmentFY25 = [decimal]212 # acquisitions 108 + notes 90 + other 14
$identifiedOtherReinvestment6M26 = [decimal]775 # JV 550 + strategic investments 138 + other 87
$identifiedOtherReinvestment6M25 = [decimal]145 # JV 32 + notes 73 + acquisitions 46 - other inflow 6
$identifiedOtherReinvestmentTTM = Ttm $identifiedOtherReinvestmentFY25 $identifiedOtherReinvestment6M26 $identifiedOtherReinvestment6M25
$ownerCashAfterAllIdentifiedReinvestment = $ownerCashBeforeOtherReinvestment - $identifiedOtherReinvestmentTTM

# Historical annual inputs. The issuer has only four filed fiscal years in its current form.
# Working-capital investment is the negative of the cash contribution from the listed operating accounts.
$history = @(
    [pscustomobject]@{ Year=2022; Revenue=[decimal]15.830; OperatingIncome=[decimal]-22.880; NetIncome=[decimal]-31.055; DA=[decimal]11.695; Capex=[decimal]72.404; WCInvestment=[decimal]-7.905; SBC=[decimal]1.490 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]228.943; OperatingIncome=[decimal]-14.451; NetIncome=[decimal]-593.748; DA=[decimal]103.210; Capex=[decimal]2943.130; WCInvestment=[decimal]-1700.697; SBC=[decimal]15.154 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]1915.426; OperatingIncome=[decimal]324.358; NetIncome=[decimal]-863.448; DA=[decimal]863.413; Capex=[decimal]8702.078; WCInvestment=[decimal]-1677.884; SBC=[decimal]31.487 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]5131; OperatingIncome=[decimal]-46; NetIncome=[decimal]-1167; DA=[decimal]2454; Capex=[decimal]10309; WCInvestment=[decimal]-632; SBC=[decimal]630 }
)

# Share count at July 31, 2026. Gross dilution deliberately excludes convertible notes because debt
# and conversion value must not both be counted; treasury-stock treatment belongs in the valuation stage.
$classA = [decimal]458871690
$classB = [decimal]92664912
$basicEconomicShares = $classA + $classB
$options = [decimal]23641274
$rsus2019 = [decimal]14221812
$rsus2025 = [decimal]15106561
$warrants = [decimal]11864667
$grossIncrementalAwards = $options + $rsus2019 + $rsus2025 + $warrants
$grossDilutedShares = $basicEconomicShares + $grossIncrementalAwards
$convertible2031Underlying = [decimal]2588000000 / [decimal]107.80
$convertible2032Underlying = [decimal]4000000000 / [decimal]119.60
$convertible2033Underlying = [decimal]4200000000 / [decimal]97.85

# June 30, 2026 liquidity. Restricted cash is excluded. Minimum operating cash is a judgment.
$unrestrictedCash = [decimal]5524
$marketableSecurities = [decimal]15
$minimumOperatingCash = [decimal]2000
$excessCashAtJune30 = $unrestrictedCash + $marketableSecurities - $minimumOperatingCash

# Debt principal/carrying amount at June 30; publicly disclosed post-quarter gross borrowing is shown
# as a pro-forma roll-forward before any undisclosed Q3 repayments or other balance-sheet changes.
$debtCarryingJune30 = [decimal]35068
$debtPrincipalJune30 = [decimal]35551
$augustDdtl55Draw = [decimal]1200
$augustRevolverDraw = [decimal]1200
$september2033Principal = [decimal]4200
$proFormaPrincipalBeforePostQ2Repayments = $debtPrincipalJune30 + $augustDdtl55Draw + $augustRevolverDraw + $september2033Principal
$september2033NetCashBeforeExpenses = [decimal]4137 - [decimal]566.2

# Selected scale cross-checks.
$q2Revenue = [decimal]2575
$q2ActiveMW = [decimal]1500
$annualizedRevenuePerActiveMW = $q2Revenue * [decimal]4 / $q2ActiveMW
$ttmInterestExpenseNet = Ttm ([decimal]1229) ([decimal]1176) ([decimal]531)
$ttmInterestToRevenue = Pct $ttmInterestExpenseNet $ttm.Revenue

Write-Output ('Valuation date/time: {0}' -f $ValuationDate.ToString('o'))
Write-Output ('Decimal sanity test: 2 + 3 = {0}' -f $known)
Write-Output ''
Write-Output 'TTM BASELINE (USD millions)'
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    Write-Output ('{0}: FY25 {1}; 6M26 {2}; 6M25 {3}; TTM {4}' -f $line,$v[0],$v[1],$v[2],$ttm[$line])
}
Write-Output ('WorkingCapitalInvestment: FY25 {0}; 6M26 {1}; 6M25 {2}; TTM {3}' -f $wcInvestmentFY25,$wcInvestment6M26,$wcInvestment6M25,$wcInvestmentTTM)
Write-Output ('NetBorrowing: FY25 {0}; 6M26 {1}; 6M25 {2}; TTM {3}' -f $netBorrowingFY25,$netBorrowing6M26,$netBorrowing6M25,$netBorrowingTTM)
Write-Output ('Mechanical owner cash before other reinvestment: {0}' -f $ownerCashBeforeOtherReinvestment)
Write-Output ('TTM cash business acquisitions: {0}' -f $cashBusinessAcquisitionsTTM)
Write-Output ('Mechanical owner cash after cash business acquisitions: {0}' -f $ownerCashAfterBusinessAcquisitions)
Write-Output ('TTM all identified other reinvestment: {0}' -f $identifiedOtherReinvestmentTTM)
Write-Output ('Mechanical owner cash after all identified other reinvestment: {0}' -f $ownerCashAfterAllIdentifiedReinvestment)
Write-Output ('TTM operating income: {0}; operating margin: {1:N4}%' -f $ttm.OperatingIncome,(Pct $ttm.OperatingIncome $ttm.Revenue))
Write-Output ('TTM SBC/revenue: {0:N4}%' -f (Pct $ttm.StockBasedCompensation $ttm.Revenue))
Write-Output ''
Write-Output 'HISTORY AND RATIOS'
foreach ($h in $history) {
    Write-Output ('{0}: revenue {1}; op margin {2:N2}%; net margin {3:N2}%; capex/revenue {4:N2}%; D&A/revenue {5:N2}%; WC investment/revenue {6:N2}%; SBC/revenue {7:N2}%' -f $h.Year,$h.Revenue,(Pct $h.OperatingIncome $h.Revenue),(Pct $h.NetIncome $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue))
}
$auditedCashCapex2022To2025 = ($history | ForEach-Object { $_.Capex } | Measure-Object -Sum).Sum
Write-Output ('Audited cash capex 2022-2025: {0}' -f $auditedCashCapex2022To2025)
Write-Output ''
Write-Output 'SHARES'
Write-Output ('Basic economic shares: {0}' -f $basicEconomicShares)
Write-Output ('Gross incremental awards: {0}' -f $grossIncrementalAwards)
Write-Output ('Gross diluted shares excluding convertible notes: {0}' -f $grossDilutedShares)
Write-Output ('2031 note underlying shares at initial conversion price: {0:N0}' -f $convertible2031Underlying)
Write-Output ('2032 note underlying shares at initial conversion price: {0:N0}' -f $convertible2032Underlying)
Write-Output ('2033 note underlying shares at initial conversion price: {0:N0}' -f $convertible2033Underlying)
Write-Output ''
Write-Output 'BALANCE SHEET AND CROSS-CHECKS (USD millions unless stated)'
Write-Output ('June 30 excess cash judgment: {0} + {1} - {2} = {3}' -f $unrestrictedCash,$marketableSecurities,$minimumOperatingCash,$excessCashAtJune30)
Write-Output ('June 30 debt: carrying {0}; principal {1}' -f $debtCarryingJune30,$debtPrincipalJune30)
Write-Output ('Post-Q2 gross borrowings disclosed: DDTL 5.5 {0}; revolver {1}; 2033 note {2}' -f $augustDdtl55Draw,$augustRevolverDraw,$september2033Principal)
Write-Output ('Pro-forma principal before post-Q2 repayments: {0}' -f $proFormaPrincipalBeforePostQ2Repayments)
Write-Output ('September note net cash before expenses/cash use: {0}' -f $september2033NetCashBeforeExpenses)
Write-Output ('Q2 annualized revenue per active MW: {0:N3}' -f $annualizedRevenuePerActiveMW)
Write-Output ('TTM net interest expense: {0}; interest/revenue: {1:N2}%' -f $ttmInterestExpenseNet,$ttmInterestToRevenue)
Write-Output ''
Write-Output 'COMPETITOR REPORTED SEGMENT ECONOMICS (not like-for-like)'
$competitors = [ordered]@{
    'AWS Q2 2026' = @{ Revenue = [decimal]42232; OperatingIncome = [decimal]16621 }
    'Google Cloud Q2 2026' = @{ Revenue = [decimal]24768; OperatingIncome = [decimal]8814 }
    'Microsoft Intelligent Cloud FY2026' = @{ Revenue = [decimal]137791; OperatingIncome = [decimal]56972 }
}
foreach ($competitor in $competitors.Keys) {
    $c = $competitors[$competitor]
    Write-Output ('{0}: revenue {1}; operating income {2}; margin {3:N4}%' -f $competitor,$c.Revenue,$c.OperatingIncome,(Pct $c.OperatingIncome $c.Revenue))
}
