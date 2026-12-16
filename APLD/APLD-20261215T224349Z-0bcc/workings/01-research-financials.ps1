$ErrorActionPreference = 'Stop'

# SEC statements of operations and cash flows, in USD thousands.
# Columns are FY26, FY25, FY24, Q1 FY27 and Q1 FY26.
$financials = [ordered]@{
    'Revenue'                 = @(611311,228569,165575,341875,80934)
    'Operating income'        = @(-236462,-72175,-98338,-62379,-9762)
    'Net income'              = @(-184339,-231065,-149671,-184055,-16926)
    'Continuing net income'   = @(-183319,-231065,-149671,-168001,-16926)
    'Common net income'       = @(-250263,-233680,-149274,-237082,-18502)
    'D&A'                     = @(67387,97945,79360,41912,4152)
    'Cash capital purchases'  = @(2865765,681603,141809,2074698,249914)
    'SBC'                     = @(220135,22704,17362,66499,15465)
    'Corporate investments'   = @(17000,4873,391,8181,0)
    'Related party lending'   = @(58632,0,0,0,0)
    'Finance lease prepay'    = @(0,6178,50089,0,0)
    'Finance ROU acquired'    = @(25214,113674,227047,0,3966)
    'Cash from operations'    = @(89685,-115402,13794,63921,-81531)
    'Cash interest paid'      = @(263402,62712,17782,242852,9039)
}
# Cash-flow signed changes to current operating items excluding lease and other assets.
$workingCapital = @{
    Receivables       = @(-49268,-2934,-3765,-56977,-29525)
    PrepaidAndOther   = @(-36164,-8309,899,-47786,-6962)
    CustomerDeposits  = @(627,2306,-8770,107,627)
    RelatedDeposits   = @(0,-1549,-2261,0,0)
    DeferredRevenue   = @(947,-34080,-9494,34480,-2316)
    RelatedDeferred   = @(0,-1692,168,0,0)
    Payables          = @(-1182,-78256,41840,-7981,-77784)
    AccruedLiability  = @(106223,-12127,21601,106701,28684)
    DueToCustomer     = @(5258,-8195,13002,1383,-1753)
    OtherCurrent      = @(0,0,0,1886,0)
}
if (([decimal]100 + [decimal]12 - [decimal]7) -ne [decimal]105) { throw 'Trailing calculation failed' }

$investment = @(for ($column = 0; $column -lt 5; $column++) {
    [decimal]$sum = 0
    foreach ($row in $workingCapital.Values) {
        $sum -= [decimal]$row[$column]
    }
    $sum
})
$financials['Operating WC investment'] = $investment
foreach ($line in $financials.GetEnumerator()) {
    $amounts = $line.Value
    $trailing = [decimal]$amounts[0] + [decimal]$amounts[3] - [decimal]$amounts[4]
    '{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $line.Key,($trailing/1000),([decimal]$amounts[0]/1000),([decimal]$amounts[1]/1000),([decimal]$amounts[2]/1000)
}
