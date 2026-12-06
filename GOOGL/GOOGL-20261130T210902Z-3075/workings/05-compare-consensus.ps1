$ErrorActionPreference = 'Stop'
# MarketScreener consolidated projections observed 2026-11-30, USD billions.
# Q4 2028 is the annual mean less the three published quarterly means.
$rowsSource = @(
    [pscustomobject]@{Time='2026Q4'; Sales=142.293; Net=39.234; EBIT=46.526; EBT=47.390; Interest=-.967}
    [pscustomobject]@{Time='2027Q1'; Sales=140.889; Net=41.584; EBIT=48.681; EBT=50.177; Interest=-1.282}
    [pscustomobject]@{Time='2027Q2'; Sales=152.042; Net=44.692; EBIT=51.621; EBT=53.618; Interest=-1.558}
    [pscustomobject]@{Time='2027Q3'; Sales=163.504; Net=47.756; EBIT=54.897; EBT=57.576; Interest=-1.542}
    [pscustomobject]@{Time='2027Q4'; Sales=178.473; Net=51.510; EBIT=61.290; EBT=62.970; Interest=-1.526}
    [pscustomobject]@{Time='2028Q1'; Sales=172.711; Net=54.289; EBIT=63.441; EBT=64.780; Interest=-1.761}
    [pscustomobject]@{Time='2028Q2'; Sales=186.758; Net=57.840; EBIT=67.184; EBT=69.065; Interest=-1.995}
    [pscustomobject]@{Time='2028Q3'; Sales=197.622; Net=60.558; EBIT=70.990; EBT=72.405; Interest=-2.245}
    [pscustomobject]@{Time='2028FY'; Sales=783.971; Net=228.217; EBIT=272.610; EBT=276.130; Interest=-8.139}
)
$monthWeights = [decimal[]]@(([decimal]1/3),1,1,1,([decimal]2/3))
$columns = @('Sales','Net','EBIT','EBT','Interest')
$mostLikely = 'A'
$distressProbability = [decimal]'.01'
$constants = Import-Csv ./04-refute-constants.csv
$records = Import-Csv ./04-refute-schedules.csv
$cases = Import-Csv ./04-refute-values.csv
[decimal]$shares = $constants.Shares

function Rebase-QuarterWindow($quarterRows, [string]$column) {
    [decimal]$total = 0
    for ($j=0; $j -lt $monthWeights.Count; $j++) {
        $total += [decimal]$quarterRows[$j].$column * $monthWeights[$j]
    }
    return $total
}
if ((Rebase-QuarterWindow (@(3,1,1,1,6) | ForEach-Object { [pscustomobject]@{Test=$_} }) 'Test') -ne 8) {
    throw 'Decimal calendar check failed'
}
$stub = [ordered]@{Time='2028Q4 implied'}
foreach ($column in $columns) {
    $stub[$column] = [decimal]$rowsSource[8].$column - [decimal]$rowsSource[5].$column -
        [decimal]$rowsSource[6].$column - [decimal]$rowsSource[7].$column
}
$rowsSource[8] = [pscustomobject]$stub
$stub
$forecast = foreach ($period in 1,2) {
    $start = ($period-1)*4
    $quarterWindow = $rowsSource[$start..($start+4)]
    [decimal]$streetSales = Rebase-QuarterWindow $quarterWindow Sales
    [decimal]$streetNet = Rebase-QuarterWindow $quarterWindow Net
    [decimal]$streetEBIT = Rebase-QuarterWindow $quarterWindow EBIT
    [decimal]$streetEBT = Rebase-QuarterWindow $quarterWindow EBT
    [decimal]$streetInterest = Rebase-QuarterWindow $quarterWindow Interest
    [decimal]$weightedSales = 0
    [decimal]$weightedNet = 0
    [decimal]$totalWeight = 0
    foreach ($case in $cases) {
        $row = $records | Where-Object { $_.ID -eq $case.ID -and $_.Year -eq $period }
        [decimal]$weight = $case.P
        $weightedSales += $weight * [decimal]$row.Revenue
        $weightedNet += $weight * [decimal]$row.CommonNI
        $totalWeight += $weight
        if ($case.ID -eq $mostLikely) { $a = $row }
    }
    if ($totalWeight + $distressProbability -ne 1) { throw 'Probability check failed' }
    [decimal]$aMargin = [decimal]$a.CommonNI / [decimal]$a.Revenue
    [decimal]$scale = ($streetSales - [decimal]$a.Revenue) * $aMargin
    [decimal]$gap = $streetNet - [decimal]$a.CommonNI
    [decimal]$outsideNonOp = $streetEBT - $streetEBIT - $streetInterest
    [decimal]$outsideBasisProxy = $outsideNonOp * ($streetNet / $streetEBT)
    [pscustomobject][ordered]@{
        Period=$period; End=$a.Date
        ConsensusSales=$streetSales; ConsensusNet=$streetNet; ConsensusEPS=$streetNet/$shares
        WeightedSales=$weightedSales; WeightedNet=$weightedNet; WeightedEPS=$weightedNet/$shares
        ConditionalSales=$weightedSales/$totalWeight; ConditionalNet=$weightedNet/$totalWeight
        ConditionalEPS=$weightedNet/$totalWeight/$shares
        ASales=[decimal]$a.Revenue; ANet=[decimal]$a.CommonNI; AEPS=[decimal]$a.CommonNI/$shares
        ConsensusEBIT=$streetEBIT; ConsensusEBT=$streetEBT; ConsensusInterest=$streetInterest
        ConsensusOpMargin=$streetEBIT/$streetSales; AOpMargin=[decimal]$a.Margin; ANetMargin=$aMargin
        Gap=$gap; Scale=$scale; MarginPlusUnidentifiedBasis=$gap-$scale
        OutsideNonInterestNonOpProxy=$outsideNonOp; BasisProxy=$outsideBasisProxy
        MarginConditionalOnProxy=$gap-$scale-$outsideBasisProxy
    }
}
$forecast | Format-List
$forecast | Export-Csv -NoTypeInformation ./05-compare-consensus.csv

