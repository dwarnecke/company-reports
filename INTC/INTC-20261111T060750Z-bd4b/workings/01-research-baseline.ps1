$ErrorActionPreference = 'Stop'

# Intel Corporation research-stage baseline. All dollar inputs are USD millions.
# Source inputs: Intel 2025 Form 10-K and Intel Q3 2026 Form 10-Q.

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]::Round(($numerator / $denominator) * (D '100'), 2)
}

# Required arithmetic smoke test.
$known = (D '100') + (D '50') - (D '20')
if ($known -ne (D '130')) { throw "Decimal arithmetic smoke test failed: $known" }

# TTM bridge: latest FY + current YTD - prior-year YTD.
$ttm = [ordered]@{
    Revenue = @{ FY = D '52853'; CYTD = D '46218'; PYTD = D '39179' }
    NetIncomeAttributableToIntel = @{ FY = D '-267'; CYTD = D '-11441'; PYTD = D '324' }
    DepreciationAndAmortization = @{ FY = (D '10757') + (D '949'); CYTD = (D '8933') + (D '659'); PYTD = (D '7971') + (D '708') }
    GrossCashCapex = @{ FY = (D '14646') + (D '3026'); CYTD = (D '10216') + (D '1618'); PYTD = (D '11158') + (D '2493') }
}

# Operating working-capital investment uses the cash-flow effects of A/R,
# inventory, A/P and accrued compensation. Investment is the negative of their sum.
$wcCashEffects = [ordered]@{
    FY = (D '-449') + (D '-138') + (D '297') + (D '788')
    CYTD = (D '-281') + (D '-1450') + (D '821') + (D '-207')
    PYTD = (D '162') + (D '-9') + (D '-281') + (D '541')
}
$ttm.WorkingCapitalInvestment = @{
    FY = -$wcCashEffects.FY
    CYTD = -$wcCashEffects.CYTD
    PYTD = -$wcCashEffects.PYTD
}

Write-Output 'TTM BASELINE (USD millions)'
Write-Output 'Line | FY2025 | 9M2026 | 9M2025 | TTM'
foreach ($name in $ttm.Keys) {
    $x = $ttm[$name]
    $result = $x.FY + $x.CYTD - $x.PYTD
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $name, $x.FY, $x.CYTD, $x.PYTD, $result)
    $recheck = $result - $x.FY - $x.CYTD + $x.PYTD
    if ($recheck -ne (D '0')) { throw "TTM recheck failed for $name" }
}

# Net term-debt borrowing for the same TTM. Commercial paper issuance and
# repayment netted to zero in FY2025; there was none in 9M2026.
$netBorrowingFY = (D '0') - (D '3750')
$netBorrowingCYTD = (D '13000') - (D '9000')
$netBorrowingPYTD = (D '0') - (D '3750')
$netBorrowingTTM = $netBorrowingFY + $netBorrowingCYTD - $netBorrowingPYTD

$ttmNI = $ttm.NetIncomeAttributableToIntel.FY + $ttm.NetIncomeAttributableToIntel.CYTD - $ttm.NetIncomeAttributableToIntel.PYTD
$ttmDA = $ttm.DepreciationAndAmortization.FY + $ttm.DepreciationAndAmortization.CYTD - $ttm.DepreciationAndAmortization.PYTD
$ttmCapex = $ttm.GrossCashCapex.FY + $ttm.GrossCashCapex.CYTD - $ttm.GrossCashCapex.PYTD
$ttmWC = $ttm.WorkingCapitalInvestment.FY + $ttm.WorkingCapitalInvestment.CYTD - $ttm.WorkingCapitalInvestment.PYTD
$otherReinvestmentFY = D '0'
$otherReinvestmentCYTD = D '596'  # Mentee Robotics acquisition, net cash paid
$otherReinvestmentPYTD = D '0'
$otherReinvestmentTTM = $otherReinvestmentFY + $otherReinvestmentCYTD - $otherReinvestmentPYTD
$ownerCashFlowUnnormalized = $ttmNI + $ttmDA - $ttmCapex - $ttmWC - $otherReinvestmentTTM + $netBorrowingTTM

Write-Output ''
Write-Output 'MECHANICAL, UNNORMALIZED TTM OWNER-CASH-FLOW BRIDGE (USD millions)'
Write-Output ("Net income {0} + D&A {1} - gross cash capex {2} - WC investment {3} - other reinvestment {4} + net borrowing {5} = {6}" -f $ttmNI, $ttmDA, $ttmCapex, $ttmWC, $otherReinvestmentTTM, $netBorrowingTTM, $ownerCashFlowUnnormalized)

# Five-year history. Gross cash capex adds financing-cash-flow PP&E payments
# where Intel used extended supplier terms. Working-capital investment uses the
# same four-account definition as the TTM calculation.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=D '79024'; GrossProfit=D '43815'; OperatingIncome=D '19456'; NetIncome=D '19868'; DA=D '11792'; Capex=D '18733'; WCInvestment=D '3308'; SBC=D '2036' },
    [pscustomobject]@{ Year=2022; Revenue=D '63054'; GrossProfit=D '26866'; OperatingIncome=D '2334'; NetIncome=D '8014'; DA=D '13035'; Capex=D '24844'; WCInvestment=D '-1329'; SBC=D '3128' },
    [pscustomobject]@{ Year=2023; Revenue=D '54228'; GrossProfit=D '21711'; OperatingIncome=D '93'; NetIncome=D '1689'; DA=D '9602'; Capex=D '25750'; WCInvestment=D '-1413'; SBC=D '3229' },
    [pscustomobject]@{ Year=2024; Revenue=D '53101'; GrossProfit=D '17345'; OperatingIncome=D '-11678'; NetIncome=D '-18756'; DA=D '11379'; Capex=D '25122'; WCInvestment=D '764'; SBC=D '3410' },
    [pscustomobject]@{ Year=2025; Revenue=D '52853'; GrossProfit=D '18375'; OperatingIncome=D '-2214'; NetIncome=D '-267'; DA=D '11706'; Capex=D '17672'; WCInvestment=D '-498'; SBC=D '2434' }
)

Write-Output ''
Write-Output 'FIVE-YEAR HISTORY'
Write-Output 'Year | Revenue | Gross margin % | Operating margin % | Net margin % | D&A/Revenue % | Capex/Revenue % | WC investment/Revenue % | SBC/Revenue %'
foreach ($h in $history) {
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8}" -f $h.Year, $h.Revenue, (Pct $h.GrossProfit $h.Revenue), (Pct $h.OperatingIncome $h.Revenue), (Pct $h.NetIncome $h.Revenue), (Pct $h.DA $h.Revenue), (Pct $h.Capex $h.Revenue), (Pct $h.WCInvestment $h.Revenue), (Pct $h.SBC $h.Revenue))
}

$fiveYearCapex = ($history | ForEach-Object { $_.Capex } | Measure-Object -Sum).Sum
$fiveYearSBC = ($history | ForEach-Object { $_.SBC } | Measure-Object -Sum).Sum
Write-Output ''
Write-Output ("Five-year gross cash capex: {0}" -f $fiveYearCapex)
Write-Output ("Five-year stock-based compensation expense: {0}" -f $fiveYearSBC)

$ttmRevenue = $ttm.Revenue.FY + $ttm.Revenue.CYTD - $ttm.Revenue.PYTD
$ttmGrossProfit = (D '18375') + (D '18952') - (D '13432')
$ttmOperatingIncome = (D '-2214') + (D '1182') - (D '-2794')
$ttmSBC = (D '2434') + (D '1894') - (D '1896')
Write-Output ''
Write-Output 'TTM RATIO CHECK'
Write-Output ("Gross margin {0}%; operating margin {1}%; net margin {2}%; D&A/revenue {3}%; capex/revenue {4}%; WC investment/revenue {5}%; SBC/revenue {6}%" -f (Pct $ttmGrossProfit $ttmRevenue), (Pct $ttmOperatingIncome $ttmRevenue), (Pct $ttmNI $ttmRevenue), (Pct $ttmDA $ttmRevenue), (Pct $ttmCapex $ttmRevenue), (Pct $ttmWC $ttmRevenue), (Pct $ttmSBC $ttmRevenue))

# TTM one-off bridge by statement line. Positive amounts below are expenses/losses.
$oneOffs = [ordered]@{
    RestructuringAndOtherExpense = @{ FY=D '2191'; CYTD=D '4294'; PYTD=D '2221' }
    EmployeeSeveranceExpense = @{ FY=D '1790'; CYTD=D '290'; PYTD=D '1754' }
    LitigationAndOtherExpense = @{ FY=D '-121'; CYTD=D '60'; PYTD=D '52' }
    AssetImpairmentExpense = @{ FY=D '522'; CYTD=D '3944'; PYTD=D '415' }
    GovernmentEscrowShareMarkToMarketLoss = @{ FY=D '1796'; CYTD=D '12614'; PYTD=D '1687' }
    AlteraDivestitureGain = @{ FY=D '5553'; CYTD=D '0'; PYTD=D '5546' }
    NANDDivestitureLoss = @{ FY=D '229'; CYTD=D '0'; PYTD=D '191' }
    EquityInvestmentImpairment = @{ FY=D '300'; CYTD=D '209'; PYTD=D '232' }
    AcquisitionRelatedCosts = @{ FY=D '505'; CYTD=D '302'; PYTD=D '388' }
    FoundryManufacturingImpairmentAndAcceleratedDepreciation = @{ FY=D '950'; CYTD=D '0'; PYTD=D '797' }
    IrelandSCIPDerivativeBenefit = @{ FY=D '0'; CYTD=D '-223'; PYTD=D '0' }
}
Write-Output ''
Write-Output 'TTM IDENTIFIED ONE-OFFS (USD millions; positive expense/loss except named gains)'
Write-Output 'Item | FY2025 | 9M2026 | 9M2025 | TTM'
foreach ($name in $oneOffs.Keys) {
    $x = $oneOffs[$name]
    $result = $x.FY + $x.CYTD - $x.PYTD
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $name, $x.FY, $x.CYTD, $x.PYTD, $result)
}
