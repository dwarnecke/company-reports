$ErrorActionPreference = 'Stop'
# USD millions, in order FY25, FY24, FY23, 9M26, 9M25.
# Charter FY25 Form 10-K statements of operations and cash flows, Notes 14, 17-18,
# and Q3-26 Form 10-Q statements and MD&A EBITDA reconciliations.
$inputs = [ordered]@{
    'Revenue' = @(54774,55085,54607,42045,41173)
    'Operating income' = @(12908,13118,12559,2745,9647)
    'Franchise impairment' = @(0,0,0,6326,0)
    'Consolidated net income' = @(5766,5853,5261,188,4220)
    'Net income attributable to Charter' = @(4987,5083,4557,58,3655)
    'D&A' = @(8711,8673,8696,7029,6517)
    'Reported capex' = @(11659,11269,11115,8753,8324)
    'Capex accrual movement (cash flow)' = @(586,1096,172,-488,239)
    'Receivables cash movement' = @(-416,-129,-44,-216,-334)
    'Prepaids and other asset cash movement' = @(-517,-609,-572,-284,-355)
    'Payables and other liability cash movement' = @(280,-310,169,706,446)
    'Stock compensation' = @(673,651,692,518,530)
    'Cox business purchase, net cash' = @(0,0,0,4158,0)
    'Other investing net cash outflow' = @(547,481,184,312,497)
    'Operating cash flow' = @(16077,14430,14433,12256,12316)
    'Net interest expense' = @(5042,5229,5188,3873,3772)
    'Adjusted EBITDA' = @(22708,22569,21894,17029,17017)
}
$known = [decimal]'0.1' + [decimal]'0.2'
if ($known -ne [decimal]'0.3') { throw 'Decimal arithmetic check failed.' }

$facts = @{}
foreach ($name in $inputs.Keys) {
    $a = @($inputs[$name] | ForEach-Object { [decimal]$_ })
    $trailing = $a[0] + $a[3] - $a[4]
    $facts[$name] = @($trailing, $a[0], $a[1], $a[2])
}
$derived = [ordered]@{
    'EBIT before franchise impairment' = @(0,0,0,0)
    'Cash capex' = @(0,0,0,0)
    'Working-capital investment' = @(0,0,0,0)
    'Free cash flow, company definition' = @(0,0,0,0)
}
for ($i=0; $i -lt 4; $i++) {
    $derived['EBIT before franchise impairment'][$i] = $facts['Operating income'][$i]+$facts['Franchise impairment'][$i]
    $derived['Cash capex'][$i] = $facts['Reported capex'][$i]-$facts['Capex accrual movement (cash flow)'][$i]
    $derived['Working-capital investment'][$i] = -($facts['Receivables cash movement'][$i]+$facts['Prepaids and other asset cash movement'][$i]+$facts['Payables and other liability cash movement'][$i])
    $derived['Free cash flow, company definition'][$i] = $facts['Operating cash flow'][$i]-$derived['Cash capex'][$i]
}
'| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($name in $inputs.Keys) {
    "| $name | " + ($facts[$name] -join ' | ') + ' |'
}
foreach ($name in $derived.Keys) {
    "| $name | " + ($derived[$name] -join ' | ') + ' |'
}

