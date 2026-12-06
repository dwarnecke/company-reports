$ErrorActionPreference = 'Stop'
$fx = [decimal]'6.6710'
$gaapSeptember = [decimal]19367598362
$listedSeptember = [decimal]19901959514
$listedNovember = [decimal]19916161114
$quarterWeightedBasic = [decimal]19127000000
$quarterWeightedDiluted = [decimal]19777000000
$interimWeightedNoteDilution = [decimal]532000000
$ratio = [decimal]8
$bankMaturities = @(28224,1453,4849,5420,26951,8777)
$bankSeptember = @(23250,66241)
$notesSeptember = @(114577,54298,8843)
$repurchases = @(@{Cost=7638; Shares=73000000}, @{Cost=2598; Shares=31333832})
$knownIssue = $listedNovember - $listedSeptember
$economicBasic = $gaapSeptember + $knownIssue
$totalDilution = $quarterWeightedDiluted - $quarterWeightedBasic
"September HKEX less GAAP: $($listedSeptember - $gaapSeptember) ordinary shares"
"November economic basic ADSs: $($economicBasic / $ratio)"
"November economic diluted ADSs: $(($economicBasic + $totalDilution) / $ratio)"
"Economic ADSs if convertibles treated as debt: $(($economicBasic + $totalDilution - $interimWeightedNoteDilution) / $ratio)"
"November HKEX-based diluted ADS sensitivity: $(($listedNovember + $totalDilution) / $ratio)"
"Bank maturity buckets, March, USD bn: $((($bankMaturities | ForEach-Object { '{0:F2}' -f ([decimal]$_ / $fx / 1000) }) -join ' | '))"
$debt = [decimal]0
foreach ($balance in ($bankSeptember + $notesSeptember)) { $debt += $balance }
"September debt, USD bn: {0:F2}" -f ($debt / $fx / 1000)
foreach ($repurchase in $repurchases) {
    "Average USD/ADS on accounting cash basis: {0:F2}" -f ([decimal]$repurchase.Cost * 1000000 / $fx / ($repurchase.Shares / $ratio))
}
