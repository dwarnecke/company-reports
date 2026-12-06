$ErrorActionPreference = 'Stop'

# Units in millions, ASPs in USD, ancillary sales in USD billions.
# Each row contains PC units, PC ASP, other client sales, server sockets, server ASP,
# other data-center sales, external foundry wafers, foundry wafer ASP, other foundry
# sales, and All Other. Where wafer units are zero, other foundry holds all its sales.
$inputs = [ordered]@{
    A = @(@(195,170,3,17,1450,4,0.65,15000,2.25,2), @(215,190,4,22,1450,6,1.35,16000,3.4,3))
    B = @(@(180,165,3,15,1400,3,0,0,2.5,2), @(190,175,3.5,18,1400,4,0,0,4,3))
    C = @(@(175,165,3,14,1350,3,0,0,1.8,2), @(180,175,3.5,18,1400,4,0,0,1,3))
    D = @(@(135,140,2,8,1100,2,0,0,1.2,2), @(100,125,1.5,5,1100,1.5,0,0,0.8,2.5))
    E = @(@(125,145,2,8,1150,2,0.75,15000,2.75,2), @(95,140,1.5,6,1200,2,1.55,16000,4.2,3))
}
$probabilities = [ordered]@{ A = '0.25'; B = '0.30'; C = '0.25'; D = '0.15'; E = '0.03'; F = '0.02' }
$period10PCAndTabletUnits = [decimal]430
$period10ServerSockets = [decimal]50
$period10LogicWafers = [decimal]45
$industryCycles = @(@(468.778,412.106,12732,11810,64.5,59.8), @(574.1,526.8,14713,12602,107.6,106.3))
$intelCycles = @(@(70848,23316,71965,22035), @(63054,2334,54228,93))
$cycleRevenueHaircut = [decimal]0.22

function Get-RevenueInBillions([decimal]$Units, [decimal]$Price) {
    $Units * $Price / [decimal]1000
}

if ((Get-RevenueInBillions 20 100) -ne [decimal]2) { throw 'Known revenue example failed.' }
$probabilityTotal = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilityTotal += [decimal]$probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must add to one.' }

'ID | period | Client | DCAI | External Foundry | All Other | Revenue | Market unit shares, PC/server/wafer'
foreach ($entry in $inputs.GetEnumerator()) {
    for ($index = 0; $index -lt 2; $index++) {
        $row = $entry.Value[$index]
        $client = (Get-RevenueInBillions $row[0] $row[1]) + [decimal]$row[2]
        $dcai = (Get-RevenueInBillions $row[3] $row[4]) + [decimal]$row[5]
        $foundry = (Get-RevenueInBillions $row[6] $row[7]) + [decimal]$row[8]
        $other = [decimal]$row[9]
        $revenue = $client + $dcai + $foundry + $other
        $shares = ''
        if ($index -eq 1) {
            $shares = '{0:P1} / {1:P1} / {2:P1}' -f ([decimal]$row[0] / $period10PCAndTabletUnits), ([decimal]$row[3] / $period10ServerSockets), ([decimal]$row[6] / $period10LogicWafers)
        }
        '{0} | {1} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7}' -f $entry.Key, (($index + 1) * 5), $client, $dcai, $foundry, $other, $revenue, $shares
    }
}

for ($index = 0; $index -lt $industryCycles.Count; $index++) {
    $row = $industryCycles[$index]
    $industrySales = [decimal]$row[1] / [decimal]$row[0] - 1
    $waferArea = [decimal]$row[3] / [decimal]$row[2] - 1
    $equipmentBillings = [decimal]$row[5] / [decimal]$row[4] - 1
    $intel = $intelCycles[$index]
    $peakMargin = [decimal]$intel[1] / [decimal]$intel[0]
    $troughMargin = [decimal]$intel[3] / [decimal]$intel[2]
    'Cycle {0} | sales {1:P1}, silicon area {2:P1}, equipment {3:P1} | Intel margins {4:P1}, {5:P1}, average {6:P1}' -f ($index + 1), $industrySales, $waferArea, $equipmentBillings, $peakMargin, $troughMargin, (($peakMargin + $troughMargin) / 2)
}

'P4 consolidated revenue index vs P3=100 for each going concern | {0}' -f (100 * (1 - $cycleRevenueHaircut))
'Probability total | {0}' -f $probabilityTotal
