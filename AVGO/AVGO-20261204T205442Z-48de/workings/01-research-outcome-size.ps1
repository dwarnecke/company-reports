# Size inputs are middle-case judgments. USD billions and annual GW of rack-equivalent capacity.
$ErrorActionPreference = 'Stop'
[decimal]$cycleFall = 0.12
[decimal]$firstRecovery = 0.10
[decimal]$equipmentLife = 4
$scenarios = @(
    @{ID='A'; Weight=0.35; P3GW=26; P5Content=5.5; P5Other=22; P5Software=35; P10Stock=440; P10Add=50; P10GW=35; P10Content=5.3; P10Other=25; P10Software=40},
    @{ID='B'; Weight=0.20; P3GW=34; P5Content=7.0; P5Other=22; P5Software=35; P10Stock=440; P10Add=50; P10GW=55; P10Content=7.0; P10Other=25; P10Software=40},
    @{ID='C'; Weight=0.15; P3GW=13; P5Content=4.2; P5Other=21; P5Software=35; P10Stock=440; P10Add=50; P10GW=12; P10Content=4.0; P10Other=23; P10Software=40},
    @{ID='D'; Weight=0.10; P3GW=26; P5Content=5.5; P5Other=22; P5Software=24; P10Stock=440; P10Add=50; P10GW=35; P10Content=5.3; P10Other=25; P10Software=19},
    @{ID='E'; Weight=0.10; P3GW=15; P5Content=4.8; P5Other=21; P5Software=35; P10Stock=400; P10Add=45; P10GW=22; P10Content=4.5; P10Other=24; P10Software=39},
    @{ID='G'; Weight=0.08; P3GW=13; P5Content=4.8; P5Other=21; P5Software=34; P10Stock=260; P10Add=25; P10GW=19; P10Content=4.5; P10Other=22; P10Software=37}
)
[decimal]$restructureWeight = 0.02
[decimal]$totalWeight = $restructureWeight
foreach ($row in $scenarios) {
    $totalWeight += [decimal]$row.Weight
    $p4 = [decimal]$row.P3GW * (1 - $cycleFall)
    $p5 = $p4 * (1 + $firstRecovery)
    $p5Revenue = $p5 * [decimal]$row.P5Content + [decimal]$row.P5Other + [decimal]$row.P5Software
    $p10Market = [decimal]$row.P10Stock / $equipmentLife + [decimal]$row.P10Add
    $p10Revenue = [decimal]$row.P10GW * [decimal]$row.P10Content + [decimal]$row.P10Other + [decimal]$row.P10Software
    [pscustomobject]@{
        ID = $row.ID
        Probability = [decimal]$row.Weight
        P3GW = $row.P3GW
        P4GW = $p4
        P5GW = $p5
        P5Revenue = $p5Revenue
        P10Revenue = $p10Revenue
        P10MarketGW = $p10Market
        P10BroadcomShare = '{0:P2}' -f ([decimal]$row.P10GW / $p10Market)
    } | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
if ($totalWeight -ne 1) { throw "Scenario weights sum to $totalWeight" }
'Restructuring probability: {0:P0}. Total: {1:P0}.' -f $restructureWeight, $totalWeight
