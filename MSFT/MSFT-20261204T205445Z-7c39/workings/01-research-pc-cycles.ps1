$ErrorActionPreference = 'Stop'
# Microsoft annual reports, as reported in contemporaneous series. USD millions.
$oldRevenue = @(69943, 73723, 77849, 86833, 93580, 85320, 89950, 110360)
$oldEbit = @(27161, 21763, 26764, 27759, 18161, 20182, 22326, 35058)
$recentRevenue = @(168088, 198270, 211915)
$recentEbit = @(69916, 83383, 88523)
$pcUnitsOld = @([decimal]352.8, [decimal]259.6)
$pcUnitsRecent = @([decimal]339.8, [decimal]241.891)
$pcUnitsRecovery = [decimal]270.218
$pcUnitsCurrentForecast = @(449, 387, 348)
$mpcRecentRevenue = @(54445, 59941, 54734)
$mpcRecentEbit = @(19094, 20490, 16450)
if (([decimal]75 / 100) -ne [decimal]0.75) { throw 'Decimal arithmetic check failed' }

function Show-Margins($name, $revenue, $income) {
    [decimal]$sum = 0
    $margins = foreach ($i in 0..($revenue.Count - 1)) {
        $margin = [decimal]$income[$i] / [decimal]$revenue[$i]
        $sum += $margin
        '{0:P1}' -f $margin
    }
    Write-Output ("{0}: {1}. Unweighted average {2:P1}." -f $name, ($margins -join ', '), ($sum / $revenue.Count))
}
Show-Margins 'Microsoft consolidated FY11-FY18' $oldRevenue $oldEbit
Show-Margins 'Microsoft consolidated FY21-FY23' $recentRevenue $recentEbit
Show-Margins 'Microsoft historical MPC FY21-FY23' $mpcRecentRevenue $mpcRecentEbit
Write-Output ('US dollar and volume proxies. PC volume change, older episode {0:P1}, recent episode {1:P1}, recent FY25 vs peak {2:P1}. IDC 2027 PCD forecast vs CY25 {3:P1}.' -f ($pcUnitsOld[1]/$pcUnitsOld[0]-1), ($pcUnitsRecent[1]/$pcUnitsRecent[0]-1), ($pcUnitsRecovery/$pcUnitsRecent[0]-1), ([decimal]$pcUnitsCurrentForecast[2]/$pcUnitsCurrentForecast[0]-1))

