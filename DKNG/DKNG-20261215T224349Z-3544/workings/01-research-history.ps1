# Financial data are USD thousands, columns FY22, FY21, FY20, FY19.
# DraftKings FY22 Form 10-K and FY20 Form 10-K/A consolidated statements.
$companyRevenue = @(2240461, 1296025, 614532, 323410)
$companyEbit = @(-1511756, -1561617, -843256, -146545)
$tradeReceivables = @(2506, -1787, -13802, -3118)
$prepaidAndOtherCurrent = @(-26217, -10078, 1152, -6436)
$payablesAndAccruals = @(95269, 167927, 103574, 27946)

# Nevada GCB data as compiled by UNLV, statewide annual table. Dollar amounts in thousands.
$cycles = @(
    @{ Period = '2000-02'; Win = @(123836,110383); Handle = @(2323377,1936544); Books = @(165,149) }
    @{ Period = '2006-09'; Win = @(191538,136380); Handle = @(2427605,2568362); Books = @(168,185) }
    @{ Period = '2007-09'; Win = @(168363,136380); Handle = @(2594191,2568362); Books = @(169,185) }
    @{ Period = '2019-20'; Win = @(329137,262797); Handle = @(5317237,4343752); Books = @(191,148) }
)
$state2025SportsHandle = [decimal]166.94
$state2025SportsWin = [decimal]16.96
$offshoreSportsHandle = [decimal]84
$offshoreSportsWin = [decimal]5
$dkSportsTTM = ([decimal]3827091 + 2770062 - 2475948) / 1000000
$dkVolumeTTM = ([decimal]53553697 + 41242267 - 36757637) / 1000000
$usGeographyProxy = [decimal]5895465 / 6054525

function Get-Change([array]$Values) {
    [decimal]$Values[1] / $Values[0] - 1
}
foreach ($entry in $cycles) {
    '{0}: industry win {1:P2}, stake {2:P2}, locations {3:P2}' -f $entry.Period, (Get-Change $entry.Win), (Get-Change $entry.Handle), (Get-Change $entry.Books)
}
for ($index = 0; $index -lt $companyRevenue.Count; $index++) {
    $workingCapital = -([decimal]$tradeReceivables[$index] + $prepaidAndOtherCurrent[$index] + $payablesAndAccruals[$index])
    '{0}: op margin {1:P2}; trade WC investment {2:N3} USD million' -f (2022 - $index), ([decimal]$companyEbit[$index] / $companyRevenue[$index]), ($workingCapital / 1000)
}
'2019-21 arithmetic average DraftKings operating margin: {0:P2}' -f (([decimal]$companyEbit[3] / $companyRevenue[3] + [decimal]$companyEbit[2] / $companyRevenue[2] + [decimal]$companyEbit[1] / $companyRevenue[1]) / 3)
'Current legacy sports state + offshore stakes {0:N2} USD bn; pool gross win {1:N2} USD bn' -f ($state2025SportsHandle + $offshoreSportsHandle), ($state2025SportsWin + $offshoreSportsWin)
'DraftKings TTM combined Sports: net revenue {0:N3} USD bn; customer volume {1:N3} USD bn; US net and volume proxies {2:N3} and {3:N3} USD bn' -f $dkSportsTTM, $dkVolumeTTM, ($dkSportsTTM * $usGeographyProxy), ($dkVolumeTTM * $usGeographyProxy)
'Indicative legacy-pool ratios {0:P1} of dollars and {1:P1} of stakes (include scope caveats)' -f ($dkSportsTTM * $usGeographyProxy / ($state2025SportsWin + $offshoreSportsWin)), ($dkVolumeTTM * $usGeographyProxy / ($state2025SportsHandle + $offshoreSportsHandle))

