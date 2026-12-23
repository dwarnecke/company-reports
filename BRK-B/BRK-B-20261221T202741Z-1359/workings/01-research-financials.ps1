$ErrorActionPreference = 'Stop'

# USD millions except shares. Berkshire 2025 Form 10-K, Items 7–8 and Notes 15, 19, 26.
# Berkshire September 2026 Form 10-Q, cover, statements, Notes 18 and 24, and Item 2.
$periods = @('FY25', 'FY24', 'FY23', '9M26', '9M25')
$rows = [ordered]@{
    'Revenue' = @(371444,371433,364482,301130,277212)
    'Costs and expenses' = @(318473,315697,321144,257423,236788)
    'Consolidated interest expense' = @(5069,5200,5003,3995,3771)
    'Interest, dividend and other investment revenue' = @(23261,21825,15764,16798,17331)
    'Net income attributable to Berkshire' = @(66968,88995,96223,57885,47769)
    'Net income before noncontrolling interests' = @(67260,89561,97147,58137,47993)
    'D&A (cash flow statement)' = @(13476,12855,12486,10693,9927)
    'Cash capex' = @(20927,18976,19409,16137,14725)
    'Receivables and originated loans (cash flow)' = @(-2426,626,-1949,-6988,-5930)
    'Other operating assets (cash flow)' = @(-861,-206,98,-4448,-1689)
    'Other operating liabilities (cash flow)' = @(429,-2288,2570,3826,1229)
    'Unpaid losses (cash flow)' = @(3088,2173,2628,582,2589)
    'Deferred retroactive charges (cash flow)' = @(693,698,375,911,499)
    'Unearned premiums (cash flow)' = @(432,376,1854,2513,2583)
    'Acquisitions net of cash acquired' = @(1074,396,8604,16205,918)
    'Cash from operations' = @(45969,30592,49196,33914,34777)
    'Cash paid for buybacks' = @(0,2918,9171,13757,0)
    'Investment gains, pretax' = @(39078,52799,74855,26418,21868)
    'Berkshire impairment of equity method investments, after tax' = @(8255,0,0,0,3760)
    'Normalized-for-investment-marks earnings, after tax' = @(44486,47437,37350,37034,34286)
}

# Name, FY25 revenue, FY24 revenue, FY25 pretax earnings, FY25 allocated interest.
$segments = @(
    @('GEICO',44481,42252,6824,0),
    @('BH Primary',18713,18733,785,0),
    @('BHRG',25708,27272,1851,0),
    @('Insurance investing',15310,16812,15261,0),
    @('BNSF',23533,23572,7175,1098),
    @('BHE',26297,26348,2342,2642),
    @('Manufacturing',78487,77231,12571,1211),
    @('Service and retailing',42647,39874,4039,113),
    @('McLane',50998,51907,676,32),
    @('Pilot',42198,46891,190,227),
    @('Corporate, eliminations and other',3072,541,1257,-254)
)
$classA = 480476L
$classB = 1403805594L
$conversion = 1500L
$yearEndEquivalentB = 515835L * $conversion + 1383582639L
$historicalShares = @(@(2022,591564L,1302254076L), @(2023,567775L,1310561508L), @(2024,547562L,1335992139L), @(2025,515835L,1383582639L)) # FY25 Note 22.
$priorEquity = @(717419,649368,561273,473424) # FY25 through FY22, parent equity only.
$cashAndTreasuries = @(36034,336735,20489,4666)
$borrowings = @(45767,85016)
$maturitiesInsuranceOther = @(5759,4972,3424,2603,3222)
$maturitiesRailEnergy = @(4023,1659,1769,3733,2571)
$yenPerDollar = (161.73 + 161.75) / 2 # Bank of Japan, Dec 21, 2026, 17:00 JST bid/offer.
$newYenDebtBn = @(92.0,57.3,16.1,2.7,14.2)
$bnsfInterest = @(1098,826,821)
$bnsfPretax = @(7175,6147,5324)
$bheInterest = @(2642,2197,1968)
$bhePretax = @(2342,2427,2021)
$tmhcFullYearRunRateAdd = 7.0 # USD bn, judgment from FY25 sales and 2026 partial consolidation.
$oxyChemRunRateAdd = 1.3 # USD bn, judgment anchored on reported Q3 revenue.
$pilotPriceProxy = 10.9 # USD bn, 9M reported increase used as rough pass-through proxy.

$incomeProxy = @()
$coreIncome = @()
$workingCapital = @()
$floatCash = @()
for ($i = 0; $i -lt $periods.Count; $i++) {
    $incomeProxy += $rows['Revenue'][$i] - $rows['Costs and expenses'][$i] + $rows['Consolidated interest expense'][$i]
    $coreIncome += $incomeProxy[$i] - $rows['Interest, dividend and other investment revenue'][$i]
    $workingCapital += -($rows['Receivables and originated loans (cash flow)'][$i] + $rows['Other operating assets (cash flow)'][$i] + $rows['Other operating liabilities (cash flow)'][$i])
    $floatCash += $rows['Unpaid losses (cash flow)'][$i] + $rows['Deferred retroactive charges (cash flow)'][$i] + $rows['Unearned premiums (cash flow)'][$i]
}
$rows['EBIT proxy before marks and equity method earnings'] = $incomeProxy
$rows['EBIT proxy minus investment revenue'] = $coreIncome
$rows['Working-capital investment proxy'] = $workingCapital
$rows['Insurance timing contribution to cash flow'] = $floatCash
$rows['Operating revenue less investment revenue'] = for ($i = 0; $i -lt $periods.Count; $i++) {
    $rows['Revenue'][$i] - $rows['Interest, dividend and other investment revenue'][$i]
}
function Get-Ttm($values) { $values[0] + $values[3] - $values[4] }
foreach ($line in $rows.Keys) {
    $values = $rows[$line]
    [pscustomobject]@{Line=$line; TTM=(Get-Ttm $values); FY25=$values[0]; FY24=$values[1]; FY23=$values[2]; NineM26=$values[3]; NineM25=$values[4]}
}
'Segments, USD millions'
$segmentEbit = foreach ($segment in $segments) {
    [pscustomobject]@{Segment=$segment[0]; FY25Revenue=$segment[1]; FY24Revenue=$segment[2]; FY25EBIT=($segment[3]+$segment[4])}
}
$segmentEbit | Format-Table -AutoSize | Out-Host
if (($segmentEbit.FY25EBIT | Measure-Object -Sum).Sum -ne $incomeProxy[0]) { throw 'Segment EBIT does not reconcile.' }

'Capital, coverage and revenue bridge'
$equivalentB = $classA * $conversion + $classB
$normalizedRevenue = (Get-Ttm $rows['Operating revenue less investment revenue']) / 1000 + $tmhcFullYearRunRateAdd + $oxyChemRunRateAdd - $pilotPriceProxy
[pscustomobject]@{
    EquivalentB=$equivalentB; FY25EndEquivalentB=$yearEndEquivalentB
    ShareChangePercent=100*($equivalentB/$yearEndEquivalentB-1)
    SeptemberNetCashAndBills=($cashAndTreasuries[0]+$cashAndTreasuries[1]-$cashAndTreasuries[2]+$cashAndTreasuries[3])
    SeptemberBorrowings=(($borrowings | Measure-Object -Sum).Sum)
    NovemberNewYenDebtUSDm=1000*($newYenDebtBn | Measure-Object -Sum).Sum/$yenPerDollar
    NovemberNew2029DebtUSDm=1000*$newYenDebtBn[0]/$yenPerDollar
    BNSFCashYieldOn2010EquityCost=100*4.1/34.5 # Berkshire 2025 shareholder letter, BNSF section.
    TTMGroupInterestCover=(Get-Ttm $incomeProxy)/(Get-Ttm $rows['Consolidated interest expense'])
    TTMGroupCoverExInvestmentRevenue=(Get-Ttm $coreIncome)/(Get-Ttm $rows['Consolidated interest expense'])
    TTMBNSFInterestCover=1+(Get-Ttm @($bnsfPretax[0],0,0,$bnsfPretax[1],$bnsfPretax[2]))/(Get-Ttm @($bnsfInterest[0],0,0,$bnsfInterest[1],$bnsfInterest[2]))
    TTMBHEInterestCover=1+(Get-Ttm @($bhePretax[0],0,0,$bhePretax[1],$bhePretax[2]))/(Get-Ttm @($bheInterest[0],0,0,$bheInterest[1],$bheInterest[2]))
    NormalizedRevenueProxyUSDbn=$normalizedRevenue
} | Format-List | Out-Host
foreach ($shareCount in $historicalShares) {
    [pscustomobject]@{Year=$shareCount[0]; EquivalentB=$shareCount[1]*$conversion+$shareCount[2]}
}
for ($i=0; $i -lt 3; $i++) {
    $averageEquity = ($priorEquity[$i] + $priorEquity[$i+1])/2
    [pscustomobject]@{Period=$periods[$i]; AverageEquity=$averageEquity; GAAPROE=100*$rows['Net income attributable to Berkshire'][$i]/$averageEquity; AdjustedROE=100*$rows['Normalized-for-investment-marks earnings, after tax'][$i]/$averageEquity}
}
for ($i=0; $i -lt 5; $i++) {
    [pscustomobject]@{Year=2026+$i; ReportedYearEnd2025Maturity=$maturitiesInsuranceOther[$i]+$maturitiesRailEnergy[$i]}
}
