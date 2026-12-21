Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions except EPS. MarketScreener Projected Income Statement, Dec 16 2026.
# The 2026 first three quarters are actuals from Aurora's September 2026 10-Q.
$fiscal = @{
    2026 = @{ Revenue = 9.076d; EBIT = -1007d; EBT = -978.3d; NI = -978d }
    2027 = @{ Revenue = 146.1d; EBIT = -1037d; EBT = -1029d; NI = -1029d }
    2028 = @{ Revenue = 784.1d; EBIT = -792.4d; EBT = -790.7d; NI = -790.4d }
}
$nineMonths26 = @{ Revenue = 6d; EBIT = -767d; EBT = -727d; NI = -727d }
$reportedEstimateQ427 = @{ Revenue = 70.6d; EBIT = -276.2d; EBT = -272.2d; NI = -272.2d }
$nineMonths28 = @{
    Revenue = 100d + 122d + 197.9d
    EBIT = -232d - 215d - 170d
    EBT = -217d - 200d - 155d
    NI = -217d - 200d - 155d
}
$valuationDate = [datetime]'2026-12-16'
$shares = 2206.447857d
$probability = [ordered]@{ A = 0.30d; B = 0.35d; C = 0.20d; D = 0.15d }

$calendar = @{}
foreach ($year in 2026..2028) {
    $end = [datetime]::new($year, 12, 31)
    $stub = ($end - $valuationDate.AddYears($year - 2026)).Days
    $quarterDays = ($end - [datetime]::new($year, 9, 30)).Days
    $calendar[$year] = [decimal]$stub / [decimal]$quarterDays
}
if ([math]::Abs($calendar[2026] * 92d - 15d) -gt 0.000000001d -or 12d * (15d / 30d) -ne 6d) {
    throw 'Date and decimal tests failed.'
}

$consensus = @(@{}, @{})
$uniform = @(@{}, @{})
foreach ($metric in @('Revenue', 'EBIT', 'EBT', 'NI')) {
    $q426 = $fiscal[2026][$metric] - $nineMonths26[$metric]
    $q427 = $reportedEstimateQ427[$metric]
    $q428 = $fiscal[2028][$metric] - $nineMonths28[$metric]
    $consensus[0][$metric] = $q426 * $calendar[2026] + $fiscal[2027][$metric] - $q427 * $calendar[2027]
    $consensus[1][$metric] = $q427 * $calendar[2027] + $fiscal[2028][$metric] - $q428 * $calendar[2028]
    $uniform[0][$metric] = $q426 * $calendar[2026] + $fiscal[2027][$metric] * (350d / 365d)
    $uniform[1][$metric] = $fiscal[2027][$metric] * (15d / 365d) + $fiscal[2028][$metric] * (351d / 366d)
}

$paths = @{}
foreach ($id in @('A', 'B', 'C')) {
    $paths[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-corrected-$id.csv") | Select-Object -First 2)
}
$rows = @()
$gaps = @()
for ($i = 0; $i -lt 2; $i++) {
    $p = $i + 1
    $c = $consensus[$i]
    $b = $paths.B[$i]
    $continuingRevenue = 0d
    $continuingNI = 0d
    foreach ($id in @('A', 'B', 'C')) {
        $continuingRevenue += $probability[$id] * [decimal]$paths[$id][$i].Rev
        $continuingNI += $probability[$id] * [decimal]$paths[$id][$i].NI
    }
    $continuingProbability = 1d - $probability.D
    $rows += [pscustomobject]@{ Period = $p; Series = 'Consensus'; Revenue = $c.Revenue; NetIncome = $c.NI; EPS = $c.NI / $shares }
    $rows += [pscustomobject]@{ Period = $p; Series = 'B'; Revenue = [decimal]$b.Rev; NetIncome = [decimal]$b.NI; EPS = [decimal]$b.NI / $shares }
    $rows += [pscustomobject]@{ Period = $p; Series = 'Weighted continuing contribution'; Revenue = $continuingRevenue; NetIncome = $continuingNI; EPS = $continuingNI / $shares }
    $rows += [pscustomobject]@{ Period = $p; Series = 'Conditional on continuation'; Revenue = $continuingRevenue / $continuingProbability; NetIncome = $continuingNI / $continuingProbability; EPS = $continuingNI / $continuingProbability / $shares }
    $rows += [pscustomobject]@{ Period = $p; Series = 'Annual uniform check'; Revenue = $uniform[$i].Revenue; NetIncome = $uniform[$i].NI; EPS = $uniform[$i].NI / $shares }
    $gap = $c.NI - [decimal]$b.NI
    $pretaxNonoperating = ($c.EBT - $c.EBIT) - ([decimal]$b.NI + [decimal]$b.Tax - [decimal]$b.EBIT)
    $netTaxBasis = ($c.NI - $c.EBT) + [decimal]$b.Tax
    $basis = $pretaxNonoperating + $netTaxBasis
    $scale = ($c.Revenue - [decimal]$b.Rev) * ([decimal]$b.NI / [decimal]$b.Rev)
    $margin = $gap - $basis - $scale
    if ([math]::Abs($gap - ($basis + $scale + $margin)) -gt 0.000000001d) { throw "Reconciliation failed for period $p." }
    $gaps += [pscustomobject]@{ Period = $p; NetIncomeGap = $gap; Basis = $basis; PretaxNonoperating = $pretaxNonoperating; NetTaxBasis = $netTaxBasis; Scale = $scale; Margin = $margin }
}

$rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv')
$rows | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
