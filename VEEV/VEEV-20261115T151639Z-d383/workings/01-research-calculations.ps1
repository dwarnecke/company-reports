# Veeva Systems (VEEV) research-stage calculations
# Units are USD millions unless stated otherwise. Inputs are at the top so later
# stages can change and rerun them. Positive working-capital investment is a use
# of cash; negative is a release. All arithmetic is [decimal].

$ErrorActionPreference = 'Stop'

# Small known-value test required by the analytical policy.
$test = [decimal]1.2 + [decimal]2.3
if ($test -ne [decimal]3.5) { throw "Decimal arithmetic test failed" }
"Decimal test: 1.2 + 2.3 = $test"

# TTM = FY2026 + six months ended July 31, 2026 - six months ended July 31, 2025.
$ttmInputs = [ordered]@{
    Revenue            = @([decimal]3195.311, [decimal]1810.911, [decimal]1548.124)
    NetIncome          = @([decimal]908.906,  [decimal]534.365,  [decimal]428.499)
    DepreciationAmort  = @([decimal]37.972,   [decimal]22.458,   [decimal]19.948)
    CapitalExpenditure = @([decimal]29.131,   [decimal]9.773,    [decimal]12.213)
    WorkingCapitalInv  = @([decimal]66.259,   [decimal]-526.328, [decimal]-408.449)
    LitigationCharge   = @([decimal]30.627,   [decimal]0,        [decimal]30.627)
    StockCompensation  = @([decimal]472.703,  [decimal]256.062,  [decimal]234.176)
    OtherIncome        = @([decimal]278.139,  [decimal]148.930,  [decimal]134.545)
}

"`nTTM bridge (FY + current YTD - prior YTD):"
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm = $v[0] + $v[1] - $v[2]
    "{0,-22} FY={1,10:N3} CurrentYTD={2,10:N3} PriorYTD={3,10:N3} TTM={4,10:N3}" -f $line,$v[0],$v[1],$v[2],$ttm
}

# Cash-flow statement components used for the working-capital definition:
# A/R, unbilled A/R, prepaid/current and long-term operating assets, A/P,
# accrued expenses/current liabilities, and deferred revenue. The filing reports
# cash-flow effects; investment is the negative of their sum. Deferred commissions,
# taxes, leases and other long-term liabilities are excluded.
$wcCashEffects = [ordered]@{
    FY2022       = @([decimal]-67.020,[decimal]-16.060,[decimal]-2.910,[decimal]-2.997,[decimal]9.439,[decimal]116.144)
    FY2023       = @([decimal]-72.177,[decimal]-18.908,[decimal]-47.399,[decimal]21.429,[decimal]9.276,[decimal]140.472)
    FY2024       = @([decimal]-149.810,[decimal]45.809,[decimal]0.414,[decimal]-10.230,[decimal]-4.249,[decimal]188.164)
    FY2025       = @([decimal]-164.572,[decimal]-4.396,[decimal]-17.453,[decimal]-1.961,[decimal]-1.414,[decimal]227.838)
    FY2026       = @([decimal]-244.704,[decimal]-9.848,[decimal]-33.825,[decimal]6.080,[decimal]2.982,[decimal]213.056)
    H1FY2027     = @([decimal]768.314,[decimal]-18.361,[decimal]-21.394,[decimal]-0.652,[decimal]-1.578,[decimal]-200.001)
    H1FY2026     = @([decimal]593.032,[decimal]-9.587,[decimal]-21.232,[decimal]3.361,[decimal]23.763,[decimal]-180.888)
}

"`nWorking-capital cash-effect recheck:"
foreach ($period in $wcCashEffects.Keys) {
    $sum = [decimal]0
    foreach ($item in $wcCashEffects[$period]) { $sum += $item }
    $investment = -$sum
    "{0,-10} cash effect={1,10:N3}; investment={2,10:N3}" -f $period,$sum,$investment
}

$history = @(
    [pscustomobject]@{FY=2022; Revenue=[decimal]1850.777; GrossProfit=[decimal]1347.099; OperatingIncome=[decimal]505.496; NetIncome=[decimal]427.390; DA=[decimal]27.448; Capex=[decimal]14.214; WCInv=[decimal]-36.596; SBC=[decimal]234.636},
    [pscustomobject]@{FY=2023; Revenue=[decimal]2155.060; GrossProfit=[decimal]1545.655; OperatingIncome=[decimal]459.091; NetIncome=[decimal]487.706; DA=[decimal]29.122; Capex=[decimal]13.512; WCInv=[decimal]-32.693; SBC=[decimal]351.907},
    [pscustomobject]@{FY=2024; Revenue=[decimal]2363.673; GrossProfit=[decimal]1686.382; OperatingIncome=[decimal]429.334; NetIncome=[decimal]525.705; DA=[decimal]32.628; Capex=[decimal]26.196; WCInv=[decimal]-70.098; SBC=[decimal]393.733},
    [pscustomobject]@{FY=2025; Revenue=[decimal]2746.619; GrossProfit=[decimal]2046.983; OperatingIncome=[decimal]691.435; NetIncome=[decimal]714.138; DA=[decimal]39.383; Capex=[decimal]20.519; WCInv=[decimal]-38.042; SBC=[decimal]437.350},
    [pscustomobject]@{FY=2026; Revenue=[decimal]3195.311; GrossProfit=[decimal]2413.292; OperatingIncome=[decimal]916.369; NetIncome=[decimal]908.906; DA=[decimal]37.972; Capex=[decimal]29.131; WCInv=[decimal]66.259; SBC=[decimal]472.703}
)

"`nFive-year history and ratios:"
"FY Revenue GrossMargin OpMargin NetMargin D&A/Revenue Capex/Revenue WCInv/Revenue SBC/Revenue"
foreach ($h in $history) {
    "{0} {1:N3} {2:N2}% {3:N2}% {4:N2}% {5:N2}% {6:N2}% {7:N2}% {8:N2}%" -f `
        $h.FY,$h.Revenue,($h.GrossProfit/$h.Revenue*100),($h.OperatingIncome/$h.Revenue*100), `
        ($h.NetIncome/$h.Revenue*100),($h.DA/$h.Revenue*100),($h.Capex/$h.Revenue*100), `
        ($h.WCInv/$h.Revenue*100),($h.SBC/$h.Revenue*100)
}

# Four-year revenue CAGR, using repeated decimal multiplication for the check.
$revenueMultiple = $history[4].Revenue / $history[0].Revenue
$growthGuess = [decimal]0.146
$factor = [decimal]1
1..4 | ForEach-Object { $factor = $factor * ([decimal]1 + $growthGuess) }
"`nFY2022-FY2026 revenue multiple: {0:N6}x" -f $revenueMultiple
"14.6% repeated-decimal four-year factor check: {0:N6}x" -f $factor

# Product-area and unit-economics calculations. Customer counts overlap across
# product areas, so these are descriptive revenue-intensity figures, not CAC/LTV.
$fy26Customers = [decimal]1552
$fy25Customers = [decimal]1477
$fy26SubRevenue = [decimal]2684.194
$fy25SubRevenue = [decimal]2284.659
$fy26SubCost = [decimal]362.888
$fy25SubCost = [decimal]323.070
$fy26ServicesRevenue = [decimal]511.117
$fy26ServicesCost = [decimal]419.131

"`nUnit economics / revenue intensity:"
"FY2026 revenue per ending customer: {0:N3}" -f ([decimal]3195.311/$fy26Customers)
"FY2025 revenue per ending customer: {0:N3}" -f ([decimal]2746.619/$fy25Customers)
"FY2026 subscription gross profit per ending customer: {0:N3}" -f (($fy26SubRevenue-$fy26SubCost)/$fy26Customers)
"FY2025 subscription gross profit per ending customer: {0:N3}" -f (($fy25SubRevenue-$fy25SubCost)/$fy25Customers)
"FY2026 subscription gross margin: {0:N2}%" -f (($fy26SubRevenue-$fy26SubCost)/$fy26SubRevenue*100)
"FY2026 services gross margin: {0:N2}%" -f (($fy26ServicesRevenue-$fy26ServicesCost)/$fy26ServicesRevenue*100)
"FY2026 revenue increase per net added ending customer (expansion-heavy, not acquisition economics): {0:N3}" -f (([decimal]3195.311-[decimal]2746.619)/($fy26Customers-$fy25Customers))
"FY2026 Commercial total revenue: {0:N3}" -f ([decimal]1257.568+[decimal]189.307)
"FY2026 R&D and Quality total revenue: {0:N3}" -f ([decimal]1426.626+[decimal]321.810)
"FY2025 Commercial total revenue: {0:N3}" -f ([decimal]1104.888+[decimal]185.302)
"FY2025 R&D and Quality total revenue: {0:N3}" -f ([decimal]1179.771+[decimal]276.658)

# Balance sheet and share count.
$cash = [decimal]1812.012
$investments = [decimal]5430.935
$minimumOperatingCash = [decimal]750.000 # judgment, not a filing figure
$coverShares = [decimal]161.908850
$q2Dilution = [decimal]2.713

"`nBalance sheet / shares:"
"Cash plus investments: {0:N3}" -f ($cash+$investments)
"Excess assets after 750.000 minimum operating cash: {0:N3}" -f ($cash+$investments-$minimumOperatingCash)
"Valuation-date diluted-share proxy: {0:N6}" -f ($coverShares+$q2Dilution)
"Remaining 2bn repurchase authorization from program-table amounts (exact arithmetic; filing rounds to 1.4bn): {0:N3}" -f ([decimal]2000-[decimal]179.930-[decimal]466.835)

# Segment bridge and selected competitor margins.
"`nSegment bridge:"
"FY2026 adjusted segment profit less excluded items: {0:N3}" -f ([decimal]1433.845-[decimal]517.476)
"FY2025 adjusted segment profit less excluded items: {0:N3}" -f ([decimal]1152.343-[decimal]460.908)
"IQVIA 2025 Technology & Analytics segment margin: {0:N2}%" -f ([decimal]1595/[decimal]6626*100)

# TTM owner-cash starting bridge before deferred commissions/other reinvestment.
$ttmOwnerCashBeforeOther = [decimal]1014.772+[decimal]40.482-[decimal]26.691-([decimal]-51.620)
$fy26DeferredCostNetInvestment = [decimal]20.001-[decimal]16.423
$currentDeferredCostNetInvestment = [decimal]7.679-[decimal]9.805
$priorDeferredCostNetInvestment = [decimal]7.721-[decimal]8.205
$ttmDeferredCostNetInvestment = $fy26DeferredCostNetInvestment + $currentDeferredCostNetInvestment - $priorDeferredCostNetInvestment
"`nTTM owner-cash bridge before other identified reinvestment and net borrowing: {0:N3}" -f $ttmOwnerCashBeforeOther
"TTM net deferred-commission reinvestment: {0:N3}" -f $ttmDeferredCostNetInvestment
"TTM owner cash after deferred-commission reinvestment, before any normalization: {0:N3}" -f ($ttmOwnerCashBeforeOther-$ttmDeferredCostNetInvestment)
"(Net income + D&A - capex - working-capital investment; SBC is not added back.)"
"TTM other income included in net income (not all separately identified as interest): {0:N3}" -f `
    ($ttmInputs.OtherIncome[0] + $ttmInputs.OtherIncome[1] - $ttmInputs.OtherIncome[2])
