$ErrorActionPreference = 'Stop'
# Approximate digitization of the two New Mexico lines on slide 17 of
# Claudio Galimberti's Baker Institute panel presentation, 19 Dec 2024.
# Daily oil barrels by producing month 0 through 23. Use uniform turns per month.
$curves = [ordered]@{
    Federal = @(875,1100,870,685,595,520,455,410,380,345,325,305,290,275,260,248,236,228,220,212,204,198,192,186)
    NonFederal = @(535,735,690,600,480,415,365,335,305,285,265,248,230,218,205,192,184,176,168,160,152,146,141,136)
}
function Get-CalendarRatio($Curve) {
    [decimal]$first = 0
    [decimal]$second = 0
    for ($turn = 0; $turn -lt 12; $turn++) {
        for ($calendarMonth = $turn; $calendarMonth -lt 24; $calendarMonth++) {
            [decimal]$production = $Curve[$calendarMonth - $turn]
            if ($calendarMonth -lt 12) { $first += $production }
            else { $second += $production }
        }
    }
    return $second/$first
}
if ((Get-CalendarRatio (@(10)*24)) -ne ([decimal]24/[decimal]13)) { throw 'Uniform example failed.' }
foreach ($curve in $curves.Keys) { '{0}: year-two / turn-in calendar output {1:P2}' -f $curve,(Get-CalendarRatio $curves[$curve]) }
