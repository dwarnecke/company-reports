# TELUS Corporation (TU) research-stage calculations
# All financial inputs are CAD millions except percentages, per-share data and connection counts.
# Sources are identified in the research document; this script reproduces derived amounts only.

$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return [math]::Round(($numerator / $denominator) * (D '100'), 2) }
function F([decimal]$value) { return $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function Assert-Eq([string]$name, [decimal]$actual, [decimal]$expected) {
    if ($actual -ne $expected) { throw "$name failed: actual=$actual expected=$expected" }
}

# Required arithmetic sanity check.
$known = (D '2') + (D '3')
Assert-Eq 'Known 2 + 3 test' $known (D '5')
Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"

# Latest fiscal year plus current YTD less prior-year YTD.
$baseline = [ordered]@{
    Revenue = @{ FY25 = D '20346'; YTD26 = D '14929'; YTD25 = D '15116' }
    NetIncomeCommon = @{ FY25 = D '1113'; YTD26 = D '-2371'; YTD25 = D '821' }
    DepreciationAmortization = @{ FY25 = D '4059'; YTD26 = D '3010'; YTD25 = D '3007' }
    CapitalExpenditures = @{ FY25 = D '2566'; YTD26 = D '2030'; YTD25 = D '1917' }
    OperatingIncome = @{ FY25 = D '2363'; YTD26 = D '-1286'; YTD25 = D '1669' }
    StockCompensationExpense = @{ FY25 = D '176'; YTD26 = D '138'; YTD25 = D '144' }
}

# Net non-cash operating working-capital contribution reported in the cash-flow statements.
# Policy bridge uses investment, the negative of contribution.
$wcContribution = @{ FY25 = D '-105'; YTD26 = D '507'; YTD25 = D '68' }

# Debt proceeds less repayments. Short-term borrowings are already reported net.
$netBorrowing = [ordered]@{
    FY25 = (D '13') + (D '12773') - (D '11631')
    YTD26 = (D '665') + (D '3848') - (D '5893')
    YTD25 = (D '12') + (D '9513') - (D '9948')
}

# Other identified reinvestment, net of related receipts/dispositions.
$otherReinvestment = [ordered]@{
    Spectrum = @{ FY25 = D '0'; YTD26 = D '373'; YTD25 = D '0' }
    Acquisitions = @{ FY25 = D '531'; YTD26 = D '0'; YTD25 = D '464' }
    NetJVAssociates = @{ FY25 = (D '3') - (D '1'); YTD26 = (D '1') - (D '6'); YTD25 = (D '1') - (D '1') }
    PortfolioAndOther = @{ FY25 = D '106'; YTD26 = D '198'; YTD25 = D '81' }
    DispositionProceeds = @{ FY25 = D '114'; YTD26 = D '35'; YTD25 = D '76' }
}

Write-Output ''
Write-Output 'TTM baseline (CAD millions)'
$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    $ttm[$line] = $v.FY25 + $v.YTD26 - $v.YTD25
    Write-Output ("{0,-31} FY25={1,10}  YTD26={2,10}  YTD25={3,10}  TTM={4,10}" -f $line,(F $v.FY25),(F $v.YTD26),(F $v.YTD25),(F $ttm[$line]))
}

$ttmWCContribution = $wcContribution.FY25 + $wcContribution.YTD26 - $wcContribution.YTD25
$ttmWCInvestment = -$ttmWCContribution
$ttmNetBorrowing = $netBorrowing.FY25 + $netBorrowing.YTD26 - $netBorrowing.YTD25
$ttmOther = [ordered]@{}
foreach ($line in $otherReinvestment.Keys) {
    $v = $otherReinvestment[$line]
    $ttmOther[$line] = $v.FY25 + $v.YTD26 - $v.YTD25
}
$ttmOtherNet = $ttmOther.Spectrum + $ttmOther.Acquisitions + $ttmOther.NetJVAssociates + $ttmOther.PortfolioAndOther - $ttmOther.DispositionProceeds

Write-Output ("Working-capital contribution       FY25={0,10}  YTD26={1,10}  YTD25={2,10}  TTM={3,10}" -f (F $wcContribution.FY25),(F $wcContribution.YTD26),(F $wcContribution.YTD25),(F $ttmWCContribution))
Write-Output ("Working-capital investment         TTM={0,10}" -f (F $ttmWCInvestment))
Write-Output ("Net borrowing                      FY25={0,10}  YTD26={1,10}  YTD25={2,10}  TTM={3,10}" -f (F $netBorrowing.FY25),(F $netBorrowing.YTD26),(F $netBorrowing.YTD25),(F $ttmNetBorrowing))
foreach ($line in $ttmOther.Keys) { Write-Output ("Other reinvestment: {0,-18} TTM={1,10}" -f $line,(F $ttmOther[$line])) }
Write-Output ("Other identified reinvestment, net TTM={0,10}" -f (F $ttmOtherNet))

# Owner cash flow policy bridge. SBC is not added back; it is already in net income.
$reportedOwnerCashFlow = $ttm.NetIncomeCommon + $ttm.DepreciationAmortization - $ttm.CapitalExpenditures - $ttmWCInvestment - $ttmOtherNet + $ttmNetBorrowing
$managementAdjustedNI = (D '1411') + (D '861') - (D '1100')
$adjustedNIProxyOCF = $managementAdjustedNI + $ttm.DepreciationAmortization - $ttm.CapitalExpenditures - $ttmWCInvestment - $ttmOtherNet + $ttmNetBorrowing
Write-Output ''
Write-Output 'Owner cash flow bridge (CAD millions)'
Write-Output ("Reported common net income                         {0,10}" -f (F $ttm.NetIncomeCommon))
Write-Output ("+ D&A                                              {0,10}" -f (F $ttm.DepreciationAmortization))
Write-Output ("- capex                                            {0,10}" -f (F $ttm.CapitalExpenditures))
Write-Output ("- working-capital investment                       {0,10}" -f (F $ttmWCInvestment))
Write-Output ("- other identified reinvestment, net               {0,10}" -f (F $ttmOtherNet))
Write-Output ("+ net borrowing                                    {0,10}" -f (F $ttmNetBorrowing))
Write-Output ("= reported mechanical owner cash flow              {0,10}" -f (F $reportedOwnerCashFlow))
Write-Output ("Management-adjusted NI TTM (1411 + 861 - 1100)      {0,10}" -f (F $managementAdjustedNI))
Write-Output ("Owner cash flow using that NI proxy                 {0,10}" -f (F $adjustedNIProxyOCF))
Write-Output 'The adjusted-NI proxy is not a normalized forecast: restructuring recurs and management exclusions require independent review.'

# TTM management-adjustment bridge: FY2025 + YTD2026 - YTD2025.
$ttmAdjustments = [ordered]@{
    Restructuring = (D '376') + (D '714') - (D '290')
    RestructuringTax = (D '-91') + (D '-158') - (D '-74')
    RealEstateImpairment = (D '21') + (D '5') - (D '0')
    RealEstateImpairmentTax = (D '-5') + (D '-1') - (D '0')
    DebtPrepayment = (D '27') + (D '51') - (D '27')
    DebtPrepaymentTax = (D '-7') + (D '-14') - (D '-7')
    Impairment = (D '285') + (D '2935') - (D '285')
    ImpairmentTax = (D '-13') + (D '-234') - (D '-13')
    DebtPurchaseGain = (D '-303') + (D '0') - (D '-222')
    DebtPurchaseGainTax = (D '36') + (D '0') - (D '25')
    IncomeTaxAdjustments = (D '-28') + (D '-66') - (D '-32')
}
$ttmAdjustmentTotal = ($ttmAdjustments.Values | Measure-Object -Sum).Sum
Write-Output ''
Write-Output 'TTM management-adjustment bridge (CAD millions; positive adds to common NI)'
foreach ($line in $ttmAdjustments.Keys) { Write-Output ("{0,-28} {1,10:N0}" -f $line,$ttmAdjustments[$line]) }
Write-Output ("{0,-28} {1,10:N0}" -f 'Total adjustments',$ttmAdjustmentTotal)
Write-Output ("{0,-28} {1,10:N0}" -f 'Adjusted NI',$managementAdjustedNI)

# Five filed fiscal years. Revenue is revenue from contracts with customers.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=D '16838'; CommonNI=D '1655'; OperatingIncome=D '3074'; DA=D '3216'; Capex=D '3498'; WCInvestment=D '82'; SBC=D '244' }
    [pscustomobject]@{ Year=2022; Revenue=D '18292'; CommonNI=D '1615'; OperatingIncome=D '2954'; DA=D '3452'; Capex=D '3472'; WCInvestment=D '193'; SBC=D '201' }
    [pscustomobject]@{ Year=2023; Revenue=D '20005'; CommonNI=D '841'; OperatingIncome=D '2362'; DA=D '4069'; Capex=D '2822'; WCInvestment=D '326'; SBC=D '171' }
    [pscustomobject]@{ Year=2024; Revenue=D '20139'; CommonNI=D '993'; OperatingIncome=D '2804'; DA=D '4036'; Capex=D '2635'; WCInvestment=D '-21'; SBC=D '199' }
    [pscustomobject]@{ Year=2025; Revenue=D '20346'; CommonNI=D '1113'; OperatingIncome=D '2363'; DA=D '4059'; Capex=D '2566'; WCInvestment=D '105'; SBC=D '176' }
)
Write-Output ''
Write-Output 'Five-year ratios (% of revenue from customer contracts)'
Write-Output 'Year   OpMargin  CommonNIMargin  D&A/Rev  Capex/Rev  WCInv/Rev  SBC/Rev'
foreach ($h in $history) {
    Write-Output ("{0}   {1,8:N2}  {2,14:N2}  {3,7:N2}  {4,9:N2}  {5,9:N2}  {6,7:N2}" -f $h.Year,(Pct $h.OperatingIncome $h.Revenue),(Pct $h.CommonNI $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue))
}

# Segment economics (reported by management, 2025).
$segments2025 = @(
    [pscustomobject]@{ Segment='TTech'; RevenueOther=D '15614'; AdjustedEBITDA=D '6575'; Capex=D '2225' }
    [pscustomobject]@{ Segment='TELUS Health'; RevenueOther=D '2060'; AdjustedEBITDA=D '354'; Capex=D '243' }
    [pscustomobject]@{ Segment='TELUS Digital'; RevenueOther=D '3882'; AdjustedEBITDA=D '504'; Capex=D '171' }
)
Write-Output ''
Write-Output '2025 segment adjusted economics (CAD millions)'
Write-Output 'Segment                 Revenue+other  Adj EBITDA  Margin%  Capex  EBITDA-capex'
foreach ($s in $segments2025) {
    Write-Output ("{0,-23} {1,13:N0}  {2,10:N0}  {3,7:N2}  {4,5:N0}  {5,12:N0}" -f $s.Segment,$s.RevenueOther,$s.AdjustedEBITDA,(Pct $s.AdjustedEBITDA $s.RevenueOther),$s.Capex,($s.AdjustedEBITDA-$s.Capex))
}

# Direct contribution excludes indirect/shared costs, D&A and financing; it is not segment profit.
$mobileRevenue = D '9131'
$mobileDirectContribution = D '6074'
$fixedRevenue = D '6313'
$fixedDirectContribution = D '4386'
Write-Output ''
Write-Output '2025 TTech direct-contribution economics (CAD millions)'
Write-Output ("Mobile revenue={0:N0}; direct contribution={1:N0}; direct contribution margin={2:N2}%" -f $mobileRevenue,$mobileDirectContribution,(Pct $mobileDirectContribution $mobileRevenue))
Write-Output ("Fixed revenue={0:N0}; direct contribution={1:N0}; direct contribution margin={2:N2}%" -f $fixedRevenue,$fixedDirectContribution,(Pct $fixedDirectContribution $fixedRevenue))

# Mobile unit indicators.
$mobileARPUQ3 = D '57.22'
$mobileAnnualizedRevenuePerPhone = $mobileARPUQ3 * (D '12')
$mobileChurnMonthly = D '1.01'
$annualRetentionApprox = D '1'
1..12 | ForEach-Object { $annualRetentionApprox = $annualRetentionApprox * ((D '1') - ($mobileChurnMonthly / (D '100'))) }
Write-Output ''
Write-Output 'Mobile unit indicators'
Write-Output ("Q3 2026 monthly phone ARPU                         {0:N2}" -f $mobileARPUQ3)
Write-Output ("Annualized revenue per phone (ARPU x 12)            {0:N2}" -f $mobileAnnualizedRevenuePerPhone)
Write-Output ("Q3 2026 monthly churn                               {0:N2}%" -f $mobileChurnMonthly)
Write-Output ("Approx. 12-month retention if churn stayed constant {0:N2}%" -f ($annualRetentionApprox * (D '100')))

# Capital allocation during the five latest filed years.
$capitalAllocation = [ordered]@{
    AccountingCapex = @((D '3498'),(D '3472'),(D '2822'),(D '2635'),(D '2566'))
    SpectrumCash = @((D '2219'),(D '0'),(D '29'),(D '637'),(D '0'))
    AcquisitionCash = @((D '468'),(D '1547'),(D '1289'),(D '359'),(D '531'))
    CommonDividendsCash = @((D '1045'),(D '1188'),(D '1315'),(D '1562'),(D '1628'))
    BuybacksCash = @((D '0'),(D '0'),(D '0'),(D '0'),(D '40'))
}
Write-Output ''
Write-Output '2021-2025 capital allocation by year (CAD millions)'
Write-Output 'Line                       2021    2022    2023    2024    2025   Total'
foreach ($line in $capitalAllocation.Keys) {
    $sum = ($capitalAllocation[$line] | Measure-Object -Sum).Sum
    $v = $capitalAllocation[$line]
    Write-Output ("{0,-25} {1,7:N0} {2,7:N0} {3,7:N0} {4,7:N0} {5,7:N0} {6,7:N0}" -f $line,$v[0],$v[1],$v[2],$v[3],$v[4],$sum)
}
$shareGrowth = ((D '1549') / (D '1370')) - (D '1')
Write-Output ("Year-end shares: 1,370m -> 1,549m; increase {0:N2}%" -f ($shareGrowth*(D '100')))

# Balance sheet and shares at the latest dates.
$cash = D '1308'
$operatingCashFloor = D '850' # Judgment based on 2021-2024 year-end cash range and operating scale.
$candidateExcessCash = $cash - $operatingCashFloor
$shortTermBorrowings = D '1576'
$longTermDebt = D '29784'
$grossDebt = $shortTermBorrowings + $longTermDebt
$economicDebtAfterCandidateExcess = $grossDebt - $candidateExcessCash
$spotDilutedShares = (D '1592') + (D '3') + (D '23')
Write-Output ''
Write-Output 'Balance sheet and share-count screening'
Write-Output ("Cash and temporary investments                    {0,12:N0}" -f $cash)
Write-Output ("Operating cash floor (judgment)                   {0,12:N0}" -f $operatingCashFloor)
Write-Output ("Candidate excess cash                             {0,12:N0}" -f $candidateExcessCash)
Write-Output ("Short-term borrowings                             {0,12:N0}" -f $shortTermBorrowings)
Write-Output ("Long-term debt incl. current and leases           {0,12:N0}" -f $longTermDebt)
Write-Output ("Gross debt                                        {0,12:N0}" -f $grossDebt)
Write-Output ("Gross debt less candidate excess cash             {0,12:N0}" -f $economicDebtAfterCandidateExcess)
Write-Output ("Spot diluted shares = 1,592 + 3 + 23              {0,12:N0}" -f $spotDilutedShares)

# Primary consistency checks.
Assert-Eq 'TTM revenue' $ttm.Revenue (D '20159')
Assert-Eq 'TTM common net income' $ttm.NetIncomeCommon (D '-2079')
Assert-Eq 'TTM D&A' $ttm.DepreciationAmortization (D '4062')
Assert-Eq 'TTM capex' $ttm.CapitalExpenditures (D '2679')
Assert-Eq 'TTM WC investment' $ttmWCInvestment (D '-334')
Assert-Eq 'TTM net borrowing' $ttmNetBorrowing (D '198')
Assert-Eq 'TTM management adjusted NI' $managementAdjustedNI (D '1172')
Assert-Eq 'TTM management adjustments' $ttmAdjustmentTotal (D '3251')
Assert-Eq 'Spot diluted shares' $spotDilutedShares (D '1618')
Write-Output ''
Write-Output 'All primary consistency checks PASS.'
