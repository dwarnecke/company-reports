$ErrorActionPreference = 'Stop'

# Salesforce FY26/FY25 closing balance sheet inputs, USD millions.
$fiscal26 = @{ Equity=59142; Debt=14439; FinanceLeases=535; Cash=7327; Securities=2238; Strategic=7591 }
$fiscal25 = @{ Equity=61173; Debt=8433; FinanceLeases=678; Cash=8848; Securities=5184; Strategic=4852 }
$fiscal26OperatingIncome = [decimal]8331
$normalizedTax = [decimal]'0.23'
# October 2026 10-Q Note 8, principal in USD millions and contractual rates.
$notes = @(
    @(3500,'0.0450'), @(1500,'0.0370'), @(1000,'0.0150'), @(4250,'0.0465'),
    @(6000,'0.0437'), @(1500,'0.0195'), @(3750,'0.0490'), @(2750,'0.0520'),
    @(4500,'0.0555'), @(1250,'0.0270'), @(1500,'0.0640'), @(2000,'0.0290'),
    @(3750,'0.0655'), @(1250,'0.0305'), @(1000,'0.0670')
)
$marchOffering = @(0,3,6,7,8,10,12,14)
$annualCoupon = [decimal]0
$annualMarchCoupon = [decimal]0
foreach ($note in $notes) { $annualCoupon += [decimal]$note[0] * [decimal]$note[1] }
foreach ($index in $marchOffering) { $annualMarchCoupon += [decimal]$notes[$index][0] * [decimal]$notes[$index][1] }
$investedCapital = foreach ($balance in @($fiscal25,$fiscal26)) {
    [decimal]$balance.Equity + [decimal]$balance.Debt + [decimal]$balance.FinanceLeases -
        [decimal]$balance.Cash - [decimal]$balance.Securities - [decimal]$balance.Strategic
}
$averageInvestedCapital = ($investedCapital[0]+$investedCapital[1])/[decimal]2
[pscustomobject]@{
    FY25InvestedCapital = $investedCapital[0]
    FY26InvestedCapital = $investedCapital[1]
    AverageInvestedCapital = $averageInvestedCapital
    FY26NOPAT = $fiscal26OperatingIncome*([decimal]1-$normalizedTax)
    FY26AcquisitionInclusiveROIC = $fiscal26OperatingIncome*([decimal]1-$normalizedTax)/$averageInvestedCapital
    AnnualCouponAllBorrowings = $annualCoupon
    AnnualCouponMarchOffering = $annualMarchCoupon
    MarchOfferingWeightedCoupon = $annualMarchCoupon/[decimal]25000
} | Format-List
