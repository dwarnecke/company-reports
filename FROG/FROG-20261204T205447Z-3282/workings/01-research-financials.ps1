# JFrog FY2025 10-K pp. 71, 73-74 and Q3 FY2026 10-Q pp. 4, 8.
# USD thousands. Columns: FY2025, FY2024, FY2023, 9M2026, 9M2025.
$rows = [ordered]@{
    'Revenue' = @(531840,428488,349886,496919,386534)
    'SaaS revenue' = @(243311,167969,119326,267864,173087)
    'Self-managed revenue' = @(288529,260519,230560,229055,213447)
    'Gross profit' = @(408387,330188,272843,390649,295251)
    'Operating income' = @(-91853,-91098,-75548,-28029,-70531)
    'Net income' = @(-71819,-69236,-61256,-5879,-56609)
    'D&A' = @(24503,21460,15303,15142,18931)
    'Acquired intangibles amortization, approximate' = @(20900,17600,11800,12367,16245)
    'Capex' = @(3460,3143,1982,7200,2620)
    'SBC' = @(156657,131106,95171,120997,115714)
    'CFO' = @(145729,110924,74155,164726,95034)
    'Acquisition cash net' = @(0,156714,0,0,0)
    'R&D expense' = @(195089,160864,134584,162193,141926)
    'Sales and marketing' = @(223932,190401,150675,181526,164212)
    'G&A' = @(81219,70021,63132,74959,59644)
    'Interest and other income' = @(25816,25278,21032,22912,18947)
    'AR cash movement' = @(-29328,-13512,-14109,-16994,-13922)
    'Prepaids and other assets cash movement' = @(-5491,-7821,2162,-14317,-2973)
    'AP cash movement' = @(3618,-7317,1705,1315,6712)
    'Accrued and other liabilities cash movement' = @(20775,13839,10681,9934,4301)
    'Deferred revenue cash movement' = @(67757,60131,38390,80622,34533)
    'Deferred acquisition cost net investment' = @(15069,12084,7807,24260,6661)
    'Deferred acquisition cost amortization, approximate' = @(19900,14400,10200,20000,14200)
}
$shareInputs = [ordered]@{
    FY2022 = 100907857; FY2024 = 112754822; FY2025 = 119615355
    Sep2026 = 124621715; RSU = 8050150; Option = 761775
    Acquisition = 251452; OptionStrike = [decimal]12.07
    Repurchases = 47727; CostUSD = 2028000
}
$fiscal2025Customers = [decimal]6600
$refundableCredit = [decimal]6300
$acquisitionCredit = [decimal]3612
$existingCustomerGrowth = [decimal]96300
$cash = [decimal]75187
$shortTermInvestments = [decimal]805701
$test = ([decimal]0.1 + [decimal]0.2) * [decimal]10
if ($test -ne [decimal]3) { throw 'Decimal arithmetic check failed' }
"Decimal check: $test"
$rows['Working capital investment, excluding commission and leases'] = @(for ($i=0; $i -lt 5; $i++) {
    -([decimal]$rows['AR cash movement'][$i] + [decimal]$rows['Prepaids and other assets cash movement'][$i] +
        [decimal]$rows['AP cash movement'][$i] + [decimal]$rows['Accrued and other liabilities cash movement'][$i] +
        [decimal]$rows['Deferred revenue cash movement'][$i])
})
$rows['Working capital investment, including commission and excluding leases'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$rows['Working capital investment, excluding commission and leases'][$i] +
        [decimal]$rows['Deferred acquisition cost net investment'][$i]
})
$rows['Gross deferred contract acquisition costs, approximate'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$rows['Deferred acquisition cost net investment'][$i] +
        [decimal]$rows['Deferred acquisition cost amortization, approximate'][$i]
})
$rows['Reported-style free cash flow'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$rows['CFO'][$i] - [decimal]$rows['Capex'][$i]
})
$rows['FCF after charging reported SBC, before acquisitions'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$rows['Reported-style free cash flow'][$i] - [decimal]$rows['SBC'][$i]
})
$results = [ordered]@{}
'Line | TTM Sep-2026 | FY2025 | FY2024 | FY2023 | 9M2026 | 9M2025'
foreach ($key in $rows.Keys) {
    $v = $rows[$key]
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    $results[$key] = $ttm
    "$key | $ttm | $($v -join ' | ')"
}
"FY2025 revenue per year-end customer, dollars: $([decimal]$rows['Revenue'][0] * 1000 / $fiscal2025Customers)"
"FY2025 gross profit per year-end customer, dollars: $([decimal]$rows['Gross profit'][0] * 1000 / $fiscal2025Customers)"
"FY2025 gross cost per year-end customer, dollars: $(([decimal]$rows['Revenue'][0] - [decimal]$rows['Gross profit'][0]) * 1000 / $fiscal2025Customers)"
"TTM operating income before refundable R&D credit: $($results['Operating income'] - $refundableCredit)"
"TTM operating income before acquisition-related refundable R&D credit: $($results['Operating income'] - $acquisitionCredit)"
"TTM SBC / revenue: $($results['SBC'] / $results['Revenue'])"
"TTM operating margin: $($results['Operating income'] / $results['Revenue'])"
"TTM gross margin: $($results['Gross profit'] / $results['Revenue'])"
"TTM SaaS mix: $($results['SaaS revenue'] / $results['Revenue'])"
"TTM revenue growth from FY2025: $($results['Revenue'] / [decimal]$rows['Revenue'][0] - 1)"
"9M revenue growth from existing customers: $($existingCustomerGrowth / ([decimal]$rows['Revenue'][3] - [decimal]$rows['Revenue'][4]))"
"TTM gross profit increase from FY2023: $($results['Gross profit'] - [decimal]$rows['Gross profit'][2])"
"TTM operating profit increase from FY2023: $($results['Operating income'] - [decimal]$rows['Operating income'][2])"
"Cash and short-term investments: $($cash + $shortTermInvestments)"
"Average buyback cost, dollars: $([decimal]$shareInputs.CostUSD / [decimal]$shareInputs.Repurchases)"
"FY2022 to Sep-2026 share count growth: $([decimal]$shareInputs.Sep2026 / [decimal]$shareInputs.FY2022 - 1)"
"FY2025 to Sep-2026 share count growth: $([decimal]$shareInputs.Sep2026 / [decimal]$shareInputs.FY2025 - 1)"
"September listed ordinary shares plus gross identified awards: $([decimal]$shareInputs.Sep2026 + $shareInputs.RSU + $shareInputs.Option + $shareInputs.Acquisition)"
"September option exercise proceeds, dollars: $([decimal]$shareInputs.Option * $shareInputs.OptionStrike)"
