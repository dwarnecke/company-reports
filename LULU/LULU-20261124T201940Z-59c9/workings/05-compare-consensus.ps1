# LULU compare-stage calculations. USD millions except ratios and per-share data.
# Outside consensus inputs are MarketScreener's November 23, 2026 annual and
# quarterly tables. Its February 2027/2028/2029 columns correspond to LULU
# FY2026/FY2027/FY2028.
[decimal]$cmpFy26Revenue = 10467
[decimal]$cmpFy27Revenue = 10341
[decimal]$cmpFy28Revenue = 10647
[decimal]$cmpFy26Ebit = 1504
[decimal]$cmpFy27Ebit = 1281
[decimal]$cmpFy28Ebit = 1344
[decimal]$cmpFy26NetIncome = 1094
[decimal]$cmpFy27NetIncome = 941.6
[decimal]$cmpFy28NetIncome = 1020

[decimal[]]$cmpFy26QuarterRevenue = @(2472,2416,2314,3257)
[decimal[]]$cmpFy27QuarterRevenue = @(2331,2338,2299,3235)
[decimal[]]$cmpFy28KnownQuarterRevenue = @(2388,2357)
[decimal[]]$cmpFy26QuarterEbit = @(276.9,453.7,159.2,633.7)
[decimal[]]$cmpFy27QuarterEbit = @(192.7,272.9,125,572.5)
[decimal[]]$cmpFy28KnownQuarterEbit = @(178.4,244.2)
[decimal[]]$cmpFy26QuarterNetIncome = @(195,329.2,117.6,451.4)
[decimal[]]$cmpFy27QuarterNetIncome = @(140,201.8,93.75,418.4)
[decimal[]]$cmpFy28KnownQuarterNetIncome = @(127.6,176.4)

[decimal]$cmpQuarterDays = 91
[decimal]$cmpP1Fy26Q4Days = 68
[decimal]$cmpP1Fy27Q4Days = 24
[decimal]$cmpP2Fy27Q4Days = 67
[decimal]$cmpP2Fy28Q4Days = 26

# Disclosed outside-method inputs.
[decimal]$cmpMchRate = 0.09
[int]$cmpMchYears = 5
[decimal]$cmpMchExitMultiple = 10
[decimal]$cmpMchNetDebt = 620
[decimal]$cmpMchShares = 115
[decimal]$cmpMorningstarTerminalMargin = 0.20

# Reuse the independently checked refute-stage forecast engine and inputs.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Required small known calculation, independently repeated in this stage.
[decimal]$cmpKnown = 100
$cmpKnown = $cmpKnown / [decimal]1.10
$cmpKnown = $cmpKnown / [decimal]1.10
[decimal]$cmpKnownExpected = [decimal]'82.64462809917355371900826446'
[decimal]$cmpKnownDifference = $cmpKnown - $cmpKnownExpected
if ($cmpKnownDifference -lt 0) { $cmpKnownDifference = -$cmpKnownDifference }
if ($cmpKnownDifference -gt [decimal]'0.000000000000000000000001') { throw 'Compare-stage known check failed' }

function Get-CmpSum([decimal[]]$values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += $value }
    return $total
}

function Get-CmpNormalizedQuarterProfile([decimal]$annual,[decimal[]]$quarters) {
    [decimal]$quarterTotal = Get-CmpSum $quarters
    [decimal[]]$profile = @()
    foreach ($quarter in $quarters) { $profile += $quarter*$annual/$quarterTotal }
    return ,$profile
}

function Get-CmpInferredQuarterProfile(
    [decimal]$annual,
    [decimal[]]$knownFirstHalf,
    [decimal[]]$priorSecondHalf
) {
    [decimal]$remaining = $annual-$knownFirstHalf[0]-$knownFirstHalf[1]
    [decimal]$priorSecondHalfTotal = $priorSecondHalf[0]+$priorSecondHalf[1]
    [decimal[]]$profile = @($knownFirstHalf[0],$knownFirstHalf[1])
    $profile += $remaining*$priorSecondHalf[0]/$priorSecondHalfTotal
    $profile += $remaining*$priorSecondHalf[1]/$priorSecondHalfTotal
    return ,$profile
}

function Get-CmpRebasedPeriods(
    [decimal[]]$fy26,
    [decimal[]]$fy27,
    [decimal[]]$fy28
) {
    [decimal]$p1 = $fy26[3]*($cmpP1Fy26Q4Days/$cmpQuarterDays) + `
        $fy27[0]+$fy27[1]+$fy27[2]+$fy27[3]*($cmpP1Fy27Q4Days/$cmpQuarterDays)
    [decimal]$p2 = $fy27[3]*($cmpP2Fy27Q4Days/$cmpQuarterDays) + `
        $fy28[0]+$fy28[1]+$fy28[2]+$fy28[3]*($cmpP2Fy28Q4Days/$cmpQuarterDays)
    return [decimal[]]@($p1,$p2)
}

$cmpFy26RevenueProfile = Get-CmpNormalizedQuarterProfile $cmpFy26Revenue $cmpFy26QuarterRevenue
$cmpFy27RevenueProfile = Get-CmpNormalizedQuarterProfile $cmpFy27Revenue $cmpFy27QuarterRevenue
$cmpFy28RevenueProfile = Get-CmpInferredQuarterProfile $cmpFy28Revenue $cmpFy28KnownQuarterRevenue @($cmpFy27QuarterRevenue[2],$cmpFy27QuarterRevenue[3])
$cmpFy26EbitProfile = Get-CmpNormalizedQuarterProfile $cmpFy26Ebit $cmpFy26QuarterEbit
$cmpFy27EbitProfile = Get-CmpNormalizedQuarterProfile $cmpFy27Ebit $cmpFy27QuarterEbit
$cmpFy28EbitProfile = Get-CmpInferredQuarterProfile $cmpFy28Ebit $cmpFy28KnownQuarterEbit @($cmpFy27QuarterEbit[2],$cmpFy27QuarterEbit[3])
$cmpFy26NetIncomeProfile = Get-CmpNormalizedQuarterProfile $cmpFy26NetIncome $cmpFy26QuarterNetIncome
$cmpFy27NetIncomeProfile = Get-CmpNormalizedQuarterProfile $cmpFy27NetIncome $cmpFy27QuarterNetIncome
$cmpFy28NetIncomeProfile = Get-CmpInferredQuarterProfile $cmpFy28NetIncome $cmpFy28KnownQuarterNetIncome @($cmpFy27QuarterNetIncome[2],$cmpFy27QuarterNetIncome[3])

[decimal[]]$cmpConsensusRevenue = Get-CmpRebasedPeriods $cmpFy26RevenueProfile $cmpFy27RevenueProfile $cmpFy28RevenueProfile
[decimal[]]$cmpConsensusEbit = Get-CmpRebasedPeriods $cmpFy26EbitProfile $cmpFy27EbitProfile $cmpFy28EbitProfile
[decimal[]]$cmpConsensusNetIncome = Get-CmpRebasedPeriods $cmpFy26NetIncomeProfile $cmpFy27NetIncomeProfile $cmpFy28NetIncomeProfile

# Recompute period-one and period-two model operating metrics. The 5% W4
# recovery outcome contributes zero revenue and net income, so these are
# unconditional probability-weighted metrics rather than survival-conditioned.
[decimal[]]$cmpWeightedRevenue = @(0,0)
[decimal[]]$cmpWeightedNetIncome = @(0,0)
[decimal[]]$cmpW2Revenue = @(0,0)
[decimal[]]$cmpW2NetIncome = @(0,0)
foreach ($case in $cases) {
    $result = $correctedResults | Where-Object Id -eq $case.Id
    for ($i=0;$i -lt 2;$i++) {
        [decimal]$caseRevenue = $result.Revenue.Total[$i]
        [decimal]$caseNetIncome = $caseRevenue*$case.OperatingMargin[$i]*([decimal]1-$taxRate)
        $cmpWeightedRevenue[$i] += $case.Probability*$caseRevenue
        $cmpWeightedNetIncome[$i] += $case.Probability*$caseNetIncome
        if ($case.Id -eq 'W2') {
            $cmpW2Revenue[$i] = $caseRevenue
            $cmpW2NetIncome[$i] = $caseNetIncome
        }
    }
}

# Net-income gap decomposition. "Basis" is consensus NI less consensus EBIT
# taxed at the model's 30% rate, capturing net other income and tax-basis
# differences together. Scale uses W2's net margin; margin is the exact residual.
[decimal[]]$cmpNetIncomeGap = @(0,0)
[decimal[]]$cmpBasisGap = @(0,0)
[decimal[]]$cmpScaleGap = @(0,0)
[decimal[]]$cmpMarginGap = @(0,0)
for ($i=0;$i -lt 2;$i++) {
    [decimal]$w2NetMargin = $cmpW2NetIncome[$i]/$cmpW2Revenue[$i]
    $cmpNetIncomeGap[$i] = $cmpConsensusNetIncome[$i]-$cmpW2NetIncome[$i]
    $cmpBasisGap[$i] = $cmpConsensusNetIncome[$i]-$cmpConsensusEbit[$i]*([decimal]1-$taxRate)
    $cmpScaleGap[$i] = ($cmpConsensusRevenue[$i]-$cmpW2Revenue[$i])*$w2NetMargin
    $cmpMarginGap[$i] = $cmpNetIncomeGap[$i]-$cmpBasisGap[$i]-$cmpScaleGap[$i]
}

function Get-CmpWeightedStandardValue([decimal]$rate) {
    [decimal]$value = 0
    foreach ($case in $cases) {
        $value += $case.Probability*(Get-Dcf $case $rate $false).PerShare
    }
    return $value
}

function Get-CmpExitValue(
    [object]$case,
    [decimal]$rate,
    [int]$years,
    [decimal]$multiple,
    [decimal]$assetAdjustment,
    [decimal]$shareCount
) {
    $standard = Get-Dcf $case $rate $false
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    for ($i=0;$i -lt $years;$i++) {
        $discountFactor = $discountFactor/([decimal]1+$rate)
        $pvExplicit += $standard.OwnerCashFlows[$i]*$discountFactor
    }
    [decimal]$terminalValue = $standard.OwnerCashFlows[$years-1]*$multiple
    [decimal]$equity = $pvExplicit+$terminalValue*$discountFactor+$assetAdjustment
    if ($equity -lt 0) { $equity=0 }
    return $equity/$shareCount
}

function Get-CmpWeightedExitValue(
    [decimal]$rate,
    [int]$years,
    [decimal]$multiple,
    [decimal]$assetAdjustment,
    [decimal]$shareCount
) {
    [decimal]$value = 0
    foreach ($case in $cases) {
        $value += $case.Probability*(Get-CmpExitValue $case $rate $years $multiple $assetAdjustment $shareCount)
    }
    return $value
}

# MCH sequential method bridge.
[decimal]$cmpMchStep0 = $correctedWeighted
[decimal]$cmpMchStep1 = Get-CmpWeightedStandardValue $cmpMchRate
[decimal]$cmpMchStep2 = Get-CmpWeightedExitValue $cmpMchRate $cmpMchYears $cmpMchExitMultiple $excessAssets $shares
[decimal]$cmpMchStep3 = Get-CmpWeightedExitValue $cmpMchRate $cmpMchYears $cmpMchExitMultiple (-$cmpMchNetDebt) $shares
[decimal]$cmpMchStep4 = Get-CmpWeightedExitValue $cmpMchRate $cmpMchYears $cmpMchExitMultiple (-$cmpMchNetDebt) $cmpMchShares

# Morningstar sequential bridge: its September thesis maps to W1's product and
# global-expansion cause. Then fade W1's operating margin linearly from its
# period-one 13.5% to Morningstar's disclosed 20% floor in period 10. This is a
# diagnostic only; Morningstar does not disclose the exact timing.
$cmpW1Case = $cases | Where-Object Id -eq 'W1'
[decimal]$cmpMorningstarStep0 = $correctedWeighted
[decimal]$cmpMorningstarStep1 = (Get-Dcf $cmpW1Case $correctedRate $false).PerShare
[decimal[]]$cmpMorningstarMargins = @()
for ($i=0;$i -lt 10;$i++) {
    $cmpMorningstarMargins += $cmpW1Case.OperatingMargin[0] + `
        ($cmpMorningstarTerminalMargin-$cmpW1Case.OperatingMargin[0])*([decimal]$i/[decimal]9)
}
$cmpMorningstarCase = $cmpW1Case | Select-Object *
$cmpMorningstarCase.OperatingMargin = $cmpMorningstarMargins
[decimal]$cmpMorningstarStep2 = (Get-Dcf $cmpMorningstarCase $correctedRate $false).PerShare
$cmpMorningstarPerpetuityCase = $cmpMorningstarCase | Select-Object *
$cmpMorningstarPerpetuityCase.FixedR = [decimal]0
$cmpMorningstarPerpetuityCase.REqualsRate = $true
[decimal]$cmpMorningstarStep3 = (Get-Dcf $cmpMorningstarPerpetuityCase $correctedRate $false).PerShare

# Exact add-up checks.
for ($i=0;$i -lt 2;$i++) {
    [decimal]$gapCheck = $cmpNetIncomeGap[$i]-$cmpBasisGap[$i]-$cmpScaleGap[$i]-$cmpMarginGap[$i]
    if ($gapCheck -ne 0) { throw "Gap decomposition failed in period $($i+1): $gapCheck" }
}

Write-Output ("Known check: 100 / 1.10 / 1.10 = {0:N12} PASS" -f $cmpKnown)
Write-Output 'Consensus profiles (annual-control totals preserved)'
foreach ($label in @('FY26 revenue','FY27 revenue','FY28 revenue','FY26 EBIT','FY27 EBIT','FY28 EBIT','FY26 NI','FY27 NI','FY28 NI')) {
    switch ($label) {
        'FY26 revenue' {$profile=$cmpFy26RevenueProfile}
        'FY27 revenue' {$profile=$cmpFy27RevenueProfile}
        'FY28 revenue' {$profile=$cmpFy28RevenueProfile}
        'FY26 EBIT' {$profile=$cmpFy26EbitProfile}
        'FY27 EBIT' {$profile=$cmpFy27EbitProfile}
        'FY28 EBIT' {$profile=$cmpFy28EbitProfile}
        'FY26 NI' {$profile=$cmpFy26NetIncomeProfile}
        'FY27 NI' {$profile=$cmpFy27NetIncomeProfile}
        'FY28 NI' {$profile=$cmpFy28NetIncomeProfile}
    }
    Write-Output ("{0}: {1:N3}, {2:N3}, {3:N3}, {4:N3}; total {5:N3}" -f $label,$profile[0],$profile[1],$profile[2],$profile[3],(Get-CmpSum $profile))
}
Write-Output ''
for ($i=0;$i -lt 2;$i++) {
    Write-Output ("P{0} consensus: revenue {1:N3}; EBIT {2:N3}; NI {3:N3}; EPS on 110.731m {4:N4}" -f ($i+1),$cmpConsensusRevenue[$i],$cmpConsensusEbit[$i],$cmpConsensusNetIncome[$i],($cmpConsensusNetIncome[$i]/$shares))
    Write-Output ("P{0} probability-weighted: revenue {1:N3}; NI {2:N3}; EPS {3:N4}" -f ($i+1),$cmpWeightedRevenue[$i],$cmpWeightedNetIncome[$i],($cmpWeightedNetIncome[$i]/$shares))
    Write-Output ("P{0} W2 most likely: revenue {1:N3}; NI {2:N3}; EPS {3:N4}" -f ($i+1),$cmpW2Revenue[$i],$cmpW2NetIncome[$i],($cmpW2NetIncome[$i]/$shares))
    Write-Output ("P{0} consensus-minus-W2 NI gap {1:N3} = basis {2:N3} + scale {3:N3} + margin {4:N3}" -f ($i+1),$cmpNetIncomeGap[$i],$cmpBasisGap[$i],$cmpScaleGap[$i],$cmpMarginGap[$i])
}
Write-Output ''
Write-Output ("MCH bridge: base {0:N6}; r=9% {1:N6} ({2:+0.000000;-0.000000;0.000000}); 5yr/10x {3:N6} ({4:+0.000000;-0.000000;0.000000}); replace excess assets with 620 net debt {5:N6} ({6:+0.000000;-0.000000;0.000000}); shares 115 {7:N6} ({8:+0.000000;-0.000000;0.000000})" -f $cmpMchStep0,$cmpMchStep1,($cmpMchStep1-$cmpMchStep0),$cmpMchStep2,($cmpMchStep2-$cmpMchStep1),$cmpMchStep3,($cmpMchStep3-$cmpMchStep2),$cmpMchStep4,($cmpMchStep4-$cmpMchStep3))
Write-Output ("Morningstar bridge: base {0:N6}; W1 single path {1:N6} ({2:+0.000000;-0.000000;0.000000}); W1 margin fade to 20% {3:N6} ({4:+0.000000;-0.000000;0.000000}); terminal R=r immediately after P10 {5:N6} ({6:+0.000000;-0.000000;0.000000})" -f $cmpMorningstarStep0,$cmpMorningstarStep1,($cmpMorningstarStep1-$cmpMorningstarStep0),$cmpMorningstarStep2,($cmpMorningstarStep2-$cmpMorningstarStep1),$cmpMorningstarStep3,($cmpMorningstarStep3-$cmpMorningstarStep2))
