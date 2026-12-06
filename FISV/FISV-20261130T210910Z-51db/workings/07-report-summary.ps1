$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Reviewed outcome table, USD per Nasdaq common share.
$outcomes = @(
    @{ Name='Franchise Repair'; Probability=[decimal]'.40'; Value=[decimal]'93.64' }
    @{ Name='Workflow Adoption'; Probability=[decimal]'.20'; Value=[decimal]'111.94' }
    @{ Name='Merchant Commoditization'; Probability=[decimal]'.20'; Value=[decimal]'65.19' }
    @{ Name='Core Displacement'; Probability=[decimal]'.15'; Value=[decimal]'51.94' }
    @{ Name='Financing Restructuring'; Probability=[decimal]'.05'; Value=[decimal]'0.00' }
)
# Fiserv FY2025 Form 10-K, Note 19. USD millions.
[decimal]$consolidatedRevenue = 21193
$segments = @(
    @{ Name='Merchant Solutions'; Sales=[decimal]10140; PriorSales=[decimal]9631; EBIT=[decimal]3502 }
    @{ Name='Financial Solutions'; Sales=[decimal]9664; PriorSales=[decimal]9477; EBIT=[decimal]4380 }
)
[decimal]$corporateRevenue = 1389
[decimal]$corporateLoss = -2064
# Discount inputs from Treasury November 30 and Damodaran November 1.
[decimal]$parYield = [decimal]'.0493'
[decimal]$equityPremium = [decimal]'.0441'
[decimal]$marketRate = [decimal]'.090' # Judgment set before fetching the closing price.
# September 2026 10-Q, balances and reclassifications as reviewed.
[decimal]$debt = 26521
[decimal]$investedCapital = 47680
# Stock Analysis, S&P Global Market Intelligence, November 30 regular-session close.
[decimal]$quote = [decimal]'58.59'
$quoteDate = [datetime]'2026-11-30'

[decimal]$check = 1
foreach ($year in 1..2) { $check *= [decimal]'1.10' }
if (121 / $check -ne 100) { throw 'Known discount calculation failed.' }

[decimal]$probabilitySum = 0
[decimal]$fairValue = 0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
}
if ($probabilitySum -ne 1 -or [decimal]::Round($fairValue,2) -ne [decimal]'80.67') {
    throw 'The reviewed outcome table does not reconcile.'
}
$sorted = @($outcomes | Sort-Object -Property { $_.Value })
if (!(($quote -ge $sorted[0].Value) -and ($quote -le $sorted[-1].Value))) { throw 'Quote outside outcome range.' }
[decimal]$segmentRevenueCheck = $corporateRevenue
foreach ($segment in $segments) {
    $segmentRevenueCheck += $segment.Sales
    [decimal]$share = 100 * $segment.Sales / $consolidatedRevenue
    [decimal]$growth = 100 * ($segment.Sales / $segment.PriorSales - 1)
    [decimal]$margin = 100 * $segment.EBIT / $segment.Sales
    '{0} | revenue share {1:F1}% | revenue growth {2:F1}% | EBIT {3:F2} billion | operating margin {4:F1}%' -f $segment.Name,$share,$growth,($segment.EBIT / 1000),$margin
}
if ($segmentRevenueCheck -ne $consolidatedRevenue) { throw 'Segment revenue does not equal consolidated revenue.' }
'Corporate and Other operating loss: {0:F2} billion' -f ($corporateLoss / 1000)
'Discount rate: {0:F2}% | market rate: {1:F1}% | debt share: {2:F1}%' -f (100 * ($parYield + $equityPremium)),(100 * $marketRate),(100 * $debt / $investedCapital)
'Weighted fair value from the review table: {0:F4} | report display: {0:F0}' -f $fairValue
'Close {0:yyyy-MM-dd}: {1:F2} | report display: {1:F0} | range {2:F2} to {3:F0}' -f $quoteDate,$quote,$sorted[0].Value,$sorted[-1].Value
