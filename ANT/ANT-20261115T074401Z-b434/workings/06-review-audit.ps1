$ErrorActionPreference = 'Stop'

# Stage 06 final review for Anthropic, PBC (ANT).
# Monetary amounts are USD millions and share counts are millions.
# This script reloads the corrected stage-04 driver engine, then independently
# rebuilds each valuation from the generated owner-cash rows and timing.

. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Review-Assert {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) { throw $Message }
}

function Review-Abs([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Review-Round([decimal]$Value, [int]$Digits) {
    return [math]::Round($Value, $Digits, [MidpointRounding]::AwayFromZero)
}

# Required calculation smoke tests.
Review-Assert (((D '8') + (D '5')) -eq (D '13')) 'Decimal addition smoke test failed.'
[decimal]$SmokeFactor = 1
1..3 | ForEach-Object { $SmokeFactor *= (1 + (D '0.10')) }
Review-Assert ($SmokeFactor -eq (D '1.331')) 'Repeated-decimal factor smoke test failed.'
Write-Output ('TEST|8+5={0}|1.10^3={1}' -f ((D '8')+(D '5')),$SmokeFactor)

# Re-derive the baseline items touched by R1 and R2 from the filing inputs.
[decimal]$FiledCashAndInvestments = D '131845'
[decimal]$FiledProFormaCashAndInvestments = D '212684'
[decimal]$MinimumOperatingCash = D '70700'
[decimal]$ReviewedPreOfferingExcess = $FiledCashAndInvestments-$MinimumOperatingCash
[decimal]$ReviewedOfferingCash = $FiledProFormaCashAndInvestments-$FiledCashAndInvestments
[decimal]$ReviewedPostOfferingExcess = $FiledProFormaCashAndInvestments-$MinimumOperatingCash
[decimal]$ReviewedCatchupSbc = D '14200'
Review-Assert ($ReviewedPreOfferingExcess -eq $ActualExcessAssets) 'R1 pre-offering excess-assets baseline does not reproduce.'
Review-Assert ($ReviewedOfferingCash -eq $OfferingNetCashIncrease) 'R1 offering-cash increment does not reproduce.'
Review-Assert ($ReviewedPostOfferingExcess -eq $CorrectedExcessAssets) 'R1 corrected excess assets do not reproduce.'
Review-Assert ($ReviewedCatchupSbc -eq $IpoSbcCatchup) 'R2 catch-up SBC input does not reproduce.'
Write-Output ('BASELINE|pre_offering_excess={0:F3}|offering_cash={1:F3}|post_offering_excess={2:F3}|ipo_sbc={3:F3}' -f $ReviewedPreOfferingExcess,$ReviewedOfferingCash,$ReviewedPostOfferingExcess,$ReviewedCatchupSbc)

# Independently revalue one outcome from the driver-generated owner-cash rows.
# The terminal receipt is rebuilt from terminal owner cash, r and g rather than
# accepting the engine's stored PV. O4 has no terminal receipt or common recovery.
function Review-Revalue {
    param($Valuation)
    [decimal]$Factor = 1
    [decimal]$PvFlows = 0
    foreach ($Row in $Valuation.Rows) {
        $Factor *= (1+$R)
        $PvFlows += $Row.OwnerCash/$Factor
    }
    [decimal]$PvTerminal = 0
    if ($null -ne $Valuation.Terminal) {
        [decimal]$TerminalValue = $Valuation.Terminal.OwnerCash/($R-$G)
        $PvTerminal = $TerminalValue/$Factor
    }
    [decimal]$Unfloored = $CorrectedExcessAssets+$PvFlows+$PvTerminal
    [decimal]$Equity = if ($Unfloored -gt 0) { $Unfloored } else { 0 }
    return [pscustomobject]@{
        Id=$Valuation.Id; PvFlows=$PvFlows; PvTerminal=$PvTerminal;
        Unfloored=$Unfloored; Equity=$Equity; PerShare=$Equity/$Shares
    }
}

$Reviewed = @()
foreach ($Valuation in $Final) {
    $Audit = Review-Revalue -Valuation $Valuation
    Review-Assert ((Review-Abs ($Audit.PvFlows-$Valuation.PvFlows)) -lt (D '0.000001')) ("PV cash-flow mismatch for {0}." -f $Valuation.Id)
    Review-Assert ((Review-Abs ($Audit.PvTerminal-$Valuation.PvTerminal)) -lt (D '0.000001')) ("Terminal-value mismatch for {0}." -f $Valuation.Id)
    Review-Assert ((Review-Abs ($Audit.PerShare-$Valuation.PerShare)) -lt (D '0.000000001')) ("Per-share mismatch for {0}." -f $Valuation.Id)
    $Reviewed += $Audit
    Write-Output ('REVIEW_VALUE|{0}|pv_flows={1:F6}|pv_terminal={2:F6}|unfloored={3:F6}|per_share={4:F9}' -f $Audit.Id,$Audit.PvFlows,$Audit.PvTerminal,$Audit.Unfloored,$Audit.PerShare)
}

# Rebuild R3's period-aligned gross payments and principal amortization.
[decimal[]]$ReviewedGrossPayments = @(
    ((D '121')*46/92 + (D '438')*319/365),
    ((D '438')*46/365 + (D '422')*319/365),
    ((D '422')*46/365 + (D '406')*319/365)
)
[decimal]$ReviewedDebt = $OpeningDebt
for ($i=0; $i -lt 3; $i++) {
    [decimal]$Interest = $ReviewedDebt*$DebtRate
    [decimal]$Principal = $ReviewedGrossPayments[$i]-$Interest
    if ($Principal -gt $ReviewedDebt) { $Principal=$ReviewedDebt }
    $ReviewedDebt -= $Principal
    $O4Row = $Final[3].Rows[$i]
    Review-Assert ((Review-Abs ((-$Principal)-$O4Row.NetBorrowing)) -lt (D '0.000001')) ("R3 net-borrowing mismatch in period {0}." -f ($i+1))
    Review-Assert ((Review-Abs ($ReviewedDebt-$O4Row.Debt)) -lt (D '0.000001')) ("R3 closing-debt mismatch in period {0}." -f ($i+1))
    Write-Output ('R3_DEBT|period={0}|gross={1:F6}|interest={2:F6}|principal={3:F6}|closing_debt={4:F6}' -f ($i+1),$ReviewedGrossPayments[$i],$Interest,$Principal,$ReviewedDebt)
}

# Reproduce every applied finding's per-outcome and weighted effect.
$AppliedSets = @(
    [pscustomobject]@{ Id='R1'; Before=$Base; After=$R1 },
    [pscustomobject]@{ Id='R2'; Before=$R1; After=$R12 },
    [pscustomobject]@{ Id='R3'; Before=$R12; After=$Final }
)
foreach ($Finding in $AppliedSets) {
    [decimal]$WeightedEffect = 0
    for ($i=0; $i -lt $Final.Count; $i++) {
        [decimal]$Effect = $Finding.After[$i].PerShare-$Finding.Before[$i].PerShare
        $WeightedEffect += $Final[$i].Probability*$Effect
        Write-Output ('APPLIED_EFFECT|{0}|{1}|{2:F9}' -f $Finding.Id,$Final[$i].Id,$Effect)
    }
    Write-Output ('APPLIED_EFFECT|{0}|weighted|{1:F9}' -f $Finding.Id,$WeightedEffect)
}
Write-Output 'APPLIED_EFFECT|R4|O1/O2/O3/O4/weighted|0.000000000'

# Validate the last saved outcome table (stage 05) against the reviewed engine.
$CompareText = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md')
$TableRows = @{}
foreach ($Line in $CompareText) {
    if ($Line -match '^\| (O[1-4]) \| ([^|]+?) \| ([0-9]+)% \| \*\*\$([0-9.]+)\*\* \|$') {
        $TableRows[$Matches[1]] = [pscustomobject]@{
            Name=$Matches[2].Trim(); Probability=(D $Matches[3])/100; Value=D $Matches[4]
        }
    }
}
Review-Assert ($TableRows.Count -eq 4) 'The final stage-05 outcome table does not contain exactly four outcomes.'
[decimal]$ProbabilityTotal = 0
[decimal]$WeightedExact = 0
for ($i=0; $i -lt $Final.Count; $i++) {
    $Scenario = $Scenarios[$i]
    $Saved = $TableRows[$Scenario.Id]
    Review-Assert ($null -ne $Saved) ("Missing saved outcome {0}." -f $Scenario.Id)
    Review-Assert ($Saved.Name -eq $Scenario.Name) ("Name mismatch for {0}." -f $Scenario.Id)
    Review-Assert ($Saved.Probability -eq $Scenario.Probability) ("Probability mismatch for {0}." -f $Scenario.Id)
    Review-Assert ($Saved.Value -eq (Review-Round $Final[$i].PerShare 4)) ("Saved per-share value mismatch for {0}." -f $Scenario.Id)
    $ProbabilityTotal += $Scenario.Probability
    $WeightedExact += $Scenario.Probability*$Final[$i].PerShare
}
Review-Assert ((Review-Abs ($ProbabilityTotal-(D '1'))) -le (D '0.000000001')) 'Outcome probabilities do not total one within tolerance.'
Review-Assert ((Review-Round $WeightedExact 4) -eq (D '40.3743')) 'Saved weighted value does not reproduce to four decimals.'

# Validate each refute change-log transition to its displayed four decimals.
$ExpectedTransitions = @(
    @('R1','O1',$Base[0].PerShare,$R1[0].PerShare), @('R1','O2',$Base[1].PerShare,$R1[1].PerShare),
    @('R1','O3',$Base[2].PerShare,$R1[2].PerShare), @('R1','O4',$Base[3].PerShare,$R1[3].PerShare),
    @('R2','O1',$R1[0].PerShare,$R12[0].PerShare), @('R2','O2',$R1[1].PerShare,$R12[1].PerShare),
    @('R2','O3',$R1[2].PerShare,$R12[2].PerShare), @('R2','O4',$R1[3].PerShare,$R12[3].PerShare),
    @('R3','O4',$R12[3].PerShare,$Final[3].PerShare), @('R4','O4',$Final[3].PerShare,$Final[3].PerShare)
)
$RefuteText = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach ($Transition in $ExpectedTransitions) {
    [string]$FindingId=$Transition[0]; [string]$OutcomeId=$Transition[1]
    [string]$Before=(Review-Round ([decimal]$Transition[2]) 4).ToString('F4',[Globalization.CultureInfo]::InvariantCulture)
    [string]$After=(Review-Round ([decimal]$Transition[3]) 4).ToString('F4',[Globalization.CultureInfo]::InvariantCulture)
    $Pattern='\| '+$FindingId+' \| '+$OutcomeId+' \| [^|]+ \| \$'+[regex]::Escape($Before)+' [^$]+\$'+[regex]::Escape($After)
    Review-Assert ([regex]::IsMatch($RefuteText,$Pattern)) ("Missing or inconsistent change-log row for {0}/{1}." -f $FindingId,$OutcomeId)
}

# Construct and parse the exact final JSON form required by the review stage.
$JsonText = @'
[
  {"name": "Agent Standard", "probability": 0.30, "fair_value": 90.67},
  {"name": "Multi-Model Utility", "probability": 0.45, "fair_value": 27.68},
  {"name": "Capacity Overhang", "probability": 0.20, "fair_value": 3.08},
  {"name": "Funding Restructuring", "probability": 0.05, "fair_value": 1.98}
]
'@
$JsonRows = ConvertFrom-Json $JsonText
Review-Assert ($JsonRows.Count -eq 4) 'Final JSON does not contain exactly four outcomes.'
for ($i=0; $i -lt $JsonRows.Count; $i++) {
    $Keys=@($JsonRows[$i].PSObject.Properties.Name)
    Review-Assert ($Keys.Count -eq 3) ("JSON outcome {0} does not have exactly three fields." -f ($i+1))
    Review-Assert (($Keys -join ',') -eq 'name,probability,fair_value') ("JSON field form is wrong for outcome {0}." -f ($i+1))
    Review-Assert ($JsonRows[$i].name -eq $Scenarios[$i].Name) ("JSON name mismatch for {0}." -f $Scenarios[$i].Id)
    Review-Assert ([decimal]$JsonRows[$i].probability -eq $Scenarios[$i].Probability) ("JSON probability mismatch for {0}." -f $Scenarios[$i].Id)
    Review-Assert ([decimal]$JsonRows[$i].fair_value -eq (Review-Round $Final[$i].PerShare 2)) ("JSON fair value mismatch for {0}." -f $Scenarios[$i].Id)
}
[decimal]$WeightedFromJson = 0
foreach ($Row in $JsonRows) { $WeightedFromJson += [decimal]$Row.probability*[decimal]$Row.fair_value }
Review-Assert ((Review-Round $WeightedFromJson 2) -eq (Review-Round $WeightedExact 2)) 'JSON/table weighted value and exact-model weighted value differ at the cent.'
Write-Output ('FINAL_CHECK|probability={0:F12}|weighted_exact={1:F9}|weighted_json_rows={2:F9}|weighted_to_cent={3:F2}|json=valid' -f $ProbabilityTotal,$WeightedExact,$WeightedFromJson,(Review-Round $WeightedExact 2))
Write-Output 'SCHEDULES_REPRINTED|none; no reviewed schedule changed'
