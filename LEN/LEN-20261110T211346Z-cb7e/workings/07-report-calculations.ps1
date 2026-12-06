# LEN report presentation calculations from the reviewed schedules.
# USD millions except per-share amounts.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$test = [decimal]1.2 + [decimal]3.4
if ($test -ne [decimal]4.6) { throw 'Decimal arithmetic self-test failed.' }

function DF([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    for ($i=1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    $factor
}

$r = [decimal]0.0939
$scenarios = @(
    [pscustomobject]@{Name='Scale Flywheel';P=[decimal]0.25;Revenue=@([decimal]31625.3,[decimal]34488.3,[decimal]39735.0,[decimal]40728.370);Owner=@([decimal]1616.636,[decimal]3017.346,[decimal]3746.314,[decimal]2924.039);TerminalPV=[decimal]17297.672;Value=[decimal]144.061566808},
    [pscustomobject]@{Name='Land-Light Continuity';P=[decimal]0.47;Revenue=@([decimal]30589.1,[decimal]30140.6,[decimal]34283.7,[decimal]35140.807);Owner=@([decimal]1569.422,[decimal]1210.434,[decimal]1366.889,[decimal]1485.317);TerminalPV=[decimal]8786.660;Value=[decimal]75.010035706},
    [pscustomobject]@{Name='Demand Reset';P=[decimal]0.20;Revenue=@([decimal]26721.2,[decimal]24408.3,[decimal]31845.4,[decimal]32641.490);Owner=@([decimal]2204.911,[decimal]-288.690,[decimal]1040.216,[decimal]1275.229);TerminalPV=[decimal]7543.842;Value=[decimal]58.081955635},
    [pscustomobject]@{Name='Architecture Reset';P=[decimal]0.06;Revenue=@([decimal]27478.0,[decimal]26910.8,[decimal]34760.7,[decimal]35629.736);Owner=@([decimal]-798.168,[decimal]-33.079,[decimal]1580.143,[decimal]1444.331);TerminalPV=[decimal]8544.198;Value=[decimal]40.105908839}
)

foreach ($s in $scenarios) {
    'SCENARIO|{0}' -f $s.Name
    'MARGIN|P1 {0:P6}|P5 {1:P6}|P10 {2:P6}|Terminal {3:P6}' -f ($s.Owner[0]/$s.Revenue[0]),($s.Owner[1]/$s.Revenue[1]),($s.Owner[2]/$s.Revenue[2]),($s.Owner[3]/$s.Revenue[3])
    'PV|P1 {0:N6}|P5 {1:N6}|P10 {2:N6}|Terminal value {3:N6}' -f ($s.Owner[0]/(DF $r 1)),($s.Owner[1]/(DF $r 5)),($s.Owner[2]/(DF $r 10)),$s.TerminalPV
}

$weighted = [decimal]0
foreach ($s in $scenarios) { $weighted += $s.P * $s.Value }
'WEIGHTED|{0:N9}' -f $weighted
$roundedTable = [decimal]0.25*[decimal]144.06 + [decimal]0.47*[decimal]75.01 + [decimal]0.20*[decimal]58.08 + [decimal]0.06*[decimal]40.11
'ROUNDED TABLE WEIGHTED|{0:N6}' -f $roundedTable
$quote=[decimal]86.66
'QUOTE|price {0:N2}|minus weighted {1:N6}|premium {2:P4}' -f $quote,($quote-$weighted),(($quote/$weighted)-[decimal]1)
