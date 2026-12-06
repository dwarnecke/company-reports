[datetime]$ValuationDate = '2026-12-04'
[decimal]$Shares = 76.090776
$FiscalEstimates = @(
    [pscustomobject]@{ End = [datetime]'2027-09-30'; Revenue = [decimal]14900; Net = [decimal]136.5; Eps = [decimal]1.63 }
    [pscustomobject]@{ End = [datetime]'2028-09-30'; Revenue = [decimal]15200; Net = [decimal]163.4; Eps = [decimal]2.40 }
    [pscustomobject]@{ End = [datetime]'2029-09-30'; Revenue = [decimal]15300; Net = [decimal]192.7; Eps = [decimal]3.01 }
)
$Rows = Import-Csv (Join-Path $PSScriptRoot '03-refute-independent-years.csv')
$Cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-checked-outcomes.csv') |
    Where-Object { $_.ID -in @('A', 'B', 'C') }
$Schedules = @{}
foreach ($Case in $Cases) {
    $Schedules[$Case.ID] = @($Rows | Where-Object { $_.ID -eq $Case.ID })
}

$Rebased = foreach ($Period in (1..2)) {
    $Fiscal1 = $FiscalEstimates[$Period - 1]
    $Fiscal2 = $FiscalEstimates[$Period]
    $Start = $ValuationDate.AddYears($Period - 1)
    $End = $ValuationDate.AddYears($Period)
    [decimal]$Fraction1 = [decimal]($Fiscal1.End - $Start).Days / ($Fiscal1.End - $Fiscal1.End.AddYears(-1)).Days
    [decimal]$Fraction2 = [decimal]($End - $Fiscal1.End).Days / ($Fiscal2.End - $Fiscal1.End).Days
    [decimal]$Revenue = $Fiscal1.Revenue * $Fraction1 + $Fiscal2.Revenue * $Fraction2
    [decimal]$Net = $Fiscal1.Net * $Fraction1 + $Fiscal2.Net * $Fraction2
    [decimal]$Mass = 0
    [decimal]$WeightedRevenue = 0
    [decimal]$WeightedNet = 0
    foreach ($Case in $Cases) {
        $CaseYear = $Schedules[$Case.ID][$Period - 1]
        [decimal]$Weight = $Case.Probability
        $Mass += $Weight
        $WeightedRevenue += $Weight * [decimal]$CaseYear.Revenue
        $WeightedNet += $Weight * [decimal]$CaseYear.CommonIncome
    }
    $MostLikely = $Schedules['A'][$Period - 1]
    [decimal]$BaseRevenue = $MostLikely.Revenue
    [decimal]$BaseNet = $MostLikely.CommonIncome
    [decimal]$NetGap = $Net - $BaseNet
    [decimal]$Scale = ($Revenue - $BaseRevenue) * ($BaseNet / $BaseRevenue)
    [pscustomobject]@{
        Period = $Period
        End = $End.ToString('yyyy-MM-dd')
        SourceFraction1 = $Fraction1
        SourceFraction2 = $Fraction2
        ConsensusRevenue = $Revenue
        ConsensusNet = $Net
        ConsensusEpsAtFixedShares = $Net / $Shares
        ConsensusBlendedAsPublishedEps = $Fiscal1.Eps * $Fraction1 + $Fiscal2.Eps * $Fraction2
        WeightedConditionalRevenue = $WeightedRevenue / $Mass
        WeightedConditionalNet = $WeightedNet / $Mass
        WeightedConditionalEps = $WeightedNet / $Mass / $Shares
        BaseRevenue = $BaseRevenue
        BaseNet = $BaseNet
        BaseEps = $BaseNet / $Shares
        NetGap = $NetGap
        Scale = $Scale
        BasisPlusMargin = $NetGap - $Scale
    }
}
$Rebased | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$Rebased | Format-List
