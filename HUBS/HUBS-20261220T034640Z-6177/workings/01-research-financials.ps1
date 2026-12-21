$ErrorActionPreference = 'Stop'

# USD thousands from Form 10-K FY2025, pp. 67 and 70, and Form 10-Q Q3 2026, pp. 7 and 11.
# Column order is FY2025, FY2024, FY2023, nine months 2026, nine months 2025.
# Cost and investment inputs are positive outlays. Cash-flow adjustments keep their filed signs.
$figures = [ordered]@{
    'Revenue'                                  = @(3131266,2627543,2170230,2740301,2284520)
    'Subscription revenue'                     = @(3063917,2569546,2123479,2686531,2234937)
    'Services and other revenue'               = @(67349,57997,46751,53770,49583)
    'Subscription cost of revenue'             = @(445336,336878,283675,424661,323925)
    'Services and other cost of revenue'       = @(63151,56387,54687,46592,46861)
    'Research and development expense'         = @(905943,778714,617745,683296,685151)
    'Sales and marketing expense'               = @(1379376,1218844,1068560,1185746,1021844)
    'General and administrative expense'       = @(326045,300332,249649,253686,244380)
    'Operating income'                         = @(7379,-67602,-200929,143155,-40863)
    'Net income'                               = @(45911,4628,-164510,158863,-8515)
    'Interest expense'                         = @(876,3721,3801,1064,876)
    'Cash flow from operations'                = @(760717,598599,350971,659607,513287)
    'D&A, cash-flow statement'                 = @(136295,96828,72673,130813,97726)
    'PP&E capex'                               = @(53165,37939,33718,51095,39715)
    'SBC expensed'                             = @(528153,504770,432271,371347,395754)
    'SBC capitalized into software'            = @(57500,40100,28200,42500,44200)
    'Cash capitalized software development'    = @(130624,89636,66372,112994,100355)
    'Business acquisitions, net cash'         = @(87608,40438,142129,36185,71471)
    'Intangibles bought separately'            = @(274,1231,164,21761,279)
    'Strategic investments purchased'          = @(32683,15538,14413,17582,27747)
    'Operating restructuring expense'         = @(4036,3990,96843,3165,3222)
    'Nonoperating strategic investment gains'  = @(5500,21245,0,11173,1986)
    'Nonoperating strategic investment losses' = @(5923,5306,1704,3408,3675)
}
$workingCapitalCashFlows = [ordered]@{
    Receivables       = @(-64003,-48428,-57618,46990,35810)
    PrepaidAndOther   = @(-34060,-4415,-47048,-61557,-37209)
    DeferredCommission = @(-117032,-96687,-81178,-49283,-73153)
    AccountsPayable   = @(18999,-4577,-14031,18031,20131)
    AccruedAndOther   = @(117971,89129,79947,40303,61617)
    DeferredRevenue   = @(183875,131038,109926,36170,61367)
}

# Valuation bridge and capital allocation. Cash, securities and liabilities are USD thousands.
$basicShares = 48836461
$quarterAverageBasic = 49472000
$quarterAverageDiluted = 49535000
$quarterExcludedRestrictedAndPerformanceUnits = 2525000
$quarterExcludedOptions = 93000
$quarterExcludedEmployeePurchaseShares = 114000
$knownNewCfoAwardShares = 0 # Replace once the actual grant share count is verified.
$cash = 1121342
$shortInvestments = 175414
$longInvestments = 13747
$officeLetters = 2703
$creditCommitment = 500000
$postQuarterRepurchases = 55800
$nearLeasePayments = @(14075,53281)
$nearSupplierPayments = @(29881,257782)
$newRestructuringRange = @(65000,75000)
$begin2026Shares = 52555000
$quarterEndShares = 48838000
$periodRepurchases = 4597000
$grossPeriodRepurchaseCost = 980100
$fy2023BeginningCapitalInputs = @(994678,454227,331022,1081662,112791)
$fy2023EndingCapitalInputs = @(1334348,456206,387987,1000245,325703)
$fy2024EndingCapitalInputs = @(1908286,458184,512667,1556828,154212)
$fy2025EndingCapitalInputs = @(2066244,0,882242,821552,136662)
$sep2025EndingCapitalInputs = @(1855842,0,614352,871547,172214)
$sep2026EndingCapitalInputs = @(1627587,0,1121342,175414,13747)
$normalizedPositiveTaxRate = 0.25
$fy2019RevenueAndEbit = @(674855,-46991)
$fy2020RevenueAndEbit = @(883026,-50828)
$fy2021RevenueAndEbit = @(1300658,-54799)
$fy2022RevenueAndEbit = @(1730969,-102862)
$fy2023OldReportedNetIncome = -176295
$fy2023Revision = 11785
$mailchimpBaseSalePrice = 3680000
$mailchimpFiscal2026Revenue = 1270000

function Get-Periods($row) {
    @(($row[0] + $row[3] - $row[4]), $row[0], $row[1], $row[2])
}

function Format-Millions($amount) {
    '{0:N3}' -f ($amount / 1000)
}

$workingCapital = for ($column = 0; $column -lt 5; $column++) {
    $cashSource = 0
    foreach ($series in $workingCapitalCashFlows.Values) {
        $cashSource += $series[$column]
    }
    -$cashSource
}
$figures['Working-capital investment, excluding leases'] = $workingCapital
$cashAfterEquityComp = for ($column = 0; $column -lt 5; $column++) {
    $figures['Cash flow from operations'][$column] - $figures['PP&E capex'][$column] - $figures['Cash capitalized software development'][$column] - $figures['SBC expensed'][$column]
}
$figures['Operating cash less PP&E, cash software and expensed SBC'] = $cashAfterEquityComp
$lines = @(
    '| Line, USD millions | TTM Sep. 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
)
foreach ($entry in $figures.GetEnumerator()) {
    $values = (Get-Periods $entry.Value) | ForEach-Object { Format-Millions $_ }
    $lines += '| ' + $entry.Key + ' | ' + ($values -join ' | ') + ' |'
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
$lines

function Get-InvestedCapital($inputs) {
    $inputs[0] + $inputs[1] - $inputs[2] - $inputs[3] - $inputs[4]
}

$ttmEbit, $fy2025Ebit, $fy2024Ebit, $fy2023Ebit = Get-Periods $figures['Operating income']
$ttmRevenue, $fy2025Revenue, $fy2024Revenue, $fy2023Revenue = Get-Periods $figures['Revenue']
$ttmInterest = (Get-Periods $figures['Interest expense'])[0]
$cashAndSecurities = $cash + $shortInvestments + $longInvestments
$cashAndSecuritiesAfterRepurchases = $cashAndSecurities - $postQuarterRepurchases
$leaseAndSupplierThrough2027 = ($nearLeasePayments + $nearSupplierPayments | Measure-Object -Sum).Sum
$netIssuance = $quarterEndShares - $begin2026Shares + $periodRepurchases
$epsMethodShares = $basicShares + $quarterAverageDiluted - $quarterAverageBasic
$economicShares = $epsMethodShares + $quarterExcludedRestrictedAndPerformanceUnits + $knownNewCfoAwardShares
$grossShareSensitivity = $economicShares + $quarterExcludedOptions + $quarterExcludedEmployeePurchaseShares
$capital2022 = Get-InvestedCapital $fy2023BeginningCapitalInputs
$capital2023 = Get-InvestedCapital $fy2023EndingCapitalInputs
$capital2024 = Get-InvestedCapital $fy2024EndingCapitalInputs
$capital2025 = Get-InvestedCapital $fy2025EndingCapitalInputs
$capitalSep2025 = Get-InvestedCapital $sep2025EndingCapitalInputs
$capitalSep2026 = Get-InvestedCapital $sep2026EndingCapitalInputs
$fy2023AverageCapital = ($capital2022 + $capital2023) / 2

[pscustomobject]@{
    LiquidAssetsMillions = $cashAndSecurities / 1000
    LiquidAssetsLessKnownRepurchaseMillions = $cashAndSecuritiesAfterRepurchases / 1000
    RevolverIfOfficeLettersDrawOnCommitmentMillions = ($creditCommitment - $officeLetters) / 1000
    Through2027LeaseAndVendorMillions = $leaseAndSupplierThrough2027 / 1000
    Through2027IncludingHighRestructuringMillions = ($leaseAndSupplierThrough2027 + $newRestructuringRange[1]) / 1000
    TtmGaapInterestCoverage = $ttmEbit / $ttmInterest
    TtmGaapMargin = $ttmEbit / $ttmRevenue
    Fy2025GaapMargin = $fy2025Ebit / $fy2025Revenue
    Fy2024GaapMargin = $fy2024Ebit / $fy2024Revenue
    Fy2023GaapMargin = $fy2023Ebit / $fy2023Revenue
    Fy2019GaapMargin = $fy2019RevenueAndEbit[1] / $fy2019RevenueAndEbit[0]
    Fy2020GaapMargin = $fy2020RevenueAndEbit[1] / $fy2020RevenueAndEbit[0]
    Fy2021GaapMargin = $fy2021RevenueAndEbit[1] / $fy2021RevenueAndEbit[0]
    Fy2022GaapMargin = $fy2022RevenueAndEbit[1] / $fy2022RevenueAndEbit[0]
    Fy2023BeforeRestructuringMargin = ($fy2023Ebit + $figures['Operating restructuring expense'][2]) / $fy2023Revenue
    Fy2023RevisedNetIncomeMillions = ($fy2023OldReportedNetIncome + $fy2023Revision) / 1000
    Fiscal2025RepurchaseCoverageByCashAfterSbc = $cashAfterEquityComp[0] / 500019
    TtmRepurchaseCashMillions = (500019 + 973690 - 485273) / 1000
    PeriodRepurchaseAverage = $grossPeriodRepurchaseCost / $periodRepurchases
    NetNewSharesBeforeRepurchase = $netIssuance
    NetSharesChangeThroughSeptember = $quarterEndShares / $begin2026Shares - 1
    BasicShares = $basicShares
    EpsMethodShares = $epsMethodShares
    EconomicDilutedShares = $economicShares
    GrossEquityAwardShareSensitivity = $grossShareSensitivity
    Fy2022EndingBookOperatingCapitalMillions = $capital2022 / 1000
    Fy2023EndingBookOperatingCapitalMillions = $capital2023 / 1000
    Fy2024EndingBookOperatingCapitalMillions = $capital2024 / 1000
    Fy2025EndingBookOperatingCapitalMillions = $capital2025 / 1000
    Sep2025EndingBookOperatingCapitalMillions = $capitalSep2025 / 1000
    Sep2026EndingBookOperatingCapitalMillions = $capitalSep2026 / 1000
    Fy2023AverageBookOperatingCapitalMillions = $fy2023AverageCapital / 1000
    Fy2023BookOperatingReturn = 'Not meaningful: operating capital crossed zero'
    Fy2024BookOperatingReturn = $fy2024Ebit / (($capital2023 + $capital2024) / 2)
    Fy2025BookOperatingReturn = $fy2025Ebit * (1 - $normalizedPositiveTaxRate) / (($capital2024 + $capital2025) / 2)
    TtmBookOperatingReturn = $ttmEbit * (1 - $normalizedPositiveTaxRate) / (($capitalSep2025 + $capitalSep2026) / 2)
    MailchimpAnnouncedBasePriceToFiscal2026Revenue = $mailchimpBaseSalePrice / $mailchimpFiscal2026Revenue
} | Format-List
