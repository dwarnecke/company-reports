# Broadcom (AVGO) research-stage baseline calculations
# Units: USD millions except shares (millions), ratios, and per-share amounts.
# Primary inputs: Broadcom FY2021-FY2025 Forms 10-K, FY2026 Q3 Form
# 10-Q (filed 2026-09-10), and 2026 proxy (filed 2026-03-02).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic sanity check required by the analytical policy.
$known = [decimal]3 / [decimal]2
if ($known -ne [decimal]1.5) { throw "Decimal arithmetic test failed: 3 / 2 = $known" }

function D([object]$Value) { return [decimal]$Value }
function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}
function F([decimal]$Value, [int]$Places = 2) {
    return $Value.ToString("F$Places", [Globalization.CultureInfo]::InvariantCulture)
}

# TTM bridge inputs from the GAAP statements.
$bridge = [ordered]@{
    Revenue = [ordered]@{ FY2025 = D 63887; YTD2026 = D 71089; YTD2025 = D 45872 }
    NetIncome = [ordered]@{ FY2025 = D 23126; YTD2026 = D 29747; YTD2025 = D 14608 }
    DandA = [ordered]@{ FY2025 = D (8201 + 574); YTD2026 = D (6047 + 484); YTD2025 = D (6116 + 426) }
    Capex = [ordered]@{ FY2025 = D 623; YTD2026 = D 1013; YTD2025 = D 386 }
    StockComp = [ordered]@{ FY2025 = D 7568; YTD2026 = D 6287; YTD2025 = D 5373 }
    GrossProfit = [ordered]@{ FY2025 = D 43294; YTD2026 = D 49028; YTD2025 = D 31045 }
    OperatingIncome = [ordered]@{ FY2025 = D 25484; YTD2026 = D 35306; YTD2025 = D 17976 }
    DebtProceeds = [ordered]@{ FY2025 = D 15666; YTD2026 = D 4474; YTD2025 = D 10695 }
    DebtRepayments = [ordered]@{ FY2025 = D 18478; YTD2026 = D 10528; YTD2025 = D 14840 }
}

# Working-capital cash-flow statement lines. A negative cash-flow sum is a
# positive investment. Current operating asset/liability changes are reported
# as working-capital investment; the long-term line is separately reported as
# other identified operating reinvestment so the owner-cash bridge is explicit.
$wc = [ordered]@{
    FY2025 = [ordered]@{ AR = D -2717; Inventory = D -510; AP = D -118; EmployeeComp = D 300; OtherCurrent = D -1837 }
    YTD2026 = [ordered]@{ AR = D -6544; Inventory = D -2253; AP = D 2313; EmployeeComp = D -619; OtherCurrent = D -2893 }
    YTD2025 = [ordered]@{ AR = D -2066; Inventory = D -420; AP = D -236; EmployeeComp = D -110; OtherCurrent = D -1028 }
}
$otherLongTermCashFlow = [ordered]@{ FY2025 = D -3618; YTD2026 = D 1036; YTD2025 = D -2295 }

function Sum-Wc([Collections.IDictionary]$Period) {
    [decimal]$sum = 0
    foreach ($value in $Period.Values) { $sum += [decimal]$value }
    return $sum
}

$wcInvestFY = -(Sum-Wc $wc.FY2025)
$wcInvestCurrent = -(Sum-Wc $wc.YTD2026)
$wcInvestPrior = -(Sum-Wc $wc.YTD2025)
$wcInvestTTM = $wcInvestFY + $wcInvestCurrent - $wcInvestPrior
$otherReinvestFY = -$otherLongTermCashFlow.FY2025
$otherReinvestCurrent = -$otherLongTermCashFlow.YTD2026
$otherReinvestPrior = -$otherLongTermCashFlow.YTD2025
$otherReinvestTTM = $otherReinvestFY + $otherReinvestCurrent - $otherReinvestPrior

Write-Output "Decimal test: 3 / 2 = $(F $known 1)"
Write-Output ""
Write-Output "TTM bridge (FY2025 + YTD2026 - YTD2025)"
Write-Output "Line | FY2025 | YTD2026 | YTD2025 | TTM"
foreach ($line in @('Revenue','NetIncome','DandA','Capex')) {
    $x = $bridge[$line]
    $ttm = $x.FY2025 + $x.YTD2026 - $x.YTD2025
    Write-Output "$line | $(F $x.FY2025 0) | $(F $x.YTD2026 0) | $(F $x.YTD2025 0) | $(F $ttm 0)"
}
Write-Output "WorkingCapitalInvestment | $(F $wcInvestFY 0) | $(F $wcInvestCurrent 0) | $(F $wcInvestPrior 0) | $(F $wcInvestTTM 0)"
Write-Output "OtherLongTermOperatingReinvestment | $(F $otherReinvestFY 0) | $(F $otherReinvestCurrent 0) | $(F $otherReinvestPrior 0) | $(F $otherReinvestTTM 0)"
foreach ($line in @('StockComp','GrossProfit','OperatingIncome')) {
    $x = $bridge[$line]
    $ttm = $x.FY2025 + $x.YTD2026 - $x.YTD2025
    Write-Output "$line | $(F $x.FY2025 0) | $(F $x.YTD2026 0) | $(F $x.YTD2025 0) | $(F $ttm 0)"
}

$ttmRevenue = $bridge.Revenue.FY2025 + $bridge.Revenue.YTD2026 - $bridge.Revenue.YTD2025
$ttmNetIncome = $bridge.NetIncome.FY2025 + $bridge.NetIncome.YTD2026 - $bridge.NetIncome.YTD2025
$ttmDandA = $bridge.DandA.FY2025 + $bridge.DandA.YTD2026 - $bridge.DandA.YTD2025
$ttmCapex = $bridge.Capex.FY2025 + $bridge.Capex.YTD2026 - $bridge.Capex.YTD2025
$ttmStockComp = $bridge.StockComp.FY2025 + $bridge.StockComp.YTD2026 - $bridge.StockComp.YTD2025
$ttmGrossProfit = $bridge.GrossProfit.FY2025 + $bridge.GrossProfit.YTD2026 - $bridge.GrossProfit.YTD2025
$ttmOperatingIncome = $bridge.OperatingIncome.FY2025 + $bridge.OperatingIncome.YTD2026 - $bridge.OperatingIncome.YTD2025
$netBorrowFY = $bridge.DebtProceeds.FY2025 - $bridge.DebtRepayments.FY2025
$netBorrowCurrent = $bridge.DebtProceeds.YTD2026 - $bridge.DebtRepayments.YTD2026
$netBorrowPrior = $bridge.DebtProceeds.YTD2025 - $bridge.DebtRepayments.YTD2025
$netBorrowTTM = $netBorrowFY + $netBorrowCurrent - $netBorrowPrior
$ownerCashUnnormalized = $ttmNetIncome + $ttmDandA - $ttmCapex - $wcInvestTTM - $otherReinvestTTM + $netBorrowTTM

Write-Output ""
Write-Output "TTM ratios and owner-cash bridge"
Write-Output "Gross margin: $(F (Pct $ttmGrossProfit $ttmRevenue))%"
Write-Output "Operating margin: $(F (Pct $ttmOperatingIncome $ttmRevenue))%"
Write-Output "Net margin: $(F (Pct $ttmNetIncome $ttmRevenue))%"
Write-Output "D&A / revenue: $(F (Pct $ttmDandA $ttmRevenue))%"
Write-Output "Capex / revenue: $(F (Pct $ttmCapex $ttmRevenue))%"
Write-Output "Working-capital investment / revenue: $(F (Pct $wcInvestTTM $ttmRevenue))%"
Write-Output "Other long-term operating reinvestment / revenue: $(F (Pct $otherReinvestTTM $ttmRevenue))%"
Write-Output "SBC expense / revenue (memo only; not added back): $(F (Pct $ttmStockComp $ttmRevenue))%"
Write-Output "Net borrowing: $(F $netBorrowTTM 0)"
Write-Output "Unnormalized owner cash: NI $(F $ttmNetIncome 0) + D&A $(F $ttmDandA 0) - capex $(F $ttmCapex 0) - WC investment $(F $wcInvestTTM 0) - other long-term operating reinvestment $(F $otherReinvestTTM 0) + net borrowing $(F $netBorrowTTM 0) = $(F $ownerCashUnnormalized 0)"

# Five fiscal years. Net income is attributable to common; in FY2021 and
# FY2022 this is consolidated net income less preferred dividends.
$history = @(
    [ordered]@{ FY=2021; Revenue=D 27450; GrossProfit=D 16844; OperatingIncome=D 8519; CommonNI=D 6437; DandA=D (5502+539); Capex=D 443; WCInvestment=D -168; OtherReinvestment=D 295; SBC=D 1704; Cash=D 12163 },
    [ordered]@{ FY=2022; Revenue=D 33203; GrossProfit=D 22095; OperatingIncome=D 14225; CommonNI=D 11223; DandA=D (4455+529); Capex=D 424; WCInvestment=D 1218; OtherReinvestment=D 436; SBC=D 1533; Cash=D 12416 },
    [ordered]@{ FY=2023; Revenue=D 35819; GrossProfit=D 24690; OperatingIncome=D 16207; CommonNI=D 14082; DandA=D (3333+502); Capex=D 452; WCInvestment=D 858; OtherReinvestment=D 785; SBC=D 2171; Cash=D 14189 },
    [ordered]@{ FY=2024; Revenue=D 51574; GrossProfit=D 32509; OperatingIncome=D 13463; CommonNI=D 5895; DandA=D (9417+593); Capex=D 548; WCInvestment=D 2647; OtherReinvestment=D 1990; SBC=D 5741; Cash=D 9348 },
    [ordered]@{ FY=2025; Revenue=D 63887; GrossProfit=D 43294; OperatingIncome=D 25484; CommonNI=D 23126; DandA=D (8201+574); Capex=D 623; WCInvestment=D 4882; OtherReinvestment=D 3618; SBC=D 7568; Cash=D 16178 }
)

Write-Output ""
Write-Output "Five-year GAAP history and ratios"
Write-Output "FY | Revenue | Gross% | Operating% | Common net% | D&A% | Capex% | WC invest% | Other LT reinvest% | SBC% | End cash"
foreach ($h in $history) {
    Write-Output "$($h.FY) | $(F $h.Revenue 0) | $(F (Pct $h.GrossProfit $h.Revenue)) | $(F (Pct $h.OperatingIncome $h.Revenue)) | $(F (Pct $h.CommonNI $h.Revenue)) | $(F (Pct $h.DandA $h.Revenue)) | $(F (Pct $h.Capex $h.Revenue)) | $(F (Pct $h.WCInvestment $h.Revenue)) | $(F (Pct $h.OtherReinvestment $h.Revenue)) | $(F (Pct $h.SBC $h.Revenue)) | $(F $h.Cash 0)"
}

# Annual and TTM reportable-segment calculations. Segment operating income is
# Broadcom's CODM measure before unallocated SBC, acquired-intangible
# amortization, restructuring, acquisition costs, and other items.
$segments = @(
    [ordered]@{ Segment='Semiconductor solutions'; Rev2025=D 36858; Rev2024=D 30096; OI2025=D 21232; OI2024=D 16759; RevYTD26=D 48363; RevYTD25=D 25786; OIYTD26=D 29554; OIYTD25=D 14729 },
    [ordered]@{ Segment='Infrastructure software'; Rev2025=D 27029; Rev2024=D 21478; OI2025=D 20765; OI2024=D 13977; RevYTD26=D 22726; RevYTD25=D 20086; OIYTD26=D 18295; OIYTD25=D 15347 }
)

Write-Output ""
Write-Output "Segments"
Write-Output "Segment | Rev2025 | Rev2024 | OI2025 | OI2024 | OI margin 2025 | OI margin 2024 | TTM revenue | TTM OI | TTM OI margin"
foreach ($s in $segments) {
    $ttmRev = $s.Rev2025 + $s.RevYTD26 - $s.RevYTD25
    $ttmOI = $s.OI2025 + $s.OIYTD26 - $s.OIYTD25
    Write-Output "$($s.Segment) | $(F $s.Rev2025 0) | $(F $s.Rev2024 0) | $(F $s.OI2025 0) | $(F $s.OI2024 0) | $(F (Pct $s.OI2025 $s.Rev2025))% | $(F (Pct $s.OI2024 $s.Rev2024))% | $(F $ttmRev 0) | $(F $ttmOI 0) | $(F (Pct $ttmOI $ttmRev))%"
}
$unallocatedTTM = (D -16513) + (D -12543) - (D -12100)
Write-Output "Unallocated operating costs | n/a | n/a | -16513 | -17273 | n/a | n/a | n/a | $(F $unallocatedTTM 0) | n/a"

# Balance-sheet and share-count judgments.
$cashAug2026 = D 23975
$minimumOperatingCash = D 10000
$excessCash = $cashAug2026 - $minimumOperatingCash
$debtPrincipal = D 61079
$netDebtAfterExcessCash = $debtPrincipal - $excessCash
$coverShares = D 4773.629865
$q3DilutiveAwards = D 121
$dilutedSharesEstimate = $coverShares + $q3DilutiveAwards

Write-Output ""
Write-Output "Balance sheet and shares"
Write-Output "Cash at 2026-08-02: $(F $cashAug2026 0)"
Write-Output "Minimum operating cash judgment: $(F $minimumOperatingCash 0)"
Write-Output "Excess cash: $(F $excessCash 0)"
Write-Output "Debt principal: $(F $debtPrincipal 0)"
Write-Output "Debt principal less excess cash: $(F $netDebtAfterExcessCash 0)"
Write-Output "Cover shares at 2026-08-28: $(F $coverShares 3)"
Write-Output "Q3 weighted-average dilutive equity-award effect: $(F $q3DilutiveAwards 0)"
Write-Output "Valuation-date diluted-share estimate: $(F $dilutedSharesEstimate 3)"

# Five-year capital allocation, FY2021-FY2025.
$cashAcquisitions = (D 8) + (D 246) + (D 53) + (D 25978) + (D 0)
$dividends = (D 6212) + (D 7032) + (D 7645) + (D 9814) + (D 11142)
$repurchaseProgram = (D 0) + (D 7000) + (D 5824) + (D 7176) + (D 2450)
$taxWithholdingShares = (D 1299) + (D 1455) + (D 1861) + (D 5216) + (D 3860)
$netDebtFiveYear = ((D 9904)-(D 11495)) + ((D 1935)-(D 2361)) + ((D 0)-(D 403)) + ((D 39954)-(D 19608)) + ((D 15666)-(D 18478))
Write-Output ""
Write-Output "FY2021-FY2025 cash allocation"
Write-Output "Cash acquisitions, net: $(F $cashAcquisitions 0)"
Write-Output "Cash dividends: $(F $dividends 0)"
Write-Output "Open-market repurchase program: $(F $repurchaseProgram 0)"
Write-Output "Shares withheld for employee taxes: $(F $taxWithholdingShares 0)"
Write-Output "Net borrowing: $(F $netDebtFiveYear 0)"

# Derived tax-reconciliation amounts whose 10-K table states percentages of
# pretax income rather than dollar amounts.
$fy2024Pretax = D 9916
$fy2024IpTransferTax = $fy2024Pretax * (D 39.6) / (D 100)
$fy2025Pretax = D 22729
$fy2025StatuteBenefit = -$fy2025Pretax * (D 7.9) / (D 100)
$fy2025SbcTaxBenefit = -$fy2025Pretax * (D 9.6) / (D 100)
Write-Output ""
Write-Output "Derived tax-reconciliation amounts"
Write-Output "FY2024 IP-transfer tax expense: 39.6% x 9916 = $(F $fy2024IpTransferTax 3)"
Write-Output "FY2025 statute/settlement tax benefit: -7.9% x 22729 = $(F $fy2025StatuteBenefit 3)"
Write-Output "FY2025 excess-SBC tax benefit: -9.6% x 22729 = $(F $fy2025SbcTaxBenefit 3)"
