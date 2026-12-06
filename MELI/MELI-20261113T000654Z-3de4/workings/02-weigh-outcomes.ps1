# MercadoLibre weigh-stage calculations
# All amounts are USD millions unless stated. Percentages are percentage points of revenue.
# Inputs are stated first so later stages can change them and rerun the arithmetic.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic test.
[decimal]$testA = 100
[decimal]$testB = 25
[decimal]$testC = 10
[decimal]$testResult = $testA + $testB - $testC

# Historical owner-cash-flow inputs.
# Owner cash = normalized net income attributable to common + D&A - capex
#              - core working-capital investment - loan-book investment + net loan borrowing.
$history = @(
    [pscustomobject]@{ Period='2021'; Revenue=[decimal]7069;  NetIncome=[decimal]83;   DA=[decimal]204;  Capex=[decimal]630;  CoreWC=[decimal]1118; LoanInvestment=[decimal]1348; NetBorrowing=[decimal]2480 },
    [pscustomobject]@{ Period='2022'; Revenue=[decimal]10537; NetIncome=[decimal]482;  DA=[decimal]403;  Capex=[decimal]455;  CoreWC=[decimal]761;  LoanInvestment=[decimal]1701; NetBorrowing=[decimal]1084 },
    [pscustomobject]@{ Period='2023'; Revenue=[decimal]15107; NetIncome=[decimal]987;  DA=[decimal]524;  Capex=[decimal]509;  CoreWC=[decimal]232;  LoanInvestment=[decimal]2047; NetBorrowing=[decimal]122 },
    [pscustomobject]@{ Period='2024'; Revenue=[decimal]20777; NetIncome=[decimal]1911; DA=[decimal]617;  Capex=[decimal]860;  CoreWC=[decimal]1438; LoanInvestment=[decimal]4688; NetBorrowing=[decimal]2011 },
    [pscustomobject]@{ Period='2025'; Revenue=[decimal]28893; NetIncome=[decimal]1997; DA=[decimal]818;  Capex=[decimal]1327; CoreWC=[decimal]602;  LoanInvestment=[decimal]6659; NetBorrowing=[decimal]2962 },
    [pscustomobject]@{ Period='TTM';  Revenue=[decimal]38523; NetIncome=[decimal]1890; DA=[decimal]1082; Capex=[decimal]1642; CoreWC=[decimal]1524; LoanInvestment=[decimal]8285; NetBorrowing=[decimal]5259 }
)

# Final unconditional probability judgments.
$probabilities = [ordered]@{
    O1 = [decimal]'0.27' # Ecosystem compounding
    O2 = [decimal]'0.14' # Financial franchise
    O3 = [decimal]'0.34' # Reinvestment equilibrium
    O4 = [decimal]'0.12' # Credit retrenchment
    O5 = [decimal]'0.10' # Ecosystem erosion
    O6 = [decimal]'0.03' # Funding rupture
}

# Year 8-10 midpoint owner-cash assumptions for operating outcomes.
# These are disclosed judgments anchored to MELI's historical ratios, not company guidance.
# Each component is a percentage of revenue. LoanInvestment is other identified reinvestment.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Ecosystem compounding'; NetIncome=[decimal]'10.0'; DA=[decimal]'2.5'; Capex=[decimal]'3.0'; CoreWC=[decimal]'1.0'; LoanInvestment=[decimal]'6.0';  NetBorrowing=[decimal]'3.5'; RangeLow=[decimal]'4.0';  RangeHigh=[decimal]'8.0' },
    [pscustomobject]@{ ID='O2'; Name='Financial franchise';   NetIncome=[decimal]'9.0';  DA=[decimal]'2.5'; Capex=[decimal]'2.5'; CoreWC=[decimal]'0.5'; LoanInvestment=[decimal]'10.0'; NetBorrowing=[decimal]'6.5'; RangeLow=[decimal]'3.0';  RangeHigh=[decimal]'7.0' },
    [pscustomobject]@{ ID='O3'; Name='Reinvestment equilibrium';NetIncome=[decimal]'6.5'; DA=[decimal]'3.0'; Capex=[decimal]'4.0'; CoreWC=[decimal]'1.5'; LoanInvestment=[decimal]'12.0'; NetBorrowing=[decimal]'8.0'; RangeLow=[decimal]'-2.0'; RangeHigh=[decimal]'2.0' },
    [pscustomobject]@{ ID='O4'; Name='Credit retrenchment';    NetIncome=[decimal]'4.5';  DA=[decimal]'3.0'; Capex=[decimal]'3.0'; CoreWC=[decimal]'0.5'; LoanInvestment=[decimal]'2.0';  NetBorrowing=[decimal]'0.5'; RangeLow=[decimal]'1.0';  RangeHigh=[decimal]'4.0' },
    [pscustomobject]@{ ID='O5'; Name='Ecosystem erosion';      NetIncome=[decimal]'1.5';  DA=[decimal]'3.0'; Capex=[decimal]'3.5'; CoreWC=[decimal]'0.0'; LoanInvestment=[decimal]'2.0';  NetBorrowing=[decimal]'0.0'; RangeLow=[decimal]'-4.0'; RangeHigh=[decimal]'1.0' }
)

Write-Output ("Decimal arithmetic check: 100 + 25 - 10 = {0} ({1})" -f $testResult, $(if ($testResult -eq 115) { 'PASS' } else { 'FAIL' }))
Write-Output ''
Write-Output 'Historical owner cash (reported net income before the small, tax-unknown TTM one-off normalization; USDm)'
Write-Output 'Period Revenue NetIncome D&A Capex CoreWC LoanInvest NetBorrow OwnerCash Margin'
foreach ($row in $history) {
    [decimal]$ownerCash = $row.NetIncome + $row.DA - $row.Capex - $row.CoreWC - $row.LoanInvestment + $row.NetBorrowing
    [decimal]$margin = $ownerCash / $row.Revenue * 100
    Write-Output ("{0,-6} {1,7:N0} {2,9:N0} {3,4:N0} {4,5:N0} {5,6:N0} {6,10:N0} {7,9:N0} {8,9:N0} {9,7:N2}%" -f $row.Period,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.CoreWC,$row.LoanInvestment,$row.NetBorrowing,$ownerCash,$margin)
}

[decimal]$probabilitySum = 0
foreach ($value in $probabilities.Values) { $probabilitySum += $value }
Write-Output ''
Write-Output 'Outcome probabilities'
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1:N2}%" -f $entry.Key, ($entry.Value * 100))
}
Write-Output ("Probability sum: {0} (difference from 1 = {1})" -f $probabilitySum, ($probabilitySum - [decimal]1))

Write-Output ''
Write-Output 'Year 8-10 owner-cash midpoint bridge (% of revenue; judgments, not guidance)'
Write-Output 'ID  Name                      NI     D&A  Capex CoreWC LoanInv NetBorrow OwnerCash  Range'
foreach ($row in $outcomes) {
    [decimal]$ownerCashMargin = $row.NetIncome + $row.DA - $row.Capex - $row.CoreWC - $row.LoanInvestment + $row.NetBorrowing
    Write-Output ("{0,-3} {1,-25} {2,5:N1}% {3,5:N1}% {4,5:N1}% {5,5:N1}% {6,7:N1}% {7,8:N1}% {8,9:N1}%  {9:N1}% to {10:N1}%" -f $row.ID,$row.Name,$row.NetIncome,$row.DA,$row.Capex,$row.CoreWC,$row.LoanInvestment,$row.NetBorrowing,$ownerCashMargin,$row.RangeLow,$row.RangeHigh)
}
Write-Output 'O6 has no meaningful going-concern mature margin because its defining event is restructuring/default.'
