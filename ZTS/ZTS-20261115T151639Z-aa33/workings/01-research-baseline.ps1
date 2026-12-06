$ErrorActionPreference = 'Stop'

# Zoetis research-stage calculations. All monetary inputs are USD millions.
# Sources: Zoetis 2021-2025 Forms 10-K and Q3 2026 Form 10-Q.
# Working-capital investment is the negative of the six reported operating
# asset/liability cash-flow changes, net of acquisitions and divestitures.

function D([string]$n) { return [decimal]::Parse($n, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { return [math]::Round(($n / $d) * (D '100'), 2) }

if ((D '2') + (D '3') -ne (D '5')) { throw 'Decimal arithmetic self-test failed.' }

$annual = @(
    [pscustomobject]@{ Year=2021; Revenue=D '7776'; GrossProfit=D '5473'; OperatingIncome=D '2760'; NetIncome=D '2037'; DA=D '448'; Capex=D '477'; SBC=D '58'; WCInvestment=D '343'; Buybacks=D '743'; Dividends=D '474'; Acquisitions=D '14'; NetBorrowing=D '-604' },
    [pscustomobject]@{ Year=2022; Revenue=D '8080'; GrossProfit=D '5626'; OperatingIncome=D '2917'; NetIncome=D '2114'; DA=D '465'; Capex=D '586'; SBC=D '62'; WCInvestment=D '699'; Buybacks=D '1594'; Dividends=D '611'; Acquisitions=D '312'; NetBorrowing=D '1350' },
    [pscustomobject]@{ Year=2023; Revenue=D '8544'; GrossProfit=D '5983'; OperatingIncome=D '3016'; NetIncome=D '2344'; DA=D '491'; Capex=D '732'; SBC=D '60'; WCInvestment=D '512'; Buybacks=D '1092'; Dividends=D '692'; Acquisitions=D '155'; NetBorrowing=D '-1349' },
    [pscustomobject]@{ Year=2024; Revenue=D '9256'; GrossProfit=D '6537'; OperatingIncome=D '3339'; NetIncome=D '2486'; DA=D '497'; Capex=D '655'; SBC=D '74'; WCInvestment=D '-79'; Buybacks=D '1858'; Dividends=D '786'; Acquisitions=D '8'; NetBorrowing=D '-3' },
    [pscustomobject]@{ Year=2025; Revenue=D '9467'; GrossProfit=D '6801'; OperatingIncome=D '3546'; NetIncome=D '2673'; DA=D '487'; Capex=D '621'; SBC=D '83'; WCInvestment=D '408'; Buybacks=D '3235'; Dividends=D '889'; Acquisitions=D '24'; NetBorrowing=D '2498' }
)

$fy2025 = [pscustomobject]@{ Revenue=D '9467'; NetIncome=D '2673'; DA=D '487'; Capex=D '621'; WCInvestment=D '408'; Acquisitions=D '24'; NetBorrowing=D '2498' }
$ytd2026 = [pscustomobject]@{ Revenue=D '7121'; NetIncome=D '1883'; DA=D '357'; Capex=D '334'; WCInvestment=D '583'; Acquisitions=D '155'; NetBorrowing=D '0' }
$ytd2025 = [pscustomobject]@{ Revenue=D '7094'; NetIncome=D '2049'; DA=D '365'; Capex=D '462'; WCInvestment=D '527'; Acquisitions=D '10'; NetBorrowing=D '498' }

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncome','DA','Capex','WCInvestment','Acquisitions','NetBorrowing')) {
    $ttm[$line] = $fy2025.$line + $ytd2026.$line - $ytd2025.$line
}
$ttm['OwnerCashPreBorrowing'] = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttm.Acquisitions
$ttm['OwnerCashIncludingBorrowing'] = $ttm.OwnerCashPreBorrowing + $ttm.NetBorrowing

$history = foreach ($a in $annual) {
    [pscustomobject]@{
        Year=$a.Year
        Revenue=$a.Revenue
        GrossMarginPct=Pct $a.GrossProfit $a.Revenue
        OperatingMarginPct=Pct $a.OperatingIncome $a.Revenue
        NetMarginPct=Pct $a.NetIncome $a.Revenue
        DAPct=Pct $a.DA $a.Revenue
        CapexPct=Pct $a.Capex $a.Revenue
        WCInvestmentPct=Pct $a.WCInvestment $a.Revenue
        SBCPct=Pct $a.SBC $a.Revenue
        OwnerCashPreBorrowing=$a.NetIncome + $a.DA - $a.Capex - $a.WCInvestment - $a.Acquisitions
        OwnerCashMarginPct=Pct ($a.NetIncome + $a.DA - $a.Capex - $a.WCInvestment - $a.Acquisitions) $a.Revenue
    }
}

# FY2025 approximate operating return on invested capital.
$operatingIncome2025 = (D '9467') - (D '2666') - (D '2378') - (D '698') - (D '128') - (D '51')
$taxRate2025 = (D '687') / (D '3360')
$nopat2025 = $operatingIncome2025 * ((D '1') - $taxRate2025)
$investedCapital2024 = (D '4770') + (D '6650') - (D '1987')
$investedCapital2025 = (D '3331') + (D '9150') - (D '2312')
$averageInvestedCapital = ($investedCapital2024 + $investedCapital2025) / (D '2')
$roic2025 = Pct $nopat2025 $averageInvestedCapital
$grossMargin2025 = Pct ((D '9467') - (D '2666')) (D '9467')
$usSegmentEarningsMargin2025 = Pct (D '3438') (D '5097')
$internationalSegmentEarningsMargin2025 = Pct (D '2264') (D '4254')
$ttmOwnerCashMargin = Pct $ttm.OwnerCashPreBorrowing $ttm.Revenue

# Latest balance sheet and operating-cash judgment.
$cash = D '1333'
$shortTermInvestments = D '200'
$restrictedCash = D '2'
$minimumOperatingCash = D '1000'
$excessAssets = $cash + $shortTermInvestments - $restrictedCash - $minimumOperatingCash
$grossDebt = D '9150'
$debtNetOfExcessAssets = $grossDebt - $excessAssets

# Cumulative capital allocation, 2021 through Q3 2026.
$capexTotal = ($annual | Measure-Object Capex -Sum).Sum + (D '334')
$acquisitionTotal = ($annual | Measure-Object Acquisitions -Sum).Sum + (D '155')
$buybackTotal = ($annual | Measure-Object Buybacks -Sum).Sum + (D '1690')
$dividendTotal = ($annual | Measure-Object Dividends -Sum).Sum + (D '666')
$netBorrowingTotal = ($annual | Measure-Object NetBorrowing -Sum).Sum
$sharesOutstanding2021 = D '472.574090'
$sharesOutstanding2026 = D '406.316147'
$shareCountReduction = $sharesOutstanding2021 - $sharesOutstanding2026
$shareCountReductionPct = Pct $shareCountReduction $sharesOutstanding2021
$revenueGrowthSince2020Pct = Pct ($ttm.Revenue - (D '6675')) (D '6675')
$netIncomeGrowthSince2020Pct = Pct ($ttm.NetIncome - (D '1638')) (D '1638')

# Company-identified pretax adjustment categories. Purchase accounting is
# shown but not treated as non-recurring because amortization is recurring and
# is already included in the D&A owner-cash bridge.
$oneOff = @(
    [pscustomobject]@{ Period='2021'; AcquisitionDivestiture=D '12'; SignificantItems=D '73'; PurchaseAccounting=D '175' },
    [pscustomobject]@{ Period='2022'; AcquisitionDivestiture=D '5'; SignificantItems=D '56'; PurchaseAccounting=D '160' },
    [pscustomobject]@{ Period='2023'; AcquisitionDivestiture=D '9'; SignificantItems=D '-33'; PurchaseAccounting=D '159' },
    [pscustomobject]@{ Period='2024'; AcquisitionDivestiture=D '18'; SignificantItems=D '79'; PurchaseAccounting=D '140' },
    [pscustomobject]@{ Period='2025'; AcquisitionDivestiture=D '2'; SignificantItems=D '82'; PurchaseAccounting=D '128' },
    [pscustomobject]@{ Period='TTM Q3-26'; AcquisitionDivestiture=(D '2')+(D '6')-(D '1'); SignificantItems=(D '82')+(D '241')-(D '62'); PurchaseAccounting=(D '128')+(D '89')-(D '97') }
)

'DECIMAL SELF-TEST: 2 + 3 = 5 (passed)'
''
'TTM BRIDGE (USD millions)'
[pscustomobject]@{
    Revenue=$ttm.Revenue; NetIncome=$ttm.NetIncome; DA=$ttm.DA; Capex=$ttm.Capex
    WCInvestment=$ttm.WCInvestment; AcquisitionsOtherReinvestment=$ttm.Acquisitions; NetBorrowing=$ttm.NetBorrowing
    OwnerCashPreBorrowing=$ttm.OwnerCashPreBorrowing
    OwnerCashIncludingBorrowing=$ttm.OwnerCashIncludingBorrowing
} | Format-List | Out-String -Width 200

'FIVE-YEAR HISTORY AND RATIOS'
$history | Format-Table -AutoSize | Out-String -Width 300

'FY2025 ROIC CROSS-CHECK'
[pscustomobject]@{
    GrossMarginPct=$grossMargin2025
    USSegmentEarningsMarginPct=$usSegmentEarningsMargin2025
    InternationalSegmentEarningsMarginPct=$internationalSegmentEarningsMargin2025
    OperatingIncome=$operatingIncome2025
    EffectiveTaxRatePct=[math]::Round($taxRate2025*(D '100'),2)
    NOPAT=[math]::Round($nopat2025,3)
    InvestedCapital2024=$investedCapital2024
    InvestedCapital2025=$investedCapital2025
    AverageInvestedCapital=$averageInvestedCapital
    ROICPct=$roic2025
    TTMOwnerCashMarginPct=$ttmOwnerCashMargin
} | Format-List | Out-String -Width 200

'BALANCE SHEET JUDGMENT (USD millions)'
[pscustomobject]@{
    Cash=$cash; ShortTermInvestments=$shortTermInvestments; RestrictedCash=$restrictedCash
    MinimumOperatingCash=$minimumOperatingCash; ExcessAssets=$excessAssets
    GrossDebt=$grossDebt; DebtNetOfExcessAssets=$debtNetOfExcessAssets
} | Format-List | Out-String -Width 200

'CAPITAL ALLOCATION, 2021 THROUGH Q3 2026 (USD millions)'
[pscustomobject]@{
    Capex=$capexTotal; Acquisitions=$acquisitionTotal; Buybacks=$buybackTotal
    Dividends=$dividendTotal; NetBorrowing=$netBorrowingTotal
    SharesOutstandingReductionMillions=$shareCountReduction
    ShareCountReductionPct=$shareCountReductionPct
    TTmRevenueGrowthSince2020Pct=$revenueGrowthSince2020Pct
    TTMNetIncomeGrowthSince2020Pct=$netIncomeGrowthSince2020Pct
} | Format-List | Out-String -Width 200

'COMPANY-IDENTIFIED PRETAX ADJUSTMENT CATEGORIES (USD millions)'
$oneOff | Format-Table -AutoSize | Out-String -Width 200
