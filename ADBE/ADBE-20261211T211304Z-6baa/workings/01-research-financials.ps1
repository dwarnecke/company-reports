$ErrorActionPreference = 'Stop'

# All statement inputs are USD millions, including the Adobe filings' cash-flow signs.
# FY2026 income and balance sheet: December 9, 2026 Form 8-K, Exhibit 99.1.
# FY2026 cash flow: August 28 Form 10-Q nine months plus Exhibit 99.1 fourth quarter.
# FY2025-23: FY2025 Form 10-K, Consolidated Statements of Income and Cash Flows.
$history = @(
    @{Year = 2023; Revenue = 19409; Subscription = 18284; GrossProfit = 17055; EBIT = 6650; NetIncome = 5428; Interest = 113; RD = 3473; DA = 872; SBC = 1718; Capex = 360; Acquisitions = 0; MixedPurchases = 53; CFO = 7302; Deferred = 536; OtherOperating = @(-159,-818,-49,146,-11); EBITAdjust = 0; Repurchases = 4400; SharesRepurchased = [decimal]'11.5'}
    @{Year = 2024; Revenue = 21505; Subscription = 20521; GrossProfit = 19147; EBIT = 6741; NetIncome = 5560; Interest = 169; RD = 3944; DA = 857; SBC = 1833; Capex = 183; Acquisitions = 0; MixedPurchases = 108; CFO = 8056; Deferred = 309; OtherOperating = @(143,-616,44,196,68); EBITAdjust = (1000 + 78); Repurchases = 9500; SharesRepurchased = [decimal]'17.5'}
    @{Year = 2025; Revenue = 23769; Subscription = 22904; GrossProfit = 21218; EBIT = 8706; NetIncome = 7130; Interest = 263; RD = 4294; DA = 818; SBC = 1942; Capex = 179; Acquisitions = 17; MixedPurchases = 134; CFO = 10031; Deferred = 771; OtherOperating = @(-275,-90,64,180,-45); EBITAdjust = 0; Repurchases = 11281; SharesRepurchased = [decimal]'30.8'}
    @{Year = 2026; Revenue = 26642; Subscription = 25871; GrossProfit = 23687; EBIT = 9428; NetIncome = 7293; Interest = 260; RD = 4829; DA = (582 + 228); SBC = (1582 + 520); Capex = (180 + 50); Acquisitions = (1560 + 296); MixedPurchases = (80 - 10); CFO = (7646 + 2802); Deferred = (71 + 235); OtherOperating = @(278,-497,67,-196,3,-129); EBITAdjust = (70 + 92 + 44 + 47); Repurchases = (6821 + 2024); SharesRepurchased = [decimal]'34.2'}
)
$year2025Capital = @{Equity = 11623; Debt = 6210; Cash = 5431; ShortTermInvestments = 1164}
$year2026Capital = @{Equity = 12161; Debt = (1349 + 4743); Cash = 4726; ShortTermInvestments = 1221}
$year2026Tax = 2100
$year2026Pretax = 9393
$augustSharesIssued = 601
$augustTreasuryShares = 210
$q4SharesReissuedEstimate = [decimal]'1'
$q4IncrementalDilutionEstimate = [decimal]'1'
$q4SharesRepurchased = [decimal]'8.2'
$shares2025QuarterDiluted = 417
$shares2026QuarterDiluted = 388
$year2026Revolver = 1500
$year2026CurrentDebt = 1349
$semrushPrice = 1874
$semrushPriorRevenue = [decimal]'443.6'

$known = [decimal]100 * [decimal]'1.05' * [decimal]'1.05'
if ($known -ne [decimal]'110.25') { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal check: $known"

$statementRows = foreach ($year in $history) {
    $operatingCashContribution = [decimal]$year.Deferred
    foreach ($change in $year.OtherOperating) {
        $operatingCashContribution += [decimal]$change
    }
    [pscustomobject]@{
        FY = $year.Year
        Revenue = $year.Revenue
        Subscription = $year.Subscription
        GrossProfit = $year.GrossProfit
        EBIT = $year.EBIT
        EBITPct = '{0:F2}' -f ([decimal]100 * $year.EBIT / $year.Revenue)
        EBITNormalized = $year.EBIT + $year.EBITAdjust
        NI = $year.NetIncome
        RD = $year.RD
        DA = $year.DA
        PPE = $year.Capex
        OperatingWCInvestmentProxy = -$operatingCashContribution
        DeferredRevenueCashContribution = $year.Deferred
        SBC = $year.SBC
        Acquisitions = $year.Acquisitions
        MixedPurchases = $year.MixedPurchases
        CFO = $year.CFO
        Interest = $year.Interest
        RepurchaseUSDPerDeliveredShare = '{0:F2}' -f ([decimal]$year.Repurchases / $year.SharesRepurchased)
    }
}
$statementRows | Format-Table -Property * -AutoSize | Out-String -Width 270 | Write-Output

$capital2025 = [decimal]$year2025Capital.Equity + $year2025Capital.Debt - $year2025Capital.Cash - $year2025Capital.ShortTermInvestments
$capital2026 = [decimal]$year2026Capital.Equity + $year2026Capital.Debt - $year2026Capital.Cash - $year2026Capital.ShortTermInvestments
$averageCapital = ($capital2025 + $capital2026) / [decimal]2
$taxRate = [decimal]$year2026Tax / $year2026Pretax
$normalizedNOPAT = [decimal]$statementRows[-1].EBITNormalized * (1 - $taxRate)
$shareEstimate = [decimal]$augustSharesIssued - $augustTreasuryShares - $q4SharesRepurchased + $q4SharesReissuedEstimate + $q4IncrementalDilutionEstimate
'FY26 book capital return proxy: {0:P2}; normalized NOPAT: {1:F1}; capital FY25/FY26: {2:F1}/{3:F1}' -f ($normalizedNOPAT / $averageCapital), $normalizedNOPAT, $capital2025, $capital2026
'FY26 EBIT interest coverage: {0:F2}x; liquidity plus last reported undrawn revolver: {1}; current debt: {2}' -f ([decimal]$history[-1].EBIT / $history[-1].Interest), ($year2026Capital.Cash + $year2026Capital.ShortTermInvestments + $year2026Revolver), $year2026CurrentDebt
'FY26 end diluted common share estimate, millions: {0:F1}; Q4 diluted average share change YoY: {1:P2}' -f $shareEstimate, ([decimal]$shares2026QuarterDiluted / $shares2025QuarterDiluted - 1)
'Semrush acquisition price divided by prior standalone revenue: {0:F2}x' -f ([decimal]$semrushPrice / $semrushPriorRevenue)

