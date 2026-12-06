$ErrorActionPreference = 'Stop'

# CNY benchmark quoted in yuan per dollar. Source figures are CNY millions.
$CnyPerUsd = [decimal]6.7080
$MainlandRevenueFy25 = [decimal]662119
$GroupRevenueFy25 = [decimal]751766
$Q3CapexReported = @([decimal]81433, [decimal]12983)
$Q3CapexCash = @([decimal]65100, [decimal]20000)
$Q3SegmentRevenue = @([decimal]98326, [decimal]43049, [decimal]63655)
$Q3SegmentGrossProfit = @([decimal]63017, [decimal]22578, [decimal]31551)
$PaymentsThroughputCnyMillions = [decimal]85280000

# Rounded Tencent liquidity disclosures, Q4 2025 then Q1-Q3 2026.
$QuarterCashCapex = @([decimal]22400, [decimal]37000, [decimal]59300, [decimal]65100)
$QuarterMediaPayments = @([decimal]8100, [decimal]5900, [decimal]5000, [decimal]4600)
$QuarterLeasePayments = @([decimal]2000, [decimal]1800, [decimal]2200, [decimal]2000)

if (([decimal]67.08 / $CnyPerUsd) -ne [decimal]10) { throw 'FX check failed.' }
'Mainland share of FY2025 revenue: {0:P2}' -f ($MainlandRevenueFy25 / $GroupRevenueFy25)
'Reported capex growth, Q3 2026: {0:P2}' -f ($Q3CapexReported[0] / $Q3CapexReported[1] - [decimal]1)
'Cash capex growth, Q3 2026: {0:P2}' -f ($Q3CapexCash[0] / $Q3CapexCash[1] - [decimal]1)
'Q3 2025 cash capex: USD {0:N3}bn' -f ($Q3CapexCash[1] / $CnyPerUsd / [decimal]1000)
'Q3 2025 reported capex: USD {0:N3}bn' -f ($Q3CapexReported[1] / $CnyPerUsd / [decimal]1000)
$SegmentNames = @('VAS', 'Marketing Services', 'FinTech and Business Services')
for ($i = 0; $i -lt $SegmentNames.Count; $i++) {
    '{0} Q3 2026 gross margin: {1:P2}' -f $SegmentNames[$i], ($Q3SegmentGrossProfit[$i] / $Q3SegmentRevenue[$i])
}
'Q3 2025 China non-bank payments throughput: USD {0:N3}tn' -f ($PaymentsThroughputCnyMillions / $CnyPerUsd / [decimal]1000000)

$CashRows = [ordered]@{
    'LTM cash capex' = $QuarterCashCapex
    'LTM media content payments' = $QuarterMediaPayments
    'LTM lease payments' = $QuarterLeasePayments
}
foreach ($row in $CashRows.GetEnumerator()) {
    $sum = [decimal]0
    foreach ($value in $row.Value) { $sum += $value }
    '{0}: USD {1:N3}bn (CNY {2:N0}m)' -f $row.Key, ($sum / $CnyPerUsd / [decimal]1000), $sum
}
