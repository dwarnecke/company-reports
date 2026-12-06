$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$basePaidMiles = [decimal]236
$reinforcedPaidMiles = [decimal]220
$fullChangePeriod = 8
$priorModel = @{ A=[decimal]1.2311; B=[decimal]-1.0307 }
$refuteValues = @{ A=[decimal]0.818298227; B=[decimal]-1.178854444; C=[decimal]-0.196662959; D=[decimal]0.033615086 }
$outcomeNames = @{ A='Differentiated Autonomy'; B='Competitive Autonomy'; C='Regional Freight'; D='Distressed Exit' }
$refuteTaxEffect = [decimal]0.000000305
$valuationTolerance = [decimal]0.000000001

# Use Model's engine and driver inputs. Refute's schedules and engine are not loaded.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$cut = $source.IndexOf('function Write-Row(')
if ($cut -lt 0) { throw 'Could not locate Model declarations.' }
. ([scriptblock]::Create($source.Substring(0,$cut)))

function Get-ReviewCreditCap([decimal]$RegularTax) {
    # USD millions, with no incremental tentative minimum tax in this model.
    $RegularTax - [decimal]0.25 * [Math]::Max([decimal]0, $RegularTax-[decimal]0.025)
}
if ((Get-ReviewCreditCap 1) -ne [decimal]0.75625 -or (Get-ReviewCreditCap ([decimal]0.01)) -ne [decimal]0.01) {
    throw 'Known statutory limit examples did not reproduce.'
}

$engine = ${function:Get-ScenarioValue}.ToString()
$explicitFormula = '$creditLimit * $federal'
$terminalFormula = '$creditLimit * ($tailTaxable - $nolUsed) * $fedRate'
foreach ($formula in $explicitFormula,$terminalFormula) {
    if ([regex]::Matches($engine,[regex]::Escape($formula)).Count -ne 1) { throw 'Unexpected original credit formula.' }
}
$engine = $engine.Replace($explicitFormula, '(Get-ReviewCreditCap $federal)')
$engine = $engine.Replace($terminalFormula, '(Get-ReviewCreditCap (($tailTaxable - $nolUsed) * $fedRate))')
Set-Item -Path Function:Get-ReviewedValue -Value ([scriptblock]::Create($engine))

$originalWeighted = [decimal]0
$beforeTaxWeighted = [decimal]0
$afterTaxWeighted = [decimal]0
$outcomes = @(foreach ($case in $cases) {
    $id = $case.ID
    $originalOperations = @(Get-OperatingRows $case)
    $original = Get-ScenarioValue $case $originalOperations $discountRate $debtShare $false
    if ($priorModel.ContainsKey($id) -and [decimal]::Round($original.Unfloored,4) -ne $priorModel[$id]) { throw "Model change log mismatch in $id." }
    if ($id -in 'A','B') {
        foreach ($i in 0..9) {
            $phase = [Math]::Min([decimal]1,[decimal]$i/($fullChangePeriod-1))
            $case.DaaSMiles[$i] = [decimal]$case.DaaSMiles[$i] * (1 + $phase*($reinforcedPaidMiles/$basePaidMiles-1))
        }
    }
    $operations = @(Get-OperatingRows $case)
    $before = Get-ScenarioValue $case $operations $discountRate $debtShare $false
    $final = Get-ReviewedValue $case $operations $discountRate $debtShare $false
    if ([Math]::Abs($final.Unfloored-$refuteValues[$id]) -gt $valuationTolerance) { throw "Refute value discrepancy in $id." }
    $originalWeighted += $case.Probability*$original.Value
    $beforeTaxWeighted += $case.Probability*$before.Value
    $afterTaxWeighted += $case.Probability*$final.Value
    $flows = [decimal]0
    $factor = [decimal]1
    foreach ($row in $final.Rows) {
        $factor *= 1+$discountRate
        $flows += ($row.NI+$row.DA-$row.Capex-$row.DeltaWC+$row.Borrowing)/$factor
    }
    $endInvestment = $longGrowth/$discountRate*$final.TerminalNOPAT
    $endFlow = $final.TerminalNI-(1-$debtShare)*$endInvestment
    $endPV = $endFlow/($discountRate-$longGrowth)/$factor
    $reconciled = ($flows+$endPV+$final.TaxTailPV+$netExcessAssets)/$dilutedShares
    if ([Math]::Abs($reconciled-$final.Unfloored) -gt $valuationTolerance) { throw "Cash flow reconciliation failed in $id." }
    [pscustomobject]@{ ID=$id; Name=$outcomeNames[$id]; Probability=$case.Probability; Value=$final.Value
        Original=$original.Unfloored; Before=$before.Unfloored; Unfloored=$final.Unfloored
        P1=$final.Rows[0].Flow; AnnualPV=$flows; RecurringPV=$endPV; FiniteTaxPV=$final.TaxTailPV
        Equity=$final.EquityValue; MatureMiles=$case.DaaSMiles[-1] }
})
$distressRecovery = $valuationLiquidity + $distressEquipmentProceeds + $distressIPProceeds - ($distressYear1Use+$distressYear2Use+$distressClosingTradeClaims+$distressLeaseSettlement+$distressExitCosts)
$distress = [Math]::Max([decimal]0,$distressRecovery)/(Get-CompoundFactor $discountRate $distressPeriods)/$dilutedShares
if ([Math]::Abs($distress-$refuteValues.D) -gt $valuationTolerance) { throw 'D recovery discrepancy.' }
$outcomes += [pscustomobject]@{ ID='D'; Name=$outcomeNames.D; Probability=$probD; Value=$distress }
$originalWeighted += $probD*$distress
$beforeTaxWeighted += $probD*$distress
$afterTaxWeighted += $probD*$distress
if ([Math]::Abs(($afterTaxWeighted-$beforeTaxWeighted)-$refuteTaxEffect) -gt $valuationTolerance) { throw 'R1 weighted effect discrepancy.' }

$compare = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\06-compare.md') -Raw
$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-refute.md') -Raw
$reinforce = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-reinforce.md') -Raw
foreach ($id in 'A','B','C') {
    if ($refute -notmatch "(?m)^\| R1 \| $id \|") { throw "R1 change log is missing $id." }
}
foreach ($id in 'A','B') {
    if ($reinforce -notmatch "(?m)^\| N5 \| $id \|") { throw "N5 change log is missing $id." }
}
if ($compare -match '(?m)^\| C\d+ \| Outside discrepancy \|[^\r\n]*\| Confirmed' -or
    $compare -notmatch '(?m)^\| No outside discrepancy adopted \|') { throw 'Compare applied-finding and change log check failed.' }
$sumProbability = [decimal]0
$weightedFromPrinted = [decimal]0
$jsonObjects = @(foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.Probability
    $cents = [decimal]::Round($outcome.Value,2)
    if (!$outcome.ID -or !$outcome.Name -or $probability -lt 0 -or $outcome.Value -lt 0) { throw 'Incomplete outcome.' }
    if (($probability -ge [decimal]0.10 -and $probability % [decimal]0.05 -ne 0) -or $probability % [decimal]0.01 -ne 0) { throw 'Invalid probability increment.' }
    $sumProbability += $probability
    $weightedFromPrinted += $probability*$cents
    $pattern = '(?m)^\| ' + $outcome.ID + ' \| ' + [regex]::Escape($outcome.Name) + ' \| ' +
        [regex]::Escape($probability.ToString('F2',$culture)) + ' \| \$' + [regex]::Escape($outcome.Value.ToString('F4',$culture)) + ' \|'
    if (![regex]::IsMatch($compare,$pattern)) { throw "Compare table discrepancy for $($outcome.ID)." }
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json $outcome.Name -Compress), $probability.ToString('F2',$culture), $cents.ToString('F2',$culture)
})
if ([Math]::Abs($sumProbability-1) -gt $valuationTolerance) { throw 'Probabilities do not sum to one.' }
if ([decimal]::Round($weightedFromPrinted,2) -ne [decimal]::Round($afterTaxWeighted,2)) { throw 'Weighted value differs using printed inputs.' }

$json = "[`n"+($jsonObjects -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $entry = $parsed[$i]; $outcome = $outcomes[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $entry.name -cne $outcome.Name -or [decimal]$entry.probability -ne $outcome.Probability -or
        [decimal]$entry.fair_value -ne [decimal]::Round($outcome.Value,2)) { throw 'JSON fields differ from final outcome table.' }
}

$outcomes[0..2] | Format-List
Write-Output "D undiscounted recovery=$distressRecovery; PV/share=$distress"
Write-Output "N5 effect=$($beforeTaxWeighted-$originalWeighted); R1 effect=$($afterTaxWeighted-$beforeTaxWeighted)"
Write-Output "Model=$originalWeighted; Reinforce=$beforeTaxWeighted; Refute=$afterTaxWeighted; weighted from printed=$weightedFromPrinted; probability total=$sumProbability"
Write-Output $json
