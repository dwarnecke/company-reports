$ErrorActionPreference = 'Stop'

# Rocket Lab September 2026 Form 10-Q cover, balance sheet and Notes 11-13, 17.
# Dollar amounts are in USD millions except the merger cash price per share.
[decimal]$common = 632020915
[decimal]$forwardCollateral = 7451200
[decimal]$participatingPreferred = 40951250
[decimal]$optionsAndRSUs = 11169834
[decimal]$convertibleShares = 255585
[decimal]$cash = '4447.665'
[decimal]$currentSecurities = '160.290'
[decimal]$noncurrentSecurities = '95.894'
[decimal]$notesFace = '1.310'
[decimal]$otherDebtCarryingValue = '1.716'

# Iridium September 2026 Form 10-Q cover, financial statements and Note 5.
# Merger terms from Rocket Lab September 2026 Form 10-Q Note 1.
[decimal]$iridiumCommon = 106158479
[decimal]$cashPerTargetShare = 27
[decimal]$exchangeRatioMin = '0.2400'
[decimal]$exchangeRatioMax = '0.4000'
[decimal]$iridiumTermLoansBeforeDiscount = '2109.5'
[decimal]$iridiumRevolver = '50.0'
$iridiumHistory = [ordered]@{
    Revenue = [decimal[]]@(871659, 690027, 658719)
    OperatingIncome = [decimal[]]@(235980, 116339, 180731)
    NetIncome = [decimal[]]@(114372, 138169, 89507)
    DA = [decimal[]]@(210207, 169698, 157479)
    OperatingCash = [decimal[]]@(400073, 281706, 291478)
    Capex = [decimal[]]@(100280, 79238, 66791)
}

[decimal]$participatingCommon = $common + $forwardCollateral + $participatingPreferred
[decimal]$dilutedWithoutNotes = $participatingCommon + $optionsAndRSUs
[decimal]$dilutedWithNotes = $dilutedWithoutNotes + $convertibleShares
[decimal]$liquidAssets = $cash + $currentSecurities + $noncurrentSecurities
[decimal]$debt = $notesFace + $otherDebtCarryingValue
[decimal]$mergerCash = $iridiumCommon * $cashPerTargetShare / 1000000
[decimal]$minMergerShares = $iridiumCommon * $exchangeRatioMin
[decimal]$maxMergerShares = $iridiumCommon * $exchangeRatioMax

'Participating common equivalents: {0:N0}' -f $participatingCommon
'Gross diluted shares, cash settlement of notes: {0:N0}' -f $dilutedWithoutNotes
'Gross diluted shares, if-converted notes: {0:N0}' -f $dilutedWithNotes
'Cash and marketable securities, USDm: {0:N3}' -f $liquidAssets
'Standalone debt before leases, USDm: {0:N3}' -f $debt
'Standalone liquid assets less debt before leases, USDm: {0:N3}' -f ($liquidAssets - $debt)
'Merger cash for reported Iridium common shares only, USDm: {0:N3}' -f $mergerCash
'Merger common shares at the collar limits: {0:N0} to {1:N0}' -f $minMergerShares, $maxMergerShares
'Rocket Lab September liquid assets less common cash consideration only, USDm: {0:N3}' -f ($liquidAssets - $mergerCash)
'Iridium gross debt before leases with drawn revolver, USDm: {0:N1}' -f ($iridiumTermLoansBeforeDiscount + $iridiumRevolver)
foreach ($item in $iridiumHistory.GetEnumerator()) {
    $periods = $item.Value
    [decimal]$ttm = ($periods[0] + $periods[1] - $periods[2]) / 1000
    'Iridium trailing {0}, USDm: {1:N3}' -f $item.Key, $ttm
}

