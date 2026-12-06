# Review-stage independent recomputation and final-artifact checks for MSCI.
# Units: USD millions, except per-share values, shares and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Inputs --------------------------------------
[decimal]$ReviewTreasury10Y = 0.0491d
[decimal]$ReviewERP = 0.0441d
[decimal]$ReviewRate = $ReviewTreasury10Y + $ReviewERP
[decimal]$ReviewTerminalGrowth = 0.0380d
[decimal]$ReviewShares = 71.7d
[decimal]$Tolerance = 0.000000001d

# Raw filed operating-working-capital cash effects used to independently check
# Refute finding R1. Positive values are cash sources.
$ReviewWorkingCapital = [ordered]@{
    FY2025=@(-164.236d,-20.849d,-7.591d,0.559d,28.609d,20.612d,61.599d,96.426d)
    YTD2026=@(126.8d,-21.6d,-12.1d,-9.5d,-15.2d,-23.5d,-14.0d,-200.4d)
    YTD2025=@(79.3d,-47.1d,-1.0d,1.1d,31.9d,-28.5d,27.3d,-162.3d)
}

$FinalRows = @(
    [pscustomobject]@{Id='O1';Name='Durable core';Probability=0.55d;PrintedValue=421.33d;Before=420.57d}
    [pscustomobject]@{Id='O2';Name='Data platform';Probability=0.20d;PrintedValue=477.62d;Before=476.74d}
    [pscustomobject]@{Id='O3';Name='Moat erosion';Probability=0.20d;PrintedValue=200.47d;Before=200.16d}
    [pscustomobject]@{Id='O4';Name='Trust fracture';Probability=0.04d;PrintedValue=99.97d;Before=99.79d}
    [pscustomobject]@{Id='O5';Name='Financial restructuring';Probability=0.01d;PrintedValue=0.00d;Before=0.00d}
)

$ExpectedFullPrecision = [ordered]@{
    O1=421.3261669777655928124731595d
    O2=477.61978784477682810774810777d
    O3=200.47296884227076387123412589d
    O4=99.96651897694405862953275516d
}

# Load only the recorded drivers and case definitions. The valuation below is
# independently implemented and does not call Invoke-AuditDCF.
. (Join-Path $PSScriptRoot '04-refute-audit.ps1')

function Invoke-ReviewDCF {
    param(
        [pscustomobject]$Case,
        [decimal]$Rate,
        [switch]$NoNewBorrowing,
        [switch]$HoldRequiredRatios
    )

    $segmentNames = @('Index','Analytics','Sustainability','Private')
    $segmentRevenue = [ordered]@{}
    foreach ($i in 0..3) {
        $segment = $segmentNames[$i]
        $segmentRevenue[$segment] = ([decimal]$RunRate[$segment] * 37d / 365d) +
            ([decimal]$RunRate[$segment] * [decimal]$Case.P1[$i] * 328d / 365d)
    }

    [decimal]$openingNwcForCashFlow = $OpeningNWC
    [decimal]$debt = $OpeningDebt
    [decimal]$discountFactor = 1d
    [decimal]$pvExplicit = 0d
    [decimal]$period3OperatingMargin = 0d
    $schedule = @()

    foreach ($period in 1..10) {
        if ($period -gt 1) {
            foreach ($segment in $segmentNames) {
                $segmentRevenue[$segment] *= 1d + [decimal]$Case.Growth[$segment][$period - 2]
            }
        }

        [decimal]$revenue = 0d
        [decimal]$segmentEbitda = 0d
        foreach ($segment in $segmentNames) {
            $revenue += [decimal]$segmentRevenue[$segment]
            $segmentEbitda += [decimal]$segmentRevenue[$segment] * [decimal]$Case.Margin[$segment][$period - 1]
        }

        $ratioIndex = $period - 1
        if ($HoldRequiredRatios -and $period -gt 3) { $ratioIndex = 2 }
        [decimal]$da = $revenue * [decimal]$Case.DA[$ratioIndex]
        [decimal]$capex = $revenue * [decimal]$Case.Capex[$ratioIndex]
        [decimal]$otherReinvestment = $revenue * [decimal]$Case.Other[$period - 1]
        [decimal]$exceptionalCost = $revenue * [decimal]$Case.Extra[$period - 1]
        [decimal]$operatingIncome = $segmentEbitda - $da - $exceptionalCost
        if ($HoldRequiredRatios -and $period -gt 3) {
            $operatingIncome = $revenue * $period3OperatingMargin
        }
        [decimal]$operatingMargin = $operatingIncome / $revenue
        if ($period -eq 3) { $period3OperatingMargin = $operatingMargin }

        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * [decimal]$Case.Interest[$period - 1]
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = 0d
        if ($pretaxIncome -gt 0d) { $tax = $pretaxIncome * [decimal]$Case.Tax }
        [decimal]$netIncome = $pretaxIncome - $tax

        [decimal]$nwc = $revenue * [decimal]$Case.NWC[$ratioIndex]
        [decimal]$workingCapitalInvestment = $nwc - $openingNwcForCashFlow
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$cashFlowBeforeFinancing = $netIncome + $da - $capex -
            $workingCapitalInvestment - $otherReinvestment

        [decimal]$netBorrowing = 0d
        if ($Case.DebtPolicy -eq 'LxInvestment') {
            $netBorrowing = $DebtShare * $netInvestment
        } elseif ($Case.DebtPolicy -eq 'Paydown' -and $cashFlowBeforeFinancing -gt 0d) {
            $netBorrowing = -1d * [decimal]$Case.PaydownShare * $cashFlowBeforeFinancing
            if (($openingDebt + $netBorrowing) -lt 0d) { $netBorrowing = -1d * $openingDebt }
        }
        if ($NoNewBorrowing -and $netBorrowing -gt 0d) { $netBorrowing = 0d }

        [decimal]$ownerCashFlow = $cashFlowBeforeFinancing + $netBorrowing
        $debt = $openingDebt + $netBorrowing
        $discountFactor /= 1d + $Rate
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue
        $schedule += [pscustomobject]@{
            Period=$period;Revenue=$revenue;OperatingIncome=$operatingIncome
            OperatingMargin=$operatingMargin;NetIncome=$netIncome;DA=$da;Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment;OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCashFlow=$ownerCashFlow
            ClosingDebt=$debt;DiscountFactor=$discountFactor;PresentValue=$presentValue
        }
        $openingNwcForCashFlow = $nwc
    }

    $period10 = $schedule[9]
    [decimal]$revenue11 = [decimal]$period10.Revenue * (1d + $ReviewTerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * [decimal]$period10.OperatingMargin
    [decimal]$nopat11 = $operatingIncome11 * (1d - [decimal]$Case.Tax)
    [decimal]$returnOnNewCapital = [decimal]$Case.R
    if (-not [bool]$Case.TerminalMoat) { $returnOnNewCapital = $Rate }
    [decimal]$netInvestment11 = ($ReviewTerminalGrowth / $returnOnNewCapital) * $nopat11
    [decimal]$interest11 = [decimal]$period10.ClosingDebt * [decimal]$Case.Interest[9]
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = 0d
    if ($pretax11 -gt 0d) { $tax11 = $pretax11 * [decimal]$Case.Tax }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$terminalDebtShare = $DebtShare
    if ($NoNewBorrowing) { $terminalDebtShare = 0d }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + ($terminalDebtShare * $netInvestment11)
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $ReviewTerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * [decimal]$period10.DiscountFactor
    [decimal]$equityValue = $pvExplicit + $pvTerminal

    return [pscustomobject]@{
        Schedule=$schedule;PVExplicit=$pvExplicit;NOPAT11=$nopat11
        NetInvestment11=$netInvestment11;OwnerCashFlow11=$ownerCashFlow11
        TerminalValue=$terminalValue;PVTerminal=$pvTerminal;EquityValue=$equityValue
        PerShare=$equityValue/$ReviewShares;ReturnOnNewCapital=$returnOnNewCapital
    }
}

# Required known calculation using repeated decimal multiplication/division.
[decimal]$known = 100d
foreach ($period in 1..2) { $known /= 1.10d }
if ([decimal]::Round($known,6) -ne 82.644628d) { throw 'Known decimal check failed.' }

$reviewed = [ordered]@{}
$sensitivities = @()
foreach ($case in $Cases) {
    $base = Invoke-ReviewDCF -Case $case -Rate $ReviewRate
    $minus = Invoke-ReviewDCF -Case $case -Rate ($ReviewRate - 0.01d)
    $plus = Invoke-ReviewDCF -Case $case -Rate ($ReviewRate + 0.01d)
    $noBorrow = Invoke-ReviewDCF -Case $case -Rate $ReviewRate -NoNewBorrowing
    $hold = Invoke-ReviewDCF -Case $case -Rate $ReviewRate -HoldRequiredRatios
    $reviewed[$case.Id] = $base
    $sensitivities += [pscustomobject]@{
        Id=$case.Id;Minus100=$minus.PerShare;Plus100=$plus.PerShare
        NoNewBorrowing=$noBorrow.PerShare;HoldRatios=$hold.PerShare
    }

    [decimal]$difference = [decimal]$base.PerShare - [decimal]$ExpectedFullPrecision[$case.Id]
    if ($difference -lt 0d) { $difference *= -1d }
    if ($difference -gt $Tolerance) { throw ('Independent value mismatch for {0}: {1}' -f $case.Id,$difference) }

    [decimal]$terminalCheck = ($ReviewTerminalGrowth / [decimal]$base.ReturnOnNewCapital) * [decimal]$base.NOPAT11
    if ($terminalCheck -ne [decimal]$base.NetInvestment11) { throw ('Terminal reinvestment mismatch for {0}.' -f $case.Id) }
}

# Reproduce the applied rate and share-count effects from independent equity
# values, and the corrected TTM operating-working-capital investment.
[decimal]$weightedAt932 = 0d
[decimal]$weightedAt933 = 0d
[decimal]$weightedAt933OldShares = 0d
foreach ($case in $Cases) {
    $at932 = $reviewed[$case.Id]
    $at933 = Invoke-ReviewDCF -Case $case -Rate 0.0933d
    $weightedAt932 += [decimal]$case.Probability * ([decimal]$at932.EquityValue / 71.7d)
    $weightedAt933 += [decimal]$case.Probability * ([decimal]$at933.EquityValue / 71.7d)
    $weightedAt933OldShares += [decimal]$case.Probability * ([decimal]$at933.EquityValue / 72.3d)
}
[decimal]$compareRateEffect = $weightedAt932 - $weightedAt933
[decimal]$refuteShareEffect = $weightedAt933 - $weightedAt933OldShares
if ([decimal]::Round($compareRateEffect,6) -ne 0.660018d) { throw 'Compare rate effect failed.' }
if ([decimal]::Round($refuteShareEffect,6) -ne 3.076237d) { throw 'Refute share effect failed.' }

[decimal]$fy2025WcCash = 0d
[decimal]$ytd2026WcCash = 0d
[decimal]$ytd2025WcCash = 0d
foreach ($value in $ReviewWorkingCapital.FY2025) { $fy2025WcCash += [decimal]$value }
foreach ($value in $ReviewWorkingCapital.YTD2026) { $ytd2026WcCash += [decimal]$value }
foreach ($value in $ReviewWorkingCapital.YTD2025) { $ytd2025WcCash += [decimal]$value }
[decimal]$reviewTtmWcInvestment = -1d * ($fy2025WcCash + $ytd2026WcCash - $ytd2025WcCash)
if ($reviewTtmWcInvestment -ne 55.071d) { throw 'Corrected TTM working-capital investment failed.' }

# O5 recovery and floor.
[decimal]$o5UnflooredPerShare = $O5UnflooredEquity / $ReviewShares
[decimal]$o5FlooredPerShare = 0d
if ($o5UnflooredPerShare -gt 0d) { $o5FlooredPerShare = $o5UnflooredPerShare }
if ($o5FlooredPerShare -ne 0d) { throw 'O5 floor failed.' }

# Final table integrity.
[decimal]$probabilitySum = 0d
[decimal]$weightedFromPrinted = 0d
$ids = @{}
foreach ($row in $FinalRows) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) {
        throw 'Outcome missing ID or name.'
    }
    if ($ids.ContainsKey($row.Id)) { throw ('Duplicate outcome ID {0}.' -f $row.Id) }
    $ids[$row.Id] = $true
    $probabilitySum += [decimal]$row.Probability
    $weightedFromPrinted += [decimal]$row.Probability * [decimal]$row.PrintedValue

    if ([decimal]$row.Probability -ge 0.10d) {
        [decimal]$step = [decimal]$row.Probability / 0.05d
        if ($step -ne [decimal]::Truncate($step)) { throw ('Probability step failed for {0}.' -f $row.Id) }
    } else {
        [decimal]$step = [decimal]$row.Probability / 0.01d
        if ($step -ne [decimal]::Truncate($step)) { throw ('Tail probability step failed for {0}.' -f $row.Id) }
    }
}
[decimal]$probabilityDifference = $probabilitySum - 1d
if ($probabilityDifference -lt 0d) { $probabilityDifference *= -1d }
if ($probabilityDifference -gt $Tolerance) { throw 'Probabilities do not sum to one.' }
if ([decimal]::Round($weightedFromPrinted,2) -ne 371.35d) { throw 'Printed-table weighted value does not round to $371.35.' }

# Change-log completeness for the four outcomes whose values changed under C1.
foreach ($id in @('O1','O2','O3','O4')) {
    $row = $FinalRows | Where-Object Id -eq $id
    if ($null -eq $row -or [decimal]$row.Before -eq [decimal]$row.PrintedValue) {
        throw ('Missing changed outcome in change log: {0}.' -f $id)
    }
}

# Build and parse the exact final JSON artifact shape.
$jsonLines = @('[')
for ($i = 0; $i -lt $FinalRows.Count; $i++) {
    $row = $FinalRows[$i]
    $comma = if ($i -lt ($FinalRows.Count - 1)) { ',' } else { '' }
    $jsonLines += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}{3}' -f `
        $row.Name,$row.Probability.ToString('0.00',[cultureinfo]::InvariantCulture),
        $row.PrintedValue.ToString('0.00',[cultureinfo]::InvariantCulture),$comma)
}
$jsonLines += ']'
$json = $jsonLines -join [environment]::NewLine
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $FinalRows.Count) { throw 'JSON outcome count mismatch.' }
foreach ($i in 0..($FinalRows.Count - 1)) {
    $properties = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') { throw 'JSON keys mismatch.' }
    if ($parsed[$i].name -ne $FinalRows[$i].Name -or
        [decimal]$parsed[$i].probability -ne [decimal]$FinalRows[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne [decimal]$FinalRows[$i].PrintedValue) {
        throw ('JSON row mismatch at index {0}.' -f $i)
    }
}

Write-Output ('CHECK known={0:N6}; r={1:P4}; shares={2:N1}; probability={3:N9}; printedWeighted={4:N4}; rounded={5:N2}' -f `
    $known,$ReviewRate,$ReviewShares,$probabilitySum,$weightedFromPrinted,[decimal]::Round($weightedFromPrinted,2))
foreach ($case in $Cases) {
    $result = $reviewed[$case.Id]
    Write-Output ('RECOMPUTE {0} earlier={1:N9}; review={2:N9}; PV10={3:N6}; OCF11={4:N6}; TV={5:N6}; PVTV={6:N6}' -f `
        $case.Id,[decimal]$ExpectedFullPrecision[$case.Id],[decimal]$result.PerShare,
        [decimal]$result.PVExplicit,[decimal]$result.OwnerCashFlow11,
        [decimal]$result.TerminalValue,[decimal]$result.PVTerminal)
}
Write-Output ('RECOMPUTE O5 unfloored/share={0:N9}; floored/share={1:N2}' -f $o5UnflooredPerShare,$o5FlooredPerShare)
Write-Output ('APPLIED FINDINGS TTM WC={0:N3}; shareEffect={1:N6}; rateEffect={2:N6}' -f $reviewTtmWcInvestment,$refuteShareEffect,$compareRateEffect)
$sensitivities | Format-Table Id,Minus100,Plus100,NoNewBorrowing,HoldRatios -AutoSize | Out-String -Width 300 | Write-Output
Write-Output 'JSON CHECK parsed and exact:'
Write-Output $json
