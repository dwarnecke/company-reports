$ErrorActionPreference = 'Stop'

# Rocket Lab FY2019–22 filing inputs, in USD thousands. Working capital uses signed cash flow rows.
$cycles = @(
    @{ Year = 2019; Sales = 48399; EBIT = -32893; Net = -30360; DA = 4872; Capex = 20597; SBC = 3930; MA = 0; RD = 12727;
       WC = @(6907,-5181,-10434,-1727,2989,394,1287,-1380,2988) },
    @{ Year = 2020; Sales = 35160; EBIT = -54952; Net = -55005; DA = 9339; Capex = 25121; SBC = 4218; MA = 12208; RD = 19142;
       WC = @(-522,5019,-11260,-2375,-1603,4104,1538,15921,-832) },
    @{ Year = 2021; Sales = 62237; EBIT = -102053; Net = -117320; DA = 10851; Capex = 25699; SBC = 32557; MA = 66435; RD = 41765;
       WC = @(-7789,1816,-12072,-10504,-4517,3074,-326,28057,838) },
    @{ Year = 2022; Sales = 210996; EBIT = -135204; Net = -135944; DA = 29947; Capex = 42412; SBC = 55649; MA = 65824; RD = 65168;
       WC = @(-9430,-7545,-25964,-15059,-2129,-3518,2108,22661,1280) }
)
$manufacturingInitialPeak = [decimal]16.0
$manufacturingInitialTrough = [decimal]13.9
$manufacturingPeak = [decimal]19.5
$manufacturingTrough = [decimal]12.2
$launchPeak = [decimal]6.2
$launch2019 = [decimal]4.9
$launch2020 = [decimal]5.3
$iridiumFY25 = [decimal]871.659
$iridiumNineMonths26 = [decimal]690.027
$iridiumNineMonths25 = [decimal]658.719
$liquidCash = [decimal]4447.665
$marketableSecurities = [decimal]160.290 + [decimal]95.894
$iridiumCommonShares = [decimal]106158479
$mergerCashPerShare = [decimal]27
$mergerMinimumShareRatio = [decimal]0.24
$mergerMaximumShareRatio = [decimal]0.40
$iridiumNineMonthsEBIT = [decimal]116.339
$iridiumNineMonthsInterest = [decimal]65.400

$summary = foreach ($row in $cycles) {
    $invest = [decimal]0
    foreach ($entry in $row.WC) { $invest -= [decimal]$entry }
    [pscustomobject]@{ Year = $row.Year; Revenue = [decimal]$row.Sales / 1000;
        EBIT = [decimal]$row.EBIT / 1000; Net = [decimal]$row.Net / 1000;
        DA = [decimal]$row.DA / 1000; Capex = [decimal]$row.Capex / 1000; WC = $invest / 1000;
        SBC = [decimal]$row.SBC / 1000; CashMA = [decimal]$row.MA / 1000;
        RD = [decimal]$row.RD / 1000; Margin = [decimal]$row.EBIT / [decimal]$row.Sales }
}
$summary | Format-Table -AutoSize
'Average available 2019 and 2020 operating margins: {0:P2}' -f (($summary[0].Margin + $summary[1].Margin) / [decimal]2)
'Manufacturing drawdowns: {0:P2}, {1:P2}' -f (1 - $manufacturingInitialTrough / $manufacturingInitialPeak), (1 - $manufacturingTrough / $manufacturingPeak)
'Launch 2019 trough and 2020 residual drawdown: {0:P2}, {1:P2}' -f (1 - $launch2019 / $launchPeak), (1 - $launch2020 / $launchPeak)
'Iridium TTM revenue: {0:N3}' -f ($iridiumFY25 + $iridiumNineMonths26 - $iridiumNineMonths25)
'Rocket Lab unrestricted cash and marketable securities: {0:N3}' -f ($liquidCash + $marketableSecurities)
'Illustrative merger cash and new shares, in millions: {0:N3} cash; {1:N3} to {2:N3} shares' -f ($iridiumCommonShares * $mergerCashPerShare / 1000000), ($iridiumCommonShares * $mergerMinimumShareRatio / 1000000), ($iridiumCommonShares * $mergerMaximumShareRatio / 1000000)
'Iridium nine-month EBIT divided by net interest expense: {0:N2}' -f ($iridiumNineMonthsEBIT / $iridiumNineMonthsInterest)
