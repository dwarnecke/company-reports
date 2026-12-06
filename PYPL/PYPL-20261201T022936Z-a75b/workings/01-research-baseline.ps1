$ErrorActionPreference = 'Stop'

# Source: PayPal FY2025 Form 10-K, income and cash flow statements and Notes 2, 8, 15-18.
# Source: PayPal Q3 2026 Form 10-Q, comparative income and cash flow statements and Notes 2, 3, 8, 12, 16-18.
# Sources: PayPal Q4/FY2025 and Q4/FY2024 earnings releases for exact fiscal payment volume.
# Order: FY2025, FY2024, FY2023, nine months 2026, nine months 2025. Amounts in USD millions or millions of shares.
$inputs = [ordered]@{
    Revenue                      = 33172d, 31797d, 29771d, 25619d, 24496d
    TransactionRevenue           = 29798d, 28842d, 26857d, 23044d, 21979d
    OtherValueAddedRevenue       = 3374d, 2955d, 2914d, 2575d, 2517d
    TransactionExpense           = 15987d, 15697d, 14385d, 12798d, 11735d
    TransactionAndCreditLosses   = 1720d, 1442d, 1682d, 1161d, 1330d
    OperatingIncome              = 6065d, 5325d, 5028d, 4317d, 4554d
    RestructuringAndOther        = 331d, 438d, -84d, 442d, 251d
    PretaxIncome                 = 6292d, 5329d, 5411d, 4077d, 4665d
    IncomeTaxExpense             = 1059d, 1182d, 1165d, 787d, 869d
    NetIncome                    = 5233d, 4147d, 4246d, 3290d, 3796d
    InterestExpense              = 441d, 382d, 347d, 375d, 330d
    DepreciationAndAmortization  = 963d, 1032d, 1072d, 735d, 729d
    IntangibleAmortization       = 175d, 207d, 226d, 98d, 142d
    CashCapex                    = 852d, 683d, 623d, 600d, 658d
    SbcCashFlowAddback           = 1002d, 1230d, 1475d, 767d, 792d
    SbcExpense                   = 1084d, 1293d, 1530d, 846d, 851d
    CapitalizedSoftwareSbc       = 134d, 109d, 52d, 90d, 101d
    TechnologyAndDevelopment     = 3103d, 2979d, 2973d, 2473d, 2299d
    AccountsReceivableCashFlow   = 144d, 85d, -114d, 124d, 11d
    OtherAssetsCashFlow          = -493d, -393d, -116d, 178d, -371d
    AccountsPayableCashFlow      = 4d, 83d, 7d, -53d, -6d
    OtherLiabilitiesCashFlow     = 599d, 798d, 97d, -37d, -119d
    RealizedTransactionLossCash  = -1318d, -1131d, -1188d, -980d, -1074d
    HfsOriginations              = 36730d, 24498d, 11470d, 36426d, 24040d
    HfsRepaymentsAndSales        = 35414d, 24352d, 10795d, 35558d, 23160d
    HfiPurchasesAndOriginations  = 20190d, 21807d, 25198d, 12322d, 15904d
    HfiRepaymentsAndSales        = 19688d, 20272d, 26660d, 11662d, 15945d
    HfsSaleAndValuationLoss      = 193d, 129d, 74d, 206d, 122d
    StrategicInvestmentGain      = 162d, -285d, 201d, -181d, 69d
    BusinessCombinationPrice     = 19d, 0d, 0d, 134d, 19d
    OperatingCashFlow            = 6416d, 7450d, 4843d, 4709d, 4032d
    TreasuryStockCashPurchases   = 6052d, 6047d, 5002d, 4553d, 4551d
    CashDividends                 = 130d, 0d, 0d, 370d, 0d
}

$fy2025PaymentVolume = 1793979d
$fy2024PaymentVolume = 1681150d
$fy2023PaymentVolume = 1528579d
$nineMonths2026PaymentVolume = 1437541d
$nineMonths2025PaymentVolume = 1318843d
$quarterPaymentVolume = 487138d
$quarterTransactions = 6796d
$quarterRevenue = 8584d
$quarterTransactionRevenue = 7711d
$quarterTransactionExpense = 4248d
$quarterTransactionAndCreditLosses = 386d
$quarterInterestOnCustomerBalances = 289d
$priorQuarterPaymentVolume = 458088d
$priorQuarterTransactionMargin = 3871d
$priorQuarterInterestOnCustomerBalances = 321d
$latestBasicShares = 830658298d
$quarterAverageDilutedShares = 858d
$quarterAverageBasicShares = 849d
$start2023Shares = 1136d
$end2025Shares = 920d
$endSeptember2026Shares = 837d
$cashAndInvestments = 13337d
$shortTermDebt = 2533d
$longTermDebt = 10939d
$creditMaturities = 1250d, 1083d, 1797d, 1512d, 1011d, 6700d
$happyReturnsGain = 339d
$adjustedFreeCashFlow = 2047d, 1832d, 1720d, 2095d # Q3 2026 earnings presentation, slide 17.
$fy2024EquityAndDebt = 20417d + 9879d + 1191d
$fy2025EquityAndDebt = 20256d + 9987d + 1596d
$valuationDateClosingPrice = 59.16d # Schwab quote, November 30, 2026, 4 p.m. ET.
$listPriceBps = 349d # PayPal U.S. merchant fees, PayPal Checkout.
$listPriceFixedFee = 0.49d
$examplePayment = 100d
$fy2022WorkingCapitalInputs = -163d, 118d, -35d, 856d # FY2024 10-K, cash flow statement.

function Get-TrailingTwelveMonths([decimal[]]$Values) {
    $Values[0] + $Values[3] - $Values[4]
}

if ((Get-TrailingTwelveMonths @(100d, 0d, 0d, 85d, 75d)) -ne 110d -or (1d / 8d) -ne 0.125d) {
    throw 'Known decimal calculation failed.'
}
Write-Output 'Known decimal calculations passed.'

for ($i = 0; $i -lt 5; $i++) {
    if (($inputs.Revenue[$i] -ne $inputs.TransactionRevenue[$i] + $inputs.OtherValueAddedRevenue[$i]) -or
        ($inputs.NetIncome[$i] -ne $inputs.PretaxIncome[$i] - $inputs.IncomeTaxExpense[$i])) {
        throw "Statement reconciliation failed at input column $i."
    }
}

$series = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $values = $inputs[$line]
    $series[$line] = @((Get-TrailingTwelveMonths $values), $values[0], $values[1], $values[2], $values[3], $values[4])
}

for ($i = 0; $i -lt 6; $i++) {
    $series['WorkingCapitalInvestment'] += @(-($series.AccountsReceivableCashFlow[$i] + $series.OtherAssetsCashFlow[$i] + $series.AccountsPayableCashFlow[$i] + $series.OtherLiabilitiesCashFlow[$i]))
    $series['HfsInvestment'] += @($series.HfsOriginations[$i] - $series.HfsRepaymentsAndSales[$i])
    $series['HfiInvestment'] += @($series.HfiPurchasesAndOriginations[$i] - $series.HfiRepaymentsAndSales[$i])
    $series['FreeCashFlow'] += @($series.OperatingCashFlow[$i] - $series.CashCapex[$i])
    $series['TransactionMargin'] += @($series.Revenue[$i] - $series.TransactionExpense[$i] - $series.TransactionAndCreditLosses[$i])
    $series['OperatingMarginPct'] += @(100d * $series.OperatingIncome[$i] / $series.Revenue[$i])
    $series['InterestCoverage'] += @($series.OperatingIncome[$i] / $series.InterestExpense[$i])
}

$results = foreach ($line in $series.Keys) {
    $values = $series[$line]
    [pscustomobject]@{ Line = $line; TTM = [decimal]::Round($values[0], 3); FY2025 = [decimal]::Round($values[1], 3); FY2024 = [decimal]::Round($values[2], 3); FY2023 = [decimal]::Round($values[3], 3); '9M2026' = [decimal]::Round($values[4], 3); '9M2025' = [decimal]::Round($values[5], 3) }
}
$results | Format-Table -AutoSize

$ttmPaymentVolume = $fy2025PaymentVolume + $nineMonths2026PaymentVolume - $nineMonths2025PaymentVolume
$quarterTransactionMargin = $quarterRevenue - $quarterTransactionExpense - $quarterTransactionAndCreditLosses
$quarterTransactionMarginExInterest = $quarterTransactionMargin - $quarterInterestOnCustomerBalances
$grossDebt = $shortTermDebt + $longTermDebt
$maturityTotal = 0d
foreach ($maturity in $creditMaturities) { $maturityTotal += $maturity }
$ttmAdjustedFreeCashFlow = 0d
foreach ($amount in $adjustedFreeCashFlow) { $ttmAdjustedFreeCashFlow += $amount }
$fy2022WorkingCapitalInvestment = 0d
foreach ($amount in $fy2022WorkingCapitalInputs) { $fy2022WorkingCapitalInvestment -= $amount }

[pscustomobject]@{
    TtmPaymentVolume                           = $ttmPaymentVolume
    TtmTransactionTakeRatePct                  = 100d * $series.TransactionRevenue[0] / $ttmPaymentVolume
    FY2025TransactionTakeRatePct               = 100d * $series.TransactionRevenue[1] / $fy2025PaymentVolume
    FY2024TransactionTakeRatePct               = 100d * $series.TransactionRevenue[2] / $fy2024PaymentVolume
    FY2023TransactionTakeRatePct               = 100d * $series.TransactionRevenue[3] / $fy2023PaymentVolume
    ListedCheckoutFeeOnHundredDollarPayment    = $examplePayment * $listPriceBps / 10000d + $listPriceFixedFee
    QuarterDollarsPerTransaction               = $quarterPaymentVolume / $quarterTransactions
    QuarterRevenuePerTransaction               = $quarterRevenue / $quarterTransactions
    QuarterTransactionRevenuePerTransaction    = $quarterTransactionRevenue / $quarterTransactions
    QuarterDirectCostPerTransaction            = ($quarterTransactionExpense + $quarterTransactionAndCreditLosses) / $quarterTransactions
    QuarterMarginExCustomerInterestPerTxn      = $quarterTransactionMarginExInterest / $quarterTransactions
    QuarterMarginExCustomerInterestBps         = 10000d * $quarterTransactionMarginExInterest / $quarterPaymentVolume
    PriorQuarterMarginExCustomerInterestBps    = 10000d * ($priorQuarterTransactionMargin - $priorQuarterInterestOnCustomerBalances) / $priorQuarterPaymentVolume
    DilutedShareProxyMillions                   = $latestBasicShares / 1000000d + $quarterAverageDilutedShares - $quarterAverageBasicShares
    OutstandingShareDeclineSinceFY2022Pct      = 100d * (1d - $latestBasicShares / 1000000d / $start2023Shares)
    OutstandingShareDeclineSinceFY2025Pct      = 100d * (1d - $latestBasicShares / 1000000d / $end2025Shares)
    NetSharesRetired9M2026Millions              = $end2025Shares - $endSeptember2026Shares
    GrossDebtCarryingAmount                    = $grossDebt
    NetDebtBeforeOperatingCashRequirements     = $grossDebt - $cashAndInvestments
    ContractualDebtMaturitiesExCommercialPaper = $maturityTotal
    FY2023OperatingIncomeExHappyReturnsGain    = $series.OperatingIncome[3] - $happyReturnsGain
    FY2022WorkingCapitalInvestment             = $fy2022WorkingCapitalInvestment
    FY2025ReportedEffectiveTaxRatePct          = 100d * $series.IncomeTaxExpense[1] / $series.PretaxIncome[1]
    FY2025AfterTaxReturnOnGrossBookCapitalPct  = 100d * $series.OperatingIncome[1] * (1d - $series.IncomeTaxExpense[1] / $series.PretaxIncome[1]) / (($fy2024EquityAndDebt + $fy2025EquityAndDebt) / 2d)
    TtmIssuerAdjustedFreeCashFlow              = $ttmAdjustedFreeCashFlow
    TtmFreeCashFlowAfterHfiLoanInvestment      = $series.FreeCashFlow[0] - $series.HfiInvestment[0]
    TtmRepurchasesAndDividends                 = $series.TreasuryStockCashPurchases[0] + $series.CashDividends[0]
    EquityMarketCapAtLatestFiledBasicCount     = $valuationDateClosingPrice * $latestBasicShares / 1000000d
} | Format-List
