$ErrorActionPreference = 'Stop'

# Apple FY2026 10-K, Item 8, in USD millions unless specified. FY2024 balance sheet
# inputs are from Apple's FY2025 10-K. Cash-flow components retain filed signs.
$annual = @(
    @{ Year=2026; Revenue=478834; Ebit=158063; Pretax=159237; Tax=27062; Cash=36305; Securities=100630; Debt=80111; Equity=112093; CFO=145097; Capex=9041; SBC=13789; Buybacks=86390; Dividends=15721; EndShares=14532.259; Trade=@(-3994,-6716,-8905,12171); Other=@(-21117,13703) }
    @{ Year=2025; Revenue=416161; Ebit=133050; Pretax=132729; Tax=20719; Cash=35934; Securities=96486; Debt=98657; Equity=73733; CFO=111482; Capex=12715; SBC=12863; Buybacks=90711; Dividends=15421; EndShares=14773.260; Trade=@(-6682,-347,1400,902); Other=@(-9197,-11076) }
    @{ Year=2024; Revenue=391035; Ebit=123216; Pretax=123485; Tax=29749; Cash=29943; Securities=126707; Debt=106629; Equity=56950; CFO=118254; Capex=9447; SBC=11688; Buybacks=94949; Dividends=15234; EndShares=15116.786; Trade=@(-3788,-1356,-1046,6020); Other=@(-11731,15552) }
)
# 10-K cover and Apple Q4 FY2026 Condensed Financial Statements, million shares.
$basicOct23 = 14532.182
$q4Basic = 14570.195
$q4Diluted = 14630.318
$fy23EndShares = 15550.061
$fy24StateAidTax = 10246
# 10-K Items 5 and 7 and Notes 6, 10, 11. November additions per 424B2 cover.
$oldPrincipal = @(9991,9300,5175,4956,3750,45506)
# November maturities fall in the following Apple fiscal year.
$newPrincipal = @(0,0,1500,1750,0,4250)
$commercialPaper = 1997
$commercialPaperRate = 0.038
$oneYearNotesInterest = 2400
$asrProgramsRemaining = @(14000,100000)
$licensedGrossBalances = @(29582,16061)
$ownedGrossBalances = @((8363+1539),(7514+1375))
$servicesGrossProfit = 93943
$productsGrossProfit = 139659
$ecbUsdPerEuro = 1.0707
$dmaFineEURm = 500
# Published Q3 and Q4 EPS impacts, multiplied by each quarter's diluted shares.
$refundEps = @(0.11,0.05)
$refundShares = @(14714.676,14630.318)

$annualResults = foreach ($year in $annual) {
    $tradeInvestment = -($year.Trade | Measure-Object -Sum).Sum
    $otherInvestment = -($year.Other | Measure-Object -Sum).Sum
    [pscustomobject]@{
        Year = $year.Year
        TradeWCInvestment = $tradeInvestment
        BroadOpsInvestment = $tradeInvestment + $otherInvestment
        EBITMargin = [Math]::Round(100 * $year.Ebit / $year.Revenue, 2)
        CFOminusCapex = $year.CFO - $year.Capex
        CFOminusCapexAndSBC = $year.CFO - $year.Capex - $year.SBC
        Distributions = $year.Buybacks + $year.Dividends
        BookCapitalExFinancialAssets = $year.Equity + $year.Debt - $year.Cash - $year.Securities
    }
}
$annualResults | Format-Table -AutoSize
$annualResults | ConvertTo-Csv -NoTypeInformation
$current = $annual[0]
$previous = $annual[1]
$effectiveTax = $current.Tax / $current.Pretax
$priorNormalizedTax = ($previous.Tax + 486) / $previous.Pretax
$capital26 = $annualResults[0].BookCapitalExFinancialAssets
$capital25 = $annualResults[1].BookCapitalExFinancialAssets
$capital24 = $annualResults[2].BookCapitalExFinancialAssets
$coverageInterest = $oneYearNotesInterest + $commercialPaper * $commercialPaperRate
"Current diluted shares, millions (proxy): {0:N3}" -f ($basicOct23 + $q4Diluted - $q4Basic)
"FY23-26 net share count reduction: {0:P2}" -f (1 - $current.EndShares / $fy23EndShares)
"FY26 total liquidity, current liquidity, net financial assets (USDm): $($current.Cash + $current.Securities), $($current.Cash + 20417), $($current.Cash + $current.Securities - $current.Debt)"
"Existing term debt principal (USDm): $([string]::Join(', ', $oldPrincipal))"
$postIssueMaturities = for ($i = 0; $i -lt $oldPrincipal.Count; $i++) { $oldPrincipal[$i] + $newPrincipal[$i] }
"Pro forma term debt principal (USDm): $([string]::Join(', ', $postIssueMaturities))"
"FY26 EBIT/next-year interest proxy: {0:N1}x, dollar denominator {1:N0}m" -f ($current.Ebit / $coverageInterest), $coverageInterest
"Current liquid assets / next-year principal plus proxy interest: {0:N1}x" -f (($current.Cash + 20417) / ($oldPrincipal[0] + $commercialPaper + $coverageInterest))
"Simple book ROIC FY26 and normalized FY25: {0:P1}, {1:P1}" -f ($current.Ebit * (1-$effectiveTax) / (($capital26+$capital25)/2)), ($previous.Ebit * (1-$priorNormalizedTax) / (($capital25+$capital24)/2))
"FY24 adjusted net income (USDm): $(93736 + $fy24StateAidTax)"
"FY26 disclosed quarterly refund impacts, after-tax approximation (USDm): {0:N0}" -f ($refundEps[0]*$refundShares[0]+$refundEps[1]*$refundShares[1])
"Licensed and owned gross intangibles increases (USDm): $($licensedGrossBalances[0]-$licensedGrossBalances[1]), $($ownedGrossBalances[0]-$ownedGrossBalances[1])"
"Services share of company gross profit: {0:P1}" -f ($servicesGrossProfit / ($servicesGrossProfit + $productsGrossProfit))
"Repurchase authorization remaining (USDm): $(($asrProgramsRemaining | Measure-Object -Sum).Sum)"
"EU DMA fine at December 21 ECB spot rate (USDm): {0:N2}" -f ($dmaFineEURm*$ecbUsdPerEuro)
