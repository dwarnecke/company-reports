# StandardAero (SARO) research-stage calculations
# All financial inputs are USD millions except share counts and per-share data.
# Sources: StandardAero 2025 Form 10-K, 2026 Q3 Form 10-Q, and 2024 S-1/A.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return [math]::Round(($numerator / $denominator) * (D '100'), 3) }

# Required arithmetic sanity check.
$sanity = (D '100') / (D '4')
if ($sanity -ne (D '25')) { throw "Decimal arithmetic sanity check failed." }

# TTM = FY2025 + 9M2026 - 9M2025.
$fy25 = [ordered]@{
    Revenue = D '6062.513'; NetIncome = D '277.417'; DA = D '193.664'; Capex = D '82.408'
    Intangibles = D '30.403'; Acquisitions = D '-1.285'; SBC = D '13.237'
    DebtProceeds = D '715.000'; DebtRepayments = D '738.449'; AgreementRepayments = D '2.058'
}
$ytd26 = [ordered]@{
    Revenue = D '4783.999'; NetIncome = D '270.007'; DA = D '147.193'; Capex = D '67.343'
    Intangibles = D '180.595'; Acquisitions = D '33.142'; SBC = D '15.743'
    DebtProceeds = D '455.000'; DebtRepayments = D '202.613'; AgreementRepayments = D '1.340'
}
$ytd25 = [ordered]@{
    Revenue = D '4462.493'; NetIncome = D '198.776'; DA = D '145.329'; Capex = D '66.733'
    Intangibles = D '30.000'; Acquisitions = D '-1.285'; SBC = D '10.017'
    DebtProceeds = D '545.000'; DebtRepayments = D '452.573'; AgreementRepayments = D '1.503'
}

# Cash-flow-statement changes in operating assets and liabilities.
# A negative sum is an investment/use of cash; reported investment below reverses its sign.
$wcFy25Changes = @((D '-73.722'), (D '-156.503'), (D '19.327'), (D '-15.816'), (D '41.385'), (D '11.296'), (D '-0.907'), (D '12.440'))
$wcYtd26Changes = @((D '-257.237'), (D '-263.884'), (D '75.159'), (D '4.756'), (D '140.367'), (D '-35.836'), (D '-0.438'), (D '-10.974'))
$wcYtd25Changes = @((D '-122.580'), (D '-210.300'), (D '-109.713'), (D '-21.150'), (D '92.353'), (D '28.633'), (D '-0.475'), (D '-24.699'))
$wcFy25CashEffect = ($wcFy25Changes | Measure-Object -Sum).Sum
$wcYtd26CashEffect = ($wcYtd26Changes | Measure-Object -Sum).Sum
$wcYtd25CashEffect = ($wcYtd25Changes | Measure-Object -Sum).Sum
$wcTtmCashEffect = $wcFy25CashEffect + $wcYtd26CashEffect - $wcYtd25CashEffect
$wcTtmInvestment = -$wcTtmCashEffect

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncome','DA','Capex','Intangibles','Acquisitions','SBC')) {
    $ttm[$line] = $fy25[$line] + $ytd26[$line] - $ytd25[$line]
}
$netBorrowingFy25 = $fy25.DebtProceeds - $fy25.DebtRepayments - $fy25.AgreementRepayments
$netBorrowingYtd26 = $ytd26.DebtProceeds - $ytd26.DebtRepayments - $ytd26.AgreementRepayments
$netBorrowingYtd25 = $ytd25.DebtProceeds - $ytd25.DebtRepayments - $ytd25.AgreementRepayments
$netBorrowingTtm = $netBorrowingFy25 + $netBorrowingYtd26 - $netBorrowingYtd25

# Acquisitions are entered as cash outflows (2025 was a net refund/inflow, hence negative).
$ownerCashFy25 = $fy25.NetIncome + $fy25.DA - $fy25.Capex - (-$wcFy25CashEffect) - $fy25.Intangibles - $fy25.Acquisitions + $netBorrowingFy25
$ownerCashYtd26 = $ytd26.NetIncome + $ytd26.DA - $ytd26.Capex - (-$wcYtd26CashEffect) - $ytd26.Intangibles - $ytd26.Acquisitions + $netBorrowingYtd26
$ownerCashYtd25 = $ytd25.NetIncome + $ytd25.DA - $ytd25.Capex - (-$wcYtd25CashEffect) - $ytd25.Intangibles - $ytd25.Acquisitions + $netBorrowingYtd25
$ownerCashBeforeNormalization = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $wcTtmInvestment - $ttm.Intangibles - $ttm.Acquisitions + $netBorrowingTtm

# Five-year history. Net income is attributable to common where the filing distinguishes it.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=D '3479.886'; OperatingIncome=D '157.664'; NetIncome=D '-30.712'; DA=D '196.357'; Capex=D '36.568'; WcInvestment=D '-4.068'; SBC=D '0'}
    [pscustomobject]@{Year=2022; Revenue=D '4150.478'; OperatingIncome=D '262.632'; NetIncome=D '-21.000'; DA=D '195.223'; Capex=D '41.240'; WcInvestment=D '143.963'; SBC=D '0'}
    [pscustomobject]@{Year=2023; Revenue=D '4563.284'; OperatingIncome=D '337.358'; NetIncome=D '-35.061'; DA=D '197.104'; Capex=D '55.129'; WcInvestment=D '99.310'; SBC=D '0'}
    [pscustomobject]@{Year=2024; Revenue=D '5237.161'; OperatingIncome=D '403.219'; NetIncome=D '10.974'; DA=D '187.080'; Capex=D '102.935'; WcInvestment=D '144.057'; SBC=D '17.376'}
    [pscustomobject]@{Year=2025; Revenue=D '6062.513'; OperatingIncome=D '551.069'; NetIncome=D '277.417'; DA=D '193.664'; Capex=D '82.408'; WcInvestment=(-$wcFy25CashEffect); SBC=D '13.237'}
)

# Approximate reported-business ROIC. Excess cash uses the research-stage judgment of a $100m minimum operating balance.
$tax25 = D '99.435'; $pretax25 = D '376.852'; $taxRate25 = $tax25 / $pretax25
$capital24 = (D '2231.426') + (D '2373.404') - ((D '102.581') - (D '100.000'))
$capital25 = (D '2214.605') + (D '2667.311') - ((D '289.717') - (D '100.000'))
$avgCapital25 = ($capital24 + $capital25) / (D '2')
$nopat25 = (D '551.069') * ((D '1') - $taxRate25)
$roic25 = $nopat25 / $avgCapital25

$ttmOperatingIncome = (D '551.069') + (D '472.645') - (D '401.835')
$ttmPretax = (D '376.852') + (D '352.712') - (D '269.643')
$ttmTax = (D '99.435') + (D '82.705') - (D '70.867')
$ttmTaxRate = $ttmTax / $ttmPretax
$capitalSep26 = (D '2470.833') + (D '2801.163') - ((D '191.329') - (D '100.000'))
$avgCapitalTtm = ($capital25 + $capitalSep26) / (D '2')
$nopatTtm = $ttmOperatingIncome * ((D '1') - $ttmTaxRate)
$roicTtm = $nopatTtm / $avgCapitalTtm

# Diluted share-count estimate at the valuation date. The 5.823554m contingent RSAs are already
# included in actual shares outstanding, but were excluded from Q3 basic weighted-average shares
# and then included in the filing's 6.091m dilutive effect. Remove them to avoid double counting.
$actualShares = D '328.231433'
$q3ReportedDilutiveEffect = D '6.091'
$rsasAlreadyInActualShares = D '5.823554'
$q3IncrementalDilution = $q3ReportedDilutiveEffect - $rsasAlreadyInActualShares
$dilutedShares = $actualShares + $q3IncrementalDilution

# Segment economics and Q3 cost mix.
$segmentHistory = @(
    [pscustomobject]@{Year='2021'; ESRevenue=D '3122.927'; ESEbitda=D '361.510'; CRSRevenue=D '356.959'; CRSEbitda=D '77.359'}
    [pscustomobject]@{Year='2022'; ESRevenue=D '3723.313'; ESEbitda=D '447.685'; CRSRevenue=D '427.165'; CRSEbitda=D '96.677'}
    [pscustomobject]@{Year='2023'; ESRevenue=D '4049.868'; ESEbitda=D '519.111'; CRSRevenue=D '513.416'; CRSEbitda=D '125.308'}
    [pscustomobject]@{Year='2024'; ESRevenue=D '4644.739'; ESEbitda=D '610.906'; CRSRevenue=D '592.422'; CRSEbitda=D '154.734'}
    [pscustomobject]@{Year='2025'; ESRevenue=D '5353.953'; ESEbitda=D '706.883'; CRSRevenue=D '708.560'; CRSEbitda=D '202.704'}
    [pscustomobject]@{Year='TTM'; ESRevenue=(D '5353.953')+(D '4220.985')-(D '3941.175'); ESEbitda=(D '706.883')+(D '587.909')-(D '517.894'); CRSRevenue=(D '708.560')+(D '563.014')-(D '521.318'); CRSEbitda=(D '202.704')+(D '152.238')-(D '152.976')}
)
$q3CostRevenue = D '1295.543'; $q3Material = D '879.265'; $q3Labor = D '313.939'; $q3OtherCost = D '102.339'

"SANITY: 100 / 4 = $sanity"
""
"TTM BRIDGE (USDm)"
foreach ($line in @('Revenue','NetIncome','DA','Capex','Intangibles','Acquisitions','SBC')) {
    "{0,-14} FY25={1,10:N3}  9M26={2,10:N3}  9M25={3,10:N3}  TTM={4,10:N3}" -f $line,$fy25[$line],$ytd26[$line],$ytd25[$line],$ttm[$line]
}
"Working capital cash effect: FY25={0:N3}; 9M26={1:N3}; 9M25={2:N3}; TTM={3:N3}" -f $wcFy25CashEffect,$wcYtd26CashEffect,$wcYtd25CashEffect,$wcTtmCashEffect
"Working capital investment (positive use): {0:N3}" -f $wcTtmInvestment
"Net borrowing: FY25={0:N3}; 9M26={1:N3}; 9M25={2:N3}; TTM={3:N3}" -f $netBorrowingFy25,$netBorrowingYtd26,$netBorrowingYtd25,$netBorrowingTtm
"Owner cash by period: FY25={0:N3}; 9M26={1:N3}; 9M25={2:N3}; TTM={3:N3}" -f $ownerCashFy25,$ownerCashYtd26,$ownerCashYtd25,$ownerCashBeforeNormalization
"Owner cash before normalization: {0:N3}" -f $ownerCashBeforeNormalization
""
"FIVE-YEAR RATIOS"
$history | ForEach-Object {
    [pscustomobject]@{
        Year=$_.Year
        Revenue=$_.Revenue
        OperatingMarginPct=Pct $_.OperatingIncome $_.Revenue
        NetMarginPct=Pct $_.NetIncome $_.Revenue
        DAPctRevenue=Pct $_.DA $_.Revenue
        CapexPctRevenue=Pct $_.Capex $_.Revenue
        WcInvestmentPctRevenue=Pct $_.WcInvestment $_.Revenue
        SBCPctRevenue=Pct $_.SBC $_.Revenue
    }
} | Format-Table -AutoSize | Out-String -Width 180
"ROIC APPROXIMATION"
"2025 tax rate={0:N3}%; NOPAT={1:N3}; average invested capital={2:N3}; ROIC={3:N3}%" -f ($taxRate25*100),$nopat25,$avgCapital25,($roic25*100)
"TTM tax rate={0:N3}%; NOPAT={1:N3}; average invested capital={2:N3}; ROIC={3:N3}%" -f ($ttmTaxRate*100),$nopatTtm,$avgCapitalTtm,($roicTtm*100)
""
"DILUTED SHARE ESTIMATE (millions)"
"Actual at 2026-10-30={0:N6}; Q3 reported dilution={1:N6}; less RSAs already in actual={2:N6}; net incremental dilution={3:N6}; estimated diluted count={4:N6}" -f $actualShares,$q3ReportedDilutiveEffect,$rsasAlreadyInActualShares,$q3IncrementalDilution,$dilutedShares
""
"SEGMENT ECONOMICS"
$segmentHistory | ForEach-Object {
    [pscustomobject]@{
        Year=$_.Year
        ESRevenue=$_.ESRevenue
        ESEbitda=$_.ESEbitda
        ESMarginPct=Pct $_.ESEbitda $_.ESRevenue
        CRSRevenue=$_.CRSRevenue
        CRSEbitda=$_.CRSEbitda
        CRSMarginPct=Pct $_.CRSEbitda $_.CRSRevenue
    }
} | Format-Table -AutoSize | Out-String -Width 180
"Q3 2026 cost of revenue mix: material={0:N3}% labor={1:N3}% other={2:N3}%" -f (Pct $q3Material $q3CostRevenue),(Pct $q3Labor $q3CostRevenue),(Pct $q3OtherCost $q3CostRevenue)
