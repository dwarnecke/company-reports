# Fiserv (FISV) research-stage reproducible calculations
# Valuation date: 2026-11-09. Currency: USD millions except per-share/share data.
# Inputs are transcribed from the cited SEC filings; calculations use [decimal].

$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw "Decimal arithmetic check failed" }
Write-Output "Decimal arithmetic check: 100 / 4 = $known"

# TTM = FY 2025 + 9M 2026 - 9M 2025.
# Working capital is the filing's signed cash-flow line; negative means investment/use.
$ttm = [ordered]@{
    Revenue = @([decimal]21193, [decimal]15515, [decimal]15909)
    NetIncomeAttributable = @([decimal]3480, [decimal]-4743, [decimal]2669)
    DepreciationAndAmortization = @([decimal]3207, [decimal]2554, [decimal]2392)
    CapitalExpenditures = @([decimal]1763, [decimal]1438, [decimal]1321)
    WorkingCapitalCashEffect = @([decimal]-22, [decimal]-968, [decimal]-720)
    ShareBasedCompensation = @([decimal]357, [decimal]345, [decimal]302)
}
Write-Output "`nTTM bridge (FY25 + 9M26 - 9M25):"
foreach ($line in $ttm.Keys) {
    $a = $ttm[$line][0]; $b = $ttm[$line][1]; $c = $ttm[$line][2]
    $result = $a + $b - $c
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line,$a,$b,$c,$result)
    if (($result - $b) - ($a - $c) -ne 0) { throw "TTM recheck failed: $line" }
}

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]16226; NetIncome=[decimal]1334; DA=[decimal]3248; Capex=[decimal]1160; WCCashEffect=[decimal]-543; SBC=[decimal]239},
    [pscustomobject]@{Year=2022; Revenue=[decimal]17737; NetIncome=[decimal]2530; DA=[decimal]3212; Capex=[decimal]1479; WCCashEffect=[decimal]-754; SBC=[decimal]323},
    [pscustomobject]@{Year=2023; Revenue=[decimal]19093; NetIncome=[decimal]3068; DA=[decimal]3162; Capex=[decimal]1388; WCCashEffect=[decimal]-939; SBC=[decimal]342},
    [pscustomobject]@{Year=2024; Revenue=[decimal]20456; NetIncome=[decimal]3131; DA=[decimal]3138; Capex=[decimal]1569; WCCashEffect=[decimal]-355; SBC=[decimal]367},
    [pscustomobject]@{Year=2025; Revenue=[decimal]21193; NetIncome=[decimal]3480; DA=[decimal]3207; Capex=[decimal]1763; WCCashEffect=[decimal]-22; SBC=[decimal]357}
)
Write-Output "`nFive-year ratios (% of revenue; WC is positive investment):"
foreach ($h in $history) {
    $netMargin = [decimal]100 * $h.NetIncome / $h.Revenue
    $daRatio = [decimal]100 * $h.DA / $h.Revenue
    $capexRatio = [decimal]100 * $h.Capex / $h.Revenue
    $wcInvestmentRatio = [decimal]100 * (-$h.WCCashEffect) / $h.Revenue
    $sbcRatio = [decimal]100 * $h.SBC / $h.Revenue
    Write-Output ("{0}: net margin {1:N2}; D&A {2:N2}; capex {3:N2}; WC investment {4:N2}; SBC {5:N2}" -f $h.Year,$netMargin,$daRatio,$capexRatio,$wcInvestmentRatio,$sbcRatio)
}

$segments = @(
    # 2021-2022 map the former Acceptance segment to Merchant and combine former
    # Fintech + Payments as Financial; Corporate and Other remains separate.
    [pscustomobject]@{Period='2021'; MerchantRevenue=[decimal]6479; MerchantOI=[decimal]2116; FinancialRevenue=[decimal]8855; FinancialOI=[decimal]3464; CorporateRevenue=[decimal]892; CorporateOI=[decimal]-3292},
    [pscustomobject]@{Period='2022'; MerchantRevenue=[decimal]7883; MerchantOI=[decimal]2441; FinancialRevenue=[decimal]8681; FinancialOI=[decimal]3806; CorporateRevenue=[decimal]1173; CorporateOI=[decimal]-2507},
    [pscustomobject]@{Period='2023'; MerchantRevenue=[decimal]8722; MerchantOI=[decimal]2974; FinancialRevenue=[decimal]9101; FinancialOI=[decimal]4178; CorporateRevenue=[decimal]1270; CorporateOI=[decimal]-2138},
    [pscustomobject]@{Period='2024'; MerchantRevenue=[decimal]9631; MerchantOI=[decimal]3561; FinancialRevenue=[decimal]9477; FinancialOI=[decimal]4485; CorporateRevenue=[decimal]1348; CorporateOI=[decimal]-2167},
    [pscustomobject]@{Period='2025'; MerchantRevenue=[decimal]10140; MerchantOI=[decimal]3502; FinancialRevenue=[decimal]9664; FinancialOI=[decimal]4380; CorporateRevenue=[decimal]1389; CorporateOI=[decimal]-2064},
    [pscustomobject]@{Period='9M26'; MerchantRevenue=[decimal]7502; MerchantOI=[decimal]2131; FinancialRevenue=[decimal]6988; FinancialOI=[decimal]2676; CorporateRevenue=[decimal]1025; CorporateOI=[decimal]-8368}
)
Write-Output "`nCurrent segment history and GAAP operating margins:"
foreach ($s in $segments) {
    $merchantMargin = [decimal]100 * $s.MerchantOI / $s.MerchantRevenue
    $financialMargin = [decimal]100 * $s.FinancialOI / $s.FinancialRevenue
    Write-Output ("{0}: Merchant rev {1}, OI {2}, margin {3:N2}%; Financial rev {4}, OI {5}, margin {6:N2}%; Corporate rev {7}, OI {8}" -f $s.Period,$s.MerchantRevenue,$s.MerchantOI,$merchantMargin,$s.FinancialRevenue,$s.FinancialOI,$financialMargin,$s.CorporateRevenue,$s.CorporateOI)
}

# September 30, 2026 debt principal/carrying components from Note 10.
$notes = [ordered]@{
    '2027-03'=[decimal]234; '2027-06'=[decimal]1000; '2027-07'=[decimal]569
    '2028-03'=[decimal]900; '2028-06'=[decimal]852; '2028-08'=[decimal]700; '2028-10'=[decimal]1000
    '2029-07'=[decimal]3000
    '2030-03'=[decimal]850; '2030-06'=[decimal]1000; '2030-07'=[decimal]569; '2030-10'=[decimal]569
    '2031-02'=[decimal]1000; '2031-03'=[decimal]500; '2031-05'=[decimal]910; '2031-07'=[decimal]696
    '2032-06'=[decimal]880
    '2033-03'=[decimal]900; '2033-08'=[decimal]1300
    '2034-03'=[decimal]750; '2034-06'=[decimal]569; '2034-08'=[decimal]900
    '2035-08'=[decimal]1000
    '2036-06'=[decimal]738
    '2049-07'=[decimal]1006
}
Write-Output "`nSenior-note principal by maturity year:"
$noteTotal = [decimal]0
$notes.GetEnumerator() | Group-Object { $_.Key.Substring(0,4) } | Sort-Object Name | ForEach-Object {
    $yearTotal = [decimal]0
    foreach ($entry in $_.Group) { $yearTotal += [decimal]$entry.Value }
    $noteTotal += $yearTotal
    Write-Output ("{0}: {1}" -f $_.Name,$yearTotal)
}
Write-Output "Senior-note total: $noteTotal"
$commercialPaperAndRevolver = [decimal]1063 + [decimal]547 + [decimal]240
$foreignCreditFacilitiesCurrent = [decimal]641
$leasesAndOtherFinancing = [decimal]613 + [decimal]1808
$discountsAndHedges = [decimal]-142 + [decimal]-99
$debtReconciliation = $noteTotal + $commercialPaperAndRevolver + $foreignCreditFacilitiesCurrent + $leasesAndOtherFinancing + $discountsAndHedges
Write-Output "Commercial paper + revolver: $commercialPaperAndRevolver"
Write-Output "Foreign credit facilities current: $foreignCreditFacilitiesCurrent"
Write-Output "Finance leases and other financing: $leasesAndOtherFinancing"
Write-Output "Unamortized discounts/costs and fair-value hedge adjustments: $discountsAndHedges"
Write-Output "Reconciled carrying debt: $debtReconciliation (reported current 1,254 + long-term 25,809 = 27,063)"
if ($debtReconciliation -ne [decimal]27063) { throw "Debt reconciliation failed" }

# Net borrowing: proceeds - repayments + net short-term/commercial-paper borrowing.
$borrow = [ordered]@{
    'FY2021'=@([decimal]6435,[decimal]7881,[decimal]1741)
    'FY2022'=@([decimal]1624,[decimal]3315,[decimal]1837)
    # Use the latest comparative cash-flow presentation in the 2025 Form 10-K.
    'FY2023'=@([decimal]5567,[decimal]3015,[decimal]-1456)
    'FY2024'=@([decimal]6783,[decimal]5396,[decimal]278)
    'FY2025'=@([decimal]6504,[decimal]3955,[decimal]-370)
    '9M2026'=@([decimal]3101,[decimal]5586,[decimal]419)
    '9M2025'=@([decimal]5753,[decimal]3352,[decimal]1169)
}
Write-Output "`nNet borrowing:"
foreach ($period in $borrow.Keys) {
    $net = $borrow[$period][0] - $borrow[$period][1] + $borrow[$period][2]
    Write-Output ("{0}: {1} - {2} + {3} = {4}" -f $period,$borrow[$period][0],$borrow[$period][1],$borrow[$period][2],$net)
}
$ttmNetBorrowing = ([decimal]6504-[decimal]3955-[decimal]370) + ([decimal]3101-[decimal]5586+[decimal]419) - ([decimal]5753-[decimal]3352+[decimal]1169)
Write-Output "TTM net borrowing: $ttmNetBorrowing"

$buybacks = [decimal]2786 + [decimal]2677 + [decimal]4827 + [decimal]5837 + [decimal]5899
Write-Output "`n2021-2025 cash paid for treasury stock: $buybacks"

$fiveYearNetBorrowing = [decimal]295 + [decimal]146 + [decimal]1096 + [decimal]1665 + [decimal]2179
$shareDeclinePct = (([decimal]549.0 / [decimal]671.6) - [decimal]1) * [decimal]100
Write-Output "2021-2025 cumulative net borrowing: $fiveYearNetBorrowing"
Write-Output "Diluted weighted-average shares: 671.6m in 2021 to 549.0m in 2025 = $($shareDeclinePct.ToString('N2'))%"

# Spot diluted-share estimate: latest cover shares plus Q3 average incremental dilution.
$coverShares = [decimal]532.047720
$q3AdjustedDiluted = [decimal]533.6
$q3BasicAverage = [decimal]531.8
$incrementalDilution = $q3AdjustedDiluted - $q3BasicAverage
$spotDilutedEstimate = $coverShares + $incrementalDilution
Write-Output "`nDiluted-share estimate: $coverShares + ($q3AdjustedDiluted - $q3BasicAverage) = $spotDilutedEstimate million"

# Published 2025 Investor Day values; these are revenue intensity, not profit economics.
$cloverRevenue = [decimal]3300
$cloverMerchants = [decimal]0.9
$cloverGPV = [decimal]300000
$revenuePerMerchantDollars = $cloverRevenue / $cloverMerchants
$revenueYield = [decimal]100 * $cloverRevenue / $cloverGPV
Write-Output "`nClover indicators: revenue per merchant = `$$($revenuePerMerchantDollars.ToString('N0')); revenue / GPV = $($revenueYield.ToString('N2'))%"

# TTM unusual-item bridges: FY2025 + 9M2026 - 9M2025, except where noted.
$ttmItems = [ordered]@{
    'Merger and integration costs' = [decimal]59 + [decimal]83 - [decimal]47
    'One Fiserv costs' = [decimal]86 + [decimal]487 - [decimal]13
    'Severance costs' = [decimal]79 + [decimal]196 - [decimal]56
    'Acquired-intangible amortization (recurring D&A, not a one-off)' = [decimal]1304 + [decimal]923 - [decimal]994
    'Goodwill impairment' = [decimal]0 + [decimal]6452 - [decimal]0
    'Net disposition gains' = [decimal]120 + [decimal]191 - [decimal]117
}
Write-Output "`nTTM unusual-item bridges:"
foreach ($name in $ttmItems.Keys) {
    Write-Output "$name = $($ttmItems[$name])"
}

$jackHenryOperatingMargin = ([decimal]635.033 / [decimal]2544.339) * [decimal]100
$fisBankingAdjustedEbitdaMargin = ([decimal]3165 / [decimal]7285) * [decimal]100
Write-Output "`nCompetitor context calculations:"
Write-Output "Jack Henry FY2026 GAAP operating margin: 635.033 / 2,544.339 = $($jackHenryOperatingMargin.ToString('N2'))%"
Write-Output "FIS FY2025 Banking adjusted EBITDA margin: 3,165 / 7,285 = $($fisBankingAdjustedEbitdaMargin.ToString('N2'))% (non-GAAP)"

# Unadjusted owner-cash starting bridge, before any one-off normalization.
$ttmOwnerCashUnadjusted = [decimal]-3932 + [decimal]3369 - [decimal]1880 - [decimal]270 + $ttmNetBorrowing
Write-Output "`nUnadjusted TTM owner-cash starting bridge: -3,932 + 3,369 - 1,880 - 270 + ($ttmNetBorrowing) = $ttmOwnerCashUnadjusted"
