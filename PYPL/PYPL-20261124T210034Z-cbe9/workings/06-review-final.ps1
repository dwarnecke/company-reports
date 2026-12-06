# PayPal review-stage final validation.
# Recomputes every outcome changed by refute, all sensitivities, the printed-table
# weighted value, and the exact final JSON schema. USD millions except per share.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs carried from the corrected stages ----------

$FinalTableInputs = @(
    [pscustomobject]@{ Id='A'; Name='Integrated renewal';      Probability=[decimal]0.25; FairValue=[decimal]133.38 },
    [pscustomobject]@{ Id='B'; Name='Infrastructure pivot';    Probability=[decimal]0.45; FairValue=[decimal]94.96 },
    [pscustomobject]@{ Id='C'; Name='Ecosystem squeeze';       Probability=[decimal]0.25; FairValue=[decimal]48.41 },
    [pscustomobject]@{ Id='D'; Name='Strategic sale';          Probability=[decimal]0.04; FairValue=[decimal]94.96 },
    [pscustomobject]@{ Id='E'; Name='Distress restructuring';  Probability=[decimal]0.01; FairValue=[decimal]0.00 }
)

$ExpectedSensitivities = @{
    A = @([decimal]158.12,[decimal]115.44,[decimal]124.19,[decimal]128.94)
    B = @([decimal]109.89,[decimal]83.85,[decimal]88.47,[decimal]91.84)
    C = @([decimal]53.22,[decimal]44.62,[decimal]46.53,[decimal]47.47)
    D = @([decimal]109.89,[decimal]83.85,[decimal]88.47,[decimal]91.84)
}

$FinalJson = @'
[
  {"name": "Integrated renewal", "probability": 0.25, "fair_value": 133.38},
  {"name": "Infrastructure pivot", "probability": 0.45, "fair_value": 94.96},
  {"name": "Ecosystem squeeze", "probability": 0.25, "fair_value": 48.41},
  {"name": "Strategic sale", "probability": 0.04, "fair_value": 94.96},
  {"name": "Distress restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@

# Reuse the independently rebuilt refute model and all of its sourced inputs.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Assert-Equal([string]$Label, $Actual, $Expected) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

# ---------- Small known-value and probability checks ----------

[decimal]$KnownFactor = 1
$KnownFactor *= [decimal]1.10
$KnownFactor *= [decimal]1.10
Assert-Equal 'Repeated multiplication' $KnownFactor ([decimal]1.21)

[decimal]$ProbabilitySum = 0
foreach ($item in $FinalTableInputs) { $ProbabilitySum += $item.Probability }
[decimal]$ProbabilityDifference = $ProbabilitySum - [decimal]1
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]0.000000001) {
    throw "Probability sum outside 1e-9: $ProbabilitySum"
}
foreach ($item in $FinalTableInputs) {
    if ($item.Probability -ge [decimal]0.10) {
        Assert-Equal "$($item.Id) 0.05 probability step" ($item.Probability * 20 % 1) ([decimal]0)
    } else {
        Assert-Equal "$($item.Id) 0.01 probability step" ($item.Probability * 100 % 1) ([decimal]0)
    }
}
Assert-Equal 'Unique IDs' (($FinalTableInputs.Id | Sort-Object -Unique).Count) 5
Assert-Equal 'Unique names' (($FinalTableInputs.Name | Sort-Object -Unique).Count) 5

# ---------- Full outcome and sensitivity recomputation ----------

$ReviewResults = [ordered]@{}
foreach ($id in @('A','B','C')) {
    $base = Run-Case $id
    $low = Run-Case $id ($R-[decimal]0.01)
    $high = Run-Case $id ($R+[decimal]0.01)
    $noBorrow = Run-Case $id $R $false
    $preFade = Run-Case $id $R $true $true
    $ReviewResults[$id] = [pscustomobject]@{
        Base=$base; Low=$low; High=$high; NoBorrow=$noBorrow; PreFade=$preFade
    }

    $tableValue = ($FinalTableInputs | Where-Object Id -eq $id).FairValue
    Assert-Equal "$id base value" (Round-Cents $base.PerShare) $tableValue
    Assert-Equal "$id balance" $base.MaxBalanceError ([decimal]0)
    Assert-Equal "$id terminal investment" $base.P11Investment (($Cases[$id].G/$base.TerminalR)*$base.P11NOPAT)

    $expected = $ExpectedSensitivities[$id]
    Assert-Equal "$id low-rate sensitivity" (Round-Cents $low.PerShare) $expected[0]
    Assert-Equal "$id high-rate sensitivity" (Round-Cents $high.PerShare) $expected[1]
    Assert-Equal "$id no-borrow sensitivity" (Round-Cents $noBorrow.PerShare) $expected[2]
    Assert-Equal "$id pre-fade sensitivity" (Round-Cents $preFade.PerShare) $expected[3]
}

$ReviewResults['D'] = $ReviewResults['B']
[decimal]$EUnflooredEquityReview = ($ExcessAssets*[decimal]0.50)+($OpeningCredit*[decimal]0.60)+($OpeningPpe*[decimal]0.10)+$OpeningNwc-$OpeningDebt-[decimal]3000
[decimal]$EUnflooredPerShareReview = $EUnflooredEquityReview/$Shares
[decimal]$EReview = if ($EUnflooredPerShareReview -gt 0) { $EUnflooredPerShareReview } else { 0 }
Assert-Equal 'D base value' (Round-Cents $ReviewResults.D.Base.PerShare) ([decimal]94.96)
Assert-Equal 'E floored value' (Round-Cents $EReview) ([decimal]0.00)

# ---------- Weighted value from the values as printed ----------

[decimal]$PrintedTableWeighted = 0
foreach ($item in $FinalTableInputs) {
    $PrintedTableWeighted += $item.Probability * $item.FairValue
}
Assert-Equal 'Printed table weighted value' (Round-Cents $PrintedTableWeighted) ([decimal]91.98)

[decimal]$ExactModelWeighted = `
    ([decimal]0.25*$ReviewResults.A.Base.PerShare) + `
    ([decimal]0.49*$ReviewResults.B.Base.PerShare) + `
    ([decimal]0.25*$ReviewResults.C.Base.PerShare) + `
    ([decimal]0.01*$EReview)
Assert-Equal 'Exact model weighted value' (Round-Cents $ExactModelWeighted) ([decimal]91.98)

# ---------- Final JSON schema and equality checks ----------

$ParsedJson = $FinalJson | ConvertFrom-Json
Assert-Equal 'JSON outcome count' $ParsedJson.Count 5
for ($i=0; $i -lt $ParsedJson.Count; $i++) {
    $properties = @($ParsedJson[$i].PSObject.Properties.Name | Sort-Object)
    Assert-Equal "JSON property count $i" $properties.Count 3
    Assert-Equal "JSON properties $i" ($properties -join ',') 'fair_value,name,probability'
    Assert-Equal "JSON name $i" $ParsedJson[$i].name $FinalTableInputs[$i].Name
    Assert-Equal "JSON probability $i" ([decimal]$ParsedJson[$i].probability) $FinalTableInputs[$i].Probability
    Assert-Equal "JSON fair value $i" ([decimal]$ParsedJson[$i].fair_value) $FinalTableInputs[$i].FairValue
}

Write-Output "CHECK|known_factor=$KnownFactor|probability_sum=$ProbabilitySum|ids=5|names=5|PASS"
foreach ($id in @('A','B','C')) {
    $result = $ReviewResults[$id]
    Write-Output ("OUTCOME|{0}|raw={1}|rounded={2}|balance={3}|p11_investment={4}" -f $id,$result.Base.PerShare,(Round-Cents $result.Base.PerShare),$result.Base.MaxBalanceError,$result.Base.P11Investment)
    Write-Output ("SENS|{0}|low={1}|high={2}|no_borrow={3}|pre_fade={4}" -f $id,(Round-Cents $result.Low.PerShare),(Round-Cents $result.High.PerShare),(Round-Cents $result.NoBorrow.PerShare),(Round-Cents $result.PreFade.PerShare))
}
Write-Output "OUTCOME|D|raw=$($ReviewResults.D.Base.PerShare)|rounded=$(Round-Cents $ReviewResults.D.Base.PerShare)"
Write-Output "OUTCOME|E|unfloored=$EUnflooredPerShareReview|rounded=$(Round-Cents $EReview)"
Write-Output "WEIGHTED|printed_raw=$PrintedTableWeighted|exact_raw=$ExactModelWeighted|rounded=$(Round-Cents $PrintedTableWeighted)|PASS"
Write-Output "JSON|count=$($ParsedJson.Count)|schema=name,probability,fair_value|PASS"
