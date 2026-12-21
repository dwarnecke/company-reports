$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '03-refute-rebuild.ps1'
$stages = @(0..7 | ForEach-Object { & $model -Stage $_ -Objects })
$base = $stages[-1]
$lower = & $model -RateShift (-0.01d) -Objects
$upper = & $model -RateShift 0.01d -Objects
$unleveredInvestment = & $model -NoNewBorrowing -Objects
$frozen = & $model -HoldRatios -Objects
$oldFrozen = & $model -Stage 4 -HoldRatios -Objects
$historic = @(50.47d,5.12d,104.23d,68.06d,43.20d,16.70d,0d)
$id = 0
$fairValueItems = @(
    foreach ($row in $base.Outcomes) {
        if ([math]::Round($stages[0].Outcomes[$id].Value,2) -ne $historic[$id]) { throw 'Original model did not reproduce.' }
        if ($row.Probability -ge 0.10d -and $row.Probability % 0.05d -ne 0d) { throw 'Probability step failed.' }
        if ($row.Probability % 0.01d -ne 0d -or !$row.Id -or !$row.Name) { throw 'Outcome fields failed.' }
        if ($row.Rows -and [math]::Abs($row.TerminalInvestment-$row.TerminalNopat*$base.Growth/$base.Rate) -gt 0.0000001d) { throw 'Terminal reinvestment failed.' }
        $id++
        '  {' + ('"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $row.Name,$row.Probability,$row.Value) + '}'
    }
)
$json = '[' + "`n" + ($fairValueItems -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
[decimal]$sum = 0d
[decimal]$total = 0d
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $row = $base.Outcomes[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -cne $row.Name -or [decimal]$item.probability -ne $row.Probability -or [decimal]$item.fair_value -ne [math]::Round($row.Value,2)) { throw 'JSON outcome mismatch.' }
    $sum += [decimal]$item.probability
    $total += [decimal]$item.probability*[decimal]$item.fair_value
}
if ($parsed.Count -ne $historic.Count -or [math]::Abs($sum-1d) -gt 0.000000001d -or [math]::Round($total,2) -ne $base.Weighted) { throw 'Final JSON totals failed.' }

# Cross-check the printed cash-flow columns against the balance and discount schedule.
foreach ($item in $base.Outcomes) {
    if (!$item.Rows) { continue }
    [decimal]$pvYears = 0d
    [decimal]$df = 1d
    foreach ($row in $item.Rows) {
        $df *= 1d+$base.Rate
        $cashFlow = $row.CashEarnings+$row.DA-$row.Capex-$row.WorkingInvestment-$row.Land+$row.DealProceeds+$row.NetBorrow
        if ([math]::Abs($cashFlow-$row.Owner) -gt 0.0000001d) { throw 'Annual owner cash total failed.' }
        if ([math]::Abs($row.Capital-$row.Parent-$row.Joint-$row.Equity) -gt 0.0000001d) { throw 'Operating balance sheet failed.' }
        $pvYears += $cashFlow/$df
    }
    $terminal = ($item.TerminalNI-$item.TerminalInvestment+$item.TerminalBorrow)/($base.Rate-$base.Growth)/$df
    $testPrice = ($pvYears+$terminal+$base.Excess)/$base.Shares
    if ([math]::Abs($testPrice-$item.Raw) -gt 0.0000001d) { throw 'Independent cash-flow price check failed.' }
}

# MarketScreener, USD millions. FY2028 Q4 is derived as annual less Q1–Q3.
$fy = @(@{Rev=4821d; NI=1191d},@{Rev=4776d; NI=957.5d})
$fourth = @(@{Rev=1283d; NI=296.7d},@{Rev=1231d; NI=278.8d},@{Rev=4776d-1243d-1183d-1215d; NI=957.5d-261d-230.5d-242.5d})
$weight = 15d/92d
'Consensus (sales, earnings, EPS); modeled weighted; modeled A; gap = known basis + scale + residual'
for ($i=0; $i -lt 2; $i++) {
    $reference = $base.Outcomes[0].Rows[$i]
    $marketSales = $fy[$i].Rev+$weight*($fourth[$i].Rev-$fourth[$i+1].Rev)
    $marketEarnings = $fy[$i].NI+$weight*($fourth[$i].NI-$fourth[$i+1].NI)
    [decimal]$weightedSales = 0d
    [decimal]$weightedEarnings = 0d
    [decimal]$bookWeightedEarnings = 0d
    foreach ($item in $base.Outcomes) {
        # G defaults in P3. For this operations-only comparison its pre-default proxy is B.
        $forecast = $item
        if ($item.Id -eq 'G') { $forecast = $base.Outcomes[1] }
        $weightedSales += $item.Probability*$forecast.Rows[$i].Sales
        $weightedEarnings += $item.Probability*$forecast.Rows[$i].CashEarnings
        $bookWeightedEarnings += $item.Probability*$forecast.Rows[$i].BookNI
    }
    $netGap = $marketEarnings-$reference.CashEarnings
    $basis = $reference.BookNI-$reference.CashEarnings
    $scale = ($marketSales-$reference.Sales)*$reference.CashEarnings/$reference.Sales
    $rest = $netGap-$basis-$scale
    'P{0} Market {1:F2}, {2:F2}, {3:F2} | Wtd {4:F2}, {5:F2}, {6:F2} | A {7:F2}, {8:F2}, {9:F2} | Gap {10:F2}, {11:F2}, {12:F2}, {13:F2} | Book A {14:F2}/{15:F2}, book weighted {16:F2}/{17:F2}' -f ($i+1),$marketSales,$marketEarnings,($marketEarnings/$base.Shares),$weightedSales,$weightedEarnings,($weightedEarnings/$base.Shares),$reference.Sales,$reference.CashEarnings,($reference.CashEarnings/$base.Shares),$netGap,$basis,$scale,$rest,$reference.BookNI,($reference.BookNI/$base.Shares),$bookWeightedEarnings,($bookWeightedEarnings/$base.Shares)
}

'Stage changes (rounded per share)'
for ($i=0; $i -lt $stages.Count; $i++) {
    $stage = $stages[$i]
    $values = ($stage.Outcomes | ForEach-Object { '{0:F2}' -f $_.Value }) -join ' | '
    "Stage $i weighted $($stage.Weighted) | $values"
}
'Sensitivities (lower rate, higher rate, no funding, fixed four ratios; old land-held diagnostic)'
for ($i=0; $i -lt $base.Outcomes.Count; $i++) {
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2}' -f $base.Outcomes[$i].Id,$lower.Outcomes[$i].Value,$upper.Outcomes[$i].Value,$unleveredInvestment.Outcomes[$i].Value,$frozen.Outcomes[$i].Value,$oldFrozen.Outcomes[$i].Value
}

'All annual changed schedules (USD millions)'
$scheduleCsv = foreach ($item in $base.Outcomes) {
    if (!$item.Rows) { continue }
    foreach ($row in $item.Rows) {
        [pscustomobject]@{ID=$item.Id; Period=$row.Period; Revenue=$row.Sales; EBIT=$row.EBIT; Hedge=$row.Hedge; CashTax=$row.CashTax; BookNI=$row.BookNI; CashNI=$row.CashEarnings; DDA=$row.DA; Capex=$row.Capex; WorkingInvestment=$row.WorkingInvestment; OtherReinvestment=$row.Land-$row.DealProceeds; Owner=$row.Owner; NetBorrow=$row.NetBorrow; GroupPPE=$row.Ppe; GroupWorking=$row.Working; GroupDeferredTax=$row.DeferredTax; GroupCapital=$row.Capital; ParentDebt=$row.Parent; JVDebt=$row.Joint; GroupEquity=$row.Equity; Gap=$row.Gap }
    }
}
$scheduleCsv | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
foreach ($item in $base.Outcomes) {
    if (!$item.Rows) { continue }
    '{0} | Annual rows P1–P10 with cash NI / net debt issued / FCFE / closing group debt' -f $item.Id
    foreach ($row in $item.Rows) { '{0:F0} / {1:F0} / {2:F0} / {3:F0}' -f $row.CashEarnings,$row.NetBorrow,$row.Owner,($row.Parent+$row.Joint) }
    '{0} | FY10 margin {1:P2}; PV explicit {2:F1}; PV terminal {3:F1}; Y11 NOPAT {4:F1}; NI {5:F1}; net invest {6:F1}; borrowing {7:F1}; owner {8:F1}' -f $item.Id,$item.Rows[-1].Margin,$item.PV,$item.TerminalPV,$item.TerminalNopat,$item.TerminalNI,$item.TerminalInvestment,$item.TerminalBorrow,$item.TerminalOwner
}
'Unrounded weighted from printed prices {0:F4}; final {1:F2}; probabilities {2:F2}' -f $total,$base.Weighted,$sum
$json


