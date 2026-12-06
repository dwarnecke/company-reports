$ErrorActionPreference = 'Stop'

# USD millions. Columns are FY25, FY24, FY23, 9M26 and 9M25.
# Intel FY25 Form 10-K, statements of operations and cash flows and Notes 3 and 6.
# Intel Q3 FY26 Form 10-Q, statements of operations and cash flows and Notes 4 and 5.
$financials = [ordered]@{
    'Revenue' = @(52853, 53101, 54228, 46218, 39179)
    'Operating income' = @(-2214, -11678, 93, 1182, -2794)
    'Net income' = @(26, -19233, 1675, -11609, 359)
    'Net income attributable to Intel' = @(-267, -18756, 1689, -11441, 324)
    'Depreciation' = @(10757, 9951, 7847, 8933, 7971)
    'Amortization' = @(949, 1428, 1755, 659, 708)
    'Investing cash capex' = @(14646, 23944, 25750, 10216, 11158)
    'Vendor-financed capex payments' = @(3026, 1178, 0, 1618, 2493)
    'Receivables cash change' = @(-449, -75, 731, -281, 162)
    'Inventory cash change' = @(-138, -1105, 2097, -1450, -9)
    'Payables cash change' = @(297, 634, -801, 821, -281)
    'Accrued compensation cash change' = @(788, -218, -614, -207, 541)
    'SBC' = @(2434, 3410, 3229, 1894, 1896)
    'Acquisition cash identified' = @(0, 0, 0, 596, 0)
    'Other investing cash flow' = @(352, -818, 563, -590, 494)
    'R&D expense' = @(13774, 16546, 16046, 10233, 10555)
    'CFO' = @(9697, 8288, 11471, 13184, 5409)
    'Cash capital incentives received' = @(1577, 1936, 1011, 215, 1018)
    'Finance lease payments' = @(105, 1, 96, 951, 103)
    'Restructuring and other expense' = @(2191, 6970, -62, 4294, 2221)
    'Interest expense' = @(1091, 1034, 878, 908, 808)
    'Interest capitalized, rounded annual' = @(1200, 1500, 1500, 806, 964)
}
$openingShares = [decimal]5315
$nonContingentEscrow = [decimal]66
$contingentEscrow = [decimal]66
$quarterlyDilution = [decimal]63
$quarterlyContingentDilution = [decimal]5
$cash = [decimal]21846
$shortTermInvestments = [decimal]32159
$shortTermDebt = [decimal]3817
$longTermDebt = [decimal]46317
# Intel FY19 and FY22 Forms 10-K. Columns follow the order of the main table.
$cycleYears = [ordered]@{
    FY18 = @(70848,23316,21053,7520,1565,15181,0,-1714,-214,211,-260,1546,190)
    FY19 = @(71965,22035,21048,9204,1622,16213,0,-935,-1481,696,91,1705,1958)
    FY20 = @(77867,23678,20899,10482,1757,14259,194,883,-687,405,348,1854,837)
    FY21 = @(79024,19456,19868,9953,1839,18733,1596,-2674,-2339,1190,515,2036,209)
    FY22 = @(63054,2334,8017,11128,1907,24844,206,5327,-2436,-29,-1533,3128)
}
$cashBuybacks = [ordered]@{
    FY18 = @(10730,217)
    FY19 = @(13576,272)
    FY20 = @(14229,275)
    FY21 = @(2415,40)
}
$debtPrincipalAtYearEnd = [decimal]47235
$maturedDebt = [decimal]2500
$newSeniorNotes = [decimal]6500
$intelFoundryAnnual = @(-7083, -13291, -10318)

function Get-TrailingValue($Series) {
    [decimal]$Series[0] + [decimal]$Series[3] - [decimal]$Series[4]
}

if ((Get-TrailingValue @(10, 0, 0, 6, 5)) -ne [decimal]11) {
    throw 'Known trailing-period arithmetic check failed.'
}

$financials['D&A'] = @(for ($index = 0; $index -lt 5; $index++) {
    [decimal]$financials.Depreciation[$index] + [decimal]$financials.Amortization[$index]
})
$financials['Total cash capex'] = @(for ($index = 0; $index -lt 5; $index++) {
    [decimal]$financials['Investing cash capex'][$index] + [decimal]$financials['Vendor-financed capex payments'][$index]
})
$financials['Operating working-capital investment'] = @(for ($index = 0; $index -lt 5; $index++) {
    -([decimal]$financials['Receivables cash change'][$index] + [decimal]$financials['Inventory cash change'][$index] +
      [decimal]$financials['Payables cash change'][$index] + [decimal]$financials['Accrued compensation cash change'][$index])
})

'Line | TTM | FY25 | FY24 | FY23'
foreach ($entry in $financials.GetEnumerator()) {
    '{0} | {1} | {2} | {3} | {4}' -f $entry.Key, (Get-TrailingValue $entry.Value), $entry.Value[0], $entry.Value[1], $entry.Value[2]
}
$reportedInterest = Get-TrailingValue $financials['Interest expense']
$grossInterest = $reportedInterest + (Get-TrailingValue $financials['Interest capitalized, rounded annual'])
$trailingOperatingIncome = Get-TrailingValue $financials['Operating income']
$dilutedShares = $openingShares + $nonContingentEscrow + $quarterlyDilution - $quarterlyContingentDilution
'Reported and gross interest coverage | {0:N2}x | {1:N2}x' -f ($trailingOperatingIncome / $reportedInterest), ($trailingOperatingIncome / $grossInterest)
'Cash plus short-term investments less reported debt | {0}' -f ($cash + $shortTermInvestments - $shortTermDebt - $longTermDebt)
'Diluted shares, base and all escrow released | {0} | {1}' -f $dilutedShares, ($dilutedShares + $contingentEscrow)

'Cycle year | Revenue | EBIT | Net income | D&A | Cash capex including NAND | Operating WC investment | SBC | Cash acquisitions separately disclosed'
foreach ($entry in $cycleYears.GetEnumerator()) {
    $row = $entry.Value
    $da = [decimal]$row[3] + [decimal]$row[4]
    $capex = [decimal]$row[5] + [decimal]$row[6]
    $workingCapital = -([decimal]$row[7] + [decimal]$row[8] + [decimal]$row[9] + [decimal]$row[10])
    '{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8}' -f $entry.Key, $row[0], $row[1], $row[2], $da, $capex, $workingCapital, $row[11], $row[12]
}
foreach ($entry in $cashBuybacks.GetEnumerator()) {
    '{0} buyback cash divided by rounded shares | {1:N1}' -f $entry.Key, ([decimal]$entry.Value[0] / [decimal]$entry.Value[1])
}
'Updated public-notes principal | {0}' -f ($debtPrincipalAtYearEnd - $maturedDebt + $newSeniorNotes)
'FY23–25 cumulative cash capex | {0}' -f ([decimal]$financials['Total cash capex'][0] + [decimal]$financials['Total cash capex'][1] + [decimal]$financials['Total cash capex'][2])
'FY23–25 cumulative foundry segment operating result | {0}' -f ([decimal]$intelFoundryAnnual[0] + [decimal]$intelFoundryAnnual[1] + [decimal]$intelFoundryAnnual[2])
