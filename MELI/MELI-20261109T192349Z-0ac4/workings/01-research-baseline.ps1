$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions. Ratios are calculated from the exact
# filing values below; 2021-22 are as filed and 2023-25 use the 2025 10-K's
# recast presentation.

[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 2 + 3 = $known"

$ttm = [ordered]@{
    Revenue = @{ FY2025 = [decimal]28893; YTD2026 = [decimal]29764; YTD2025 = [decimal]20134 }
    NetIncome = @{ FY2025 = [decimal]1997; YTD2026 = [decimal]1331; YTD2025 = [decimal]1438 }
    DA = @{ FY2025 = [decimal]818; YTD2026 = [decimal]844; YTD2025 = [decimal]580 }
    Capex = @{ FY2025 = [decimal]1327; YTD2026 = [decimal]1215; YTD2025 = [decimal]900 }
    OperatingWCInvestment = @{ FY2025 = [decimal]602; YTD2026 = [decimal]1472; YTD2025 = [decimal]550 }
    LoanBookInvestment = @{ FY2025 = [decimal]6659; YTD2026 = [decimal]6212; YTD2025 = [decimal]4586 }
    NetBorrowing = @{ FY2025 = [decimal]2962; YTD2026 = [decimal]3860; YTD2025 = [decimal]1563 }
}

Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025):"
$ttmResults = [ordered]@{}
foreach ($entry in $ttm.GetEnumerator()) {
    [decimal]$result = $entry.Value.FY2025 + $entry.Value.YTD2026 - $entry.Value.YTD2025
    $ttmResults[$entry.Key] = $result
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $entry.Key, $entry.Value.FY2025, $entry.Value.YTD2026, $entry.Value.YTD2025, $result)
}

[decimal]$ownerCashFlow = $ttmResults.NetIncome + $ttmResults.DA - $ttmResults.Capex - $ttmResults.OperatingWCInvestment - $ttmResults.LoanBookInvestment + $ttmResults.NetBorrowing
Write-Output ("Owner cash flow: {0} + {1} - {2} - {3} - {4} + {5} = {6}" -f $ttmResults.NetIncome, $ttmResults.DA, $ttmResults.Capex, $ttmResults.OperatingWCInvestment, $ttmResults.LoanBookInvestment, $ttmResults.NetBorrowing, $ownerCashFlow)

# Ordinary operating working-capital investment is the negative of the net
# cash-flow statement effects for receivables, inventory, other operating
# assets, accounts payable/accruals and other operating liabilities. It excludes
# loan receivables, customer-funds restrictions, settlement payables and leases.
$history = @(
    [pscustomobject]@{ Year = 2021; Revenue = [decimal]7069; GrossProfit = [decimal]3005; OperatingIncome = [decimal]441; NetIncome = [decimal]83; Capex = [decimal]630; DA = [decimal]204; SBC = [decimal]1; WCInvestment = [decimal]1118 },
    [pscustomobject]@{ Year = 2022; Revenue = [decimal]10537; GrossProfit = [decimal]5163; OperatingIncome = [decimal]1034; NetIncome = [decimal]482; Capex = [decimal]455; DA = [decimal]403; SBC = [decimal]1; WCInvestment = [decimal]761 },
    [pscustomobject]@{ Year = 2023; Revenue = [decimal]15107; GrossProfit = [decimal]7590; OperatingIncome = [decimal]2207; NetIncome = [decimal]987; Capex = [decimal]509; DA = [decimal]524; SBC = [decimal]1; WCInvestment = [decimal]232 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]20777; GrossProfit = [decimal]9577; OperatingIncome = [decimal]2631; NetIncome = [decimal]1911; Capex = [decimal]860; DA = [decimal]617; SBC = [decimal]0; WCInvestment = [decimal]1438 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]28893; GrossProfit = [decimal]12858; OperatingIncome = [decimal]3201; NetIncome = [decimal]1997; Capex = [decimal]1327; DA = [decimal]818; SBC = [decimal]1; WCInvestment = [decimal]602 }
)

Write-Output "`nFive-year history and ratios:"
foreach ($row in $history) {
    $grossMargin = [decimal]100 * $row.GrossProfit / $row.Revenue
    $operatingMargin = [decimal]100 * $row.OperatingIncome / $row.Revenue
    $netMargin = [decimal]100 * $row.NetIncome / $row.Revenue
    $capexRatio = [decimal]100 * $row.Capex / $row.Revenue
    $daRatio = [decimal]100 * $row.DA / $row.Revenue
    $wcRatio = [decimal]100 * $row.WCInvestment / $row.Revenue
    $sbcRatio = [decimal]100 * $row.SBC / $row.Revenue
    Write-Output ("{0}: revenue={1}; gross margin={2:N4}%; operating margin={3:N4}%; net margin={4:N4}%; capex/revenue={5:N4}%; D&A/revenue={6:N4}%; WC investment/revenue={7:N4}%; SBC/revenue={8:N4}%" -f $row.Year, $row.Revenue, $grossMargin, $operatingMargin, $netMargin, $capexRatio, $daRatio, $wcRatio, $sbcRatio)
}

$segments = @(
    [pscustomobject]@{ Year = '2021'; Region = 'Brazil'; Revenue = [decimal]3909.585; DirectContribution = [decimal]676.377 },
    [pscustomobject]@{ Year = '2021'; Region = 'Argentina'; Revenue = [decimal]1531.027; DirectContribution = [decimal]533.222 },
    [pscustomobject]@{ Year = '2021'; Region = 'Mexico'; Revenue = [decimal]1172.358; DirectContribution = [decimal]33.507 },
    [pscustomobject]@{ Year = '2021'; Region = 'Other'; Revenue = [decimal]456.439; DirectContribution = [decimal]75.913 },
    [pscustomobject]@{ Year = '2022'; Region = 'Brazil'; Revenue = [decimal]5666; DirectContribution = [decimal]949 },
    [pscustomobject]@{ Year = '2022'; Region = 'Argentina'; Revenue = [decimal]2500; DirectContribution = [decimal]1012 },
    [pscustomobject]@{ Year = '2022'; Region = 'Mexico'; Revenue = [decimal]1864; DirectContribution = [decimal]285 },
    [pscustomobject]@{ Year = '2022'; Region = 'Other'; Revenue = [decimal]507; DirectContribution = [decimal]26 },
    [pscustomobject]@{ Year = '2023 recast'; Region = 'Brazil'; Revenue = [decimal]7821; DirectContribution = [decimal]1861 },
    [pscustomobject]@{ Year = '2023 recast'; Region = 'Mexico'; Revenue = [decimal]3071; DirectContribution = [decimal]700 },
    [pscustomobject]@{ Year = '2023 recast'; Region = 'Argentina'; Revenue = [decimal]3550; DirectContribution = [decimal]1680 },
    [pscustomobject]@{ Year = '2023 recast'; Region = 'Other'; Revenue = [decimal]665; DirectContribution = [decimal]50 },
    [pscustomobject]@{ Year = '2024'; Region = 'Brazil'; Revenue = [decimal]11406; DirectContribution = [decimal]2286 },
    [pscustomobject]@{ Year = '2024'; Region = 'Mexico'; Revenue = [decimal]4664; DirectContribution = [decimal]854 },
    [pscustomobject]@{ Year = '2024'; Region = 'Argentina'; Revenue = [decimal]3818; DirectContribution = [decimal]1675 },
    [pscustomobject]@{ Year = '2024'; Region = 'Other'; Revenue = [decimal]889; DirectContribution = [decimal]117 },
    [pscustomobject]@{ Year = '2025'; Region = 'Brazil'; Revenue = [decimal]15201; DirectContribution = [decimal]2075 },
    [pscustomobject]@{ Year = '2025'; Region = 'Mexico'; Revenue = [decimal]6475; DirectContribution = [decimal]1171 },
    [pscustomobject]@{ Year = '2025'; Region = 'Argentina'; Revenue = [decimal]5962; DirectContribution = [decimal]2481 },
    [pscustomobject]@{ Year = '2025'; Region = 'Other'; Revenue = [decimal]1255; DirectContribution = [decimal]176 },
    [pscustomobject]@{ Year = '9M2025'; Region = 'Brazil'; Revenue = [decimal]10564; DirectContribution = [decimal]1558 },
    [pscustomobject]@{ Year = '9M2025'; Region = 'Mexico'; Revenue = [decimal]4379; DirectContribution = [decimal]790 },
    [pscustomobject]@{ Year = '9M2025'; Region = 'Argentina'; Revenue = [decimal]4350; DirectContribution = [decimal]1881 },
    [pscustomobject]@{ Year = '9M2025'; Region = 'Other'; Revenue = [decimal]841; DirectContribution = [decimal]116 },
    [pscustomobject]@{ Year = '9M2026'; Region = 'Brazil'; Revenue = [decimal]16305; DirectContribution = [decimal]1418 },
    [pscustomobject]@{ Year = '9M2026'; Region = 'Mexico'; Revenue = [decimal]6742; DirectContribution = [decimal]996 },
    [pscustomobject]@{ Year = '9M2026'; Region = 'Argentina'; Revenue = [decimal]5355; DirectContribution = [decimal]1843 },
    [pscustomobject]@{ Year = '9M2026'; Region = 'Other'; Revenue = [decimal]1362; DirectContribution = [decimal]174 }
)

Write-Output "`nGeographic direct-contribution margins:"
foreach ($row in $segments) {
    $margin = [decimal]100 * $row.DirectContribution / $row.Revenue
    Write-Output ("{0} {1}: revenue={2}; direct contribution={3}; margin={4:N4}%" -f $row.Year, $row.Region, $row.Revenue, $row.DirectContribution, $margin)
}
