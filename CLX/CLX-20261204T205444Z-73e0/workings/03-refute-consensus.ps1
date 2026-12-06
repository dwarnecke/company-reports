$ErrorActionPreference = 'Stop'

# MarketScreener CLX Financials, Projected Income Statement, accessed 2026-12-04.
# Quarterly panel columns: FY27 Q2, Q3, Q4; FY28 Q1, Q2, Q3, Q4; FY29 Q1.
$quarterSales = [decimal[]]@(1874, 1885, 1978, 1933, 1911, 1924, 2005, 1958)
$quarterIncome = [decimal[]]@(114.9, 187.1, 201.5, 188.4, 169.3, 200.2, 230.5, 180.9)
$quarterInterest = [decimal[]]@(52.48, 52.12, 52.35, 51.17, 51.43, 50.47, 50.3)
$fiscal29Sales = [decimal]8009
$fiscal29Income = [decimal]805.1
$shares = [decimal]121.555396
$fullQuarterDays = [decimal]92
$octToCut = [decimal]65 / $fullQuarterDays
$afterCut = [decimal]27 / $fullQuarterDays

function Get-P1([decimal[]]$quarters) {
    return $afterCut * $quarters[0] + $quarters[1] + $quarters[2] + $quarters[3] + $octToCut * $quarters[4]
}

function Get-P2([decimal[]]$quarters, [decimal]$fiscal29) {
    $seasonalQ2Share = $quarters[4] / ($quarters[4] + $quarters[5] + $quarters[6])
    $estimatedQ2FY29 = ($fiscal29 - $quarters[7]) * $seasonalQ2Share
    return $afterCut * $quarters[4] + $quarters[5] + $quarters[6] + $quarters[7] + $octToCut * $estimatedQ2FY29
}

$consensusSales = @((Get-P1 $quarterSales), (Get-P2 $quarterSales $fiscal29Sales))
$consensusIncome = @((Get-P1 $quarterIncome), (Get-P2 $quarterIncome $fiscal29Income))
$modelValues = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$probabilities = @{}
foreach ($row in $modelValues) { $probabilities[$row.ID] = [decimal]$row.Probability }
$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$calc = foreach ($year in 1..2) {
    $forecast = @($schedules | Where-Object { [int]$_.Year -eq $year })
    $a = $forecast | Where-Object ID -eq 'A'
    $weightedSales = $weightedIncome = [decimal]0
    foreach ($row in $forecast) {
        $weightedSales += $probabilities[$row.ID] * [decimal]$row.Sales
        $weightedIncome += $probabilities[$row.ID] * [decimal]$row.NetIncome
    }
    $leadSales = [decimal]$a.Sales
    $leadIncome = [decimal]$a.NetIncome
    $outsideSales = $consensusSales[$year - 1]
    $outsideIncome = $consensusIncome[$year - 1]
    $gap = $outsideIncome - $leadIncome
    $scale = ($outsideSales - $leadSales) * ($leadIncome / $leadSales)
    [pscustomobject]@{
        Period = $year; ConsensusSales = $outsideSales; ConsensusIncome = $outsideIncome
        ConsensusEPS = $outsideIncome / $shares; WeightedSales = $weightedSales; WeightedIncome = $weightedIncome
        WeightedEPS = $weightedIncome / $shares; LeadSales = $leadSales; LeadIncome = $leadIncome; LeadEPS = $leadIncome / $shares
        Gap = $gap; Basis = 'Not computable'; Scale = $scale; Margin = 'Not computable'; CombinedBasisMargin = $gap - $scale
    }
}
$calc | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$calc | ConvertTo-Json
'Rebased consensus P1 interest (USDm): ' + (Get-P1 $quarterInterest)
