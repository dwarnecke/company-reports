$ErrorActionPreference = 'Stop'

# Public post-results near-year estimates and the single-observation outer year.
$fiscalRevenue = @(478.58,493.62,549.40)
$fiscalNI = @(34.98,35.13,55.85)
$nineMonthRevenue = 353.104
$nineMonthNI = 29.832
# FY26 stub, FY27 year-end and FY28 year-end. Holiday earnings are more concentrated than sales.
$q4RevenueShare = @(.285,.300)
$q4NIShare = @(.45,.45)
$openingStubRevenueShare = .372
$openingStubNIShare = .33
$remainingQ4Share = @(.38,.40)

. (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') | Out-Null
$revenueTail = @((($fiscalRevenue[0] - $nineMonthRevenue) * $openingStubRevenueShare),
    ($fiscalRevenue[1] * $q4RevenueShare[0] * $remainingQ4Share[0]),
    ($fiscalRevenue[2] * $q4RevenueShare[1] * $remainingQ4Share[1]))
$niTail = @((($fiscalNI[0] - $nineMonthNI) * $openingStubNIShare),
    ($fiscalNI[1] * $q4NIShare[0] * $remainingQ4Share[0]),
    ($fiscalNI[2] * $q4NIShare[1] * $remainingQ4Share[1]))

$comparisonRows = for ($i = 0; $i -lt 2; $i++) {
    $weightedRevenue = 0.0; $weightedNI = 0.0
    foreach ($id in $finalRows.Keys) {
        $weightedRevenue += $researchProbabilities[$id] * $finalRows[$id][$i].Sales
        $weightedNI += $researchProbabilities[$id] * $finalRows[$id][$i].NI
    }
    $streetRevenue = $revenueTail[$i] + $fiscalRevenue[$i+1] - $revenueTail[$i+1]
    $streetNI = $niTail[$i] + $fiscalNI[$i+1] - $niTail[$i+1]
    '| {0} | Published estimates rebased{1} | {2:F2} | {3:F2} | {4:F2} |' -f ($i+1),$(if ($i -eq 1) { ' (single outer-year contributor)' }),$streetRevenue,$streetNI,($streetNI/$shares)
    '| {0} | Weighted model | {1:F2} | {2:F2} | {3:F2} |' -f ($i+1),$weightedRevenue,$weightedNI,($weightedNI/$shares)
    '| {0} | A, Workshop Recovery | {1:F2} | {2:F2} | {3:F2} |' -f ($i+1),$finalRows.A[$i].Sales,$finalRows.A[$i].NI,($finalRows.A[$i].NI/$shares)
}
$header = '| Period | Series | Revenue | Net income | EPS |'
$divider = '|---|---|---:|---:|---:|'
$header,$divider,$comparisonRows | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md')
$header; $divider; $comparisonRows
'Fallback P2 with FY28 fiscal revenue and earnings carried forward: {0:F2}, {1:F2}, {2:F2}' -f ($revenueTail[1]+$fiscalRevenue[1]*(1-$q4RevenueShare[1]*$remainingQ4Share[1])),($niTail[1]+$fiscalNI[1]*(1-$q4NIShare[1]*$remainingQ4Share[1])),(($niTail[1]+$fiscalNI[1]*(1-$q4NIShare[1]*$remainingQ4Share[1]))/$shares)

