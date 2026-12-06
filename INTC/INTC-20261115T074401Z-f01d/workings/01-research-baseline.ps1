# Intel research-stage baseline calculations.
# All financial inputs are USD millions except per-share data and percentages.
# Sources are stated beside each block; this script performs arithmetic only.

$ErrorActionPreference = 'Stop'

# Small known test required by the analytical policy.
[decimal]$testA = 10
[decimal]$testB = 4
if (($testA / $testB) -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }
Write-Output ('decimal-test=' + ($testA / $testB))

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [decimal]100 * $numerator / $denominator
}

# TTM: FY 2025 + nine months ended 2026-09-26 - nine months ended 2025-09-27.
# FY 2025: Intel 2025 Form 10-K, statements of operations and cash flows,
# pp. 60-63 (HTML lines 2050-2229).
# YTD periods: Intel Q3 2026 Form 10-Q, pp. 3 and 6-7 (HTML lines 226-253,
# 353-444).
$ttmInputs = [ordered]@{
    Revenue = [ordered]@{ FY2025 = [decimal]52853; YTD2026 = [decimal]46218; YTD2025 = [decimal]39179 }
    NetIncomeAttributableIntel = [ordered]@{ FY2025 = [decimal]-267; YTD2026 = [decimal]-11441; YTD2025 = [decimal]324 }
    NetIncomeConsolidated = [ordered]@{ FY2025 = [decimal]26; YTD2026 = [decimal]-11609; YTD2025 = [decimal]359 }
    Depreciation = [ordered]@{ FY2025 = [decimal]10757; YTD2026 = [decimal]8933; YTD2025 = [decimal]7971 }
    Amortization = [ordered]@{ FY2025 = [decimal]949; YTD2026 = [decimal]659; YTD2025 = [decimal]708 }
    GrossCashCapex = [ordered]@{ FY2025 = [decimal](14646 + 3026); YTD2026 = [decimal](10216 + 1618); YTD2025 = [decimal](11158 + 2493) }
    ShareBasedCompensation = [ordered]@{ FY2025 = [decimal]2434; YTD2026 = [decimal]1894; YTD2025 = [decimal]1896 }
    GrossProfit = [ordered]@{ FY2025 = [decimal]18375; YTD2026 = [decimal]18952; YTD2025 = [decimal]13432 }
    OperatingIncome = [ordered]@{ FY2025 = [decimal]-2214; YTD2026 = [decimal]1182; YTD2025 = [decimal]-2794 }
}

# Core working-capital investment is defined consistently as the negative of
# the cash-flow-statement effects of A/R + inventory + A/P + accrued
# compensation. Income tax and the heterogeneous "other assets and liabilities"
# line are excluded. A positive result is an investment/use of cash.
$wcCashFY2025 = [decimal](-449 - 138 + 297 + 788)
$wcCashYTD2026 = [decimal](-281 - 1450 + 821 - 207)
$wcCashYTD2025 = [decimal](162 - 9 - 281 + 541)
$ttmInputs.CoreWorkingCapitalInvestment = [ordered]@{
    FY2025 = -$wcCashFY2025
    YTD2026 = -$wcCashYTD2026
    YTD2025 = -$wcCashYTD2025
}

# The cash-flow statement also has tax-working-capital and a heterogeneous
# other-assets-and-liabilities line. They are kept separate from core working
# capital so that later stages can identify rather than bury reinvestment.
$ttmInputs.TaxWorkingCapitalInvestment = [ordered]@{
    FY2025 = [decimal]995
    YTD2026 = [decimal]405
    YTD2025 = [decimal]1196
}
$ttmInputs.OtherAssetsAndLiabilitiesInvestment = [ordered]@{
    FY2025 = [decimal]1250
    YTD2026 = [decimal]1749
    YTD2025 = [decimal]1423
}

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    $ttm[$line] = $x.FY2025 + $x.YTD2026 - $x.YTD2025
}
$ttm.DandA = $ttm.Depreciation + $ttm.Amortization
$ttm.GrossMarginPct = Pct $ttm.GrossProfit $ttm.Revenue
$ttm.OperatingMarginPct = Pct $ttm.OperatingIncome $ttm.Revenue
$ttm.NetMarginAttributablePct = Pct $ttm.NetIncomeAttributableIntel $ttm.Revenue

Write-Output "`nTTM bridge (USD millions)"
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    Write-Output ("{0}: FY2025={1}; YTD2026={2}; YTD2025={3}; TTM={4}" -f $line,$x.FY2025,$x.YTD2026,$x.YTD2025,$ttm[$line])
}
Write-Output ("D&A TTM={0}" -f $ttm.DandA)
Write-Output ("TTM gross margin={0:N4}%; operating margin={1:N4}%; net margin attributable to Intel={2:N4}%" -f $ttm.GrossMarginPct,$ttm.OperatingMarginPct,$ttm.NetMarginAttributablePct)

# Five-year history. FY 2023-25 inputs: 2025 Form 10-K, pp. 25, 61-63.
# FY 2021-22 inputs: 2022 Form 10-K, pp. 40-41, 69-72.
# Capex is gross cash additions to PP&E, including held-for-sale NAND PP&E in
# 2021-22 and the financing-section PP&E payments in 2024-25.
# Core WC investment uses the same four cash-flow lines defined above.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]79024; GrossProfit=[decimal]43815; OperatingIncome=[decimal]19456; NetIncomeAttributable=[decimal]19868; DandA=[decimal](9953+1839); GrossCashCapex=[decimal](18733+1596); CoreWCInvestment=[decimal]-(-2674-2339+1190+515); SBC=[decimal]2036 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]63054; GrossProfit=[decimal]26866; OperatingIncome=[decimal]2334; NetIncomeAttributable=[decimal]8014; DandA=[decimal](11128+1907); GrossCashCapex=[decimal](24844+206); CoreWCInvestment=[decimal]-(5327-2436-29-1533); SBC=[decimal]3128 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]54228; GrossProfit=[decimal]21711; OperatingIncome=[decimal]93; NetIncomeAttributable=[decimal]1689; DandA=[decimal](7847+1755); GrossCashCapex=[decimal]25750; CoreWCInvestment=[decimal]-(731+2097-801-614); SBC=[decimal]3229 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]53101; GrossProfit=[decimal]17345; OperatingIncome=[decimal]-11678; NetIncomeAttributable=[decimal]-18756; DandA=[decimal](9951+1428); GrossCashCapex=[decimal](23944+1178); CoreWCInvestment=[decimal]-(-75-1105+634-218); SBC=[decimal]3410 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]52853; GrossProfit=[decimal]18375; OperatingIncome=[decimal]-2214; NetIncomeAttributable=[decimal]-267; DandA=[decimal](10757+949); GrossCashCapex=[decimal](14646+3026); CoreWCInvestment=[decimal]-(-449-138+297+788); SBC=[decimal]2434 }
)

Write-Output "`nFive-year history and ratios"
foreach ($h in $history) {
    $gm = Pct $h.GrossProfit $h.Revenue
    $om = Pct $h.OperatingIncome $h.Revenue
    $nm = Pct $h.NetIncomeAttributable $h.Revenue
    $da = Pct $h.DandA $h.Revenue
    $cx = Pct $h.GrossCashCapex $h.Revenue
    $wc = Pct $h.CoreWCInvestment $h.Revenue
    $sb = Pct $h.SBC $h.Revenue
    Write-Output ("{0}: revenue={1}; gross={2:N4}%; operating={3:N4}%; net-attrib={4:N4}%; D&A/revenue={5:N4}%; capex/revenue={6:N4}%; core-WC-investment/revenue={7:N4}%; SBC/revenue={8:N4}%" -f $h.Year,$h.Revenue,$gm,$om,$nm,$da,$cx,$wc,$sb)
}

$fiveYearRevenue = [decimal]0
$fiveYearCapex = [decimal]0
$fiveYearDandA = [decimal]0
foreach ($h in $history) {
    $fiveYearRevenue += $h.Revenue
    $fiveYearCapex += $h.GrossCashCapex
    $fiveYearDandA += $h.DandA
}
Write-Output ("Five-year totals: revenue={0}; gross cash capex={1}; D&A={2}; capex less D&A={3}" -f $fiveYearRevenue,$fiveYearCapex,$fiveYearDandA,($fiveYearCapex-$fiveYearDandA))

# Segment margins, using the segment measures in Intel's 2025 Form 10-K,
# Note 3, pp. 68-71. Eliminations and corporate unallocated items reconcile
# the reportable segments to consolidated revenue and operating income.
$segments = @(
    [pscustomobject]@{ Name='CCG'; Revenue2025=[decimal]32228; OpIncome2025=[decimal]9317; Revenue2024=[decimal]33346; OpIncome2024=[decimal]11594 },
    [pscustomobject]@{ Name='DCAI'; Revenue2025=[decimal]16919; OpIncome2025=[decimal]3422; Revenue2024=[decimal]16125; OpIncome2024=[decimal]1414 },
    [pscustomobject]@{ Name='Intel Products'; Revenue2025=[decimal]49147; OpIncome2025=[decimal]12739; Revenue2024=[decimal]49471; OpIncome2024=[decimal]13008 },
    [pscustomobject]@{ Name='Intel Foundry'; Revenue2025=[decimal]17826; OpIncome2025=[decimal]-10318; Revenue2024=[decimal]17317; OpIncome2024=[decimal]-13291 },
    [pscustomobject]@{ Name='All Other'; Revenue2025=[decimal]3563; OpIncome2025=[decimal]264; Revenue2024=[decimal]3601; OpIncome2024=[decimal]-57 },
    [pscustomobject]@{ Name='Corporate unallocated'; Revenue2025=[decimal]0; OpIncome2025=[decimal]-5518; Revenue2024=[decimal]0; OpIncome2024=[decimal]-11177 },
    [pscustomobject]@{ Name='Intersegment eliminations'; Revenue2025=[decimal]-17683; OpIncome2025=[decimal]619; Revenue2024=[decimal]-17288; OpIncome2024=[decimal]-161 },
    [pscustomobject]@{ Name='Consolidated'; Revenue2025=[decimal]52853; OpIncome2025=[decimal]-2214; Revenue2024=[decimal]53101; OpIncome2024=[decimal]-11678 }
)
Write-Output "`nSegment operating margins"
foreach ($s in $segments) {
    $m25 = if ($s.Revenue2025 -ne 0) { Pct $s.OpIncome2025 $s.Revenue2025 } else { $null }
    $m24 = if ($s.Revenue2024 -ne 0) { Pct $s.OpIncome2024 $s.Revenue2024 } else { $null }
    Write-Output ("{0}: 2025 revenue={1}; OI={2}; margin={3}; 2024 revenue={4}; OI={5}; margin={6}" -f $s.Name,$s.Revenue2025,$s.OpIncome2025,$m25,$s.Revenue2024,$s.OpIncome2024,$m24)
}

# TTM normalization candidates that can be bridged exactly from FY 2025 plus
# YTD 2026 less YTD 2025. A positive number is an expense/loss; a negative
# number is income/gain. These are classification inputs, not normalized NI.
$ttmOneOffs = [ordered]@{
    'Restructuring and other charges' = [decimal]2191 + [decimal]4294 - [decimal]2221
    'Escrowed-share mark-to-market loss' = [decimal]1796 + [decimal]12614 - [decimal]1687
    'Divestiture loss (gain)' = [decimal]-5323 + [decimal]18 - [decimal]-5355
    'PP&E impairment/retirement cash-flow adjustment' = [decimal]515 + [decimal]140 - [decimal]465
    'Net equity-investment loss (gain)' = [decimal]-514 + [decimal]-219 - [decimal]-611
    'Ireland SCIP derivative benefit' = [decimal]-223
}
Write-Output "`nTTM normalization candidates (USD millions; positive=expense/loss)"
foreach ($k in $ttmOneOffs.Keys) { Write-Output ("{0}: {1}" -f $k,$ttmOneOffs[$k]) }

# Main-rival economics, sourced from the competitors' latest annual filings.
# These are not directly comparable segment definitions but make the scale and
# current profit pools reproducible.
$rivals = @(
    [pscustomobject]@{ Name='AMD consolidated FY2025'; Revenue=[decimal]34639; OperatingIncome=[decimal]3694; GrossMarginPct=[decimal]50.0 },
    [pscustomobject]@{ Name='AMD Data Center FY2025'; Revenue=[decimal]16635; OperatingIncome=[decimal]3603; GrossMarginPct=$null },
    [pscustomobject]@{ Name='AMD Client and Gaming FY2025'; Revenue=[decimal]14550; OperatingIncome=[decimal]2855; GrossMarginPct=$null },
    [pscustomobject]@{ Name='NVIDIA consolidated FY2026'; Revenue=[decimal]215938; OperatingIncome=[decimal]130387; GrossMarginPct=[decimal]71.1 },
    [pscustomobject]@{ Name='NVIDIA Compute and Networking FY2026'; Revenue=[decimal]193479; OperatingIncome=[decimal]130141; GrossMarginPct=$null },
    [pscustomobject]@{ Name='TSMC consolidated FY2025 (US$)'; Revenue=[decimal]122420; OperatingIncome=[decimal](122420 * [decimal]0.508); GrossMarginPct=[decimal]59.9 }
)
Write-Output "`nMain-rival economics"
foreach ($r in $rivals) {
    Write-Output ("{0}: revenue={1}; operating income={2}; operating margin={3:N4}%; gross margin={4}" -f $r.Name,$r.Revenue,$r.OperatingIncome,(Pct $r.OperatingIncome $r.Revenue),$r.GrossMarginPct)
}

# Concentration and foundry-mix ratios used in the research discussion.
$chinaRevenue2025 = [decimal]12694
$foundryExternalRevenue2025 = [decimal]307
$foundryRevenue2025 = [decimal]17826
$foundryExternalRevenueYTD2026 = [decimal]878
$foundryRevenueYTD2026 = [decimal]17883
Write-Output "`nConcentration and mix"
Write-Output ("2025 China revenue share={0:N4}%" -f (Pct $chinaRevenue2025 ([decimal]52853)) )
Write-Output ("2025 Intel Foundry external revenue share={0:N4}%" -f (Pct $foundryExternalRevenue2025 $foundryRevenue2025))
Write-Output ("YTD 2026 Intel Foundry external revenue share={0:N4}%" -f (Pct $foundryExternalRevenueYTD2026 $foundryRevenueYTD2026))

# Gross debt maturity update. 2025 principal maturities are from the 2025
# Form 10-K, Note 13, p. 93. Q1/Q2 2026 repayments and Q2 issuances are from
# the Q3 2026 Form 10-Q, Note 11, p. 21.
$debtMaturities = [ordered]@{
    '2026' = [decimal](2500 - 2500)
    '2027' = [decimal]3826
    '2028' = [decimal]3173
    '2029' = [decimal]3288
    '2030' = [decimal]2750
    '2031+' = [decimal](31698 + 6500)
}
$debtPrincipal = [decimal]0
foreach ($v in $debtMaturities.Values) { $debtPrincipal += $v }
$debtCarrying = [decimal](3817 + 46317)
Write-Output "`nDebt (USD millions)"
foreach ($k in $debtMaturities.Keys) { Write-Output ("{0}: {1}" -f $k,$debtMaturities[$k]) }
Write-Output ("Updated principal total={0}; Q3 2026 carrying amount={1}; difference={2}" -f $debtPrincipal,$debtCarrying,($debtPrincipal-$debtCarrying))

# Liquidity and share-count judgments/proxies.
$cash = [decimal]21846
$shortTermInvestments = [decimal]32159
$minimumOperatingCashJudgment = [decimal]10000
$excessCashAndShortInvestments = $cash + $shortTermInvestments - $minimumOperatingCashJudgment
$coverShares = [decimal]5315
$q3DilutiveIncrement = [decimal](5307 - 5244)
$dilutedSharesProxy = $coverShares + $q3DilutiveIncrement
Write-Output "`nLiquidity and shares"
Write-Output ("Cash={0}; short-term investments={1}; minimum operating cash judgment={2}; excess liquid assets={3}" -f $cash,$shortTermInvestments,$minimumOperatingCashJudgment,$excessCashAndShortInvestments)
Write-Output ("Cover shares={0}; Q3 treasury-stock-method dilutive increment={1}; diluted share proxy={2}" -f $coverShares,$q3DilutiveIncrement,$dilutedSharesProxy)

# Q4 2026 GAAP guidance from Intel's Q3 2026 earnings release. The implied
# full-year revenue range simply adds reported YTD revenue to the guided Q4.
$q4RevenueLow = [decimal]15000
$q4RevenueHigh = [decimal]16000
$fy2026RevenueLow = $ttmInputs.Revenue.YTD2026 + $q4RevenueLow
$fy2026RevenueHigh = $ttmInputs.Revenue.YTD2026 + $q4RevenueHigh
Write-Output "`nCurrent guidance"
Write-Output ("Q4 revenue range={0}-{1}; implied FY2026 revenue range={2}-{3}; Q4 GAAP gross margin=37.1%; Q4 GAAP diluted EPS=0.10; FY2026 GAAP operating expenses=approximately 22600" -f $q4RevenueLow,$q4RevenueHigh,$fy2026RevenueLow,$fy2026RevenueHigh)

# Owner-cash-flow bridge shown only to make the inputs reproducible; it is not
# a normalized valuation input at this stage. Net borrowing TTM is derived from
# FY 2025 (-$3.75bn) + YTD 2026 (+$4.0bn) - YTD 2025 (-$3.75bn).
$ttmNetBorrowing = [decimal]-3750 + [decimal]4000 - [decimal]-3750
$rawOwnerCashFlowBeforeOtherReinvestment = $ttm.NetIncomeAttributableIntel + $ttm.DandA - $ttm.GrossCashCapex - $ttm.CoreWorkingCapitalInvestment + $ttmNetBorrowing
$rawOwnerCashFlowAfterAllReportedOperatingBalanceChanges = $rawOwnerCashFlowBeforeOtherReinvestment - $ttm.TaxWorkingCapitalInvestment - $ttm.OtherAssetsAndLiabilitiesInvestment
Write-Output "`nUnnormalized owner-cash-flow bridge (USD millions)"
Write-Output ("NI attributable={0}; +D&A={1}; -capex={2}; -core WC investment={3}; +net borrowing={4}; result before other identified reinvestment={5}" -f $ttm.NetIncomeAttributableIntel,$ttm.DandA,$ttm.GrossCashCapex,$ttm.CoreWorkingCapitalInvestment,$ttmNetBorrowing,$rawOwnerCashFlowBeforeOtherReinvestment)
Write-Output ("Then -tax working-capital investment={0}; -other assets/liabilities investment={1}; result after all reported operating balance changes={2}" -f $ttm.TaxWorkingCapitalInvestment,$ttm.OtherAssetsAndLiabilitiesInvestment,$rawOwnerCashFlowAfterAllReportedOperatingBalanceChanges)
