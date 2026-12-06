$ErrorActionPreference = 'Stop'

# US Census AIES, monthly wholesale trade and housing, BLS PPI, and Beacon filings.
$wholesale06 = [decimal]182.838
$wholesale10 = [decimal]123.122
$wholesale22 = [decimal]323.952253
$wholesale24 = [decimal]301.745858
$starts05 = [decimal]2068
$starts09 = [decimal]554
$starts21 = [decimal]1601
$starts25 = [decimal]1356
$inventory06 = [decimal]15466
$inventory09 = [decimal]10488
$inventory22 = [decimal]33643
$inventory24 = [decimal]30787
$inventory26 = [decimal]32557
$lumberMar22 = [decimal]540.749
$lumberJan23 = [decimal]268.020
$lumberMay06 = [decimal]207.2
$lumberMay09 = [decimal]133.9
$roofDec22 = [decimal]307.606
$roofDec25 = [decimal]322.777
$beaconOldSales = [decimal[]]@(1500.637, 1645.785, 1784.495, 1733.967, 1609.969)
$beaconOldEbit = [decimal[]]@(100.301, 69.808, 94.710, 109.209, 73.517)
$beaconNewSales = [decimal[]]@(8429.7, 9119.8, 9763.2)
$beaconNewEbit = [decimal[]]@(703.4, 712.2, 665.4)
$buildersPeak = [decimal]22726.418
$buildersCurrent = [decimal]15190.638

function Show-Margins([decimal[]]$Sales, [decimal[]]$Ebit) {
    $sum = [decimal]0
    for ($i = 0; $i -lt $Sales.Length; $i++) {
        $margin = $Ebit[$i] / $Sales[$i]
        $sum += $margin
        'Observation {0}: {1:p2}' -f ($i + 1), $margin
    }
    'Simple cycle average: {0:p2}' -f ($sum / $Sales.Length)
}
'Wholesale change: GFC {0:p1}; recent {1:p1}' -f ($wholesale10 / $wholesale06 - 1), ($wholesale24 / $wholesale22 - 1)
'Housing starts: GFC {0:p1}; recent {1:p1}' -f ($starts09 / $starts05 - 1), ($starts25 / $starts21 - 1)
'Inventories: GFC {0:p1}; recent {1:p1}; since Sep24 {2:p1}' -f ($inventory09 / $inventory06 - 1), ($inventory24 / $inventory22 - 1), ($inventory26 / $inventory24 - 1)
'Recent softwood and roofing PPI: {0:p1}, {1:p1}' -f ($lumberJan23 / $lumberMar22 - 1), ($roofDec25 / $roofDec22 - 1)
'Softwood PPI May 2006 to May 2009: {0:p1}' -f ($lumberMay09 / $lumberMay06 - 1)
'Builders FirstSource 2022 to 2025 sales change: {0:p1}' -f ($buildersCurrent / $buildersPeak - 1)
Show-Margins $beaconOldSales $beaconOldEbit
Show-Margins $beaconNewSales $beaconNewEbit
