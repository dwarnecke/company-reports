param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Consensus estimates in USD billions, retrieved 2026-12-19.
# MarketScreener, Adobe, Projected Income Statement annual and quarterly rows.
$Forecast = @(
    @{Year=2027; Revenue=[decimal]28.037; NI=[decimal]7.929; Q1Revenue=[decimal]7.323; Q1NI=[decimal]2.188; FiscalDays=371; Q1Days=98},
    @{Year=2028; Revenue=[decimal]29.441; NI=[decimal]8.413; Q1Revenue=[decimal]7.179; Q1NI=[decimal]2.066; FiscalDays=364; Q1Days=91},
    # Simply Wall St, US Adobe future growth, rounded public FY29 levels.
    @{Year=2029; Revenue=[decimal]30.1; NI=[decimal]8.5; FiscalDays=364; Q1Days=91}
)
$ShareCount = [decimal]0.385
$Fiscal26End = [datetime]'2026-11-27'
$AsOfDate = [datetime]'2026-12-19'
$Next = $Forecast[2]
$Previous = $Forecast[1]
$Next.Q1Revenue = $Previous.Q1Revenue*$Next.Revenue/$Previous.Revenue
$Next.Q1NI = $Previous.Q1NI*$Next.NI/$Previous.NI
$Baseline = & (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$Reproduced = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Original
$Corrected = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Export:$Export
$YearEnd = $Fiscal26End
$tol = [decimal]0.000000001
if (([math]::Abs($Baseline.Weighted-$Reproduced.Weighted)) -gt $tol) { throw 'Original weighted discrepancy' }

function RecheckCorrection($before) {
    # Independently bridge the original model's output for the two changed operating balances.
    $assetDelta = -[decimal]0.391
    $previousWorkingDelta = [decimal]0.403
    $debtDelta = [decimal]0
    $pvDelta = [decimal]0
    foreach ($period in $before.Annual) {
        $coupon = $period.Interest/$period.OpeningDebt
        $afterTaxInterestDelta = $debtDelta*$coupon*(1-$period.Tax)
        $workingDelta = [decimal]0.403*$period.Revenue/[decimal]26.642
        $workingInvestmentDelta = $workingDelta-$previousWorkingDelta
        $depreciationDelta = $assetDelta*[decimal]0.145
        $netOrganicDelta = $workingInvestmentDelta-$depreciationDelta
        $organicOriginal = $period.NetInvestment-$period.MaturityInvestment
        $phase = [decimal]0
        if ($period.P -gt 7) { $phase = [math]::Min([decimal]1,([decimal]$period.P-7)*[decimal]0.35) }
        $maturityNew = [math]::Max([decimal]0,$before.ReinvestmentShare*$period.Nopat-$organicOriginal-$netOrganicDelta)*$phase
        $maturityDelta = $maturityNew-$period.MaturityInvestment
        $investmentDelta = $netOrganicDelta+$maturityDelta
        $totalCashDelta = -$afterTaxInterestDelta-$investmentDelta*(1-$Baseline.DebtShare)
        $pvDelta += $totalCashDelta*$period.DiscountFactor
        $debtDelta += $investmentDelta*$Baseline.DebtShare
        $assetDelta += $maturityDelta-$depreciationDelta
        $previousWorkingDelta = $workingDelta
    }
    $terminalCoupon = $before.TerminalInterest/$period.Debt
    $terminalCashDelta = -$debtDelta*$terminalCoupon*(1-$period.Tax)
    $terminalPvDelta = $terminalCashDelta/($Baseline.Rate-$Baseline.Growth)*$period.DiscountFactor
    $before.Value+($pvDelta+$terminalPvDelta)/$Baseline.Shares
}

# Separate per-row and sensitivity cross-checks against the original, after the driver-based rebuild.
for ($i=0; $i -lt $Baseline.Base.Count; $i++) {
    $b = $Baseline.Base[$i]
    $r = $Reproduced.Cases[$i]
    if ($b.ID -ne $r.ID -or [math]::Abs($b.Value-$r.Value) -gt $tol -or [math]::Abs($b.Raw-$r.Raw) -gt $tol) {
        throw "Original outcome discrepancy $($b.ID)"
    }
    $s = $Baseline.Sensitivities[$i]
    $rs = $Reproduced.Sensitivities[$i]
    if ([math]::Abs($s.Minus100-$rs.Minus100) -gt $tol -or [math]::Abs($s.Plus100-$rs.Plus100) -gt $tol -or
        [math]::Abs($s.NoBorrow-$rs.WithoutBorrowing) -gt $tol -or [math]::Abs($s.PreFade-$rs.PreFade) -gt $tol) {
        throw "Original sensitivity discrepancy $($b.ID)"
    }
    if ($b.ID -eq 'F') { continue }
    if ([math]::Abs((RecheckCorrection $b)-$Corrected.Cases[$i].Value) -gt $tol) {
        throw "Corrected driver rebuild and adjustment bridge disagree: $($b.ID)"
    }
    for ($j=0; $j -lt $b.Annual.Count; $j++) {
        $ap = $b.Annual[$j]
        $rp = $r.Annual[$j]
        foreach ($field in @('Revenue','Creativity','Productivity','CXO','Residual','EBIT','Interest','DA','Capex','WCInvestment','OtherInvestment','OwnerCash','PV','Equity','Debt')) {
            if ([math]::Abs([decimal]$ap.$field-[decimal]$rp.$field) -gt $tol) {
                throw "Original schedule discrepancy $($b.ID) $($ap.P) $field"
            }
        }
        if ([math]::Abs($ap.NetIncome-$rp.NI) -gt $tol -or [math]::Abs($ap.Assets-$rp.OpAssets) -gt $tol -or
            [math]::Abs($ap.NetBorrowing-$rp.NetDebtRaised) -gt $tol) {
            throw "Original cash flow or balance discrepancy $($b.ID) $($ap.P)"
        }
    }
}

$bridge = @(for ($i=0; $i -lt 2; $i++) {
    $year = $Forecast[$i]
    $nextYear = $Forecast[$i+1]
    $removed = ($AsOfDate.AddYears($i)-$YearEnd).Days
    $YearEnd = $YearEnd.AddDays($year.FiscalDays)
    $added = ($AsOfDate.AddYears($i+1)-$YearEnd).Days
    $revenue = $year.Revenue - $removed*$year.Q1Revenue/$year.Q1Days + $added*$nextYear.Q1Revenue/$nextYear.Q1Days
    $earnings = $year.NI - $removed*$year.Q1NI/$year.Q1Days + $added*$nextYear.Q1NI/$nextYear.Q1Days
    $a = $Corrected.Cases[0].Annual[$i]
    $wRevenue = [decimal]0
    $wEarnings = [decimal]0
    foreach ($scenario in $Corrected.Cases) {
        $scenarioAnnual = if ($scenario.Annual) { $scenario.Annual[$i] } else { $a }
        # F resolves in P7. Use A's proxy for undisclosed pre-stress consolidated earnings and revenue.
        $wRevenue += $scenario.Probability*$scenarioAnnual.Revenue
        $wEarnings += $scenario.Probability*$scenarioAnnual.NI
    }
    $gap = $earnings - $a.NI
    $scale = ($revenue - $a.Revenue)*$a.NI/$a.Revenue
    [pscustomobject]@{
        Period=$i+1; RemovedDays=$removed; AddedDays=$added; ConsensusRevenue=$revenue; ConsensusNI=$earnings
        ConsensusEPS=$earnings/$ShareCount; WeightedRevenue=$wRevenue; WeightedNI=$wEarnings
        WeightedEPS=$wEarnings/$ShareCount; ARevenue=$a.Revenue; ANI=$a.NI; AEPS=$a.NI/$ShareCount
        Gap=$gap; Basis='not computable'; Scale=$scale; MarginAndUnallocatedBasis=$gap-$scale
    }
})

$culture = [Globalization.CultureInfo]::InvariantCulture
$rows = @(foreach ($outcome in $Corrected.Cases) {
    $value = [math]::Round($outcome.Value,2)
    if ($outcome.Probability -ge [decimal]0.10 -and $outcome.Probability % [decimal]0.05 -ne 0) { throw 'Weight-step failure' }
    if ($outcome.Probability % [decimal]0.01 -ne 0) { throw 'Weight precision failure' }
    $escaped = ConvertTo-Json -InputObject $outcome.Name -Compress
    '  {"name": ' + $escaped + ', "probability": ' + $outcome.Probability.ToString('0.00',$culture) +
        ', "fair_value": ' + $value.ToString('0.00',$culture) + '}'
})
$json = "[`n" + ($rows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
$prob = [decimal]0
$value = [decimal]0
if ($parsed.Count -ne 6 -or $Corrected.Cases.Count -ne $parsed.Count) { throw 'Outcome count' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $entry = $parsed[$i]
    $case = $Corrected.Cases[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $entry.name -ne $case.Name -or
        [decimal]$entry.probability -ne $case.Probability -or [decimal]$entry.fair_value -ne [math]::Round($case.Value,2)) {
        throw 'Outcome JSON does not match the outcome table'
    }
    $prob += [decimal]$entry.probability
    $value += [decimal]$entry.probability*[decimal]$entry.fair_value
}
if ([math]::Abs($prob-1) -gt $tol -or [math]::Round($value,2) -ne [math]::Round($Corrected.Weighted,2)) {
    throw 'JSON weights or printed weighted value do not tie'
}
if ($Export) {
    $bridge | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding ascii
}
[pscustomobject]@{
    Bridge=$bridge; OriginalValue=$Baseline.Weighted; CorrectedValue=$Corrected.Weighted; AppliedEffect=$Corrected.Weighted-$Baseline.Weighted
    JsonWeight=$prob; JsonWeightedValue=$value; Json=$json; Corrected=$Corrected
}
