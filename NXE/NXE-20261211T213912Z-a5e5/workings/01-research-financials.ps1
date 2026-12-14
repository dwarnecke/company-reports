$ErrorActionPreference = 'Stop'

# Bank of Canada, Daily exchange rates, 2026-12-11. Historical inputs are CAD thousands.
$cadPerUsd = [decimal]1.4371

# Columns: FY25, FY24, FY23, 9M26, 9M25. Outlays are entered as positive.
$financials = [ordered]@{
    'Revenue' = @(0, 0, 0, 0, 0)
    'Operating income' = @(-89836, -78238, -84735, -99541, -53189)
    'Net income' = @(-309676, -77559, 70168, -103751, -266847)
    'Depreciation and amortization' = @(2200, 2252, 1804, 1250, 1636)
    'PP&E cash capex and advances' = @(505, 2361, 6066, (159456 + 16909), 340)
    'Working-capital investment' = @(12789, 6089, 12698, 15768, -190)
    'Exploration and evaluation cash' = @(185094, 128322, 109741, 99842, 119739)
    'SBC expensed' = @(38222, 29534, 37142, 46516, 18545)
    'SBC capitalized' = @(9889, 6911, 6867, 4860, 4682)
    'SBC total' = @(48111, 36445, 44009, 51376, 23227)
    'IsoEnergy purchases' = @(18250, 0, 0, 25000, 18250)
    'Other marketable securities purchases' = @(0, 0, 2000, 0, 0)
    'Noncash strategic uranium purchase' = @(0, 341150, 0, 0, 0)
    'Capitalized interest paid' = @(0, 0, 0, 1761, 0)
    'Operating cash flow' = @(-47512, -24087, -52616, -50987, -22507)
    'Convertible interest expensed' = @(46446, 32497, 6098, 27182, 34443)
    'Debenture fair-value P&L' = @(-78178, 18375, -48745, -6854, -79980)
}

# CAD thousands, unless the name identifies shares or the amount is already in USD.
$capital = [ordered]@{
    Cash = 567172; ShortTermInvestments = 254398; DebenturesFairValue = 508521
    RemainingDebentureSeptemberFairValue = 374257; CurrentLiabilities = 589173
    UraniumBook = 341150; IsoEnergyBook = 181010; IsoEnergyFairValue = 229721
    October2025GrossEquity = 948600; October2025NetEquity = 903728
    InitialCapex2021 = 1300000; InitialCapex2024 = 2200000
    SustainingAndClosure2024 = 785000; Closure2024 = 70000
    CashAndInvestmentsFY25 = 1123662
    IsoEnergyImpairment2025 = 81009; IsoEnergyDeconsolidationGain2023 = 204038
    RookReclassification = 721609; RookConstructionFinancialAssurance = 61848
    DenisonPhoenixInitialCapex = 600000; OpgDarlingtonUnit1OldBudget = 7700000
    CamecoIndiaContractIndicative = 2600000; OneOffCompensationYoY = 8200
}
$sharesFY23 = [decimal]525340525
$sharesFY24 = [decimal]569088514
$sharesFY25 = [decimal]659960072
$novemberCdis = [decimal]128789658
$novemberCommonExCdis = [decimal]560411770
$decemberCouponShares = [decimal]509151
$options = [decimal]44793433
$convertibleShares = [decimal]23299161
$remainingPrincipalUsdM = [decimal]250
$cashCoupon = [decimal]0.06

if (([decimal]2 / [decimal]4) -ne [decimal]0.5) { throw 'Decimal arithmetic check failed.' }
$fx = [decimal]1 / $cadPerUsd
$basicShares = $novemberCdis + $novemberCommonExCdis + $decemberCouponShares
"USD/CAD in USD per CAD: $fx"
'| Line | TTM Sep 2026 | FY25 | FY24 | FY23 |'
'|---|---:|---:|---:|---:|'
foreach ($entry in $financials.GetEnumerator()) {
    $filed = [decimal[]]$entry.Value
    $ttm = $filed[0] + $filed[3] - $filed[4]
    $line = @($ttm, $filed[0], $filed[1], $filed[2]) | ForEach-Object {
        ($fx * $_ / [decimal]1000).ToString('N2')
    }
    '| {0} | {1} |' -f $entry.Key, ($line -join ' | ')
}
'Capital and project references in USD millions'
foreach ($entry in $capital.GetEnumerator()) {
    '{0}: {1:N3}' -f $entry.Key, ([decimal]$entry.Value * $fx / [decimal]1000)
}
'Cash and short-term investments: {0:N3}' -f (($capital.Cash + $capital.ShortTermInvestments) * $fx / [decimal]1000)
'Life-of-mine cash operating cost in USD/lb: {0:N2}' -f ([decimal]13.86 * $fx)
'November 30 basic shares: {0:N0}' -f ($novemberCdis + $novemberCommonExCdis)
'December 11 estimated basic shares: {0:N0}' -f $basicShares
'Gross fully diluted common shares: {0:N0}' -f ($basicShares + $options + $convertibleShares)
'Basic plus gross options, with debentures treated as debt: {0:N0}' -f ($basicShares + $options)
'Annual cash interest at remaining face amount, USD millions: {0:N2}' -f ($remainingPrincipalUsdM * $cashCoupon)
'Life-of-mine cost, Cigar Lake actual 2020-21 benchmark in USD/lb: {0:N2}' -f ([decimal]16.21 * $fx)
'Initial capex uplift: {0:P1}' -f ([decimal]$capital.InitialCapex2024 / [decimal]$capital.InitialCapex2021 - [decimal]1)
'Increase in basic shares Dec 2023 to latest estimate: {0:P1}' -f ($basicShares / $sharesFY23 - [decimal]1)
'Historical basic shares FY23/FY24/FY25: {0:N0}, {1:N0}, {2:N0}' -f $sharesFY23,$sharesFY24,$sharesFY25
'EBIT to expensed debenture interest, trailing: {0:N2}' -f ([decimal]-136188 / [decimal]39185)
