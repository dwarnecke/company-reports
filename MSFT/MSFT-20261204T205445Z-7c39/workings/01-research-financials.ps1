$ErrorActionPreference = 'Stop'
# USD millions unless specified. FY2026 10-K and FY2027 Q1 10-Q.
# Order of observations is FY26, FY25, FY24, September 2026, September 2025.
$inputs = [ordered]@{
    Revenue                = @(331839, 281724, 245122, 92279, 77673)
    'Operating income'     = @(155237, 128528, 109433, 45915, 37961)
    'Net income'           = @(133749, 101832, 88136, 36629, 27747)
    Depreciation           = @(34300, 22000, 15200, 11100, 7100)
    'Intangible amortization' = @(4700, 6000, 4800, 1000, 1500)
    'Cash flow D&A and other' = @(38534, 29433, 20958, 11744, 8147)
    SBC                    = @(12405, 11974, 10734, 3134, 2983)
    'Expensed R&D'         = @(35562, 32488, 29510, 9047, 8146)
    'Cash capex'           = @(115948, 64551, 44477, 39367, 19394)
    'Finance lease ROU additions' = @(24608, 20511, 11633, 5192, 9147)
    'Acquisitions and purchased intangibles and other' = @(1743, 5978, 69132, 397, 578)
    'Other investing outflow' = @(19861, -2317, 1298, 12949, 6209)
    'Accounts receivable cash change' = @(-12737, -10581, -7191, 17104, 16490)
    'Inventory cash change' = @(-461, 309, 1284, -436, -192)
    'Other current assets cash change' = @(-2627, -3044, -1648, -1903, -1162)
    'Accounts payable cash change' = @(5268, 569, 3545, 525, -614)
    'Unearned revenue cash change' = @(9361, 5438, 5348, -5942, -5418)
    'Other current liabilities cash change' = @(6847, 5922, 4867, -4528, -5507)
    'Other long-term assets cash change' = @(-3964, -2950, -6817, -6389, -394)
    'Other long-term liabilities cash change' = @(-4707, -975, 749, 4240, -477)
    'Net cash from operations' = @(182935, 136162, 118548, 58000, 45057)
    'OpenAI P&L before tax, rounded' = @(6500, -4800, -1500, 272, -4100)
    'Reported interest expense' = @(3051, 2385, $null, 870, 698)
}
$basicSharesMillions = [decimal]7426.194552
$shareAwardIncrementMillions = [decimal]20
$repurchaseSharesMillions = @(36, 31, 32, 6)
$repurchaseDollarsMillions = @(16719, 13000, 11960, 2900)
$restrictedShortTermInvestments = [decimal]4000
$cashAndShortTerm = [decimal]64509
$debtFace = [decimal]41269
$financeLeaseLiability = [decimal]70973
# November 4 issue. Annual maturity buckets are fiscal years ending June 30.
$sepMaturities = @(4400, 0, 1988, 0, 500, 34381)
$novMaturities = @(0, 0, 3000, 4250, 0, 17750)
$netOperatingAssetComponents26 = @(313076, 119651, 18609)
$netOperatingAssetComponents25 = @(204966, 119509, 22604)
$taxRate = [decimal]0.19

if (([decimal]100 / [decimal]2 + [decimal]3 * [decimal]4) -ne [decimal]62) { throw 'Decimal arithmetic check failed' }

$workingCapitalKeys = 'Accounts receivable cash change', 'Inventory cash change', 'Other current assets cash change', 'Accounts payable cash change', 'Unearned revenue cash change', 'Other current liabilities cash change'
$inputs['Working capital investment'] = @(for ($i = 0; $i -lt 5; $i++) {
    $change = [decimal]0
    foreach ($key in $workingCapitalKeys) { $change += [decimal]$inputs[$key][$i] }
    -$change
})
$inputs['D&A from notes, approximate'] = @(for ($i = 0; $i -lt 5; $i++) {
    [decimal]$inputs.Depreciation[$i] + [decimal]$inputs.'Intangible amortization'[$i]
})
$results = @{}
foreach ($item in $inputs.GetEnumerator()) {
    $v = $item.Value
    $ttm = $null
    if (($null -ne $v[0]) -and ($null -ne $v[3]) -and ($null -ne $v[4])) {
        $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    }
    $results[$item.Key] = $ttm
    [pscustomobject]@{Line=$item.Key; TTM=$ttm; FY26=$v[0]; FY25=$v[1]; FY24=$v[2]; Sep26=$v[3]; Sep25=$v[4]}
}
Write-Output ('Point-in-time diluted proxy (million shares) {0:F3}' -f ($basicSharesMillions + $shareAwardIncrementMillions))
$repurchasePrices = foreach ($i in 0..3) {
    '{0:F2}' -f ([decimal]$repurchaseDollarsMillions[$i] / [decimal]$repurchaseSharesMillions[$i])
}
Write-Output ('Average repurchase prices in USD, FY26 FY25 FY24 FY27Q1: {0}' -f ($repurchasePrices -join ', '))
Write-Output ('TTM operating income / reported interest expense {0:F2}x' -f ($results['Operating income'] / $results['Reported interest expense']))
Write-Output ('Restricted-adjusted short-term liquidity, USD millions {0}' -f ($cashAndShortTerm - $restrictedShortTermInvestments))
Write-Output ('Face debt plus finance leases less restricted-adjusted short-term liquidity, USD millions {0}' -f ($debtFace + $financeLeaseLiability - $cashAndShortTerm + $restrictedShortTermInvestments))
$proFormaMaturities = foreach ($i in 0..5) { [decimal]$sepMaturities[$i] + [decimal]$novMaturities[$i] }
[decimal]$proFormaFace = 0
foreach ($maturity in $proFormaMaturities) { $proFormaFace += $maturity }
Write-Output ('Face principal after November issue, holding other changes constant, USD millions: {0}' -f $proFormaFace)
Write-Output ('Pro forma principal in FY27 through FY31 and thereafter, USD millions: {0}' -f ($proFormaMaturities -join ', '))
[decimal]$assetChange = 0
foreach ($i in 0..2) {
    $assetChange += [decimal]$netOperatingAssetComponents26[$i] - [decimal]$netOperatingAssetComponents25[$i]
}
$incrementalOperatingIncome = [decimal]$inputs.'Operating income'[0] - [decimal]$inputs.'Operating income'[1]
Write-Output ('Incremental after-tax EBIT / increase in selected net operating assets {0:P2}' -f ($incrementalOperatingIncome * (1 - $taxRate) / $assetChange))
Write-Output ('Operating cash flow less cash capex, TTM FY26 FY25 FY24 (USD millions): {0}' -f ((($results['Net cash from operations'] - $results['Cash capex']), ([decimal]$inputs.'Net cash from operations'[0] - [decimal]$inputs.'Cash capex'[0]), ([decimal]$inputs.'Net cash from operations'[1] - [decimal]$inputs.'Cash capex'[1]), ([decimal]$inputs.'Net cash from operations'[2] - [decimal]$inputs.'Cash capex'[2])) -join ', '))

