$ErrorActionPreference = 'Stop'

# MarketScreener December fiscal-year and quarterly estimate tables, retrieved 2026-12-19.
# USD millions. The FY2028 Q4 forecast is inferred as annual less nine-month quarterly totals.
$outside = @{
    Revenue=@(7547d,8453d,2029d,2411d,(8453d-2007d-1873d-1931d))
    NetIncome=@(197.9d,569.6d,49.1d,352.3d,(569.6d-127.7d-130.9d-3.312d))
    EBIT=@(240.3d,690d,71.28d,354.6d,(690d-159.6d-169.5d-23.97d))
    EBT=@(234.7d,642.6d,66.85d,377.6d,(642.6d-131.1d-54.41d-(-72.25d)))
    NetInterest=@(-37.94d,-45.97d,-12.13d,-10.74d,(-45.97d-(-15.73d)-(-15.69d)-(-15.65d)))
}
$shares=545.378090d
$quarterTail=12d/92d
$alternateEV=53270d
$faceDebt=2236d
$recastAssets=938.9097626086956521739130435d

if (100d+10d*(12d/120d) -ne 101d) {throw 'Known calendar-rebase check failed.'}
$model=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') -Raw | ConvertFrom-Json
for($period=1;$period -le 2;$period++){
    $calendar=@{}
    foreach($item in $outside.Keys){
        $v=$outside[$item]
        $calendar[$item]=$v[$period-1]+$quarterTail*($v[$period+1]-$v[$period+2])
    }
    $caseA=$model.Final.Rows[0].Rows[$period-1]
    $portfolioSales=0d
    $portfolioIncome=0d
    foreach($c in $model.Final.Rows | Where-Object ID -ne 'F'){
        $portfolioSales+=[decimal]$c.P*[decimal]$c.Rows[$period-1].Sales
        $portfolioIncome+=[decimal]$c.P*[decimal]$c.Rows[$period-1].NI
    }
    $gap=$calendar.NetIncome-[decimal]$caseA.NI
    $scale=($calendar.Revenue-[decimal]$caseA.Sales)*[decimal]$caseA.NI/[decimal]$caseA.Sales
    [pscustomobject]@{
        Period=$period; ConsensusRevenue=$calendar.Revenue; ConsensusNI=$calendar.NetIncome; ConsensusEPS=$calendar.NetIncome/$shares
        ModelRevenue=$portfolioSales; ModelNI=$portfolioIncome; ModelEPS=$portfolioIncome/$shares
        ARevenue=$caseA.Sales; ANI=$caseA.NI; AEPS=[decimal]$caseA.NI/$shares
        NIGap=$gap; Scale=$scale; UnassignedBasisAndMargin=$gap-$scale
        ConsensusEBIT=$calendar.EBIT; AEBIT=$caseA.EBIT; ConsensusNetInterest=$calendar.NetInterest; AGrossInterest=-[decimal]$caseA.Interest
        ConsensusNIminusEBT=$calendar.NetIncome-$calendar.EBT; ACashTax=-[decimal]$caseA.Tax
    } | Format-List
}
'Undervaluable published enterprise value using this run''s bridge and shares = {0:F2}' -f (($alternateEV-$faceDebt+$recastAssets)/$shares)
