# Adobe FY2025 10-K Item 8 and Q3 FY2026 10-Q Item 1. USD millions except shares.
$inputs = [ordered]@{
    'FY2023' = @{ Revenue=19409; EBIT=6650; NetIncome=5428; DA=872; Capex=360; SBC=1718; Acquisitions=0; OtherInvesting=53; RD=3473; CFO=7302; Interest=113; OperatingChanges=@(-159,-818,-49,146,536); BuybackCash=4400; SharesDelivered=11.5 }
    'FY2024' = @{ Revenue=21505; EBIT=6741; NetIncome=5560; DA=857; Capex=183; SBC=1833; Acquisitions=0; OtherInvesting=108; RD=3944; CFO=8056; Interest=169; OperatingChanges=@(143,-616,44,196,309); BuybackCash=9500; SharesDelivered=17.5 }
    'FY2025' = @{ Revenue=23769; EBIT=8706; NetIncome=7130; DA=818; Capex=179; SBC=1942; Acquisitions=17; OtherInvesting=134; RD=4294; CFO=10031; Interest=263; OperatingChanges=@(-275,-90,64,180,771); BuybackCash=11281; SharesDelivered=30.8 }
    '9M2025' = @{ Revenue=17575; EBIT=6445; NetIncome=5274; DA=634; Capex=145; SBC=1453; Acquisitions=17; OtherInvesting=216; RD=3196; CFO=6871; Interest=197; OperatingChanges=@(-25,-157,-23,-195,275); BuybackCash=8806; SharesDelivered=23.6 }
    '9M2026' = @{ Revenue=19776; EBIT=7010; NetIncome=5428; DA=582; Capex=180; SBC=1582; Acquisitions=1560; OtherInvesting=80; RD=3596; CFO=7646; Interest=194; OperatingChanges=@(278,-497,67,-196,71); BuybackCash=6820; SharesDelivered=26.1 }
}
$cash = [decimal]4359
$shortTermInvestments = [decimal]1280
$notePar = [decimal]6150
$commercialPaper = [decimal]250
$latestBasicShares = [decimal]389.2
$incrementalDilutedShares = [decimal]0.5
$fy2024TerminationFee = [decimal]1000
$fy2024LeaseImpairment = [decimal]78
$ttmGoodwillImpairment = [decimal]70
$ttmCivilPenalty = [decimal]75

$knownPresentValue = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if ([decimal]::Round($knownPresentValue,2) -ne [decimal]82.64) { throw 'Decimal check failed.' }
Write-Output "Known present value check: $([decimal]::Round($knownPresentValue,2))"

$amountFields = @('Revenue','EBIT','NetIncome','DA','Capex','SBC','Acquisitions','OtherInvesting','RD','CFO','Interest','BuybackCash','SharesDelivered')
$periods = [ordered]@{}
foreach ($entry in $inputs.GetEnumerator()) {
    $period = [ordered]@{}
    foreach ($field in $amountFields) { $period[$field] = [decimal]$entry.Value[$field] }
    $investment = [decimal]0
    foreach ($cashChange in $entry.Value.OperatingChanges) { $investment -= [decimal]$cashChange }
    $period['WorkingCapitalInvestment'] = $investment
    $periods[$entry.Key] = $period
}

$ttm = [ordered]@{}
foreach ($field in $periods.FY2025.Keys) {
    $ttm[$field] = $periods.FY2025[$field] + $periods['9M2026'][$field] - $periods['9M2025'][$field]
}
$periods['TTM'] = $ttm

foreach ($entry in $periods.GetEnumerator()) {
    Write-Output ("{0}: {1}" -f $entry.Key, (($entry.Value.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join ', '))
    Write-Output ('EBIT margin {0:N2}% | cash paid per delivered share USD {1:N2}' -f ($entry.Value.EBIT / $entry.Value.Revenue * 100), ($entry.Value.BuybackCash / $entry.Value.SharesDelivered))
}
Write-Output ("TTM EBIT/gross interest: {0:N2}x" -f ($ttm.EBIT / $ttm.Interest))
Write-Output ("Net debt at par before Topaz: {0:N0}" -f ($notePar + $commercialPaper - $cash - $shortTermInvestments))
Write-Output ("Public-data diluted share proxy: {0:N1}m" -f ($latestBasicShares + $incrementalDilutedShares))
Write-Output ("FY24 EBIT plus identified charges: {0:N0}" -f ($periods.FY2024.EBIT + $fy2024TerminationFee + $fy2024LeaseImpairment))
Write-Output ("TTM EBIT plus goodwill impairment and disclosed penalty: {0:N0}" -f ($ttm.EBIT + $ttmGoodwillImpairment + $ttmCivilPenalty))
Write-Output ("TTM operating cash less cash capex and SBC: {0:N0}" -f ($ttm.CFO - $ttm.Capex - $ttm.SBC))

