# Costco research-stage calculations.
# Currency: USD millions unless stated otherwise. Shares/members/warehouses are in millions/counts as labeled.
# Primary inputs: Costco FY2026 Form 10-K; Costco 2026-11-10 special-dividend release;
# U.S. Census AIES and MRTS; Walmart FY2026 Form 10-K.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Audited Costco inputs
$years = @(
    [pscustomobject]@{ Year = 2026; Revenue = [decimal]303154; NetSales = [decimal]297247; OpIncome = [decimal]11685; NetIncome = [decimal]9226; DA = [decimal]2674; Capex = [decimal]6435; SBC = [decimal]924; InventoryCashFlow = [decimal]-1153; AccountsPayableCashFlow = [decimal]2755; OtherOperatingAssetsLiabilitiesCashFlow = [decimal]718; CFO = [decimal]15817 },
    [pscustomobject]@{ Year = 2025; Revenue = [decimal]275235; NetSales = [decimal]269912; OpIncome = [decimal]10383; NetIncome = [decimal]8099; DA = [decimal]2426; Capex = [decimal]5498; SBC = [decimal]860; InventoryCashFlow = [decimal]559; AccountsPayableCashFlow = [decimal]404; OtherOperatingAssetsLiabilitiesCashFlow = [decimal]801; CFO = [decimal]13335 },
    [pscustomobject]@{ Year = 2024; Revenue = [decimal]254453; NetSales = [decimal]249625; OpIncome = [decimal]9285; NetIncome = [decimal]7367; DA = [decimal]2237; Capex = [decimal]4710; SBC = [decimal]818; InventoryCashFlow = [decimal]-2068; AccountsPayableCashFlow = [decimal]1938; OtherOperatingAssetsLiabilitiesCashFlow = [decimal]741; CFO = [decimal]11339 }
)

$fy2026Warehouses = [decimal]939
$currentWarehouses = [decimal]945
$paidMembersMillions = [decimal]84.1
$membershipFees = [decimal]5907
$grossMargin = [decimal]32968
$reportedSharesSep29Millions = [decimal]443.129349
$fy2026IncrementalDilutionMillions = [decimal]0.474
$fy2026WeightedAverageDilutedMillions = [decimal]444.427
$cashAndShortTermInvestments = [decimal]21301
$debtPrincipal = [decimal]6175
$specialDividendPerShare = [decimal]30
$announcedSpecialDividendTotal = [decimal]13300

# One-off tariff-refund inputs. Gross-margin impact was disclosed as three basis points (rounded).
$tariffRefundGrossMarginBasisPoints = [decimal]3
$tariffRefundEpsBenefit = [decimal]0.15

# Segment inputs
$segments = @(
    [pscustomobject]@{ Name = 'United States'; Revenue2026 = [decimal]219823; Revenue2025 = [decimal]200046; OpIncome2026 = [decimal]7647 },
    [pscustomobject]@{ Name = 'Canada'; Revenue2026 = [decimal]40561; Revenue2025 = [decimal]36923; OpIncome2026 = [decimal]2107 },
    [pscustomobject]@{ Name = 'Other International'; Revenue2026 = [decimal]42770; Revenue2025 = [decimal]38266; OpIncome2026 = [decimal]1931 }
)

# U.S. industry inputs (Census AIES, USD thousands) and monthly MRTS (USD millions).
$usIndustrySales2024Thousands = [decimal]769512208
$usIndustrySales2023Thousands = [decimal]751643842
$usIndustry2025JanSep = [decimal[]](60548,56907,64647,63171,67327,64968,65877,69144,61822)
$usIndustry2026JanSep = [decimal[]](62642,58553,66915,64632,70577,66667,68895,71159,64936)

# Competitor inputs
$samsNetSales2026 = [decimal]93015
$samsClubs2026 = [decimal]601
$costcoUsRevenue2026 = [decimal]219823
$costcoUsWarehouses2026 = [decimal]647

function Get-Percent([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq [decimal]0) { throw 'Zero denominator' }
    return ($Numerator / $Denominator) * [decimal]100
}

# Known decimal arithmetic check before the task calculations.
$known = [decimal]12.5 / [decimal]5
if ($known -ne [decimal]2.5) { throw "Decimal arithmetic check failed: $known" }
Write-Output "Known decimal check: 12.5 / 5 = $known (expected 2.5)"

Write-Output ''
Write-Output 'Financial baseline and reinvestment:'
foreach ($row in $years) {
    # Cash-flow statement signs: positive is a source of cash. Investment is therefore the negative of their sum.
    $workingCapitalInvestment = -($row.InventoryCashFlow + $row.AccountsPayableCashFlow + $row.OtherOperatingAssetsLiabilitiesCashFlow)
    $freeCashFlowAfterCapex = $row.CFO - $row.Capex
    $netFixedAssetInvestment = $row.Capex - $row.DA
    $opMargin = Get-Percent $row.OpIncome $row.Revenue
    Write-Output (("FY{0}: revenue={1:N0}; op income={2:N0}; op margin={3:N2}%; net income={4:N0}; D&A={5:N0}; capex={6:N0}; capex less D&A={7:N0}; working-capital investment={8:N0}; SBC={9:N0}; CFO less capex={10:N0}") -f $row.Year,$row.Revenue,$row.OpIncome,$opMargin,$row.NetIncome,$row.DA,$row.Capex,$netFixedAssetInvestment,$workingCapitalInvestment,$row.SBC,$freeCashFlowAfterCapex)
}

Write-Output ''
Write-Output 'Current share count and special dividend:'
$currentDilutedProxy = $reportedSharesSep29Millions + $fy2026IncrementalDilutionMillions
$specialDividendFromShares = $reportedSharesSep29Millions * $specialDividendPerShare
$preDividendNetCash = $cashAndShortTermInvestments - $debtPrincipal
$postDividendNetCash = $cashAndShortTermInvestments - $announcedSpecialDividendTotal - $debtPrincipal
Write-Output (("Latest reported basic shares (2026-09-29)={0:N3}m; diluted proxy={1:N3}m; FY2026 weighted-average diluted={2:N3}m") -f $reportedSharesSep29Millions,$currentDilutedProxy,$fy2026WeightedAverageDilutedMillions)
Write-Output (("Special dividend implied by Sep. 29 shares at USD 30/share={0:N1}m; company estimate={1:N0}m") -f $specialDividendFromShares,$announcedSpecialDividendTotal)
Write-Output (("Cash + short-term investments less debt principal: pre-dividend={0:N0}m; pro forma after announced dividend={1:N0}m (lease liabilities excluded)") -f $preDividendNetCash,$postDividendNetCash)

Write-Output ''
Write-Output 'Tariff-refund normalization (approximate because the disclosed basis-point effect is rounded):'
$tariffOperatingBenefit = $years[0].NetSales * ($tariffRefundGrossMarginBasisPoints / [decimal]10000)
$tariffAfterTaxBenefit = $tariffRefundEpsBenefit * $fy2026WeightedAverageDilutedMillions
$normalizedOperatingIncome = $years[0].OpIncome - $tariffOperatingBenefit
$normalizedNetIncome = $years[0].NetIncome - $tariffAfterTaxBenefit
Write-Output (("Operating benefit={0:N1}m; normalized operating income={1:N1}m; after-tax benefit={2:N1}m; normalized net income={3:N1}m") -f $tariffOperatingBenefit,$normalizedOperatingIncome,$tariffAfterTaxBenefit,$normalizedNetIncome)

Write-Output ''
Write-Output 'FY2026 unit economics (blended; not same-store cohorts):'
$revenuePerWarehouse = $years[0].Revenue / $fy2026Warehouses
$opIncomePerWarehouse = $years[0].OpIncome / $fy2026Warehouses
$operatingCostPerWarehouse = (($years[0].NetSales - $grossMargin) + [decimal]27190) / $fy2026Warehouses
$netSalesPerPaidMemberDollars = ($years[0].NetSales * [decimal]1000000) / ($paidMembersMillions * [decimal]1000000)
$feesPerPaidMemberDollars = ($membershipFees * [decimal]1000000) / ($paidMembersMillions * [decimal]1000000)
$feesAsPercentOpIncome = Get-Percent $membershipFees $years[0].OpIncome
Write-Output (("Revenue/warehouse={0:N1}m; operating income/warehouse={1:N1}m; merchandise cost + SG&A/warehouse={2:N1}m") -f $revenuePerWarehouse,$opIncomePerWarehouse,$operatingCostPerWarehouse)
Write-Output (("Net sales/paid member={0:N0}; membership-fee revenue/paid member={1:N2}; membership fees/op income={2:N1}%") -f $netSalesPerPaidMemberDollars,$feesPerPaidMemberDollars,$feesAsPercentOpIncome)
Write-Output (("Current warehouse count disclosed 2026-11-10={0:N0}") -f $currentWarehouses)

Write-Output ''
Write-Output 'Segments:'
foreach ($segment in $segments) {
    $growth = Get-Percent ($segment.Revenue2026 - $segment.Revenue2025) $segment.Revenue2025
    $margin = Get-Percent $segment.OpIncome2026 $segment.Revenue2026
    Write-Output (("{0}: revenue growth={1:N2}%; operating margin={2:N2}%") -f $segment.Name,$growth,$margin)
}

Write-Output ''
Write-Output 'U.S. warehouse-club/supercenter industry:'
$industryGrowth = Get-Percent ($usIndustrySales2024Thousands - $usIndustrySales2023Thousands) $usIndustrySales2023Thousands
$industry2025Ytd = ($usIndustry2025JanSep | Measure-Object -Sum).Sum
$industry2026Ytd = ($usIndustry2026JanSep | Measure-Object -Sum).Sum
$industryYtdGrowth = Get-Percent ($industry2026Ytd - $industry2025Ytd) $industry2025Ytd
Write-Output (("AIES 2024 sales={0:N1}bn; 2023={1:N1}bn; growth={2:N2}%") -f ($usIndustrySales2024Thousands/[decimal]1000000),($usIndustrySales2023Thousands/[decimal]1000000),$industryGrowth)
Write-Output (("MRTS Jan-Sep 2026={0:N0}m; Jan-Sep 2025={1:N0}m; growth={2:N2}%") -f $industry2026Ytd,$industry2025Ytd,$industryYtdGrowth)

Write-Output ''
Write-Output 'Costco U.S. versus Sam''s Club U.S. (different fiscal year-ends; Costco figure includes membership fees):'
$costcoUsRevenuePerWarehouse = $costcoUsRevenue2026 / $costcoUsWarehouses2026
$samsSalesPerClub = $samsNetSales2026 / $samsClubs2026
$unitProductivityRatio = $costcoUsRevenuePerWarehouse / $samsSalesPerClub
Write-Output (("Costco U.S. revenue/warehouse={0:N1}m; Sam's net sales/club={1:N1}m; ratio={2:N2}x") -f $costcoUsRevenuePerWarehouse,$samsSalesPerClub,$unitProductivityRatio)
