$ErrorActionPreference = 'Stop'

# Stage 06: final audit of the Stage 04 corrections carried unchanged through
# Stage 05. Units are USD millions except shares and per-share values.

[decimal]$known = 100
[decimal]$knownFactor = 1
1..2 | ForEach-Object { $knownFactor *= (1 + [decimal]0.10) }
if (($known * $knownFactor) -ne [decimal]121) { throw 'Decimal test failed.' }

# Import the independent Stage 04 driver schedules without reprinting its report.
$stage04Output = . .\04-refute-recompute.ps1

$expectedFourDecimals = [ordered]@{
    O1 = [decimal]12.7357
    O2 = [decimal]5.6992
    O3 = [decimal]1.7330
    O4 = [decimal]8.9697
    O5 = [decimal]5.8062
    O6 = [decimal]0.0000
}

$descriptions = [ordered]@{
    O1 = 'Iridium closes and Neutron achieves reliable reuse and rising cadence, enabling integrated launch, spacecraft, L-band, PNT, D2D and owned-service growth.'
    O2 = 'Iridium closes and Neutron reaches service more slowly, with Iridium, launch and Space Systems remaining mostly parallel businesses.'
    O3 = 'Iridium closes but Neutron is materially delayed, impaired or abandoned, leaving network services and the existing core to preserve solvency.'
    O4 = 'Iridium does not close, Rocket Lab retains transaction cash, and Neutron becomes a viable external-customer launcher alongside Space Systems and Electron/HASTE.'
    O5 = 'Iridium does not close and Neutron is delayed or abandoned, after which Rocket Lab retrenches around Electron/HASTE and Space Systems.'
    O6 = 'Following an Iridium close, acquisition, service, interest or constellation-capital stress causes restructuring or default before a sustainable operating recovery.'
}

$audit = @()
[decimal]$probability = 0
[decimal]$weightedExact = 0
[decimal]$weightedDisplayed = 0
foreach ($case in $cases) {
    # Recompute again from each case's segment, margin, reinvestment, tax,
    # interest and financing drivers rather than reading Stage 04's output table.
    $result = Invoke-Recompute -case $case -Corrected $true
    [decimal]$roundedFour = [math]::Round($result.Value,4)
    [decimal]$roundedTwo = [math]::Round($result.Value,2)
    if ($roundedFour -ne $expectedFourDecimals[$case.Id]) {
        throw "Prior value mismatch for $($case.Id): $roundedFour"
    }
    if ($result.MaxBalanceResidual -ne 0) {
        throw "Balance sheet residual for $($case.Id): $($result.MaxBalanceResidual)"
    }
    [datetime]$endDate = $valuationDate.AddYears($result.Rows.Count)
    $audit += [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.Probability
        Periods=$result.Rows.Count; EndDate=$endDate
        ExplicitPv=$result.ExplicitPv; TailPv0=$result.TailPv0
        Excess=$result.Excess; Ownership=$result.Ownership
        Unfloored=$result.Unfloored; Value=$result.Value
        RoundedFour=$roundedFour; RoundedTwo=$roundedTwo
    }
    $probability += $case.Probability
    $weightedExact += $case.Probability * $result.Value
    $weightedDisplayed += $case.Probability * $roundedTwo
}

if ([math]::Abs([double]($probability-1)) -gt 1e-9) {
    throw "Probability sum failed: $probability"
}
if ([math]::Round($weightedExact,2) -ne [decimal]6.74) {
    throw "Exact weighted value failed: $weightedExact"
}
if ([math]::Round($weightedDisplayed,2) -ne [decimal]6.74) {
    throw "Displayed weighted value failed: $weightedDisplayed"
}

# Reproduce each applied Stage 04 effect in its stated sequential order.
$effectAudit = @()
$weightedEffects = [ordered]@{R1=[decimal]0;R2=[decimal]0;R3=[decimal]0;R4=[decimal]0;R5=[decimal]0}
foreach ($case in $cases) {
    $original = Invoke-Recompute -case $case -Corrected $false
    $r1 = Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash')
    $r2 = Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash','Dilution')
    $r3 = Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash','Dilution','Interest')
    $r4 = Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash','Dilution','Interest','WC')
    $r5 = Invoke-Recompute -case $case -Corrected $true
    $effects = [ordered]@{
        R1=$r1.Value-$original.Value
        R2=$r2.Value-$r1.Value
        R3=$r3.Value-$r2.Value
        R4=$r4.Value-$r3.Value
        R5=$r5.Value-$r4.Value
    }
    foreach ($finding in $effects.Keys) {
        $weightedEffects[$finding] += $case.Probability*$effects[$finding]
    }
    $effectAudit += [pscustomobject]@{Id=$case.Id;R1=$effects.R1;R2=$effects.R2;R3=$effects.R3;R4=$effects.R4;R5=$effects.R5}
}

# Reproduce the filing-input arithmetic behind R1-R3.
if ($cashConsideration -ne [decimal]2866.278933) { throw 'Cash consideration arithmetic failed.' }
if ($minimumCloseCash -ne [decimal]3200.778933) { throw 'Minimum close cash arithmetic failed.' }
if ($correctedTxnShares -ne [decimal]36.71119328) { throw 'Transaction share arithmetic failed.' }
[decimal]$correctedP1Interest = $rocketDebt*[decimal]0.06 + [decimal]1775*[decimal]0.0675*$partial
if ([math]::Round($correctedP1Interest,6) -ne [decimal]45.028699) { throw 'Period-one interest arithmetic failed.' }

# Validate the exact final JSON schema, uniqueness and agreement with the
# two-decimal final table.
$json = @'
[
  {"id":"O1","name":"Integrated network","description":"Iridium closes and Neutron achieves reliable reuse and rising cadence, enabling integrated launch, spacecraft, L-band, PNT, D2D and owned-service growth.","probability":0.23,"fair_value":12.74},
  {"id":"O2","name":"Balanced platform","description":"Iridium closes and Neutron reaches service more slowly, with Iridium, launch and Space Systems remaining mostly parallel businesses.","probability":0.35,"fair_value":5.70},
  {"id":"O3","name":"Network-led reset","description":"Iridium closes but Neutron is materially delayed, impaired or abandoned, leaving network services and the existing core to preserve solvency.","probability":0.16,"fair_value":1.73},
  {"id":"O4","name":"Independent launcher","description":"Iridium does not close, Rocket Lab retains transaction cash, and Neutron becomes a viable external-customer launcher alongside Space Systems and Electron/HASTE.","probability":0.12,"fair_value":8.97},
  {"id":"O5","name":"Core retrenchment","description":"Iridium does not close and Neutron is delayed or abandoned, after which Rocket Lab retrenches around Electron/HASTE and Space Systems.","probability":0.08,"fair_value":5.81},
  {"id":"O6","name":"Leveraged distress","description":"Following an Iridium close, acquisition, service, interest or constellation-capital stress causes restructuring or default before a sustainable operating recovery.","probability":0.06,"fair_value":0.00}
]
'@
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $audit.Count) { throw 'JSON outcome count failed.' }
if (($parsed.id | Select-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
$requiredProperties = @('id','name','description','probability','fair_value')
foreach ($item in $parsed) {
    $properties = @($item.PSObject.Properties.Name)
    if (($properties.Count -ne $requiredProperties.Count) -or
        (Compare-Object -ReferenceObject $requiredProperties -DifferenceObject $properties)) {
        throw "JSON schema failed for $($item.id)"
    }
    $row = $audit | Where-Object Id -eq $item.id
    if ($null -eq $row -or $row.Count -gt 1) { throw "JSON ID lookup failed for $($item.id)" }
    if ($item.name -ne $row.Name -or [decimal]$item.probability -ne $row.Probability -or
        [decimal]$item.fair_value -ne $row.RoundedTwo -or $item.description -ne $descriptions[$item.id]) {
        throw "JSON/table mismatch for $($item.id)"
    }
}

Write-Output ('Known decimal test: {0:F2}' -f ($known*$knownFactor))
Write-Output ('Filing arithmetic: close cash={0:F6}; transaction shares={1:F8}; ownership={2:P6}; P1 interest={3:F6}' -f $minimumCloseCash,$correctedTxnShares,$correctedOwnership,$correctedP1Interest)
Write-Output 'Outcome recomputation from drivers:'
foreach ($row in $audit) {
    Write-Output ('{0}|periods={1}|end={2:yyyy-MM-dd}|explicitPV={3:F6}|tailPV0={4:F6}|excess={5:F6}|ownership={6:P6}|unfloored={7:F6}|value={8:F6}|prior4dp={9:F4}' -f $row.Id,$row.Periods,$row.EndDate,$row.ExplicitPv,$row.TailPv0,$row.Excess,$row.Ownership,$row.Unfloored,$row.Value,$row.RoundedFour)
}
Write-Output ('Probability={0:F9}; weighted exact={1:F9}; weighted displayed={2:F9}; both rounded={3:F2}' -f $probability,$weightedExact,$weightedDisplayed,[math]::Round($weightedExact,2))
Write-Output 'Sequential effect reproduction:'
foreach ($row in $effectAudit) {
    Write-Output ('{0}|R1={1:F6}|R2={2:F6}|R3={3:F6}|R4={4:F6}|R5={5:F6}' -f $row.Id,$row.R1,$row.R2,$row.R3,$row.R4,$row.R5)
}
Write-Output ('Weighted|R1={0:F6}|R2={1:F6}|R3={2:F6}|R4={3:F6}|R5={4:F6}' -f $weightedEffects.R1,$weightedEffects.R2,$weightedEffects.R3,$weightedEffects.R4,$weightedEffects.R5)
Write-Output ('JSON parsed={0}; unique IDs={1}; exact schema and table match=True' -f $parsed.Count,(($parsed.id | Select-Object -Unique).Count))
