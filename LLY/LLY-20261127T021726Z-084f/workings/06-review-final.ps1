Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Eli Lilly review-stage recomputation and final-table/JSON validation.
# USD millions except per-share data. All review inputs are at the top.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
[decimal]$knownResult = $knownLeft + $knownRight
if ($knownResult -ne [decimal]5) { throw 'Decimal smoke test failed.' }

$expected = @(
    [pscustomobject]@{ Id='W1'; Name='Platform compounds'; Probability=[decimal]0.55; FairValue=[decimal]959.11 },
    [pscustomobject]@{ Id='W2'; Name='Regulated volume'; Probability=[decimal]0.20; FairValue=[decimal]476.83 },
    [pscustomobject]@{ Id='W3'; Name='Competitive turnover'; Probability=[decimal]0.10; FairValue=[decimal]305.46 },
    [pscustomobject]@{ Id='W4'; Name='Patent breach'; Probability=[decimal]0.05; FairValue=[decimal]264.50 },
    [pscustomobject]@{ Id='W5'; Name='Capacity misfire'; Probability=[decimal]0.05; FairValue=[decimal]320.02 },
    [pscustomobject]@{ Id='W6'; Name='Safety restriction'; Probability=[decimal]0.04; FairValue=[decimal]174.27 },
    [pscustomobject]@{ Id='W7'; Name='Financial restructuring'; Probability=[decimal]0.01; FairValue=[decimal]0.00 }
)

$expectedSensitivity = @{
    W1=@([decimal]1150.55,[decimal]820.54,[decimal]873.88,[decimal]1009.06)
    W2=@([decimal]548.76,[decimal]421.78,[decimal]416.53,[decimal]541.97)
    W3=@([decimal]350.27,[decimal]271.22,[decimal]262.75,[decimal]275.43)
    W4=@([decimal]301.31,[decimal]236.32,[decimal]228.34,[decimal]238.11)
    W5=@([decimal]372.04,[decimal]280.43,[decimal]271.78,[decimal]277.83)
    W6=@([decimal]201.05,[decimal]153.65,[decimal]156.08,[decimal]127.84)
    W7=@([decimal]0.00,[decimal]0.00,[decimal]0.00,[decimal]0.00)
}

[decimal]$expectedExactWeighted = 689.61570933
[decimal]$expectedPrintedWeighted = 689.62
[decimal]$tolerance = 0.000000001
$expectedChangedIds = @('W1','W2','W3','W4','W5','W6','W7')

# Recompute every going-concern schedule and W7 recovery directly from the
# corrected Stage 4 driver engine. That engine uses decimal arithmetic and
# repeated multiplication for every discount factor.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

function Absolute([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Assert-Equal($Condition,[string]$Message) {
    if (-not $Condition) { throw $Message }
}

[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
[decimal]$exactWeighted = 0
$idsSeen = @{}
$namesSeen = @{}

foreach ($item in $expected) {
    Assert-Equal (-not [string]::IsNullOrWhiteSpace($item.Id)) 'Outcome ID is missing.'
    Assert-Equal (-not [string]::IsNullOrWhiteSpace($item.Name)) "Outcome name is missing for $($item.Id)."
    Assert-Equal (-not $idsSeen.ContainsKey($item.Id)) "Duplicate outcome ID $($item.Id)."
    $idsSeen[$item.Id] = $true
    $namesSeen[$item.Name] = $true
    $probabilitySum += $item.Probability
    $printedWeighted += $item.Probability * $item.FairValue

    if ($item.Probability -ge [decimal]0.10) {
        [decimal]$stepUnits = $item.Probability / [decimal]0.05
        Assert-Equal ($stepUnits -eq [decimal]::Truncate($stepUnits)) "Probability for $($item.Id) is not in 0.05 steps."
    } else {
        [decimal]$stepUnits = $item.Probability / [decimal]0.01
        Assert-Equal ($stepUnits -eq [decimal]::Truncate($stepUnits)) "Probability for unlikely $($item.Id) is finer than 0.01."
    }

    if ($item.Id -eq 'W7') {
        [decimal]$recomputed = 0
    } else {
        $result = $corrected[$item.Id]
        [decimal]$recomputed = $result.PerShare
        $exactWeighted += $item.Probability * $recomputed
        Assert-Equal ((Round-Cents $recomputed) -eq $item.FairValue) "Recomputed value mismatch for $($item.Id)."
        [decimal]$maxBalanceCheck = 0
        foreach ($row in $result.Rows) {
            [decimal]$check = Absolute $row.BalanceCheck
            if ($check -gt $maxBalanceCheck) { $maxBalanceCheck = $check }
        }
        Assert-Equal ($maxBalanceCheck -le $tolerance) "Balance sheet mismatch for $($item.Id)."
        $outcomeInput = $outcomes | Where-Object Id -eq $item.Id
        [decimal]$terminalFormulaCheck = $result.NetInvestment11 - (($outcomeInput.G / $result.TerminalReturn) * $result.Nopat11)
        Assert-Equal ((Absolute $terminalFormulaCheck) -le $tolerance) "Terminal reinvestment mismatch for $($item.Id)."
    }
}

Assert-Equal ((Absolute ($probabilitySum-[decimal]1)) -le $tolerance) 'Probabilities do not sum to one.'
Assert-Equal ((Round-Cents $printedWeighted) -eq $expectedPrintedWeighted) 'Printed-table weighted value does not round to $689.62.'
Assert-Equal ((Round-Cents $exactWeighted) -eq $expectedPrintedWeighted) 'Exact driver-weighted value does not round to $689.62.'
Assert-Equal ((Absolute ($exactWeighted-$expectedExactWeighted)) -lt [decimal]0.00000001) 'Exact weighted value changed unexpectedly.'
Assert-Equal ($w7CorrectedUnfloored -lt 0) 'W7 should remain floored at zero.'

# Revalidate sequential Refute effects.
[decimal]$r1Effect = $weightedAfterNwc - $weightedReproduced
[decimal]$r2Effect = $weightedCorrected - $weightedAfterNwc
[decimal]$r1W7RecoveryEffect = $w7CorrectedUnfloored - $w7ModeledUnfloored
Assert-Equal ((Round-Cents $r1Effect) -eq [decimal]-0.06) 'R1 weighted effect does not reproduce.'
Assert-Equal ((Round-Cents $r2Effect) -eq [decimal]0.01) 'R2 weighted effect does not reproduce.'
Assert-Equal ((Round-Cents $r1W7RecoveryEffect) -eq [decimal]29.60) 'R1 W7 reclassification does not reproduce.'

# Check all final sensitivities, including R3's fixed 18% W1 terminal return.
foreach ($item in $expected) {
    if ($item.Id -eq 'W7') { continue }
    $s = $sensitivity[$item.Id]
    $actual = @((Round-Cents $s.Minus100.PerShare),(Round-Cents $s.Plus100.PerShare),(Round-Cents $s.NoBorrowing.PerShare),(Round-Cents $s.PreFade.PerShare))
    for ($i=0; $i -lt 4; $i++) {
        Assert-Equal ($actual[$i] -eq $expectedSensitivity[$item.Id][$i]) "Sensitivity mismatch for $($item.Id), column $i."
    }
}
Assert-Equal ($sensitivity['W1'].Minus100.TerminalReturn -eq [decimal]0.18) 'W1 r-100 sensitivity moved R.'
Assert-Equal ($sensitivity['W1'].Plus100.TerminalReturn -eq [decimal]0.18) 'W1 r+100 sensitivity moved R.'

# Verify that Stage 4's applied change log covers every outcome changed by R1/R2.
$refuteText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach ($id in $expectedChangedIds) {
    Assert-Equal ($refuteText -match "\| R1 \| $id \|") "Stage 4 change log omits R1/$id."
}
foreach ($id in @('W1','W2','W3','W4','W5','W6')) {
    Assert-Equal ($refuteText -match "\| R2 \| $id \|") "Stage 4 change log omits R2/$id."
}
Assert-Equal ($refuteText -match '\| R3 \| W1 \|') 'Stage 4 change log omits R3/W1.'

# Parse the exact final JSON shape and compare it with the table.
$jsonText = @'
[
  {"name": "Platform compounds", "probability": 0.55, "fair_value": 959.11},
  {"name": "Regulated volume", "probability": 0.20, "fair_value": 476.83},
  {"name": "Competitive turnover", "probability": 0.10, "fair_value": 305.46},
  {"name": "Patent breach", "probability": 0.05, "fair_value": 264.50},
  {"name": "Capacity misfire", "probability": 0.05, "fair_value": 320.02},
  {"name": "Safety restriction", "probability": 0.04, "fair_value": 174.27},
  {"name": "Financial restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$parsed = $jsonText | ConvertFrom-Json
Assert-Equal ($parsed.Count -eq $expected.Count) 'JSON outcome count mismatch.'
for ($i=0; $i -lt $expected.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    Assert-Equal ($propertyNames.Count -eq 3) "JSON object $i does not have exactly three fields."
    Assert-Equal (($propertyNames -join ',') -eq 'name,probability,fair_value') "JSON object $i has the wrong field names or order."
    Assert-Equal ($parsed[$i].name -eq $expected[$i].Name) "JSON name mismatch at $i."
    Assert-Equal ([decimal]$parsed[$i].probability -eq $expected[$i].Probability) "JSON probability mismatch at $i."
    Assert-Equal ([decimal]$parsed[$i].fair_value -eq $expected[$i].FairValue) "JSON fair value mismatch at $i."
}

Write-Output "DECIMAL CHECK: 2 + 3 = $knownResult"
Write-Output ("PROBABILITY|sum={0}|tolerance={1}|steps=PASS" -f $probabilitySum,$tolerance)
Write-Output ("WEIGHTED|exact drivers={0:N8}|printed table={1:N8}|rounded={2:N2}" -f $exactWeighted,$printedWeighted,(Round-Cents $printedWeighted))
Write-Output ("R1|weighted effect={0:N8}|W7 unfloored effect={1:N2}" -f $r1Effect,$r1W7RecoveryEffect)
Write-Output ("R2|weighted effect={0:N8}" -f $r2Effect)
Write-Output 'R3|W1 terminal R in both rate sensitivities=18.00%'
foreach ($item in $expected) {
    [decimal]$driverValue = if ($item.Id -eq 'W7') { 0 } else { $corrected[$item.Id].PerShare }
    Write-Output ("{0}|name={1}|probability={2}|driver value={3:N8}|printed value={4:N2}|PASS" -f $item.Id,$item.Name,$item.Probability,$driverValue,$item.FairValue)
}
Write-Output 'CHANGE LOG COVERAGE|R1 W1-W7; R2 W1-W6; R3 W1|PASS'
Write-Output 'JSON|parse, shape, order and values|PASS'
