$ErrorActionPreference='Stop'
# MarketScreener, Salesforce Finances, projected income statement, December 4 snapshot.
# USD billions and fiscal year labels. FY27 and FY28 quarter estimates are taken
# from the quarterly panel on that same page. FY29 Q4 mix is carried from FY28.
$fiscalRevenue = @{ 2028=50.549d; 2029=55.309d }
$fiscalNetIncome = @{ 2028=7.847d; 2029=9.257d }
$q4revenue = @{ 2027=12.229d; 2028=13.339d }
$q4NetIncome = @{ 2027=1.240d; 2028=1.964d }
$valuationShares=0.806d
$piece=58d/92d
$p=@{A=0.55d;B=0.25d;C=0.15d;D=0.04d;E=0.01d}
$financeBridge=@{ PublishedMchEV=177d; OldDebt=28d; OldShares=0.782d; OctReportedDebt=39.5d; OctCash=7.326d }
$annual=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual-corrected.csv')
$q4revenue[2029]=$q4revenue[2028]/$fiscalRevenue[2028]*$fiscalRevenue[2029]
$q4NetIncome[2029]=$q4NetIncome[2028]/$fiscalNetIncome[2028]*$fiscalNetIncome[2029]
$results=foreach($period in 1..2){
    $fiscalRemainder=2026+$period
    $nextFiscal=$fiscalRemainder+1
    $streetRevenue=$fiscalRevenue[$nextFiscal]+$piece*($q4revenue[$fiscalRemainder]-$q4revenue[$nextFiscal])
    $streetNI=$fiscalNetIncome[$nextFiscal]+$piece*($q4NetIncome[$fiscalRemainder]-$q4NetIncome[$nextFiscal])
    $periodRows=$annual.Where({[int]$_.P -eq $period})
    $a=$periodRows.Where({$_.Id -eq 'A'})[0]
    $mostLikelyRevenue=[decimal]$a.Revenue
    $mostLikelyNet=[decimal]$a.NetIncome
    $aggregateSales=0d
    $aggregateNI=0d
    foreach($case in $periodRows) {
        $aggregateSales+=$p[$case.Id]*[decimal]$case.Revenue
        $aggregateNI+=$p[$case.Id]*[decimal]$case.NetIncome
    }
    $scale=($streetRevenue-$mostLikelyRevenue)*$mostLikelyNet/$mostLikelyRevenue
    $gap=$streetNI-$mostLikelyNet
    [pscustomobject]@{
        Period=$period;StreetSales=$streetRevenue;StreetNI=$streetNI;StreetEPS=$streetNI/$valuationShares
        ModelSales=$aggregateSales/(1d-$p.E);ModelNI=$aggregateNI/(1d-$p.E);ModelEPS=$aggregateNI/(1d-$p.E)/$valuationShares
        KnownContributionSales=$aggregateSales;KnownContributionNI=$aggregateNI;KnownContributionEPS=$aggregateNI/$valuationShares
        ASales=$mostLikelyRevenue;ANI=$mostLikelyNet;AEPS=$mostLikelyNet/$valuationShares
        NIGap=$gap;Scale=$scale;BasisPlusMargin=$gap-$scale
    }
}
$results | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$results | Format-List
[pscustomobject]@{
    ImpliedFY29Q4Revenue=$q4revenue[2029];ImpliedFY29Q4NetIncome=$q4NetIncome[2029]
    MchCommonBridge=($financeBridge.PublishedMchEV-$financeBridge.OctReportedDebt+$financeBridge.OctCash)/$valuationShares
} | Format-List
