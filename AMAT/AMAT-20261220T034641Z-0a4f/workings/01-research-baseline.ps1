$ErrorActionPreference = 'Stop'

# USD millions. Filed GAAP fiscal results from the AMAT filings cited in the report.
$financials = @'
Year,Revenue,OperatingIncome,NetIncome,DA,Capex,CFO
2000,9564.412,2747.053,2063.552,361.970,383.255,1651.815
2001,7343.248,930.146,507.829,386.971,769.126,1580.304
2002,5062.312,209.958,269.004,387.526,476.457,492.138
2003,4477.291,-313.782,-149.147,381.655,265.280,801.754
2004,8013.053,1763.665,1351.303,355.538,190.577,1627.271
2005,6991.823,1447.965,1209.900,300.433,199.650,1286.721
2006,9167.014,2020.621,1516.663,270.413,179.482,1977.118
2007,9734.856,2371.506,1710.196,268.334,264.784,2209.296
2008,8129.240,1355.431,960.746,320.051,287.906,1710.468
2009,5013.607,-393.616,-305.327,291.203,248.427,332.665
2010,9548.667,1383.708,937.866,304.515,169.081,1722.853
2011,10517,2398,1926,246,209,2429
2012,8719,411,109,422,162,1851
2013,7509,432,256,410,197,623
2014,9072,1520,1072,375,241,1800
2015,9659,1693,1377,371,215,1163
2016,10825,2152,1721,389,253,2466
2017,14537,3868,3434,407,345,3609
2018,16705,4491,3038,457,622,3787
2019,14608,3350,2706,363,441,3247
2020,17202,4365,3619,376,422,3804
2021,23063,6889,5888,394,668,5442
2022,25785,7788,6525,444,787,5399
2023,26517,7654,6856,515,1106,8700
2024,27176,7867,7177,392,1190,8677
2025,28368,8289,6998,435,2260,7958
2026,34446,11087,10088,571,2672,8868
'@ | ConvertFrom-Csv
$current = @'
Year,SBC,ARCash,InventoryCash,APAccruedCash,ContractLiabilityCash,Acquisitions,AssetSale,Repurchases,Dividends,Interest,Equity,Debt,CashShortLong,EndShares
2023,,,,,,,,,,,16349,5561,9150,833
2024,577,-69,304,281,-126,0,0,3823,1192,247,19001,6259,12258,818
2025,668,49,-494,307,-283,29,33,4895,1384,269,20415,6555,12900,793
2026,719,-3793,-933,1174,997,258,6,3177,1571,274,26106,6532,14095,790
'@ | ConvertFrom-Csv
$cycleWindows = @(
    @{Name='Technology overbuild'; Peak=2000; Trough=2003; Recovery=2007}
    @{Name='Inventory pause'; Peak=2004; Trough=2005; Recovery=2006}
    @{Name='Financial crisis'; Peak=2007; Trough=2009; Recovery=2011}
    @{Name='Post-rebound digestion'; Peak=2011; Trough=2013; Recovery=2016}
    @{Name='Memory and display'; Peak=2018; Trough=2019; Recovery=2020}
    @{Name='Memory correction'; Peak=2022; Trough=2023; Recovery=2024}
)
$marketBillings = @(
    @{Name='2000-02 actual'; Peak=47.7; Trough=19.7}
    @{Name='2004-05 actual'; Peak=37.1; Trough=32.9}
    @{Name='2007-09 actual'; Peak=42.8; Trough=15.92}
    @{Name='2011-13 rounded'; Peak=43.53; Trough=31.6}
    @{Name='2018-19 actual'; Peak=64.5; Trough=59.8}
    @{Name='2022-23 actual'; Peak=107.6; Trough=106.3}
)
$lam = @(
    @{Year=2018; Sales=11076.998; EBIT=3213.299}
    @{Year=2019; Sales=9653.559; EBIT=2464.732}
    @{Year=2020; Sales=10044.736; EBIT=2673.802}
    @{Year=2022; Sales=17227.035; EBIT=5381.822}
    @{Year=2023; Sales=17428.516; EBIT=5174.860}
    @{Year=2024; Sales=14905.386; EBIT=4263.913}
    @{Year=2026; Sales=23232.690; EBIT=8199.795}
)
$normalizedTax = 0.21 # Common comparison basis, not a forecast.
$basicShares = 787.127571
$quarterBasic = 793
$quarterDiluted = 798
$grossExpectedAwards = 7
$cash = 7239
$shortTermInvestments = 2100
$shortTermDebt = 1299
$revolver = 2000
$japanLines = 51
$commercialPaper = 100
$notePrincipal = @(1200, 700, 750, 550, 500, 450, 600, 1000, 750)
$fiveYearTotalReturnEnd = @{AMAT=287.62; SP500=177.74; SOX=328.98}

function Write-Table($rows) {
    $rows | Format-Table -AutoSize | Out-String -Width 200 | Write-Output
}
$history = foreach ($row in $financials) {
    [pscustomobject]@{Year=[int]$row.Year; Revenue=[double]$row.Revenue; EBIT=[double]$row.OperatingIncome
        Margin=100*[double]$row.OperatingIncome/[double]$row.Revenue; NI=[double]$row.NetIncome
        DA=[double]$row.DA; Capex=[double]$row.Capex; CFO=[double]$row.CFO}
}
Write-Table ($history | Select-Object Year, Revenue, EBIT, @{n='MarginPct';e={[math]::Round($_.Margin,1)}}, NI, DA, Capex, CFO)

$detail = foreach ($item in $current | Where-Object Year -ne 2023) {
    $year = [int]$item.Year
    $prior = $current | Where-Object { [int]$_.Year -eq ($year - 1) }
    $result = $history | Where-Object Year -eq $year
    $capital = [int]$item.Equity + [int]$item.Debt - [int]$item.CashShortLong
    $priorCapital = [int]$prior.Equity + [int]$prior.Debt - [int]$prior.CashShortLong
    [pscustomobject]@{Year=$year
        CoreWC=-([int]$item.ARCash+[int]$item.InventoryCash+[int]$item.APAccruedCash+[int]$item.ContractLiabilityCash)
        CFOlessCapex=$result.CFO-$result.Capex; CapexPct=[math]::Round(100*$result.Capex/$result.Revenue,1)
        InterestCover=[math]::Round($result.EBIT/[int]$item.Interest,1)
        InvestedCapital=$capital; AvgInvestedCapital=($priorCapital+$capital)/2
        ROICPct=[math]::Round(100*$result.EBIT*(1-$normalizedTax)/(($priorCapital+$capital)/2),1)}
}
Write-Table $detail

$cycles = foreach ($cycle in $cycleWindows) {
    $peak = $history | Where-Object Year -eq $cycle.Peak
    $trough = $history | Where-Object Year -eq $cycle.Trough
    $average = $history | Where-Object { $_.Year -ge $cycle.Peak -and $_.Year -le $cycle.Recovery } |
        Measure-Object Margin -Average
    [pscustomobject]@{Cycle=$cycle.Name; RevenueChangePct=[math]::Round(100*($trough.Revenue/$peak.Revenue-1),1)
        PeakMargin=[math]::Round($peak.Margin,1); TroughYearMargin=[math]::Round($trough.Margin,1)
        AverageMargin=[math]::Round($average.Average,1); RevenueRecoveryYearsFromTrough=$cycle.Recovery-$cycle.Trough}
}
Write-Table $cycles
$marketChanges = foreach ($item in $marketBillings) {
    [pscustomobject]@{Market=$item.Name; BillingsChangePct=[math]::Round(100*($item.Trough/$item.Peak-1),1)}
}
Write-Table $marketChanges
$lamMargins = foreach ($item in $lam) {
    [pscustomobject]@{LamFY=$item.Year; Revenue=$item.Sales; EBITMarginPct=[math]::Round(100*$item.EBIT/$item.Sales,1)}
}
Write-Table $lamMargins

Write-Output ('Diluted shares in millions: {0:N6}; gross expected award sensitivity: {1:N6}' -f
    ($basicShares+$quarterDiluted-$quarterBasic), ($basicShares+$grossExpectedAwards))
Write-Output ('Cash and short-term investments: {0}; unused revolvers: {1}; ratio to current book debt using cash and short-term investments alone: {2:N1}x' -f
    ($cash+$shortTermInvestments), ($revolver+$japanLines), (($cash+$shortTermInvestments)/$shortTermDebt))
Write-Output ('Note principal: {0}; plus commercial paper: {1}' -f
    (($notePrincipal | Measure-Object -Sum).Sum), (($notePrincipal | Measure-Object -Sum).Sum+$commercialPaper))
$capitalReturn = $current | Where-Object Year -ne 2023
$repurchases = $capitalReturn | Measure-Object Repurchases -Sum
$dividends = $capitalReturn | Measure-Object Dividends -Sum
Write-Output ('Cash buybacks: {0}; cash dividends: {1}; common share change since FY23 end: {2:N1}%' -f
    $repurchases.Sum, $dividends.Sum, (100*($basicShares/[int]$current[0].EndShares-1)))
Write-Output ('Five-year total return: AMAT {0:N1}%; S&P 500 {1:N1}%; SOX {2:N1}%' -f
    ($fiveYearTotalReturnEnd.AMAT-100), ($fiveYearTotalReturnEnd.SP500-100), ($fiveYearTotalReturnEnd.SOX-100))
