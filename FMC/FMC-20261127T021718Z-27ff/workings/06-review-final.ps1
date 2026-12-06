# FMC Corporation review-stage independent recomputation and final-table audit
# Valuation date: 2026-11-26
# Units: USD millions except per-share figures and rates
# All arithmetic is [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---- Final printed table under review ----
$PrintedOutcomes = @(
    [pscustomobject]@{Id='O1'; Name='Channel reset'; Probability=[decimal]0.40; FairValue=[decimal]21.22},
    [pscustomobject]@{Id='O2'; Name='Portfolio renewal'; Probability=[decimal]0.20; FairValue=[decimal]36.00},
    [pscustomobject]@{Id='O3'; Name='Generic decline'; Probability=[decimal]0.30; FairValue=[decimal]0.00},
    [pscustomobject]@{Id='O4'; Name='Capital restructuring'; Probability=[decimal]0.10; FairValue=[decimal]0.00}
)
[decimal]$PrintedWeightedValue = 15.69

# R1 change log under review.
$R1ChangeLog = @(
    [pscustomobject]@{Id='O1'; Before=[decimal]23.45; After=[decimal]21.22},
    [pscustomobject]@{Id='O2'; Before=[decimal]37.93; After=[decimal]36.00},
    [pscustomobject]@{Id='O3'; Before=[decimal]0.17; After=[decimal]0.00}
)

# Final JSON representation under review.
$FinalJson = @'
[
  {"name": "Channel reset", "probability": 0.40, "fair_value": 21.22},
  {"name": "Portfolio renewal", "probability": 0.20, "fair_value": 36.00},
  {"name": "Generic decline", "probability": 0.30, "fair_value": 0.00},
  {"name": "Capital restructuring", "probability": 0.10, "fair_value": 0.00}
]
'@

# Load the stated drivers and constants, but do not use its Get-Value function.
$RefuteOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

function Round-Cents([decimal]$x) {
    [decimal]::Round($x, 2, [MidpointRounding]::AwayFromZero)
}

function Abs-Decimal([decimal]$x) {
    if ($x -lt 0) { return -$x }
    return $x
}

# Independent implementation from the stated drivers.
function Get-ReviewValue {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$Rate,
        [switch]$IncludeLegacy,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$mature = $Outcome.MatureP1
    [decimal]$newProducts = $Outcome.NewP1
    [decimal]$other = $Outcome.OtherP1
    [decimal]$debt = $OpeningDebt
    [decimal]$priorNWC = $OpeningNWC
    [decimal]$df = 1.0
    [decimal]$oneYearDF = 1.0 / (1.0 + $Rate)
    [decimal]$pvExplicit = 0.0
    $periods = @()

    for ($index=0; $index -lt 10; $index++) {
        if ($index -gt 0) {
            $mature *= 1.0 + $Outcome.MatureGrowth[$index]
            $newProducts *= 1.0 + $Outcome.NewGrowth[$index]
            $other *= 1.0 + $Outcome.OtherGrowth[$index]
        }

        [int]$ratioIndex = $index
        if ($HoldPreFadeRatios -and $index -ge 5) { $ratioIndex = 4 }

        [decimal]$revenue = $mature + $newProducts + $other
        [decimal]$da = $revenue * $Outcome.DA[$ratioIndex]
        [decimal]$ebit = $revenue * ($Outcome.Gross[$ratioIndex]-$Outcome.RD[$ratioIndex]-$Outcome.SGA[$ratioIndex]-$Outcome.DA[$ratioIndex])
        [decimal]$interest = $debt * $Outcome.Interest[$index]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = 0.0
        if ($pretax -gt 0) { $tax = $pretax*$Outcome.Tax[$index] }
        [decimal]$netIncome = $pretax-$tax
        [decimal]$capex = $revenue*$Outcome.Capex[$ratioIndex]
        [decimal]$nwc = $revenue*$Outcome.NWC[$ratioIndex]
        [decimal]$wcInvestment = $nwc-$priorNWC
        [decimal]$otherInvestment = $Outcome.OtherReinvestment[$index]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherInvestment

        [decimal]$borrowing = $Outcome.ScheduledBorrowing[$index]
        if ($index -ge 5 -and $netInvestment -gt 0) {
            $borrowing = $Outcome.LenderShare*$netInvestment
        }
        if ($NoNewBorrowing -and $borrowing -gt 0) { $borrowing = 0.0 }

        [decimal]$ownerCash = $netIncome+$da-$capex-$wcInvestment-$otherInvestment+$borrowing
        $debt += $borrowing
        $df *= $oneYearDF
        $pvExplicit += $ownerCash*$df
        $periods += [pscustomobject]@{
            Period=$index+1; Revenue=$revenue; EBIT=$ebit; NetIncome=$netIncome
            DA=$da; Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            Borrowing=$borrowing; OwnerCash=$ownerCash; ClosingDebt=$debt; DiscountFactor=$df
        }
        $priorNWC = $nwc
    }

    $p10 = $periods[9]
    [decimal]$returnOnNewCapital = $Rate+$Outcome.OriginalReturnSpread
    [decimal]$p11Revenue = $p10.Revenue*(1.0+$TerminalGrowth)
    [decimal]$p11EBITMargin = $p10.EBIT/$p10.Revenue
    [decimal]$p11EBIT = $p11Revenue*$p11EBITMargin
    [decimal]$p11Interest = $p10.ClosingDebt*$Outcome.Interest[9]
    [decimal]$p11Pretax = $p11EBIT-$p11Interest
    [decimal]$p11Tax = 0.0
    if ($p11Pretax -gt 0) { $p11Tax=$p11Pretax*$Outcome.Tax[9] }
    [decimal]$p11NetIncome = $p11Pretax-$p11Tax
    [decimal]$p11NOPAT = $p11EBIT*(1.0-$Outcome.Tax[9])
    [decimal]$growthInvestment = ($TerminalGrowth/$returnOnNewCapital)*$p11NOPAT
    [decimal]$legacyInvestment = 0.0
    if ($IncludeLegacy) {
        $legacyInvestment = $Outcome.OtherReinvestment[9]*(1.0+$TerminalGrowth)
    }
    [decimal]$totalInvestment = $growthInvestment+$legacyInvestment
    [decimal]$p11Borrowing = $Outcome.LenderShare*$totalInvestment
    if ($NoNewBorrowing) { $p11Borrowing=0.0 }
    [decimal]$p11OwnerCash = $p11NetIncome-$totalInvestment+$p11Borrowing
    [decimal]$terminalValue = $p11OwnerCash/($Rate-$TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue*$df
    [decimal]$unfloored = ($pvExplicit+$pvTerminal+$ExcessAssets)/$Shares
    [decimal]$fairValue = $unfloored
    if ($fairValue -lt 0) { $fairValue=0.0 }

    [pscustomobject]@{
        Id=$Outcome.Id; Periods=$periods; PVExplicit=$pvExplicit; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; GrowthInvestment=$growthInvestment; LegacyInvestment=$legacyInvestment
        TotalInvestment=$totalInvestment; P11Borrowing=$p11Borrowing; P11OwnerCash=$p11OwnerCash
        UnflooredPerShare=$unfloored; PerShare=$fairValue
    }
}

# Required known check.
[decimal]$knownFactor = 1.0/1.10
if ((Abs-Decimal ($knownFactor-[decimal]0.909090909090909)) -gt 0.000000000000001) {
    throw 'Known decimal discount-factor check failed.'
}

$ReviewOriginal = @{}
$ReviewCorrected = @{}
$ReviewSensitivities = @{}
foreach ($outcome in $Outcomes) {
    $ReviewOriginal[$outcome.Id] = Get-ReviewValue -Outcome $outcome -Rate $BaseRate
    $ReviewCorrected[$outcome.Id] = Get-ReviewValue -Outcome $outcome -Rate $BaseRate -IncludeLegacy
    $ReviewSensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100=Get-ReviewValue -Outcome $outcome -Rate ($BaseRate-0.01) -IncludeLegacy
        Plus100=Get-ReviewValue -Outcome $outcome -Rate ($BaseRate+0.01) -IncludeLegacy
        NoBorrow=Get-ReviewValue -Outcome $outcome -Rate $BaseRate -IncludeLegacy -NoNewBorrowing
        HoldRatios=Get-ReviewValue -Outcome $outcome -Rate $BaseRate -IncludeLegacy -HoldPreFadeRatios
    }
}

# O4 recovery recomputation.
[decimal]$reviewO4Recovery = $SecuredDebtAtPar+($OpeningDebt-$SecuredDebtAtPar)*$OtherDebtRecovery
[decimal]$reviewO4Unfloored = ($reviewO4Recovery-$OpeningDebt)/$Shares
[decimal]$reviewO4Value = 0.0
if ($reviewO4Unfloored -gt 0) { $reviewO4Value=$reviewO4Unfloored }

# Final table checks.
if ($PrintedOutcomes.Count -ne 4) { throw 'Final outcome count failed.' }
if (($PrintedOutcomes.Id | Select-Object -Unique).Count -ne 4) { throw 'Outcome IDs are not unique.' }
[decimal]$probabilitySum = ($PrintedOutcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
if ((Abs-Decimal ($probabilitySum-1.0)) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }
foreach ($row in $PrintedOutcomes) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Missing outcome field.' }
    [decimal]$stepCheck = $row.Probability*20.0
    if ($stepCheck -ne [decimal]::Truncate($stepCheck)) { throw "Probability step failed for $($row.Id)." }
}

[decimal]$weightedFromPrinted = 0.0
foreach ($row in $PrintedOutcomes) { $weightedFromPrinted += $row.Probability*$row.FairValue }
if ((Round-Cents $weightedFromPrinted) -ne $PrintedWeightedValue) { throw 'Printed weighted value failed.' }

# Recomputed outcome values and R1 change log checks.
foreach ($row in $PrintedOutcomes) {
    [decimal]$recomputed = $reviewO4Value
    if ($row.Id -ne 'O4') { $recomputed=$ReviewCorrected[$row.Id].PerShare }
    if ((Round-Cents $recomputed) -ne $row.FairValue) { throw "Recomputed value mismatch for $($row.Id)." }
}
foreach ($change in $R1ChangeLog) {
    if ((Round-Cents $ReviewOriginal[$change.Id].PerShare) -ne $change.Before) { throw "R1 before-value mismatch for $($change.Id)." }
    if ((Round-Cents $ReviewCorrected[$change.Id].PerShare) -ne $change.After) { throw "R1 after-value mismatch for $($change.Id)." }
}

[decimal]$originalWeighted = 0.0
[decimal]$correctedWeighted = 0.0
foreach ($outcome in $Outcomes) {
    $originalWeighted += $outcome.Probability*$ReviewOriginal[$outcome.Id].PerShare
    $correctedWeighted += $outcome.Probability*$ReviewCorrected[$outcome.Id].PerShare
}
[decimal]$r1Effect = $correctedWeighted-$originalWeighted
if ((Round-Cents $r1Effect) -ne -1.33) { throw 'R1 weighted effect failed.' }

# JSON shape and exact table match.
$parsedRaw = $FinalJson | ConvertFrom-Json
$parsed = @($parsedRaw)
if ($parsed.Count -ne $PrintedOutcomes.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3 -or $propertyNames[0] -ne 'name' -or $propertyNames[1] -ne 'probability' -or $propertyNames[2] -ne 'fair_value') {
        throw "JSON shape failed at item $i."
    }
    if ($parsed[$i].name -ne $PrintedOutcomes[$i].Name -or [decimal]$parsed[$i].probability -ne $PrintedOutcomes[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $PrintedOutcomes[$i].FairValue) {
        throw "JSON/table mismatch at item $i."
    }
}

Write-Output ('CHECK known factor=' + $knownFactor + '; probability sum=' + $probabilitySum + '; printed weighted raw=' + $weightedFromPrinted + '; rounded=' + (Round-Cents $weightedFromPrinted))
foreach ($outcome in $Outcomes) {
    $before=$ReviewOriginal[$outcome.Id]
    $after=$ReviewCorrected[$outcome.Id]
    $sens=$ReviewSensitivities[$outcome.Id]
    Write-Output ("$($outcome.Id) before=$(Round-Cents $before.PerShare) after=$(Round-Cents $after.PerShare) unfloored=$(Round-Cents $after.UnflooredPerShare) PVexplicit=$(Round-Cents $after.PVExplicit) PVterminal=$(Round-Cents $after.PVTerminal) TV=$(Round-Cents $after.TerminalValue) legacy=$(Round-Cents $after.LegacyInvestment)")
    Write-Output ("$($outcome.Id) sensitivities minus100=$(Round-Cents $sens.Minus100.PerShare) plus100=$(Round-Cents $sens.Plus100.PerShare) noBorrow=$(Round-Cents $sens.NoBorrow.PerShare) holdRatios=$(Round-Cents $sens.HoldRatios.PerShare)")
}
Write-Output ('O4 unfloored=' + (Round-Cents $reviewO4Unfloored) + '; floored=' + (Round-Cents $reviewO4Value))
Write-Output ('R1 weighted effect=' + (Round-Cents $r1Effect) + '; original weighted=' + (Round-Cents $originalWeighted) + '; corrected weighted=' + (Round-Cents $correctedWeighted))
Write-Output ('JSON parsed and matched exactly: ' + $parsed.Count + ' outcomes, three fields each.')
