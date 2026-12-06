$ErrorActionPreference = 'Stop'

# USD millions. Annual columns are FY25, FY24, FY23. Half-years are H1 FY26, H1 FY25.
# LULU FY25 Form 10-K, pp. 45, 47; Q2 FY26 Form 10-Q, pp. 4, 7.
$flows = [ordered]@{
    Revenue = @(11102.600d, 10588.126d, 9619.278d, 4887.234d, 4895.879d)
    GrossProfit = @(6284.132d, 6270.811d, 5609.405d, 2800.696d, 2860.328d)
    EBIT = @(2210.615d, 2505.697d, 2132.676d, 730.599d, 962.439d)
    NetIncome = @(1579.183d, 1814.616d, 1550.190d, 524.271d, 685.477d)
    DepreciationAmortization = @(496.228d, 446.524d, 379.384d, 277.667d, 234.244d)
    Capex = @(680.802d, 689.232d, 651.865d, 277.056d, 330.161d)
    SBC = @(62.203d, 90.011d, 93.560d, 50.275d, 21.247d)
    AcquisitionNetCash = @(0d, 154.146d, 0d, 0d, 0d)
    OtherInvestingOutflow = @(8.521d, 5.009d, 0.658d, 1.939d, 3.250d)
    OperatingCashFlow = @(1602.477d, 2272.713d, 2296.164d, 589.278d, 209.722d)
    Repurchases = @(1178.349d, 1636.879d, 558.652d, 695.105d, 715.672d)
}

# Cash-flow signs. Rows are receivables, inventory, operating prepaids, payables,
# accruals, accrued compensation, and gift-cards. Excludes income tax, leases and
# mixed noncurrent balances. Other current assets may include nontrade items.
$workingCapitalChanges = @(
    @(-65.755d,-188.710d,47.779d,45.856d,98.421d,-24.737d,41.253d),
    @(1.626d,-156.085d,-71.789d,-57.044d,193.139d,-112.110d,42.410d),
    @(6.580d,66.584d,40.587d,177.367d,-71.734d,70.327d,84.315d),
    @(20.370d,-14.350d,16.308d,21.715d,-72.446d,-63.487d,-37.628d),
    @(-15.929d,-237.903d,69.037d,91.154d,-131.640d,-61.249d,-59.616d)
)

$tariffRefund = 134.5d
$refundPerDilutedShareAfterTax = 0.86d
$quarterAverageDilutedShares = 112.919d
$augCommonShares = 105594064d
$augExchangeableShares = 5115961d
$quarterIncrementalAwards = 21000d
$annualBuybackShares = @(4.964d,5.147d,1.482d)
$h1BuybackShares = 4.918d
$postQuarterBuybackCash = 118.8d
$postQuarterBuybackShares = 1.0d
$segmentsFY25 = @(7847.044d,1754.799d,1500.757d)
$segmentsFY24 = @(7928.156d,1361.337d,1298.633d)
$segmentEBIT25 = @(2560.658d,701.123d,345.901d,-1397.067d)
$segmentsH126 = @(3237.982d,885.490d,763.762d)
$segmentsH125 = @(3432.775d,760.999d,702.105d)
$cloudGrossBalances = @(513.713d,385.441d)
$cloudNetBalances = @(192.031d,161.759d)
$cash = 1389.737d
$availableCommittedCredit = 593.727d
$storeRevenue = 5049.744d
$startStores = 767d
$endStores = 811d
$apparelCurrentSales = 6995.365d + 2663.986d
$planTarget = 12500d
$companyCurrentRange = @(10350d,10500d)

function Get-Trailing([decimal[]] $Values) {
    return $Values[0] + $Values[3] - $Values[4]
}

if ((Get-Trailing @(100d,80d,60d,25d,20d)) -ne 105d -or (0.1d + 0.2d) -ne 0.3d) {
    throw 'Known decimal calculation failed.'
}
Write-Output 'Known calculation passed: 100 + 25 - 20 = 105, and 0.1 + 0.2 = 0.3.'

$flows.WorkingCapitalInvestment = @(
    foreach ($period in $workingCapitalChanges) {
        $change = 0d
        foreach ($item in $period) { $change += $item }
        -$change
    }
)

'Line | TTM | FY25 | FY24 | FY23 | H1 FY26 | H1 FY25'
foreach ($line in $flows.Keys) {
    $periods = $flows[$line]
    "$line | $(Get-Trailing $periods) | $($periods -join ' | ')"
}
$revenueTTM = Get-Trailing $flows.Revenue
$ebitTTM = Get-Trailing $flows.EBIT
$netIncomeTTM = Get-Trailing $flows.NetIncome
$earningsAdjustedForRefund = $netIncomeTTM - $refundPerDilutedShareAfterTax * $quarterAverageDilutedShares
"Refund-adjusted TTM EBIT: $($ebitTTM - $tariffRefund)"
"TTM EBIT margins reported and ex refund: $([decimal]::Round(100d * $ebitTTM / $revenueTTM, 2))% and $([decimal]::Round(100d * ($ebitTTM - $tariffRefund) / $revenueTTM, 2))%"
"Refund-adjusted TTM net income (approximate): $([decimal]::Round($earningsAdjustedForRefund, 1))"
"TTM gross margin ex refund: $([decimal]::Round(100d * ((Get-Trailing $flows.GrossProfit) - $tariffRefund) / $revenueTTM, 2))%"
"TTM cash flow from operations less capex: $((Get-Trailing $flows.OperatingCashFlow) - (Get-Trailing $flows.Capex))"
for ($i = 0; $i -lt 3; $i++) {
    $segmentTTM = $segmentsFY25[$i] + $segmentsH126[$i] - $segmentsH125[$i]
    $segmentMargin = [decimal]::Round(100d * $segmentEBIT25[$i] / $segmentsFY25[$i], 2)
    $buybackPrice = [decimal]::Round($flows.Repurchases[$i] / $annualBuybackShares[$i], 0)
    "Segment $i TTM revenue $segmentTTM and FY25 margin $segmentMargin%, FY index $i average all-in buyback price $buybackPrice dollars"
}
"H1 FY26 and post-quarter average all-in repurchase prices: $([decimal]::Round($flows.Repurchases[3] / $h1BuybackShares, 0)) and $([decimal]::Round($postQuarterBuybackCash / $postQuarterBuybackShares, 0)) dollars"
"Latest filed economic basic shares: $($augCommonShares + $augExchangeableShares)"
"Latest diluted point-in-time proxy: $($augCommonShares + $augExchangeableShares + $quarterIncrementalAwards)"
"Gross and net cloud balance movement: $($cloudGrossBalances[0] - $cloudGrossBalances[1]) and $($cloudNetBalances[0] - $cloudNetBalances[1])"
"Latest cash plus committed borrowing capacity: $($cash + $availableCommittedCredit)"
"FY25 average stores (simple beginning/end) and net store sales per average store: $(($startStores + $endStores) / 2d), $([decimal]::Round($storeRevenue / (($startStores + $endStores) / 2d), 2)) million"
"FY25 apparel share: $([decimal]::Round(100d*$apparelCurrentSales/$flows.Revenue[0], 2))%"
"Shortfall vs 2022 plan at the September management range: $([decimal]::Round(100d*(1d - $companyCurrentRange[0]/$planTarget),1))% to $([decimal]::Round(100d*(1d - $companyCurrentRange[1]/$planTarget),1))%"
