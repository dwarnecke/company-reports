# Caterpillar Stage 06 review: final recomputation, table and JSON checks
# All monetary values are USD millions except per-share values.

$ErrorActionPreference = 'Stop'

# Import the Refute-stage independent model function and the disclosed Stage 03
# driver arrays while suppressing the earlier stage's printed report.
$null = . .\04-refute-recompute.ps1

function Assert-Review {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw "Review assertion failed: $Message" }
    "PASS | $Message"
}

function Absolute-Decimal {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

"Decimal sanity: {0}" -f ((D '.1') + (D '.2'))

# Values printed by Stage 04 after applying R1. These are comparison values,
# not calculation inputs. Each operating outcome is recalculated below from
# the disclosed segment drivers and statement formulas.
$Stage04Values = @{
    O1 = D '484.323195'
    O2 = D '578.954488'
    O3 = D '391.930560'
    O4 = D '218.436608'
    O5 = D '279.511889'
    O6 = D '0'
}
$Stage03Values = @{
    O1 = D '469.097102'
    O2 = D '558.990830'
    O3 = D '382.962269'
    O4 = D '213.678994'
    O5 = D '270.444148'
    O6 = D '0'
}

# Re-opened-source checks for applied finding R1. The September 2026 filing
# reports nearly all leased-equipment purchases in Financial Products. The
# debt allocation below is after the filing's intercompany debt elimination.
[decimal]$ConsolidatedLeasePurchases = 1214
[decimal]$FpLeasePurchases = 1207
[decimal]$ConsolidatedDisposalProceeds = 773
[decimal]$FpDisposalProceeds = 725
[decimal]$MpeExternalDebt = 10650
[decimal]$FpExternalDebt = 34551
[decimal]$ConsolidatedDebt = 45201
Assert-Review (($FpLeasePurchases / $ConsolidatedLeasePurchases) -gt (D '.99')) `
    'R1 source: Financial Products made more than 99% of leased-equipment purchases'
Assert-Review (($FpDisposalProceeds / $ConsolidatedDisposalProceeds) -gt (D '.93')) `
    'R1 source: Financial Products generated more than 93% of consolidated disposal proceeds'
Assert-Review (($MpeExternalDebt + $FpExternalDebt) -eq $ConsolidatedDebt) `
    'external MP&E and Financial Products debt add to consolidated debt after eliminations'

# Recompute every Refute-changed operating outcome from the segment drivers.
$Review = @{}
[decimal]$ProbabilityTotal = 0
[decimal]$WeightedExact = 0
[decimal]$WeightedRounded = 0
foreach ($o in $Outcomes) {
    $original = Invoke-IndependentModel -O $o -Rate $R
    $reviewed = Invoke-IndependentModel -O $o -Rate $R -CorrectLeaseFunding $true
    $reviewEffect = $reviewed.PerShare - $original.PerShare
    $stageEffect = $Stage04Values[$o.Id] - $Stage03Values[$o.Id]
    $endDatesOk = $reviewed.Rows.Count -eq 10 -and `
        $reviewed.Rows[0].EndDate -eq '2027-11-14' -and `
        $reviewed.Rows[-1].EndDate -eq '2036-11-14'

    Assert-Review ((Absolute-Decimal ($original.PerShare - $Stage03Values[$o.Id])) -lt (D '.000001')) `
        ("{0} original value reproduces Stage 03" -f $o.Id)
    Assert-Review ((Absolute-Decimal ($reviewed.PerShare - $Stage04Values[$o.Id])) -lt (D '.000001')) `
        ("{0} corrected value reproduces Stage 04" -f $o.Id)
    Assert-Review ((Absolute-Decimal ($reviewEffect - $stageEffect)) -lt (D '.000001')) `
        ("{0} R1 signed effect reproduces" -f $o.Id)
    Assert-Review $endDatesOk ("{0} contains ten correctly dated annual periods" -f $o.Id)
    Assert-Review ($reviewed.MaxBalanceError -lt (D '.000001')) `
        ("{0} operating and financing invested capital balance" -f $o.Id)

    $Review[$o.Id] = [pscustomobject]@{
        Id = $o.Id; Name = $o.Name; Probability = $o.Probability
        Original = $original.PerShare; Reviewed = $reviewed.PerShare
        Effect = $reviewEffect; PVExplicit = $reviewed.PVExplicit
        PVTerminal = $reviewed.PVTerminal; TerminalValue = $reviewed.TerminalValue
        Period10Revenue = $reviewed.Rows[-1].Revenue
        Period10OwnerCash = $reviewed.Rows[-1].OwnerCash
        DiscountFactor10 = $reviewed.Rows[-1].DiscountFactor
    }
    $ProbabilityTotal += $o.Probability
    $WeightedExact += $o.Probability * $reviewed.PerShare
    $WeightedRounded += $o.Probability * [math]::Round($reviewed.PerShare,2,[MidpointRounding]::AwayFromZero)
}

# Recompute O6, which was unchanged, to validate the final table and equity floor.
[decimal]$FundingReceipt1 = -1800
[decimal]$FundingReceipt2 = -2500
[decimal]$FundingDf1 = 1 + $R
[decimal]$FundingDf2 = $FundingDf1 * (1 + $R)
[decimal]$FundingPv = $FundingReceipt1 / $FundingDf1 + $FundingReceipt2 / $FundingDf2
[decimal]$FundingUnfloored = $FundingPv / $Shares
[decimal]$FundingFloored = if ($FundingUnfloored -lt 0) { 0 } else { $FundingUnfloored }
Assert-Review ($FundingUnfloored -lt 0) 'O6 unfloored equity value is negative'
Assert-Review ($FundingFloored -eq $Stage04Values.O6) 'O6 final value correctly applies the zero floor'
$Review.O6 = [pscustomobject]@{
    Id = 'O6'; Name = 'Funding break'; Probability = D '.01'
    Original = D '0'; Reviewed = $FundingFloored; Effect = D '0'
    PVExplicit = $FundingPv; PVTerminal = D '0'; TerminalValue = D '0'
    Period10Revenue = D '0'; Period10OwnerCash = D '0'; DiscountFactor10 = D '0'
}
$ProbabilityTotal += D '.01'
$WeightedExact += (D '.01') * $FundingFloored
$WeightedRounded += (D '.01') * $FundingFloored

Assert-Review ((Absolute-Decimal ($ProbabilityTotal - (D '1'))) -le (D '.000000001')) `
    'probabilities sum to one within 1e-9'
Assert-Review ((Absolute-Decimal ($WeightedExact - (D '430.502241'))) -lt (D '.000001')) `
    'exact weighted value reproduces Stage 04'
Assert-Review ([math]::Round($WeightedExact,2,[MidpointRounding]::AwayFromZero) -eq (D '430.50')) `
    'exact weighted value rounds to $430.50'
Assert-Review ([math]::Round($WeightedRounded,2,[MidpointRounding]::AwayFromZero) -eq (D '430.50')) `
    'weighted value from table-rounded values also rounds to $430.50'

# The Refute change log must contain every outcome changed by R1. Compare says
# explicitly that no discrepancy was adopted, so it contributes no changes.
$RefuteText = Get-Content -LiteralPath ..\04-refute.md -Raw
$CompareText = Get-Content -LiteralPath ..\05-compare.md -Raw
foreach ($id in 'O1','O2','O3','O4','O5') {
    Assert-Review ($RefuteText.Contains("| R1 | $id |")) `
        ("Refute change log contains {0}" -f $id)
}
Assert-Review ($CompareText.Contains('No Compare-stage discrepancy was adopted')) `
    'Compare records no adopted discrepancy or model change'

# Validate the exact final JSON shape and contents. The final response repeats
# this array verbatim, with fair values formatted to cents.
$FinalJson = @'
[
  {"name": "Power-led expansion", "probability": 0.36, "fair_value": 484.32},
  {"name": "Synchronized buildout", "probability": 0.20, "fair_value": 578.95},
  {"name": "Machine-cycle reset", "probability": 0.25, "fair_value": 391.93},
  {"name": "Capacity overhang", "probability": 0.13, "fair_value": 218.44},
  {"name": "Aftermarket erosion", "probability": 0.05, "fair_value": 279.51},
  {"name": "Funding break", "probability": 0.01, "fair_value": 0.00}
]
'@
$Parsed = $FinalJson | ConvertFrom-Json
Assert-Review ($Parsed.Count -eq 6) 'JSON parses and contains exactly six outcomes'
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $properties = @($Parsed[$i].PSObject.Properties.Name)
    Assert-Review (($properties -join ',') -eq 'name,probability,fair_value') `
        ("JSON row {0} has exactly the required fields" -f ($i + 1))
}
$FinalOrder = 'O1','O2','O3','O4','O5','O6'
for ($i = 0; $i -lt $FinalOrder.Count; $i++) {
    $id = $FinalOrder[$i]
    $expectedRounded = [math]::Round($Review[$id].Reviewed,2,[MidpointRounding]::AwayFromZero)
    Assert-Review ($Parsed[$i].name -eq $Review[$id].Name) ("JSON {0} name matches table" -f $id)
    Assert-Review ([decimal]$Parsed[$i].probability -eq $Review[$id].Probability) `
        ("JSON {0} probability matches table" -f $id)
    Assert-Review ([decimal]$Parsed[$i].fair_value -eq $expectedRounded) `
        ("JSON {0} fair value matches table" -f $id)
}

""
"Outcome | Period-10 revenue | Period-10 owner cash | DF10 | PV explicit | Terminal value | PV terminal | reviewed/share"
foreach ($id in 'O1','O2','O3','O4','O5') {
    $x = $Review[$id]
    "{0} | {1:N3} | {2:N3} | {3:N9} | {4:N3} | {5:N3} | {6:N3} | {7:N6}" -f `
        $id,$x.Period10Revenue,$x.Period10OwnerCash,$x.DiscountFactor10,$x.PVExplicit,$x.TerminalValue,$x.PVTerminal,$x.Reviewed
}
"O6 | funding PV {0:N6} | unfloored/share {1:N6} | floored/share {2:N6}" -f `
    $FundingPv,$FundingUnfloored,$FundingFloored
"Probability total: {0:N9}" -f $ProbabilityTotal
"Weighted exact: {0:N9}" -f $WeightedExact
"Weighted from rounded table values: {0:N9}" -f $WeightedRounded
