$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# MarketScreener December 16 consensus, Financials / Quarterly results, USD bn except EPS.
[decimal[]]$streetSales = @(62.161D,67.380D,71.483D,75.083D,78.059D,78.849D,80.137D,81.316D)
[decimal[]]$streetNet = @(43.833D,47.372D,50.474D,52.329D,52.451D,51.639D,51.084D,50.616D)
[decimal[]]$streetEps = @(38.1D,41.6D,44.8D,47.2D,47.6D,47.8D,48.8D,49.9D)
[decimal]$fy29StreetSales = 311.941D
[decimal]$fy29StreetNet = 208.992D
[decimal]$fy29StreetEps = 187D

$ends = [System.Collections.Generic.List[datetime]]::new()
$ends.Add([datetime]'2026-09-03')
foreach ($j in 1..12) { $ends.Add($ends[$j-1].AddDays(91)) }

function Allocate-Series([decimal[]]$quarter, [decimal]$annual29, [int]$period) {
    [datetime]$start = $valuationDate.AddYears($period-1)
    [datetime]$end = $valuationDate.AddYears($period)
    [decimal]$sum = 0
    for ($j=0; $j -lt $ends.Count-1; $j++) {
        $first = $start
        if ($ends[$j] -gt $start) { $first = $ends[$j] }
        $last = $end
        if ($ends[$j+1] -lt $end) { $last = $ends[$j+1] }
        if ($last -le $first) { continue }
        [decimal]$nDays = ($last-$first).Days
        if ($j -lt $quarter.Count) {
            $sum += $quarter[$j]*$nDays/91D
        } else {
            $sum += $annual29*$nDays/364D
        }
    }
    return $sum
}

$forecastRows = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$consensus = foreach ($period in 1..2) {
    $pRows = $forecastRows | Where-Object P -eq $period
    $anchor = $pRows | Where-Object Id -eq 'A'
    [decimal]$modelSales = 0
    [decimal]$modelNet = 0
    foreach ($path in $pRows) {
        $modelSales += $cases[$path.Id].P * [decimal]$path.Sales
        $modelNet += $cases[$path.Id].P * [decimal]$path.Net
    }
    [decimal]$salesC = Allocate-Series $streetSales $fy29StreetSales $period
    [decimal]$netC = Allocate-Series $streetNet $fy29StreetNet $period
    [decimal]$epsC = Allocate-Series $streetEps $fy29StreetEps $period
    [decimal]$difference = $netC - [decimal]$anchor.Net
    [decimal]$scale = ($salesC - [decimal]$anchor.Sales) * ([decimal]$anchor.Net / [decimal]$anchor.Sales)
    [pscustomobject]@{
        P=$period; ConsensusSales=$salesC; ConsensusNet=$netC; EPS=$netC/$shares; StreetEPSAtSource=$epsC;
        ImpliedConsensusShares=$netC/$epsC; ModelSales=$modelSales; ModelNet=$modelNet; ModelEPS=$modelNet/$shares;
        AnchorSales=$anchor.Sales; AnchorNet=$anchor.Net; AnchorEPS=[decimal]$anchor.Net/$shares;
        Gap=$difference; Scale=$scale; BasisAndMargin=$difference-$scale
    }
}
$consensus | Format-List
$consensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
