$ErrorActionPreference = 'Stop'

# SAP research-stage calculations. EUR millions unless stated otherwise.
# Sources: SAP 2025 Form 20-F; SAP Q3 2026 statement; SAP H1 2026 report.

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round([double]($Numerator / $Denominator * 100), 2)
}

function Show-Line([string]$Name, [decimal]$FY, [decimal]$CYTD, [decimal]$PYTD) {
    $ttm = $FY + $CYTD - $PYTD
    '{0,-32} FY={1,10:N0}  CYTD={2,10:N0}  PYTD={3,10:N0}  TTM={4,10:N0}' -f $Name,$FY,$CYTD,$PYTD,$ttm
}

'KNOWN DECIMAL TEST'
'10 / 4 = {0}' -f ([decimal]10 / [decimal]4)

''
'TRAILING TWELVE MONTHS (FY 2025 + 9M 2026 - 9M 2025)'
$ttmRevenue = [decimal](36800 + 29703 - 27116)
$ttmNetIncome = [decimal](7161 + 6360 - 5481)
$ttmDA = [decimal](1311 + 954 - 986)
$ttmCapex = [decimal](739 + 521 - 559)
$ttmSBC = [decimal](1695 + 1227 - 1379)
Show-Line 'Revenue' 36800 29703 27116
Show-Line 'Net income attributable to owners' 7161 6360 5481
Show-Line 'Depreciation and amortization' 1311 954 986
Show-Line 'Purchases of intangibles and PP&E' 739 521 559
Show-Line 'Share-based compensation' 1695 1227 1379

# Working-capital cash-flow components: changes in trade receivables, other assets,
# payables/provisions/other liabilities, and contract liabilities. A negative cash
# effect is a positive investment.
$fyWcCash = [decimal](-388 - 1315 - 308 + 1336)
$cytdWcCash = [decimal](-142 - 55 - 564 + 1371)
$pytdWcCash = [decimal](679 - 365 - 1676 + 1492)
$fyWcInvestment = -$fyWcCash
$cytdWcInvestment = -$cytdWcCash
$pytdWcInvestment = -$pytdWcCash
$ttmWcInvestment = $fyWcInvestment + $cytdWcInvestment - $pytdWcInvestment
'{0,-32} FY={1,10:N0}  CYTD={2,10:N0}  PYTD={3,10:N0}  TTM={4,10:N0}' -f 'Working-capital investment',$fyWcInvestment,$cytdWcInvestment,$pytdWcInvestment,$ttmWcInvestment

$fyNetBorrowing = [decimal](2 - 3191)
$cytdNetBorrowing = [decimal](4663 - 2278)
$pytdNetBorrowing = [decimal](2 - 2106)
$ttmNetBorrowing = $fyNetBorrowing + $cytdNetBorrowing - $pytdNetBorrowing
'{0,-32} FY={1,10:N0}  CYTD={2,10:N0}  PYTD={3,10:N0}  TTM={4,10:N0}' -f 'Net borrowing',$fyNetBorrowing,$cytdNetBorrowing,$pytdNetBorrowing,$ttmNetBorrowing

$ttmAcquisitions = [decimal](702 + 1829 - 700)
$ttmLeasePrincipal = [decimal](299 + 182 - 204)
$ttmNetBorrowingIncludingLeases = $ttmNetBorrowing - $ttmLeasePrincipal
$ownerCashBeforeOther = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowingIncludingLeases
$ownerCashAfterOther = $ownerCashBeforeOther - $ttmAcquisitions
''
'OWNER-CASH BRIDGE (TTM)'
'Net income attributable to owners                 {0,10:N0}' -f $ttmNetIncome
'+ D&A                                              {0,10:N0}' -f $ttmDA
'- Capex                                            {0,10:N0}' -f $ttmCapex
'- Working-capital investment                       {0,10:N0}' -f $ttmWcInvestment
'+ Net borrowing before lease-principal payments    {0,10:N0}' -f $ttmNetBorrowing
'- Lease-liability principal (debt repayment)        {0,10:N0}' -f $ttmLeasePrincipal
'= Net borrowing including lease principal           {0,10:N0}' -f $ttmNetBorrowingIncludingLeases
'= Before other identified reinvestment             {0,10:N0}' -f $ownerCashBeforeOther
'- Acquisitions of subsidiaries, net of cash        {0,10:N0}' -f $ttmAcquisitions
'= Owner cash after identified reinvestment          {0,10:N0}' -f $ownerCashAfterOther

''
'FIVE-YEAR RATIOS'
$years = @(
    [pscustomobject]@{Year=2021; Revenue=26953; OperatingProfit=6308; ContinuingProfitAfterTax=6824; DA=1537; Capex=701; WCInvestment=-222; SBC=1335},
    [pscustomobject]@{Year=2022; Revenue=29520; OperatingProfit=5914; ContinuingProfitAfterTax=3068; DA=1569; Capex=877; WCInvestment=220; SBC=1431},
    [pscustomobject]@{Year=2023; Revenue=31207; OperatingProfit=5799; ContinuingProfitAfterTax=3600; DA=1373; Capex=785; WCInvestment=17; SBC=2220},
    [pscustomobject]@{Year=2024; Revenue=34176; OperatingProfit=4665; ContinuingProfitAfterTax=3150; DA=1280; Capex=797; WCInvestment=-593; SBC=2694},
    [pscustomobject]@{Year=2025; Revenue=36800; OperatingProfit=9617; ContinuingProfitAfterTax=7326; DA=1311; Capex=739; WCInvestment=675; SBC=1695}
)
'Year Revenue OpMargin% NetMargin% D&A/Rev% Capex/Rev% WCInv/Rev% SBC/Rev%'
foreach ($y in $years) {
    '{0} {1,7:N0} {2,9:N2} {3,10:N2} {4,9:N2} {5,10:N2} {6,10:N2} {7,8:N2}' -f $y.Year,$y.Revenue,(Pct $y.OperatingProfit $y.Revenue),(Pct $y.ContinuingProfitAfterTax $y.Revenue),(Pct $y.DA $y.Revenue),(Pct $y.Capex $y.Revenue),(Pct $y.WCInvestment $y.Revenue),(Pct $y.SBC $y.Revenue)
}

''
'SEGMENT RECONCILIATION'
$ats25=13345; $core25=432; $ifrs25=9617
$ats24=11253; $core24=283; $ifrs24=4665
'2025 unallocated/reconciliation = {0:N0}' -f ($ifrs25-$ats25-$core25)
'2024 unallocated/reconciliation = {0:N0}' -f ($ifrs24-$ats24-$core24)

''
'UNIT ECONOMICS: 2025 GROSS PROFIT PER EUR1 OF REVENUE'
$cloudGrossProfit=[decimal]15543; $cloudRevenue=[decimal]21023
$softwareSupportGrossProfit=[decimal](11515-1313); $softwareSupportRevenue=[decimal]11515
$servicesGrossProfit=[decimal](4262-3193); $servicesRevenue=[decimal]4262
'Cloud                           {0:N3}' -f ($cloudGrossProfit/$cloudRevenue)
'Software licenses and support  {0:N3}' -f ($softwareSupportGrossProfit/$softwareSupportRevenue)
'Services                        {0:N3}' -f ($servicesGrossProfit/$servicesRevenue)

''
'REPORTED 2025 ROIC (goodwill retained; liquid and equity investments removed)'
$ic2024=[decimal](45806+8937-9609-2161-6545)
$ic2025=[decimal](45073+5792-8220-2032-6716)
$avgIC=($ic2024+$ic2025)/2
$nopat=[decimal]9617*(1-[decimal]0.287)
$roic=$nopat/$avgIC
'2024 operating invested capital = {0:N0}' -f $ic2024
'2025 operating invested capital = {0:N0}' -f $ic2025
'Average operating invested capital = {0:N0}' -f $avgIC
'NOPAT at disclosed 28.7% effective tax rate = {0:N0}' -f $nopat
'ROIC = {0:N2}%' -f ($roic*100)

''
'EXCESS LIQUID ASSETS JUDGMENT'
$sepCash=[decimal]9364
$minimumOperatingCash=[decimal]4000
$juneIdentifiedLiquidInvestments=[decimal]896
$excessCash=$sepCash-$minimumOperatingCash
$minimumExcessLiquid=$excessCash+$juneIdentifiedLiquidInvestments
'September 2026 cash = {0:N0}' -f $sepCash
'Minimum operating cash judgment = {0:N0}' -f $minimumOperatingCash
'Excess cash = {0:N0}' -f $excessCash
'June 2026 current time deposits/debt securities = {0:N0}' -f $juneIdentifiedLiquidInvestments
'Minimum established excess liquid assets = {0:N0}' -f $minimumExcessLiquid

''
'VALUATION-DATE DILUTED SHARE COUNT (millions)'
$decIssued=[decimal]1228.504232
$decTreasury=[decimal]60.945184
$decOutstanding=$decIssued-$decTreasury
$programTranche1=[decimal]16.280097
$programTranche2ThroughNov6=[decimal]9.602368
$h1TreasurySharesReissued=[decimal]3.0
$estimatedBasic=$decOutstanding-$programTranche1-$programTranche2ThroughNov6+$h1TreasurySharesReissued
$q3Dilution=[decimal](1157-1150)
$estimatedDiluted=$estimatedBasic+$q3Dilution
'12/31/2025 ordinary shares outstanding = {0:N3}' -f $decOutstanding
'Less 2026 repurchases disclosed through 11/6 = {0:N3}' -f ($programTranche1+$programTranche2ThroughNov6)
'Plus H1 treasury shares reissued for employee awards = {0:N3}' -f $h1TreasurySharesReissued
'Estimated basic shares at 11/6 = {0:N3}' -f $estimatedBasic
'Plus Q3 diluted-minus-basic increment = {0:N3}' -f $q3Dilution
'Best-supported diluted count = {0:N3}' -f $estimatedDiluted

''
'ONE-OFF TTM ITEMS'
'Acquisition-related operating charges = {0:N0}' -f ([decimal](411+281-313))
'Restructuring expense = {0:N0}' -f ([decimal](3+16-0))
'Teradata litigation expense = {0:N0}' -f ([decimal](387+29-0))
'Net gains on equity securities = {0:N0}' -f ([decimal](764+680-555))

''
'COMPETITOR ECONOMICS (latest annual filings; reporting currencies)'
$competitors = @(
    [pscustomobject]@{Name='Oracle FY2026'; Revenue=67357; OperatingIncome=20606},
    [pscustomobject]@{Name='Microsoft FY2026'; Revenue=331839; OperatingIncome=155237},
    [pscustomobject]@{Name='Salesforce FY2026'; Revenue=41525; OperatingIncome=8331},
    [pscustomobject]@{Name='Workday FY2026'; Revenue=9552; OperatingIncome=721},
    [pscustomobject]@{Name='ServiceNow FY2025'; Revenue=13278; OperatingIncome=1824}
)
foreach ($c in $competitors) {
    '{0,-20} revenue={1,10:N0} operating income={2,10:N0} margin={3,6:N2}%' -f $c.Name,$c.Revenue,$c.OperatingIncome,(Pct $c.OperatingIncome $c.Revenue)
}
