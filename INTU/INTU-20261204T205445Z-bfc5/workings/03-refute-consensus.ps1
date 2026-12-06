$ErrorActionPreference = 'Stop'

# MarketScreener Projected Income Statement annual and quarterly tables, retrieved 2026-12-04.
# USD billions, in FY27 / FY28 / FY29 order. Actual October FY27 inputs independently checked in Intuit's 10-Q.
$annualSales = [decimal[]]('23.156','25.002','26.737')
$annualNI = [decimal[]]('5.446','6.161','6.881')
$firstQuarterSales = [decimal[]]('4.354','4.751','5.284')
$firstQuarterNI = [decimal[]]('.695','.7199','.932')
$secondQuarterSales = [decimal[]]('4.945','5.399',0)
$secondQuarterNI = [decimal[]]('.6904','.7926',0)
$q2Fraction = [decimal]34/92
$secondQuarterSales[2] = $secondQuarterSales[1]*$annualSales[2]/$annualSales[1]
$secondQuarterNI[2] = $secondQuarterNI[1]*$annualNI[2]/$annualNI[1]

if (([decimal]'1.1'*[decimal]'1.1') -ne [decimal]'1.21') { throw 'Decimal check failed.' }
$model = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -AsObject
$modelA = $model.Outcomes[0]
for ($i=0; $i -lt 2; $i++) {
    $revenue = $annualSales[$i]+($firstQuarterSales[$i+1]-$firstQuarterSales[$i])+
        $q2Fraction*($secondQuarterSales[$i+1]-$secondQuarterSales[$i])
    $netIncome = $annualNI[$i]+($firstQuarterNI[$i+1]-$firstQuarterNI[$i])+
        $q2Fraction*($secondQuarterNI[$i+1]-$secondQuarterNI[$i])
    $weightedRevenue=[decimal]0
    $weightedIncome=[decimal]0
    foreach($o in $model.Outcomes) {
        if ($o.ID -eq 'G') { continue }
        $weightedRevenue+=$o.Probability*$o.Rows[$i].Sales
        $weightedIncome+=$o.Probability*$o.Rows[$i].NI
    }
    $a = $modelA.Rows[$i]
    $scale = ($revenue-$a.Sales)*$a.NI/$a.Sales
    $netGap = $netIncome-$a.NI
    [pscustomobject]@{
        Period=$i+1; ConsensusSales=$revenue; ConsensusNI=$netIncome; RebasingConsensusEPS=$netIncome/$model.Shares
        WeightedSales=$weightedRevenue; WeightedNI=$weightedIncome; WeightedEPS=$weightedIncome/$model.Shares
        ASales=$a.Sales; ANI=$a.NI; AEPS=$a.NI/$model.Shares
        NIGap=$netGap; Scale=$scale; UnseparatedBasisAndMargin=$netGap-$scale
    }
}
