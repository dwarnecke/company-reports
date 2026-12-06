$ErrorActionPreference = 'Stop'

# Inputs in USD millions, in order FY25, FY24, FY23, 9M26, 9M25.
# 2025 Form 20-F statements of profit or loss and cash flows, and November 2026 Form 6-K interim statements pp. 3 and 8.
$filingRows = [ordered]@{
    'Revenue' = @(3509, 2811, 2276, 3063, 2427)
    'Operating income' = @(-230, -121, -323, -9, -218)
    'Net income, consolidated' = @(-273, 21, -244, -55, -246)
    'Net income, common parent' = @(-294, 3, -249, -72, -247)
    'Transaction and service revenue' = @(2500, 2136, 1768, 2061, 1757)
    'Interest income' = @(937, 675, 508, 823, 670)
    'Reported gain on consumer receivables' = @(73, 0, 0, 179, 0)
    'Processing and servicing expense' = @(809, 596, 541, 754, 559)
    'Credit loss provision, income statement' = @(794, 495, 353, 579, 545)
    'Funding cost' = @(667, 503, 297, 524, 457)
    'D&A and impairments, dedicated P&L line' = @(55, 82, 128, 20, 50)
    'D&A and impairments, cash-flow add-back' = @(125, 189, 227, 64, 102)
    'Share-based payments, cash-flow add-back' = @(157, 92, 43, 120, 124)
    'Tangible capex' = @(3, 1, 1, 1, 1)
    'Cash intangible additions' = @(27, 44, 84, 25, 21)
    'Settlement/trade receivables, cash movement' = @(-32, 197, -172, -141, -32)
    'Other assets/liabilities, cash movement' = @(-140, -77, 355, 212, -150)
    'Consumer receivables at amortized cost, cash movement' = @(-2787, -1373, -1552, -10, -1962)
    'FVOCI consumer receivables, cash movement' = @(-378, 0, 0, -930, 0)
    'FVTPL consumer receivables, cash movement' = @(-413, -2, 0, 170, 0)
    'Consumer deposits, cash movement' = @(2148, 820, 1516, 700, 3189)
    'Cash flow from operations' = @(-1032, 587, 808, -383, 2006)
    'Divestment proceeds net of cash disposed' = @(0, 188, 0, 0, 0)
    'Lease principal payments' = @(20, 25, 42, 15, 14)
}
# Historical KPI detail and rounded Q3 financial lines.
$grossVolumeMillions = @(127862, 105015, 92465)
$ttmQuarterVolumeMillions = @(38698, 33691, 36649, 36053)
$q3Lines = [ordered]@{ Volume = 36053; Revenue = 1009; Processing = 255; Provision = 201; Funding = 182; TransactionMargin = 371; Income = -53 }
$q3ActiveConsumersMillions = [decimal]122
$dailyPurchasesFy25Millions = [decimal]3.4
$daysFy25 = 365
$totalDepreciationFy25 = [decimal]18
$totalDepreciationFy24 = [decimal]24
$totalAmortizationFy25 = [decimal]88
$totalAmortizationFy24 = [decimal]110
$filingRows['Indicative non-loan working-capital investment'] = foreach ($index in 0..4) {
    -([decimal]$filingRows['Settlement/trade receivables, cash movement'][$index] +
        [decimal]$filingRows['Other assets/liabilities, cash movement'][$index])
}
$filingRows['Consumer receivables cash investment'] = foreach ($index in 0..4) {
    -([decimal]$filingRows['Consumer receivables at amortized cost, cash movement'][$index] +
        [decimal]$filingRows['FVOCI consumer receivables, cash movement'][$index] +
        [decimal]$filingRows['FVTPL consumer receivables, cash movement'][$index])
}
$filingRows['Tangible and intangible cash capex'] = foreach ($index in 0..4) {
    [decimal]$filingRows['Tangible capex'][$index] + [decimal]$filingRows['Cash intangible additions'][$index]
}
$filingRows['Transaction margin dollars from rounded IFRS inputs'] = foreach ($index in 0..4) {
    [decimal]$filingRows['Revenue'][$index] - [decimal]$filingRows['Processing and servicing expense'][$index] -
        [decimal]$filingRows['Credit loss provision, income statement'][$index] - [decimal]$filingRows['Funding cost'][$index]
}

$known = [decimal]110 + [decimal]85 - [decimal]80
if ($known -ne [decimal]115) { throw 'Trailing period arithmetic check failed.' }

$rows = foreach ($entry in $filingRows.GetEnumerator()) {
    $annual = [decimal]$entry.Value[0]
    $currentYtd = [decimal]$entry.Value[3]
    $priorYtd = [decimal]$entry.Value[4]
    [pscustomobject]@{
        Line = $entry.Key
        TTM = $annual + $currentYtd - $priorYtd
        FY25 = $annual
        FY24 = [decimal]$entry.Value[1]
        FY23 = [decimal]$entry.Value[2]
        '9M26' = $currentYtd
        '9M25' = $priorYtd
    }
}
$rows | Format-Table -AutoSize

$ttmVolume = [decimal]0
foreach ($quarterVolume in $ttmQuarterVolumeMillions) { $ttmVolume += [decimal]$quarterVolume }
$fy25Purchases = $dailyPurchasesFy25Millions * $daysFy25
[pscustomobject]@{
    TTMGrossVolumeUSDm = $ttmVolume
    FY25RevenuePerPurchaseUSD = [decimal]::Round(([decimal]3509 / $fy25Purchases), 2)
    FY25TransactionMarginPerPurchaseUSD = [decimal]::Round(([decimal]1238 / $fy25Purchases), 2)
    Q3RevenuePer100Volume = [decimal]::Round(([decimal]$q3Lines.Revenue / $q3Lines.Volume * 100), 2)
    Q3ProcessingPer100Volume = [decimal]::Round(([decimal]$q3Lines.Processing / $q3Lines.Volume * 100), 2)
    Q3ProvisionPer100Volume = [decimal]::Round(([decimal]$q3Lines.Provision / $q3Lines.Volume * 100), 2)
    Q3FundingPer100Volume = [decimal]::Round(([decimal]$q3Lines.Funding / $q3Lines.Volume * 100), 2)
    Q3TransactionMarginPer100Volume = [decimal]::Round(([decimal]$q3Lines.TransactionMargin / $q3Lines.Volume * 100), 2)
    FY25PureDAFromAssetNotes = $totalDepreciationFy25 + $totalAmortizationFy25
    FY24PureDAFromAssetNotes = $totalDepreciationFy24 + $totalAmortizationFy24
    TTMRevenuePerEndingActiveConsumerUSD = [decimal]::Round(([decimal]4145 / $q3ActiveConsumersMillions), 2)
} | Format-List
