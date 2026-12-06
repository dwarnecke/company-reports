Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- Inputs: USD per share except where noted --------------------
$Expected = @(
    [pscustomobject]@{ ID='O1'; Name='Integrated Standard'; Probability=[decimal]0.25; Original=[decimal]199.19; AfterR1=[decimal]199.51; Final=[decimal]201.02; Minus100=[decimal]232.69; Plus100=[decimal]178.00; NoBorrowing=[decimal]201.02; PreFade=[decimal]204.18 },
    [pscustomobject]@{ ID='O2'; Name='Durable Specialist'; Probability=[decimal]0.50; Original=[decimal]155.68; AfterR1=[decimal]155.92; Final=[decimal]157.22; Minus100=[decimal]177.71; Plus100=[decimal]141.96; NoBorrowing=[decimal]157.22; PreFade=[decimal]161.10 },
    [pscustomobject]@{ ID='O3'; Name='Commercial Fracture'; Probability=[decimal]0.15; Original=[decimal]112.31; AfterR1=[decimal]112.47; Final=[decimal]113.52; Minus100=[decimal]125.67; Plus100=[decimal]104.30; NoBorrowing=[decimal]113.52; PreFade=[decimal]106.25 },
    [pscustomobject]@{ ID='O4'; Name='Horizontal Breakout'; Probability=[decimal]0.05; Original=[decimal]166.27; AfterR1=[decimal]166.51; Final=[decimal]167.86; Minus100=[decimal]193.49; Plus100=[decimal]149.28; NoBorrowing=[decimal]167.86; PreFade=[decimal]155.58 },
    [pscustomobject]@{ ID='O5'; Name='Suite Commoditized'; Probability=[decimal]0.05; Original=[decimal]56.93; AfterR1=[decimal]56.97; Final=[decimal]57.57; Minus100=[decimal]59.71; Plus100=[decimal]55.86; NoBorrowing=[decimal]57.57; PreFade=[decimal]52.56 }
)

$ExpectedUnrounded = @(
    [decimal]'201.018301',
    [decimal]'157.223388',
    [decimal]'113.517100',
    [decimal]'167.864425',
    [decimal]'57.573028'
)

$JsonText = @'
[
  {"name": "Integrated Standard", "probability": 0.25, "fair_value": 201.02},
  {"name": "Durable Specialist", "probability": 0.50, "fair_value": 157.22},
  {"name": "Commercial Fracture", "probability": 0.15, "fair_value": 113.52},
  {"name": "Horizontal Breakout", "probability": 0.05, "fair_value": 167.86},
  {"name": "Suite Commoditized", "probability": 0.05, "fair_value": 57.57}
]
'@

function Round-Cents {
    param([decimal]$Value)
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Get-DecimalAbsoluteValue {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Assert-Equal {
    param($Actual, $ExpectedValue, [string]$Message)
    if ($Actual -ne $ExpectedValue) { throw "$Message. Actual=$Actual Expected=$ExpectedValue" }
}

# Re-run the complete decimal/repeated-multiplication DCF used by Refute.
. .\04-refute-recompute.ps1 | Out-Null

# Small known calculation, repeated here independently of the source script.
[decimal]$KnownPV = [decimal]100 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]'90.90909090909090909090909091'
if ((Get-DecimalAbsoluteValue ($KnownPV - $KnownExpected)) -gt [decimal]'0.00000000000000000000000001') {
    throw 'Known one-period present-value check failed.'
}

Assert-Equal $Corrected.Count $Expected.Count 'Outcome count failed'
[decimal]$ProbabilitySum = 0
[decimal]$PrintedWeighted = 0

for ($i = 0; $i -lt $Expected.Count; $i++) {
    $expect = $Expected[$i]
    $outcome = $Outcomes[$i]
    Assert-Equal $outcome.ID $expect.ID "$($expect.ID) ID failed"
    Assert-Equal $outcome.Name $expect.Name "$($expect.ID) name failed"
    Assert-Equal $outcome.Probability $expect.Probability "$($expect.ID) probability failed"
    Assert-Equal (Round-Cents $Original[$i].PerShare) $expect.Original "$($expect.ID) original change-log value failed"
    Assert-Equal (Round-Cents $AfterR1[$i].PerShare) $expect.AfterR1 "$($expect.ID) R1 change-log value failed"
    Assert-Equal (Round-Cents $Corrected[$i].PerShare) $expect.Final "$($expect.ID) final value failed"
    Assert-Equal (Round-Cents $Minus100[$i].PerShare) $expect.Minus100 "$($expect.ID) minus-100 sensitivity failed"
    Assert-Equal (Round-Cents $Plus100[$i].PerShare) $expect.Plus100 "$($expect.ID) plus-100 sensitivity failed"
    Assert-Equal (Round-Cents $Corrected[$i].PerShare) $expect.NoBorrowing "$($expect.ID) no-borrowing sensitivity failed"
    Assert-Equal (Round-Cents $PreFade[$i].PerShare) $expect.PreFade "$($expect.ID) pre-fade sensitivity failed"
    if ((Get-DecimalAbsoluteValue ($Corrected[$i].PerShare - $ExpectedUnrounded[$i])) -gt [decimal]0.000001) {
        throw "$($expect.ID) unrounded DCF value failed. Actual=$($Corrected[$i].PerShare) Expected=$($ExpectedUnrounded[$i])"
    }
    foreach ($row in $Corrected[$i].Rows) {
        Assert-Equal $row.BalanceCheck ([decimal]0) "$($expect.ID) period $($row.Period) balance-sheet check failed"
    }
    $ProbabilitySum += $expect.Probability
    $PrintedWeighted += $expect.Probability * $expect.Final
}

if ((Get-DecimalAbsoluteValue ($ProbabilitySum - [decimal]1)) -gt [decimal]'0.000000001') {
    throw "Probability sum failed: $ProbabilitySum"
}
foreach ($expect in $Expected) {
    [decimal]$steps = $expect.Probability / [decimal]0.05
    if ($steps -ne [decimal]::Truncate($steps)) { throw "$($expect.ID) probability is not in a 0.05 step." }
}

[decimal]$R1Effect = $AfterR1Weighted - $OriginalWeighted
[decimal]$R2Effect = $CorrectedWeighted - $AfterR1Weighted
if ((Get-DecimalAbsoluteValue ($R1Effect - [decimal]'0.237525')) -gt [decimal]0.000001) { throw "R1 weighted effect failed: $R1Effect" }
if ((Get-DecimalAbsoluteValue ($R2Effect - [decimal]'1.283200')) -gt [decimal]0.000001) { throw "R2 weighted effect failed: $R2Effect" }

$ParsedJson = $JsonText | ConvertFrom-Json
Assert-Equal $ParsedJson.Count $Expected.Count 'JSON outcome count failed'
for ($i = 0; $i -lt $ParsedJson.Count; $i++) {
    $properties = @($ParsedJson[$i].PSObject.Properties.Name)
    Assert-Equal (($properties -join ',')) 'name,probability,fair_value' "JSON object $i schema failed"
    Assert-Equal $ParsedJson[$i].name $Expected[$i].Name "JSON object $i name failed"
    Assert-Equal ([decimal]$ParsedJson[$i].probability) $Expected[$i].Probability "JSON object $i probability failed"
    Assert-Equal ([decimal]$ParsedJson[$i].fair_value) $Expected[$i].Final "JSON object $i fair value failed"
}

"Known calculation: PV 100 at 10% for one year = {0:N12}" -f $KnownPV
"Outcomes recomputed={0}; probability sum={1:N9}; probabilities in 0.05 steps=True" -f $Corrected.Count,$ProbabilitySum
"R1 weighted effect={0:N6}; R2 weighted effect={1:N6}" -f $R1Effect,$R2Effect
"Unrounded DCF weighted value={0:N6}; printed-outcome weighted value={1:N4}; required display={2:N2}" -f $CorrectedWeighted,$PrintedWeighted,(Round-Cents $PrintedWeighted)
"JSON parsed=True; exact schema=True; table match=True"
foreach ($i in 0..($Expected.Count - 1)) {
    "{0}: DCF={1:N6}; table={2:N2}; terminal value={3:N3}; PV terminal={4:N3}; PV explicit={5:N3}; equity={6:N3}" -f $Expected[$i].ID,$Corrected[$i].PerShare,$Expected[$i].Final,$Corrected[$i].TerminalValue,$Corrected[$i].PVTerminal,$Corrected[$i].PVExplicit,$Corrected[$i].UnflooredEquity
}
