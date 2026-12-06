Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NTLA stage 05 compare: correct the broad-HAE terminal demand-depletion issue.
# Monetary amounts are USD millions except patients and per-share values.
# Empirical inputs:
# - 7,500 currently treated U.S. adults (Intellia, 2026-11-12 presentation).
# - 3,612,012 U.S. births in 2025 (CDC final data).
# - 1.62 diagnosed HAE type I/II cases per 100,000 (2026 systematic review).
# Model inputs are loaded from the stage-03 script so the correction is reproducible.

$null = . .\03-model-dcf.ps1

[decimal]$TreatedPool = 7500
[decimal]$BroadTreatmentsThroughT10 = 4695
[decimal]$RemainingPrevalentPool = $TreatedPool-$BroadTreatmentsThroughT10
[decimal]$FullTailVolume = 380
[decimal]$FullTailYears = 7
[decimal]$FinalPrevalentVolume = $RemainingPrevalentPool-$FullTailVolume*$FullTailYears
[decimal]$USBirths2025 = 3612012
[decimal]$HAEType12Per100k = 1.62
[decimal]$DerivedBirthCohort = $USBirths2025*$HAEType12Per100k/100000
[decimal]$SustainableVolume = 60 # rounded judgment from the 58.5146 derived birth cohort

if ($RemainingPrevalentPool -ne 2805) { throw "Remaining pool check failed: $RemainingPrevalentPool" }
if ($FinalPrevalentVolume -ne 145) { throw "Final tail check failed: $FinalPrevalentVolume" }

function Growth-Factor([decimal]$Growth,[int]$Periods) {
    [decimal]$Factor = 1
    if ($Periods -gt 0) { 1..$Periods | ForEach-Object { $Factor *= (1+$Growth) } }
    return $Factor
}

# Value at t=10 of seven full 380-patient years, one 145-patient year, then a
# sustainable incident/birth-cohort flow beginning in t=19. CashAtT11 is the
# model's terminal owner cash attributable to HAE at the first tail year.
function Finite-Hae-ValueAtT10 {
    param(
        [decimal]$CashAtT11,
        [decimal]$Growth,
        [decimal]$SustainableCashAtT19,
        [decimal]$DiscountRate
    )
    [decimal]$PV = 0
    [decimal]$Discount = 1
    for ($TailYear=1; $TailYear -le 7; $TailYear++) {
        $Discount *= (1+$DiscountRate)
        [decimal]$Cash = $CashAtT11*(Growth-Factor $Growth ($TailYear-1))
        $PV += $Cash/$Discount
    }
    $Discount *= (1+$DiscountRate)
    [decimal]$PartialCash = $CashAtT11*(Growth-Factor $Growth 7)*($FinalPrevalentVolume/$FullTailVolume)
    $PV += $PartialCash/$Discount
    [decimal]$SustainableTVAtT18 = $SustainableCashAtT19/($DiscountRate-$Growth)
    $PV += $SustainableTVAtT18/$Discount
    return $PV
}

$O1 = $Results | Where-Object {$_.Outcome.Id -eq 'O1'}
$O2 = $Results | Where-Object {$_.Outcome.Id -eq 'O2'}
$O3 = $Results | Where-Object {$_.Outcome.Id -eq 'O3'}

[decimal]$DF10 = 1
1..10 | ForEach-Object { $DF10 *= (1+$R) }

# O2 is the standalone broad HAE franchise. The eventual 60-patient domestic
# flow uses O3's t=11 owner cash, grown to t=19 at O2's terminal growth rate.
[decimal]$O2CashAtT11 = $O2.Schedule.Terminal.OwnerCash
[decimal]$O2Growth = $O2.Outcome.TerminalGrowth
[decimal]$O2SustainableCashAtT19 = $O3.Schedule.Terminal.OwnerCash*(Growth-Factor $O2Growth 8)
[decimal]$O2CorrectedTV = Finite-Hae-ValueAtT10 $O2CashAtT11 $O2Growth $O2SustainableCashAtT19 $R
[decimal]$O2CorrectedPVTV = $O2CorrectedTV/$DF10
[decimal]$O2CorrectedEquity = $ExcessAssets+$O2.Value.PVExplicit+$O2CorrectedPVTV
[decimal]$O2CorrectedPS = [math]::Max([decimal]0,$O2CorrectedEquity)/$Shares

# O1 retains the nex-z perpetuity. Allocate t=11 owner cash between HAE and
# nex-z/collaboration by their t=11 revenue shares, cap only the HAE component,
# and leave the nex-z component on the original terminal convention.
[decimal]$O1Growth = $O1.Outcome.TerminalGrowth
[decimal]$O1TerminalRevenue = $O1.Schedule.Terminal.Revenue
[decimal]$O1HaeT11Revenue = $O1.Schedule.Rows[9].HAERev*(1+$O1Growth)
[decimal]$O1HaeShare = $O1HaeT11Revenue/$O1TerminalRevenue
[decimal]$O1HaeCashAtT11 = $O1.Schedule.Terminal.OwnerCash*$O1HaeShare
[decimal]$O1NexCashAtT11 = $O1.Schedule.Terminal.OwnerCash-$O1HaeCashAtT11
[decimal]$O1SustainableCashAtT19 = $O1HaeCashAtT11*($SustainableVolume/$FullTailVolume)*(Growth-Factor $O1Growth 8)
[decimal]$O1HaeCorrectedTV = Finite-Hae-ValueAtT10 $O1HaeCashAtT11 $O1Growth $O1SustainableCashAtT19 $R
[decimal]$O1NexTV = $O1NexCashAtT11/($R-$O1Growth)
[decimal]$O1CorrectedTV = $O1HaeCorrectedTV+$O1NexTV
[decimal]$O1CorrectedPVTV = $O1CorrectedTV/$DF10
[decimal]$O1CorrectedEquity = $ExcessAssets+$O1.Value.PVExplicit+$O1CorrectedPVTV
[decimal]$O1CorrectedPS = [math]::Max([decimal]0,$O1CorrectedEquity)/$Shares

[decimal]$CorrectedWeighted = $O1.Outcome.Probability*$O1CorrectedPS + $O2.Outcome.Probability*$O2CorrectedPS
foreach ($Result in $Results | Where-Object {$_.Outcome.Id -notin @('O1','O2')}) {
    $CorrectedWeighted += $Result.Outcome.Probability*$Result.Value.PerShare
}

# Diagnostic bridge to Stocklytics' 12% discount convention, now starting from
# the corrected finite-pool values. Cash-flow schedules stay fixed, matching the
# stage-03 rate-sensitivity convention.
function Explicit-PV-AtRate([pscustomobject]$Result,[decimal]$DiscountRate) {
    [decimal]$PV=0; [decimal]$Factor=1
    foreach ($Row in $Result.Schedule.Rows) { $Factor *= (1+$DiscountRate); $PV += $Row.OwnerCash/$Factor }
    return $PV
}
[decimal]$OutsideRate = .12
[decimal]$DF10Outside = Growth-Factor $OutsideRate 10
[decimal]$O1HaeTVOutside = Finite-Hae-ValueAtT10 $O1HaeCashAtT11 $O1Growth $O1SustainableCashAtT19 $OutsideRate
[decimal]$O1NexTVOutside = $O1NexCashAtT11/($OutsideRate-$O1Growth)
[decimal]$O1PSOutside = [math]::Max([decimal]0,($ExcessAssets+(Explicit-PV-AtRate $O1 $OutsideRate)+($O1HaeTVOutside+$O1NexTVOutside)/$DF10Outside))/$Shares
[decimal]$O2TVOutside = Finite-Hae-ValueAtT10 $O2CashAtT11 $O2Growth $O2SustainableCashAtT19 $OutsideRate
[decimal]$O2PSOutside = [math]::Max([decimal]0,($ExcessAssets+(Explicit-PV-AtRate $O2 $OutsideRate)+$O2TVOutside/$DF10Outside))/$Shares
$OutsideValues = @{O1=$O1PSOutside; O2=$O2PSOutside}
[decimal]$CorrectedWeightedOutside = $O1.Outcome.Probability*$O1PSOutside+$O2.Outcome.Probability*$O2PSOutside
foreach ($Result in $Results | Where-Object {$_.Outcome.Id -notin @('O1','O2')}) {
    [decimal]$TVOutside=0
    if ($Result.Outcome.HasTerminal) { $TVOutside=$Result.Schedule.Terminal.OwnerCash/($OutsideRate-$Result.Outcome.TerminalGrowth) }
    [decimal]$PSOutside=[math]::Max([decimal]0,($ExcessAssets+(Explicit-PV-AtRate $Result $OutsideRate)+$TVOutside/$DF10Outside))/$Shares
    $OutsideValues[$Result.Outcome.Id]=$PSOutside
    $CorrectedWeightedOutside += $Result.Outcome.Probability*$PSOutside
}

# Gross-margin reporting correction. CFO said >95%; use 95% as a conservative
# cap (5% COGS). EBIT is an independent schedule input, so the reclassification
# raises residual R&D/SG&A by the same amount and has no owner-cash/value effect.
[decimal]$OldBroadHaeCogs = .18
[decimal]$OldNicheHaeCogs = .22
[decimal]$CorrectedHaeCogs = .05
[decimal]$O2P1CogsOld = $O2.Schedule.Rows[0].HAERev*$OldBroadHaeCogs
[decimal]$O2P1CogsNew = $O2.Schedule.Rows[0].HAERev*$CorrectedHaeCogs
[decimal]$O3P1CogsOld = $O3.Schedule.Rows[0].HAERev*$OldNicheHaeCogs
[decimal]$O3P1CogsNew = $O3.Schedule.Rows[0].HAERev*$CorrectedHaeCogs

Write-Output ("CONTROL|pool={0:F0}|treated_T1_T10={1:F0}|remaining={2:F0}|tail={3:F0}x{4:F0}+{5:F0}|birth_cohort={6:F6}|sustainable={7:F0}|df10={8:F12}" -f $TreatedPool,$BroadTreatmentsThroughT10,$RemainingPrevalentPool,$FullTailVolume,$FullTailYears,$FinalPrevalentVolume,$DerivedBirthCohort,$SustainableVolume,$DF10)
Write-Output ("O1|old_tv={0:F6}|corrected_tv={1:F6}|old_pv_tv={2:F6}|corrected_pv_tv={3:F6}|old_ps={4:F6}|corrected_ps={5:F6}|effect={6:F6}|hae_cash_share={7:P6}" -f $O1.Value.TV,$O1CorrectedTV,$O1.Value.PVTV,$O1CorrectedPVTV,$O1.Value.PerShare,$O1CorrectedPS,($O1CorrectedPS-$O1.Value.PerShare),$O1HaeShare)
Write-Output ("O2|old_tv={0:F6}|corrected_tv={1:F6}|old_pv_tv={2:F6}|corrected_pv_tv={3:F6}|old_ps={4:F6}|corrected_ps={5:F6}|effect={6:F6}" -f $O2.Value.TV,$O2CorrectedTV,$O2.Value.PVTV,$O2CorrectedPVTV,$O2.Value.PerShare,$O2CorrectedPS,($O2CorrectedPS-$O2.Value.PerShare))
Write-Output ("WEIGHTED|old={0:F6}|corrected={1:F6}|effect={2:F6}" -f $weighted,$CorrectedWeighted,($CorrectedWeighted-$weighted))
foreach ($Result in $Results) {
    [decimal]$CorrectedBasePS=$Result.Value.PerShare
    if($Result.Outcome.Id -eq 'O1'){$CorrectedBasePS=$O1CorrectedPS}
    if($Result.Outcome.Id -eq 'O2'){$CorrectedBasePS=$O2CorrectedPS}
    Write-Output ("RATE12|{0}|corrected_base={1:F6}|rate12={2:F6}|effect={3:F6}" -f $Result.Outcome.Id,$CorrectedBasePS,$OutsideValues[$Result.Outcome.Id],($OutsideValues[$Result.Outcome.Id]-$CorrectedBasePS))
}
Write-Output ("RATE12_WEIGHTED|corrected_base={0:F6}|rate12={1:F6}|effect={2:F6}" -f $CorrectedWeighted,$CorrectedWeightedOutside,($CorrectedWeightedOutside-$CorrectedWeighted))

# Sustainable-flow sensitivity around the 60-patient judgment; the finite
# 2,805-patient prevalent tail is unchanged.
foreach ($SustainableTestInput in @([decimal]0,[decimal]100)) {
    [decimal]$SustainableTest=$SustainableTestInput
    [decimal]$O1SustainableTest=$O1HaeCashAtT11*($SustainableTest/$FullTailVolume)*(Growth-Factor $O1Growth 8)
    [decimal]$O1TVTest=(Finite-Hae-ValueAtT10 $O1HaeCashAtT11 $O1Growth $O1SustainableTest $R)+$O1NexTV
    [decimal]$O1PSTest=[math]::Max([decimal]0,($ExcessAssets+$O1.Value.PVExplicit+$O1TVTest/$DF10))/$Shares
    [decimal]$O2SustainableTest=$O3.Schedule.Terminal.OwnerCash*($SustainableTest/$SustainableVolume)*(Growth-Factor $O2Growth 8)
    [decimal]$O2TVTest=Finite-Hae-ValueAtT10 $O2CashAtT11 $O2Growth $O2SustainableTest $R
    [decimal]$O2PSTest=[math]::Max([decimal]0,($ExcessAssets+$O2.Value.PVExplicit+$O2TVTest/$DF10))/$Shares
    [decimal]$WeightedTest=$CorrectedWeighted+$O1.Outcome.Probability*($O1PSTest-$O1CorrectedPS)+$O2.Outcome.Probability*($O2PSTest-$O2CorrectedPS)
    Write-Output ("SUSTAINABLE_SENSITIVITY|patients={0:F0}|O1={1:F6}|O2={2:F6}|weighted={3:F6}" -f $SustainableTest,$O1PSTest,$O2PSTest,$WeightedTest)
}
Write-Output ("COGS_REPORTING|O1_O2_old={0:P2}|O3_old={1:P2}|corrected_cap={2:P2}|O2_P1_old={3:F6}|O2_P1_new={4:F6}|O3_P1_old={5:F6}|O3_P1_new={6:F6}|value_effect=0.000000" -f $OldBroadHaeCogs,$OldNicheHaeCogs,$CorrectedHaeCogs,$O2P1CogsOld,$O2P1CogsNew,$O3P1CogsOld,$O3P1CogsNew)
