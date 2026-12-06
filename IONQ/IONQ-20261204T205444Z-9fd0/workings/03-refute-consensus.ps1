$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# MarketScreener IONQ Financials, Dec 4 snapshot, quarterly and annual projected income statements.
# Columns: revenue, operating earnings, pretax earnings, net earnings. USD millions.
$marketQ4 = [decimal[]]@(191.9,-332.1,-388.7,-349.2)
$marketFY27 = [decimal[]]@(874.1,-1341,-1441,-1380)
$marketFY28 = [decimal[]]@(1137,-1297,-1443,-1351)
$calendarFY26 = [datetime]'2026-12-31'
$calendarFY27 = $calendarFY26.AddYears(1)
$calendarFY28 = $calendarFY27.AddYears(1)
$q4Start = $calendarFY26.AddMonths(-3)
$p1 = $valuationDate.AddYears(1)
$p2 = $valuationDate.AddYears(2)
$fileRows = @{}
foreach ($id in 'A','B','C','E') {
    $fileRows[$id] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-changed-$id.csv")
}

if (([decimal]1.10*[decimal]1.10) -ne [decimal]1.21) { throw 'Decimal control failed.' }
$stub1 = [decimal]($calendarFY26-$valuationDate).Days / ($calendarFY26-$q4Start).Days
$main1 = [decimal]($p1-$calendarFY26).Days / ($calendarFY27-$calendarFY26).Days
$stub2 = [decimal]($calendarFY27-$p1).Days / ($calendarFY27-$calendarFY26).Days
$main2 = [decimal]($p2-$calendarFY27).Days / ($calendarFY28-$calendarFY27).Days
$periodTuples = @(
    ,@($marketQ4,$marketFY27,$stub1,$main1)
    ,@($marketFY27,$marketFY28,$stub2,$main2)
)
$solventWeight = [decimal]1 - $pathWeights.D
'P1 factors {0:F12}/{1:F12}. P2 factors {2:F12}/{3:F12}.' -f $stub1,$main1,$stub2,$main2
for ($i=0; $i -lt 2; $i++) {
    $base, $next, $firstFactor, $mainFactor = $periodTuples[$i]
    $period = $i+1
    $outside = for ($j=0; $j -lt 4; $j++) { $base[$j]*$firstFactor + $next[$j]*$mainFactor }
    $most = $fileRows.C[$i]
    $wRev = $wNi = [decimal]0
    foreach ($id in 'A','B','C','E') {
        $wRev += [decimal]$fileRows[$id][$i].Revenue * $pathWeights[$id]
        $wNi += [decimal]$fileRows[$id][$i].EarningsCommon * $pathWeights[$id]
    }
    $wRev /= $solventWeight
    $wNi /= $solventWeight
    $mostRev = [decimal]$most.Revenue
    $mostNi = [decimal]$most.EarningsCommon
    $mostEbit = [decimal]$most.EBIT
    $mostEbt = $mostEbit - [decimal]$most.Interest
    $outsideFinancial = $outside[2] - $outside[1]
    $outsideTaxNci = $outside[3] - $outside[2]
    $financialBasis = $outsideFinancial - ($mostEbt-$mostEbit)
    $taxNciBasis = $outsideTaxNci - ($mostNi-$mostEbt)
    $basis = $financialBasis+$taxNciBasis
    $scale = ($outside[0]-$mostRev)*$mostNi/$mostRev
    $gap = $outside[3]-$mostNi
    $margin = $gap-$basis-$scale
    if ([Math]::Abs($basis+$scale+$margin-$gap) -gt [decimal]0.00000001) { throw 'Gap does not balance.' }
    'P{0} consensus revenue / EBIT / EBT / NI / rebased EPS {1:F4} / {2:F4} / {3:F4} / {4:F4} / {5:F4}' -f $period,$outside[0],$outside[1],$outside[2],$outside[3],($outside[3]/$shares)
    'P{0} model conditional weighted revenue / NI / EPS {1:F4} / {2:F4} / {3:F4}' -f $period,$wRev,$wNi,($wNi/$shares)
    'P{0} model C revenue / NI / EPS {1:F4} / {2:F4} / {3:F4}' -f $period,$mostRev,$mostNi,($mostNi/$shares)
    'P{0} gap / basis / scale / margin {1:F4} / {2:F4} / {3:F4} / {4:F4}. Basis details financial and other {5:F4} vs {6:F4}; tax and NCI {7:F4} vs {8:F4}' -f $period,$gap,$basis,$scale,$margin,$outsideFinancial,($mostEbt-$mostEbit),$outsideTaxNci,($mostNi-$mostEbt)
}
