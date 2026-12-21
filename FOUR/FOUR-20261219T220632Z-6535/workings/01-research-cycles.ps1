$ErrorActionPreference = 'Stop'

# Global Blue March 2021 Form 20-F, Item 5. Amounts in EUR millions,
# except billed Sales in Store in EUR billions. FY2025 from its March 2025 20-F.
[decimal]$usdPerEur = 1.0704
$globalBlue = @(
    @{ Year=2019; Revenue=413.0; Tfs=349.3; SalesInStore=18.2; Ebit=58.5; NetIncome=6.9; Da=105.1; Capex=33.4 }
    @{ Year=2020; Revenue=420.4; Tfs=359.6; SalesInStore=18.5; Ebit=41.2; NetIncome=1.7; Da=113.6; Capex=37.7 }
    @{ Year=2021; Revenue=44.7; Tfs=30.8; SalesInStore=1.3; Ebit=-430.5; NetIncome=-423.5; Da=116.3; Capex=21.2 }
    @{ Year=2025; Revenue=507.9; Tfs=384.5; SalesInStore=24.1; Ebit=134.7; NetIncome=93.6; Capex=50.9 }
)
[decimal]$fy21NoncashAndCashExceptional = 274.3
[decimal]$fy20NoncashAndCashExceptional = 16.0
[decimal]$receipts2009 = 908
[decimal]$lostReceipts2009 = 80
[decimal]$fis2020Constant = 3758
[decimal]$fis2019Comparable = 4113
[decimal]$gbUk2009Revenue = 26.823109
[decimal]$gbUk2010Revenue = 33.302604
[decimal]$gbUk2009Ebit = 3.480859
[decimal]$gbUk2010Ebit = 5.237541

foreach ($year in $globalBlue) {
    '{0} revenue {1:N1}; TFS {2:N1}; Sales in Store {3:N2}bn; EBIT margin {4:P1}; net income {5:N1}; capex {6:N1}; TFS revenue / Sales in Store {7:P2}' -f (
        $year.Year, ([decimal]$year.Revenue * $usdPerEur), ([decimal]$year.Tfs * $usdPerEur),
        ([decimal]$year.SalesInStore * $usdPerEur), ([decimal]$year.Ebit / [decimal]$year.Revenue),
        ([decimal]$year.NetIncome * $usdPerEur), ([decimal]$year.Capex * $usdPerEur),
        ([decimal]$year.Tfs / (1000 * [decimal]$year.SalesInStore)))
    if ($year.ContainsKey('Da')) { 'D&A {0:N1}' -f ([decimal]$year.Da * $usdPerEur) }
}
'Global Blue FY2020 and FY2021 EBIT margin before exceptional costs {0:P1} / {1:P1}' -f (
    ([decimal]$globalBlue[1].Ebit + $fy20NoncashAndCashExceptional) / [decimal]$globalBlue[1].Revenue),
    (([decimal]$globalBlue[2].Ebit + $fy21NoncashAndCashExceptional) / [decimal]$globalBlue[2].Revenue)
'2009 travel nominal receipts change: {0:P1}' -f ($receipts2009 / ($receipts2009 + $lostReceipts2009) - 1)
'FIS merchant comparable constant currency change: {0:P1}' -f ($fis2020Constant / $fis2019Comparable - 1)
'UK affiliate FY2009 and FY2010 EBIT margins: {0:P1} / {1:P1}' -f ($gbUk2009Ebit / $gbUk2009Revenue), ($gbUk2010Ebit / $gbUk2010Revenue)
