$ErrorActionPreference = 'Stop'

# USD millions except per-share prices. Shares are in millions.
# QXO Q3 2026 Form 10-Q, cover, balance sheet and Notes 7–11.
$issuedCommon = [decimal]1039.958653
$preFunded = [decimal]42
$seriesA = [decimal]219.010074
$seriesAPreference = [decimal]1000
$seriesARate = [decimal]0.09
$seriesBDepositaryShares = [decimal]11.5
$seriesBMinimumRatio = [decimal]2.4737
$seriesBMaximumRatio = [decimal]3.0303
$seriesBPreference = [decimal]575
$seriesBRate = [decimal]0.055
$seriesBSmallPrice = [decimal]16.50
$seriesBLargePrice = [decimal]20.2126
$seriesCPreference = [decimal]3000
$seriesCConversion = [decimal]23.25
$seriesCRate = [decimal]0.0475
$stockAwards = [decimal]33.4
$warrants = @(
    @{ Shares = $seriesA * [decimal]0.50; Strike = [decimal]4.566 },
    @{ Shares = $seriesA * [decimal]0.25; Strike = [decimal]6.849 },
    @{ Shares = $seriesA * [decimal]0.25; Strike = [decimal]13.698 }
)
$illustrativeCommonPrice = [decimal]12.20

$cash = [decimal]528
$financeLeases = [decimal]60 + [decimal]132
$operatingLeases = [decimal]240 + [decimal]867
$principal = @(
    @{ Name = '2031 senior notes'; Balance = [decimal]1500; Coupon = [decimal]0.065 },
    @{ Name = '2032 term loan'; Balance = [decimal]850; Coupon = [decimal]0.059 },
    @{ Name = '2032 senior secured notes'; Balance = [decimal]2250; Coupon = [decimal]0.0675 },
    @{ Name = '2033 term loan'; Balance = [decimal]3000; Coupon = [decimal]0.059 },
    @{ Name = '2034 senior notes'; Balance = [decimal]1500; Coupon = [decimal]0.06875 }
)
$ablAvailability = [decimal]1870

$factor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }

$basicEconomic = $issuedCommon + $preFunded
$seriesBMin = $seriesBDepositaryShares * $seriesBMinimumRatio
$seriesBMax = $seriesBDepositaryShares * $seriesBMaximumRatio
$seriesCCommon = $seriesCPreference / $seriesCConversion
$seriesBAtPrice = $seriesBMax
if ($illustrativeCommonPrice -gt $seriesBLargePrice) {
    $seriesBAtPrice = $seriesBMin
} elseif ($illustrativeCommonPrice -ge $seriesBSmallPrice) {
    $seriesBAtPrice = $seriesBPreference / $illustrativeCommonPrice
}

$netWarrantShares = [decimal]0
$grossWarrantShares = [decimal]0
foreach ($warrant in $warrants) {
    $grossWarrantShares += $warrant.Shares
    if ($illustrativeCommonPrice -gt $warrant.Strike) {
        $netWarrantShares += $warrant.Shares * ($illustrativeCommonPrice - $warrant.Strike) / $illustrativeCommonPrice
    }
}

$grossDebt = [decimal]0
$currentRateInterest = [decimal]0
foreach ($instrument in $principal) {
    $grossDebt += $instrument.Balance
    $currentRateInterest += $instrument.Balance * $instrument.Coupon
}

[pscustomobject]@{
    IssuedCommon = $issuedCommon
    EconomicCommonBase = $basicEconomic
    SeriesAAsConverted = $seriesA
    SeriesBAsConvertedMin = $seriesBMin
    SeriesBAsConvertedMax = $seriesBMax
    SeriesCAsConverted = $seriesCCommon
    GrossPotentialSharesMin = $basicEconomic + $seriesA + $seriesBMin + $seriesCCommon + $grossWarrantShares + $stockAwards
    GrossPotentialSharesMax = $basicEconomic + $seriesA + $seriesBMax + $seriesCCommon + $grossWarrantShares + $stockAwards
    IllustrativeCommonPrice = $illustrativeCommonPrice
    NetWarrantSharesAtIllustrativePrice = $netWarrantShares
    IllustrativeCommonIncludingSeriesAAndBAndNetWarrants = $basicEconomic + $seriesA + $seriesBAtPrice + $netWarrantShares
    PreferredAnnualDividendsAllOutstanding = $seriesAPreference * $seriesARate + $seriesBPreference * $seriesBRate + $seriesCPreference * $seriesCRate
    GrossDebt = $grossDebt
    NetDebtFromFaceValue = $grossDebt - $cash
    FinanceLeases = $financeLeases
    OperatingLeases = $operatingLeases
    NetDebtIncludingFinanceLeases = $grossDebt + $financeLeases - $cash
    AnnualizedTermLoanAndNoteInterestAtQuarterEndRates = $currentRateInterest
    UnrestrictedCashPlusABLAvailability = $cash + $ablAvailability
} | Format-List
