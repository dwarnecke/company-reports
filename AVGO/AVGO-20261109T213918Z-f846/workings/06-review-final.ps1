$ErrorActionPreference = 'Stop'

# AVGO review-stage checks. Currency inputs are USD millions except per-share
# values. Rates and probabilities are decimals. All material arithmetic uses
# [decimal]. Outcome schedules and their driver inputs are imported from the
# model-stage script, then the final table, partition, change trail, and JSON
# representation are checked here.

[decimal]$smoke = [decimal]2 + [decimal]3
if ($smoke -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }

# Re-run the complete model from its outcome driver arrays without printing its
# schedules. Refute and Compare changed no outcome, probability, or value.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

# Recompute the only baseline touched by an applied post-model finding (R1).
[decimal]$fyRevenue = '63887'
[decimal]$ytdRevenue = '71089'
[decimal]$priorYtdRevenue = '45872'
[decimal]$fyNetIncome = '23126'
[decimal]$ytdNetIncome = '29747'
[decimal]$priorYtdNetIncome = '14608'
[decimal]$fyIntangibleAmortization = [decimal]'6031' + [decimal]'2031'
[decimal]$ytdIntangibleAmortization = [decimal]'4422' + [decimal]'1520'
[decimal]$priorYtdIntangibleAmortization = [decimal]'4486' + [decimal]'1524'
[decimal]$fyDepreciation = '574'
[decimal]$ytdDepreciation = '484'
[decimal]$priorYtdDepreciation = '426'
[decimal]$fyCapex = '623'
[decimal]$ytdCapex = '1013'
[decimal]$priorYtdCapex = '386'
[decimal]$fyWorkingCapitalInvestment = '4882'
[decimal]$ytdWorkingCapitalInvestment = '9996'
[decimal]$priorYtdWorkingCapitalInvestment = '3860'
[decimal]$fyNetBorrowing = '-2812'
[decimal]$ytdNetBorrowing = '-6054'
[decimal]$priorYtdNetBorrowing = '-3657'

[decimal]$ttmRevenueReview = $fyRevenue + $ytdRevenue - $priorYtdRevenue
[decimal]$ttmNetIncomeReview = $fyNetIncome + $ytdNetIncome - $priorYtdNetIncome
[decimal]$fyDaReview = $fyIntangibleAmortization + $fyDepreciation
[decimal]$ytdDaReview = $ytdIntangibleAmortization + $ytdDepreciation
[decimal]$priorYtdDaReview = $priorYtdIntangibleAmortization + $priorYtdDepreciation
[decimal]$ttmDaReview = $fyDaReview + $ytdDaReview - $priorYtdDaReview
[decimal]$ttmCapexReview = $fyCapex + $ytdCapex - $priorYtdCapex
[decimal]$ttmWorkingCapitalInvestmentReview = $fyWorkingCapitalInvestment + $ytdWorkingCapitalInvestment - $priorYtdWorkingCapitalInvestment
[decimal]$ttmNetBorrowingReview = $fyNetBorrowing + $ytdNetBorrowing - $priorYtdNetBorrowing
[decimal]$ttmOwnerCashReview = $ttmNetIncomeReview + $ttmDaReview - $ttmCapexReview - $ttmWorkingCapitalInvestmentReview + $ttmNetBorrowingReview

if ($ttmRevenueReview -ne [decimal]'89104') { throw 'TTM revenue did not reproduce.' }
if ($ttmDaReview -ne [decimal]'8626') { throw 'Corrected TTM D&A did not reproduce.' }
if ($ttmOwnerCashReview -ne [decimal]'29414') { throw 'Corrected TTM owner cash did not reproduce.' }

# Read the final Compare table rather than retyping its displayed rows.
$compareReport = Get-Content "$PSScriptRoot\..\05-compare.md" -Raw
$rowPattern = '(?m)^\|\s*(O\d+)\s*\|\s*([^|]+?)\s*\|\s*(\d+)%\s*\|\s*\$([0-9]+(?:\.[0-9]+)?)\s*\|$'
$tableMatches = [regex]::Matches($compareReport, $rowPattern)
if ($tableMatches.Count -ne 10) { throw "Expected 10 outcome rows in Compare report; found $($tableMatches.Count)." }

$finalRows = @()
foreach ($match in $tableMatches) {
    $id = $match.Groups[1].Value
    $modelOutcome = $outcomes | Where-Object Id -eq $id
    if ($null -eq $modelOutcome) { throw "Compare table contains unknown outcome $id." }
    [decimal]$tableProbability = [decimal]$match.Groups[3].Value / [decimal]100
    [decimal]$tableFairValue = [decimal]$match.Groups[4].Value
    [decimal]$recomputedFairValue = [decimal]::Round($results[$id].Base.PerShare, 2, [MidpointRounding]::AwayFromZero)
    if ($match.Groups[2].Value.Trim() -ne $modelOutcome.Name) { throw "$id name mismatch." }
    if ($tableProbability -ne $modelOutcome.Probability) { throw "$id probability mismatch." }
    if ($tableFairValue -ne $recomputedFairValue) { throw "$id fair-value mismatch." }
    $finalRows += [pscustomobject]@{
        Id = $id
        Name = $modelOutcome.Name
        Probability = $tableProbability
        FairValue = $tableFairValue
        UnroundedRecomputedValue = $results[$id].Base.PerShare
    }
}

$finalRows = @($finalRows | Sort-Object { [int]($_.Id.Substring(1)) })
[decimal]$probabilityReview = 0
[decimal]$weightedUnroundedReview = 0
[decimal]$weightedDisplayedReview = 0
foreach ($row in $finalRows) {
    $probabilityReview += $row.Probability
    $weightedUnroundedReview += $row.Probability * $row.UnroundedRecomputedValue
    $weightedDisplayedReview += $row.Probability * $row.FairValue
}
if ([math]::Abs([double]($probabilityReview - [decimal]1)) -gt 0.000000001) { throw 'Final probabilities fail the 1e-9 test.' }
if ([decimal]::Round($weightedUnroundedReview, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]'255.41') { throw 'Unrounded weighted value does not reproduce to the cent.' }
if ([decimal]::Round($weightedDisplayedReview, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]'255.41') { throw 'Displayed-table weighted value does not reproduce to the cent.' }

# Enumerate the ordered partition. The if/elseif chain gives one assignment per
# condition set; all ten IDs must be reached.
$partitionRows = @()
foreach ($ownRestructuring in @($false, $true)) {
    foreach ($customerDefault in @($false, $true)) {
        foreach ($p2AiPass in @($false, $true)) {
            foreach ($p10AiDurable in @($false, $true)) {
                foreach ($softwareRetained in @($false, $true)) {
                    $assigned = if ($ownRestructuring) {
                        'O10'
                    } elseif ($customerDefault) {
                        'O9'
                    } elseif ($p2AiPass -and $p10AiDurable -and $softwareRetained) {
                        'O1'
                    } elseif ($p2AiPass -and $p10AiDurable) {
                        'O2'
                    } elseif ($p10AiDurable -and $softwareRetained) {
                        'O3'
                    } elseif ($p10AiDurable) {
                        'O4'
                    } elseif ($p2AiPass -and $softwareRetained) {
                        'O5'
                    } elseif ($p2AiPass) {
                        'O6'
                    } elseif ($softwareRetained) {
                        'O7'
                    } else {
                        'O8'
                    }
                    $partitionRows += [pscustomobject]@{ Assigned = $assigned }
                }
            }
        }
    }
}
if ($partitionRows.Count -ne 32) { throw 'Partition enumeration did not produce 32 combinations.' }
$partitionIds = @($partitionRows.Assigned | Sort-Object -Unique)
$finalIds = @($finalRows.Id | Sort-Object -Unique)
if ((Compare-Object $partitionIds $finalIds).Count -ne 0) { throw 'Partition does not reach every final outcome ID.' }

# Confirm the post-model applied-finding trail. R1 and R2 changed no outcome
# probability or value; Compare applied no finding. Therefore no changed outcome
# requires a new schedule or an outcome-level before/after change-log row.
$refuteReport = Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
foreach ($findingId in @('R1','R2')) {
    if ($refuteReport -notmatch "\|\s*$findingId\s*\|[^\r\n]*\|\s*Yes\s*\|") { throw "$findingId is missing from the applied Refute ledger." }
    if ($refuteReport -notmatch "\|\s*$findingId\s*\|\s*O1.+O10\s*\|[^\r\n]*Unchanged") { throw "$findingId is missing from the Refute change log." }
}
if ($compareReport -match '(?m)^\|\s*C\d+\s*\|[^\r\n]*\|\s*Yes\s*\|') { throw 'Compare report unexpectedly contains an applied C finding.' }

$descriptions = @{
    O1 = 'AI passes the early and durable tests while VMware software retention passes, producing repeated multi-generation wins and a retained real software revenue base.'
    O2 = 'AI passes the early and durable tests, but VMware software fails the retention test through migration, regulation, sale, or erosion.'
    O3 = 'AI misses the P2 test because deployment is delayed but passes the P10 durability test, while software retention passes.'
    O4 = 'AI misses the P2 test because deployment is delayed but passes the P10 durability test, while software retention fails.'
    O5 = 'AI passes P2 but loses later generations and fails P10 durability, while software retention passes.'
    O6 = 'AI passes P2 but loses later generations and fails P10 durability, while software retention also fails.'
    O7 = 'AI fails both the P2 and P10 tests, but retained VMware software cash flows keep Broadcom solvent without a qualifying customer default.'
    O8 = 'AI and software both fail their tests, but Broadcom absorbs the operating erosion without a qualifying customer default or corporate restructuring.'
    O9 = 'A material AI customer or SPV defaults and triggers a Broadcom backstop, asset repurchase, or related loss while Broadcom remains solvent.'
    O10 = 'Broadcom cannot meet or refinance obligations and enters bankruptcy, liquidation, receivership, or a coercive debt restructuring.'
}

$jsonRows = @($finalRows | ForEach-Object {
    [ordered]@{
        id = $_.Id
        name = $_.Name
        description = $descriptions[$_.Id]
        probability = $_.Probability
        fair_value = $_.FairValue
    }
})
$jsonText = $jsonRows | ConvertTo-Json -Depth 4
$parsedRoot = ConvertFrom-Json -InputObject $jsonText
$parsedJson = @($parsedRoot.GetEnumerator())
if ($parsedJson.Count -ne 10) { throw 'JSON does not contain ten outcomes.' }
if (@($parsedJson.id | Sort-Object -Unique).Count -ne 10) { throw 'JSON IDs are not unique.' }
for ($i = 0; $i -lt 10; $i++) {
    $jsonRow = $parsedJson[$i]
    $tableRow = $finalRows[$i]
    if ($jsonRow.id -ne $tableRow.Id -or $jsonRow.name -ne $tableRow.Name) { throw "JSON identity mismatch at row $i." }
    if ($jsonRow.probability -is [string] -or $jsonRow.fair_value -is [string]) { throw "JSON numeric field serialized as text for $($jsonRow.id)." }
    if ([decimal]$jsonRow.probability -ne $tableRow.Probability -or [decimal]$jsonRow.fair_value -ne $tableRow.FairValue) { throw "JSON numeric mismatch for $($jsonRow.id)." }
}

Write-Output ('Known decimal check: 2 + 3 = {0}' -f $smoke)
Write-Output ('Corrected baseline: revenue={0:N0}; NI={1:N0}; D&A={2:N0}; capex={3:N0}; WC investment={4:N0}; net borrowing={5:N0}; owner cash={6:N0}' -f $ttmRevenueReview,$ttmNetIncomeReview,$ttmDaReview,$ttmCapexReview,$ttmWorkingCapitalInvestmentReview,$ttmNetBorrowingReview,$ttmOwnerCashReview)
Write-Output ('Final probability sum: {0:N12}' -f $probabilityReview)
Write-Output ('Weighted value from unrounded schedules: {0:N9}; from displayed cents: {1:N9}; rounded={2:N2}' -f $weightedUnroundedReview,$weightedDisplayedReview,([decimal]::Round($weightedUnroundedReview,2,[MidpointRounding]::AwayFromZero)))
Write-Output ('Partition combinations: {0}; reached IDs: {1}' -f $partitionRows.Count,($partitionIds -join ','))
Write-Output 'Outcome|Probability|Displayed value|Recomputed unrounded|Difference from displayed'
foreach ($row in $finalRows) {
    Write-Output ('{0}|{1:N12}|{2:N2}|{3:N9}|{4:N9}' -f $row.Id,$row.Probability,$row.FairValue,$row.UnroundedRecomputedValue,($row.UnroundedRecomputedValue-$row.FairValue))
}
Write-Output 'JSON round-trip: parsed; 10 unique IDs; numeric fields; exact table match.'
Write-Output $jsonText
