$ErrorActionPreference = 'Stop'

# MarketScreener annual estimates, snapshot December 19, 2026, in USD millions.
$annualRevenue = @([decimal]4165, [decimal]4773, [decimal]5497)
$annualNetIncome = @([decimal](-25.51), [decimal]190.8, [decimal]365.7)
$reportedNineMonthsRevenue = [decimal]3063
$reportedNineMonthsNetIncome = [decimal](-72)
$commonShares = [decimal]386.535226
$p1QuarterWeight = [decimal]12 / 92
$p1NextYearWeight = [decimal]353 / 365
$p2PriorYearWeight = [decimal]12 / 365
$p2NextYearWeight = [decimal]354 / 366

$cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$forecast = Import-Csv (Join-Path $PSScriptRoot '03-refute-forecast.csv')
$consensus = @(
    @{ Revenue=($annualRevenue[0]-$reportedNineMonthsRevenue)*$p1QuarterWeight + $annualRevenue[1]*$p1NextYearWeight
       NI=($annualNetIncome[0]-$reportedNineMonthsNetIncome)*$p1QuarterWeight + $annualNetIncome[1]*$p1NextYearWeight },
    @{ Revenue=$annualRevenue[1]*$p2PriorYearWeight + $annualRevenue[2]*$p2NextYearWeight
       NI=$annualNetIncome[1]*$p2PriorYearWeight + $annualNetIncome[2]*$p2NextYearWeight }
)
$comparison = [System.Collections.Generic.List[object]]::new()
$gaps = foreach ($period in 1,2) {
    $street = $consensus[$period-1]
    $base = $forecast | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $period }
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($case in $cases) {
        if ($case.ID -eq 'F') { continue }
        $row = $forecast | Where-Object { $_.ID -eq $case.ID -and [int]$_.P -eq $period }
        $weightedRevenue += [decimal]$case.Probability * [decimal]$row.Revenue
        $weightedIncome += [decimal]$case.Probability * [decimal]$row.NI
    }
    $comparison.Add([pscustomobject]@{ P=$period; Series='Rebased consensus'; Revenue=$street.Revenue; NI=$street.NI; EPS=$street.NI/$commonShares })
    $comparison.Add([pscustomobject]@{ P=$period; Series='Probability-weighted model'; Revenue=$weightedRevenue; NI=$weightedIncome; EPS=$weightedIncome/$commonShares })
    $comparison.Add([pscustomobject]@{ P=$period; Series='A - Checkout Compounding'; Revenue=[decimal]$base.Revenue; NI=[decimal]$base.NI; EPS=[decimal]$base.NI/$commonShares })
    $netGap = $street.NI-[decimal]$base.NI
    $scale = ($street.Revenue-[decimal]$base.Revenue)*[decimal]$base.NI/[decimal]$base.Revenue
    [pscustomobject]@{P=$period; Gap=$netGap; Scale=$scale; Undecomposed=$netGap-$scale}
}
$comparison | Format-Table P,Series,@{n='Revenue';e={'{0:F2}' -f $_.Revenue}},@{n='NI';e={'{0:F2}' -f $_.NI}},@{n='EPS';e={'{0:F4}' -f $_.EPS}} -AutoSize
$gaps | Format-Table P,@{n='Gap';e={'{0:F2}' -f $_.Gap}},@{n='Scale';e={'{0:F2}' -f $_.Scale}},@{n='Undecomposed';e={'{0:F2}' -f $_.Undecomposed}} -AutoSize
$comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
