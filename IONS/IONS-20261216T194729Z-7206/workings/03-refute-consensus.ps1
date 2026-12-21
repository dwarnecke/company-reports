$ErrorActionPreference = 'Stop'

# MarketScreener Financial Calendar, Sales/Net Income/EPS, retrieved 2026-12-16.
[decimal[]]$sales = @(923, 1147, 1513)
[decimal[]]$income = @(-539, -484, -221)
[decimal[]]$vendorEps = @(-3.30, -2.94, -1.31)
# Ionis September 2026 10-Q, statement of operations and cover.
[decimal]$nineMonthSales = 756.762
[decimal]$nineMonthNi = -317.145
[decimal]$shares = [decimal]166.545100 + [decimal]5.842275 + [decimal]10.685102*[decimal]37.74/[decimal]76.30
[decimal]$solventProbability = 0.95
$baseRows = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus-basis.csv'))

[decimal]$stubSales = $sales[0]-$nineMonthSales
[decimal]$stubNi = $income[0]-$nineMonthNi
[decimal[]]$rebasedSales = @(
    ($stubSales*15/92+$sales[1]*350/365),
    ($sales[1]*15/365+$sales[2]*351/366)
)
[decimal[]]$rebasedIncome = @(
    ($stubNi*15/92+$income[1]*350/365),
    ($income[1]*15/365+$income[2]*351/366)
)
$records = @(for ($i=0; $i -lt 2; $i++) {
    $case = $baseRows[$i]
    [decimal]$gap = $rebasedIncome[$i]-[decimal]$case.ANI
    [decimal]$scale = ($rebasedSales[$i]-[decimal]$case.ASales)*([decimal]$case.ANI/[decimal]$case.ASales)
    [pscustomobject]@{Period=$i+1;ConsensusSales=$rebasedSales[$i];ConsensusNI=$rebasedIncome[$i];ConsensusEPS=$rebasedIncome[$i]/$shares;AGap=$gap;Scale=$scale;UnsplitBasisAndMargin=$gap-$scale;SolventWeightedSales=[decimal]$case.WeightedSales/$solventProbability;SolventWeightedNi=[decimal]$case.WeightedNI/$solventProbability;SolventWeightedEps=[decimal]$case.WeightedEPS/$solventProbability}
})
'Consensus FY26 Q4 implied sales {0:N3}, NI {1:N3}, source FY26/27/28 EPS {2}' -f $stubSales,$stubNi,($vendorEps -join ', ')
$records | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$records | ConvertTo-Csv -NoTypeInformation
