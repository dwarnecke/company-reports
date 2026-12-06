$ErrorActionPreference = 'Stop'

# USD millions except rates and per-share values. Calendar-year consensus from
# the same rendered MarketScreener income statement and per-share tables.
# Split overlapping quarters into thirds. Derive missing Q4 2028 from the
# annual estimate less Q1-Q3. No consensus input enters Refute's DCF.
$annual = [ordered]@{
    FY2026 = @{ Sales=[decimal]9.115; EBIT=[decimal]-1004; EBT=[decimal]-977.3; NI=[decimal]-976.9; EPS=[decimal]-0.4883 }
    FY2027 = @{ Sales=[decimal]150; EBIT=[decimal]-1024; EBT=[decimal]-1018; NI=[decimal]-1018; EPS=[decimal]-0.4825 }
    FY2028 = @{ Sales=[decimal]803.5; EBIT=[decimal]-771.1; EBT=[decimal]-773.1; NI=[decimal]-772.9; EPS=[decimal]-0.3482 }
}
$quarterly = [ordered]@{
    FY2026Q4 = @{ Sales=[decimal]3.161; EBIT=[decimal]-251.5; EBT=[decimal]-253.8; NI=[decimal]-253.8 }
    FY2027Q1 = @{ Sales=[decimal]12.29; EBIT=[decimal]-255.9; EBT=[decimal]-260; NI=[decimal]-237.4 }
    FY2027Q2 = @{ Sales=[decimal]26.4; EBIT=[decimal]-261; EBT=[decimal]-265.8; NI=[decimal]-265.8 }
    FY2027Q3 = @{ Sales=[decimal]47.09; EBIT=[decimal]-262.4; EBT=[decimal]-268.6; NI=[decimal]-268.6 }
    FY2027Q4 = @{ Sales=[decimal]70.6; EBIT=[decimal]-276.2; EBT=[decimal]-272.2; NI=[decimal]-272.2 }
    FY2028Q1 = @{ Sales=[decimal]100; EBIT=[decimal]-232; EBT=[decimal]-217; NI=[decimal]-217 }
    FY2028Q2 = @{ Sales=[decimal]122; EBIT=[decimal]-215; EBT=[decimal]-200; NI=[decimal]-200 }
    FY2028Q3 = @{ Sales=[decimal]197.9; EBIT=[decimal]-170; EBT=[decimal]-155; NI=[decimal]-155 }
}
$nineMonthsFY2026 = @{ Sales=[decimal]6; EBIT=[decimal]-767; EBT=[decimal]-727; NI=[decimal]-727 }
$morningstarReportedRate = [decimal]0.125   # Attributed reproduction, issuer report gated.
$alphaSpreadEquityRate = [decimal]0.0939
$simplyWallStNarrativeRate = [decimal]0.086
$dianaliticsRate = [decimal]0.14
$dianaliticsBaseShareCount = [decimal]2300
$dianaliticsBaseExitSalesMultiple = [decimal]5
$exitPeriod = 4
$calendarStub = [decimal]1 / 12

$check = [decimal]100
foreach ($year in 1..2) { $check /= [decimal]1.10 }
if ([decimal]::Round($check,6) -ne [decimal]82.644628) { throw 'Known two-year PV check failed.' }

# Load Refute's definitions, inputs and valuation functions but skip its report.
$refuteSource = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '05-refute-recompute.ps1')
$refuteReport = $refuteSource.IndexOf('$ttm = [decimal[]]::new', [StringComparison]::Ordinal)
if ($refuteReport -lt 0) { throw 'Refute report boundary changed.' }
$compareWorkingDirectory = $PSScriptRoot
$refuteDefinitions = $refuteSource.Substring(0,$refuteReport).Replace('$PSScriptRoot','$compareWorkingDirectory')
. ([scriptblock]::Create($refuteDefinitions))

$outcomes = [ordered]@{}
$baseValue = [decimal]0
$survivalWeight = [decimal]0
foreach ($id in $drivers.Keys) {
    $outcomes[$id] = Measure-Outcome $id $rate $lenderShare $false 4
    $baseValue += $outcomes[$id].Value * $drivers[$id].Probability
    $survivalWeight += $drivers[$id].Probability
}
$distressResidual = [decimal]0
foreach ($asset in $distressRealizations) { $distressResidual += $asset }
foreach ($claim in $distressClaims) { $distressResidual -= $claim }
if ($survivalWeight + $distressShares -ne 1) { throw 'Weights do not add to one.' }
if ($distressResidual -gt 0) { throw 'Update the diagnostics for a positive distress recovery.' }

$periodEstimates = @(@{},@{})
foreach ($metric in @('Sales','EBIT','EBT','NI')) {
    $firstNine2027 = $quarterly.FY2027Q1[$metric] + $quarterly.FY2027Q2[$metric] + $quarterly.FY2027Q3[$metric]
    $firstNine2028 = $quarterly.FY2028Q1[$metric] + $quarterly.FY2028Q2[$metric] + $quarterly.FY2028Q3[$metric]
    $q4Residual2028 = $annual.FY2028[$metric] - $firstNine2028
    $periodEstimates[0][$metric] = $quarterly.FY2026Q4[$metric] / 3 + $firstNine2027 + $quarterly.FY2027Q4[$metric] * 2 / 3
    $periodEstimates[1][$metric] = $quarterly.FY2027Q4[$metric] / 3 + $firstNine2028 + $q4Residual2028 * 2 / 3

    $q4Residual = $annual.FY2026[$metric] - $nineMonthsFY2026[$metric]
    $monthlyP1 = $q4Residual / 3 + $annual.FY2027[$metric] * (1 - $calendarStub)
    $monthlyP2 = $annual.FY2027[$metric] * $calendarStub + $annual.FY2028[$metric] * (1 - $calendarStub)
    "Timing check $metric FY27 quarter sum=$($firstNine2027+$quarterly.FY2027Q4[$metric]); FY28 Q4 residual=$q4Residual2028; annual smoothing alternative P1=$monthlyP1 P2=$monthlyP2"
}
foreach ($key in $annual.Keys) {
    $data = $annual[$key]
    "Calendar consensus $key revenue=$($data.Sales) NI=$($data.NI) vendorEPS=$($data.EPS) implied shares=$($data.NI/$data.EPS)"
}

$consensusTable = foreach ($period in 1..2) {
    $i = $period - 1
    $estimate = $periodEstimates[$i]
    $likely = $outcomes.B.Rows[$i]
    $weightedSales = [decimal]0
    $weightedNi = [decimal]0
    foreach ($id in $outcomes.Keys) {
        $row = $outcomes[$id].Rows[$i]
        $weight = $drivers[$id].Probability
        $weightedSales += $row.Sales * $weight
        $weightedNi += $row.NI * $weight
    }
    [pscustomobject]@{ P=$period; Series='Rebased external consensus'; Sales=$estimate.Sales; NI=$estimate.NI; EPS=$estimate.NI/$dilutedShares }
    [pscustomobject]@{ P=$period; Series='Model weighted contribution from A-C'; Sales=$weightedSales; NI=$weightedNi; EPS=$weightedNi/$dilutedShares }
    [pscustomobject]@{ P=$period; Series='Model mean conditional on survival'; Sales=$weightedSales/$survivalWeight; NI=$weightedNi/$survivalWeight; EPS=$weightedNi/$survivalWeight/$dilutedShares }
    [pscustomobject]@{ P=$period; Series='Model mode, B'; Sales=$likely.Sales; NI=$likely.NI; EPS=$likely.NI/$dilutedShares }
}
$consensusTable | ConvertTo-Csv -NoTypeInformation

$gaps = foreach ($period in 1..2) {
    $i = $period - 1
    $estimate = $periodEstimates[$i]
    $likely = $outcomes.B.Rows[$i]
    $niGap = $estimate.NI - $likely.NI
    $operatingToPretax = $estimate.EBT - $estimate.EBIT + $likely.Interest
    $pretaxToNet = ($estimate.NI - $estimate.EBT) - ($likely.NI - ($likely.EBIT - $likely.Interest))
    $basis = $operatingToPretax + $pretaxToNet
    $scale = ($estimate.Sales - $likely.Sales) * ($likely.NI / $likely.Sales)
    $marginResidual = $niGap - $basis - $scale
    if ([math]::Abs($basis + $scale + $marginResidual - $niGap) -gt [decimal]0.000000001) { throw 'Gap does not add up.' }
    [pscustomobject]@{ P=$period; Gap=$niGap; BasisAggregate=$basis; OperatingToPretax=$operatingToPretax; PretaxToNet=$pretaxToNet; Scale=$scale; MarginResidual=$marginResidual }
}
$gaps | ConvertTo-Csv -NoTypeInformation

# Diagnostics keep Refute's conditional business paths, taxes, and probabilities.
# Changing the discount rate initially holds the rate earned on new capital fixed.
# The equity and firm cash flows coincide at zero modeled funded debt and interest.
function Get-BridgeValue(
    [decimal]$Discount, [decimal]$TerminalReturn, [decimal]$Shares,
    [bool]$ExitMultiple, [bool]$UndiscountInterim, [decimal]$Cash,
    [bool]$FloorEquity = $true
) {
    $weighted = [decimal]0
    foreach ($id in $outcomes.Keys) {
        $outcome = $outcomes[$id]
        $discountDenominator = [decimal]1
        $equity = $Cash
        $span = $outcome.Rows.Count
        if ($ExitMultiple) { $span = $exitPeriod }
        foreach ($n in 1..$span) {
            $discountDenominator *= 1 + $Discount
            $cashFlow = $outcome.Rows[$n-1].OCF
            if ($UndiscountInterim) { $equity += $cashFlow }
            else { $equity += $cashFlow / $discountDenominator }
        }
        if ($ExitMultiple) {
            # P4 ends Dec 1, 2030. Use one month of P5 for a Dec 31 exit.
            $discountDenominator *= 1 + $Discount * $calendarStub
            $following = $outcome.Rows[$exitPeriod]
            $calendarExitSales = $outcome.Rows[$exitPeriod-1].Sales * (1-$calendarStub) + $following.Sales * $calendarStub
            $stubCashFlow = $following.OCF * $calendarStub
            if ($UndiscountInterim) { $equity += $stubCashFlow }
            else { $equity += $stubCashFlow / $discountDenominator }
            $equity += $calendarExitSales * $dianaliticsBaseExitSalesMultiple / $discountDenominator
        } else {
            $terminalCash = $outcome.P11Nopat * (1 - $outcome.G / $TerminalReturn)
            $equity += $terminalCash / ($Discount - $outcome.G) / $discountDenominator
            foreach ($year in $outcome.TaxYears) {
                $discountDenominator *= 1 + $Discount
                $equity += $year.Relief / $discountDenominator
            }
        }
        if ($FloorEquity) { $equity = [math]::Max([decimal]0,$equity) }
        $weighted += $equity / $Shares * $drivers[$id].Probability
    }
    if (-not $FloorEquity) {
        $residualPv = $distressResidual
        foreach ($n in 1..$distressYears) { $residualPv /= 1 + $Discount }
        $weighted += $residualPv / $Shares * $distressShares
    }
    return $weighted
}

$baselineCheck = Get-BridgeValue $rate $rate $dilutedShares $false $false $availableCash
if ([math]::Abs($baselineCheck - $baseValue) -gt [decimal]0.000000000001) { throw 'Bridge baseline differs from Refute.' }
$msRate = Get-BridgeValue $morningstarReportedRate $rate $dilutedShares $false $false $availableCash
$msReturn = Get-BridgeValue $morningstarReportedRate $morningstarReportedRate $dilutedShares $false $false $availableCash
$alpha = Get-BridgeValue $alphaSpreadEquityRate $rate $dilutedShares $false $false $availableCash
$alphaUnfloored = Get-BridgeValue $alphaSpreadEquityRate $rate $dilutedShares $false $false $availableCash $false
$sws = Get-BridgeValue $simplyWallStNarrativeRate $rate $dilutedShares $false $false $availableCash
$diaRate = Get-BridgeValue $dianaliticsRate $rate $dilutedShares $false $false $availableCash
$diaShares = Get-BridgeValue $dianaliticsRate $rate $dianaliticsBaseShareCount $false $false $availableCash
$diaExit = Get-BridgeValue $dianaliticsRate $rate $dianaliticsBaseShareCount $true $false $availableCash
$diaCash = Get-BridgeValue $dianaliticsRate $rate $dianaliticsBaseShareCount $true $false $openingCash
$diaTiming = Get-BridgeValue $dianaliticsRate $rate $dianaliticsBaseShareCount $true $true $openingCash

$steps = @(
    @{Method='Morningstar'; Step='Firm cash flow with zero funded debt'; Before=$baseValue; After=$baseValue}
    @{Method='Morningstar (attributed rate)'; Step='12.5% discount rate only'; Before=$baseValue; After=$msRate}
    @{Method='Morningstar (attributed rate)'; Step='Set marginal return to 12.5%'; Before=$msRate; After=$msReturn}
    @{Method='Alpha Spread'; Step='9.39% cost of equity only'; Before=$baseValue; After=$alpha}
    @{Method='Alpha Spread'; Step='Allow negative case residuals'; Before=$alpha; After=$alphaUnfloored}
    @{Method='Simply Wall St'; Step='8.6% discount rate only'; Before=$baseValue; After=$sws}
    @{Method='Dianalitics base method'; Step='14% discount rate only'; Before=$baseValue; After=$diaRate}
    @{Method='Dianalitics base method'; Step='2,300m denominator only'; Before=$diaRate; After=$diaShares}
    # Re-expressing post-exit cash flows as their value at the exit date is an
    # identity. The next row changes only that continuation value convention.
    @{Method='Dianalitics base method'; Step='Move cutoff to December 2030 with original continuation carried'; Before=$diaShares; After=$diaShares}
    @{Method='Dianalitics base method'; Step='Replace continuation with 5x EV/sales'; Before=$diaShares; After=$diaExit}
    @{Method='Dianalitics base method'; Step='No deduction for operating cash reserve'; Before=$diaExit; After=$diaCash}
    @{Method='Dianalitics base method'; Step='Interim cash flow left undiscounted'; Before=$diaCash; After=$diaTiming}
)
$steps | ForEach-Object {
    [pscustomobject]@{Method=$_.Method; Step=$_.Step; Before=$_.Before; After=$_.After; Effect=$_.After-$_.Before}
} | ConvertTo-Csv -NoTypeInformation

"Refute weighted value, $baseValue. No outside estimate enters the scenario schedules."
