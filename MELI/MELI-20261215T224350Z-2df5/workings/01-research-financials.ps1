$ErrorActionPreference = 'Stop'

# All source inputs are in USD millions, except shares and ratios.
# Columns are FY25, FY24, FY23, 9M26, 9M25.
$data = [ordered]@{
    Revenue           = @(28893,20777,15107,29764,20134)
    OperatingIncome   = @(3201,2631,2207,1970,2312)
    NetIncome         = @(1997,1911,987,1331,1438)
    Depreciation      = @(818,617,524,844,580)
    Capex             = @(1327,860,509,1215,900)
    BroadAssetSpend   = @(1343,860,509,1215,916)
    Acquisitions      = @(0,6,0,0,0)
    LoanInvestment    = @(6659,4688,2047,6212,4586)
    ReceivableUse     = @(1508,2687,1413,2173,1103)
    InventoryUse      = @(235,113,69,444,187)
    OtherAssetUse     = @(491,308,55,434,234)
    AccrualSource     = @(1487,1595,1225,1612,718)
    OtherLiabSource   = @(145,75,80,-33,256)
    CustomerFunds     = @(5341,3605,1502,3816,2607)
    CardPayables      = @(1592,1213,693,1648,766)
    RetentionAccrual  = @(303,261,167,235,252)
    RestrictedSBC     = @(1,0,1,1,1)
    CashFromOps       = @(12116,7918,5140,8687,6907)
    CreditProvisions  = @(3091,1858,1050,3862,2108)
    CorpInterestLoss  = @(160,165,174,185,110)
    TechnologyExpense = @(2269,1934,1831,2173,1685)
    GMV               = @(65037,51467,44749,63694,45131)
    Items             = @(2429,1787,1404,2384,1677)
    TPV               = @(277823,196660,146738,296939,194129)
    AcquiringTPV      = @(188105,142200,115953,188351,132394)
    ShareRepurchases  = @(1,1,356,1,1)
    CommerceRevenue   = @(16294,12159,8201,16771,11316)
    FintechRevenue    = @(12599,8618,6906,12993,8818)
}
$reportedShares = [decimal]50696802
$q3Basic = [decimal]50696994
$q3Diluted = [decimal]50697106
$equity = [decimal[]]@(6748,4351,6218,8200)
$unallocatedCosts = [decimal]2702
$directContribution = [decimal[]]@(2075,1171,2481,176)
$q3CommerceRevenue = [decimal]6141
$q3GMV = [decimal]22818
$q3Items = [decimal]867
$q3Buyers = [decimal]94
$q3PriorGMV = [decimal]16543
$q3PriorItems = [decimal]635
$q3PriorBuyers = [decimal]77
$repurchasedShares2023 = [decimal[]]@(50144, 69349, 46275, 69807, 43343)
$repurchasePrices2023 = [decimal[]]@(2341.28, 2682.27, 2546.25, 2718.29, 3063.36)
$oneOffTax2023 = [decimal]351
$currentPeriodTax2023 = [decimal]70
$over90To360Sep26 = [decimal[]]@(457,453,403,395,419,351,331,331,317)
$over90To360Dec25 = [decimal[]]@(333,286,256,228,206,206,187,210,186)
$grossCredit = [decimal[]]@(17884,12508)
$brazilFinancialBills = [decimal[]]@(2109,974,36)
$leaseLiabilities = [decimal[]]@(599,2365)

function Get-Trailing($values) {
    [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
}
function Get-Total([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    $total
}
if ((Get-Trailing @(100, 0, 0, 90, 75)) -ne [decimal]115) { throw 'Trailing calculation check failed.' }

$data.WorkingCapitalUse = foreach ($i in 0..4) {
    [decimal]$data.ReceivableUse[$i] + [decimal]$data.InventoryUse[$i] + [decimal]$data.OtherAssetUse[$i] - [decimal]$data.AccrualSource[$i] - [decimal]$data.OtherLiabSource[$i]
}
"Line | TTM | FY25 | FY24 | FY23 | 9M26 | 9M25"
foreach ($line in $data.Keys) {
    $row = $data[$line]
    "$line | $(Get-Trailing $row) | $($row -join ' | ')"
}
"TTM reported operating margin: {0:P2}" -f ((Get-Trailing $data.OperatingIncome) / (Get-Trailing $data.Revenue))
"TTM corporate interest coverage proxy: {0:N2}" -f ((Get-Trailing $data.OperatingIncome) / (Get-Trailing $data.CorpInterestLoss))
"Current diluted share count proxy: {0:N0}" -f ($reportedShares + $q3Diluted - $q3Basic)
$contributionTotal = [decimal]0
foreach ($amount in $directContribution) { $contributionTotal += $amount }
"Consolidated FY25 EBIT after corporate costs: $($contributionTotal - $unallocatedCosts)"
"Q3 GMV per item, current/prior: {0:N2} / {1:N2}" -f ($q3GMV / $q3Items), ($q3PriorGMV / $q3PriorItems)
"Q3 commerce revenue per item and ratio to GMV: {0:N2} / {1:P1}" -f ($q3CommerceRevenue / $q3Items), ($q3CommerceRevenue / $q3GMV)
"Q3 items per buyer, current/prior: {0:N2} / {1:N2}" -f ($q3Items / $q3Buyers), ($q3PriorItems / $q3PriorBuyers)
"FY25 and TTM ROE using average end balances: {0:P2} / {1:P2}" -f ([decimal]$data.NetIncome[0] / (($equity[0] + $equity[1]) / [decimal]2)), ((Get-Trailing $data.NetIncome) / (($equity[3] + $equity[2]) / [decimal]2))
$buybackCount = [decimal]0
$buybackCost = [decimal]0
foreach ($i in 0..4) {
    $buybackCount += $repurchasedShares2023[$i]
    $buybackCost += $repurchasedShares2023[$i] * $repurchasePrices2023[$i]
}
"2023 buybacks, shares / USD millions / USD per share: {0:N0} / {1:N2} / {2:N2}" -f $buybackCount, ($buybackCost / [decimal]1000000), ($buybackCost / $buybackCount)
"FY23 recast EBIT after removing prior-period tax catch-up: {0:N0}" -f ([decimal]$data.OperatingIncome[2] + $oneOffTax2023 - $currentPeriodTax2023)
"91 to 360 day past dues as gross loans, Sep26 / Dec25: {0:P1} / {1:P1}" -f ((Get-Total $over90To360Sep26) / $grossCredit[0]), ((Get-Total $over90To360Dec25) / $grossCredit[1])
"Brazilian financial bills and certificates / operating lease liabilities, USD millions: {0:N0} / {1:N0}" -f (Get-Total $brazilFinancialBills), (Get-Total $leaseLiabilities)
