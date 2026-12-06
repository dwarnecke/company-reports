# Accounts and lines are in millions. Other revenues and output are in USD billions.
$households2025 = [decimal]'134.063422'
$householdGrowth2025To2035 = [decimal]'8.6'
$householdGrowth2035To2045 = [decimal]'5.1'
$fixedInternetTakeRate = [decimal]'0.94'
$monthsInYear = [decimal]12
$inputs = @(
    @{ ID='A'; Probability='0.25'; P5=@(35,79,23,31,10,'12.5',7); P10=@(38,88,30,34,7,15,8) },
    @{ ID='B'; Probability='0.50'; P5=@(31,76,20,30,10,'11.5','6.5'); P10=@(30,83,24,32,'6.5','12.5',7) },
    @{ ID='C'; Probability='0.20'; P5=@('26.5',69,17,28,9,'10.5',6); P10=@(22,72,16,29,'5.5','10.5',6) },
    @{ ID='D'; Probability='0.05' }
)

if ([decimal]121 / ([decimal]'1.10' * [decimal]'1.10') -ne [decimal]100) { throw 'Decimal calculation check failed' }

$households2036 = $households2025 + $householdGrowth2025To2035 + $householdGrowth2035To2045 / [decimal]10
$market = [decimal]::Round($households2036 * $fixedInternetTakeRate, 0)
'Period-10 national residential fixed Internet accounts: {0:N0} million' -f $market
$probabilityTotal = [decimal]0
foreach ($outcome in $inputs) {
    $probabilityTotal += [decimal]$outcome.Probability
    '{0} probability {1:P0}' -f $outcome.ID, ([decimal]$outcome.Probability)
    if ($null -eq $outcome.P10) { continue }
    foreach ($period in @('P5', 'P10')) {
        $resInternet, $internetArpu, $mobileLines, $mobileArpu, $videoVoice, $commercial, $advertisingOther = $outcome[$period] | ForEach-Object { [decimal]$_ }
        $internetRevenue = $resInternet * $internetArpu * $monthsInYear / [decimal]1000
        $mobileRevenue = $mobileLines * $mobileArpu * $monthsInYear / [decimal]1000
        $totalRevenue = $internetRevenue + $mobileRevenue + $videoVoice + $commercial + $advertisingOther
        '{0} {1} USD bn: {2:N3} total = {3:N3} internet + {4:N3} mobile service + {5:N3} video/voice + {6:N3} commercial + {7:N3} advertising/other' -f $outcome.ID, $period, $totalRevenue, $internetRevenue, $mobileRevenue, $videoVoice, $commercial, $advertisingOther
    }
    '{0} period-10 share: {1:P1}' -f $outcome.ID, ([decimal]$outcome.P10[0] / $market)
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to 1' }
'Probability total: {0:P0}' -f $probabilityTotal
