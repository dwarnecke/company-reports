Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NVIDIA Stage 06 review. All monetary inputs are USD millions; shares are
# millions. Re-use the complete driver arrays and DCF engine from Stage 04,
# then independently rebuild every material subtotal from the returned rows.

[decimal]$Known = [decimal]7 / [decimal]2
if ($Known -ne [decimal]3.5) { throw 'Decimal arithmetic sanity test failed.' }

# Import the full five-outcome driver register and engine without treating its
# earlier printed output as evidence for this review.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$ValuationDate = [datetime]'2026-11-12'
$Names = [ordered]@{
    O1 = 'Platform Expansion'
    O2 = 'Merchant Leadership'
    O3 = 'Custom Migration'
    O4 = 'Capital Unwind'
    O5 = 'Succession Breakdown'
}
$ReportedBefore = [ordered]@{
    O1 = [decimal]354.74
    O2 = [decimal]156.15
    O3 = [decimal]56.41
    O4 = [decimal]10.92
    O5 = [decimal]37.96
}
$ReportedAfter = [ordered]@{
    O1 = [decimal]351.92
    O2 = [decimal]155.04
    O3 = [decimal]55.82
    O4 = [decimal]10.58
    O5 = [decimal]37.54
}
$ReportedEffect = [ordered]@{
    O1 = [decimal]-2.82
    O2 = [decimal]-1.11
    O3 = [decimal]-0.59
    O4 = [decimal]-0.35
    O5 = [decimal]-0.42
}

function Round-Cents([decimal]$Value) {
    return [math]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Abs-Decimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

Write-Output ("TEST|7/2={0}" -f $Known)
Write-Output ("DATES|valuation={0:yyyy-MM-dd}|P1={1:yyyy-MM-dd}|P10={2:yyyy-MM-dd}" -f
    $ValuationDate,$ValuationDate.AddYears(1),$ValuationDate.AddYears(10))

# Re-derive the baseline touched by R1 directly from the filed balance-sheet
# inputs, independent of the DCF output.
[decimal]$ReviewFloor = [decimal]1
foreach ($h in $NWCHistory) {
    [decimal]$ReviewNWC = $h.AR + $h.Inventory + $h.Prepaids - $h.AP - $h.Accrued
    [decimal]$ReviewRatio = $ReviewNWC / $h.Revenue
    if ($ReviewRatio -lt $ReviewFloor) { $ReviewFloor = $ReviewRatio }
    Write-Output ("BASELINE_NWC|{0}|NWC={1}|revenue={2}|ratio={3}" -f
        $h.Year,$ReviewNWC,$h.Revenue,$ReviewRatio)
}
[decimal]$ReviewLatestNWC = [decimal]63059 + [decimal]31575 + [decimal]3409 - [decimal]15059 - [decimal]26960
[decimal]$ReviewTTMRevenue = [decimal]215938 + [decimal]177837 - [decimal]90805
[decimal]$ReviewLatestRatio = $ReviewLatestNWC / $ReviewTTMRevenue
if ($ReviewFloor -ne $NWCFloor) { throw 'Re-derived NWC floor differs from Stage 04 engine.' }
Write-Output ("BASELINE_NWC|July2026|NWC={0}|TTMRevenue={1}|ratio={2}|floor={3}" -f
    $ReviewLatestNWC,$ReviewTTMRevenue,$ReviewLatestRatio,$ReviewFloor)

[decimal]$ReviewProbability = 0
[decimal]$WeightedExact = 0
[decimal]$WeightedDisplayed = 0
[decimal]$WeightedBaseExact = 0
$ReviewRows = [System.Collections.Generic.List[object]]::new()

foreach ($s in $Scenarios) {
    $Base = Dcf $s $false
    $Corrected = Dcf $s $true

    # Rebuild segment revenue from the outcome's two segment drivers.
    [decimal]$CRev = $s.CP1
    [decimal]$GRev = $s.GP1
    [decimal]$MaxRevenueDifference = 0
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $CRev *= 1 + [decimal]$s.CG[$i-1]
            $GRev *= 1 + [decimal]$s.GG[$i-1]
        }
        [decimal]$RevenueDifference = Abs-Decimal (($CRev + $GRev) - $Corrected.Rows[$i].Revenue)
        if ($RevenueDifference -gt $MaxRevenueDifference) { $MaxRevenueDifference = $RevenueDifference }
    }

    # Rebuild every owner-cash bridge and the explicit-period present value.
    [decimal]$DF = 1
    [decimal]$IndependentPVExplicit = 0
    [decimal]$MaxBridgeDifference = 0
    foreach ($row in $Corrected.Rows) {
        [decimal]$BridgeOwner = $row.NI + $row.DA - $row.Capex - $row.WCInv - $row.Other + $row.Borrow
        [decimal]$BridgeDifference = Abs-Decimal ($BridgeOwner - $row.Owner)
        if ($BridgeDifference -gt $MaxBridgeDifference) { $MaxBridgeDifference = $BridgeDifference }
        $DF *= 1 + $R
        $IndependentPVExplicit += $row.Owner / $DF
    }

    # Rebuild terminal owner cash from period 10 and the terminal drivers.
    $Last = $Corrected.Rows[9]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + [decimal]$s.G)
    [decimal]$TerminalNWCRatio = [decimal]$s.NWC[9]
    if ($TerminalNWCRatio -lt $ReviewFloor) { $TerminalNWCRatio = $ReviewFloor }
    [decimal]$TerminalEBIT = $TerminalRevenue * ([decimal]$s.GM[9] - [decimal]$s.Opex[9])
    [decimal]$TerminalPretax = $TerminalEBIT - $Last.Debt * $TerminalInterestRate
    [decimal]$TerminalTax = if ($TerminalPretax -gt 0) { $TerminalPretax * [decimal]$Tax[9] } else { 0 }
    [decimal]$TerminalNI = $TerminalPretax - $TerminalTax
    [decimal]$TerminalDA = $TerminalRevenue * [decimal]$s.DA[9]
    [decimal]$TerminalCapex = $TerminalRevenue * [decimal]$s.Capex[9]
    [decimal]$TerminalNWC = $TerminalRevenue * $TerminalNWCRatio
    [decimal]$TerminalWCInvestment = $TerminalNWC - $Last.NWC
    [decimal]$TerminalOther = $TerminalRevenue * [decimal]$s.Other[9]
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWCInvestment + $TerminalOther
    [decimal]$TerminalBorrowing = $L * $TerminalNetInvestment
    [decimal]$IndependentTerminalOwner = $TerminalNI + $TerminalDA - $TerminalCapex -
        $TerminalWCInvestment - $TerminalOther + $TerminalBorrowing
    [decimal]$IndependentPVTerminal = ($IndependentTerminalOwner / ($R - [decimal]$s.G)) / $DF
    [decimal]$IndependentValue = ($IndependentPVExplicit + $IndependentPVTerminal + $ExcessAssets) / $Shares

    [decimal]$EngineDifference = Abs-Decimal ($IndependentValue - $Corrected.Value)
    [decimal]$TerminalDifference = Abs-Decimal ($IndependentTerminalOwner - $Corrected.TerminalOwner)
    [decimal]$Cents = Round-Cents $Corrected.Value
    [decimal]$Effect = Round-Cents ($Corrected.Value - $Base.Value)
    if ($Cents -ne $ReportedAfter[$s.Id]) { throw "$($s.Id) corrected cents differ from final table." }
    if ($Effect -ne $ReportedEffect[$s.Id]) { throw "$($s.Id) R1 effect differs from the ledger." }
    [decimal]$AuditTolerance = [decimal]0.000000000001
    Write-Output ("AUDIT_ERRORS|{0}|revenue={1}|bridge={2}|terminal={3}|value={4}|balance={5}" -f
        $s.Id,$MaxRevenueDifference,$MaxBridgeDifference,$TerminalDifference,$EngineDifference,$Corrected.MaxBalanceError)
    if ($MaxRevenueDifference -gt $AuditTolerance -or $MaxBridgeDifference -gt $AuditTolerance -or
        $EngineDifference -gt $AuditTolerance -or $TerminalDifference -gt $AuditTolerance -or
        $Corrected.MaxBalanceError -gt $AuditTolerance) {
        throw "$($s.Id) independent review check failed."
    }

    $ReviewProbability += [decimal]$s.P
    $WeightedBaseExact += [decimal]$s.P * $Base.Value
    $WeightedExact += [decimal]$s.P * $Corrected.Value
    $WeightedDisplayed += [decimal]$s.P * $Cents
    $ReviewRows.Add([pscustomobject]@{
        Id = $s.Id
        Name = $Names[$s.Id]
        Probability = [decimal]$s.P
        BaseValue = $Base.Value
        Value = $Corrected.Value
        Cents = $Cents
        Effect = $Effect
        PVExplicit = $IndependentPVExplicit
        PVTerminal = $IndependentPVTerminal
        TerminalOwner = $IndependentTerminalOwner
        BalanceError = $Corrected.MaxBalanceError
    })
    Write-Output ("OUTCOME|{0}|p={1}|base={2}|corrected={3}|cents={4}|effect={5}|PVExplicit={6}|PVTerminal={7}|terminalOwner={8}|revenueError={9}|bridgeError={10}|terminalError={11}|valueError={12}|balanceError={13}" -f
        $s.Id,$s.P,$Base.Value,$Corrected.Value,$Cents,$Effect,$IndependentPVExplicit,$IndependentPVTerminal,
        $IndependentTerminalOwner,$MaxRevenueDifference,$MaxBridgeDifference,$TerminalDifference,$EngineDifference,$Corrected.MaxBalanceError)
}

if (Abs-Decimal ($ReviewProbability - [decimal]1) -gt [decimal]0.000000001) {
    throw 'Probability total fails 1e-9 requirement.'
}
[decimal]$WeightedCents = Round-Cents $WeightedExact
[decimal]$WeightedDisplayedCents = Round-Cents $WeightedDisplayed
[decimal]$WeightedEffect = Round-Cents ($WeightedExact - $WeightedBaseExact)
if ($WeightedCents -ne [decimal]168.02 -or $WeightedDisplayedCents -ne [decimal]168.02) {
    throw 'Weighted value does not reproduce to $168.02.'
}
if ($WeightedEffect -ne [decimal]-1.36) { throw 'Weighted R1 effect does not reproduce to -$1.36.' }
Write-Output ("TOTAL|probability={0}|weightedBaseExact={1}|weightedExact={2}|weightedCents={3}|weightedDisplayed={4}|weightedDisplayedCents={5}|effect={6}" -f
    $ReviewProbability,$WeightedBaseExact,$WeightedExact,$WeightedCents,$WeightedDisplayed,$WeightedDisplayedCents,$WeightedEffect)

# Verify that Refute's change log includes all five changed outcomes and that
# Compare recorded C7 without changing values.
$RefuteDocument = Get-Content -LiteralPath "$PSScriptRoot\..\04-refute.md" -Raw
$CompareDocument = Get-Content -LiteralPath "$PSScriptRoot\..\05-compare.md" -Raw
foreach ($row in $ReviewRows) {
    $Needle = "| R1 | $($row.Id) |"
    if (-not $RefuteDocument.Contains($Needle)) { throw "Missing R1 change-log row for $($row.Id)." }
}
if (-not $RefuteDocument.Contains('| R2 | O1–O5 |')) { throw 'Missing R2 change-log row.' }
if (-not $CompareDocument.Contains('| C7 | O1–O5 |')) { throw 'Missing C7 change-log row.' }
Write-Output 'CHANGE_LOG|R1=all-five-present|R2=present|C7=present'

# Draft the final bare JSON, parse it, and enforce the exact object schema and
# equality with the outcome table. Numeric cents are checked before formatting.
$JsonLines = [System.Collections.Generic.List[string]]::new()
$JsonLines.Add('[')
for ($i = 0; $i -lt $ReviewRows.Count; $i++) {
    $row = $ReviewRows[$i]
    $Comma = if ($i -lt $ReviewRows.Count - 1) { ',' } else { '' }
    $ProbabilityText = $row.Probability.ToString('0.##',[Globalization.CultureInfo]::InvariantCulture)
    $ValueText = $row.Cents.ToString('F2',[Globalization.CultureInfo]::InvariantCulture)
    $JsonLines.Add(('  {"name": "' + $row.Name + '", "probability": ' + $ProbabilityText +
        ', "fair_value": ' + $ValueText + '}' + $Comma))
}
$JsonLines.Add(']')
$JsonText = $JsonLines -join [Environment]::NewLine
$Parsed = ConvertFrom-Json -InputObject $JsonText
if ($Parsed.Count -ne $ReviewRows.Count) { throw 'JSON row count differs from outcome table.' }
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $Properties = @($Parsed[$i].PSObject.Properties.Name)
    if (($Properties -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema has missing or extra fields.' }
    if ($Parsed[$i].name -ne $ReviewRows[$i].Name -or
        [decimal]$Parsed[$i].probability -ne $ReviewRows[$i].Probability -or
        [decimal]$Parsed[$i].fair_value -ne $ReviewRows[$i].Cents) {
        throw "JSON row $i differs from outcome table."
    }
}
Write-Output ("JSON|parse=PASS|rows={0}|schema=name,probability,fair_value|matchesTable=PASS" -f $Parsed.Count)
Write-Output 'JSON_TEXT_BEGIN'
Write-Output $JsonText
Write-Output 'JSON_TEXT_END'
Write-Output ("EXECUTED|{0:yyyy-MM-dd HH:mm:ss zzz}" -f (Get-Date))
