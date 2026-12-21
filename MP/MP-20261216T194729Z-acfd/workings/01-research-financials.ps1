# Source: MP FY2025 10-K and September 2026 10-Q, statements of operations and cash flows.
# Financial inputs in USD thousands. Positive capex and working capital mean investment.
$annual = [ordered]@{
    'Revenue' = @(224441, 203855, 253445)
    'Operating income' = @(-149374, -169426, -17719)
    'Net income' = @(-85874, -65424, 24307)
    'DDA' = @(89267, 78057, 55709)
    'Cash capex' = @(172375, 186418, 261897)
    'SBC expense' = @(30163, 23183, 25236)
    'Trade receivables cash effect' = @(4003, -8931, 23133)
    'Inventory cash effect' = @(-115019, -41537, -47099)
    'Prepaid and other assets cash effect' = @(-8959, -1676, -574)
    'AP and accrued liabilities cash effect' = @(9392, 1332, 11305)
    'Cash from operations' = @(-155755, 13349, 62699)
    'Capital grant cash' = @(24200, 96, 2800)
    'Development expense' = @(24208, 9307, 14932)
    'Start-up expense' = @(4286, 5684, 21330)
    'Equity method investment' = @(0, 0, 9673)
    'Return of equity investment' = @(9673, 0, 0)
    'PPA income' = @(51016, 0, 0)
    'Interest expense net of capitalization' = @(31481, 23010, 5254)
}
$interim = [ordered]@{
    'Revenue' = @(346794, 171756)
    'Operating income' = @(-78209, -145683)
    'Net income' = @(-48974, -95300)
    'DDA' = @(103647, 64658)
    'Cash capex' = @(420250, 109969)
    'SBC expense' = @(35663, 20591)
    'Trade receivables cash effect' = @(-49432, 5806)
    'Inventory cash effect' = @(-39282, -84068)
    'Prepaid and other assets cash effect' = @(-11845, -4690)
    'AP and accrued liabilities cash effect' = @(9850, 7057)
    'Cash from operations' = @(-7757, -108901)
    'Capital grant cash' = @(6500, 24200)
    'Development expense' = @(5084, 21996)
    'Start-up expense' = @(34469, 3150)
    'Equity method investment' = @(0, 0)
    'Return of equity investment' = @(0, 9673)
    'PPA income' = @(67962, 0)
    'Interest expense net of capitalization' = @(28958, 21595)
}
$wc = @('Trade receivables cash effect', 'Inventory cash effect', 'Prepaid and other assets cash effect', 'AP and accrued liabilities cash effect')
$common = [decimal]178267976
$rsu = [decimal]1668607
$psu = [decimal]484238
$notes = [decimal]39683215
$preferred = [decimal]13320013
$warrants = [decimal]11201659
$liquidity = [decimal]1337.911
$debtPrincipal = [decimal]862.8 + [decimal]150 + [decimal]30.34
$fy22 = [decimal]527.510
$fy22Ebit = [decimal]327.411
$buybackCash = [decimal]225.068
$repurchasedShares = [decimal]15.249782

if (([decimal]100 + [decimal]80 - [decimal]70) -ne [decimal]110) { throw 'LTM arithmetic check failed' }
$results = [ordered]@{}
foreach ($line in $annual.Keys) {
    $full = $annual[$line]
    $partial = $interim[$line]
    $ttm = [decimal]$full[0] + [decimal]$partial[0] - [decimal]$partial[1]
    $results[$line] = [decimal[]]@($ttm, $full[0], $full[1], $full[2])
}
$core = [decimal[]]@(0, 0, 0, 0)
foreach ($line in $wc) {
    for ($i = 0; $i -lt $core.Count; $i++) {
        $core[$i] -= $results[$line][$i]
    }
}
$results['Core working-capital investment'] = $core
'Line (USD m) | TTM | FY2025 | FY2024 | FY2023'
foreach ($line in $results.Keys) {
    $amounts = $results[$line] | ForEach-Object { '{0:F3}' -f ($_ / [decimal]1000) }
    "$line | $($amounts -join ' | ')"
}
$fullMargin = [decimal[]]@(
    ($fy22Ebit / $fy22),
    ($results['Operating income'][3] / $results['Revenue'][3]),
    ($results['Operating income'][2] / $results['Revenue'][2])
)
$averageMargin = ($fullMargin[0] + $fullMargin[1] + $fullMargin[2]) / [decimal]3
"FY22-FY24 operating margins: $($fullMargin | ForEach-Object { '{0:P2}' -f $_ }); average $('{0:P2}' -f $averageMargin)"
"Common plus awards: $($common + $rsu + $psu)"
"Gross fully converted shares: $($common + $rsu + $psu + $notes + $preferred + $warrants)"
"Debt principal in USD m: $debtPrincipal; cash plus short-term investments less debt: $($liquidity - $debtPrincipal)"
"TTM EBIT/net interest: $('{0:F2}' -f ($results['Operating income'][0] / $results['Interest expense net of capitalization'][0]))"
"TTM EBIT plus DDA/net interest: $('{0:F2}' -f (($results['Operating income'][0] + $results['DDA'][0]) / $results['Interest expense net of capitalization'][0]))"
"Cash spent per repurchased share: $('{0:F2}' -f ($buybackCash / $repurchasedShares))"
