$ErrorActionPreference = 'Stop'

# JFrog Ltd. baseline calculations. Amounts are USD millions unless noted.
# Sources: 2025 Form 10-K, pp. 71 and 74; 2023 Form 10-K, pp. 73 and 76;
# 2026 Q3 Form 10-Q, pp. 4 and 8. Inputs preserve filing signs.

# Known arithmetic test required by the analytical policy.
$test = [decimal]1.20 + [decimal]2.30
if ($test -ne [decimal]3.50) { throw 'Decimal arithmetic test failed.' }
Write-Output ('Arithmetic test: 1.20 + 2.30 = {0:N2}' -f $test)

$annual = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]206.683; GrossProfit=[decimal]164.860; OperatingIncome=[decimal]-68.369; NetIncome=[decimal]-64.203; DA=[decimal]8.746; Capex=[decimal]4.228; SBC=[decimal]56.949; AR=[decimal]-12.810; Prepaids=[decimal]-17.715; ContractCosts=[decimal]-6.195; AP=[decimal]0.504; Accrued=[decimal]13.089; LeaseLiab=[decimal]-5.051; DeferredRevenue=[decimal]42.958; AcquisitionCosts=[decimal]6.974},
    [pscustomobject]@{Year=2022; Revenue=[decimal]280.040; GrossProfit=[decimal]217.753; OperatingIncome=[decimal]-89.840; NetIncome=[decimal]-90.184; DA=[decimal]14.655; Capex=[decimal]4.328; SBC=[decimal]68.661; AR=[decimal]-11.186; Prepaids=[decimal]9.286; ContractCosts=[decimal]-7.212; AP=[decimal]4.102; Accrued=[decimal]2.242; LeaseLiab=[decimal]-9.058; DeferredRevenue=[decimal]28.609; AcquisitionCosts=[decimal]10.712},
    [pscustomobject]@{Year=2023; Revenue=[decimal]349.886; GrossProfit=[decimal]272.843; OperatingIncome=[decimal]-75.548; NetIncome=[decimal]-61.256; DA=[decimal]15.303; Capex=[decimal]1.982; SBC=[decimal]95.171; AR=[decimal]-14.109; Prepaids=[decimal]2.162; ContractCosts=[decimal]-7.807; AP=[decimal]1.705; Accrued=[decimal]10.681; LeaseLiab=[decimal]-7.716; DeferredRevenue=[decimal]38.390; AcquisitionCosts=[decimal]7.607},
    [pscustomobject]@{Year=2024; Revenue=[decimal]428.488; GrossProfit=[decimal]330.188; OperatingIncome=[decimal]-91.098; NetIncome=[decimal]-69.236; DA=[decimal]21.460; Capex=[decimal]3.143; SBC=[decimal]131.106; AR=[decimal]-13.512; Prepaids=[decimal]-7.821; ContractCosts=[decimal]-12.084; AP=[decimal]-7.317; Accrued=[decimal]13.839; LeaseLiab=[decimal]-8.107; DeferredRevenue=[decimal]60.131; AcquisitionCosts=[decimal]5.758},
    [pscustomobject]@{Year=2025; Revenue=[decimal]531.840; GrossProfit=[decimal]408.387; OperatingIncome=[decimal]-91.853; NetIncome=[decimal]-71.819; DA=[decimal]24.503; Capex=[decimal]3.460; SBC=[decimal]156.657; AR=[decimal]-29.328; Prepaids=[decimal]-5.491; ContractCosts=[decimal]-15.069; AP=[decimal]3.618; Accrued=[decimal]20.775; LeaseLiab=[decimal]-8.789; DeferredRevenue=[decimal]67.757; AcquisitionCosts=[decimal]6.338}
)

Write-Output "`nFive-year history and derived ratios"
foreach ($x in $annual) {
    # Operating lease liabilities are excluded: they are financing-like and
    # including their cash change would double-count lease expense already in NI.
    $wcContribution = $x.AR + $x.Prepaids + $x.ContractCosts + $x.AP + $x.Accrued + $x.DeferredRevenue
    $wcInvestment = -$wcContribution
    Write-Output (('Year={0}; Revenue={1:N3}; GrossMargin={2:N2}%; OperatingMargin={3:N2}%; NetMargin={4:N2}%; ' +
        'D&A={5:N3} ({6:N2}%); Capex={7:N3} ({8:N2}%); WC cash contribution={9:N3}; ' +
        'WC investment={10:N3} ({11:N2}%); SBC={12:N3} ({13:N2}%); AcquisitionCosts={14:N3}') -f
        $x.Year,$x.Revenue,(($x.GrossProfit/$x.Revenue)*100),(($x.OperatingIncome/$x.Revenue)*100),
        (($x.NetIncome/$x.Revenue)*100),$x.DA,(($x.DA/$x.Revenue)*100),$x.Capex,(($x.Capex/$x.Revenue)*100),
        $wcContribution,$wcInvestment,(($wcInvestment/$x.Revenue)*100),$x.SBC,(($x.SBC/$x.Revenue)*100),$x.AcquisitionCosts)
}

$fy2025 = [pscustomobject]@{
    Revenue=[decimal]531.840; NetIncome=[decimal]-71.819; DA=[decimal]24.503; Capex=[decimal]3.460
    WCContribution=[decimal]42.262
}
$ytd2026 = [pscustomobject]@{
    Revenue=[decimal]496.919; NetIncome=[decimal]-5.879; DA=[decimal]15.142; Capex=[decimal]7.200
    WCContribution=[decimal]36.300
}
$ytd2025 = [pscustomobject]@{
    Revenue=[decimal]386.534; NetIncome=[decimal]-56.609; DA=[decimal]18.931; Capex=[decimal]2.620
    WCContribution=[decimal]21.990
}

Write-Output "TTM reconciliation: FY2025 + 9M2026 - 9M2025"
$lines = 'Revenue','NetIncome','DA','Capex','WCContribution'
foreach ($line in $lines) {
    $ttm = $fy2025.$line + $ytd2026.$line - $ytd2025.$line
    [pscustomobject]@{
        Line=$line
        FY2025=('{0:N3}' -f $fy2025.$line)
        YTD2026=('{0:N3}' -f $ytd2026.$line)
        YTD2025=('{0:N3}' -f $ytd2025.$line)
        TTM=('{0:N3}' -f $ttm)
    } | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
}
$ttmWcInvestment = -($fy2025.WCContribution + $ytd2026.WCContribution - $ytd2025.WCContribution)
Write-Output ('TTM working-capital investment (negative = source of cash): {0:N3}' -f $ttmWcInvestment)
$ttmRevenue = $fy2025.Revenue + $ytd2026.Revenue - $ytd2025.Revenue
$ttmNetIncome = $fy2025.NetIncome + $ytd2026.NetIncome - $ytd2025.NetIncome
$ttmDA = $fy2025.DA + $ytd2026.DA - $ytd2025.DA
$ttmCapex = $fy2025.Capex + $ytd2026.Capex - $ytd2025.Capex
$ttmNetBorrowing = [decimal]0
$ttmRawOwnerCashFlow = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing
Write-Output ('Raw TTM owner cash flow: NI {0:N3} + D&A {1:N3} - capex {2:N3} - WC investment {3:N3} + net borrowing {4:N3} = {5:N3}' -f $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWcInvestment,$ttmNetBorrowing,$ttmRawOwnerCashFlow)
$nineMonthGrossProfit = [decimal]390.649
$nineMonthOperatingIncome = [decimal]-28.029
$nineMonthSbc = [decimal]120.997
$ttmGrossProfit = [decimal]408.387 + $nineMonthGrossProfit - [decimal]295.251
$ttmOperatingIncome = [decimal]-91.853 + $nineMonthOperatingIncome - [decimal]-70.531
$ttmSbc = [decimal]156.657 + $nineMonthSbc - [decimal]115.714
$ttmInterestIncome = [decimal]26.500 + [decimal]23.300 - [decimal]19.400
Write-Output ('9M26 ratios: gross {0:N2}%; operating {1:N2}%; net {2:N2}%; D&A {3:N2}%; capex {4:N2}%; WC investment {5:N2}%; SBC {6:N2}%' -f (($nineMonthGrossProfit/$ytd2026.Revenue)*100),(($nineMonthOperatingIncome/$ytd2026.Revenue)*100),(($ytd2026.NetIncome/$ytd2026.Revenue)*100),(($ytd2026.DA/$ytd2026.Revenue)*100),(($ytd2026.Capex/$ytd2026.Revenue)*100),((-$ytd2026.WCContribution/$ytd2026.Revenue)*100),(($nineMonthSbc/$ytd2026.Revenue)*100))
Write-Output ('TTM ratios: gross {0:N2}%; operating {1:N2}%; net {2:N2}%; D&A {3:N2}%; capex {4:N2}%; WC investment {5:N2}%; SBC {6:N2}%' -f (($ttmGrossProfit/$ttmRevenue)*100),(($ttmOperatingIncome/$ttmRevenue)*100),(($ttmNetIncome/$ttmRevenue)*100),(($ttmDA/$ttmRevenue)*100),(($ttmCapex/$ttmRevenue)*100),(($ttmWcInvestment/$ttmRevenue)*100),(($ttmSbc/$ttmRevenue)*100))
Write-Output ('TTM interest income: FY25 26.500 + 9M26 23.300 - 9M25 19.400 = {0:N3}m (remove after tax if excess investments are separately valued)' -f $ttmInterestIncome)

# Fully diluted potential date count: latest cover shares + all outstanding awards
# at 2026-09-30. This quote-independent count assumes no forfeitures and takes no
# treasury-stock-method market-price offset.
$basicShares = [decimal]124.621715
$rsus = [decimal]8.050150
$options = [decimal]0.761775
$businessCombinationShares = [decimal]0.251452
$dilutedShares = $basicShares + $rsus + $options + $businessCombinationShares
Write-Output "`nDiluted share-count bridge (millions)"
Write-Output ('Cover shares {0:N6} + RSUs {1:N6} + options {2:N6} + issuable acquisition shares {3:N6} = {4:N6}' -f $basicShares,$rsus,$options,$businessCombinationShares,$dilutedShares)

# Additional derived research metrics.
$q3Revenue = [decimal]179.170
$q3CloudRevenue = [decimal]101.469
$q3EnterprisePlusShare = [decimal]0.61
$nineMonthRevenueIncrease = [decimal]110.385
$nineMonthExistingCustomerIncrease = [decimal]96.300
$fy2025Customers = [decimal]6600
$q3Ndr = [decimal]1.24
$q3LargeCustomers = [decimal]1357
$q3MillionCustomers = [decimal]112
$sharesDec2022 = [decimal]100.907857
$sharesSep2026 = $basicShares
$ttmAcquisitionCosts = [decimal]6.338 + [decimal]4.530 - [decimal]4.887
$ttmIntangibleAmortization = [decimal]20.918 + [decimal]12.367 - [decimal]16.245
$cashAndInvestmentsSep2026 = [decimal]75.187 + [decimal]805.701
$minimumOperatingCash = [decimal]75.000
$excessAssets = $cashAndInvestmentsSep2026 - $minimumOperatingCash

Write-Output "`nAdditional derived metrics"
Write-Output ('Q3 cloud mix: {0:N2}%' -f (($q3CloudRevenue / $q3Revenue) * 100))
Write-Output ('Q3 Enterprise+ revenue (derived from disclosed share): {0:N3}m' -f ($q3Revenue * $q3EnterprisePlusShare))
Write-Output ('9M26 revenue growth from existing customers: {0:N2}%' -f (($nineMonthExistingCustomerIncrease / $nineMonthRevenueIncrease) * 100))
Write-Output ('FY25 revenue / year-end customer (rough, not cohort economics): {0:N0}' -f (($fy2025.Revenue * 1000000) / $fy2025Customers))
Write-Output ('Q3 disclosed NDR: {0:N0}%; >$100k ARR customers: {1}; >$1m: {2}' -f ($q3Ndr * 100),$q3LargeCustomers,$q3MillionCustomers)
Write-Output ('Cover shares growth Dec-2022 to Sep-2026: {0:N2}%' -f ((($sharesSep2026 / $sharesDec2022) - 1) * 100))
Write-Output ('TTM acquisition-related costs: {0:N3}m' -f $ttmAcquisitionCosts)
Write-Output ('TTM acquired-intangible amortization: {0:N3}m' -f $ttmIntangibleAmortization)
Write-Output ('Sep-2026 cash + current investments: {0:N3}m' -f $cashAndInvestmentsSep2026)
Write-Output ('Excess assets above {0:N3}m operating-cash judgment: {1:N3}m' -f $minimumOperatingCash,$excessAssets)
