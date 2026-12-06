$ErrorActionPreference = 'Stop'

# Published comparator inputs for diagnostics only. See 05-compare for source notes.
[decimal]$swsEquityRate = 0.0882
[decimal]$swsGrowthProxy = 0.0391
[decimal]$mchWacc = 0.085
[decimal]$mchExit = 27
[int]$mchYears = 5
[decimal]$mchGordonGrowth = 0.025
[decimal]$mchNetDebt = 14792
[decimal]$mchShares = 309
[decimal]$mchPeerSalesMultiple = 2.6
[int[]]$morningstarStageTwo = 10, 15
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

[decimal]$checkFactor = 1
for ($testYear = 1; $testYear -le 2; $testYear++) { $checkFactor *= 1.10d }
if (121d / $checkFactor -ne 100d) { throw 'Discount unit check failed.' }

$cases = @{}
foreach ($key in @('A', 'B', 'C', 'D')) {
    $cases[$key] = Solve $key $r $true $true $false $false $null
}
[decimal]$netOther = $excessCash - $pensionClaim
[decimal]$baseNetDebt = $initialPrincipal - $netOther
[decimal]$base = $caseMeta.A[0] * $cases.A.Value + $caseMeta.B[0] * $cases.B.Value +
                 $caseMeta.C[0] * $cases.C.Value + $distressWeight * $cases.D.Value
'Base | 0.000000 | {0:F6}' -f $base

function Get-EquityBridge([decimal]$equityRate, [decimal]$shares, [bool]$useLastCash, [bool]$useExternalG, [decimal]$openingAssets) {
    [decimal]$weighted = $distressWeight * $cases.D.Value
    foreach ($key in @('A', 'B', 'C')) {
        $case = $cases[$key]
        [decimal]$growth = $caseMeta[$key][1]
        if ($useExternalG) { $growth = $swsGrowthProxy }
        [decimal]$pv = 0d
        [decimal]$factor = 1d
        foreach ($row in $case.Rows) {
            $factor *= 1d + $equityRate
            $pv += $row.CF / $factor
        }
        [decimal]$terminalCash = $case.CF11
        if ($useLastCash) { $terminalCash = $case.Rows[-1].CF * (1d + $growth) }
        [decimal]$equity = $pv + $terminalCash / ($equityRate - $growth) / $factor + $openingAssets
        $weighted += $caseMeta[$key][0] * (MaxDecimal 0d ($equity / $shares))
    }
    return $weighted
}

function Get-FirmBridge([decimal]$discountRate, [int]$years, [string]$continuation, [bool]$addBackSbc, [bool]$addBackOther,
    [int]$competitiveFade, [decimal]$openingNetDebt = $baseNetDebt, [decimal]$shares = $shareCount) {
    [decimal]$weighted = $distressWeight * $cases.D.Value
    foreach ($key in @('A', 'B', 'C')) {
        $case = $cases[$key]
        [decimal]$growth = $caseMeta[$key][1]
        [decimal]$pv = 0d
        [decimal]$factor = 1d
        [decimal]$lastExplicitFlow = 0d
        [decimal]$continuationAtCutoff = 0d
        [decimal]$cutoffFactor = 0d
        foreach ($row in $case.Rows) {
            [decimal]$tax = $matureTax
            if ($row.P -le 2) { $tax = $earlyTax }
            [decimal]$flow = $row.CF + $row.Int * (1d - $tax) - $row.Draw
            if ($addBackSbc) { $flow += $row.SBC }
            if ($addBackOther) { $flow += $row.Other }
            $factor *= 1d + $discountRate
            if ($row.P -lt $years) { $pv += $flow / $factor }
            elseif ($row.P -eq $years) {
                $pv += $flow / $factor
                $cutoffFactor = $factor
                $lastExplicitFlow = $flow
            } elseif ($continuation -eq 'carry') {
                $continuationAtCutoff += $flow * $cutoffFactor / $factor
            }
        }
        if ($continuation -eq 'multiple') {
            $pv += $lastExplicitFlow * $mchExit / $cutoffFactor
        } elseif ($continuation -eq 'gordon') {
            $pv += $lastExplicitFlow * (1d + $mchGordonGrowth) / ($discountRate - $mchGordonGrowth) / $cutoffFactor
        } else {
            $pv += $continuationAtCutoff / $cutoffFactor
            if ($competitiveFade -eq 0) {
                [decimal]$forcedDebtNeutralCash = $case.NOPAT11 - $case.Rows[-1].Sales * (1d + $growth) * $minorityRate - $case.I11
                $pv += $forcedDebtNeutralCash / ($discountRate - $growth) / $factor
            } else {
                [decimal]$sales = $case.Rows[-1].Sales
                [decimal]$nopat = $case.Rows[-1].NOPAT
                for ($year = 0; $year -le $competitiveFade; $year++) {
                    $sales *= 1d + $growth
                    $nopat *= 1d + $growth
                    [decimal]$newReturn = $discountRate + ($case.R11 - $discountRate) * (1d - [decimal]$year / $competitiveFade)
                    [decimal]$flow = $nopat * (1d - $growth / $newReturn) - $sales * $minorityRate
                    if ($year -lt $competitiveFade) {
                        $factor *= 1d + $discountRate
                        $pv += $flow / $factor
                    } else {
                        $pv += $flow / ($discountRate - $growth) / $factor
                    }
                }
            }
        }
        [decimal]$equity = $pv - $openingNetDebt
        $weighted += $caseMeta[$key][0] * (MaxDecimal 0d ($equity / $shares))
    }
    return $weighted
}

function Show-Step([string]$label, [decimal]$prior, [decimal]$next) {
    '{0} | {1:+0.000000;-0.000000;0.000000} | {2:F6}' -f $label, ($next - $prior), $next
}

$sws1 = Get-EquityBridge $swsEquityRate $shareCount $false $false $netOther
$sws2 = Get-EquityBridge $swsEquityRate $basicShares $false $false $netOther
$sws3 = Get-EquityBridge $swsEquityRate $basicShares $true $false $netOther
$sws4 = Get-EquityBridge $swsEquityRate $basicShares $true $true $netOther
$sws5 = Get-EquityBridge $swsEquityRate $basicShares $true $true 0d
Show-Step 'SWS equity rate; hold new-capital returns fixed' $base $sws1
Show-Step 'SWS basic shares' $sws1 $sws2
Show-Step 'SWS grow last explicit cash flow for TV' $sws2 $sws3
Show-Step 'SWS inferred terminal growth' $sws3 $sws4
Show-Step 'SWS no separate net excess-asset bridge' $sws4 $sws5

$firm = Get-FirmBridge $r 10 'carry' $false $false 0
$mch2 = Get-FirmBridge $mchWacc 10 'carry' $false $false 0
$mch3 = Get-FirmBridge $mchWacc $mchYears 'carry' $false $false 0
if ([Math]::Abs($mch3 - $mch2) -gt 0.000001d) { throw 'Cutoff folding did not preserve continuation PV.' }
$mch4 = Get-FirmBridge $mchWacc $mchYears 'multiple' $false $false 0
$mch5 = Get-FirmBridge $mchWacc $mchYears 'multiple' $true $false 0
$mch6 = Get-FirmBridge $mchWacc $mchYears 'multiple' $true $true 0
$mch7 = Get-FirmBridge $mchWacc $mchYears 'multiple' $true $true 0 $mchNetDebt
$mch8 = Get-FirmBridge $mchWacc $mchYears 'multiple' $true $true 0 $mchNetDebt $mchShares
$mch9 = Get-FirmBridge $mchWacc $mchYears 'gordon' $true $true 0 $mchNetDebt $mchShares
Show-Step 'MCH firm cash basis with cash/debt bridge, rate held' $base $firm
Show-Step 'MCH firm discount rate' $firm $mch2
Show-Step 'MCH five explicit periods, preserving continuation' $mch2 $mch3
Show-Step 'MCH 27x last explicit firm flow' $mch3 $mch4
Show-Step 'MCH modeled CFO treatment of SBC' $mch4 $mch5
Show-Step 'MCH exclude modeled other investing payments from CFO less capex' $mch5 $mch6
Show-Step 'MCH replace net debt bridge' $mch6 $mch7
Show-Step 'MCH replace share count' $mch7 $mch8
Show-Step 'MCH Gordon cross-check instead of 27x' $mch8 $mch9
[decimal]$peerEV = $mchPeerSalesMultiple * $trail.Sales
[decimal]$peerValue = (1d - $distressWeight) * (MaxDecimal 0d (($peerEV - $baseNetDebt) / $shareCount))
[decimal]$peerValueNetDebt = (1d - $distressWeight) * (MaxDecimal 0d (($peerEV - $mchNetDebt) / $shareCount))
[decimal]$peerValueShares = (1d - $distressWeight) * (MaxDecimal 0d (($peerEV - $mchNetDebt) / $mchShares))
Show-Step 'MCH peer EV/sales replaces modeled enterprise value' $firm $peerValue
Show-Step 'MCH peer net debt bridge' $peerValue $peerValueNetDebt
Show-Step 'MCH peer share count' $peerValueNetDebt $peerValueShares

$ms2 = Get-FirmBridge $r 10 'carry' $false $false $morningstarStageTwo[0]
$ms3 = Get-FirmBridge $r 10 'carry' $false $false $morningstarStageTwo[1]
Show-Step 'Morningstar firm cash basis with cash/debt bridge, rate held' $base $firm
Show-Step 'Morningstar 10-year linear convergence; proxy WACC held' $firm $ms2
Show-Step 'Morningstar 15-year convergence instead of 10; proxy WACC held' $ms2 $ms3
'Rounding check for SWS P10 cash flow implied by disclosed terminal and g proxy: {0:F6} billion' -f (123.5d * ($swsEquityRate - $swsGrowthProxy) / (1d + $swsGrowthProxy))
'Known discount check and exact horizon fold check passed.'
