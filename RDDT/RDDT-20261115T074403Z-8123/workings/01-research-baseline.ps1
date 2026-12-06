# Reddit, Inc. (RDDT) research-stage baseline calculations
# All financial inputs are USD thousands unless noted. Inputs come from SEC filings
# cited in the accompanying research document. Positive working-capital investment
# means cash absorbed. It excludes operating-lease ROU asset/liability movements.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 2 + 3 = $known"

# TTM = FY2025 + 9M2026 - 9M2025
$ttmInputs = [ordered]@{
    Revenue = @([decimal]2202506, [decimal]2363273, [decimal]1476899)
    AdvertisingRevenue = @([decimal]2062480, [decimal]2233291, [decimal]1372757)
    NetIncome = @([decimal]529721, [decimal]740093, [decimal]278118)
    DepreciationAmortization = @([decimal]15948, [decimal]12728, [decimal]11797)
    Capex = @([decimal]6706, [decimal]3453, [decimal]3542)
    StockBasedCompensation = @([decimal]343180, [decimal]300594, [decimal]258002)
    OperatingCashFlow = @([decimal]690875, [decimal]937926, [decimal]424068)
    ResearchAndDevelopment = @([decimal]783145, [decimal]702053, [decimal]584260)
    SalesAndMarketing = @([decimal]503863, [decimal]556760, [decimal]340011)
    OtherIncomeNet = @([decimal]86706, [decimal]75398, [decimal]63716)
    TotalCostsAndExpenses = @([decimal]1760522, [decimal]1687059, [decimal]1266743)
}

# Cash-flow effects of AR + prepaids/other assets + AP + accrued/other liabilities.
# Investment is the negative of the summed cash-flow effects.
$wcCashEffects = [ordered]@{
    FY2025 = @([decimal]-241356, [decimal]-37082, [decimal]18166, [decimal]90691)
    NineMonths2026 = @([decimal]-139278, [decimal]-26020, [decimal]44964, [decimal]14611)
    NineMonths2025 = @([decimal]-138754, [decimal]-23424, [decimal]26940, [decimal]33963)
}

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $a = $ttmInputs[$line]
    $ttm[$line] = $a[0] + $a[1] - $a[2]
}
$wcInvestment = [ordered]@{}
foreach ($period in $wcCashEffects.Keys) {
    $sum = [decimal]0
    foreach ($value in $wcCashEffects[$period]) { $sum += $value }
    $wcInvestment[$period] = -$sum
}
$ttm.WorkingCapitalInvestment = $wcInvestment.FY2025 + $wcInvestment.NineMonths2026 - $wcInvestment.NineMonths2025
$ttm.OwnerCashFlowBeforeNormalization = $ttm.NetIncome + $ttm.DepreciationAmortization - $ttm.Capex - $ttm.WorkingCapitalInvestment
$ttm.FreeCashFlow = $ttm.OperatingCashFlow - $ttm.Capex

Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025; USD thousands)"
foreach ($line in $ttmInputs.Keys) {
    $a = $ttmInputs[$line]
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line,$a[0],$a[1],$a[2],$ttm[$line])
}
Write-Output ("WorkingCapitalInvestment: {0} + {1} - {2} = {3}" -f $wcInvestment.FY2025,$wcInvestment.NineMonths2026,$wcInvestment.NineMonths2025,$ttm.WorkingCapitalInvestment)
Write-Output ("OwnerCashFlowBeforeNormalization: {0} + {1} - {2} - {3} = {4}" -f $ttm.NetIncome,$ttm.DepreciationAmortization,$ttm.Capex,$ttm.WorkingCapitalInvestment,$ttm.OwnerCashFlowBeforeNormalization)
Write-Output ("FreeCashFlow (cash-flow-statement convention): {0} - {1} = {2}" -f $ttm.OperatingCashFlow,$ttm.Capex,$ttm.FreeCashFlow)
Write-Output ('TTM ratios: owner cash flow/revenue={0:N3}%; FCF/revenue={1:N3}%; R&D/revenue={2:N3}%; sales and marketing/revenue={3:N3}%; capex/revenue={4:N3}%; D&A/revenue={5:N3}%' -f ([decimal]100*$ttm.OwnerCashFlowBeforeNormalization/$ttm.Revenue),([decimal]100*$ttm.FreeCashFlow/$ttm.Revenue),([decimal]100*$ttm.ResearchAndDevelopment/$ttm.Revenue),([decimal]100*$ttm.SalesAndMarketing/$ttm.Revenue),([decimal]100*$ttm.Capex/$ttm.Revenue),([decimal]100*$ttm.DepreciationAmortization/$ttm.Revenue))

# Annual history. FY2021 is the sum of the 2021 quarterly data in Reddit's SEC-filed
# prospectus; FY2022-FY2025 are annual filing figures. FY2021 SBC is GAAP SBC (not
# SBC plus payroll taxes). FY2024 includes the IPO-triggered $534.7m SBC catch-up.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]484916; OperatingIncome=[decimal]-127213; NetIncome=[decimal]-127896; DA=[decimal]2813; Capex=[decimal]2299; WCInvestment=[decimal]55031; SBC=[decimal]149866 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]666701; OperatingIncome=[decimal]-172162; NetIncome=[decimal]-158550; DA=[decimal]8000; Capex=[decimal]6233; WCInvestment=[decimal]-245; SBC=[decimal]55310 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]804029; OperatingIncome=[decimal]-140161; NetIncome=[decimal]-90824; DA=[decimal]13702; Capex=[decimal]9724; WCInvestment=[decimal]24233; SBC=[decimal]47598 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]1300205; OperatingIncome=[decimal]-560568; NetIncome=[decimal]-484276; DA=[decimal]15643; Capex=[decimal]6248; WCInvestment=[decimal]65071; SBC=[decimal]801646 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]2202506; OperatingIncome=[decimal]441984; NetIncome=[decimal]529721; DA=[decimal]15948; Capex=[decimal]6706; WCInvestment=[decimal]169581; SBC=[decimal]343180 }
)

Write-Output "`nAnnual history and ratios"
foreach ($row in $history) {
    $operatingMargin = [decimal]100 * $row.OperatingIncome / $row.Revenue
    $netMargin = [decimal]100 * $row.NetIncome / $row.Revenue
    $daRatio = [decimal]100 * $row.DA / $row.Revenue
    $capexRatio = [decimal]100 * $row.Capex / $row.Revenue
    $sbcRatio = [decimal]100 * $row.SBC / $row.Revenue
    $wcText = 'not established'
    if ($null -ne $row.WCInvestment) {
        $wcRatio = [decimal]100 * $row.WCInvestment / $row.Revenue
        $wcText = ('{0:N3}%' -f $wcRatio)
    }
    Write-Output ("{0}: revenue={1}; operating income={2}; operating margin={3:N3}%; net income={4}; net margin={5:N3}%; D&A/revenue={6:N3}%; capex/revenue={7:N3}%; WC investment/revenue={8}; SBC/revenue={9:N3}%" -f $row.Year,$row.Revenue,$row.OperatingIncome,$operatingMargin,$row.NetIncome,$netMargin,$daRatio,$capexRatio,$wcText,$sbcRatio)
}

# Balance-sheet and share inputs at 2026-09-30.
$cash = [decimal]1357583
$marketableSecurities = [decimal]1675849
$minimumOperatingLiquidity = [decimal]600000 # judgment, documented in report
$excessAssets = $cash + $marketableSecurities - $minimumOperatingLiquidity
$cashOperatingCostProxy = $ttm.TotalCostsAndExpenses - $ttm.StockBasedCompensation - $ttm.DepreciationAmortization
$monthsOfCashCost = [decimal]12 * $minimumOperatingLiquidity / $cashOperatingCostProxy
$classAShares = [decimal]146964730
$classBShares = [decimal]46151604
$basicShares = $classAShares + $classBShares
$companyReportedFDSO = [decimal]206300000
$impliedDilutiveAwards = $companyReportedFDSO - $basicShares

Write-Output "`nBalance-sheet/share calculations"
Write-Output ("Cash + marketable securities - operating liquidity: {0} + {1} - {2} = {3} (USD thousands)" -f $cash,$marketableSecurities,$minimumOperatingLiquidity,$excessAssets)
Write-Output ('Operating-liquidity basis: $600,000 / ({0} TTM costs - {1} SBC - {2} D&A) x 12 = {3:N2} months of cash operating costs' -f $ttm.TotalCostsAndExpenses,$ttm.StockBasedCompensation,$ttm.DepreciationAmortization,$monthsOfCashCost)
Write-Output ("Basic shares: {0} + {1} = {2}" -f $classAShares,$classBShares,$basicShares)
Write-Output ("Company-reported FDSO - basic shares = implied awards: {0} - {1} = {2}" -f $companyReportedFDSO,$basicShares,$impliedDilutiveAwards)

# Latest quarter unit economics.
$q3Revenue = [decimal]894957
$q3DAUq = [decimal]130.3
$q3ARPU = ($q3Revenue / [decimal]1000) / $q3DAUq
$q3UsARPU = [decimal]13.82
$q3InternationalARPU = [decimal]2.43
$q3WAUq = [decimal]515.2
Write-Output "`nUnit-economics check"
Write-Output ('Q3 2026 global revenue / DAUq: {0}m / {1}m = ${2:N2}, matching reported global ARPU after rounding' -f ($q3Revenue/[decimal]1000),$q3DAUq,$q3ARPU)
Write-Output ('Q3 2026 U.S./international ARPU: ${0} / ${1} = {2:N2}x' -f $q3UsARPU,$q3InternationalARPU,($q3UsARPU/$q3InternationalARPU))
Write-Output ('Q3 2026 DAUq/WAUq: {0}m / {1}m = {2:N2}%' -f $q3DAUq,$q3WAUq,([decimal]100*$q3DAUq/$q3WAUq))
Write-Output ('TTM advertising mix: {0} / {1} = {2:N3}%' -f $ttm.AdvertisingRevenue,$ttm.Revenue,([decimal]100*$ttm.AdvertisingRevenue/$ttm.Revenue))

# FY2025 competitor economics from each company's FY2025 Form 10-K. These are
# not market shares: products and revenue bases overlap but are not identical.
$competitors = @(
    [pscustomobject]@{ Company='Reddit'; Revenue=[decimal]2202.506; OperatingIncome=[decimal]441.984; AdRevenue=[decimal]2062.480 },
    [pscustomobject]@{ Company='Pinterest'; Revenue=[decimal]4221.767; OperatingIncome=[decimal]319.883; AdRevenue=$null },
    [pscustomobject]@{ Company='Snap'; Revenue=[decimal]5931.447; OperatingIncome=[decimal]-532.167; AdRevenue=[decimal]5186.077 },
    [pscustomobject]@{ Company='Meta Family of Apps'; Revenue=[decimal]198759; OperatingIncome=[decimal]102469; AdRevenue=[decimal]196175 },
    [pscustomobject]@{ Company='Alphabet Google Services'; Revenue=[decimal]342721; OperatingIncome=[decimal]139404; AdRevenue=[decimal]294691 }
)
Write-Output "`nFY2025 competitor economics (USD millions; products are not identical)"
foreach ($row in $competitors) {
    $margin = [decimal]100 * $row.OperatingIncome / $row.Revenue
    Write-Output ('{0}: revenue={1}; advertising revenue={2}; operating income={3}; operating margin={4:N3}%' -f $row.Company,$row.Revenue,$row.AdRevenue,$row.OperatingIncome,$margin)
}

$repurchaseSpend = [decimal]340000000
$repurchasedShares = [decimal]2193461
$repurchaseAverage = $repurchaseSpend / $repurchasedShares
$cloudCommitments = [decimal]880000000 + [decimal]580000000
Write-Output "`nCapital-allocation/supplier calculations"
Write-Output ('Nine-month 2026 repurchase average: ${0} / {1} shares = ${2:N2} per share' -f $repurchaseSpend,$repurchasedShares,$repurchaseAverage)
Write-Output ('AWS + Google contracted cloud spend through 2029: ${0} + ${1} = ${2} (USD)' -f [decimal]880000000,[decimal]580000000,$cloudCommitments)
