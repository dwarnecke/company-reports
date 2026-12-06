$ErrorActionPreference = 'Stop'

# USD millions except shares. Debt excludes lease liabilities in net borrowing,
# but balance-sheet debt below shows both financial debt and leases.
[decimal]$known = [decimal]10 - [decimal]4
if ($known -ne [decimal]6) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 10 - 4 = $known"

$capital = @(
    [pscustomobject]@{ Year = 2021; Capex = [decimal]630; LoanInvestment = [decimal]2573; Buybacks = [decimal]486; Acquisitions = [decimal]51; NetBorrowing = [decimal]2480 },
    [pscustomobject]@{ Year = 2022; Capex = [decimal]455; LoanInvestment = [decimal]2314; Buybacks = [decimal]147; Acquisitions = [decimal]0; NetBorrowing = [decimal]1084 },
    [pscustomobject]@{ Year = 2023; Capex = [decimal]509; LoanInvestment = [decimal]1485; Buybacks = [decimal]356; Acquisitions = [decimal]0; NetBorrowing = [decimal]122 },
    [pscustomobject]@{ Year = 2024; Capex = [decimal]860; LoanInvestment = [decimal]3412; Buybacks = [decimal]1; Acquisitions = [decimal]6; NetBorrowing = [decimal]2011 },
    [pscustomobject]@{ Year = 2025; Capex = [decimal]1327; LoanInvestment = [decimal]6659; Buybacks = [decimal]1; Acquisitions = [decimal]0; NetBorrowing = [decimal]2962 }
)

[decimal]$capexTotal = 0
[decimal]$loanTotal = 0
[decimal]$buybackTotal = 0
[decimal]$acquisitionTotal = 0
[decimal]$borrowingTotal = 0
foreach ($row in $capital) {
    $capexTotal += $row.Capex
    $loanTotal += $row.LoanInvestment
    $buybackTotal += $row.Buybacks
    $acquisitionTotal += $row.Acquisitions
    $borrowingTotal += $row.NetBorrowing
}
Write-Output "`nFive-year capital allocation totals (2021-2025):"
Write-Output "Capex=$capexTotal; loan-book investment=$loanTotal; buybacks=$buybackTotal; acquisitions=$acquisitionTotal; net borrowing=$borrowingTotal"

[decimal]$eligibleLiquidity = [decimal]8126
[decimal]$minimumOperatingBalance = [decimal]3000
[decimal]$excessAssets = $eligibleLiquidity - $minimumOperatingBalance
[decimal]$ttmRevenue = [decimal]38523
[decimal]$ttmCapex = [decimal]1642
[decimal]$ttmOrdinaryWC = [decimal]1524
[decimal]$daysRevenue = [decimal]365 * $minimumOperatingBalance / $ttmRevenue
[decimal]$reinvestmentCoverage = $minimumOperatingBalance / ($ttmCapex + $ttmOrdinaryWC)
Write-Output "`nExcess-liquidity judgment:"
Write-Output ("Eligible liquidity={0}; minimum operating balance={1}; excess assets={2}; minimum={3:N2} days of TTM revenue and {4:N4}x TTM capex plus ordinary WC investment" -f $eligibleLiquidity, $minimumOperatingBalance, $excessAssets, $daysRevenue, $reinvestmentCoverage)

[decimal]$financialDebt = [decimal]13190
[decimal]$leaseLiabilities = [decimal]2964
[decimal]$totalDebt = $financialDebt + $leaseLiabilities
[decimal]$netDebt = $totalDebt - $eligibleLiquidity
Write-Output "Financial debt=$financialDebt; lease liabilities=$leaseLiabilities; total debt=$totalDebt; research net debt including leases=$netDebt"

[decimal]$coverShares = [decimal]50696802
[decimal]$incrementalRSUs = [decimal]119
[decimal]$dilutedShares = $coverShares + $incrementalRSUs
Write-Output "`nShare count: cover shares=$coverShares; incremental diluted RSUs=$incrementalRSUs; best-supported diluted shares=$dilutedShares"
