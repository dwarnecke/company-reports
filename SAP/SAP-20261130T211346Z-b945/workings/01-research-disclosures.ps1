$ErrorActionPreference = 'Stop'
$usdPerEur = [decimal]'1.0894'

# EUR millions from the FY25 Form 20-F, Q3 2026 statement and H1 2026 report.
$inputs = [ordered]@{
    'FY25 total cloud backlog' = 77300
    'FY24 total cloud backlog' = 63300
    'Q3 2026 cloud revenue' = 6668
    'Q3 2026 acquisition revenue contribution' = 49
    'Q3 2026 acquisition operating loss' = 59
    'Reltio total preliminary consideration' = 1076
    'Dremio preliminary consideration' = 515
    'Prior Labs preliminary consideration' = 518
    'FY25 restructuring cash paid rounded' = 800
    'FY24 restructuring cash paid rounded' = 2500
    'Q3 2025 individual tax or workforce headwind rounded' = 100
    'FY23 profit from discontinued operations' = 2363
    'FY25 equity-settled SBC expense' = 1331
    'FY24 equity-settled SBC expense' = 1591
    'FY23 equity-settled SBC expense' = 1414
    'FY25 total capitalized contract costs balance' = 5094
    'FY24 total capitalized contract costs balance' = 4843
    'FY25 amortization of acquiring contracts' = 1108
    'FY25 amortization of fulfilling contracts' = 511
    'FY25 purchase obligations' = 8644
    'FY25 purchase obligations due in 2026' = 2574
    'FY25 purchase obligations due in 2027-2030' = 5928
    'FY25 purchase obligations due thereafter' = 142
    'FY25 prepaid expenses and advance payments' = 2134
    'FY24 prepaid expenses and advance payments' = 1495
    'FY25 dividends paid in May 2026' = 2883
    'FY25 U.S. revenue' = 11537
    'FY25 Germany revenue' = 5828
    'Announced buyback authorization through 2027' = 10000
    'FY25 equity investments' = 6716
    'FY24 equity investments' = 6545
    '2026 cloud revenue outlook bottom at constant currency' = 25800
    '2026 cloud revenue outlook top at constant currency' = 26200
    '2026 cloud and software revenue outlook bottom at constant currency' = 36300
    '2026 cloud and software revenue outlook top at constant currency' = 36800
    '2026 non-IFRS operating profit outlook bottom at constant currency' = 11800
    '2026 non-IFRS operating profit outlook top at constant currency' = 12200
    '2026 SAP free cash flow outlook at actual currencies' = 10000
}
$fy25CashDividendPerShare = [decimal]'2.50'
if (([decimal]100 * $usdPerEur) -ne [decimal]'108.94') {
    throw 'Known conversion failed'
}
'Known calculation: EUR 100 x 1.0894 = USD 108.94'
'Disclosure | EURm | USDm'
foreach ($inputRow in $inputs.GetEnumerator()) {
    '{0} | {1} | {2:F2}' -f $inputRow.Key, $inputRow.Value, ([decimal]$inputRow.Value * $usdPerEur)
}
'FY25 dividend per share | EUR {0:F2} | USD {1:F4}' -f
    $fy25CashDividendPerShare, ($fy25CashDividendPerShare * $usdPerEur)
