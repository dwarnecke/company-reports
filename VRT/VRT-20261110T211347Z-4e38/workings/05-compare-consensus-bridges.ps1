$ErrorActionPreference = 'Stop'

# VRT compare-stage calculations. USD millions except per-share data.
# Reuses the independently corrected schedules from the refute stage, then
# states every outside input used for consensus and method bridges below.
. "$PSScriptRoot\04-refute-independent-recompute.ps1" | Out-Null

# MarketScreener aggregated fiscal-year consensus, retrieved 2026-11-10.
[decimal]$consRevenue2026 = 14715
[decimal]$consRevenue2027 = 19441
[decimal]$consRevenue2028 = 23752
[decimal]$consNetIncome2026 = 2482
[decimal]$consNetIncome2027 = 3562
[decimal]$consNetIncome2028 = 4659

# Periods are November 11 through November 10. P1 has 51 days of calendar
# 2026 and 314 of 2027; P2 has 51/365 of FY2027 and 315/366 of FY2028.
[decimal]$p1OldYearWeight = [decimal]51 / [decimal]365
[decimal]$p1NewYearWeight = [decimal]314 / [decimal]365
[decimal]$p2OldYearWeight = [decimal]51 / [decimal]365
[decimal]$p2NewYearWeight = [decimal]315 / [decimal]366

[decimal]$consP1Revenue = $consRevenue2026*$p1OldYearWeight + $consRevenue2027*$p1NewYearWeight
[decimal]$consP1Ni = $consNetIncome2026*$p1OldYearWeight + $consNetIncome2027*$p1NewYearWeight
[decimal]$consP2Revenue = $consRevenue2027*$p2OldYearWeight + $consRevenue2028*$p2NewYearWeight
[decimal]$consP2Ni = $consNetIncome2027*$p2OldYearWeight + $consNetIncome2028*$p2NewYearWeight
[decimal]$consP1Eps = $consP1Ni / $shares
[decimal]$consP2Eps = $consP2Ni / $shares

# Probability-weighted model series. O5 has P1 financials and zero P2
# operating results after the modeled P2 restructuring and zero recovery.
[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1Ni = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2Ni = 0
foreach ($forecast in $forecasts) {
    [decimal]$p = $forecast.Spec.Probability
    $weightedP1Revenue += $p * $forecast.Rows[0].Revenue
    $weightedP1Ni += $p * $forecast.Rows[0].NetIncome
    $weightedP2Revenue += $p * $forecast.Rows[1].Revenue
    $weightedP2Ni += $p * $forecast.Rows[1].NetIncome
}
$weightedP1Revenue += [decimal]0.02 * $o5Revenue
$weightedP1Ni += [decimal]0.02 * $o5NetIncome

$o2 = $forecasts | Where-Object { $_.Spec.Id -eq 'O2' }
[decimal]$o2P1Revenue = $o2.Rows[0].Revenue
[decimal]$o2P1Ni = $o2.Rows[0].NetIncome
[decimal]$o2P2Revenue = $o2.Rows[1].Revenue
[decimal]$o2P2Ni = $o2.Rows[1].NetIncome

# Gap decomposition: consensus minus O2. The model removes earnings on excess
# assets. The only separately calculable basis difference is an estimate of
# after-tax income on the 1,511.7 excess-asset balance at the valuation-date
# 10-year Treasury yield. Other consensus adjustments are undisclosed.
[decimal]$basisTaxRate = 0.24
[decimal]$knownBasisEstimate = $excessAssets * $treasury10Y * (1-$basisTaxRate)
[decimal]$p1Gap = $consP1Ni - $o2P1Ni
[decimal]$p1Scale = ($consP1Revenue-$o2P1Revenue) * ($o2P1Ni/$o2P1Revenue)
[decimal]$p1MarginResidual = $p1Gap - $knownBasisEstimate - $p1Scale
[decimal]$p2Gap = $consP2Ni - $o2P2Ni
[decimal]$p2Scale = ($consP2Revenue-$o2P2Revenue) * ($o2P2Ni/$o2P2Revenue)
[decimal]$p2MarginResidual = $p2Gap - $knownBasisEstimate - $p2Scale

# Outside-method diagnostic bridges from the corrected weighted value.
# Fundamentalytics: 8.5% discount rate, 2.5% terminal growth, ten-year DCF,
# and 385m diluted shares. Each convention is changed separately.
[decimal]$outsideDiscountRate = 0.085
[decimal]$outsideTerminalGrowth = 0.025
[decimal]$outsideShares = 385.0
[decimal]$weightedAtOutsideRate = 0
[decimal]$weightedAtCommonTerminalGrowth = 0
[decimal]$weightedAtOutsideShares = 0
$bridgeRows = @()
foreach ($spec in $specs) {
    $rateForecast = Get-AuditForecast $spec $outsideDiscountRate
    $weightedAtOutsideRate += $spec.Probability * $rateForecast.CorrectedPerShare

    $gSpec = $spec.PSObject.Copy()
    $gSpec.TerminalGrowth = $outsideTerminalGrowth
    $gForecast = Get-AuditForecast $gSpec $r
    $weightedAtCommonTerminalGrowth += $spec.Probability * $gForecast.CorrectedPerShare

    $baseForecast = $forecasts | Where-Object { $_.Spec.Id -eq $spec.Id }
    [decimal]$outsideShareValue = $baseForecast.CorrectedEquity/$outsideShares
    $weightedAtOutsideShares += $spec.Probability * $outsideShareValue
    $bridgeRows += [pscustomobject]@{
        Id = $spec.Id
        Base = $baseForecast.CorrectedPerShare
        RateValue = $rateForecast.CorrectedPerShare
        RateEffect = $rateForecast.CorrectedPerShare-$baseForecast.CorrectedPerShare
        GrowthValue = $gForecast.CorrectedPerShare
        GrowthEffect = $gForecast.CorrectedPerShare-$baseForecast.CorrectedPerShare
        ShareValue = $outsideShareValue
        ShareEffect = $outsideShareValue-$baseForecast.CorrectedPerShare
    }
}
# O5 remains zero under these convention changes.

# Morningstar quantitative page uses issued shares of 385,060,421.
[decimal]$morningstarShares = 385.060421
[decimal]$weightedAtMorningstarShares = 0
$morningstarBridgeRows = @()
foreach ($forecast in $forecasts) {
    [decimal]$morningstarShareValue = $forecast.CorrectedEquity/$morningstarShares
    $weightedAtMorningstarShares += $forecast.Spec.Probability * $morningstarShareValue
    $morningstarBridgeRows += [pscustomobject]@{
        Id = $forecast.Spec.Id
        Effect = $morningstarShareValue-$forecast.CorrectedPerShare
    }
}

Write-Output ('Consensus weights P1={0:N12}/{1:N12}; P2={2:N12}/{3:N12}' -f $p1OldYearWeight,$p1NewYearWeight,$p2OldYearWeight,$p2NewYearWeight)
Write-Output ('Consensus P1 revenue={0:N3}; NI={1:N3}; EPS={2:N6}' -f $consP1Revenue,$consP1Ni,$consP1Eps)
Write-Output ('Consensus P2 revenue={0:N3}; NI={1:N3}; EPS={2:N6}' -f $consP2Revenue,$consP2Ni,$consP2Eps)
Write-Output ('Weighted P1 revenue={0:N3}; NI={1:N3}; EPS={2:N6}' -f $weightedP1Revenue,$weightedP1Ni,($weightedP1Ni/$shares))
Write-Output ('Weighted P2 revenue={0:N3}; NI={1:N3}; EPS={2:N6}' -f $weightedP2Revenue,$weightedP2Ni,($weightedP2Ni/$shares))
Write-Output ('O2 P1 revenue={0:N3}; NI={1:N3}; EPS={2:N6}' -f $o2P1Revenue,$o2P1Ni,($o2P1Ni/$shares))
Write-Output ('O2 P2 revenue={0:N3}; NI={1:N3}; EPS={2:N6}' -f $o2P2Revenue,$o2P2Ni,($o2P2Ni/$shares))
Write-Output ('Gap P1={0:N3}; basis est={1:N3}; scale={2:N3}; margin/unknown-basis residual={3:N3}; check={4:N3}' -f $p1Gap,$knownBasisEstimate,$p1Scale,$p1MarginResidual,($knownBasisEstimate+$p1Scale+$p1MarginResidual))
Write-Output ('Gap P2={0:N3}; basis est={1:N3}; scale={2:N3}; margin/unknown-basis residual={3:N3}; check={4:N3}' -f $p2Gap,$knownBasisEstimate,$p2Scale,$p2MarginResidual,($knownBasisEstimate+$p2Scale+$p2MarginResidual))
Write-Output ('Corrected weighted base={0:N6}' -f $correctedWeighted)
Write-Output ('Fundamentalytics rate 8.5%: value={0:N6}; effect={1:N6}' -f $weightedAtOutsideRate,($weightedAtOutsideRate-$correctedWeighted))
Write-Output ('Fundamentalytics common terminal g 2.5%: value={0:N6}; effect={1:N6}' -f $weightedAtCommonTerminalGrowth,($weightedAtCommonTerminalGrowth-$correctedWeighted))
Write-Output ('Fundamentalytics shares 385.0: value={0:N6}; effect={1:N6}' -f $weightedAtOutsideShares,($weightedAtOutsideShares-$correctedWeighted))
Write-Output ('Morningstar issued shares 385.060421: value={0:N6}; effect={1:N6}' -f $weightedAtMorningstarShares,($weightedAtMorningstarShares-$correctedWeighted))
$bridgeRows | ForEach-Object {
    Write-Output ('{0} bridge effects: rate={1:N6}; common-g={2:N6}; 385m-shares={3:N6}' -f $_.Id,$_.RateEffect,$_.GrowthEffect,$_.ShareEffect)
}
$morningstarBridgeRows | ForEach-Object {
    Write-Output ('{0} Morningstar-share effect={1:N6}' -f $_.Id,$_.Effect)
}
