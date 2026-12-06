$ErrorActionPreference = 'Stop'

# Review inputs. USD millions except per-share amounts and ratios.
$expected = @(
    [pscustomobject]@{Id='O1';Name='Integrated standard';Probability=[decimal]0.45;FairValue=[decimal]215.08},
    [pscustomobject]@{Id='O2';Name='Competitive diffusion';Probability=[decimal]0.30;FairValue=[decimal]111.01},
    [pscustomobject]@{Id='O3';Name='Order digestion';Probability=[decimal]0.15;FairValue=[decimal]94.64},
    [pscustomobject]@{Id='O4';Name='Execution breach';Probability=[decimal]0.09;FairValue=[decimal]49.03},
    [pscustomobject]@{Id='O5';Name='Financial distress';Probability=[decimal]0.01;FairValue=[decimal]0.00}
)
[decimal]$expectedWeightedRounded = 148.70
[decimal]$effectR1Expected = 0.0970
[decimal]$effectR2Expected = 0.0834
[decimal]$effectR3Expected = -0.0971
[decimal]$effectR4Expected = 0.2652

$expectedChangeLog = @{
    R1 = @{O1=@(214.58,214.69);O2=@(110.77,110.87);O3=@(94.39,94.48);O4=@(48.90,48.97)}
    R2 = @{O1=@(214.69,214.77);O2=@(110.87,110.95);O3=@(94.48,94.56);O4=@(48.97,49.06)}
    R3 = @{O1=@(214.77,214.68);O2=@(110.95,110.85);O3=@(94.56,94.47);O4=@(49.06,48.96)}
    R4 = @{O1=@(214.68,215.08);O2=@(110.85,111.01);O3=@(94.47,94.64);O4=@(48.96,49.03)}
}

$finalJson = @'
[
  {"name": "Integrated standard", "probability": 0.45, "fair_value": 215.08},
  {"name": "Competitive diffusion", "probability": 0.30, "fair_value": 111.01},
  {"name": "Order digestion", "probability": 0.15, "fair_value": 94.64},
  {"name": "Execution breach", "probability": 0.09, "fair_value": 49.03},
  {"name": "Financial distress", "probability": 0.01, "fair_value": 0.00}
]
'@

# Known repeated-multiplication check: $100 discounted twice at 10%.
[decimal]$knownFactor = 1
$knownFactor *= [decimal]1.10
$knownFactor *= [decimal]1.10
[decimal]$knownPv = [decimal]100 / $knownFactor
if ($knownPv -lt [decimal]82.64462 -or $knownPv -gt [decimal]82.64464) {
    throw 'Known repeated-multiplication discount check failed.'
}

# Reuse the refute stage's disclosed inputs and forecast-driver construction, but
# independently rebuild each changed outcome's PV and terminal value below.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Assert-Close {
    param([decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance,[string]$Label)
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected difference=$difference" }
}

# Recompute corrected excess assets from the four source-supported balance inputs.
[decimal]$reviewExcessAssets = $reportedCash + $shortTermInvestments - $uigCash - $minimumCash - $existingContingentConsideration + $nonMarketableInvestments - $declaredDividendLiability
Assert-Close $reviewExcessAssets $correctedExcessAssets ([decimal]0.0000001) 'Corrected excess assets'

# Independently rebuild the R1 period-1 bridge from Q4 guidance and FY2027 drivers.
function Get-ReviewP1Revenue {
    param([pscustomobject]$Outcome)
    [decimal]$fy27Americas = $fy26Americas * (1 + $Outcome.AG[0])
    [decimal]$fy27Apac = $fy26Apac * (1 + $Outcome.PG[0])
    [decimal]$fy27Emea = $fy26Emea * (1 + $Outcome.EG[0])
    return (($q4Americas + $q4Apac + $q4Emea) * [decimal]37 / [decimal]92) + (($fy27Americas + $fy27Apac + $fy27Emea) * [decimal]328 / [decimal]365)
}

$reviewValues = @{}
[decimal]$reviewExactWeighted = 0
foreach ($o in $outcomes) {
    [decimal]$reviewP1Revenue = Get-ReviewP1Revenue $o
    Assert-Close $reviewP1Revenue $corrected[$o.Id].Rows[0].Revenue ([decimal]0.0000001) "$($o.Id) P1 timing"

    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    for ($i=0; $i -lt 10; $i++) {
        $discountFactor *= (1 + $correctedR)
        $pvFlows += $corrected[$o.Id].Rows[$i].OCF / $discountFactor
    }
    [decimal]$p11Revenue = $corrected[$o.Id].Rows[9].Revenue * (1 + $g)
    [decimal]$p11OperatingIncome = $p11Revenue * $o.M[9]
    [decimal]$p11Nopat = $p11OperatingIncome * (1 - $tax)
    [decimal]$p11NetIncome = ($p11OperatingIncome - ($corrected[$o.Id].Rows[9].Debt * $interestRate)) * (1 - $tax)
    [decimal]$reviewR = if ($o.Moat) { $o.R } else { $correctedR }
    [decimal]$p11NetInvestment = ($g / $reviewR) * $p11Nopat
    [decimal]$p11Borrowing = $L * $p11NetInvestment
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($correctedR - $g)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$equityValue = $pvFlows + $pvTerminal + $reviewExcessAssets
    [decimal]$perShare = $equityValue / $shares
    if ($perShare -lt 0) { $perShare = 0 }
    Assert-Close $perShare $corrected[$o.Id].PerShare ([decimal]0.0000001) "$($o.Id) independent value"
    $reviewValues[$o.Id] = $perShare
    $reviewExactWeighted += $o.P * $perShare
}

# O5 is unchanged at its zero floor; verify the corrected waterfall remains below zero.
if ($correctedDistressUnfloored -ge 0 -or $correctedDistressPerShare -ne 0) {
    throw 'O5 zero-recovery floor failed.'
}

# Reproduce every applied finding's signed weighted effect.
[decimal]$effectR1 = $q4Weighted - $oldWeighted
[decimal]$effectR2 = $assetWeighted - $q4Weighted
[decimal]$effectR3 = $preRateWeighted - $assetWeighted
[decimal]$effectR4 = $correctedWeighted - $preRateWeighted
Assert-Close ([decimal]::Round($effectR1,4)) $effectR1Expected ([decimal]0.0000001) 'R1 effect'
Assert-Close ([decimal]::Round($effectR2,4)) $effectR2Expected ([decimal]0.0000001) 'R2 effect'
Assert-Close ([decimal]::Round($effectR3,4)) $effectR3Expected ([decimal]0.0000001) 'R3 effect'
Assert-Close ([decimal]::Round($effectR4,4)) $effectR4Expected ([decimal]0.0000001) 'R4 effect'

# Check each sequential outcome change against the refute-stage change log.
$sequences = @{R1=@($old,$q4Only);R2=@($q4Only,$assetOnly);R3=@($assetOnly,$preRate);R4=@($preRate,$corrected)}
foreach ($finding in 'R1','R2','R3','R4') {
    foreach ($id in 'O1','O2','O3','O4') {
        [decimal]$before = [decimal]::Round($sequences[$finding][0][$id].PerShare,2)
        [decimal]$after = [decimal]::Round($sequences[$finding][1][$id].PerShare,2)
        Assert-Close $before ([decimal]$expectedChangeLog[$finding][$id][0]) ([decimal]0.0000001) "$finding $id before"
        Assert-Close $after ([decimal]$expectedChangeLog[$finding][$id][1]) ([decimal]0.0000001) "$finding $id after"
    }
}

# Final table structure, probability steps, and table-weighted value.
if ($expected.Count -ne 5) { throw 'Final outcome table count failed.' }
[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
foreach ($row in $expected) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Outcome ID/name missing.' }
    $probabilitySum += $row.Probability
    $printedWeighted += $row.Probability * $row.FairValue
    if ($row.Probability -ge [decimal]0.10) {
        if (($row.Probability % [decimal]0.05) -ne 0) { throw "$($row.Id) probability violates 0.05 steps." }
    } else {
        if (($row.Probability % [decimal]0.01) -ne 0) { throw "$($row.Id) probability is finer than 0.01." }
    }
    if ($row.Id -ne 'O5') {
        Assert-Close ([decimal]::Round($reviewValues[$row.Id],2)) $row.FairValue ([decimal]0.0000001) "$($row.Id) printed value"
    }
}
Assert-Close $probabilitySum ([decimal]1.00) ([decimal]0.000000001) 'Probability sum'
Assert-Close ([decimal]::Round($printedWeighted,2)) $expectedWeightedRounded ([decimal]0.0000001) 'Printed-table weighted value'
Assert-Close ([decimal]::Round($reviewExactWeighted,2)) $expectedWeightedRounded ([decimal]0.0000001) 'Exact-schedule weighted value'

# Parse and compare the exact final JSON schema and values.
$parsedJson = $finalJson | ConvertFrom-Json
$jsonRows = @($parsedJson)
if ($jsonRows.Count -ne $expected.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $expected.Count; $i++) {
    $propertyNames = @($jsonRows[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON schema failed at row $i." }
    if ($jsonRows[$i].name -ne $expected[$i].Name) { throw "JSON name failed at row $i." }
    Assert-Close ([decimal]$jsonRows[$i].probability) $expected[$i].Probability ([decimal]0.000000001) "JSON probability row $i"
    Assert-Close ([decimal]$jsonRows[$i].fair_value) $expected[$i].FairValue ([decimal]0.0000001) "JSON value row $i"
}

Write-Output ('Known PV check: {0:N8}' -f $knownPv)
Write-Output ('Excess assets independently recomputed: {0:N6}' -f $reviewExcessAssets)
foreach ($row in $expected) {
    if ($row.Id -eq 'O5') {
        Write-Output ('{0}: recovery unfloored {1:N4}; floored/share {2:N2}' -f $row.Id,$correctedDistressUnfloored,$correctedDistressPerShare)
    } else {
        Write-Output ('{0}: exact {1:N8}; printed {2:N2}' -f $row.Id,$reviewValues[$row.Id],$row.FairValue)
    }
}
Write-Output ('Effects: R1 {0:+0.0000;-0.0000;0.0000}; R2 {1:+0.0000;-0.0000;0.0000}; R3 {2:+0.0000;-0.0000;0.0000}; R4 {3:+0.0000;-0.0000;0.0000}' -f $effectR1,$effectR2,$effectR3,$effectR4)
Write-Output ('Probability sum: {0:N10}' -f $probabilitySum)
Write-Output ('Weighted exact schedules: {0:N8}; weighted printed table: {1:N8}; rounded: {2:N2}' -f $reviewExactWeighted,$printedWeighted,([decimal]::Round($printedWeighted,2)))
Write-Output ('JSON parsed with {0} outcomes and exact schema/value match.' -f $jsonRows.Count)
