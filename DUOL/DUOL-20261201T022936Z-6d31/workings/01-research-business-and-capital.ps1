$ErrorActionPreference = 'Stop'

# Inputs in USD millions and millions of accounts unless otherwise stated.
# 2025 Form 10-K Item 7 and Note 5, Q4 2024 letter metrics and 2023 Form 10-K Item 7.
# Q2 and Q3 2026 Form 10-Q, Items 1 and 2, supply the interim inputs.
$userMetrics = @(
    @{ Period = 'FY23'; MAU = 88.4; DAU = 26.9; PaidStart = 4.2; PaidEnd = 6.6; Subscription = 404.684; Months = 12 },
    @{ Period = 'FY24'; MAU = 116.7; DAU = 40.5; PaidStart = 6.6; PaidEnd = 9.5; Subscription = 607.531; Months = 12 },
    @{ Period = 'FY25'; MAU = 133.1; DAU = 52.7; PaidStart = 9.5; PaidEnd = 12.2; Subscription = 873.442; Months = 12 },
    @{ Period = 'Q3 2025'; MAU = 135.3; DAU = 50.5; PaidStart = 10.9; PaidEnd = 11.5; Subscription = 229.491; Months = 3 },
    @{ Period = 'Q3 2026'; MAU = 153.1; DAU = 64.9; PaidStart = 12.7; PaidEnd = 13.1; Subscription = 269.985; Months = 3 }
)

# Q3 2026 Form 10-Q cover, balance sheet, Notes 3 and 9, and Item 2.
# Q3 2026 shareholder letter, Financial Performance and Dilutive Securities.
[decimal]$cash = 1239.607
[decimal]$shortInvestments = 134.294
[decimal]$longInvestments = 110.120
[decimal]$investmentInSAFE = 1.400
[decimal]$fairValueCashAndInvestments = 1482.597
[decimal]$septCommon = 47.107
[decimal]$novemberClassA = 40.779003
[decimal]$novemberClassB = 6.399257
[decimal]$options = 0.482
[decimal]$strike = 20.36
[decimal]$restrictedStockUnits = 2.638
[decimal]$contingentFounderShares = 0.600
[decimal]$marketClose = 151.73 # Stock Analysis, 2026-11-30 daily close
[decimal]$buybacksThroughSept = 0.743049
[decimal]$buybacksThroughOct = 0.781439
[decimal]$buybackCostThroughOct = 82.0
[decimal]$buybackAuthorization = 400
[decimal]$fy23Basic = 42.526
[decimal]$fy24Basic = 44.936
[decimal]$fy25Basic = 46.628

[decimal]$factor = 1 + [decimal]0.10
if ([decimal]121 / ($factor * $factor) -ne [decimal]100) {
    throw 'Decimal calculation check failed.'
}

$metrics = foreach ($row in $userMetrics) {
    [decimal]$averagePaidProxy = ([decimal]$row.PaidStart + [decimal]$row.PaidEnd) / 2
    [pscustomobject]@{
        Period = $row.Period
        'DAU/MAU %' = [decimal]::Round(100 * [decimal]$row.DAU / [decimal]$row.MAU, 2)
        'End paid / average MAU %' = [decimal]::Round(100 * [decimal]$row.PaidEnd / [decimal]$row.MAU, 2)
        'Monthly subscription revenue per payer proxy USD' = [decimal]::Round(
            [decimal]$row.Subscription / $averagePaidProxy / [decimal]$row.Months, 2)
    }
}
$metrics | Format-Table -AutoSize

$nearTermLiquidity = $cash + $shortInvestments
$allCashAndInvestments = $nearTermLiquidity + $longInvestments
$novemberBasic = $novemberClassA + $novemberClassB
$netOptionsAtClose = $options * (1 - $strike / $marketClose)
$dilutionExFounder = $novemberBasic + $netOptionsAtClose + $restrictedStockUnits
$dilutionInclFounder = $dilutionExFounder + $contingentFounderShares

[pscustomobject]@{
    CashAndShortTermInvestmentsUSDm = $nearTermLiquidity
    CashAndInvestmentsIncludingSAFEUSDm = $allCashAndInvestments
    CarryingValueExcludingSAFEUSDm = $allCashAndInvestments - $investmentInSAFE
    FairValueExcludingSAFEUSDm = $fairValueCashAndInvestments - $investmentInSAFE
    November3BasicSharesMillions = $novemberBasic
    TreasuryStockMethodOptionSharesMillions = $netOptionsAtClose
    DilutedProxyExcludingFounderAwardsMillions = $dilutionExFounder
    DilutedProxyIncludingFounderAwardsMillions = $dilutionInclFounder
    OctoberIncrementalRepurchasesSharesMillions = $buybacksThroughOct - $buybacksThroughSept
    ImpliedAverageBuybackCostThroughOctoberUSD = $buybackCostThroughOct / $buybacksThroughOct
    RemainingAuthorizationThroughOctoberUSDm = $buybackAuthorization - $buybackCostThroughOct
    BasicShareGrowthFY24Percent = 100 * ($fy24Basic / $fy23Basic - 1)
    BasicShareGrowthFY25Percent = 100 * ($fy25Basic / $fy24Basic - 1)
    BasicShareGrowthSinceFY25ThroughSeptemberPercent = 100 * ($septCommon / $fy25Basic - 1)
    BasicShareGrowthSinceFY25ThroughNovember3Percent = 100 * ($novemberBasic / $fy25Basic - 1)
} | Format-List
