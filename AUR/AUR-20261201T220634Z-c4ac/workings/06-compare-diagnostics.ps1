$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement. All dollar figures in USD millions.
# Each vector is revenue, net income, EBIT. Q4 2028 is derived from the FY less Q1–Q3.
$cy26q4 = @([decimal]3.161, [decimal]-253.8, [decimal]-251.5)
$cy27q1 = @([decimal]12.29, [decimal]-237.4, [decimal]-255.9)
$cy27q2 = @([decimal]26.4, [decimal]-265.8, [decimal]-261)
$cy27q3 = @([decimal]47.09, [decimal]-268.6, [decimal]-262.4)
$cy27q4 = @([decimal]70.6, [decimal]-272.2, [decimal]-276.2)
$cy28q1 = @([decimal]100, [decimal]-217, [decimal]-232)
$cy28q2 = @([decimal]122, [decimal]-200, [decimal]-215)
$cy28q3 = @([decimal]197.9, [decimal]-155, [decimal]-170)
$cy27 = @([decimal]150, [decimal]-1018, [decimal]-1024)
$cy28 = @([decimal]803.5, [decimal]-772.9, [decimal]-771.1)
$morningstarRate = [decimal]0.125
$dianaliticsRate = [decimal]0.14
$dianaliticsShares = [decimal]2300
$dianaliticsMultiple = [decimal]5
$dianaliticsHorizon = 4

. (Join-Path $PSScriptRoot '05-refute-independent.ps1') | Out-Null

function Reporting-Period($EarlyQ4, $Q1, $Q2, $Q3, $LateQ4) {
    foreach ($column in 0..2) {
        $EarlyQ4[$column]/3 + $Q1[$column] + $Q2[$column] + $Q3[$column] + 2*$LateQ4[$column]/3
    }
}

$sameQuarter = @(Reporting-Period @([decimal]30,[decimal]-60,[decimal]-30) @(0,0,0) @(0,0,0) @(0,0,0) @([decimal]30,[decimal]-60,[decimal]-30))
if ($sameQuarter[0] -ne 30 -or $sameQuarter[1] -ne -60) { throw 'Stub weighting check failed.' }

$cy28q4 = @(foreach ($column in 0..2) { $cy28[$column]-$cy28q1[$column]-$cy28q2[$column]-$cy28q3[$column] })
$cy27q4Annual = @(foreach ($column in 0..2) { $cy27[$column]-$cy27q1[$column]-$cy27q2[$column]-$cy27q3[$column] })
$outside1 = @(Reporting-Period $cy26q4 $cy27q1 $cy27q2 $cy27q3 $cy27q4)
$outside2 = @(Reporting-Period $cy27q4 $cy28q1 $cy28q2 $cy28q3 $cy28q4)

$basePaths = @{}
$basePrices = @{}
foreach ($profile in $profiles) {
    $basePaths[$profile.ID] = @(Make-Projection $profile)
    $basePrices[$profile.ID] = Price-Projection $basePaths[$profile.ID] $profile $baseRate $false $true $leverage
}

$continuingProbability = 1-$probabilities.D
foreach ($p in 1..2) {
    $i = $p-1
    $consensus = if ($p -eq 1) { $outside1 } else { $outside2 }
    $mostLikely = $basePrices.B.Rows[$i]
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in 'A','B','C') {
        $row = $basePrices[$id].Rows[$i]
        $weightedSales += $probabilities[$id]*$row.Sales
        $weightedIncome += $probabilities[$id]*$row.NetIncome
        Write-Output "P$p $id sales=$($row.Sales) NI=$($row.NetIncome) EBIT=$($row.EBIT)"
    }
    $gap = $consensus[1]-$mostLikely.NetIncome
    $scale = ($consensus[0]-$mostLikely.Sales)*$mostLikely.NetIncome/$mostLikely.Sales
    $belowEbit = ($consensus[1]-$consensus[2])-($mostLikely.NetIncome-$mostLikely.EBIT)
    $remainingMargin = $gap-$scale-$belowEbit
    if ($gap -ne $scale+$belowEbit+$remainingMargin) { throw 'Net income gap does not reconcile.' }
    Write-Output "P$p consensus sales=$($consensus[0]) NI=$($consensus[1]) EBIT=$($consensus[2]) EPS=$($consensus[1]/$shares)"
    Write-Output "P$p scenario B EPS=$($mostLikely.NetIncome/$shares)"
    Write-Output "P$p weighted continuing contribution sales=$weightedSales NI=$weightedIncome EPS=$($weightedIncome/$shares)"
    Write-Output "P$p conditional continuing sales=$($weightedSales/$continuingProbability) NI=$($weightedIncome/$continuingProbability) EPS=$($weightedIncome/$continuingProbability/$shares)"
    Write-Output "P$p gap=$gap; scale=$scale; combined below-EBIT difference=$belowEbit; remainder=$remainingMargin; gap less scale=$($gap-$scale)"
}
Write-Output "FY residual Q4 2028 (sales/NI/EBIT): $cy28q4"
Write-Output "Annual-control P1 (sales/NI/EBIT): $(Reporting-Period $cy26q4 $cy27q1 $cy27q2 $cy27q3 $cy27q4Annual)"
Write-Output "Annual-control P2 (sales/NI/EBIT): $(Reporting-Period $cy27q4Annual $cy28q1 $cy28q2 $cy28q3 $cy28q4)"

function Bridge-Value([decimal]$Discount,[decimal]$Return,[decimal]$Count,[int]$Horizon,[decimal]$Multiple) {
    $value = [decimal]0
    foreach ($profile in $profiles) {
        $id = $profile.ID
        $path = $basePaths[$id]
        $projection = Price-Projection $path $profile $Discount $false $true $leverage
        if ($Multiple -eq 0) {
            $annualPV = $projection.FlowPV
            $normalizedIncome = $projection.NOPAT
            $newInvestment = $longGrowth/$Return*$normalizedIncome
            $terminalPV = ($normalizedIncome-$newInvestment)/($Discount-$longGrowth)/(Compound $Discount $Horizon)
            $taxPV = $projection.TaxPV
        } else {
            $annualPV = [decimal]0
            foreach ($row in $projection.Rows[0..($Horizon-1)]) { $annualPV += $row.PV }
            $terminalPV = $Multiple*$path[$Horizon-1].Sales/(Compound $Discount $Horizon)
            $taxPV = [decimal]0
        }
        $value += $probabilities[$id]*[Math]::Max([decimal]0,($annualPV+$terminalPV+$taxPV+$excess)/$Count)
    }
    $value += $probabilities.D*$waterfall/(Compound $Discount $distressDate)/$Count
    $value
}

$startingValue = Bridge-Value $baseRate $baseRate $shares 10 0
if ([Math]::Abs($startingValue-$newWeighted) -gt [decimal]0.0000000001) { throw 'Refute valuation does not reproduce.' }
$mRate = Bridge-Value $morningstarRate $baseRate $shares 10 0
$mReturn = Bridge-Value $morningstarRate $morningstarRate $shares 10 0
$dRate = Bridge-Value $dianaliticsRate $baseRate $shares 10 0
$dShares = Bridge-Value $dianaliticsRate $baseRate $dianaliticsShares 10 0
$dMultiple = Bridge-Value $dianaliticsRate $baseRate $dianaliticsShares 10 $dianaliticsMultiple
$dHorizon = Bridge-Value $dianaliticsRate $baseRate $dianaliticsShares $dianaliticsHorizon $dianaliticsMultiple
Write-Output "Bridge starting $startingValue"
Write-Output "Morningstar discount effect=$($mRate-$startingValue) level=$mRate; R effect=$($mReturn-$mRate) level=$mReturn"
Write-Output "Dianalitics discount effect=$($dRate-$startingValue) level=$dRate; shares effect=$($dShares-$dRate) level=$dShares; multiple effect=$($dMultiple-$dShares) level=$dMultiple; horizon effect=$($dHorizon-$dMultiple) level=$dHorizon"
