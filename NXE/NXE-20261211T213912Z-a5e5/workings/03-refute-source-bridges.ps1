$ErrorActionPreference = 'Stop'
$fx = [decimal]1.4371
$cadSourceFigures = [ordered]@{
    RedCloudNav=[decimal]17; RedCloudTarget=[decimal]23.75
    PeraltaBase=[decimal]9.28; PeraltaJoint=[decimal]6.27
    PeraltaRemainingCapex=2050; PeraltaProjectedEquity=950; PeraltaProjectedDebt=1500; PeraltaIncrementalCapex=350
    FiledSeptemberCashAndShortInvestments=[decimal]821.570; FiledUraniumCost=[decimal]341.150
    FiledIsoCarrying=[decimal]181.010; FiledIsoFair=[decimal]229.721
    ManagementPeakConstructionSpend=600; FiledQ3CapexAndAdvances=[decimal]109.817
}
$quarterEndInvestedBeforeFloor = ([decimal]979.026 - [decimal]3.312 + [decimal]161.796 + [decimal]5.926 + [decimal]9.856 - [decimal]67.308 + [decimal]5.266 - [decimal]5.455) / $fx
$previousYearInvestedBeforeFloor = ([decimal]7.565 - [decimal]3.907 + [decimal]812.270 + [decimal]2.232 + [decimal]21.732 - [decimal]40.347 - [decimal]5.455 + [decimal]8) / $fx
$operatingCashFloor = [decimal]60
$trailingEbit = [decimal]-136.188 / $fx
$avgInvested = ($quarterEndInvestedBeforeFloor + $previousYearInvestedBeforeFloor) / 2 + $operatingCashFloor
$constructionDesignKt = [decimal]455
$pcePeriod10FeedKt = [decimal]560
$designDaily = [decimal]1.3

if (([decimal]2 / [decimal]1.25) -ne [decimal]1.6) { throw 'Known currency calculation failed.' }
foreach ($item in $cadSourceFigures.GetEnumerator()) {
    '{0} | CAD {1:F3} | USD {2:F6}' -f $item.Key,$item.Value,([decimal]$item.Value / $fx)
}
'Quarter FY equivalent capital and advances {0:F6}' -f ($cadSourceFigures.FiledQ3CapexAndAdvances * 4 / $fx)
'Historical TTM EBIT {0:F6} | avg invested {1:F6} | ROIC {2:P4}' -f $trailingEbit,$avgInvested,($trailingEbit/$avgInvested)
'PCE feed above design annual {0:P4} | above 365-day theoretical maximum {1:P4}' -f ($pcePeriod10FeedKt / $constructionDesignKt - 1),($pcePeriod10FeedKt / ($designDaily * 365) - 1)
