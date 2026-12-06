[CmdletBinding()]
param()

$ErrorActionPreference='Stop'

# MarketScreener projected income statement, annual and quarterly, retrieved December 4, 2026.
$annualEquipment = @([decimal]44.027,[decimal]48.107)
$annualIncome = @([decimal]5.165,[decimal]6.714)
$quarterEquipment = @([decimal]8.459,[decimal]9.326)
$quarterIncome = @([decimal]0.7841,[decimal]0.9162)
# QDD published FY28/29 adjacent growth. Use only to proxy each missing Q1 FY29 stub.
$qddEquipment = @([decimal]48.501,[decimal]52.639)
$qddEps = @([decimal]25.57,[decimal]31.57)
$impliedQ129Equipment = $quarterEquipment[1]*($qddEquipment[1]/$qddEquipment[0])
$impliedQ129Income = $quarterIncome[1]*($qddEps[1]/$qddEps[0])
$quarterEquipment += $impliedQ129Equipment
$quarterIncome += $impliedQ129Income
$dayFractions = @(([decimal]33/91),([decimal]34/91),([decimal]36/91))
$shares = [decimal]0.2706
$p = [ordered]@{A=[decimal]0.65;B=[decimal]0.25;C=[decimal]0.08}
$surviving = [decimal]0.98
$forecast=@{}
foreach ($case in $p.Keys) { $forecast[$case]=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-audit-$case.csv") }

function Read-Equipment($row) { return [decimal]$row.Ppa+[decimal]$row.Sat+[decimal]$row.Cf }

'Illustrative Q1 2029 sales {0:F6} and income {1:F6}; Slate Finch restated only for shares {2:F6}' -f $impliedQ129Equipment,$impliedQ129Income,([decimal]208.84*[decimal]271.7/[decimal]270.6)
for ($period=0;$period -lt 2;$period++) {
    $estimatedSales = $annualEquipment[$period]-$dayFractions[$period]*$quarterEquipment[$period]+$dayFractions[$period+1]*$quarterEquipment[$period+1]
    $estimatedIncome = $annualIncome[$period]-$dayFractions[$period]*$quarterIncome[$period]+$dayFractions[$period+1]*$quarterIncome[$period+1]
    $base = $forecast.A[$period]
    $modelEquipment = Read-Equipment $base
    $modelIncome = [decimal]$base.Income
    $gap = $estimatedIncome-$modelIncome
    $scale = ($estimatedSales-$modelEquipment)*($modelIncome/$modelEquipment)
    $weightedSales = [decimal]0; $weightedIncome = [decimal]0; $weightedConsolidated = [decimal]0
    foreach ($case in $p.Keys) {
        $weightedSales += $p[$case]*(Read-Equipment $forecast[$case][$period])
        $weightedIncome += $p[$case]*[decimal]($forecast[$case][$period].Income)
        $weightedConsolidated += $p[$case]*[decimal]($forecast[$case][$period].Revenue)
    }
    'P{0} consensus equipment {1:F6} income {2:F6} EPS {3:F6}; A equipment {4:F6}, consolidated {5:F6}, income {6:F6}, EPS {7:F6}; gap {8:F6}, equipment scale {9:F6}, residual {10:F6}' -f ($period+1),$estimatedSales,$estimatedIncome,($estimatedIncome/$shares),$modelEquipment,[decimal]$base.Revenue,$modelIncome,($modelIncome/$shares),$gap,$scale,($gap-$scale)
    'P{0} conditional weighted equipment {1:F6} consolidated {2:F6} income {3:F6} EPS {4:F6}' -f ($period+1),($weightedSales/$surviving),($weightedConsolidated/$surviving),($weightedIncome/$surviving),($weightedIncome/$surviving/$shares)
}
