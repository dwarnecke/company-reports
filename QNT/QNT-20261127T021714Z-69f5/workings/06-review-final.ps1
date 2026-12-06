# Review-stage independent recomputation and integrity checks for Quantinuum (QNT).
# Units: USD millions except rates, shares and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Review inputs: the final compare-stage outcome table and expected audit trail.
[decimal]$reviewKnownNumerator = 3.00
[decimal]$reviewKnownDenominator = 4.00
[decimal]$reviewExpectedO1 = 4.636876
[decimal]$reviewExpectedO2 = 0.000000
[decimal]$reviewExpectedO3 = 0.000000
[decimal]$reviewExpectedO4 = 1.921019
[decimal]$reviewExpectedO5 = 0.000000
[decimal]$reviewTolerance = 0.000001
$reviewRefuteReport = Join-Path $PSScriptRoot '04-refute-attempt-1\attempt-candidate.md'
$reviewCompareReport = Join-Path $PSScriptRoot '05-compare-attempt-1\attempt-candidate.md'

# Known decimal check, then load only the prior stages' stated inputs and drivers.
[decimal]$reviewKnown = $reviewKnownNumerator / $reviewKnownDenominator
if ($reviewKnown -ne [decimal]0.75) { throw 'Known decimal arithmetic check failed.' }
$null = . "$PSScriptRoot\05-compare-outside.ps1"

function Get-ReviewDf {
    param([decimal]$Rate, [int]$Period)
    [decimal]$compound = 1
    for ($i = 1; $i -le $Period; $i++) { $compound *= (1 + $Rate) }
    return 1 / $compound
}

function Get-ReviewMinimum {
    param([decimal]$A, [decimal]$B)
    if ($A -lt $B) { return $A }
    return $B
}

function Get-ReviewAbsolute {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

# Independent implementation: this does not call either prior stage's valuation function.
function Get-ReviewValue {
    param(
        $Case,
        [decimal]$Rate,
        [decimal]$ReturnOnNewCapital,
        [bool]$Borrowing,
        [bool]$Freeze
    )
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$taxPool = $openingTaxBenefit
    [decimal]$pvExplicit = 0
    $rows = @()
    [int]$freezeIndex = [int]$Case.PreFade - 1
    [decimal]$freezeRevenue = $Case.Service[$freezeIndex] + $Case.Hardware[$freezeIndex]
    [decimal]$freezeGrossProfit = $Case.Service[$freezeIndex] * $Case.Sgm[$freezeIndex] + $Case.Hardware[$freezeIndex] * $Case.Hgm[$freezeIndex]
    [decimal]$freezeEbit = $freezeGrossProfit - $Case.Rnd[$freezeIndex] - $Case.Sales[$freezeIndex] - $Case.Gna[$freezeIndex] - $Case.Sbc[$freezeIndex] - $Case.Da[$freezeIndex]
    [decimal]$freezeMargin = $freezeEbit / $freezeRevenue
    [decimal]$freezeDaRatio = $Case.Da[$freezeIndex] / $freezeRevenue
    [decimal]$freezeCapexRatio = $Case.Capex[$freezeIndex] / $freezeRevenue
    [decimal]$freezeNwcRatio = $Case.Nwc[$freezeIndex]

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = $Case.Service[$i] + $Case.Hardware[$i]
        [decimal]$grossProfit = $Case.Service[$i] * $Case.Sgm[$i] + $Case.Hardware[$i] * $Case.Hgm[$i]
        [decimal]$da = $Case.Da[$i]
        [decimal]$capex = $Case.Capex[$i]
        [decimal]$nwcRatio = $Case.Nwc[$i]
        [decimal]$ebit = $grossProfit - $Case.Rnd[$i] - $Case.Sales[$i] - $Case.Gna[$i] - $Case.Sbc[$i] - $da
        if ($Freeze -and $i -gt $freezeIndex) {
            $ebit = $revenue * $freezeMargin
            $da = $revenue * $freezeDaRatio
            $capex = $revenue * $freezeCapexRatio
            $nwcRatio = $freezeNwcRatio
        }

        [decimal]$interest = $debt * $debtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$grossTax = $pretax * $terminalTaxRate
            [decimal]$usableBenefit = Get-ReviewMinimum $taxPool $grossTax
            if ($usableBenefit -gt 0) {
                [decimal]$lossOffset = $pretax
                if ($pretax -gt $ukLossAllowance) {
                    $lossOffset = $ukLossAllowance + ($pretax - $ukLossAllowance) * [decimal]0.50
                }
                [decimal]$maxShelter = $lossOffset * $terminalTaxRate
                $usableBenefit = Get-ReviewMinimum $usableBenefit $maxShelter
            }
            $tax = $grossTax - $usableBenefit
            $taxPool -= $usableBenefit
        } else {
            $taxPool += (-$pretax) * $terminalTaxRate
        }

        [decimal]$netIncome = $pretax - $tax
        [decimal]$targetNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $targetNwc - $nwc
        $nwc = $targetNwc
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $Case.Other[$i]
        [decimal]$netBorrowing = 0
        if ($Borrowing) { $netBorrowing = $L * $netInvestment }
        if ($debt + $netBorrowing -lt 0) { $netBorrowing = -$debt }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $Case.Other[$i] + $netBorrowing
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * (Get-ReviewDf $Rate ($i + 1))
        $pvExplicit += $pvOwnerCashFlow
        $rows += [pscustomobject]@{
            Period = $i + 1
            Revenue = $revenue
            Ebit = $ebit
            NetIncome = $netIncome
            OwnerCashFlow = $ownerCashFlow
            PresentValue = $pvOwnerCashFlow
        }
    }

    $last = $rows[-1]
    [decimal]$terminalMargin = $last.Ebit / $last.Revenue
    [decimal]$period11Revenue = $last.Revenue * (1 + $Case.G)
    [decimal]$period11Ebit = $period11Revenue * $terminalMargin
    [decimal]$period11Nopat = $period11Ebit * (1 - $terminalTaxRate)
    [decimal]$period11NetIncome = ($period11Ebit - $debt * $debtRate) * (1 - $terminalTaxRate)
    [decimal]$period11NetInvestment = ($Case.G / $ReturnOnNewCapital) * $period11Nopat
    [decimal]$period11NetBorrowing = 0
    if ($Borrowing) { $period11NetBorrowing = $L * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $Case.G)
    [decimal]$pvTerminalValue = $terminalValue * (Get-ReviewDf $Rate 10)
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminalValue + $excessCash
    [decimal]$flooredEquity = $unflooredEquity
    if ($flooredEquity -lt 0) { $flooredEquity = 0 }
    return [pscustomobject]@{
        Id = $Case.Id
        Rows = $rows
        PvExplicit = $pvExplicit
        TerminalValue = $terminalValue
        PvTerminalValue = $pvTerminalValue
        Period11Nopat = $period11Nopat
        Period11NetInvestment = $period11NetInvestment
        Period11OwnerCashFlow = $period11OwnerCashFlow
        UnflooredEquity = $unflooredEquity
        UnflooredPerShare = $unflooredEquity / $correctedShares
        PerShare = $flooredEquity / $correctedShares
    }
}

$reviewValues = @()
$reviewSensitivities = @()
foreach ($case in $cases) {
    $reviewValues += Get-ReviewValue $case $r $r $true $false
    if ($case.Id -in @('O2', 'O3')) {
        $reviewSensitivities += [pscustomobject]@{
            Id = $case.Id
            Minus = (Get-ReviewValue $case ($r - [decimal]0.01) ($r - [decimal]0.01) $true $false).PerShare
            Plus = (Get-ReviewValue $case ($r + [decimal]0.01) ($r + [decimal]0.01) $true $false).PerShare
            NoBorrowing = (Get-ReviewValue $case $r $r $false $false).PerShare
            Frozen = (Get-ReviewValue $case $r $r $true $true).PerShare
        }
    }
}

[decimal]$reviewO5Undiscounted = $o5RecoveryAssets - $o5ClaimsAndWindDown
[decimal]$reviewO5Pv = $reviewO5Undiscounted * (Get-ReviewDf $r 4)
[decimal]$reviewO5UnflooredPerShare = $reviewO5Pv / $correctedShares
[decimal]$reviewO5PerShare = 0

$reviewNames = @{
    O1 = 'Platform Standard'
    O2 = 'Compute Leader'
    O3 = 'Research Franchise'
    O4 = 'Modality Eclipse'
    O5 = 'Capital Failure'
}
$reviewProbabilities = @{ O1 = [decimal]0.20; O2 = [decimal]0.25; O3 = [decimal]0.30; O4 = [decimal]0.20; O5 = [decimal]0.05 }
$reviewExpected = @{ O1 = $reviewExpectedO1; O2 = $reviewExpectedO2; O3 = $reviewExpectedO3; O4 = $reviewExpectedO4; O5 = $reviewExpectedO5 }
$reviewAll = @()
foreach ($id in @('O1', 'O2', 'O3', 'O4')) {
    $v = $reviewValues | Where-Object Id -eq $id
    $reviewAll += [pscustomobject]@{ Id = $id; Name = $reviewNames[$id]; Probability = $reviewProbabilities[$id]; PerShare = $v.PerShare }
}
$reviewAll += [pscustomobject]@{ Id = 'O5'; Name = $reviewNames['O5']; Probability = $reviewProbabilities['O5']; PerShare = $reviewO5PerShare }

# Numerical and table-integrity checks.
[decimal]$reviewProbabilitySum = 0
[decimal]$reviewWeightedRaw = 0
foreach ($outcome in $reviewAll) {
    if ([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'Outcome ID or name is missing.' }
    $reviewProbabilitySum += $outcome.Probability
    $reviewWeightedRaw += $outcome.Probability * $outcome.PerShare
    [decimal]$stepUnits = $outcome.Probability / [decimal]0.05
    if ($stepUnits -ne [decimal]::Truncate($stepUnits)) { throw "Probability step failed for $($outcome.Id)." }
    if ((Get-ReviewAbsolute ($outcome.PerShare - $reviewExpected[$outcome.Id])) -gt $reviewTolerance) {
        throw "Prior-stage value did not reproduce for $($outcome.Id)."
    }
}
if ((Get-ReviewAbsolute ($reviewProbabilitySum - [decimal]1.0)) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }

if (-not (Test-Path $reviewRefuteReport) -or -not (Test-Path $reviewCompareReport)) { throw 'A prior-stage report is missing.' }
$reviewRefuteText = Get-Content $reviewRefuteReport -Raw
$reviewCompareText = Get-Content $reviewCompareReport -Raw
foreach ($id in @('O1', 'O4')) {
    if ($reviewRefuteText -notmatch "\| R[0-9]+ \| $id \|") { throw "Refute change-log coverage missing for $id." }
}
foreach ($id in @('O2', 'O3')) {
    if ($reviewCompareText -notmatch "\| C1 \| $id \|") { throw "Compare change-log coverage missing for $id." }
}

[decimal]$reviewWeightedPrinted = 0
$reviewRounded = @()
foreach ($outcome in $reviewAll) {
    [decimal]$roundedValue = [decimal]::Round($outcome.PerShare, 2, [MidpointRounding]::AwayFromZero)
    $reviewWeightedPrinted += $outcome.Probability * $roundedValue
    $reviewRounded += [pscustomobject]@{
        Id = $outcome.Id
        Name = $outcome.Name
        Probability = $outcome.Probability
        FairValue = $roundedValue
    }
}
[decimal]$reviewWeightedPrintedRounded = [decimal]::Round($reviewWeightedPrinted, 2, [MidpointRounding]::AwayFromZero)

$reviewJsonObjects = @()
foreach ($outcome in $reviewRounded) {
    $reviewJsonObjects += [ordered]@{
        name = $outcome.Name
        probability = $outcome.Probability
        fair_value = $outcome.FairValue
    }
}
$reviewJson = ConvertTo-Json -InputObject $reviewJsonObjects -Compress
$reviewParsed = ConvertFrom-Json $reviewJson
if ($reviewParsed.Count -ne $reviewRounded.Count) { throw 'JSON outcome count mismatch.' }
for ($i = 0; $i -lt $reviewParsed.Count; $i++) {
    $propertyNames = @($reviewParsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw 'JSON properties do not have the required exact form.' }
    if ($reviewParsed[$i].name -ne $reviewRounded[$i].Name -or
        [decimal]$reviewParsed[$i].probability -ne $reviewRounded[$i].Probability -or
        [decimal]$reviewParsed[$i].fair_value -ne $reviewRounded[$i].FairValue) {
        throw "JSON/table mismatch at index $i."
    }
}

Write-Output ('Known decimal check: {0:N2}' -f $reviewKnown)
Write-Output ('Probability sum: {0:N10}; raw weighted value: ${1:N6}; weighted value from printed cents: ${2:N6}; final rounded: ${3:N2}' -f $reviewProbabilitySum,$reviewWeightedRaw,$reviewWeightedPrinted,$reviewWeightedPrintedRounded)
Write-Output "`nIndependent valuation components"
foreach ($v in $reviewValues) {
    Write-Output ('{0} | PV explicit ${1:N3}m | terminal ${2:N3}m | PV terminal ${3:N3}m | excess ${4:N3}m | unfloored ${5:N3}m | unfloored/share ${6:N6} | floored/share ${7:N6} | expected ${8:N6} | difference {9:+0.000000;-0.000000;0.000000}' -f $v.Id,$v.PvExplicit,$v.TerminalValue,$v.PvTerminalValue,$excessCash,$v.UnflooredEquity,$v.UnflooredPerShare,$v.PerShare,$reviewExpected[$v.Id],($v.PerShare-$reviewExpected[$v.Id]))
}
Write-Output ('O5 | undiscounted ${0:N3}m | P4 PV ${1:N3}m | unfloored/share ${2:N6} | floored/share ${3:N6} | expected ${4:N6}' -f $reviewO5Undiscounted,$reviewO5Pv,$reviewO5UnflooredPerShare,$reviewO5PerShare,$reviewExpectedO5)
Write-Output "`nChanged-outcome sensitivity verification"
foreach ($s in $reviewSensitivities) {
    Write-Output ('{0} | -100bp ${1:N6} | +100bp ${2:N6} | no borrowing ${3:N6} | frozen ${4:N6}' -f $s.Id,$s.Minus,$s.Plus,$s.NoBorrowing,$s.Frozen)
}
Write-Output "`nRounded outcome table"
foreach ($outcome in $reviewRounded) {
    Write-Output ('{0} | {1} | {2:N2} | ${3:N2}' -f $outcome.Id,$outcome.Name,$outcome.Probability,$outcome.FairValue)
}
Write-Output "`nJSON"
Write-Output $reviewJson
