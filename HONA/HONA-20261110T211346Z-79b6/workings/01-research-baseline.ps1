# Honeywell Aerospace (HONA) research-stage calculations
# Units: USD millions except ratios and shares.
# Source inputs: 2025 final information statement and 2026 Q3 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Sanity test required before substantive calculations.
$decimalTest = [decimal]1 + [decimal]2
if ($decimalTest -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 1 + 2 = $decimalTest"

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

function Ratio([decimal]$Numerator, [decimal]$Denominator) {
    return ($Numerator / $Denominator) * [decimal]100
}

function WcCashEffect(
    [decimal]$AccountsReceivable,
    [decimal]$Inventories,
    [decimal]$ContractAssets,
    [decimal]$OtherAssets,
    [decimal]$AccountsPayable,
    [decimal]$ContractLiabilities,
    [decimal]$OtherLiabilities
) {
    return $AccountsReceivable + $Inventories + $ContractAssets + $OtherAssets +
        $AccountsPayable + $ContractLiabilities + $OtherLiabilities
}

# Baseline inputs: FY 2025, nine months ended Sep. 26, 2026, and nine months ended Sep. 27, 2025.
$baseline = [ordered]@{
    Revenue = @([decimal]17404, [decimal]13518, [decimal]12896)
    NetIncomeAttributable = @([decimal]2687, [decimal]1606, [decimal]2265)
    Depreciation = @([decimal]275, [decimal]214, [decimal]204)
    Amortization = @([decimal]137, [decimal]141, [decimal]99)
    CapitalExpenditures = @([decimal]504, [decimal]428, [decimal]372)
    StockCompensation = @([decimal]83, [decimal]89, [decimal]62)
}

# Cash-flow statement signs. A positive result is a source of cash; working-capital investment is its negative.
$wc2025Cash = WcCashEffect -118 -390 -149 -31 196 268 581
$wc9m2026Cash = WcCashEffect -231 -323 -95 -185 23 14 -143
$wc9m2025Cash = WcCashEffect -390 -262 -76 78 -57 4 59
$wcTtmCash = Ttm $wc2025Cash $wc9m2026Cash $wc9m2025Cash

Write-Output "`nBaseline TTM bridge"
foreach ($key in $baseline.Keys) {
    $v = $baseline[$key]
    $ttm = Ttm $v[0] $v[1] $v[2]
    Write-Output ("{0}: FY2025={1}; 9M2026={2}; 9M2025={3}; TTM={4}" -f $key,$v[0],$v[1],$v[2],$ttm)
}
$daTtm = (Ttm 275 214 204) + (Ttm 137 141 99)
Write-Output ("D&A: FY2025={0}; 9M2026={1}; 9M2025={2}; TTM={3}" -f (275+137),(214+141),(204+99),$daTtm)
Write-Output ("Working-capital cash effect: FY2025={0}; 9M2026={1}; 9M2025={2}; TTM={3}" -f $wc2025Cash,$wc9m2026Cash,$wc9m2025Cash,$wcTtmCash)
Write-Output ("Working-capital investment (positive=investment): FY2025={0}; 9M2026={1}; 9M2025={2}; TTM={3}" -f (-$wc2025Cash),(-$wc9m2026Cash),(-$wc9m2025Cash),(-$wcTtmCash))

# Raw owner-cash bridge before other identified reinvestment and normalized net borrowing.
# Net borrowing is intentionally not added here: 2026 debt issuance funded a distribution to the former parent.
$niTtm = Ttm 2687 1606 2265
$capexTtm = Ttm 504 428 372
$wcInvestmentTtm = -$wcTtmCash
$rawOwnerCash = $niTtm + $daTtm - $capexTtm - $wcInvestmentTtm
Write-Output ("Raw owner cash before other reinvestment/net borrowing: NI {0} + D&A {1} - capex {2} - WC investment {3} = {4}" -f $niTtm,$daTtm,$capexTtm,$wcInvestmentTtm,$rawOwnerCash)

# Audited carve-out history; every fiscal year filed by HONA as of the valuation date.
$history = @(
    [pscustomobject]@{ Year=2023; Revenue=[decimal]13790; NetIncome=[decimal]2886; DandA=[decimal]302; Capex=[decimal]387; WcInvestment=[decimal]167; Sbc=[decimal]73; SegmentProfit=[decimal]3775 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]15445; NetIncome=[decimal]2817; DandA=[decimal]346; Capex=[decimal]488; WcInvestment=[decimal]467; Sbc=[decimal]74; SegmentProfit=[decimal]3708 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]17404; NetIncome=[decimal]2687; DandA=[decimal]412; Capex=[decimal]504; WcInvestment=[decimal]-357; Sbc=[decimal]83; SegmentProfit=[decimal]4085 },
    [pscustomobject]@{ Year='TTM'; Revenue=(Ttm 17404 13518 12896); NetIncome=$niTtm; DandA=$daTtm; Capex=$capexTtm; WcInvestment=$wcInvestmentTtm; Sbc=(Ttm 83 89 62); SegmentProfit=(Ttm 4085 3251 3257) }
)

Write-Output "`nAudited carve-out history and TTM ratios"
foreach ($h in $history) {
    Write-Output ("{0}: net margin={1:N2}%; D&A/revenue={2:N2}%; capex/revenue={3:N2}%; WC investment/revenue={4:N2}%; SBC/revenue={5:N2}%; segment profit margin={6:N2}%" -f
        $h.Year,(Ratio $h.NetIncome $h.Revenue),(Ratio $h.DandA $h.Revenue),(Ratio $h.Capex $h.Revenue),
        (Ratio $h.WcInvestment $h.Revenue),(Ratio $h.Sbc $h.Revenue),(Ratio $h.SegmentProfit $h.Revenue))
}

# Predecessor Honeywell Aerospace segment data are directional only; scope/basis differs from HONA carve-out.
$predecessor = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]11026; SegmentProfit=[decimal]3051; DandA=[decimal]278; Capex=[decimal]284 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]11827; SegmentProfit=[decimal]3228; DandA=[decimal]279; Capex=[decimal]246 }
)
Write-Output "`nPredecessor Honeywell Aerospace segment history (directional, not comparable carve-out GAAP)"
foreach ($p in $predecessor) {
    Write-Output ("{0}: revenue={1}; segment profit={2}; segment margin={3:N2}%; D&A/revenue={4:N2}%; capex/revenue={5:N2}%" -f
        $p.Year,$p.Revenue,$p.SegmentProfit,(Ratio $p.SegmentProfit $p.Revenue),(Ratio $p.DandA $p.Revenue),(Ratio $p.Capex $p.Revenue))
}

# Segment history.
$segments = @(
    [pscustomobject]@{ Year=2023; Segment='ES'; Revenue=[decimal]5098; Profit=[decimal]1580 },
    [pscustomobject]@{ Year=2023; Segment='E&PS'; Revenue=[decimal]4595; Profit=[decimal]1021 },
    [pscustomobject]@{ Year=2023; Segment='CS'; Revenue=[decimal]4097; Profit=[decimal]1267 },
    [pscustomobject]@{ Year=2024; Segment='ES'; Revenue=[decimal]6025; Profit=[decimal]1912 },
    [pscustomobject]@{ Year=2024; Segment='E&PS'; Revenue=[decimal]4731; Profit=[decimal]692 },
    [pscustomobject]@{ Year=2024; Segment='CS'; Revenue=[decimal]4689; Profit=[decimal]1226 },
    [pscustomobject]@{ Year=2025; Segment='ES'; Revenue=[decimal]6816; Profit=[decimal]1988 },
    [pscustomobject]@{ Year=2025; Segment='E&PS'; Revenue=[decimal]5411; Profit=[decimal]691 },
    [pscustomobject]@{ Year=2025; Segment='CS'; Revenue=[decimal]5177; Profit=[decimal]1523 },
    [pscustomobject]@{ Year='9M26'; Segment='ES'; Revenue=[decimal]5299; Profit=[decimal]1533 },
    [pscustomobject]@{ Year='9M26'; Segment='E&PS'; Revenue=[decimal]4341; Profit=[decimal]705 },
    [pscustomobject]@{ Year='9M26'; Segment='CS'; Revenue=[decimal]3878; Profit=[decimal]1098 }
)
Write-Output "`nSegment margins"
foreach ($s in $segments) {
    Write-Output ("{0} {1}: revenue={2}; profit={3}; margin={4:N2}%" -f $s.Year,$s.Segment,$s.Revenue,$s.Profit,(Ratio $s.Profit $s.Revenue))
}

# Identified unusual or separately disclosed items.
$transactionTtm = Ttm 269 540 160
$environmentalTtm = Ttm 389 61 363
$acquisitionAmortTtm = Ttm 52 72 37
$trademarkTtm = Ttm 0 54 0
Write-Output "`nSeparately disclosed TTM items"
Write-Output "Spin/separation transaction expense: $transactionTtm"
Write-Output "Environmental expense (recurring/volatile, not fully non-recurring): $environmentalTtm"
Write-Output "Acquisition-related intangible amortization: $acquisitionAmortTtm"
Write-Output "Honeywell trademark license expense: $trademarkTtm"
Write-Output "Flexjet settlement P&L charge in TTM: 373; revenue reduction: 312; TTM cash paid: 434"

# Balance sheet and per-share-denominator support.
$cash = [decimal]1558
$minimumOperatingCash = [decimal]1000
$excessCash = $cash - $minimumOperatingCash
$debtPrincipal = [decimal]16005
$debtCarrying = [decimal]15856
$environmentalAccrual = [decimal]815
$environmentalHigh = $environmentalAccrual * [decimal]3
$environmentalIncrementalLow = ($environmentalAccrual * [decimal]2) - $environmentalAccrual
$environmentalIncrementalHigh = $environmentalHigh - $environmentalAccrual
$coverShares = [decimal]317.031836
$latestDilutedWeightedAverage = [decimal]317.7
$dilutiveIncrement = $latestDilutedWeightedAverage - $coverShares
Write-Output "`nBalance sheet and shares"
Write-Output ("Cash={0}; operating minimum judgment={1}; excess cash judgment={2}" -f $cash,$minimumOperatingCash,$excessCash)
Write-Output ("Debt principal={0}; carrying amount={1}" -f $debtPrincipal,$debtCarrying)
Write-Output ("Environmental accrual={0}; disclosed aggregate 2x-3x bound={1}-{2}; incremental unaccrued bound={3}-{4}" -f $environmentalAccrual,($environmentalAccrual*2),$environmentalHigh,$environmentalIncrementalLow,$environmentalIncrementalHigh)
Write-Output ("Cover shares={0:N6}m; latest Q3 diluted weighted average={1:N1}m; implied supported dilution increment={2:N6}m" -f $coverShares,$latestDilutedWeightedAverage,$dilutiveIncrement)
