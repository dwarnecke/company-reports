$ErrorActionPreference = 'Stop'
# MarketScreener US Nebius Financials, December 16 snapshot, annual and quarterly projections.
# Financial amounts in USD billions, from the site's published USD million figures.
$annual = @{
    2027 = @{ Revenue=[decimal]12.352; NI=[decimal]-1.148; EBIT=[decimal]-0.3869; Interest=[decimal]1.385; EPS=[decimal]-5.29 }
    2028 = @{ Revenue=[decimal]26.127; NI=[decimal]0.8275; EBIT=[decimal]3.068; Interest=[decimal]2.385; EPS=[decimal]0.8389 }
}
$q4 = @{
    2026 = @{ Revenue=[decimal]1.220; NI=[decimal]-0.3167; EBIT=[decimal]-0.2082; Interest=[decimal]0.1545 }
    2027 = @{ Revenue=[decimal]4.524; NI=[decimal]-0.1770; EBIT=[decimal]0.1646; Interest=[decimal]0.5385 }
    2028 = @{ Revenue=([decimal]26.127-[decimal]5.276-[decimal]6.210-[decimal]7.380); NI=([decimal]0.8275+[decimal]0.0305-[decimal]0.121-[decimal]0.4248); EBIT=([decimal]3.068-[decimal]0.6098-[decimal]0.7496-[decimal]0.902); Interest=([decimal]2.385-[decimal]0.5729-[decimal]0.6372-[decimal]0.7089) }
}
$shares = [decimal]0.326197152
$model = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$modelRows = @{}
foreach ($id in @('A','B','C','D','F')) { $modelRows[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv")) }
$nights = [decimal]15/92
$output = @(foreach ($period in 1,2) {
    $year = 2026+$period
    $a = $modelRows.A[$period-1]
    $cons = @{}
    foreach ($field in @('Revenue','NI','EBIT','Interest')) { $cons[$field] = $annual[$year][$field]+$nights*($q4[$year-1][$field]-$q4[$year][$field]) }
    $sales = [decimal]0; $ni = [decimal]0
    foreach ($row in $model) {
        if ($row.ID -eq 'E') { continue }
        $current = $modelRows[$row.ID][$period-1]
        $sales += [decimal]$current.Revenue*[decimal]$row.Probability
        $ni += [decimal]$current.NI*[decimal]$row.Probability
    }
    $gap = $cons.NI-[decimal]$a.NI
    $scale = ($cons.Revenue-[decimal]$a.Revenue)*[decimal]$a.NI/[decimal]$a.Revenue
    [pscustomobject]@{ Period=$period; ConsensusRevenue=$cons.Revenue; ConsensusNI=$cons.NI; ConsensusEPS=$cons.NI/$shares; ConsensusEBIT=$cons.EBIT; ConsensusInterest=$cons.Interest; WeightedRevenue=$sales; WeightedNI=$ni; WeightedEPS=$ni/$shares; ARevenue=[decimal]$a.Revenue; ANI=[decimal]$a.NI; AEPS=[decimal]$a.NI/$shares; AEBIT=[decimal]$a.EBIT; AInterest=[decimal]$a.Interest; NIGap=$gap; Scale=$scale; UnallocatedBasisAndMargin=($gap-$scale) }
})
$output | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$output | Format-List

# Sources for these dated comparisons have different cash flow and capital definitions.
$morningstarEquity = [decimal]45.658
$morningstarShares = [decimal]0.352
$dilikogluEquity = [decimal]32.664 * 4 + [decimal]2.430 - [decimal]34.435
$daysToHorizon = ([datetime]'2027-12-31'-[datetime]'2026-12-16').Days
'Morningstar displayed EV-to-equity table per published denominator: {0:N2}, re-denominated at run shares: {1:N2}' -f ($morningstarEquity/$morningstarShares),($morningstarEquity/$shares)
'Dilikoglu base exit value at the run share count: {0:N2}, horizon is {1} days after the run date' -f ($dilikogluEquity/$shares),$daysToHorizon
'Filed-basis TTM NI: {0:N4}. Unaudited annual-release-basis TTM NI: {1:N4}.' -f ([decimal]0.0825-[decimal]0.3513+[decimal]0.3933),([decimal]0.1017-[decimal]0.3513+[decimal]0.3933)
