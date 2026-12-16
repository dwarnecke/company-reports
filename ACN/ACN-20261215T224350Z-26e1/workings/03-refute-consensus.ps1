$ErrorActionPreference='Stop'
# Consensus snapshot, Tenet estimates as of Dec 11, 2026, and Accenture FY26 annual Note 17.
$tenetRevenue=[decimal[]]@(77.2,81.0,85.8)
$tenetIncome=[decimal[]]@(9.0,9.8,10.1)
$tenetEPS=[decimal[]]@(14.64,15.87,17.26)
$tenetQ1Revenue=19.3d
$historyRevenue=[decimal[]]@(74.183445,18.742125,18.044066)
# Use the adjusted first quarter for the seasonality of adjusted-sensitive consensus earnings.
$historyCommon=[decimal[]]@((8.367056d+.250541d),(2.211561d+.250541d),1.825239d)
$shareCount=.594945211d
$calendar27=[datetime]'2026-12-15'
$penmarkDate=[datetime]'2026-12-07'
$valuationDate=[datetime]'2026-12-15'
$penmarkValue=237.32d
$penmarkImpliedEquityAtAug=140.053d
$penmarkAugustPerShare=233.54d
$penmarkOperatingSales=[decimal[]]@(77.893,81.787,86.285)
$penmarkOperatingIncome=[decimal[]]@(12.463,13.250,14.151)
$penmarkNet=[decimal[]]@(8.813,9.445,10.066)
$susquehannaSales=[decimal[]]@(77.2,81.6,87.3)
$susquehannaMargin=[decimal[]]@(.160,.162,.164)
$susquehannaQ1=19.2d
$penmarkQ1=19.49d
$diagnosticRate=.0946d
$adopted=[ordered]@{A=.55d;B=.20d;C=.20d;E=.04d}
$corrected=Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')

function Repeated-Power([decimal]$factor,[int]$count) {
    $result=1d
    for ($j=0;$j -lt $count;$j++) { $result *= $factor }
    $result
}
function Calendar-Stub([datetime]$periodEnd,[decimal[]]$shape) {
    $year=$periodEnd.Year
    $quarterStarts=[datetime]::new($year,12,1)
    $quarterEnds=[datetime]::new($year+1,3,1)
    $daysElapsed=([decimal](($periodEnd.AddDays(1)-$quarterStarts).Days))
    $quarterLength=([decimal](($quarterEnds-$quarterStarts).Days))
    ($shape[1]+$shape[2]*$daysElapsed/$quarterLength)/$shape[0]
}
function Rebase-Fiscal([decimal[]]$annual,[decimal[]]$shape,[int]$period,[decimal]$q1Override=-1d) {
    $i=$period-1
    $openingDay=$calendar27.AddYears($i)
    $oldStub=Calendar-Stub $openingDay $shape
    $newStub=Calendar-Stub ($openingDay.AddYears(1)) $shape
    $result=$annual[$i]*(1d-$oldStub)+$annual[$i+1]*$newStub
    if ($period -eq 1 -and $q1Override -ge 0d) {
        $result += ($annual[0]*$shape[1]/$shape[0]-$q1Override)
    }
    $result
}
if ((121d/(Repeated-Power 1.10d 2)) -ne 100d) { throw 'PV check failed' }

$data=foreach($period in @(1,2)) {
    $consSales=Rebase-Fiscal $tenetRevenue $historyRevenue $period $tenetQ1Revenue
    $consNet=Rebase-Fiscal $tenetIncome $historyCommon $period
    $statedBasisEPS=Rebase-Fiscal $tenetEPS $historyCommon $period
    $modelSales=0d
    $modelIncome=0d
    foreach($item in $corrected | Where-Object P -eq $period) {
        $modelSales += ([decimal]$item.Sales)*$adopted[$item.ID]
        $modelIncome += ([decimal]$item.Income)*$adopted[$item.ID]
    }
    $modal=$corrected | Where-Object {$_.ID -eq 'A' -and $_.P -eq $period}
    $modalSales=[decimal]$modal.Sales
    $modalNet=[decimal]$modal.Income
    $gap=$consNet-$modalNet
    $scale=($consSales-$modalSales)*$modalNet/$modalSales
    $penmarkSales=Rebase-Fiscal $penmarkOperatingSales $historyRevenue $period $penmarkQ1
    $penmarkNI=Rebase-Fiscal $penmarkNet $historyCommon $period
    $sRevenue=Rebase-Fiscal $susquehannaSales $historyRevenue $period $susquehannaQ1
    $sEBIT=Rebase-Fiscal @(
        ($susquehannaSales[0]*$susquehannaMargin[0]),($susquehannaSales[1]*$susquehannaMargin[1]),($susquehannaSales[2]*$susquehannaMargin[2])
    ) $historyRevenue $period
    [pscustomobject]@{
        Period=$period;ConsensusRevenue=$consSales;ConsensusIncome=$consNet;ConsensusEPS=$consNet/$shareCount
        ConsensusOriginalBasisEPS=$statedBasisEPS;ModalRevenue=$modalSales;ModalIncome=$modalNet;ModalEPS=$modalNet/$shareCount
        WeightedRevenue=$modelSales;WeightedIncome=$modelIncome;WeightedEPS=$modelIncome/$shareCount
        ConditionalRevenue=$modelSales/.99d;ConditionalIncome=$modelIncome/.99d;ConditionalEPS=$modelIncome/.99d/$shareCount
        Gap=$gap;Scale=$scale;BasisAndMargin=$gap-$scale;
        PenmarkRevenue=$penmarkSales;PenmarkNI=$penmarkNI;PenmarkEPS=$penmarkNI/$shareCount
        SusquehannaRevenue=$sRevenue;SusquehannaMargin=$sEBIT/$sRevenue
    }
}
$lower=1d
$upper=1.002d
for($j=0;$j -lt 85;$j++) {
    $factor=($lower+$upper)/2d
    if ((Repeated-Power $factor 365) -gt (1d+$diagnosticRate)) { $upper=$factor } else { $lower=$factor }
}
$penmarkShares=$penmarkImpliedEquityAtAug/$penmarkAugustPerShare
$penmarkDateShareValue=$penmarkValue*$penmarkShares/$shareCount*(Repeated-Power (($lower+$upper)/2d) (($valuationDate-$penmarkDate).Days))
$history25Capital=32.240967d+5.148653d-11.478729d-.005945d-.721260d+.05d*69.672977d
$history26Capital=33.29978425d
$historicIncrementalMargin=(11.713501d-10.840988d)/(74.183445d-69.672977d)
$historicIncrementalReturn=.75d*(11.713501d-10.840988d)/($history26Capital-$history25Capital)
$priorPensionRate=.75d*11.713501d/(($history25Capital+$history26Capital)/2d)
foreach($id in @('A','B','C','E')) {
    $case=@($corrected | Where-Object ID -eq $id)
    $p10=$case[9]
    $p7=$case[6]
    $inv=0d
    foreach($row in $case) { $inv += [decimal]$row.NetInvestment }
    $incrementalMargin=([decimal]$p10.EBIT-11.713501d)/([decimal]$p10.Sales-74.183445d)
    $lateMargin=([decimal]$p10.EBIT-[decimal]$p7.EBIT)/([decimal]$p10.Sales-[decimal]$p7.Sales)
    $return=(.75d*([decimal]$p10.EBIT-11.713501d))/$inv
    '{0} additional revenue margin {1:P2}; P7-P10 added EBIT on sales {2:P2}; cumulative net invest {3:F5}; change NOPAT/invest {4:P2}; P10 Capex % {5:P3}; P7 margin {6:P3}; P1 owner {7:F6}' -f $id,$incrementalMargin,$lateMargin,$inv,$return,([decimal]$p10.Capex/[decimal]$p10.Sales),([decimal]$p7.Margin),([decimal]$case[0].Owner)
}
'Historical FY25 cap {0:F9}; incremental EBIT margin {1:P3}; incremental operating return {2:P3}; avg ROIC at normalized tax {3:P3}.' -f $history25Capital,$historicIncrementalMargin,$historicIncrementalReturn,$priorPensionRate
'Penmark implied shares {0:F6}m; Dec 15 diagnostic roll on run denominator {1:F4}; only date and shares aligned.' -f ($penmarkShares * 1000d),$penmarkDateShareValue
$data | Format-List
$data | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')

