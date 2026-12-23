$ErrorActionPreference = 'Stop'

# Filed USD thousands. Columns are FY25, FY24, FY23, 9M26, 9M25.
$financials = [ordered]@{
    Revenue          = @(2023994, 1473856, 1333470, 3052256, 1246311)
    GrossProfit      = @(587400, 404648, 197794, 998220, 347505)
    EBIT             = @(72802, 22909, -208907, 479876, -14727)
    NetIncome        = @(-87140, -27203, -307937, 521523, -88566)
    CommonNetIncome  = @(-88434, -29227, -302116, 517214, -89526)
    DA               = @(50566, 53048, 62609, 40830, 37382)
    Capex            = @(56759, 58852, 83739, 231310, 33805)
    SBC              = @(139406, 82424, 84480, 157641, 96593)
    JVInvestment     = @(36491, 0, 0, 26577, 24570)
    CFO              = @(113949, 91998, -372531, 272895, -304124)
    InterestExpense  = @(53888, 62636, 108299, 25035, 43241)
    ImpairmentAndReserves = @(34546, 0, 130088, 3143, 21846)
    DebtExtinguishment = @(32340, 27182, 4288, 0, 32340)
    ConversionInducement = @(66241, 0, 0, 0, 0)
    FailedLeasebackGain = @(827, 17390, -403, 22927, 827)
}

# Cash-flow changes, using the same nine operating accounts for each period.
$workingCapitalCash = [ordered]@{
    FY25 = @(-35525,-96024,-119212,27172,-3601,110911,3454,80337,-142605)
    FY24 = @(7133,-103796,-44527,-13070,3790,-36629,-2767,8662,139868)
    FY23 = @(-89888,5361,-231689,1655,-5754,-29080,1994,-13785,-42635)
    M926 = @(-264825,-618002,-285458,-82697,-128439,285086,50254,248149,610565)
    M925 = @(-75681,-113722,-179162,34409,1461,76175,-1877,27723,-198100)
}

# FY25 and FY24 revenues and FY25 costs for the reportable segment's revenue streams.
$streams = [ordered]@{
    Product      = @(1531281,1085153,992841)
    Installation = @(204068,122318,205946)
    Service      = @(228295,213542,205389)
    Electricity  = @(60350,52843,32418)
}
$operatingExpensesFY25 = 514598
$basicShares = 295656689
$options = 4979585
$optionStrike = 15.44
$restrictedAndPerformanceUnits = 9319315
$note2030Shares = 19554000
$note2029Shares = 1447614
$cash = 2486702
$undrawn = 510000
$debtPrincipal = 2525721
$fy24Q4Revenue = 572393
$fy23Capital = 520670 + 842006 + 4627 + 38972 + 405824 - 664593
$fy24Capital = 585216 + 114385 + 1010350 + 4057 + 11704 + 244132 - 802851
$fy25Capital = 792963 + 4153 + 2613726 + 51308 + 192460 - 2454108
$sep25Capital = 677479 + 1424 + 1128043 + 2849 + 36556 + 209768 - 595055
$sep26Capital = 1963110 + 2950 + 2473499 + 42783 + 142212 - 2486702
$fy23Basic = 224717533
$currentContractAssets = 792833
$noncurrentContractAssets = 65813
$currentDepositsAndDeferredRevenue = 278985
$noncurrentDepositsAndDeferredRevenue = 475395
$gaapFinanceObligations = @(42783, 142212)
$restrictedCash = @(852, 20592)
$currentOracleConsideration = 90967
$noncurrentOracleConsideration = 215533

$financials['WorkingCapitalInvestment'] = @($workingCapitalCash.Values | ForEach-Object { -($_ | Measure-Object -Sum).Sum })
$ttm = @{}
foreach ($line in $financials.GetEnumerator()) {
    $value = $line.Value
    $ttm[$line.Key] = $value[0] + $value[3] - $value[4]
    '{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $line.Key,($ttm[$line.Key]/1000),($value[0]/1000),($value[1]/1000),($value[2]/1000)
}
foreach ($line in $streams.GetEnumerator()) {
    '{0} | FY25 revenue {1:N3} | FY24 revenue {2:N3} | FY25 gross contribution {3:N3}' -f $line.Key,($line.Value[0]/1000),($line.Value[1]/1000),(($line.Value[0]-$line.Value[2])/1000)
}
'Unallocated operating expenses FY25 {0:N3}m' -f ($operatingExpensesFY25/1000)
'GAAP EBIT margins TTM / FY25 / FY24 / FY23 {0:P2} / {1:P2} / {2:P2} / {3:P2}' -f ($ttm.EBIT/$ttm.Revenue),($financials.EBIT[0]/$financials.Revenue[0]),($financials.EBIT[1]/$financials.Revenue[1]),($financials.EBIT[2]/$financials.Revenue[2])
'EBIT / GAAP interest TTM / FY25 / FY24 {0:N2}x / {1:N2}x / {2:N2}x' -f ($ttm.EBIT/$ttm.InterestExpense),($financials.EBIT[0]/$financials.InterestExpense[0]),($financials.EBIT[1]/$financials.InterestExpense[1])
'CFO less cash capex TTM / FY25 / FY24 / FY23 {0:N3} / {1:N3} / {2:N3} / {3:N3} USDm' -f (($ttm.CFO-$ttm.Capex)/1000),(($financials.CFO[0]-$financials.Capex[0])/1000),(($financials.CFO[1]-$financials.Capex[1])/1000),(($financials.CFO[2]-$financials.Capex[2])/1000)
'CFO less cash capex 9M26 {0:N3}m' -f (($financials.CFO[3]-$financials.Capex[3])/1000)
'FY25 EBIT / average FY24–FY25 book invested capital {0:P2}, capital endpoints {1:N3} / {2:N3} USDm' -f ($financials.EBIT[0]/(($fy24Capital+$fy25Capital)/2)),($fy24Capital/1000),($fy25Capital/1000)
'FY24 / TTM EBIT on average book capital {0:P2} / {1:P2}, FY23 / Sep25 / Sep26 endpoints {2:N3} / {3:N3} / {4:N3} USDm' -f ($financials.EBIT[1]/(($fy23Capital+$fy24Capital)/2)),($ttm.EBIT/(($sep25Capital+$sep26Capital)/2)),($fy23Capital/1000),($sep25Capital/1000),($sep26Capital/1000)
'Cash plus unused revolver {0:N3}m. Cash less debt principal {1:N3}m' -f (($cash+$undrawn)/1000),(($cash-$debtPrincipal)/1000)
'Gross award-diluted shares, with notes in debt: {0:N0}' -f ($basicShares+$options+$restrictedAndPerformanceUnits)
'Maximum if both notes settle wholly in stock: {0:N0}' -f ($basicShares+$options+$restrictedAndPerformanceUnits+$note2030Shares+$note2029Shares)
'Gross option exercise proceeds: {0:N3}m' -f (($options*$optionStrike)/1000000)
'Historical revenue CAGR FY23 to FY25 {0:P2}, comparable TTM year over year {1:P2}, basic share increase FY23 to Oct26 {2:P2}.' -f ([Math]::Pow($financials.Revenue[0]/$financials.Revenue[2],0.5)-1),($ttm.Revenue/($fy24Q4Revenue+$financials.Revenue[4])-1),($basicShares/$fy23Basic-1)
'Contract assets {0:N3}m, deposits and deferred revenue {1:N3}m, finance obligations {2:N3}m, restricted cash {3:N3}m, Oracle consideration asset {4:N3}m.' -f (($currentContractAssets+$noncurrentContractAssets)/1000),(($currentDepositsAndDeferredRevenue+$noncurrentDepositsAndDeferredRevenue)/1000),(($gaapFinanceObligations | Measure-Object -Sum).Sum/1000),(($restrictedCash | Measure-Object -Sum).Sum/1000),(($currentOracleConsideration+$noncurrentOracleConsideration)/1000)
