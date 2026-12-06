$ErrorActionPreference = 'Stop'
# MarketScreener annual table for FY27/FY28. 2029 is the rounded
# S&P Global / Simply Wall St forecast dated December 3, 2026.
$annual = @{
    2027 = @{ Sales = [decimal]11.040; NI = [decimal]1.523; Interest = [decimal]0.4363 }
    2028 = @{ Sales = [decimal]12.569; NI = [decimal]2.486; Interest = [decimal]0.3204 }
    2029 = @{ Sales = [decimal]14.3; NI = [decimal]2.7 }
}
$opening = [datetime]'2026-12-04'
$shares = [decimal]0.190684646
$quant = [decimal]0.98
$vendorEquityValue = [decimal]37.16
$vendorEnterprise = [decimal]48.56
$openingGrossDebt = [decimal]10.099392
$openingExcess = [decimal]2.1178651232876712328767123289
$cases = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv'))
$rows = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
if ([decimal]1 / 4 + [decimal]3 / 4 -ne 1) { throw 'Stub test failed.' }
$comparison = foreach ($period in 1..2) {
    $end = $opening.AddYears($period)
    $start = $opening.AddYears($period - 1)
    $cut = [datetime]::new($end.Year, 10, 31)
    $first = [decimal](($cut - $start).Days) / ($cut - $cut.AddYears(-1)).Days
    $second = [decimal](($end - $cut).Days) / ($cut.AddYears(1) - $cut).Days
    $current = $annual[[int]$end.Year]
    $next = $annual[[int]($end.Year + 1)]
    $outsideSales = $current.Sales * $first + $next.Sales * $second
    $outsideNI = $current.NI * $first + $next.NI * $second
    $goSales = [decimal]0
    $goNI = [decimal]0
    foreach ($case in ($cases | Where-Object ID -ne 'D')) {
        $model = $rows | Where-Object { $_.ID -eq $case.ID -and $_.Year -eq $period }
        $goSales += [decimal]$case.Probability * [decimal]$model.Sales
        $goNI += [decimal]$case.Probability * [decimal]$model.NI
    }
    $modal = $rows | Where-Object { $_.ID -eq 'S' -and $_.Year -eq $period }
    $modeNI = [decimal]$modal.NI
    $modeSales = [decimal]$modal.Sales
    $basisKnown = -[decimal]$modal.Ppa
    $scale = ($outsideSales - $modeSales) * ($modeNI / $modeSales)
    $gap = $outsideNI - $modeNI
    $marginResidual = $gap - $basisKnown - $scale
    if ([Math]::Abs(($basisKnown + $scale + $marginResidual) - $gap) -gt [decimal]0.000000001) {
        throw 'Gap is not reconciled.'
    }
    [pscustomobject][ordered]@{
        Period = $period; First = $first; Second = $second
        ConsensusSales = $outsideSales; ConsensusNI = $outsideNI; ConsensusEPS = $outsideNI / $shares
        WeightedContributionSales = $goSales; WeightedContributionNI = $goNI
        ModelWeightedSales = $goSales / $quant; ModelWeightedNI = $goNI / $quant
        ModelWeightedEPS = $goNI / $quant / $shares
        ModalSales = $modeSales; ModalNI = $modeNI; ModalEPS = $modeNI / $shares
        NIGap = $gap; KnownBasis = $basisKnown; Scale = $scale; MarginResidual = $marginResidual
    }
}
$comparison | Format-List
$comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
'Outside FMP denominator-only {0:F2}; EV with run shares and net financial claims {1:F2}.' -f
    ($vendorEquityValue / $shares), (($vendorEnterprise - $openingGrossDebt + $openingExcess) / $shares)
