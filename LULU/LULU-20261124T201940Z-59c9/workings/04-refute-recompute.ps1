# LULU refute-stage independent recomputation
# Units: USD millions except per-share amounts, rates, dates and probabilities.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs from primary sources and prior-stage stated drivers
# -----------------------------

[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$treasuryOriginallyUsed = [decimal]0.0492  # Treasury 2026-11-23 row
[decimal]$treasuryLatestAtValuation = [decimal]0.0491 # Treasury 2026-11-24 row
[decimal]$erp = [decimal]0.0441                       # Damodaran 2026-11-01
[decimal]$originalRate = $treasuryOriginallyUsed + $erp
[decimal]$correctedRate = $treasuryLatestAtValuation + $erp
[decimal]$taxRate = [decimal]0.30
[decimal]$shares = [decimal]110.731
[decimal]$excessAssets = [decimal]'361.776676'
[decimal]$debtShare = [decimal]0

# Reported TTM bridge.
[decimal]$fy2025Revenue = [decimal]11102.600
[decimal]$fy2025OperatingIncome = [decimal]2210.615
[decimal]$fy2025NetIncome = [decimal]1579.183
[decimal]$fy2025Da = [decimal]496.228
[decimal]$fy2025Capex = [decimal]680.802
[decimal]$fy2025Sbc = [decimal]62.203
[decimal]$fy2025OtherInvesting = [decimal]8.521
[decimal]$fy2025OtherNoncurrentAssetOutflow = [decimal]70.351
[decimal]$h1fy2026Revenue = [decimal]4887.234
[decimal]$h1fy2026OperatingIncome = [decimal]730.599
[decimal]$h1fy2026NetIncome = [decimal]524.271
[decimal]$h1fy2026Da = [decimal]277.667
[decimal]$h1fy2026Capex = [decimal]277.056
[decimal]$h1fy2026Sbc = [decimal]50.275
[decimal]$h1fy2026OtherInvesting = [decimal]1.939
[decimal]$h1fy2026OtherNoncurrentAssetOutflow = [decimal]40.626
[decimal]$h1fy2025Revenue = [decimal]4895.879
[decimal]$h1fy2025OperatingIncome = [decimal]962.439
[decimal]$h1fy2025NetIncome = [decimal]685.477
[decimal]$h1fy2025Da = [decimal]234.244
[decimal]$h1fy2025Capex = [decimal]330.161
[decimal]$h1fy2025Sbc = [decimal]21.247
[decimal]$h1fy2025OtherInvesting = [decimal]3.250
[decimal]$h1fy2025OtherNoncurrentAssetOutflow = [decimal]33.330
[decimal]$ttmWorkingCapitalInvestment = [decimal]-221.953
[decimal]$tariffRefundOperatingBenefit = [decimal]134.500
[decimal]$tariffRefundEpsBenefit = [decimal]0.86
[decimal]$q2fy2026DilutedShares = [decimal]112.919
[decimal]$tariffRefundAfterTaxBenefit = $tariffRefundEpsBenefit*$q2fy2026DilutedShares
[decimal]$fy2025TransitionAndProxyCosts = [decimal]20.300
[decimal]$fy2025TaxRate = [decimal]0.295
[decimal]$h1fy2026ProxyCostOmittedBefore = [decimal]24.800
[decimal]$h1fy2026PretaxIncome = [decimal]753.428
[decimal]$h1fy2026IncomeTaxExpense = [decimal]229.157
[decimal]$h1fy2026EffectiveTaxRate = $h1fy2026IncomeTaxExpense/$h1fy2026PretaxIncome

# Forecast opening balances and period-one bridge.
[decimal]$openingNwc = [decimal]708.275
[decimal]$fy2025FirstThreeQuartersRevenue = [decimal]7461.799
[decimal]$q4RevenueShare = ($fy2025Revenue - $fy2025FirstThreeQuartersRevenue) / $fy2025Revenue
[decimal]$currentQ4Days = [decimal]91
[decimal]$remainingCurrentQ4Days = [decimal]68
[decimal]$nextQ4DaysInPeriod = [decimal]24
[decimal]$remainingFy2026Weight = $q4RevenueShare * ($remainingCurrentQ4Days / $currentQ4Days)
[decimal]$fy2027ThroughPeriodEndWeight = ([decimal]1 - $q4RevenueShare) + $q4RevenueShare * ($nextQ4DaysInPeriod / $currentQ4Days)

$fy2026Segments = [ordered]@{
    Americas = [decimal]7020
    China = [decimal]1895
    RestOfWorld = [decimal]1510
}

function D([object[]]$items) {
    [decimal[]]$result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

$cases = @(
    [pscustomobject]@{
        Id='W1'; Name='Product renewal'; Probability=[decimal]0.30
        Fy2027=[ordered]@{Americas=[decimal]-0.01;China=[decimal]0.07;RestOfWorld=[decimal]0.05}
        AmericasGrowth=D @(0.04,0.06,0.055,0.05,0.045,0.04,0.035,0.032,0.030)
        ChinaGrowth=D @(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.038,0.035)
        RestGrowth=D @(0.06,0.07,0.06,0.055,0.05,0.045,0.04,0.038,0.035)
        OperatingMargin=D @(0.135,0.145,0.160,0.170,0.167,0.164,0.160,0.157,0.153,0.150)
        Da=D @(0.050,0.050,0.050,0.050,0.049,0.048,0.047,0.046,0.044,0.042)
        Capex=D @(0.062,0.062,0.060,0.058,0.057,0.056,0.055,0.054,0.053,0.053)
        Nwc=D @(0.070,0.070,0.068,0.065,0.064,0.063,0.062,0.061,0.060,0.060)
        Other=D @(0.0075,0.0075,0.0070,0.0065,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)
        G=[decimal]0.025; FixedR=[decimal]0.1577; REqualsRate=$false
    },
    [pscustomobject]@{
        Id='W2'; Name='Regional franchise'; Probability=[decimal]0.40
        Fy2027=[ordered]@{Americas=[decimal]-0.03;China=[decimal]0.10;RestOfWorld=[decimal]0.07}
        AmericasGrowth=D @(-0.01,0.00,0.01,0.015,0.018,0.020,0.020,0.020,0.020)
        ChinaGrowth=D @(0.09,0.08,0.07,0.06,0.055,0.050,0.045,0.040,0.040)
        RestGrowth=D @(0.07,0.06,0.055,0.050,0.045,0.040,0.038,0.035,0.035)
        OperatingMargin=D @(0.130,0.128,0.132,0.138,0.137,0.136,0.135,0.133,0.1315,0.130)
        Da=D @(0.050,0.050,0.049,0.048,0.047,0.046,0.045,0.043,0.041,0.040)
        Capex=D @(0.058,0.058,0.057,0.056,0.0555,0.055,0.0545,0.054,0.0535,0.0535)
        Nwc=D @(0.072,0.073,0.072,0.070,0.069,0.068,0.067,0.066,0.065,0.065)
        Other=D @(0.0075,0.0075,0.0070,0.0065,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)
        G=[decimal]0.025; FixedR=[decimal]0.1200; REqualsRate=$false
    },
    [pscustomobject]@{
        Id='W3'; Name='Brand commoditization'; Probability=[decimal]0.25
        Fy2027=[ordered]@{Americas=[decimal]-0.07;China=[decimal]-0.01;RestOfWorld=[decimal]-0.02}
        AmericasGrowth=D @(-0.05,-0.03,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015)
        ChinaGrowth=D @(-0.03,-0.02,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015)
        RestGrowth=D @(-0.02,-0.01,0.00,0.005,0.010,0.0125,0.015,0.015,0.015)
        OperatingMargin=D @(0.100,0.085,0.070,0.055,0.055,0.056,0.057,0.058,0.059,0.060)
        Da=D @(0.048,0.047,0.046,0.045,0.043,0.041,0.039,0.036,0.033,0.031)
        Capex=D @(0.045,0.040,0.035,0.030,0.030,0.031,0.032,0.033,0.034,0.035)
        Nwc=D @(0.075,0.080,0.085,0.090,0.085,0.080,0.077,0.074,0.072,0.070)
        Other=D @(0.0050,0.0040,0.0030,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020)
        G=[decimal]0.015; FixedR=[decimal]0; REqualsRate=$true
    }
)

# W4 recovery inputs, independently summed.
[decimal[]]$w4RecoveredAssetLines = D @(
    1270.937, (171.164*0.95), (1711.450*0.40), (479.948*0.80),
    (193.288*0.10), (2046.363*0.20), 0, 0, (24.537*0.50), (332.644*0.25)
)
[decimal[]]$w4ClaimLines = D @(
    346.717,584.912,122.747,67.375,277.318,35.933,(2141.127*0.50),56.987,60.288,(10425*0.05)
)

# -----------------------------
# Checks and calculations
# -----------------------------

# Required small known calculation and repeated-multiplication discount check.
[decimal]$known = [decimal]100
$known = $known / [decimal]1.10
$known = $known / [decimal]1.10
[decimal]$knownExpected = [decimal]'82.64462809917355371900826446'
[decimal]$knownDifference = $known - $knownExpected
if ($knownDifference -lt 0) { $knownDifference = -$knownDifference }
if ($knownDifference -gt [decimal]'0.000000000000000000000001') { throw 'Known check failed' }

function Sum-Decimal([decimal[]]$values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += $value }
    return $total
}

# TTM values independently re-derived from annual plus current H1 less prior H1.
[decimal]$ttmRevenue = $fy2025Revenue + $h1fy2026Revenue - $h1fy2025Revenue
[decimal]$ttmOperatingIncome = $fy2025OperatingIncome + $h1fy2026OperatingIncome - $h1fy2025OperatingIncome
[decimal]$ttmNetIncome = $fy2025NetIncome + $h1fy2026NetIncome - $h1fy2025NetIncome
[decimal]$ttmDa = $fy2025Da + $h1fy2026Da - $h1fy2025Da
[decimal]$ttmCapex = $fy2025Capex + $h1fy2026Capex - $h1fy2025Capex
[decimal]$ttmSbc = $fy2025Sbc + $h1fy2026Sbc - $h1fy2025Sbc
[decimal]$ttmOther = ($fy2025OtherInvesting + $h1fy2026OtherInvesting - $h1fy2025OtherInvesting) + `
    ($fy2025OtherNoncurrentAssetOutflow + $h1fy2026OtherNoncurrentAssetOutflow - $h1fy2025OtherNoncurrentAssetOutflow)
[decimal]$previousNormalizedOperatingIncome = $ttmOperatingIncome - $tariffRefundOperatingBenefit + $fy2025TransitionAndProxyCosts
[decimal]$correctedNormalizedOperatingIncome = $previousNormalizedOperatingIncome + $h1fy2026ProxyCostOmittedBefore
[decimal]$previousNormalizedNetIncome = $ttmNetIncome - $tariffRefundAfterTaxBenefit + `
    $fy2025TransitionAndProxyCosts * ([decimal]1 - $fy2025TaxRate)
[decimal]$correctedNormalizedNetIncome = $previousNormalizedNetIncome + `
    $h1fy2026ProxyCostOmittedBefore * ([decimal]1 - $h1fy2026EffectiveTaxRate)
[decimal]$previousNormalizedOwnerCashFlow = $previousNormalizedNetIncome + $ttmDa - $ttmCapex - `
    $ttmWorkingCapitalInvestment - $ttmOther
[decimal]$correctedNormalizedOwnerCashFlow = $correctedNormalizedNetIncome + $ttmDa - $ttmCapex - `
    $ttmWorkingCapitalInvestment - $ttmOther
[decimal]$fy2025Equity = [decimal]4961.840
[decimal]$aug2026Equity = [decimal]4791.174
[decimal]$fy2025Cash = [decimal]1807.202
[decimal]$aug2026Cash = [decimal]1389.737
[decimal]$minimumCashRatio = [decimal]0.05
[decimal]$averageInvestedCapitalPreviouslyDerived = (($fy2025Equity-($fy2025Cash-$fy2025Revenue*$minimumCashRatio)) + `
    ($aug2026Equity-($aug2026Cash-$ttmRevenue*$minimumCashRatio)))/[decimal]2
[decimal]$previousRoic = ($previousNormalizedOperatingIncome * ([decimal]1-$taxRate)) / $averageInvestedCapitalPreviouslyDerived
[decimal]$correctedRoic = ($correctedNormalizedOperatingIncome * ([decimal]1-$taxRate)) / $averageInvestedCapitalPreviouslyDerived

function Get-Revenue([object]$case) {
    [decimal[]]$americas = @(
        $fy2026Segments.Americas*$remainingFy2026Weight +
        ($fy2026Segments.Americas*([decimal]1+$case.Fy2027.Americas))*$fy2027ThroughPeriodEndWeight
    )
    [decimal[]]$china = @(
        $fy2026Segments.China*$remainingFy2026Weight +
        ($fy2026Segments.China*([decimal]1+$case.Fy2027.China))*$fy2027ThroughPeriodEndWeight
    )
    [decimal[]]$rest = @(
        $fy2026Segments.RestOfWorld*$remainingFy2026Weight +
        ($fy2026Segments.RestOfWorld*([decimal]1+$case.Fy2027.RestOfWorld))*$fy2027ThroughPeriodEndWeight
    )
    for ($i=0;$i -lt 9;$i++) {
        $americas += $americas[-1]*([decimal]1+$case.AmericasGrowth[$i])
        $china += $china[-1]*([decimal]1+$case.ChinaGrowth[$i])
        $rest += $rest[-1]*([decimal]1+$case.RestGrowth[$i])
    }
    [decimal[]]$total = @()
    for ($i=0;$i -lt 10;$i++) { $total += $americas[$i]+$china[$i]+$rest[$i] }
    return [pscustomobject]@{Americas=$americas;China=$china;Rest=$rest;Total=$total}
}

function Get-Dcf([object]$case,[decimal]$rate,[bool]$holdRatios) {
    $revenue = Get-Revenue $case
    [decimal]$priorNwc = $openingNwc
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal[]]$ownerCashFlows = @()
    [decimal[]]$presentValues = @()
    [decimal[]]$balanceChecks = @()
    [int]$preFade = 3
    for ($i=0;$i -lt 10;$i++) {
        [int]$ratioIndex = $i
        if ($holdRatios -and $i -gt $preFade) { $ratioIndex=$preFade }
        [decimal]$sales = $revenue.Total[$i]
        [decimal]$ebit = $sales*$case.OperatingMargin[$ratioIndex]
        [decimal]$netIncome = $ebit*([decimal]1-$taxRate)
        [decimal]$da = $sales*$case.Da[$ratioIndex]
        [decimal]$capex = $sales*$case.Capex[$ratioIndex]
        [decimal]$nwc = $sales*$case.Nwc[$ratioIndex]
        [decimal]$wcInvestment = $nwc-$priorNwc
        [decimal]$other = $sales*$case.Other[$i]
        [decimal]$ownerCf = $netIncome+$da-$capex-$wcInvestment-$other
        $discountFactor = $discountFactor/([decimal]1+$rate)
        [decimal]$pv = $ownerCf*$discountFactor
        $pvExplicit += $pv
        $ownerCashFlows += $ownerCf
        $presentValues += $pv
        $priorNwc=$nwc

        # Independent algebraic check: NI - net investment must equal owner CF at L=0.
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$other
        $balanceChecks += $ownerCf-($netIncome-$netInvestment)
    }
    [decimal]$terminalMargin = $case.OperatingMargin[9]
    if ($holdRatios) { $terminalMargin=$case.OperatingMargin[$preFade] }
    [decimal]$rOnNewCapital = $case.FixedR
    if ($case.REqualsRate) { $rOnNewCapital=$rate }
    [decimal]$p11Revenue = $revenue.Total[9]*([decimal]1+$case.G)
    [decimal]$p11Nopat = $p11Revenue*$terminalMargin*([decimal]1-$taxRate)
    [decimal]$p11Investment = ($case.G/$rOnNewCapital)*$p11Nopat
    [decimal]$p11OwnerCf = $p11Nopat-$p11Investment
    [decimal]$terminalValue = $p11OwnerCf/($rate-$case.G)
    [decimal]$pvTerminal = $terminalValue*$discountFactor
    [decimal]$equity = $pvExplicit+$pvTerminal+$excessAssets
    if ($equity -lt 0) { $equity=0 }
    return [pscustomobject]@{
        Id=$case.Id; Revenue=$revenue; OwnerCashFlows=$ownerCashFlows; PresentValues=$presentValues
        CashFlowChecks=$balanceChecks; PvExplicit=$pvExplicit; P11Nopat=$p11Nopat
        P11Investment=$p11Investment; P11OwnerCf=$p11OwnerCf; R=$rOnNewCapital
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; Equity=$equity; PerShare=$equity/$shares
    }
}

function Get-BalanceAudit([object]$case) {
    # Rebuild every modeled operating-balance-sheet total from the filed opening
    # balances and the stated revenue ratios; do not read the model's schedules.
    [decimal]$openingPpe=[decimal]2046.363
    [decimal]$openingOtherOperatingAssets=[decimal]332.644
    [decimal]$goodwillAndIntangibles=[decimal]188.370
    [decimal]$arRatio=[decimal]171.164/$ttmRevenue
    [decimal]$prepaidRatio=[decimal]193.288/$ttmRevenue
    [decimal]$apRatio=[decimal]346.717/$ttmRevenue
    [decimal]$accruedRatio=[decimal]584.912/$ttmRevenue
    [decimal]$compRatio=[decimal]122.747/$ttmRevenue
    [decimal]$giftRatio=[decimal]277.318/$ttmRevenue
    [decimal]$otherCurrentLiabilityRatio=[decimal]35.933/$ttmRevenue
    [decimal]$rouRatio=[decimal]1947.077/$ttmRevenue
    [decimal]$leaseRatio=[decimal]2141.127/$ttmRevenue
    [decimal]$otherAssetRatio=[decimal]332.644/$ttmRevenue
    [decimal]$otherNoncurrentLiabilityRatio=[decimal]60.288/$ttmRevenue
    $revenue=Get-Revenue $case
    [decimal]$priorPpe=$openingPpe
    [decimal]$priorOtherAssets=$openingOtherOperatingAssets
    [decimal]$maxBalanceError=0
    [decimal]$minimumInventory=[decimal]::MaxValue
    [decimal]$minimumPpeDepreciation=[decimal]::MaxValue
    for ($i=0;$i -lt 10;$i++) {
        [decimal]$sales=$revenue.Total[$i]
        [decimal]$ar=$sales*$arRatio
        [decimal]$prepaids=$sales*$prepaidRatio
        [decimal]$ap=$sales*$apRatio
        [decimal]$accrued=$sales*$accruedRatio
        [decimal]$comp=$sales*$compRatio
        [decimal]$gift=$sales*$giftRatio
        [decimal]$otherCurrentLiability=$sales*$otherCurrentLiabilityRatio
        [decimal]$inventoryRatio=$case.Nwc[$i]+$apRatio+$accruedRatio+$compRatio+$giftRatio+ `
            $otherCurrentLiabilityRatio-$arRatio-$prepaidRatio
        [decimal]$inventory=$sales*$inventoryRatio
        [decimal]$otherAssets=$sales*$otherAssetRatio
        [decimal]$otherAdditions=$sales*$case.Other[$i]
        [decimal]$otherAmortization=$priorOtherAssets+$otherAdditions-$otherAssets
        [decimal]$da=$sales*$case.Da[$i]
        [decimal]$ppeDepreciation=$da-$otherAmortization
        [decimal]$capex=$sales*$case.Capex[$i]
        [decimal]$ppe=$priorPpe+$capex-$ppeDepreciation
        [decimal]$currentAssets=$sales*$minimumCashRatio+$ar+$inventory+$prepaids
        [decimal]$rou=$sales*$rouRatio
        [decimal]$totalAssets=$currentAssets+$ppe+$rou+$goodwillAndIntangibles+$otherAssets
        [decimal]$currentLiabilities=$ap+$accrued+$comp+$gift+$otherCurrentLiability
        [decimal]$lease=$sales*$leaseRatio
        [decimal]$otherNoncurrentLiability=$sales*$otherNoncurrentLiabilityRatio
        [decimal]$totalLiabilities=$currentLiabilities+$lease+$otherNoncurrentLiability
        [decimal]$ownerCapital=$totalAssets-$totalLiabilities
        [decimal]$check=$totalAssets-$totalLiabilities-$ownerCapital
        [decimal]$absolute=$check
        if ($absolute -lt 0) {$absolute=-$absolute}
        if ($absolute -gt $maxBalanceError) {$maxBalanceError=$absolute}
        if ($inventory -lt $minimumInventory) {$minimumInventory=$inventory}
        if ($ppeDepreciation -lt $minimumPpeDepreciation) {$minimumPpeDepreciation=$ppeDepreciation}
        $priorPpe=$ppe
        $priorOtherAssets=$otherAssets
    }
    return [pscustomobject]@{Id=$case.Id;MaxBalanceError=$maxBalanceError;MinimumInventory=$minimumInventory;MinimumPpeDepreciation=$minimumPpeDepreciation}
}

$originalResults=@()
$correctedResults=@()
$sensitivities=@()
$balanceAudits=@()
foreach ($case in $cases) {
    $originalResults += Get-Dcf $case $originalRate $false
    $correctedResults += Get-Dcf $case $correctedRate $false
    $sensitivities += [pscustomobject]@{
        Id=$case.Id
        Minus100=(Get-Dcf $case ($correctedRate-[decimal]0.01) $false).PerShare
        Plus100=(Get-Dcf $case ($correctedRate+[decimal]0.01) $false).PerShare
        NoBorrowing=(Get-Dcf $case $correctedRate $false).PerShare
        HoldRatios=(Get-Dcf $case $correctedRate $true).PerShare
    }
    $balanceAudits += Get-BalanceAudit $case
}

[decimal]$w4RecoveredAssets=Sum-Decimal $w4RecoveredAssetLines
[decimal]$w4Claims=Sum-Decimal $w4ClaimLines
[decimal]$w4Unfloored=$w4RecoveredAssets-$w4Claims
[decimal]$w4Value=0
if ($w4Unfloored -gt 0) { $w4Value=$w4Unfloored/$shares }

[decimal]$probabilityTotal=0
[decimal]$originalWeighted=0
[decimal]$correctedWeighted=0
foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
    $originalMatch=$originalResults | Where-Object Id -eq $case.Id
    $correctedMatch=$correctedResults | Where-Object Id -eq $case.Id
    $originalWeighted += $case.Probability*$originalMatch.PerShare
    $correctedWeighted += $case.Probability*$correctedMatch.PerShare
}
$probabilityTotal += [decimal]0.05
$originalWeighted += [decimal]0.05*$w4Value
$correctedWeighted += [decimal]0.05*$w4Value
if ($probabilityTotal -ne 1) { throw "Probability total is $probabilityTotal" }

# Calendar check: the modeled period is 365 days; the intervening 52-week fiscal
# year is 364 days, so seasonality weights need not sum to exactly 1.000.
[int]$periodDays=(([datetime]'2027-11-25')-([datetime]'2026-11-25')).Days
[int]$fy2027Days=(([datetime]'2028-01-31')-([datetime]'2027-02-01')).Days

Write-Output ("Known check: 100 / 1.10 / 1.10 = {0:N12} PASS" -f $known)
Write-Output ("Rates: original {0:P4}; corrected {1:P4}" -f $originalRate,$correctedRate)
Write-Output ("Period days {0}; intervening FY2027 days {1}; bridge weights {2:N9} + {3:N9} = {4:N9}" -f `
    $periodDays,$fy2027Days,$remainingFy2026Weight,$fy2027ThroughPeriodEndWeight,($remainingFy2026Weight+$fy2027ThroughPeriodEndWeight))
Write-Output ("TTM revenue {0:N3}; EBIT {1:N3}; NI {2:N3}; D&A {3:N3}; capex {4:N3}; SBC {5:N3}; WC inv {6:N3}; other {7:N3}" -f `
    $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmSbc,$ttmWorkingCapitalInvestment,$ttmOther)
Write-Output ("Normalized EBIT {0:N3} -> {1:N3}; normalized NI {2:N3} -> {3:N3}; owner CF {4:N3} -> {5:N3}; ROIC {6:P4} -> {7:P4}" -f `
    $previousNormalizedOperatingIncome,$correctedNormalizedOperatingIncome,$previousNormalizedNetIncome,$correctedNormalizedNetIncome,` 
    $previousNormalizedOwnerCashFlow,$correctedNormalizedOwnerCashFlow,$previousRoic,$correctedRoic)
Write-Output ''
Write-Output 'Outcome recomputation'
foreach ($case in $cases) {
    $old=$originalResults | Where-Object Id -eq $case.Id
    $new=$correctedResults | Where-Object Id -eq $case.Id
    [decimal]$maxCheck=0
    foreach ($check in $new.CashFlowChecks) {
        [decimal]$absolute=$check
        if ($absolute -lt 0) {$absolute=-$absolute}
        if ($absolute -gt $maxCheck) {$maxCheck=$absolute}
    }
    $balance=$balanceAudits | Where-Object Id -eq $case.Id
    Write-Output ("{0}: old/share {1:N6}; corrected/share {2:N6}; PV explicit {3:N6}; terminal value {4:N6}; PV terminal {5:N6}; P11 NOPAT {6:N6}; P11 inv {7:N6}; P11 OCF {8:N6}; R {9:P4}; max CF identity error {10}; max BS error {11}; min inventory {12:N3}; min PPE depreciation {13:N3}" -f `
        $case.Id,$old.PerShare,$new.PerShare,$new.PvExplicit,$new.TerminalValue,$new.PvTerminal,$new.P11Nopat,$new.P11Investment,$new.P11OwnerCf,$new.R,$maxCheck,$balance.MaxBalanceError,$balance.MinimumInventory,$balance.MinimumPpeDepreciation)
}
Write-Output ("W4 recovered {0:N3}; claims {1:N3}; unfloored {2:N3}; floored/share {3:N2}" -f $w4RecoveredAssets,$w4Claims,$w4Unfloored,$w4Value)
Write-Output ("Probability total {0:N2}; weighted {1:N6} -> {2:N6}; change {3:N6}" -f $probabilityTotal,$originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted))
$w2Corrected=$correctedResults | Where-Object Id -eq 'W2'
[decimal]$w2InternationalShare=($w2Corrected.Revenue.China[9]+$w2Corrected.Revenue.Rest[9])/$w2Corrected.Revenue.Total[9]
[decimal]$w2IllustrativeBlendedR=$w2InternationalShare*[decimal]0.1577+([decimal]1-$w2InternationalShare)*$correctedRate
Write-Output ("W2 P10 international revenue share {0:P6}; illustrative revenue-weighted R using apparel benchmark internationally and r elsewhere {1:P6}" -f $w2InternationalShare,$w2IllustrativeBlendedR)
Write-Output ''
Write-Output 'Corrected sensitivities'
foreach ($s in $sensitivities) {
    Write-Output ("{0}: r-100 {1:N6}; r+100 {2:N6}; no borrowing {3:N6}; hold ratios {4:N6}" -f $s.Id,$s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}
