$ErrorActionPreference = 'Stop'

# USD thousands, except share counts. FY2026 10-K and September 2026 10-Q.
$periods = [ordered]@{
    FY26 = @{ Sales=5472296; Gross=3157726; EBIT=1262903; Net=1024071; Tax=302285; Pretax=1326356; Interest=2530; DA=75773; CloudAmort=2236; Capex=84623; SBC=44835; AR=7550; Inventory=8208; Prepaid=-23804; AP=-27865; Accruals=16933; CFO=1181955; Marketing=495838; LeaseAdd=174848; OtherAssets=-28832; Units=78700 }
    FY25 = @{ Sales=4985612; Gross=2885663; EBIT=1179092; Net=966091; Tax=277208; Pretax=1243299; Interest=3517; DA=69353; CloudAmort=2380; Capex=86171; SBC=37943; AR=-41339; Inventory=-24344; Prepaid=20946; AP=35636; Accruals=22222; CFO=1044523; Marketing=432198; LeaseAdd=70179; OtherAssets=6566; Units=74100 }
    FY24 = @{ Sales=4287763; Gross=2385488; EBIT=927514; Net=759563; Tax=219378; Pretax=978941; Interest=2564; DA=57587; CloudAmort=2075; Capex=89365; SBC=37288; AR=4157; Inventory=58541; Prepaid=-38490; AP=119601; Accruals=43534; CFO=1033184; Marketing=348852; LeaseAdd=78255; OtherAssets=-9989 }
    H127 = @{ Sales=2500085; Gross=1470275; EBIT=544757; Net=443107; Tax=129394; Pretax=572501; Interest=3630; DA=36036; CloudAmort=1280; Capex=37176; SBC=21107; AR=-366958; Inventory=-373830; Prepaid=-13652; AP=264340; Accruals=-41134; CFO=-9262; Marketing=244109; LeaseAdd=213322; OtherAssets=-27047; Units=37000 }
    H126 = @{ Sales=2395378; Gross=1341728; EBIT=491808; Net=407355; Tax=118067; Pretax=525422; Interest=1456; DA=39171; CloudAmort=1117; Capex=45943; SBC=19891; AR=-223211; Inventory=-340367; Prepaid=-70115; AP=177305; Accruals=-41621; CFO=44233; Marketing=213959; LeaseAdd=101000; OtherAssets=-14822; Units=37400 }
}
$tariffRefund = [decimal]46000
$refundInterest = [decimal]3000
$reportedShares = [decimal]133479987
$incrementalShares = [decimal]256000
$baseShares = [decimal]157054000
$buybacks = [decimal[]]@(4289124, 3800040, 10496292, 6454175, 187375)
$buybackSpend = [decimal[]]@(414931, 567002, 1075100, 637463, 15000)
$capitalFY26 = @{ Assets=3687765; Cash=1907249; AP=384529; Payroll=119597; OtherAccrued=171173; VAT=8369; LongTaxAsset=68501; CurrentTaxAsset=1825; LeaseAsset=335098 }
$capitalFY25 = @{ Assets=3570252; Cash=1889188; AP=417955; Payroll=125417; OtherAccrued=142120; VAT=6697; LongTaxAsset=77591; CurrentTaxAsset=36613; LeaseAsset=237352 }

# A known base plus new interim less old interim case.
if (([decimal]100 + [decimal]60 - [decimal]50) -ne [decimal]110) { throw 'Trailing calculation check failed.' }
$trailing = @{}
foreach ($item in $periods.FY26.Keys) {
    $trailing[$item] = [decimal]$periods.FY26[$item] + [decimal]$periods.H127[$item] - [decimal]$periods.H126[$item]
}

foreach ($period in @('TTM','FY26','FY25','FY24','H127','H126')) {
    $d = $trailing
    if ($period -ne 'TTM') { $d = $periods[$period] }
    $coreWC = -([decimal]$d.AR + [decimal]$d.Inventory + [decimal]$d.AP)
    $broadWC = $coreWC - [decimal]$d.Prepaid - [decimal]$d.Accruals
    $unitStats = ''
    if ($d.Units) {
        $unitStats = ' netSales/unit={0:F2} COGS/unit={1:F2} grossProfit/unit={2:F2}' -f ([decimal]$d.Sales/$d.Units), (([decimal]$d.Sales-$d.Gross)/$d.Units), ([decimal]$d.Gross/$d.Units)
    }
    Write-Output ("$period sales=$($d.Sales) gross=$($d.Gross) op=$($d.EBIT) net=$($d.Net) DA=$($d.DA) cloudAmort=$($d.CloudAmort) capex=$($d.Capex) SBC=$($d.SBC) coreWC=$coreWC broadWC=$broadWC marketing=$($d.Marketing) leaseAdds=$($d.LeaseAdd) otherAssetCFO=$($d.OtherAssets) CFO=$($d.CFO) interest=$($d.Interest)$unitStats")
}

$taxRate = [decimal]$trailing.Tax / $trailing.Pretax
$normalizedEbit = [decimal]$trailing.EBIT - $tariffRefund
$normalizedNet = [decimal]$trailing.Net - ($tariffRefund + $refundInterest) * ([decimal]1 - $taxRate)
$diluted = $reportedShares + $incrementalShares
$buybackTotal = [decimal]0
$buybackSpendTotal = [decimal]0
for ($index = 0; $index -lt $buybacks.Count; $index++) {
    $buybackTotal += $buybacks[$index]
    $buybackSpendTotal += $buybackSpend[$index]
}

function Get-OperatingCapital($balance) {
    return [decimal]$balance.Assets - $balance.Cash - $balance.AP - $balance.Payroll - $balance.OtherAccrued - $balance.VAT - $balance.LongTaxAsset - $balance.CurrentTaxAsset - $balance.LeaseAsset
}

$averageCapital = ((Get-OperatingCapital $capitalFY26) + (Get-OperatingCapital $capitalFY25)) / [decimal]2
$fy26Nopat = [decimal]$periods.FY26.EBIT * ([decimal]1 - [decimal]$periods.FY26.Tax / $periods.FY26.Pretax)
Write-Output ('TTM normalized EBIT={0:F0} margin={1:P2} illustrative net income={2:F0}; interest coverage reported={3:F1} normalized={4:F1}' -f $normalizedEbit, ($normalizedEbit/$trailing.Sales), $normalizedNet, ([decimal]$trailing.EBIT/$trailing.Interest), ($normalizedEbit/$trailing.Interest))
Write-Output ('Latest estimated diluted shares={0:F0}; decline in basic shares since FY23={1:P2}; buybacks={2:F0}, spend={3:F0}, average price={4:F2}' -f $diluted, ([decimal]1-$reportedShares/$baseShares), $buybackTotal, $buybackSpendTotal, ($buybackSpendTotal*1000/$buybackTotal))
Write-Output ('FY26 average operating capital={0:F0}, NOPAT={1:F0}, operating capital return={2:P1}' -f $averageCapital, $fy26Nopat, ($fy26Nopat/$averageCapital))
