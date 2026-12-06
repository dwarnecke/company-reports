$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$reviewDate = [datetime]'2026-11-30'
$reviewProbabilityStep = .05d
$reviewProbabilityTolerance = .000000001d
$reviewRelease = @'
[
  {"name": "Integrated Scale", "probability": 0.55, "fair_value": 2533.63},
  {"name": "Credit Retrenchment", "probability": 0.15, "fair_value": 2188.93},
  {"name": "Marketplace Erosion", "probability": 0.15, "fair_value": 140.21},
  {"name": "Primary Banking", "probability": 0.10, "fair_value": 3149.38},
  {"name": "Funding Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

$reviewCulture = [Globalization.CultureInfo]::InvariantCulture
$reviewTablePattern = '^\|\s*([A-Z])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$([\d,]+\.\d{2})\s*\|$'
$reviewLogPattern = '^\|\s*C1\s*\|\s*([A-Z])\s*\|\s*(\d+\.\d+)\s*\u2192\s*(\d+\.\d+)\s*\|\s*\$([\d,]+\.\d{2})\s*\u2192\s*\$([\d,]+\.\d{2})\s*\|$'
$reviewJsonPattern = '^\s*\{"name": "[^"]+", "probability": \d+\.\d+, "fair_value": \d+\.\d{2}\},?\s*$'

function Read-ReviewDecimal([string]$Cell) {
    [decimal]::Parse($Cell,$reviewCulture)
}

function Get-ReviewTable([string[]]$Document) {
    $rows = [ordered]@{}
    foreach ($line in $Document) {
        if ($line -match $reviewTablePattern) {
            $id = $Matches[1]
            if ($rows.Contains($id)) { throw "Duplicate outcome $id" }
            $rows[$id] = [pscustomobject]@{
                Name = $Matches[2]
                Probability = Read-ReviewDecimal $Matches[3]
                Value = Read-ReviewDecimal $Matches[4]
            }
        }
    }
    $rows
}

$reviewRefute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Encoding UTF8
$reviewCompare = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Encoding UTF8
$reviewRefuteRows = Get-ReviewTable $reviewRefute
$reviewCompareRows = Get-ReviewTable $reviewCompare
$reviewLog = @{}
foreach ($line in $reviewCompare) {
    if ($line -match $reviewLogPattern) {
        if ($reviewLog.ContainsKey($Matches[1])) { throw 'Duplicate C1 log entry' }
        $reviewLog[$Matches[1]] = @(
            (Read-ReviewDecimal $Matches[2]), (Read-ReviewDecimal $Matches[3]),
            (Read-ReviewDecimal $Matches[4]), (Read-ReviewDecimal $Matches[5])
        )
    }
}
if ($reviewLog.Count -ne 4 -or ($reviewRefuteRows.Keys -join '') -cne 'ABCDE' -or ($reviewCompareRows.Keys -join '') -cne 'ABCDE') {
    throw 'Outcome or log entries missing'
}

# Run the independent baseline, forecast, recovery and stress tests from stage 04.
$null = . (Join-Path $PSScriptRoot '04-refute-rebuild.ps1')
Confirm-Amount (121d/1.1d/1.1d) 100d 'Known discount calculation'
Confirm-Amount $discount .0934d 'Base discount rate'
Confirm-Amount $base.Sales 38523d 'TTM revenue'
Confirm-Amount $corporateDebt 5907d 'Opening funded financing debt'
Confirm-Amount ([decimal]::Round($excess,2)) 4023.05d 'Valuation-date excess assets'

$reviewCandidate = ConvertFrom-Json -InputObject $reviewRelease
$reviewNonEmpty = @($reviewRelease -split '\r?\n' | Where-Object { $_.Trim() -ne '' })
if ($reviewCandidate.Count -ne $reviewCompareRows.Count -or $reviewNonEmpty.Count -ne 7 -or $reviewNonEmpty[0] -cne '[' -or $reviewNonEmpty[-1] -cne ']') {
    throw "Expected five JSON entries and seven lines, found $($reviewCandidate.Count) entries and $($reviewNonEmpty.Count) lines"
}

$reviewWeighted = 0d
$reviewProbabilitySum = 0d
$reviewWeightedBefore = 0d
$reviewIndex = 0
foreach ($reviewId in $reviewCompareRows.Keys) {
    $reviewBefore = $reviewRefuteRows[$reviewId]
    $reviewAfter = $reviewCompareRows[$reviewId]
    $reviewItem = $reviewCandidate[$reviewIndex]
    if ((@($reviewItem.PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value' -or $reviewNonEmpty[$reviewIndex+1] -notmatch $reviewJsonPattern) {
        throw "$reviewId unexpected JSON field or number format"
    }
    if ($reviewAfter.Name -cne $reviewBefore.Name -or $reviewAfter.Name -cne $reviewItem.name -or [string]::IsNullOrWhiteSpace($reviewItem.name)) {
        throw "$reviewId inconsistent name"
    }
    if ($reviewAfter.Probability -lt 0d -or $reviewAfter.Probability -gt 1d -or ($reviewAfter.Probability % $reviewProbabilityStep) -ne 0d) {
        throw "$reviewId off the original probability grid"
    }
    Confirm-Amount $reviewAfter.Probability ([decimal]$reviewItem.probability) "$reviewId JSON probability"
    Confirm-Amount $reviewAfter.Value ([decimal]$reviewItem.fair_value) "$reviewId JSON value"
    Confirm-Amount $reviewAfter.Probability $weights[$reviewId] "$reviewId original probability"

    if ($reviewId -eq 'E') {
        $reviewRecomputed = $recoveryValue
        'E unfloored {0:F2}, floored {1:F2}, recovery period {2}' -f $rawRecovery,$reviewRecomputed,$recoveryTiming
    } else {
        $reviewCase = Value-Independent $forecast[$reviewId] $discount $leverage $false
        $reviewRecomputed = $reviewCase.Value
        $reviewTerminalInvestment = $reviewCase.g/$reviewCase.MarginalReturn*$reviewCase.NOPAT
        Confirm-Amount $reviewTerminalInvestment $reviewCase.TerminalInvest "$reviewId period-11 reinvestment"
        Confirm-Amount ($reviewCase.TerminalFlow/($discount-$reviewCase.g)) $reviewCase.TerminalValue "$reviewId terminal value"
        Confirm-Amount ($reviewCase.TerminalValue*$reviewCase.DiscountPower) $reviewCase.PVTerminal "$reviewId terminal present value"
        Confirm-Amount (($reviewCase.PvExplicit+$reviewCase.PVTerminal+$excess)/$shares) $reviewCase.Unfloored "$reviewId equity per share"
        $reviewRecordedLog = $reviewLog[$reviewId]
        Confirm-Amount $reviewRecordedLog[0] $reviewBefore.Probability "$reviewId C1 probability before"
        Confirm-Amount $reviewRecordedLog[1] $reviewAfter.Probability "$reviewId C1 probability after"
        Confirm-Amount $reviewRecordedLog[2] $reviewBefore.Value "$reviewId C1 value before"
        Confirm-Amount $reviewRecordedLog[3] $reviewAfter.Value "$reviewId C1 value after"
        '{0} P1 owner cash {1:F2}, P11 reinvestment {2:F2}, terminal PV {3:F2}, per share {4:F2}' -f $reviewId,$reviewCase.Annual[0].Owner,$reviewTerminalInvestment,$reviewCase.PVTerminal,$reviewRecomputed
    }
    Confirm-Amount ([decimal]::Round($reviewRecomputed,2)) $reviewBefore.Value "$reviewId Refute value"
    Confirm-Amount ([decimal]::Round($reviewRecomputed,2)) $reviewAfter.Value "$reviewId Compare value"
    $reviewWeighted += $reviewAfter.Probability*$reviewAfter.Value
    $reviewWeightedBefore += $reviewBefore.Probability*$reviewBefore.Value
    $reviewProbabilitySum += $reviewAfter.Probability
    $reviewIndex++
}
if ([math]::Abs($reviewProbabilitySum-1d) -gt $reviewProbabilityTolerance) { throw 'Probabilities do not sum to one' }
Confirm-Amount ($reviewWeighted-$reviewWeightedBefore) 0d 'C1 weighted effect'
Confirm-Amount ([decimal]::Round($reviewWeighted,2)) ([decimal]::Round($weightedValue,2)) 'Printed and unrounded weighted values round to the same cent'
'P1 ends {0:yyyy-MM-dd}; P10 ends {1:yyyy-MM-dd}. Probability sum {2:F9}.' -f $reviewDate.AddYears(1),$reviewDate.AddYears(10),$reviewProbabilitySum
'Weighted value from printed rows {0:F4}, rounded {1:F2}. Recomputed weighted value {2:F2}. C1 effect {3:F2}.' -f $reviewWeighted,[decimal]::Round($reviewWeighted,2),$weightedValue,($reviewWeighted-$reviewWeightedBefore)
$reviewRelease
