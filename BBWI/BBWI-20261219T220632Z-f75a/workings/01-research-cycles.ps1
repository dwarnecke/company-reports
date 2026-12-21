# USD millions. Limited Brands BBW segment Notes 21 (2009 Form 10-K) / 2010 segment note.
$recessionYears = @('2007','2008','2009','2010')
$recessionSales = @([decimal]2494, 2374, 2383, 2515)
$recessionEBIT = @([decimal]302, 215, 358, 464)
$recessionDA = @([decimal]59, 66, 58, 55)
$recessionCapex = @([decimal]112, 92, 24, 39)
# BBWI continuing operations, FY21 and FY22 10-K, statement of income and spin-off note.
$pandemicYears = @('2019','2020','2021')
$pandemicSales = @([decimal]5405, 6434, 7882)
$pandemicEBIT = @([decimal]1040, 1604, 2009)
$combinedCapex = @([decimal]458, 228, 270)
$discontinuedCapex = @([decimal]225, 127, 66)
$combinedSBC = @([decimal]87, 50, 46)
$discontinuedSBC = @([decimal]38, 25, 15)
$cosmeticsTrough = [decimal]35.5
$cosmeticsDecline = [decimal]0.008
if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne 121) { throw 'Decimal check failed' }
$recessionMargins = [decimal]0
for ($i=0; $i -lt $recessionYears.Count; $i++) {
    $margin = 100 * $recessionEBIT[$i] / $recessionSales[$i]
    if ($i -lt 3) { $recessionMargins += $margin }
    [pscustomobject]@{ Year=$recessionYears[$i]; Revenue=$recessionSales[$i]; EBIT=$recessionEBIT[$i]; EBITMarginPct=[decimal]::Round($margin, 2); Capex=$recessionCapex[$i]; DA=$recessionDA[$i] }
}
$recessionDecline = 100 * ($recessionSales[1] / $recessionSales[0] - 1)
Write-Output "FY07–09 BBW mean margin: $([decimal]::Round($recessionMargins / 3,2))%. Sales decline FY07–08: $([decimal]::Round($recessionDecline,2))%. Implied 2008 Kline industry revenue (USD bn): $([decimal]::Round($cosmeticsTrough / (1 - $cosmeticsDecline),2))."
$pandemicMargins = [decimal]0
$pandemicResults = for ($i=0; $i -lt $pandemicYears.Count; $i++) {
    $margin = 100 * $pandemicEBIT[$i] / $pandemicSales[$i]
    $pandemicMargins += $margin
    [pscustomobject]@{ Year=$pandemicYears[$i]; Revenue=$pandemicSales[$i]; EBIT=$pandemicEBIT[$i]; EBITMarginPct=[decimal]::Round($margin,2); Capex=$combinedCapex[$i]-$discontinuedCapex[$i]; SBC=$combinedSBC[$i]-$discontinuedSBC[$i] }
}
$pandemicResults | Format-Table -AutoSize
Write-Output "FY19–21 continuing-operations mean margin: $([decimal]::Round($pandemicMargins / 3,2))%."
