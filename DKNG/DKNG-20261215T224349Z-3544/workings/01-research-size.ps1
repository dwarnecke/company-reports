# Period 5 and 10 are the years ending Dec 15, 2031 and 2036.
# Directional judgments, USD billions: sportsbook, Predictions, iGaming, Other in that order.
$anchor = [decimal]6.407567
$fy2025 = [decimal]6.054525
$fy2023 = [decimal]3.665393
$usShareProxy = [decimal]5895465 / 6054525
$cases = @(
    @{ Id='A'; Probability=[decimal]0.45; P5=@(5.25,0.05,3.10,0.50); P10=@(6.85,0.05,4.70,0.60); Pools=@(31,1,4); LegalHandle=295; UnregulatedHandle=55; SportsbookYield=[decimal]0.075 }
    @{ Id='B'; Probability=[decimal]0.25; P5=@(5,3,4,0.5); P10=@(6.5,6.5,6.3,0.7); Pools=@(29,28,3); LegalHandle=265; UnregulatedHandle=45; SportsbookYield=[decimal]0.075 }
    @{ Id='C'; Probability=[decimal]0.20; P5=@(3.5,0.8,2.9,0.5); P10=@(3.7,1.0,3.9,0.6); Pools=@(23,16,4); LegalHandle=210; UnregulatedHandle=55; SportsbookYield=[decimal]0.062 }
    @{ Id='D'; Probability=[decimal]0.07; P5=@(3.75,0.05,2.55,0.45); P10=@(4.35,0.05,3.35,0.45); Pools=@(24,1,5); LegalHandle=225; UnregulatedHandle=75; SportsbookYield=[decimal]0.065 }
)
$defaultProbability = [decimal]0.03
# Indexed stress: sports trough is 71.2% of the previous peak; P5 Sports is 90% of its undisturbed trend.
$troughIndex = [decimal]0.712
$p5SportsRecoveryFactor = [decimal]0.9

function Add-DecimalValues([array]$Values) {
    [decimal]$total = 0
    foreach ($value in $Values) { $total += [decimal]$value }
    $total
}

function Get-AnnualizedGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$lower = 0
    [decimal]$upper = 2
    $multiple = $End / $Start
    for ($step = 0; $step -lt 55; $step++) {
        $candidate = ($lower + $upper) / 2
        [decimal]$compounded = 1
        for ($year = 0; $year -lt $Years; $year++) { $compounded *= $candidate }
        if ($compounded -le $multiple) { $lower = $candidate } else { $upper = $candidate }
    }
    ($lower + $upper) / 2 - 1
}

$probabilityTotal = $defaultProbability
'FY23 to FY25 historical revenue CAGR: {0:P2}' -f (Get-AnnualizedGrowth $fy2023 $fy2025 2)
foreach ($outcome in $cases) {
    $probabilityTotal += $outcome.Probability
    $p5 = Add-DecimalValues $outcome.P5
    $p10 = Add-DecimalValues $outcome.P10
    $p5Sports = Add-DecimalValues @($outcome.P5[0], $outcome.P5[1])
    $p5WithoutResidualStress = $p5 - $p5Sports + $p5Sports / $p5SportsRecoveryFactor
    '{0}: sports trough index {1:P1}; total P5 with / without lingering sports stress {2:N2} / {3:N2}' -f $outcome.Id, $troughIndex, $p5, $p5WithoutResidualStress
    $sportsPool = Add-DecimalValues $outcome.Pools
    $conventionalStakes = [decimal]$outcome.LegalHandle + $outcome.UnregulatedHandle
    $usSportsNet = (Add-DecimalValues @($outcome.P10[0], $outcome.P10[1])) * $usShareProxy
    $usSportsStakes = [decimal]$outcome.P10[0] * $usShareProxy / $outcome.SportsbookYield
    '{0}: P5={1:N1} P10={2:N1}; from baseline to P5 {3:P1}, to P10 {4:P1}, P5 to P10 {5:P1}' -f $outcome.Id, $p5, $p10, (Get-AnnualizedGrowth $anchor $p5 5), (Get-AnnualizedGrowth $anchor $p10 10), (Get-AnnualizedGrowth $p5 $p10 5)
    '  US sports economic pool {0:N0}; net/gross share proxy {1:P1}; conventional stakes {2:N0} and company proxy {3:N1} ({4:P1})' -f $sportsPool, ($usSportsNet / $sportsPool), $conventionalStakes, $usSportsStakes, ($usSportsStakes / $conventionalStakes)
}
if ($probabilityTotal -ne 1) { throw 'Probabilities must add to one' }
'Total probability: {0:P0}' -f $probabilityTotal

