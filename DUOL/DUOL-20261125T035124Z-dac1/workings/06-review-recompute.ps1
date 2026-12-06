$ErrorActionPreference = 'Stop'

# DUOL review-stage validation. USD millions except per-share values.
# Inputs are at the top so a later stage can amend and rerun them.
[decimal]$expectedTreasury = '0.0491'
[decimal]$expectedERP = '0.0441'
[decimal]$expectedRate = '0.0932'
[decimal]$expectedGrowth = '0.035'
[decimal]$expectedTaxRate = '0.24'
[decimal]$expectedShares = '50.229'
[decimal]$expectedProbabilityTolerance = '0.000000001'
[decimal]$expectedQ4SBC = '50.606'
[decimal]$expectedInterimSBC = '30.253586956521739130434782609'
[decimal]$expectedCorrectedExcessAssets = '1505.520876782608695652173913'
[decimal]$expectedGoodwill = '40.341'

$expected = [ordered]@{
    O1 = [ordered]@{ Name='Learning Platform'; Probability=[decimal]'0.30'; FairValue=[decimal]'186.93'; Exact=[decimal]'186.93472552795393510068652928'; Minus=[decimal]'223.02'; Plus=[decimal]'161.52'; NoBorrow=[decimal]'186.93'; Held=[decimal]'159.22' }
    O2 = [ordered]@{ Name='Language Incumbent'; Probability=[decimal]'0.50'; FairValue=[decimal]'132.47'; Exact=[decimal]'132.47371844604709797130394961'; Minus=[decimal]'155.18'; Plus=[decimal]'116.43'; NoBorrow=[decimal]'132.47'; Held=[decimal]'113.27' }
    O3 = [ordered]@{ Name='AI Unbundling'; Probability=[decimal]'0.20'; FairValue=[decimal]'44.08'; Exact=[decimal]'44.078492420577665236313875978'; Minus=[decimal]'46.83'; Plus=[decimal]'41.93'; NoBorrow=[decimal]'44.08'; Held=[decimal]'29.33' }
}

[decimal]$checkA = '1.1'
[decimal]$checkB = '2.2'
[decimal]$checkExpected = '3.3'
if (($checkA + $checkB) -ne $checkExpected) { throw 'Known decimal check failed.' }

# Recreate all driver schedules changed by Refute. This script then recomputes
# their PVs and terminal values independently rather than trusting stored totals.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Get-ReviewDiscountFactors([decimal]$rate) {
    $factors = [System.Collections.Generic.List[decimal]]::new()
    [decimal]$factor = '1'
    [decimal]$onePeriod = [decimal]'1' / ([decimal]'1' + $rate)
    for ($i = 1; $i -le 10; $i++) {
        $factor *= $onePeriod
        $factors.Add($factor)
    }
    return $factors.ToArray()
}

function Get-ReviewValue($schedule, $scenario, [decimal]$rate, [decimal]$excessAssets) {
    $factors = Get-ReviewDiscountFactors $rate
    [decimal]$pvExplicit = '0'
    for ($i = 0; $i -lt 10; $i++) {
        $pvExplicit += $schedule.Rows[$i].OwnerCashFlow * $factors[$i]
    }
    [decimal]$period11Revenue = $schedule.Rows[9].Revenue * ([decimal]'1' + $expectedGrowth)
    [decimal]$period11NOPAT = $period11Revenue * $schedule.Rows[9].Margin * ([decimal]'1' - $expectedTaxRate)
    [decimal]$returnOnNewCapital = $scenario.R
    if ($scenario.Name -eq 'AI Unbundling') { $returnOnNewCapital = $rate }
    [decimal]$period11Investment = ($expectedGrowth / $returnOnNewCapital) * $period11NOPAT
    [decimal]$period11OwnerCashFlow = $period11NOPAT - $period11Investment
    [decimal]$terminalValue = $period11OwnerCashFlow / ($rate - $expectedGrowth)
    [decimal]$pvTerminal = $terminalValue * $factors[9]
    [decimal]$perShare = ($pvExplicit + $pvTerminal + $excessAssets) / $expectedShares
    return [pscustomobject][ordered]@{
        PVExplicit=$pvExplicit; Period11NOPAT=$period11NOPAT; Period11Investment=$period11Investment
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; PerShare=$perShare
    }
}

function Assert-Equal([string]$label, [decimal]$actual, [decimal]$expectedValue) {
    if ($actual -ne $expectedValue) { throw "$label failed: $actual versus $expectedValue" }
}

function Assert-Cents([string]$label, [decimal]$actual, [decimal]$expectedValue) {
    if ([decimal]::Round($actual,2,[System.MidpointRounding]::AwayFromZero) -ne $expectedValue) {
        throw "$label failed at cents: $actual versus $expectedValue"
    }
}

function Assert-Near([string]$label, [decimal]$actual, [decimal]$expectedValue, [decimal]$tolerance) {
    [decimal]$difference = $actual-$expectedValue
    if ($difference -lt [decimal]'0') { $difference = -$difference }
    if ($difference -gt $tolerance) {
        throw "$label failed: $actual versus $expectedValue"
    }
}

Assert-Equal 'Treasury' $treasury $expectedTreasury
Assert-Equal 'ERP' $erp $expectedERP
Assert-Equal 'Discount rate' $r $expectedRate
Assert-Equal 'Terminal growth' $g $expectedGrowth
Assert-Equal 'Tax rate' $taxRate $expectedTaxRate
Assert-Equal 'Shares' $shares $expectedShares
Assert-Equal 'Q4 SBC' $q4SBC $expectedQ4SBC
Assert-Equal 'Interim SBC add-back' $interimSBCAddBack $expectedInterimSBC
Assert-Equal 'Corrected excess assets' $correctedExcessAssets $expectedCorrectedExcessAssets

[decimal]$probabilitySum = '0'
[decimal]$weightedExact = '0'
[decimal]$weightedPrinted = '0'
$jsonRows = [System.Collections.Generic.List[object]]::new()

foreach ($id in @('O1','O2','O3')) {
    $scenario = $scenarios[$id]
    $set = $results[$id]
    $want = $expected[$id]
    $baseReview = Get-ReviewValue $set.Corrected $scenario $expectedRate $expectedCorrectedExcessAssets
    $minusReview = Get-ReviewValue $set.Minus $scenario ($expectedRate-[decimal]'0.01') $expectedCorrectedExcessAssets
    $plusReview = Get-ReviewValue $set.Plus $scenario ($expectedRate+[decimal]'0.01') $expectedCorrectedExcessAssets
    $heldReview = Get-ReviewValue $set.Held $scenario $expectedRate $expectedCorrectedExcessAssets

    Assert-Equal "$id exact recomputation" $baseReview.PerShare $want.Exact
    Assert-Equal "$id engine cross-check" $baseReview.PerShare $set.Corrected.PerShare
    Assert-Cents "$id final value" $baseReview.PerShare $want.FairValue
    Assert-Cents "$id minus sensitivity" $minusReview.PerShare $want.Minus
    Assert-Cents "$id plus sensitivity" $plusReview.PerShare $want.Plus
    Assert-Cents "$id no-borrowing sensitivity" $baseReview.PerShare $want.NoBorrow
    Assert-Cents "$id held-ratios sensitivity" $heldReview.PerShare $want.Held
    Assert-Near "$id R1 effect" ($set.Corrected.PerShare-$set.Original.PerShare) ($expectedInterimSBC/$expectedShares) ([decimal]'0.000000000000000000000001')

    foreach ($row in $set.Corrected.Rows) {
        Assert-Equal "$id period $($row.Period) goodwill" $row.Goodwill $expectedGoodwill
        Assert-Equal "$id period $($row.Period) balance" $row.BalanceCheck ([decimal]'0')
        if ($row.Intangibles -lt [decimal]'0') { throw "$id period $($row.Period) has negative intangibles." }
    }

    $probabilitySum += $want.Probability
    $weightedExact += $want.Probability * $baseReview.PerShare
    $weightedPrinted += $want.Probability * $want.FairValue
    $jsonRows.Add([ordered]@{ name=$want.Name; probability=$want.Probability; fair_value=$want.FairValue })

    Write-Output ("{0}|PV explicit={1:N6}|PV terminal={2:N6}|equity/share={3:N9}|reported={4:N2}|PASS" -f $id,$baseReview.PVExplicit,$baseReview.PVTerminal,$baseReview.PerShare,$want.FairValue)
}

[decimal]$probabilityDifference = $probabilitySum-[decimal]'1'
if ($probabilityDifference -lt [decimal]'0') { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt $expectedProbabilityTolerance) { throw 'Probability sum failed.' }
Assert-Cents 'Exact weighted value' $weightedExact ([decimal]'131.13')
Assert-Equal 'Printed-table weighted value' $weightedPrinted ([decimal]'131.13')

$json = $jsonRows | ConvertTo-Json -Compress
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 3) { throw 'JSON row count failed.' }
for ($i=0; $i -lt 3; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name)
    if (($keys -join ',') -ne 'name,probability,fair_value') { throw "JSON shape failed at row $i." }
    $id = @('O1','O2','O3')[$i]
    if ($parsed[$i].name -ne $expected[$id].Name -or [decimal]$parsed[$i].probability -ne $expected[$id].Probability -or [decimal]$parsed[$i].fair_value -ne $expected[$id].FairValue) {
        throw "JSON contents failed at row $i."
    }
}

Write-Output ("Probability sum={0:N9}|weighted exact={1:N9}|weighted from printed table={2:N2}|PASS" -f $probabilitySum,$weightedExact,$weightedPrinted)
Write-Output ("R1 add-back={0:N9}|per-share effect={1:N9}|R2 goodwill={2:N3}|PASS" -f $expectedInterimSBC,($expectedInterimSBC/$expectedShares),$expectedGoodwill)
Write-Output ("JSON={0}|PARSE PASS" -f $json)
