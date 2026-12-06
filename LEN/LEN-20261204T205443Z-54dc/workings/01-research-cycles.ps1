# Calendar-year Census sales (thousands), average price (USD), and LEN fiscal Homebuilding (USD thousands).
$industry = @(
    @{ Name = '2005 to 2011'; PeakUnits = 1283; TroughUnits = 306; PeakPrice = 297000; TroughPrice = 267900 }
    @{ Name = 'Feb to Apr 2020 SAAR'; PeakUnits = 707; TroughUnits = 576; PeakPrice = 386200; TroughPrice = 358900 }
    @{ Name = '2021 to 2022'; PeakUnits = 771; TroughUnits = 641; PeakPrice = 458300; TroughPrice = 521500 }
    @{ Name = '2020 to 2022 volume peak and trough'; PeakUnits = 822; TroughUnits = 641; PeakPrice = 391600; TroughPrice = 521500 }
    @{ Name = '2024 to 2025'; PeakUnits = 686; TroughUnits = 678; PeakPrice = 514500; TroughPrice = 523800 }
)
$greatRecession = @(
    @(2005,13304599,2322121), @(2006,15623040,999568), @(2007,9730252,-2912072),
    @(2008,4263038,-404883), @(2009,2834285,-676293), @(2010,2705639,100060),
    @(2011,2675124,109044)
)
$pandemic = @(@('Q1 FY20',4172116,460398), @('Q2 FY20',4949484,631361))
$rateCycle = @(
    @(2021,25545242,5031762), @(2022,31951335,6777317), @(2023,32660987,5527707),
    @(2024,33906426,5342252), @(2025,32266680,3015252)
)
$ttmRevenue = [decimal]32266680 + 21674374 - 23381407
$ttmIncome = [decimal]3015252 + 1364361 - 2297292
$currentCycle = @(@(2024,33906426,5342252), @(2025,32266680,3015252), @('TTM Aug 26',$ttmRevenue,$ttmIncome))
$singleFamilyInvestment = @('433.510', '105.336', '108.178', '303.047', '277.661', '453.218', '400.617')

foreach ($row in $industry) {
    $peak = [decimal]$row.PeakUnits * $row.PeakPrice / 1000000
    $trough = [decimal]$row.TroughUnits * $row.TroughPrice / 1000000
    '{0}: sales USD bn {1:N2} -> {2:N2}, change {3:P1}, units {4:P1}, ASP {5:P1}' -f
        $row.Name, $peak, $trough, ($trough / $peak - 1),
        ([decimal]$row.TroughUnits / $row.PeakUnits - 1), ([decimal]$row.TroughPrice / $row.PeakPrice - 1)
}
foreach ($cycle in @($greatRecession, $pandemic, $rateCycle, $currentCycle)) {
    $marginTotal = [decimal]0
    foreach ($row in $cycle) {
        $margin = [decimal]$row[2] / $row[1]
        $marginTotal += $margin
        '{0}: LEN HB revenue {1:N1}m, operating earnings {2:N1}m, margin {3:P2}' -f
            $row[0], ([decimal]$row[1] / 1000), ([decimal]$row[2] / 1000), $margin
    }
    'Mean annual or quarterly margin: {0:P2}' -f ($marginTotal / $cycle.Count)
}
'Single-family investment declines: GFC {0:P1}, COVID {1:P1}, 2022-23 {2:P1}' -f
    ([decimal]$singleFamilyInvestment[1] / [decimal]$singleFamilyInvestment[0] - 1),
    ([decimal]$singleFamilyInvestment[4] / [decimal]$singleFamilyInvestment[3] - 1),
    ([decimal]$singleFamilyInvestment[6] / [decimal]$singleFamilyInvestment[5] - 1)
