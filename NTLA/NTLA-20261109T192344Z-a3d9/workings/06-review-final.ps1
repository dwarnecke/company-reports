$ErrorActionPreference = 'Stop'

# NTLA Stage 06 final review.  All money amounts are USD millions except
# per-share amounts.  This independently applies the refute corrections to the
# Stage 03 driver schedules and validates the final cents-only JSON.
$decimalTest = [decimal]'0.10' + [decimal]'0.20'
if ($decimalTest -ne [decimal]'0.30') { throw 'Decimal arithmetic test failed' }

$modelReport = . .\03-model-dcf.ps1

function Floor-Zero([decimal]$value) {
    if ($value -gt [decimal]0) { return $value }
    return [decimal]0
}

function Round-Cents([decimal]$value) {
    return [decimal]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

# Re-derive the refute-stage inputs from their filed components.
$q3OperatingCashUse = [decimal]'285.889' - [decimal]'200.459'
$q3Capex = [decimal]'2.776' - [decimal]'1.888'
$reviewStubBurn = ($q3OperatingCashUse + $q3Capex) * [decimal]4 * [decimal]40 / [decimal]365
$reviewExcessAssets = [decimal]'426.304' - $reviewStubBurn
$reviewShares = [decimal]'146.656668' + [decimal]'0.044450' + [decimal]'0.199822' + [decimal]'0.012900'
$maturityCash = [decimal]'75.000' * ([decimal]1 + [decimal]'0.0475')
$carryingToCash = $maturityCash / [decimal]'73.731'

# Repeated-decimal discount factors.
$reviewDF = @()
$compound = [decimal]1
foreach ($period in 1..10) {
    $compound *= ([decimal]1 + $r)
    $reviewDF += ([decimal]1 / $compound)
}

function Get-ReviewValue($scenario, [int]$runoffSettlementPeriod) {
    $pvOwner = [decimal]0
    $bridgeMax = [decimal]0
    $rolledIC = $openingInvestedCapital
    $timingErrors = 0
    foreach ($row in $scenario.Rows) {
        $bridge = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        $difference = [decimal][math]::Abs([double]($bridge - $row.OwnerCash))
        if ($difference -gt $bridgeMax) { $bridgeMax = $difference }
        $pvOwner += $bridge * $reviewDF[$row.Period-1]
        $rolledIC += $row.Capex - $row.DA + $row.WCInvestment + $row.OtherReinvestment
        if ($row.EndDate -ne $valuationDate.AddYears($row.Period)) { $timingErrors++ }
    }

    $terminalPV = [decimal]0
    $terminalNOPAT = [decimal]0
    $terminalOwnerCash = [decimal]0
    if ($scenario.Terminal -ne $null) {
        $p10 = $scenario.Rows[9]
        $terminalNOPAT = $scenario.Terminal.NOPAT
        $terminalOwnerCash = $scenario.Terminal.OwnerCash
        $competitiveNOPAT = $r * $p10.InvestedCapital
        if ($terminalNOPAT -gt $competitiveNOPAT) {
            $terminalNOPAT = $competitiveNOPAT
            $terminalEBIT = $terminalNOPAT / [decimal]'0.79'
            $terminalInterest = $p10.Debt * [decimal]'0.111'
            $terminalPretax = $terminalEBIT - $terminalInterest
            $terminalNI = if ($terminalPretax -gt [decimal]0) { $terminalPretax * [decimal]'0.79' } else { $terminalPretax }
            $terminalNetInvestment = $terminalNOPAT * $g / $r
            $terminalNetBorrowing = $L * $terminalNetInvestment
            $terminalOwnerCash = $terminalNI - $terminalNetInvestment + $terminalNetBorrowing
        }
        $terminalPV = ($terminalOwnerCash / ($r-$g)) * $reviewDF[9]
    }

    $settlementPV = [decimal]0
    if ($scenario.Definition.Runoff) {
        $settlementRow = $scenario.Rows[$runoffSettlementPeriod-1]
        $settlementPV = $settlementRow.Debt * $carryingToCash * $reviewDF[$runoffSettlementPeriod-1]
    }
    $assetAdd = if ($scenario.Definition.Distress) { [decimal]0 } else { $reviewExcessAssets }
    $unfloored = $pvOwner + $terminalPV + $assetAdd - $settlementPV
    $equity = Floor-Zero $unfloored
    return [pscustomobject]@{
        Unfloored=$unfloored
        UnflooredPerShare=$unfloored/$reviewShares
        PerShare=$equity/$reviewShares
        PVOwner=$pvOwner
        PVTerminal=$terminalPV
        SettlementPV=$settlementPV
        BridgeMaxDifference=$bridgeMax
        ICRollDifference=$rolledIC-$scenario.Rows[9].InvestedCapital
        TimingErrors=$timingErrors
        TerminalNOPAT=$terminalNOPAT
        TerminalOwnerCash=$terminalOwnerCash
    }
}

# Values reported after the refute and compare stages.
$reportedExact = @{
    O1=[decimal]'24.255499637333822475002673856'
    O2=[decimal]'15.408951327129417780996552858'
    O3=[decimal]'0'
    O4=[decimal]'0'
    O5=[decimal]'0'
    O6=[decimal]'0'
    O7=[decimal]'0'
}

# Recompute every outcome.  P10 reproduces the refute-stage O6 treatment; P5 is
# the review correction because the filed maturity is September 4, 2031.
$reviewP10 = @{}
$reviewFinal = @{}
foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    $reviewP10[$id] = Get-ReviewValue $scenario 10
    $reviewFinal[$id] = if ($id -eq 'O6') { Get-ReviewValue $scenario 5 } else { $reviewP10[$id] }
}

$probabilityTotal = [decimal]0
$weightedExactBeforeTiming = [decimal]0
$weightedExactFinal = [decimal]0
foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    $probabilityTotal += $scenario.Definition.Probability
    $weightedExactBeforeTiming += $scenario.Definition.Probability * $reviewP10[$id].PerShare
    $weightedExactFinal += $scenario.Definition.Probability * $reviewFinal[$id].PerShare
}

# Validate that all final outcome values and IDs can be represented by the
# cents-only JSON required by the review deliverable.
$descriptions = @{
    O1='Lonvo-z forms a broad positive-cash HAE franchise and nex-z also becomes a positive-cash ATTR franchise without a capital break.'
    O2='Lonvo-z forms a broad positive-cash HAE franchise while nex-z does not become a qualifying ATTR franchise and no capital break occurs.'
    O3='Lonvo-z does not form a broad HAE franchise, but nex-z becomes the positive-cash ATTR franchise without a capital break.'
    O4='Lonvo-z launches but remains a niche or uneconomic HAE product, nex-z does not qualify, and no replacement platform or capital break supersedes it.'
    O5="Neither lead asset becomes a franchise, but another owned or partnered program reaches the partition rule's qualifying validation event without a capital break."
    O6='No capital break occurs, neither lead asset qualifies, lonvo-z does not otherwise launch, and no replacement program validates before P10.'
    O7='Bankruptcy, liquidation, accelerated default, creditor restructuring or another insolvency event materially impairs common equity by P10.'
}

$jsonObjects = @()
foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    $jsonObjects += [ordered]@{
        id=$id
        name=$scenario.Definition.Name
        description=$descriptions[$id]
        probability=[decimal]$scenario.Definition.Probability
        fair_value=Round-Cents $reviewFinal[$id].PerShare
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 4
$parsed = $jsonText | ConvertFrom-Json

if ($parsed.Count -ne $scenarios.Count) { throw 'JSON outcome count mismatch' }
$uniqueIDs = @($parsed.id | Sort-Object -Unique)
if ($uniqueIDs.Count -ne $parsed.Count) { throw 'JSON IDs are not unique' }
$jsonProbability = [decimal]0
$weightedFromJSON = [decimal]0
foreach ($item in $parsed) {
    if ($item.probability -isnot [double] -and $item.probability -isnot [decimal] -and $item.probability -isnot [int]) { throw "Probability is not numeric for $($item.id)" }
    if ($item.fair_value -isnot [double] -and $item.fair_value -isnot [decimal] -and $item.fair_value -isnot [int]) { throw "Fair value is not numeric for $($item.id)" }
    $jsonProbability += [decimal]$item.probability
    $weightedFromJSON += [decimal]$item.probability * [decimal]$item.fair_value
}
$weightedFromJSONCents = Round-Cents $weightedFromJSON
$weightedExactCents = Round-Cents $weightedExactFinal

# Check the earlier change logs contain every outcome touched by an applied
# refute finding.  Compare adopted no findings.
$refuteDocument = Get-Content -LiteralPath '..\04-refute.md' -Raw
$compareDocument = Get-Content -LiteralPath '..\05-compare.md' -Raw
$changeLogChecks = @(
    [pscustomobject]@{Finding='R1'; Required='O1','O2','O3','O4/O5/O6'},
    [pscustomobject]@{Finding='R2'; Required='O1','O2','O3','O5'},
    [pscustomobject]@{Finding='R3'; Required='O1','O2'},
    [pscustomobject]@{Finding='R4'; Required='O6'}
)
$missingChangeLog = @()
foreach ($check in $changeLogChecks) {
    foreach ($required in $check.Required) {
        if ($refuteDocument -notmatch "\| $($check.Finding) \| $([regex]::Escape($required)) \|") {
            $missingChangeLog += "$($check.Finding):$required"
        }
    }
}
if ($compareDocument -notmatch 'No discrepancies were adopted') { throw 'Compare-stage no-change statement missing' }

"Known decimal test: 0.10 + 0.20 = $decimalTest"
"Re-derived corrected inputs"
[pscustomobject]@{Q3OperatingCashUse=$q3OperatingCashUse; Q3Capex=$q3Capex; StubBurn=$reviewStubBurn; ExcessAssets=$reviewExcessAssets; Shares=$reviewShares; MaturityCash=$maturityCash; CarryingToCash=$carryingToCash} | Format-List | Out-String
"Independent outcome recomputation"
$(foreach ($scenario in $scenarios) {
    $id=$scenario.Definition.ID
    [pscustomobject]@{
        ID=$id
        Reported=$reportedExact[$id]
        RecomputedP10=$reviewP10[$id].PerShare
        Difference=$reviewP10[$id].PerShare-$reportedExact[$id]
        Final=$reviewFinal[$id].PerShare
        FinalUnfloored=$reviewFinal[$id].UnflooredPerShare
        BridgeMaxDiff=$reviewFinal[$id].BridgeMaxDifference
        ICRollDiff=$reviewFinal[$id].ICRollDifference
        TimingErrors=$reviewFinal[$id].TimingErrors
    }
}) | Format-Table -AutoSize | Out-String
"O6 maturity timing correction"
[pscustomobject]@{P10SettlementPV=$reviewP10['O6'].SettlementPV; P5SettlementPV=$reviewFinal['O6'].SettlementPV; UnflooredBefore=$reviewP10['O6'].UnflooredPerShare; UnflooredAfter=$reviewFinal['O6'].UnflooredPerShare; ReportedBefore=$reviewP10['O6'].PerShare; ReportedAfter=$reviewFinal['O6'].PerShare} | Format-List | Out-String
"Probability and weighted checks"
[pscustomobject]@{ProbabilityTotal=$probabilityTotal; ExactBeforeTiming=$weightedExactBeforeTiming; ExactFinal=$weightedExactFinal; ExactFinalCents=$weightedExactCents; JSONProbability=$jsonProbability; WeightedFromJSON=$weightedFromJSON; WeightedFromJSONCents=$weightedFromJSONCents; MissingChangeLog=($missingChangeLog -join ',')} | Format-List | Out-String
"Validated JSON"
$jsonText

if ($probabilityTotal -ne [decimal]1 -or $jsonProbability -ne [decimal]1) { throw 'Probability total is not one' }
if ($missingChangeLog.Count -ne 0) { throw "Missing change-log entries: $($missingChangeLog -join ',')" }
foreach ($scenario in $scenarios) {
    $id=$scenario.Definition.ID
    if ([decimal][math]::Abs([double]($reviewP10[$id].PerShare-$reportedExact[$id])) -gt [decimal]'0.000000001') { throw "Refute value does not reproduce for $id" }
    if ($reviewFinal[$id].BridgeMaxDifference -ne [decimal]0) { throw "Owner-cash bridge error for $id" }
    if ($reviewFinal[$id].ICRollDifference -ne [decimal]0) { throw "Invested-capital roll error for $id" }
    if ($reviewFinal[$id].TimingErrors -ne 0) { throw "Period-end timing error for $id" }
}
