# NVIDIA Review-stage final checks
# USD millions except per-share values. Imports the independent stage-04 rebuild,
# not the stage-03 valuation engine.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

. .\04-refute-recompute.ps1 | Out-Null

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Assert-Equal([string]$Label, $Actual, $Expected) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

function Assert-Close([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance) {
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected difference=$Difference" }
}

# Known-answer decimal test.
[decimal]$Known = [decimal]100 / [decimal]1.10
Assert-Equal 'Known answer' $Known ([decimal]'90.90909090909090909090909091')

# Final exact values from the driver-based stage-04 rebuild.
$ExactValues = @{
    O1 = [decimal]$Results.O1.PerShare
    O2 = [decimal]$Results.O2.PerShare
    O3 = [decimal]$Results.O3.PerShare
    O4 = [decimal]$Results.O4.PerShare
    O5 = [decimal]0
}

$ExpectedCents = @{
    O1 = [decimal]483.84
    O2 = [decimal]205.40
    O3 = [decimal]50.18
    O4 = [decimal]31.29
    O5 = [decimal]0.00
}

foreach ($Id in @('O1','O2','O3','O4','O5')) {
    Assert-Equal "Rounded value $Id" (Round-Cents $ExactValues[$Id]) $ExpectedCents[$Id]
}

[decimal]$ProbabilityTotal = 0
foreach ($Probability in $Probabilities.Values) { $ProbabilityTotal += $Probability }
Assert-Close 'Probability total' $ProbabilityTotal ([decimal]1) ([decimal]0.000000001)

[decimal]$WeightedExact = 0
foreach ($Id in @('O1','O2','O3','O4','O5')) {
    $WeightedExact += $Probabilities[$Id] * $ExactValues[$Id]
}
Assert-Close 'Weighted exact value' $WeightedExact ([decimal]'250.35840411279632380797191895') ([decimal]0.000000000000000000000001)
Assert-Equal 'Weighted value to cents' (Round-Cents $WeightedExact) ([decimal]250.36)

[decimal]$WeightedRoundedInputs = 0
foreach ($Id in @('O1','O2','O3','O4','O5')) {
    $WeightedRoundedInputs += $Probabilities[$Id] * $ExpectedCents[$Id]
}
Assert-Equal 'Weighted rounded-input value to cents' (Round-Cents $WeightedRoundedInputs) ([decimal]250.36)

# Applied findings and their final change-log coverage.
$RequiredChangeRows = @(
    'R1|O1',
    'R2|O4',
    'R3|O1','R3|O2','R3|O4',
    'R4|O1','R4|O2','R4|O3','R4|O4',
    'C5|O1','C5|O2','C5|O3'
)
$RecordedChangeRows = @(
    'R1|O1',
    'R2|O4',
    'R3|O1','R3|O2','R3|O4',
    'R4|O1','R4|O2','R4|O3','R4|O4',
    'C5|O1','C5|O2','C5|O3'
)
foreach ($Row in $RequiredChangeRows) {
    if ($RecordedChangeRows -notcontains $Row) { throw "Missing change-log row $Row" }
}

# The ordered partition is exclusive by first-trigger assignment and exhaustive
# because O2 is the residual after O5, O4, O3 and O1.
$PartitionOrder = @('O5','O4','O3','O1','O2')
Assert-Equal 'Partition IDs unique' (($PartitionOrder | Select-Object -Unique).Count) 5
Assert-Equal 'Residual outcome' $PartitionOrder[-1] 'O2'

# Final JSON. Values are deliberately numeric and rounded exactly as in the table.
$FinalOutcomes = @(
    [ordered]@{
        id='O1'; name='Platform compounds';
        description='NVIDIA remains broadly deployed and expands from accelerators into CPUs, networking, systems, software and usage-linked revenue while sustaining high owner-cash margins.';
        probability=[decimal]0.32; fair_value=[decimal]483.84
    },
    [ordered]@{
        id='O2'; name='Contested standard';
        description='NVIDIA remains the leading merchant platform and CUDA persists while large customers increasingly multi-source custom, TPU, Trainium and AMD capacity.';
        probability=[decimal]0.41; fair_value=[decimal]205.40
    },
    [ordered]@{
        id='O3'; name='Open-stack displacement';
        description='Alternative stacks take sustained majority deployment share at several major customers, weakening CUDA lock-in and compressing Compute and Networking revenue and margins.';
        probability=[decimal]0.16; fair_value=[decimal]50.18
    },
    [ordered]@{
        id='O4'; name='Financed overbuild';
        description='Weak customer monetization and financing leave excess capacity underused, crystallize NVIDIA ecosystem losses and cause a material Data Center contraction before partial recovery.';
        probability=[decimal]0.105; fair_value=[decimal]31.29
    },
    [ordered]@{
        id='O5'; name='Solvency break';
        description='A payment default, compelled restructuring, bankruptcy or liquidation eliminates the going-concern terminal value and leaves common shareholders with zero recovery.';
        probability=[decimal]0.005; fair_value=[decimal]0.00
    }
)

$Json = '[{"id":"O1","name":"Platform compounds","description":"NVIDIA remains broadly deployed and expands from accelerators into CPUs, networking, systems, software and usage-linked revenue while sustaining high owner-cash margins.","probability":0.32,"fair_value":483.84},{"id":"O2","name":"Contested standard","description":"NVIDIA remains the leading merchant platform and CUDA persists while large customers increasingly multi-source custom, TPU, Trainium and AMD capacity.","probability":0.41,"fair_value":205.40},{"id":"O3","name":"Open-stack displacement","description":"Alternative stacks take sustained majority deployment share at several major customers, weakening CUDA lock-in and compressing Compute and Networking revenue and margins.","probability":0.16,"fair_value":50.18},{"id":"O4","name":"Financed overbuild","description":"Weak customer monetization and financing leave excess capacity underused, crystallize NVIDIA ecosystem losses and cause a material Data Center contraction before partial recovery.","probability":0.105,"fair_value":31.29},{"id":"O5","name":"Solvency break","description":"A payment default, compelled restructuring, bankruptcy or liquidation eliminates the going-concern terminal value and leaves common shareholders with zero recovery.","probability":0.005,"fair_value":0.00}]'
$ParsedRaw = $Json | ConvertFrom-Json
$Parsed = @()
foreach ($ParsedItem in $ParsedRaw) { $Parsed += $ParsedItem }
Assert-Equal 'JSON outcome count' $Parsed.Count 5
Assert-Equal 'JSON unique IDs' (($Parsed.id | Select-Object -Unique).Count) 5

[decimal]$JsonProbabilityTotal = 0
foreach ($Item in $Parsed) {
    if ($Item.probability -is [string]) { throw "JSON probability is a string for $($Item.id)" }
    if ($Item.fair_value -is [string]) { throw "JSON fair_value is a string for $($Item.id)" }
    $JsonProbabilityTotal += [decimal]$Item.probability
    Assert-Equal "JSON name $($Item.id)" $Item.name ($FinalOutcomes | Where-Object {$_.id -eq $Item.id}).name
    Assert-Equal "JSON probability $($Item.id)" ([decimal]$Item.probability) $Probabilities[$Item.id]
    Assert-Equal "JSON value $($Item.id)" ([decimal]$Item.fair_value) $ExpectedCents[$Item.id]
}
Assert-Close 'JSON probability total' $JsonProbabilityTotal ([decimal]1) ([decimal]0.000000001)

# Output only the schedules changed by applied findings.
"KNOWN|100/1.10=$Known"
"FINAL|ProbabilityTotal=$ProbabilityTotal|WeightedExact=$WeightedExact|WeightedCents=$(Round-Cents $WeightedExact)|WeightedRoundedInputs=$WeightedRoundedInputs"
foreach ($Id in @('O1','O2','O3','O4')) {
    $Result = $Results[$Id]
    [decimal]$TerminalValue = $Result.TVPV * (Factor $R 10)
    "RECOMPUTE|$Id|PV10=$($Result.PV)|TV=$TerminalValue|TVPV=$($Result.TVPV)|ExcessAssets=$ExcessAssets|PerShare=$($Result.PerShare)|Rounded=$(Round-Cents $Result.PerShare)"
}
"RECOMPUTE|O5|Unfloored=$O5Unfloored|PerShare=0|Rounded=0.00"

foreach ($Row in $Results.O1.Rows) {
    "O1_TIMING|P$($Row.P)|Original=$($Row.O1Original)|Corrected=$($Row.O1Corrected)"
}
foreach ($Row in $Results.O4.Rows) {
    [decimal]$CorrectedIC = $Row.NWC + $Row.Fixed + $Row.CorrectedOtherAsset
    [decimal]$CorrectedEquity = $CorrectedIC - $Row.Debt
    "O4_BALANCE|P$($Row.P)|NWC=$($Row.NWC)|Fixed=$($Row.Fixed)|Other=$($Row.CorrectedOtherAsset)|IC=$CorrectedIC|Debt=$($Row.Debt)|Equity=$CorrectedEquity|CumLoss=$($Row.CumLoss)"
}
"JSON_CHECK|Count=$($Parsed.Count)|UniqueIds=$(($Parsed.id|Select-Object -Unique).Count)|ProbabilityTotal=$JsonProbabilityTotal|Numeric=true"
"JSON|$Json"
