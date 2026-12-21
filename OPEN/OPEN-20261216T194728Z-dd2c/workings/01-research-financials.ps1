$lines = [ordered]@{
    'Revenue'                  = @(4371, 2625, 3635, 5153, 6946, 15567, 8021, 2583)
    'Gross profit'             = @(350, 196, 293, 433, 487, 667, 730, 220)
    'Operating income'         = @(-287, -490, -137, -320, -386, -931, -568, -186)
    'Net income'               = @(-1300, -553, -204, -392, -275, -1353, -662, -253)
    'Depreciation and amort.'  = @(44, 24, 33, 48, 65, 83, 47, 39)
    'Cash capital expenditure' = @(12, 13, 9, 25, 37, 37, 33, 17)
    'SBC expensed'             = @(159, 347, 54, 114, 126, 171, 536, 38)
    'SBC capitalized'          = @(4, 6, 3, 15, 23, 16, 12, 0)
    'Inventory cash impact'    = @(1172, -1703, 1054, -449, 2613, 896, -5656, 834)
    'Escrow cash impact'       = @(2, -10, -3, 3, 21, 54, -83, 12)
    'Other assets cash impact' = @(-9, 38, -15, -10, -19, 37, -52, 3)
    'Accruals cash impact'     = @(-7, -26, 4, 31, -38, -25, 76, -4)
    'Cash acquisitions'        = @(0, 10, 0, 0, 0, 10, 33, 0)
    'Private investments'      = @(6, 5, 6, 0, 0, 25, 15, 0)
    'Inventory write-downs'   = @(57, 76, 48, 57, 65, 737, 56, 8)
    'Operating cash flow'      = @(1049, -1796, 979, -595, 2344, 730, -5794, 682)
    'Interest expense'         = @(131, 90, 103, 133, 211, 385, 143, 68)
    'Debt gains (losses)'      = @(-924, -1, 9, -2, 216, -25, 0, -11)
}
$shareBasic = [decimal]930238919
$shareRsu = [decimal]110943804 + 26132159
$quarterOrdinaryRsus = [decimal]27591000
$quarterMarketRsus = [decimal]107602000
$shareOptions = [decimal]2822681
$sharePublicWarrants = [decimal]0 # September warrants expired November 20, 2026.
$shareZillowWarrants = [decimal]6000000
$shareConvertibleReserve = [decimal]177126957
$shareRepurchases = [decimal]45272209
$buybackCost = [decimal]161000000
$assetBackedPrincipal = [decimal]2367
$assetBackedCapacity = [decimal]7450
$convertiblePrincipal = [decimal]712
$unrestrictedCash = [decimal]910
$q3Units = [decimal]2728
$q3UnitLines = [ordered]@{ Revenue = 1022; COGS = 984; Gross = 38; Contribution = 34; 'Interest, all sources' = 38 }

# Input order is FY25, 9M26, 9M25, FY24, FY23, FY22, FY21, FY20.
function Get-Trailing([decimal[]]$Values) {
    return ($Values[0] + $Values[1] - $Values[2])
}

if ((Get-Trailing @(10.5, 8.25, 4.75)) -ne [decimal]14) {
    throw 'Known trailing calculation failed.'
}
'Known trailing calculation: 10.5 + 8.25 - 4.75 = 14.'

$lines['Working capital investment'] = @(for ($period = 0; $period -lt 8; $period++) {
    -([decimal]$lines['Inventory cash impact'][$period] + $lines['Escrow cash impact'][$period] + $lines['Other assets cash impact'][$period] + $lines['Accruals cash impact'][$period])
})
$lines['Inventory investment'] = @($lines['Inventory cash impact'] | ForEach-Object { -[decimal]$_ })
'Metric | TTM | FY25 | FY24 | FY23 | FY22 | FY21 | FY20'
foreach ($name in $lines.Keys) {
    $row = $lines[$name]
    "$name | $(Get-Trailing $row) | $($row[0]) | $($row[3..7] -join ' | ')"
}

'Operating margins, FY20 to FY25 and TTM:'
foreach ($period in @(7, 6, 5, 4, 3, 0)) {
    '{0:P2}' -f ([decimal]$lines['Operating income'][$period] / [decimal]$lines['Revenue'][$period])
}
'TTM operating margin: {0:P2}' -f ((Get-Trailing $lines['Operating income']) / (Get-Trailing $lines['Revenue']))
'2021-25 cycle operating margin, total EBIT divided by total revenue: {0:P2}' -f ((-568d - 931d - 386d - 320d - 287d) / (8021d + 15567d + 6946d + 5153d + 4371d))
'TTM GAAP EBIT interest coverage: {0:N2}x' -f ((Get-Trailing $lines['Operating income']) / (Get-Trailing $lines['Interest expense']))
'TTM net loss excluding debt extinguishment: {0}' -f ((Get-Trailing $lines['Net income']) - (Get-Trailing $lines['Debt gains (losses)']))
'Headline inventory debt capacity, unused: {0}' -f ($assetBackedCapacity - $assetBackedPrincipal)
'Total consolidated debt principal: {0}' -f ($assetBackedPrincipal + $convertiblePrincipal)
'Consolidated debt net of unrestricted cash: {0}' -f ($assetBackedPrincipal + $convertiblePrincipal - $unrestrictedCash)
'Buyback all-in per share: {0:N2}' -f ($buybackCost / $shareRepurchases)
'Basic plus RSUs: {0:N0}' -f ($shareBasic + $shareRsu)
'Basic plus disclosed September ordinary RSUs, before reconciliation of movements: {0:N0}' -f ($shareBasic + $quarterOrdinaryRsus)
'Quarterly regular and market RSUs less prospectus September RSUs: {0:N0}' -f ($quarterOrdinaryRsus + $quarterMarketRsus - 110943804d)
'Gross granted/reserved potential shares: {0:N0}' -f ($shareBasic + $shareRsu + $shareOptions + $sharePublicWarrants + $shareZillowWarrants + $shareConvertibleReserve)
'Q3 per home, blended including services:'
foreach ($name in $q3UnitLines.Keys) {
    '{0}: ${1:N0}' -f $name, ([decimal]$q3UnitLines[$name] * 1000000d / $q3Units)
}
