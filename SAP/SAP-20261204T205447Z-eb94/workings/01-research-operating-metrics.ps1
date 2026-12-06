$fx = [decimal]1.0801
# EUR millions. SAP Q3 2026 statement, 2025 Form 20-F, 2022 Form 20-F and 2009 annual report.
$amounts = [ordered]@{
    'Q3 2026 current cloud backlog' = 24144
    'Q3 2025 current cloud backlog' = 18839
    'FY25 current cloud backlog' = 21052
    '9M26 cloud ERP Suite revenue' = 16662
    'FY25 capitalized contract costs' = 5094
    'FY24 capitalized contract costs' = 4843
    'FY25 amortization of contract costs' = (1108 + 511)
    'FY24 amortization of contract costs' = (1107 + 418)
    'FY25 Teradata accrual' = 387
    '9M26 additional Teradata expense' = 29
    'Teradata settlement recorded EUR amount' = 408
    'FY25 restructuring cash outflow' = 800
    'FY24 restructuring cash outflow' = 2500
    'FY23 Qualtrics after-tax discontinued earnings' = 2363
    'FY23 Qualtrics pretax sale gain' = 3562
    'FY23 Qualtrics cash leaving SAP Group at disposal' = 713
    'FY23 Qualtrics gross disposal inflow' = 7068
    'FY25 purchase obligations' = 8644
    'FY25 FY27-30 purchase obligations' = 5928
    'Reltio consideration' = 1076
    'Reltio disclosed identifiable intangible assets' = 452
    'Dremio preliminary consideration' = 515
    'Prior Labs preliminary consideration' = 518
    'SAP France sovereign investment announcement cap' = 300
    'FY20 group revenue' = 27338
    'FY21 group revenue' = 27842
    'FY20 licenses' = 3642
    'FY21 licenses' = 3248
    'FY08 group revenue' = 11575
    'FY09 group revenue' = 10672
    'Original FY25 cloud ambition floor' = 22000
    'Revised FY25 cloud ambition floor' = 21500
    'FY25 cloud result reported' = 21023
    'FY25 cloud result SAP constant-currency measure' = 21661
    'Original FY25 group revenue ambition floor' = 36000
    'Original FY25 non-IFRS EBIT ambition floor' = 11500
    'Revised FY25 non-IFRS EBIT ambition' = 10000
    'FY25 non-IFRS EBIT reported' = 10419
    'FY25 non-IFRS EBIT SAP constant-currency measure' = 10661
    'Q3-cloud FY26 management range low' = 25800
    'Q3-cloud FY26 management range high' = 26200
    'Q3 FY26 IFRS financial liabilities' = (2053 + 8535)
    '2026â€“27 buyback authorization' = 10000
}
foreach ($inputAmount in $amounts.GetEnumerator()) {
    '{0}: USD {1:N2}m [EUR {2:N0}m]' -f $inputAmount.Key, ([decimal]$inputAmount.Value * $fx), $inputAmount.Value
}
$rates = [ordered]@{
    'Cloud gross margin FY25' = [decimal]15543 / 21023
    'Software and support gross margin FY25' = ([decimal]11515 - 1313) / 11515
    'Services gross margin FY25' = ([decimal]4262 - 3193) / 4262
    'IFRS EBIT margin FY25' = [decimal]9617 / 36800
    'IFRS EBIT margin TTM' = [decimal]10654 / 39387
    'Cloud plus support share FY25' = ([decimal]21023 + 10525) / 36800
    'Cloud plus support share TTM' = ([decimal]24521 + 9898) / 39387
    'Q3 current cloud backlog reported growth' = ([decimal]24144 / 18839) - 1
    'EU organizations with 10 or more staff proxy, millions' = [decimal]34 * [decimal]0.058
}
foreach ($rate in $rates.GetEnumerator()) {
    if ($rate.Key.EndsWith('millions')) { '{0}: {1:N2}' -f $rate.Key, $rate.Value }
    else { '{0}: {1:P1}' -f $rate.Key, $rate.Value }
}

