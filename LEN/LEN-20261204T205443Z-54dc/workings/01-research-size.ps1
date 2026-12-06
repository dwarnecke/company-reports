# Judgment inputs in homes and USD. Peak and trough observations are conditional path anchors.
$newHomeMarket = [decimal]780000
$existingHomeMarket = [decimal]4320000
$paths = @(
    @{ Id='A'; Probability=[decimal]'0.55'; PeakHomes=90000; PeakASP=455000; Homes5=72000; ASP5=410000; Other5=1600000000; Homes10=100000; ASP10=485000; Other10=2300000000 }
    @{ Id='B'; Probability=[decimal]'0.30'; PeakHomes=74000; PeakASP=430000; Homes5=59000; ASP5=387000; Other5=1250000000; Homes10=76000; ASP10=460000; Other10=1600000000 }
    @{ Id='C'; Probability=[decimal]'0.10'; PeakHomes=104000; PeakASP=445000; Homes5=83000; ASP5=400000; Other5=1900000000; Homes10=125000; ASP10=475000; Other10=2800000000 }
)
$restructuringProbability = [decimal]'0.05'
$probabilityTotal = $restructuringProbability
foreach ($path in $paths) {
    $probabilityTotal += $path.Probability
    $revenue5 = [decimal]$path.Homes5 * $path.ASP5 + $path.Other5
    $revenue10 = [decimal]$path.Homes10 * $path.ASP10 + $path.Other10
    $peakHomeRevenue = [decimal]$path.PeakHomes * $path.PeakASP
    '{0}: years 5 and 10 USD bn {1:N3}, {2:N3}. National purchased homes share {3:P2}, new homes share {4:P2}. New-home revenue from pre-trough peak to year 5 {5:P1}.' -f
        $path.Id, ($revenue5 / 1000000000), ($revenue10 / 1000000000),
        ([decimal]$path.Homes10 / ($newHomeMarket + $existingHomeMarket)),
        ([decimal]$path.Homes10 / $newHomeMarket),
        ([decimal]$path.Homes5 * $path.ASP5 / $peakHomeRevenue - 1)
}
if ($probabilityTotal -ne 1) { throw 'Probabilities must add to 1' }
'Probability total: {0:F2}' -f $probabilityTotal
