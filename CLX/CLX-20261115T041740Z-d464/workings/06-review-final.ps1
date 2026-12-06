$ErrorActionPreference = 'Stop'

# CLX Stage 06 Review.
# Money is USD millions except per-share values; rates and probabilities are decimals.
# This independently rebuilds the refute-stage terminal correction from the original
# driver-generated model schedules. It does not call the refute-stage valuation function.

function Review-Pow([decimal]$Base, [int]$Exponent) {
    $answer = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $answer *= $Base } }
    return $answer
}

Write-Output 'KNOWN DECIMAL TEST'
Write-Output ('1.5 + 2.5 = {0}' -f ([decimal]1.5 + [decimal]2.5))

# Original model inputs and schedules, suppressed while loading.
. .\03-model-dcf.ps1 *> $null

$reviewTargets = @{
    O1 = [decimal]'112.40876165512450201523836123'
    O2 = [decimal]'82.99993165850883538688132493'
    O3 = [decimal]'45.139431947651617897085092536'
    O4 = [decimal]'29.946142471890703752683030054'
    O5 = [decimal]0
}

$reviewRows = @()
foreach ($result in $modelResults) {
    $outcome = $result.Outcome
    $last = $result.BaseModel.Rows[-1]
    [decimal]$pvExplicit = 0
    foreach ($row in $result.BaseModel.Rows) {
        $pvExplicit += $row.OwnerCash / (Review-Pow ([decimal]1 + $r) $row.T)
    }

    # Rebuild period 11 from period 10 and the outcome's terminal drivers.
    $g = [decimal]$outcome.TerminalG
    $revenue11 = $last.Revenue * ([decimal]1 + $g)
    $nopat11 = $revenue11 * $last.AdjustedEBITMargin * ([decimal]1 - $outcome.TaxRate)
    $nci11 = $revenue11 * [decimal]0.0015
    $netInvestment11 = if ($g -eq 0) { [decimal]0 } else { $nopat11 * $g / $outcome.TerminalRONIC }
    $netBorrowing11 = $L * $netInvestment11
    $nopat12 = $nopat11 * ([decimal]1 + $g)
    $correctRonicCheck = if ($netInvestment11 -eq 0) { [decimal]0 } else { ($nopat12 - $nopat11) / $netInvestment11 }

    # Core owner cash excludes after-tax interest and includes the owners' share
    # of reinvestment. Debt service is valued with its own debt recursion.
    $coreOwnerCash11 = $nopat11 - $nci11 - ([decimal]1 - $L) * $netInvestment11
    $afterTaxInterestRate = $last.InterestRate * ([decimal]1 - $outcome.TaxRate)
    $terminalValue = $coreOwnerCash11 / ($r - $g) - $afterTaxInterestRate * (
        $last.Debt / $r + $netBorrowing11 / ($r * ($r - $g))
    )
    $pvTerminal = $terminalValue / (Review-Pow ([decimal]1 + $r) 10)
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets
    $perShare = $equityValue / $dilutedShares
    $target = $reviewTargets[$outcome.ID]

    # Check the timing schedule and owner-cash bridge again for each period.
    [decimal]$maxBridgeError = 0
    [decimal]$maxTimingError = 0
    foreach ($row in $result.BaseModel.Rows) {
        $bridge = $row.NetIncomeCommon + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        $bridgeError = [math]::Abs([double]($bridge - $row.OwnerCash))
        if ([decimal]$bridgeError -gt $maxBridgeError) { $maxBridgeError = [decimal]$bridgeError }
        $expectedDate = $valuationDate.AddYears($row.T).ToString('yyyy-MM-dd')
        if ($expectedDate -ne $row.EndDate) { $maxTimingError = 1 }
    }

    $reviewRows += [pscustomobject]@{
        ID = $outcome.ID
        Name = $outcome.Name
        Probability = $outcome.Probability
        Before = $result.BaseValue.PerShare
        Recomputed = $perShare
        RefuteTarget = $target
        Difference = $perShare - $target
        PVExplicit = $pvExplicit
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        EquityValue = $equityValue
        Debt10 = $last.Debt
        NOPAT11 = $nopat11
        NOPAT12 = $nopat12
        NetInvestment11 = $netInvestment11
        NetBorrowing11 = $netBorrowing11
        CorrectRonicCheck = $correctRonicCheck
        MaxBridgeError = $maxBridgeError
        TimingError = $maxTimingError
    }
}

# Financing Break is event-valued at the common-equity floor.
$reviewRows += [pscustomobject]@{
    ID='O5'; Name='Financing Break'; Probability=[decimal]0.03
    Before=[decimal]0; Recomputed=[decimal]0; RefuteTarget=$reviewTargets.O5; Difference=[decimal]0
    PVExplicit=[decimal]0; TerminalValue=[decimal]0; PVTerminal=[decimal]0; EquityValue=[decimal]0
    Debt10=[decimal]0; NOPAT11=[decimal]0; NOPAT12=[decimal]0; NetInvestment11=[decimal]0; NetBorrowing11=[decimal]0; CorrectRonicCheck=[decimal]0
    MaxBridgeError=[decimal]0; TimingError=[decimal]0
}

[decimal]$probabilitySum = 0
[decimal]$weightedBefore = 0
[decimal]$weightedExact = 0
[decimal]$weightedTable = 0
foreach ($row in $reviewRows) {
    $probabilitySum += $row.Probability
    $weightedBefore += $row.Probability * $row.Before
    $weightedExact += $row.Probability * $row.Recomputed
    $weightedTable += $row.Probability * [decimal]::Round($row.Recomputed, 2)
}

# Validate the exact final JSON payload and its agreement with the rounded table.
$jsonText = @'
[
  {"name": "Health-led Renewal", "probability": 0.25, "fair_value": 112.41},
  {"name": "Managed Repair", "probability": 0.45, "fair_value": 83.00},
  {"name": "Brand Erosion", "probability": 0.18, "fair_value": 45.14},
  {"name": "Acquisition Strain", "probability": 0.09, "fair_value": 29.95},
  {"name": "Financing Break", "probability": 0.03, "fair_value": 0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
$jsonValid = $json.Count -eq 5
for ($i=0; $i -lt $json.Count; $i++) {
    $properties = @($json[$i].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') { $jsonValid = $false }
    $row = $reviewRows[$i]
    if ($json[$i].name -ne $row.Name) { $jsonValid = $false }
    if ([decimal]$json[$i].probability -ne $row.Probability) { $jsonValid = $false }
    if ([decimal]$json[$i].fair_value -ne [decimal]::Round($row.Recomputed,2)) { $jsonValid = $false }
}

Write-Output "`nRECOMPUTED CHANGED OUTCOMES"
$reviewRows | Where-Object ID -in @('O1','O2','O3') | Select-Object ID,Before,PVExplicit,TerminalValue,PVTerminal,EquityValue,Recomputed,RefuteTarget,Difference | Format-Table -AutoSize | Out-String | Write-Output
foreach ($row in ($reviewRows | Where-Object ID -in @('O1','O2','O3'))) {
    Write-Output ('{0}: before={1}; explicitPV={2}; TV10={3}; terminalPV={4}; equity={5}; recomputed={6}; target={7}; difference={8}' -f $row.ID,$row.Before,$row.PVExplicit,$row.TerminalValue,$row.PVTerminal,$row.EquityValue,$row.Recomputed,$row.RefuteTarget,$row.Difference)
}

Write-Output "`nUNCHANGED OUTCOMES CHECK"
$reviewRows | Where-Object ID -in @('O4','O5') | Select-Object ID,Recomputed,RefuteTarget,Difference | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nDRIVER AND IDENTITY CHECKS"
$reviewRows | Select-Object ID,Debt10,NetInvestment11,NetBorrowing11,MaxBridgeError,TimingError | Format-Table -AutoSize | Out-String | Write-Output
$reviewRows | Select-Object ID,NOPAT11,NOPAT12,NetInvestment11,CorrectRonicCheck | Format-Table -AutoSize | Out-String | Write-Output
foreach ($row in ($reviewRows | Where-Object ID -in @('O1','O2','O3'))) {
    Write-Output ('R2 timing check {0}: (NOPAT12-NOPAT11)/investment11={1}' -f $row.ID,$row.CorrectRonicCheck)
}
Write-Output ('Probability sum={0}; difference from 1={1}' -f $probabilitySum,($probabilitySum-[decimal]1))
Write-Output ('Weighted before={0}; weighted after={1}; R1 effect={2}' -f $weightedBefore,$weightedExact,($weightedExact-$weightedBefore))
Write-Output ('Weighted exact={0}; rounded to cents={1}' -f $weightedExact,[decimal]::Round($weightedExact,2))
Write-Output ('Weighted from displayed outcome cents={0}; rounded to cents={1}' -f $weightedTable,[decimal]::Round($weightedTable,2))
Write-Output ('JSON parses and matches table={0}' -f $jsonValid)
Write-Output "`nFINAL JSON"
Write-Output $jsonText
