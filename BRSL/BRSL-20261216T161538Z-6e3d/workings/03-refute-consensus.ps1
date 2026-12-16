$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement and Share Data, retrieved 2026-12-16.
# True vintage varies by analyst within each mean. The series are USD millions.
$providerShares = [decimal]'181.452'
$shares = [decimal]'181.5'
$fiscalRevenue = [decimal[]]@(2443,2525,2642)
$fiscalNI = [decimal[]]@(108.5,114.2,148.4)
$fiscalEPS = [decimal[]]@(.5858,.6388,.8431)
$fourthQuarterRevenue = [decimal[]]@(663,672.6,($fiscalRevenue[2] - [decimal]'636.6' - [decimal]'643.5' - [decimal]'632.1'))
$ninetyTwoDayStub = 15 / [decimal]92
$incomeTail = [decimal[]]@(([decimal]'15.65' * $ninetyTwoDayStub),(26 * $ninetyTwoDayStub),($fiscalNI[2] * 15 / [decimal]366))
$cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$byID = @{}
foreach ($id in @('A','B','C','D','F')) { $byID[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")) }

$comparisons = foreach ($p in 1..2) {
    $prior = $p - 1
    $slot = $byID.A[$prior]
    $consensusRevenue = $fiscalRevenue[$p] + ($fourthQuarterRevenue[$prior] - $fourthQuarterRevenue[$p]) * $ninetyTwoDayStub
    $consensusIncome = $fiscalNI[$p] + $incomeTail[$prior] - $incomeTail[$p]
    $publisherEPS = ($fiscalEPS[$p] + $fiscalEPS[$prior] * 15 / [decimal]365 - $fiscalEPS[$p] * 15 / (365 + $prior)) * $providerShares / $shares
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($case in $cases) {
        $operating = $case.ID
        # The late-2029 restructuring is valued by recovery. Use core operations for the
        # first two periods solely in this operating comparison.
        if ($case.ID -eq 'E') { $operating = 'A' }
        $weightedRevenue += [decimal]$byID[$operating][$prior].Revenue * [decimal]$case.Probability
        $weightedIncome += [decimal]$byID[$operating][$prior].CommonNI * [decimal]$case.Probability
    }
    $gap = $consensusIncome - [decimal]$slot.CommonNI
    $scale = ($consensusRevenue - [decimal]$slot.Revenue) * [decimal]$slot.CommonNI / [decimal]$slot.Revenue
    [pscustomobject]@{
        Period=$p; ModelRevenue=[decimal]$slot.Revenue; ModelNI=[decimal]$slot.CommonNI; ModelEPS=[decimal]$slot.CommonNI/$shares;
        WeightedRevenue=$weightedRevenue; WeightedNI=$weightedIncome; WeightedEPS=$weightedIncome/$shares;
        ConsensusRevenue=$consensusRevenue; ConsensusNI=$consensusIncome; ConsensusEPS=$consensusIncome / $shares;
        PublisherEPS=$publisherEPS; Gap=$gap; Scale=$scale; UnallocatedBasisAndMargin=($gap - $scale);
        ModelAdjustedEBITDA=([decimal]$slot.EBIT+[decimal]$slot.LicenceAmort+[decimal]$slot.GroupDA+[decimal]$slot.SBC)
    }
}
$comparisons | Format-List
$comparisons | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
