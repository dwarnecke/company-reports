$ErrorActionPreference = 'Stop'

# Annual 10-K, pp. F-4 to F-6. Quarterly 10-Q, pp. 4 and 6.
# Columns: FY25, FY24, FY23, 9M26, 9M25, in USD thousands.
$series = [ordered]@{
    'Revenue'                = @(471500,345251,280705,534896,337008)
    'Operating income'       = @(72942,63560,48494,88034,51879)
    'Net income'             = @(17366,12701,4359,42734,9653)
    'Cash flow D&A'          = @(42737,32796,27179,48317,30146)
    'Cash PP&E purchases'    = @(20336,15252,16775,35226,15640)
    'Noncash SBC'            = @(1410,993,1291,3351,1410)
    'Cash acquisitions'      = @(211935,31290,0,304189,126279)
    'Acquired intangibles'   = @(100100,18300,0,98965,52100)
    'Convertible investment' = @(6000,0,0,0,6000)
    'Cash from operations'   = @(-22119,26645,20327,23753,-30824)
    'Net interest expense'   = @(44567,50733,47867,45925,33268)
    'Cash interest'          = @(44823,47869,45896,46505,33778)
    'Strategic revenue'      = @(149987,114594,100093,130200,101624)
    'Tactical revenue'       = @(171688,115621,85970,175849,121219)
    'Space revenue'          = @(149825,115036,94642,123834,114165)
    'Maritime revenue'       = @(0,0,0,105013,0)
    'Adjusted EBITDA'        = @(145302,106144,81862,159875,103325)
    'Transaction expenses'   = @(12741,4776,356,7553,9399)
    'Integration expense'    = @(2279,2255,2740,5630,1200)
    'SBC incl. cash awards'  = @(8084,993,1291,3351,8084)
    'Finance ROU additions'  = @(3588,7078,7712,52457,0)
}
# Receivables, contract assets, inventory, prepaids, contract liabilities,
# payables/accruals/prepaid tax, in filed cash-flow signs.
$workingCapital = @(
    @(-18358,-49076,2858,6872,-7148,-16882),
    @(-2310,-18037,-44,-14850,-6207,31782),
    @(-3003,-27865,7571,-15701,20006,14228),
    @(-28132,-46006,-12653,-7556,8125,14639),
    @(-11346,-39758,-1037,9189,-11173,-26668)
)
$grossDebt = [decimal]866223
$cash = [decimal]68168
$financeLease = [decimal]5204 + 125567
$annualRate = [decimal]0.0606
$termLoan = [decimal]861803
$common = [decimal]132533708
$restrictedAwards = [decimal]295000
$fy22Revenue = [decimal]226310.299
$fy22OperatingIncome = [decimal]20434.830
$revolverCommitment = [decimal]150000
$revolverTestFraction = [decimal]0.40
$largestCustomerFraction = [decimal]0.285
$fy25Labor = [decimal]115060
$fy25Materials = [decimal]133518
$quarterContractAssets = [decimal]208275
$quarterContractLiabilities = [decimal]42495
$fy25ContractAssets = [decimal]156298
$fy25ContractLiabilities = [decimal]22814

$check = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if ([decimal]::Round($check, 4) -ne [decimal]82.6446) {
    throw 'Decimal calculation check failed'
}
Write-Output ('Decimal check: {0:F4}' -f $check)

$series['Cash working-capital investment'] = @(
    foreach ($period in $workingCapital) {
        $investment = [decimal]0
        foreach ($movement in $period) {
            $investment -= [decimal]$movement
        }
        $investment
    }
)
$ltm = @{}
Write-Output '| Line | LTM Sep 2026 | FY25 | FY24 | FY23 | 9M26 | 9M25 |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|'
foreach ($label in $series.Keys) {
    $values = $series[$label]
    $result = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    $ltm[$label] = $result
    $printed = @($result) + $values
    $cells = $printed | ForEach-Object { ([decimal]$_ / 1000).ToString('F3') }
    Write-Output "| $label | $($cells -join ' | ') |"
}
$interest = $ltm['Net interest expense']
$operatingIncome = $ltm['Operating income']
Write-Output ('LTM EBIT margin: {0:P2}; FY22 EBIT margin: {1:P2}' -f ($operatingIncome / $ltm['Revenue']), ($fy22OperatingIncome / $fy22Revenue))
Write-Output ('LTM EBIT coverage: {0:F2}x; LTM EBIT/cash interest: {1:F2}x; current-rate term-loan interest alone: USD {2:F3}m' -f ($operatingIncome / $interest), ($operatingIncome / $ltm['Cash interest']), ($termLoan * $annualRate / 1000))
Write-Output ('Net debt pre-leases USD {0:F3}m; including finance leases USD {1:F3}m' -f (($grossDebt - $cash) / 1000), (($grossDebt - $cash + $financeLease) / 1000))
Write-Output ('LTM net leverage excluding finance leases: {0:F2}x; including finance leases: {1:F2}x' -f (($grossDebt - $cash) / $ltm['Adjusted EBITDA']), (($grossDebt - $cash + $financeLease) / $ltm['Adjusted EBITDA']))
Write-Output ('Fully diluted point-in-time proxy: {0:F0} common shares' -f ($common + $restrictedAwards))
Write-Output ('Nominal cash plus revolver: USD {0:F3}m; springing loan draw threshold: USD {1:F3}m' -f (($cash + $revolverCommitment) / 1000), ($revolverCommitment * $revolverTestFraction / 1000))
Write-Output ('LTM CFO less cash capex: USD {0:F3}m' -f (($ltm['Cash from operations'] - $ltm['Cash PP&E purchases']) / 1000))
Write-Output ('FY25 largest customer revenue: USD {0:F3}m; labor/revenue: {1:P2}; materials/revenue: {2:P2}' -f ([decimal]$series['Revenue'][0] * $largestCustomerFraction / 1000), ($fy25Labor / [decimal]$series['Revenue'][0]), ($fy25Materials / [decimal]$series['Revenue'][0]))
Write-Output ('Net contract asset: Q3 FY26 USD {0:F3}m; FY25 USD {1:F3}m' -f (($quarterContractAssets - $quarterContractLiabilities) / 1000), (($fy25ContractAssets - $fy25ContractLiabilities) / 1000))
