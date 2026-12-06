$ErrorActionPreference = 'Stop'

# MarketScreener analyst snapshot on 2026-11-30. USD billions except EPS.
# Sequence is 4Q26, FY27, FY28. Q4 uses the published quarterly estimates.
$consensusRevenue = [decimal[]]@(51.070,217.271,226.948)
$consensusCommon = [decimal[]]@(15.488,67.885,70.234)
$annualConsensusCommon = [decimal[]]@(67.197,67.885,70.234)
$annualConsensusEps = [decimal[]]@(24.88,25.53,27.28)
$annualRevenue26 = [decimal]207.754
$reported9m26Revenue = [decimal]157.355
$reportedQ425Revenue = [decimal]45.798
$morningstarRate = [decimal]0.094
$morningstarFadeEnd = 20
$qslRate = [decimal]0.0851
$qslCET1 = [decimal]0.125
$qslRetentionPerRevenue = [decimal]1.34
$qslTerminalGrowth = [decimal]0.025
$qslShares = [decimal]2.660
$guruRate = [decimal]0.11
$guruTerminalGrowth = [decimal]0.04
$guruLastPayment = 20

. (Join-Path $PSScriptRoot '05-compare-outcomes.ps1') | Out-Null

$ongoingProbability = [decimal]1 - $probability.F
$windowWeights = @(@(([decimal]1/[decimal]3),([decimal]11/[decimal]12)),@(([decimal]1/[decimal]12),([decimal]11/[decimal]12)))
$impliedOutsideShares = for ($j=0; $j -lt 3; $j++) { $annualConsensusCommon[$j] / $annualConsensusEps[$j] }
'Consensus annual implied shares: {0:F8}/{1:F8}/{2:F8}' -f $impliedOutsideShares[0],$impliedOutsideShares[1],$impliedOutsideShares[2]
'FY2026 less filed nine-month revenue {0:F3} vs separately sampled Q4 estimate {1:F3}' -f ($annualRevenue26-$reported9m26Revenue),$consensusRevenue[0]

for ($i=0; $i -lt 2; $i++) {
    $current = $i + 1
    $outsideSales = $consensusRevenue[$i]*$windowWeights[$i][0] + $consensusRevenue[$current]*$windowWeights[$i][1]
    $outsideIncome = $consensusCommon[$i]*$windowWeights[$i][0] + $consensusCommon[$current]*$windowWeights[$i][1]
    $baseCase = $finalValues.A.Rows[$i]
    $sameBasisSales = $baseCase.Rev - $baseCase.Interest
    $sameBasisMargin = $baseCase.Earnings / $sameBasisSales
    $weightedSales = [decimal]0
    $weightedCommon = [decimal]0
    foreach ($caseId in $finalValues.Keys) {
        $periodRow = $finalValues[$caseId].Rows[$i]
        $weight = $probability[$caseId]
        $weightedSales += $weight * ($periodRow.Rev - $periodRow.Interest)
        $weightedCommon += $weight * $periodRow.Earnings
    }
    $gap = $outsideIncome - $baseCase.Earnings
    $scale = ($outsideSales - $sameBasisSales) * $sameBasisMargin
    'P{0} consensus GAAP-like revenue {1:F6} | common income {2:F6} | fixed-share EPS {3:F6}' -f $current,$outsideSales,$outsideIncome,($outsideIncome/$shares)
    'P{0} A GAAP-equivalent revenue {1:F6} | common income {2:F6} | EPS {3:F6} | margin {4:P6}' -f $current,$sameBasisSales,$baseCase.Earnings,($baseCase.Earnings/$shares),$sameBasisMargin
    'P{0} weighted contributions {1:F6}/{2:F6}/{3:F6} | conditional weighted {4:F6}/{5:F6}/{6:F6}' -f $current,$weightedSales,$weightedCommon,($weightedCommon/$shares),($weightedSales/$ongoingProbability),($weightedCommon/$ongoingProbability),($weightedCommon/$ongoingProbability/$shares)
    'P{0} raw net income gap {1:F6} | observable scale {2:F6} | unidentified basis plus margin {3:F6}' -f $current,$gap,$scale,($gap-$scale)
}

# Use November-aligned prior-year revenue for the outside per-dollar retention convention.
$priorNovemberRevenue = $reportedQ425Revenue/[decimal]3 + $reported9m26Revenue + $newGaapQ4*[decimal]2/[decimal]3
$normalizedPreferredPerYear = $preferredCash*([decimal]1-$participant)
$qslOpeningBookBuffer = $common + $stage05Bridge.Retained - $cet1Deduction - $qslCET1*($rwa+$bridgeRwa)

function Bridge-Value($Convention) {
    $weighted = [decimal]0
    foreach ($caseId in $finalValues.Keys) {
        $scenario = $cases[$caseId]
        $rows = $finalValues[$caseId].Rows
        $last = $rows[9]
        $rate = $Convention.Rate
        $growth = $scenario.G
        if ($Convention.ContainsKey('Growth')) { $growth = $Convention.Growth }
        $discount = [decimal]1
        $pv = [decimal]0
        $priorRevenue = $priorNovemberRevenue
        foreach ($line in $rows) {
            $discount /= [decimal]1 + $rate
            $sales = $line.Rev - $line.Interest
            $annualFlow = $line.Cash
            if ($Convention.Flow -eq 'Earnings') {
                $annualFlow = $line.Earnings
            } elseif ($Convention.Flow -eq 'QslRetention') {
                $annualFlow = $line.Earnings - $qslRetentionPerRevenue*($sales-$priorRevenue)
            }
            if ($Convention.OffsetPreferred) { $annualFlow += $normalizedPreferredPerYear }
            $pv += $annualFlow * $discount
            $priorRevenue = $sales
        }

        $p11Profit = $last.EBIT*([decimal]1+$growth)
        $nopat = $p11Profit*([decimal]1-$last.TaxRate)
        $net = (($p11Profit-$last.Debt*$interestRate)*([decimal]1-$last.TaxRate)-$preferredCash)*([decimal]1-$participant)
        if ($Convention.OffsetPreferred) { $net += $normalizedPreferredPerYear }
        $normalRetention = ([decimal]1-$leverage)*$nopat*$growth/$scenario.R
        $p11Cash = $net - $normalRetention
        if ($Convention.Flow -eq 'Earnings') {
            $p11Cash = $net
        } elseif ($Convention.Flow -eq 'QslRetention') {
            $p11Cash = $net - $qslRetentionPerRevenue*$priorRevenue*$growth
        }

        if ($Convention.StopAfter) {
            # The outside earnings calculator has no payment beyond year 20.
            for ($year=11; $year -le $Convention.StopAfter; $year++) {
                $discount /= [decimal]1 + $rate
                $pv += $discount*$p11Cash
                $p11Cash *= [decimal]1 + $growth
            }
        } elseif ($Convention.MoatUntil) {
            for ($year=11; $year -le $Convention.MoatUntil; $year++) {
                $marginalReturn = $scenario.R
                if ($Convention.Fade) {
                    $years = [decimal]($Convention.MoatUntil - 10)
                    $marginalReturn -= ($marginalReturn-$rate)*[decimal]($year-10)/$years
                }
                $distribution = $net - ([decimal]1-$leverage)*$nopat*$growth/$marginalReturn
                $discount /= [decimal]1 + $rate
                $pv += $discount*$distribution
                $net *= [decimal]1 + $growth
                $nopat *= [decimal]1 + $growth
            }
            $steadyCash = $net - ([decimal]1-$leverage)*$nopat*$growth/$rate
            $pv += $discount*$steadyCash/($rate-$growth)
        } else {
            $pv += $p11Cash*$discount/($rate-$growth)
        }
        if ($Convention.OffsetPreferred) { $pv -= $preferred }
        if ($Convention.OpeningBook) { $pv += $qslOpeningBookBuffer }
        $divisor = $shares
        if ($Convention.ContainsKey('Shares')) { $divisor = $Convention.Shares }
        if ($pv -gt 0) { $weighted += $probability[$caseId]*$pv/$divisor }
    }
    $weighted
}

function Show-Change([string]$Name,[string]$Change,$Convention,[decimal]$Previous) {
    $value = Bridge-Value $Convention
    '{0} | {1} | {2:F8} -> {3:F8} | delta {4:F8}' -f $Name,$Change,$Previous,$value,($value-$Previous) | Write-Host
    $value
}

Check-Equal (Bridge-Value @{Rate=$r}) $finalWeighted 'Unchanged bridge starting value'

$settings = @{Rate=$morningstarRate}
$previous = Show-Change 'Morningstar' '9.40 percent equity discount' $settings $finalWeighted
$settings.MoatUntil = $morningstarFadeEnd
$previous = Show-Change 'Morningstar' 'new capital earns cost of equity after year 20' $settings $previous
$settings.Fade = $true
$previous = Show-Change 'Morningstar' 'linear fade to the cost of equity over years 11-20' $settings $previous

$settings = @{Rate=$qslRate}
$previous = Show-Change 'QSL' '8.51 percent equity discount' $settings $finalWeighted
$settings.Flow = 'QslRetention'
$previous = Show-Change 'QSL' 'common retention 1.34 dollars per dollar of GAAP revenue growth' $settings $previous
$settings.Growth = $qslTerminalGrowth
$previous = Show-Change 'QSL' '2.50 percent perpetual growth' $settings $previous
$settings.OffsetPreferred = $true
$previous = Show-Change 'QSL' 'discount pre-preferred cash and deduct preferred book value up front' $settings $previous
$settings.OpeningBook = $true
$previous = Show-Change 'QSL' 'include November book CET1 above 12.50 percent as a hypothetical payout' $settings $previous
$settings.Shares = $qslShares
$previous = Show-Change 'QSL' '2.660 billion shares' $settings $previous
'QSL book CET1 buffer {0:F9} | prior November revenue {1:F9}' -f $qslOpeningBookBuffer,$priorNovemberRevenue

$settings = @{Rate=$guruRate}
$previous = Show-Change 'GuruFocus' '11.00 percent equity discount' $settings $finalWeighted
$settings.StopAfter = $guruLastPayment
$previous = Show-Change 'GuruFocus' 'end the modeled payment stream after year 20' $settings $previous
$settings.Growth = $guruTerminalGrowth
$previous = Show-Change 'GuruFocus' '4.00 percent mature growth within the finite tail' $settings $previous
$settings.Flow = 'Earnings'
$previous = Show-Change 'GuruFocus earnings only' 'use modeled common earnings as the cash proxy' $settings $previous
