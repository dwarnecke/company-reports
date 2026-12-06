$ErrorActionPreference = 'Stop'

# USD millions. Column order is FY2026, FY2025, FY2024, Q1 FY2027, Q1 FY2026.
# PANW FY2026 10-K and Q1 FY2027 10-Q, statements of operations and cash flows.
$filed = [ordered]@{
    'Revenue' = 11480, 9221, 8027, 3445, 2474
    'Product revenue' = 2280, 1802, 1603, 595, 434
    'Subscription and support revenue' = 9200, 7419, 6424, 2850, 2040
    'Gross profit' = 8077, 6770, 5968, 2342, 1836
    'GAAP operating income' = 695, 1243, 684, 96, 309
    'GAAP net income' = 307, 1134, 2578, 482, 334
    'D&A' = 855, 343, 284, 347, 89
    'Purchased intangible amortization within D&A' = 640, 166, 121, 283, 40
    'Capex and other asset purchases' = 440, 247, 157, 87, 84
    'Expensed R&D' = 2552, 1984, 1810, 798, 528
    'SBC cash flow add-back' = 1774, 1295, 1076, 596, 370
    'SBC in costs and expenses' = 1815, 1300, 1079, 606, 370
    'Trade receivables' = -335, -345, -155, 1586, 1622
    'Financing receivables' = 181, 191, -866, 139, 125
    'Deferred contract costs paid' = -795, -555, -490, -135, -82
    'Prepaid and other assets' = -139, 88, -134, -470, -33
    'Payables' = 43, 107, -15, 16, -2
    'Accrued compensation' = 327, 51, 4, -455, -210
    'Accrued and other liabilities' = 95, 147, 385, -39, -53
    'Deferred revenue' = 1202, 1239, 2180, -173, -522
    'Deferred contract cost amortization' = 590, 481, 446, 185, 126
    'Business acquisition net cash' = 4663, 1054, 611, 624, 2
    # Purchase allocations for the individually disclosed acquisitions, excluding goodwill.
    'Identified purchased intangibles in named transactions' = (565 + 6279 + 55 + 15), (476 + 70), (45 + 132), (104 + 31), 0
    'Operating cash flow' = 4553, 3716, 3258, 1929, 1771
    'Buybacks' = 1000, 0, 567, 0, 0
}
$workingCapitalRows = 'Trade receivables', 'Financing receivables', 'Deferred contract costs paid',
    'Prepaid and other assets', 'Payables', 'Accrued compensation', 'Accrued and other liabilities', 'Deferred revenue'
$fy26SegmentQuarters = [ordered]@{
    'Network and AI Security' = 1904, 2025, 2094, 2331
    'Cortex' = 422, 431, 481, 586
    'Idira' = 0, 0, 278, 336
    'Corporate and Other' = 148, 138, 149, 157
}
$latestBasicShares = [decimal]821
$quarterEmployeeDilution = [decimal]17
$quarterConvertibleDilution = [decimal]2
$cashAndInvestments = [decimal]9135
$noteFairValue = [decimal]1930
$cappedCallFairValue = [decimal]169
$initialNotePrincipal = [decimal]1250
$convertedNotePrincipal = [decimal]153
$appliedComputeStatedConsideration = [decimal]4500
$appliedComputeContractSharePrice = [decimal]337.16

function Get-TrailingValue([decimal]$Annual, [decimal]$LatestQuarter, [decimal]$PriorQuarter) {
    $Annual + $LatestQuarter - $PriorQuarter
}

if ((Get-TrailingValue 100 30 20) -ne [decimal]110 -or ([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Known calculation failed.'
}
Write-Output 'Known calculations passed.'
$filed['Working capital investment'] = foreach ($column in 0..4) {
    $cashContribution = [decimal]0
    foreach ($line in $workingCapitalRows) {
        $cashContribution += [decimal]$filed[$line][$column]
    }
    -$cashContribution
}
$filed['Operating cash less capex'] = foreach ($column in 0..4) {
    [decimal]$filed['Operating cash flow'][$column] - [decimal]$filed['Capex and other asset purchases'][$column]
}
$filed['Operating cash less capex and SBC'] = foreach ($column in 0..4) {
    [decimal]$filed['Operating cash less capex'][$column] - [decimal]$filed['SBC cash flow add-back'][$column]
}
$filed['Operating income before purchased intangible amortization'] = foreach ($column in 0..4) {
    [decimal]$filed['GAAP operating income'][$column] + [decimal]$filed['Purchased intangible amortization within D&A'][$column]
}
foreach ($line in $filed.Keys) {
    $values = $filed[$line]
    [pscustomobject]@{
        Line = $line
        TTM = Get-TrailingValue $values[0] $values[3] $values[4]
        FY2026 = $values[0]
        FY2025 = $values[1]
        FY2024 = $values[2]
        Q1FY2027 = $values[3]
        Q1FY2026 = $values[4]
    }
}

$segmentTotal = [decimal]0
foreach ($segment in $fy26SegmentQuarters.Keys) {
    $segmentRevenue = [decimal]0
    foreach ($quarterRevenue in $fy26SegmentQuarters[$segment]) {
        $segmentRevenue += [decimal]$quarterRevenue
    }
    $segmentTotal += $segmentRevenue
    Write-Host "$segment FY2026 revenue: $segmentRevenue"
}
if ($segmentTotal -ne [decimal]$filed['Revenue'][0]) {
    throw 'Segment revenue does not reconcile to consolidated revenue.'
}
Write-Host "Estimated diluted share count with convertible dilution: $($latestBasicShares + $quarterEmployeeDilution + $quarterConvertibleDilution) million"
Write-Host "Estimated diluted share count for debt fair-value method: $($latestBasicShares + $quarterEmployeeDilution) million"
Write-Host "Gross liquid investments less net note and capped-call fair value: $($cashAndInvestments - $noteFairValue + $cappedCallFairValue) million"
Write-Host "Remaining note principal: $($initialNotePrincipal - $convertedNotePrincipal) million"
Write-Host "Illustrative acquisition shares before contractual adjustments: $([decimal]::Round($appliedComputeStatedConsideration / $appliedComputeContractSharePrice, 2)) million"
