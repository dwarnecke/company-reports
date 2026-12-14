$ErrorActionPreference = 'Stop'

# MarketScreener Tesla Financials, projected income statement, retrieved 2026-12-11.
# Values are USD billions. Net income is on the common-shareholders series.
$annual27 = @{Revenue=122.196d; NetIncome=5.057d}
$annual28 = @{Revenue=144.644d; NetIncome=7.693d}
$quarter426 = @{Revenue=29.097d; NetIncome=.9849d}
$quarter427 = @{Revenue=33.208d; NetIncome=1.288d}
$shares = 3.543585269d
$opening = [datetime]'2026-12-11'
$fy26end = [datetime]'2026-12-31'
$q426start = [datetime]'2026-09-30'
$fy27end = [datetime]'2027-12-31'
$fy28end = [datetime]'2028-12-31'
$sliceQ4 = [decimal]($fy26end-$opening).Days/($fy26end-$q426start).Days
$sliceFY28 = [decimal]($opening.AddYears(2)-$fy27end).Days/($fy28end-$fy27end).Days
$culture = [Globalization.CultureInfo]::InvariantCulture
$cases = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-values.csv')
$mostLikely = $cases | Sort-Object { [decimal]::Parse($_.Probability,$culture) } -Descending | Select-Object -First 1

$comparison = foreach ($period in 1,2) {
    $modelSalesField = 'P{0}Revenue' -f $period
    $modelIncomeField = 'P{0}NI' -f $period
    $consensus = @{}
    foreach ($field in 'Revenue','NetIncome') {
        if ($period -eq 1) {
            $consensus[$field] = $annual27[$field]+$sliceQ4*($quarter426[$field]-$quarter427[$field])
        } else {
            $consensus[$field] = $sliceFY28*$annual28[$field]+$sliceQ4*$quarter427[$field]
        }
    }
    $weightedSales = 0d
    $weightedIncome = 0d
    foreach ($case in $cases) {
        # The recovery waterfall has no P1/P2 operations to contribute.
        if ($case.$modelSalesField -ne '') {
            $probability = [decimal]::Parse($case.Probability,$culture)
            $weightedSales += $probability*[decimal]::Parse($case.$modelSalesField,$culture)
            $weightedIncome += $probability*[decimal]::Parse($case.$modelIncomeField,$culture)
        }
    }
    $leadSales = [decimal]::Parse($mostLikely.$modelSalesField,$culture)
    $leadIncome = [decimal]::Parse($mostLikely.$modelIncomeField,$culture)
    $gap = $consensus.NetIncome-$leadIncome
    $scale = ($consensus.Revenue-$leadSales)*$leadIncome/$leadSales
    [pscustomobject]@{P=$period; Series='Consensus'; Revenue=$consensus.Revenue; NetIncome=$consensus.NetIncome; EPS=$consensus.NetIncome/$shares; Gap=$gap; Scale=$scale; BasisAndMarginResidual=$gap-$scale}
    [pscustomobject]@{P=$period; Series='Probability-weighted model'; Revenue=$weightedSales; NetIncome=$weightedIncome; EPS=$weightedIncome/$shares}
    [pscustomobject]@{P=$period; Series=$mostLikely.Name; Revenue=$leadSales; NetIncome=$leadIncome; EPS=$leadIncome/$shares}
}
$comparison | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$comparison | Format-Table -AutoSize
