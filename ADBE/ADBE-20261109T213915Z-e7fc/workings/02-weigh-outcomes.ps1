# Adobe Inc. (ADBE) weigh-stage calculations
# Units are USD millions except percentages and probabilities.
# Filing and company-source locators are stated in the stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    [math]::Round(([decimal]100 * $Numerator / $Denominator), 2)
}

function Assert-DecimalEqual([string]$Label, [decimal]$Actual, [decimal]$Expected) {
    if ($Actual -ne $Expected) {
        throw "$Label failed: actual=$Actual expected=$Expected"
    }
}

# Required arithmetic sanity check.
$known = [decimal]100 + [decimal]25 - [decimal]10
Assert-DecimalEqual 'Known arithmetic test' $known ([decimal]115)
Write-Output "Known arithmetic test: 100 + 25 - 10 = $known (PASS)"

# Research-stage TTM owner-cash bridge.
$ttmRevenue = [decimal]25970
$ownerCashBeforeAcquisitions = [decimal]8546
$ttmAcquisitionCash = [decimal]1560
$ownerCashAfterAcquisitions = $ownerCashBeforeAcquisitions - $ttmAcquisitionCash

Write-Output "`nTTM owner-cash reference margins:"
Write-Output ("Before acquisition cash reinvestment: {0:N0} / {1:N0} = {2:N2}%" -f $ownerCashBeforeAcquisitions,$ttmRevenue,(Pct $ownerCashBeforeAcquisitions $ttmRevenue))
Write-Output ("After acquisition cash reinvestment:  {0:N0} / {1:N0} = {2:N2}%" -f $ownerCashAfterAcquisitions,$ttmRevenue,(Pct $ownerCashAfterAcquisitions $ttmRevenue))

# Current operating evidence.
$q3CreativeMarketing = [decimal]4650
$q3CreativeMarketingPrior = [decimal]4120
$q3BusinessConsumer = [decimal]1910
$q3BusinessConsumerPrior = [decimal]1650
$totalArr = [decimal]27500
$aiFirstArrFloor = [decimal]650
$fy2025CreativeMarketingSub = [decimal]16303
$fy2025BusinessConsumerSub = [decimal]6495
$fy2025CustomerGroupSub = $fy2025CreativeMarketingSub + $fy2025BusinessConsumerSub

Write-Output "`nCurrent evidence diagnostics:"
Write-Output ("Q3 Creative & Marketing Professionals growth: {0:N2}%" -f (Pct ($q3CreativeMarketing-$q3CreativeMarketingPrior) $q3CreativeMarketingPrior))
Write-Output ("Q3 Business Professionals & Consumers growth: {0:N2}%" -f (Pct ($q3BusinessConsumer-$q3BusinessConsumerPrior) $q3BusinessConsumerPrior))
Write-Output ("AI-first ARR floor as share of Total ARR: {0:N2}%" -f (Pct $aiFirstArrFloor $totalArr))
Write-Output ("FY2025 customer-group subscription mix: C&MP {0:N2}%; BP&C {1:N2}%" -f (Pct $fy2025CreativeMarketingSub $fy2025CustomerGroupSub),(Pct $fy2025BusinessConsumerSub $fy2025CustomerGroupSub))

# Subjective unconditional outcome probabilities. Do not rescale.
$probabilities = [ordered]@{
    A = [decimal]'0.270'
    B = [decimal]'0.460'
    C = [decimal]'0.150'
    D = [decimal]'0.055'
    E = [decimal]'0.060'
    F = [decimal]'0.005'
}

[decimal]$probabilitySum = 0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
Assert-DecimalEqual 'Probability sum' $probabilitySum ([decimal]1)

Write-Output "`nOutcome probabilities:"
foreach ($id in $probabilities.Keys) {
    Write-Output ("{0}: {1:N3} ({2:N1}%)" -f $id,$probabilities[$id],([decimal]100*$probabilities[$id]))
}
Write-Output ("Sum: {0:N9}" -f $probabilitySum)

# Economic anchors selected at the weigh stage. These are not DCF schedules.
# Owner-cash margins follow: normalized net income attributable to common + D&A
# - capex - working-capital investment - other reinvestment + net borrowing.
# SBC is not added back. Margins shown are after routine acquisition reinvestment.
$paths = @(
    [pscustomobject]@{ ID='A'; RevenueCagrP1P5=[decimal]12; RevenueCagrP6P10=[decimal]8; OwnerCashMarginP5=[decimal]33; OwnerCashMarginP10=[decimal]34 },
    [pscustomobject]@{ ID='B'; RevenueCagrP1P5=[decimal]8; RevenueCagrP6P10=[decimal]5; OwnerCashMarginP5=[decimal]30; OwnerCashMarginP10=[decimal]31 },
    [pscustomobject]@{ ID='C'; RevenueCagrP1P5=[decimal]0; RevenueCagrP6P10=[decimal]3; OwnerCashMarginP5=[decimal]22; OwnerCashMarginP10=[decimal]24 },
    [pscustomobject]@{ ID='D'; RevenueCagrP1P5=[decimal]3; RevenueCagrP6P10=[decimal]3; OwnerCashMarginP5=[decimal]23; OwnerCashMarginP10=[decimal]25 },
    [pscustomobject]@{ ID='E'; RevenueCagrP1P5=[decimal]-4; RevenueCagrP6P10=[decimal]0; OwnerCashMarginP5=[decimal]12; OwnerCashMarginP10=[decimal]15 }
)

Write-Output "`nOperating-path anchors (percent):"
$paths | Format-Table -AutoSize | Out-String | Write-Output
Write-Output 'Outcome F is a default/restructuring path; a continuing operating CAGR or margin is not imposed.'
