$ErrorActionPreference = 'Stop'
$cadToUsd = [decimal]1.0801 / [decimal]1.5412

# CAD millions unless stated otherwise. Q3 interim balance sheet, Notes 22
# and 26, MD&A Sections 7.5–7.10, and FY25 financial statements.
$capital = [ordered]@{
    'Long-term debt including current maturities' = 29784
    'Lease liabilities included above' = 3238
    'Junior subordinated notes included above' = 7397
    'Short-term borrowings' = 1576
    'Current maturities of long-term debt' = 3854
    'Cash and temporary investments, net' = 1308
    'Revolver available net of commercial paper backstop' = 1049
    'Receivables facility available' = 680
    'Company-defined net debt' = 25981
    'Trailing net interest cost' = 1513
    'TTM pre-impairment EBIT' = (-592 + 2935)
    'FY25 pre-impairment EBIT' = (2363 + 500)
    'FY24 pre-impairment EBIT' = 2804
    'Q3 mobile phone monthly ARPU' = 57.22
    'RBS gross deal price' = 725
    'Proposed cash consideration per share' = 6.35
    '2025 buyback cost' = 40
}
$maturities = [ordered]@{
    '2026 remainder at September 30' = 1363
    '2027' = 2491
    '2028' = 2422
    '2029' = 1795
    '2030' = 1934
    '2031 to 2035' = 6951
    'After 2035' = 12140
}
$sharesOctober = [decimal]1592
$equityAwardsOctober = [decimal]23
$optionsOctober = [decimal]3
$buybackShares = [decimal]2
$fy25LongTermDebt = [decimal]30539
$fy25ShortTermDebt = [decimal]920
$fy25OwnersEquity = [decimal]16579
$fy25Cash = [decimal]2621
$fy25NormalizedTax = [decimal]0.265

foreach ($row in $capital.GetEnumerator()) {
    '{0}: {1:N2} USD' -f $row.Key, ([decimal]$row.Value * $cadToUsd)
}
foreach ($row in $maturities.GetEnumerator()) {
    'Maturity {0}: {1:N1} USD million' -f $row.Key, ([decimal]$row.Value * $cadToUsd)
}
'Gross debt including leases: {0:N1} USD million' -f (($capital['Long-term debt including current maturities'] + $capital['Short-term borrowings']) * $cadToUsd)
'Liquidity total: {0:N1} USD million' -f ((1308 + 1049 + 680) * $cadToUsd)
'Estimated point-in-time diluted shares: {0} million' -f ($sharesOctober + $equityAwardsOctober)
'All awards and options at full count: {0} million' -f ($sharesOctober + $equityAwardsOctober + $optionsOctober)
'FY25 buyback, approximate USD per share: {0:N2}' -f ([decimal]$capital['2025 buyback cost'] / $buybackShares * $cadToUsd)
$investedCapital = $fy25LongTermDebt + $fy25ShortTermDebt + $fy25OwnersEquity - $fy25Cash
'FY25 operating return before impairment on year-end invested capital: {0:P2}' -f ($capital['FY25 pre-impairment EBIT'] * (1 - $fy25NormalizedTax) / $investedCapital)
'TTM EBIT coverage, reported and before impairment: {0:N2}x / {1:N2}x' -f ([decimal]-592 / $capital['Trailing net interest cost']), ([decimal]$capital['TTM pre-impairment EBIT'] / $capital['Trailing net interest cost'])
