$ErrorActionPreference = 'Stop'

# Microsoft FY26 annual report and FY27 Q1 10-Q, in USD millions, except shares.
# Columns are FY26, FY25, FY24, Sep 2026 quarter, Sep 2025 quarter.
$filed = [ordered]@{
    Revenue = @(331839, 281724, 245122, 92279, 77673)
    OperatingIncome = @(155237, 128528, 109433, 45915, 37961)
    NetIncome = @(133749, 101832, 88136, 36629, 27747)
    Depreciation = @(34300, 22000, 15200, 11100, 7100)
    IntangiblesAmortization = @(4700, 6000, 4800, 1000, 1500)
    CashFlowDAAndOther = @(38534, 29433, 20958, 11744, 8147)
    CashCapex = @(115948, 64551, 44477, 39367, 19394)
    FinanceLeaseROUAdditions = @(24608, 20511, 11633, 5192, 9147)
    StockCompensation = @(12405, 11974, 10734, 3134, 2983)
    NetMAAndIntangibleAndOtherAssetPurchases = @(1743, 5978, 69132, 397, 578)
    OtherInvestingUse = @(19861, -2317, 1298, 12949, 6209)
    RAndDExpense = @(35562, 32488, 29510, 9047, 8146)
    OpenAIInvestmentGainPretax = @(6530, -4763, -1482, 272, -4070)
    CFO = @(182935, 136162, 118548, 58000, 45057)
    RepurchaseCash = @(22271, 18420, 17254, 4379, 5650)
    DividendCash = @(26445, 24082, 21771, 6757, 6169)
    InterestExpense = @(3051, 2385, 2935, 870, 698)
    AgentsAndInfraRevenue = @(268127, 218783, 186910, 76795, 61672)
    AgentsAndInfraEBIT = @(136365, 110814, 94462, 40558, 32718)
    DevicesAndConsumerRevenue = @(63712, 62941, 58212, 15484, 16001)
    DevicesAndConsumerEBIT = @(18872, 17714, 14971, 5357, 5243)
}

# Cash-flow effects of the six current operating working-capital rows. No income tax
# or other long-term balance changes. Negative calculated investment is a source.
$wcCashEffects = @(
    @(-12737, -461, -2627, 5268, 9361, 6847),
    @(-10581, 309, -3044, 569, 5438, 5922),
    @(-7191, 1284, -1648, 3545, 5348, 4867),
    @(17104, -436, -1903, 525, -5942, -4528),
    @(16490, -192, -1162, -614, -5418, -5507)
)

$basicSharesOctober22 = 7426194552
$quarterlyDilutionMillions = 20
$quarterlyCommonLiquidity = 64509
$quarterlyRestrictedShortTerm = 4000
$quarterlyBondDebtCarrying = 35481
$quarterlyFinanceLeaseLiability = 70973
$quarterlyOperatingLeaseLiability = 27477
$quarterlyOpenAIRevenue = 10000
$quarterlyOpenAIReceivables = 7200
$quarterlyReceivables = 62084
$fyOpenAIRevenue = 24100
$bondPrincipalByFY = @(4400, 0, 1988, 0, 500, 34381)
$newBondPrincipalByFY = @(0, 0, 3000, 4250, 0, 17750)
$financeLeasePaymentsByFY = @(6006, 8163, 7433, 7323, 7300, 59021)
$operatingLeasePaymentsByFY = @(5088, 5191, 4010, 3472, 3081, 12170)
$newBondProceedsBeforeExpenses = @(999.200, 1997.680, 999, 3243.5325, 3245.5475, 2491.075, 3978.360, 1986.480, 3980.760, 1990.280)
$fixedCoupons = @(97, 162.5, 169, 133.75, 222, 123, 250, 127)

# Closing equity, bond/short-term debt, finance lease liability, cash and short-term
# investments and the disclosed supplier-restricted short-term component, FY23-FY26.
$returns = @(
    @{Year=2023; Equity=206223; Debt=47237; FinanceLease=17067; Liquid=111262; Restricted=0; EBIT=88523; Tax=0.190},
    @{Year=2024; Equity=268477; Debt=51630; FinanceLease=27145; Liquid=75543; Restricted=0; EBIT=109433; Tax=19651/107787},
    @{Year=2025; Equity=343479; Debt=43151; FinanceLease=46172; Liquid=94565; Restricted=0; EBIT=128528; Tax=21795/123627},
    @{Year=2026; Equity=442387; Debt=40294; FinanceLease=66594; Liquid=76843; Restricted=3800; EBIT=155237; Tax=32185/165934}
)

# Historical anchors from Microsoft FY10, FY13, FY16 and FY23 annual reports.
$cycleWindows = @(
    @{Name='FY08-10 group'; Sales=@(60420,58437,62484); EBIT=@(22492,20363,24098)},
    @{Name='FY08-10 Windows'; Sales=@(17211,14974,18491); EBIT=@(12422,9982,12977)},
    @{Name='FY11-18 group'; Sales=@(69943,73723,77849,86833,93580,85320,96571,110360); EBIT=@(27161,21763,26764,27759,18161,20182,29025,35058)},
    @{Name='FY11-13 Windows'; Sales=@(18815,18844,18680); EBIT=@(12040,12005,8943)},
    @{Name='FY14-16 More Personal Computing'; Sales=@(38460,43160,40460); EBIT=@(5605,4667,6142)},
    @{Name='FY22-23 group'; Sales=@(198270,211915); EBIT=@(83383,88523)},
    @{Name='FY22-23 More Personal Computing'; Sales=@(59941,54734); EBIT=@(20490,16450)},
    @{Name='Sep 2025-26 Devices and Consumer'; Sales=@(16001,15484); EBIT=@(5243,5357)}
)
$pcShipmentsPeak2021 = 340
$pcShipmentsTrough2023 = 241.8
$pcLegacyPeak2011 = 365.4
$pcLegacyTrough2018 = 259.4
$hpPeak2022 = @{ Sales = 44011; EBIT = 2761 }
$hpTrough2023 = @{ Sales = 35684; EBIT = 2129 }
$idcPC2026 = 255
$idcPC2027 = 227
$idcPCDecline2026 = 0.139

function Get-Trailing($values) {
    $values[0] + $values[3] - $values[4]
}

$filed['OperatingWCInvestment'] = @($wcCashEffects | ForEach-Object { -($_ | Measure-Object -Sum).Sum })
foreach ($line in $filed.Keys) {
    $values = $filed[$line]
    '{0,-38} {1,9:N3} {2,9:N3} {3,9:N3} {4,9:N3}' -f $line, ((Get-Trailing $values)/1000), ($values[0]/1000), ($values[1]/1000), ($values[2]/1000)
}

$proceeds = ($newBondProceedsBeforeExpenses | Measure-Object -Sum).Sum
$unrestricted = $quarterlyCommonLiquidity - $quarterlyRestrictedShortTerm
$ttmEBIT = Get-Trailing $filed.OperatingIncome
$ttmInterest = Get-Trailing $filed.InterestExpense
$fixedInterest = ($fixedCoupons | Measure-Object -Sum).Sum
"Diluted shares, million: $($basicSharesOctober22 / 1000000 + $quarterlyDilutionMillions)"
"Cash and liquid securities excluding restricted, USDm: $unrestricted. Static before-use and before-issuer-expense pro forma: $($unrestricted + $proceeds)."
"Bond debt and recognized finance leases, USDm: $quarterlyBondDebtCarrying and $quarterlyFinanceLeaseLiability. Operating leases: $quarterlyOperatingLeaseLiability."
"OpenAI percent of FY26 and September 2026 revenue, and September net receivables: $([math]::Round(100*$fyOpenAIRevenue/$filed.Revenue[0],2)), $([math]::Round(100*$quarterlyOpenAIRevenue/$filed.Revenue[3],2)), $([math]::Round(100*$quarterlyOpenAIReceivables/$quarterlyReceivables,2))"
"EBIT/interest: $([math]::Round($ttmEBIT/$ttmInterest,2))x. New annual fixed coupons USDm: $fixedInterest plus floating. Pro forma fixed-only interest coverage: $([math]::Round($ttmEBIT/($ttmInterest+$fixedInterest),2))x before floating coupons."
for ($i = 0; $i -lt $bondPrincipalByFY.Count; $i++) {
    $year = if ($i -eq 5) { 'Later' } else { 2027+$i }
    "FY $year debt principal, operating and finance lease payments in USDm: $($bondPrincipalByFY[$i]+$newBondPrincipalByFY[$i]), $($operatingLeasePaymentsByFY[$i]), $($financeLeasePaymentsByFY[$i])"
}

foreach ($return in $returns) {
    $return.Capital = $return.Equity+$return.Debt+$return.FinanceLease-$return.Liquid+$return.Restricted
}
for ($i = 1; $i -lt $returns.Count; $i++) {
    $current = $returns[$i]
    $averageCapital = ($current.Capital + $returns[$i-1].Capital)/2
    $nopat = $current.EBIT*(1-$current.Tax)
    "FY$($current.Year): closing/average invested capital and NOPAT USDm $($current.Capital), $averageCapital, $([math]::Round($nopat,2)). ROIC $([math]::Round(100*$nopat/$averageCapital,2))%."
}
for ($i = 0; $i -lt 3; $i++) {
    "FY$(2026-$i): cash FCF USDm $($filed.CFO[$i]-$filed.CashCapex[$i]); CFO less cash capex and finance lease ROU additions USDm $($filed.CFO[$i]-$filed.CashCapex[$i]-$filed.FinanceLeaseROUAdditions[$i])."
}
"TTM cash FCF USDm $((Get-Trailing $filed.CFO)-(Get-Trailing $filed.CashCapex)); CFO less cash capex and finance-lease ROU additions USDm $((Get-Trailing $filed.CFO)-(Get-Trailing $filed.CashCapex)-(Get-Trailing $filed.FinanceLeaseROUAdditions))."
foreach ($window in $cycleWindows) {
    $margins = for ($i = 0; $i -lt $window.Sales.Count; $i++) { 100*$window.EBIT[$i]/$window.Sales[$i] }
    $formatted = $margins | ForEach-Object { '{0:N1}%' -f $_ }
    "$($window.Name): $($formatted -join ', '); mean $('{0:N1}' -f ($margins | Measure-Object -Average).Average)%."
}
"PC peak-to-trough shipment declines 2021-23, 2011-18, and IDC 2025-27: $([math]::Round(100*(1-$pcShipmentsTrough2023/$pcShipmentsPeak2021),1))%, $([math]::Round(100*(1-$pcLegacyTrough2018/$pcLegacyPeak2011),1))%, $([math]::Round(100*(1-$idcPC2027/($idcPC2026/(1-$idcPCDecline2026))),1))%."
"HP 2022 and 2023 Personal Systems operating margins: $([math]::Round(100*$hpPeak2022.EBIT/$hpPeak2022.Sales,1))%, $([math]::Round(100*$hpTrough2023.EBIT/$hpTrough2023.Sales,1))%."
