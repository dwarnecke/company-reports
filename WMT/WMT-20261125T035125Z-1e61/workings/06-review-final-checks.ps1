# Walmart review-stage final checks
# Inputs are the final printed outcome table and the applied refute sensitivity change.

[decimal]$Tolerance = 0.000000001
$Expected = @(
    [pscustomobject]@{ ID='O1'; Name='Flywheel compounds'; Probability=[decimal]'0.30'; FairValue=[decimal]'52.30'; OldHeld=[decimal]'47.10'; NewHeld=[decimal]'47.17' },
    [pscustomobject]@{ ID='O2'; Name='Scale endures'; Probability=[decimal]'0.45'; FairValue=[decimal]'36.46'; OldHeld=[decimal]'35.76'; NewHeld=[decimal]'35.80' },
    [pscustomobject]@{ ID='O3'; Name='Ecosystem stalls'; Probability=[decimal]'0.20'; FairValue=[decimal]'18.65'; OldHeld=[decimal]'13.67'; NewHeld=[decimal]'13.71' },
    [pscustomobject]@{ ID='O4'; Name='Regulatory fracture'; Probability=[decimal]'0.04'; FairValue=[decimal]'18.50'; OldHeld=[decimal]'14.58'; NewHeld=[decimal]'14.57' },
    [pscustomobject]@{ ID='O5'; Name='Balance restructuring'; Probability=[decimal]'0.01'; FairValue=[decimal]'0.00'; OldHeld=$null; NewHeld=$null }
)

$JsonText = @'
[
  {"name": "Flywheel compounds", "probability": 0.30, "fair_value": 52.30},
  {"name": "Scale endures", "probability": 0.45, "fair_value": 36.46},
  {"name": "Ecosystem stalls", "probability": 0.20, "fair_value": 18.65},
  {"name": "Regulatory fracture", "probability": 0.04, "fair_value": 18.50},
  {"name": "Balance restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@

[decimal]$KnownCalculation = [decimal]2 + [decimal]2
if ($KnownCalculation -ne [decimal]4) { throw 'Known decimal check failed.' }

# Reopen the corrected model calculation source and recompute all base models and sensitivities.
. .\03-model-dcf.ps1 | Out-Null

[decimal]$ProbabilitySum = 0
[decimal]$WeightedFromPrinted = 0
foreach ($E in $Expected) {
    if ([string]::IsNullOrWhiteSpace($E.ID) -or [string]::IsNullOrWhiteSpace($E.Name)) {
        throw 'Outcome identity field missing.'
    }
    $ProbabilitySum += $E.Probability
    $WeightedFromPrinted += $E.Probability * $E.FairValue
    if ($E.Probability -ge [decimal]'0.10') {
        [decimal]$Steps = $E.Probability / [decimal]'0.05'
        if ($Steps -ne [decimal][int]$Steps) { throw "Probability step failed for $($E.ID)." }
    }
}
[decimal]$ProbabilityDifference = $ProbabilitySum - [decimal]1
if ($ProbabilityDifference -lt [decimal]0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt $Tolerance) { throw 'Probability sum failed.' }
[decimal]$RoundedWeighted = [decimal]::Round($WeightedFromPrinted,2,[MidpointRounding]::AwayFromZero)
if ($RoundedWeighted -ne [decimal]'36.57') { throw 'Printed weighted value failed.' }

# Base outcome values must reproduce the table to the cent.
foreach ($Model in $Models) {
    $E = $Expected | Where-Object { $_.ID -eq $Model.Outcome.ID }
    [decimal]$RoundedModel = [decimal]::Round($Model.PerShare,2,[MidpointRounding]::AwayFromZero)
    if ($RoundedModel -ne $E.FairValue) { throw "Base value mismatch for $($E.ID)." }
}

# Recheck the R1 corrected sensitivities and their signed changes.
foreach ($S in $SensitivityRows) {
    $E = $Expected | Where-Object { $_.ID -eq $S.ID }
    [decimal]$RoundedHeld = [decimal]::Round($S.HeldRatios,2,[MidpointRounding]::AwayFromZero)
    if ($RoundedHeld -ne $E.NewHeld) { throw "Held-ratio sensitivity mismatch for $($E.ID)." }
}

# Reconcile the copied O4 P1 revenue against its driver sum and income schedule.
$O4 = $Models | Where-Object { $_.Outcome.ID -eq 'O4' }
[decimal]$O4P1DriverRevenue = $O4.Rows[0].USRevenue + $O4.Rows[0].InternationalRevenue + $O4.Rows[0].SamsRevenue + $O4.Rows[0].CorporateRevenue
if ($O4P1DriverRevenue -ne $O4.Rows[0].Revenue) { throw 'O4 P1 revenue driver sum failed.' }
if ($O4.Rows[0].Revenue -ne ($O4.Rows[0].NetSales + $O4.Rows[0].MembershipIncome)) { throw 'O4 P1 income schedule failed.' }
if ([decimal]::Round($O4.Rows[0].Revenue,0) -ne [decimal]764589) { throw 'O4 P1 corrected revenue failed.' }

# Parse and validate exact JSON schema and table equality.
$Parsed = $JsonText | ConvertFrom-Json
if ($Parsed.Count -ne $Expected.Count) { throw 'JSON outcome count failed.' }
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $Names = @($Parsed[$i].PSObject.Properties.Name)
    if ($Names.Count -ne 3 -or $Names[0] -ne 'name' -or $Names[1] -ne 'probability' -or $Names[2] -ne 'fair_value') {
        throw "JSON schema failed at index $i."
    }
    if ($Parsed[$i].name -ne $Expected[$i].Name -or
        [decimal]$Parsed[$i].probability -ne $Expected[$i].Probability -or
        [decimal]$Parsed[$i].fair_value -ne $Expected[$i].FairValue) {
        throw "JSON/table match failed at index $i."
    }
}

'Known decimal check: {0}' -f $KnownCalculation
'Probability sum: {0:N10}' -f $ProbabilitySum
'Weighted from printed table: {0:N3}; rounded: {1:N2}' -f $WeightedFromPrinted,$RoundedWeighted
'ID | exact recomputed value | printed value | held before | held after | signed held change'
foreach ($E in $Expected) {
    if ($E.ID -eq 'O5') {
        '{0} | 0.0000 | {1:N2} | n/a | n/a | n/a' -f $E.ID,$E.FairValue
    } else {
        $M = $Models | Where-Object { $_.Outcome.ID -eq $E.ID }
        '{0} | {1:N4} | {2:N2} | {3:N2} | {4:N2} | {5:+0.00;-0.00;0.00}' -f $E.ID,$M.PerShare,$E.FairValue,$E.OldHeld,$E.NewHeld,($E.NewHeld-$E.OldHeld)
    }
}
'O4 P1 driver revenue: {0:N0}; net sales + member/other: {1:N0}' -f $O4P1DriverRevenue,($O4.Rows[0].NetSales+$O4.Rows[0].MembershipIncome)
'O4 terminal: P11 NOPAT={0:N3}; net investment={1:N3}; terminal value={2:N3}; per share={3:N4}' -f $O4.Period11NOPAT,$O4.Period11NetInvestment,$O4.TerminalValue,$O4.PerShare
'JSON parsed with exact schema and matched all table rows.'
