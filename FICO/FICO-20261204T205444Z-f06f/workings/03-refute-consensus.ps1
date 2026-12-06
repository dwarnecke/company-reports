$ErrorActionPreference = 'Stop'

# MarketScreener projected income statement (annual and quarterly), retrieved December 4, 2026.
$annualSales = [decimal[]](2590,2758,2827)
$annualNet = [decimal[]](828.7,947,977.4)
$firstQuarterSales = [decimal[]](609.6,636.2,0)
$firstQuarterNet = [decimal[]](177.5,194.9,0)
$elapsed = [decimal]65/[decimal]92
$firstQuarterSales[2] = $annualSales[2]*$firstQuarterSales[1]/$annualSales[1]
$firstQuarterNet[2] = $annualNet[2]*$firstQuarterNet[1]/$annualNet[1]
$shares = [decimal]21.493929
$weights = [ordered]@{ A=[decimal]0.30; B=[decimal]0.40; C=[decimal]0.20; D=[decimal]0.08 }
$survivalWeight = [decimal]0.98
$filingQ1Sales = [decimal]511.959
$filingFySales = [decimal]2534.873
$otherBaseSales = [decimal[]](2650,2850,3100) # FactorsToday November 5 base case
$otherBaseMargin = [decimal[]](0.52,0.53,0.54)
$outsideRollover = $elapsed*$filingQ1Sales/$filingFySales

if (([decimal]0.1+[decimal]0.2) -ne [decimal]0.3) { throw 'Decimal test failed' }
$rebased = foreach($i in 0,1) {
    $sales = $annualSales[$i] + $elapsed*($firstQuarterSales[$i+1]-$firstQuarterSales[$i])
    $net = $annualNet[$i] + $elapsed*($firstQuarterNet[$i+1]-$firstQuarterNet[$i])
    $weightedSales = [decimal]0
    $weightedNet = [decimal]0
    foreach($key in $weights.Keys) {
        $s = Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$key.csv")
        $p = $s[$i]
        $weightedSales += $weights[$key]*[decimal]$p.Revenue
        $weightedNet += $weights[$key]*[decimal]$p.NI
        if ($key -eq 'B') { $baseSales=[decimal]$p.Revenue; $baseNet=[decimal]$p.NI; $baseOperating=[decimal]$p.EBIT }
    }
    $gap = $net-$baseNet
    $scale = ($sales-$baseSales)*$baseNet/$baseSales
    $unallocated = $gap-$scale
    $outsideSales = $otherBaseSales[$i] + $outsideRollover*($otherBaseSales[$i+1]-$otherBaseSales[$i])
    $outsideEbit = $otherBaseSales[$i]*$otherBaseMargin[$i] + $outsideRollover*($otherBaseSales[$i+1]*$otherBaseMargin[$i+1]-$otherBaseSales[$i]*$otherBaseMargin[$i])
    [pscustomobject]@{
        Period=$i+1; ConsensusSales=$sales; ConsensusNet=$net; ConsensusEps=$net/$shares
        SurvivalSales=$weightedSales/$survivalWeight; SurvivalNet=$weightedNet/$survivalWeight; SurvivalEps=$weightedNet/$survivalWeight/$shares
        WeightedContributionSales=$weightedSales; WeightedContributionNet=$weightedNet; WeightedContributionEps=$weightedNet/$shares
        BSell=$baseSales; BNet=$baseNet; BEps=$baseNet/$shares; BEbit=$baseOperating
        Gap=$gap; Scale=$scale; MarginAndUnknownBasis=$unallocated
        OutsideSales=$outsideSales; OutsideEbit=$outsideEbit; OutsideMargin=$outsideEbit/$outsideSales
    }
}
if ($rebased.Count -ne 2) { throw 'Missing consensus period' }
$rebased | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
'Source Q1 FY29 proportional proxy: sales {0:N3}, net income {1:N3}' -f $firstQuarterSales[2],$firstQuarterNet[2]
foreach($row in $rebased) {
    foreach($item in $row.PSObject.Properties) {
        '{0}: {1:N4}' -f $item.Name,$item.Value
    }
}
