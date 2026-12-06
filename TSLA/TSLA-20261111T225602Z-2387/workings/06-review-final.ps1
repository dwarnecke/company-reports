Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# TSLA final review. USD millions except per-share values.
# Reuses the refute-stage driver definitions, then independently checks every
# accounting identity, discount factor, terminal calculation, table and JSON field.

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic self-test failed.' }

$null = . "$PSScriptRoot\04-refute-audit.ps1"

function Assert-Near {
    param(
        [string]$Label,
        [decimal]$Actual,
        [decimal]$Expected,
        [decimal]$Tolerance = [decimal]'0.000000001'
    )
    if ([math]::Abs([double]($Actual - $Expected)) -gt [double]$Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected"
    }
}

function Get-DecimalDiscountFactor {
    param([decimal]$Rate,[int]$Period)
    [decimal]$factor = 1
    for ($i = 1; $i -le $Period; $i++) { $factor *= ([decimal]1 + $Rate) }
    return $factor
}

# Baseline touched by the refute-stage audit.
[decimal]$ttmRevenue = [decimal]94827 + [decimal]78669 - [decimal]69926
[decimal]$ttmNI = [decimal]3794 + [decimal]2378 - [decimal]2954
[decimal]$ttmDA = [decimal]6148 + [decimal]5061 - [decimal]4505
[decimal]$ttmCapex = [decimal]8527 + [decimal]13014 - [decimal]6134
[decimal]$ttmWC = [decimal]-642 + [decimal]-4368 - [decimal]-856
[decimal]$ttmSBC = [decimal]2825 + [decimal]3346 - [decimal]1871
[decimal]$ttmBorrow = [decimal]40 + [decimal]880 - [decimal]-566
[decimal]$ttmOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmWC + $ttmBorrow

Assert-Near 'TTM revenue' $ttmRevenue 103570
Assert-Near 'TTM NI' $ttmNI 3218
Assert-Near 'TTM DA' $ttmDA 6704
Assert-Near 'TTM capex' $ttmCapex 15407
Assert-Near 'TTM WC' $ttmWC -4154
Assert-Near 'TTM SBC' $ttmSBC 4300
Assert-Near 'TTM borrowing' $ttmBorrow 1486
Assert-Near 'TTM owner cash' $ttmOwnerCash 155

# R2 operating-funding expense from the stated balances and midpoint estimates.
[decimal]$reviewFundingCost = [decimal]2665 * [decimal]0.04425 +
    [decimal]651 * [decimal]0.05715 + [decimal]256 * [decimal]0.047
Assert-Near 'R2 funding cost' $reviewFundingCost ([decimal]'167.16290')

$expectedRounded = @{
    O1 = [decimal]'30.04'; O2 = [decimal]'98.03'; O3 = [decimal]'70.64'
    O4 = [decimal]'46.97'; O5 = [decimal]'31.81'; O6 = [decimal]'10.05'; O7 = [decimal]'0.00'
}

$finalResults = @()
$maxBalanceSheetError = [decimal]0
$periodEnds = 1..10 | ForEach-Object { ([datetime]'2026-11-11').AddYears($_) }

foreach ($path in $paths) {
    # Run directly from the path drivers with both applied refute changes.
    $result = Run-DCF $path $true $true
    [decimal]$pvRows = 0
    foreach ($row in $result.Rows) {
        $pvRows += [decimal]$row.PV
        [decimal]$absBSError = [decimal][math]::Abs([double]$row.BSError)
        if ($absBSError -gt $maxBalanceSheetError) { $maxBalanceSheetError = $absBSError }
        [decimal]$df = Get-DecimalDiscountFactor $r ([int]$row.Period)
        Assert-Near "$($path.ID) P$($row.Period) discounting" ([decimal]$row.PV) ([decimal]$row.OCF / $df) ([decimal]'0.00000001')
    }
    Assert-Near "$($path.ID) explicit PV" ([decimal]$result.PVExplicit) $pvRows ([decimal]'0.00000001')

    [decimal]$df10 = Get-DecimalDiscountFactor $r 10
    # TerminalOCF is already the period-11 flow because terminal revenue is
    # period-10 revenue grown by g once.
    [decimal]$reviewTV = [decimal]$result.TerminalOCF / ($r - $g)
    [decimal]$reviewPVTerminal = $reviewTV / $df10
    [decimal]$reviewEquity = [decimal]$result.PVExplicit + $reviewPVTerminal + $excessAssets
    [decimal]$reviewPerShare = $reviewEquity / $shares
    Assert-Near "$($path.ID) terminal value" ([decimal]$result.TV) $reviewTV ([decimal]'0.00000001')
    Assert-Near "$($path.ID) terminal PV" ([decimal]$result.PVTerminal) $reviewPVTerminal ([decimal]'0.00000001')
    Assert-Near "$($path.ID) equity value" ([decimal]$result.EquityValue) $reviewEquity ([decimal]'0.00000001')
    Assert-Near "$($path.ID) per share" ([decimal]$result.PerShare) $reviewPerShare ([decimal]'0.00000001')
    Assert-Near "$($path.ID) terminal RONIC" ([decimal]$result.TerminalRONIC) $r ([decimal]'0.00000001')
    Assert-Near "$($path.ID) rounded table" ([decimal][math]::Round([double]$result.PerShare,2,[MidpointRounding]::AwayFromZero)) $expectedRounded[$path.ID] ([decimal]'0.00000001')

    $entry = $audit | Where-Object { $_.ID -eq $path.ID }
    $finalResults += [pscustomobject]@{
        ID = $path.ID
        Name = $path.Name
        Probability = [decimal]$path.Probability
        Original = [decimal]$entry.Modeled.PerShare
        CostCorrected = [decimal]$entry.CostCorrected.PerShare
        Final = [decimal]$result.PerShare
        R2Effect = [decimal]$entry.CostCorrected.PerShare - [decimal]$entry.Modeled.PerShare
        R1Effect = [decimal]$result.PerShare - [decimal]$entry.CostCorrected.PerShare
    }
}

# O7 is a restructuring path rather than a ten-year going-concern DCF.
$o7OriginalReview = Run-O7 $false
$o7FinalReview = Run-O7 $true
Assert-Near 'O7 original' ([decimal]$o7OriginalReview.PerShare) 0
Assert-Near 'O7 final' ([decimal]$o7FinalReview.PerShare) 0
Assert-Near 'O7 final unfloored' ([decimal]$o7FinalReview.Unfloored) ([decimal]'-5.044679958') ([decimal]'0.000001')
$finalResults += [pscustomobject]@{
    ID='O7'; Name='Funding rupture'; Probability=[decimal]0.03
    Original=[decimal]$o7OriginalReview.PerShare; CostCorrected=[decimal]$o7FinalReview.PerShare
    Final=[decimal]$o7FinalReview.PerShare; R2Effect=[decimal]$o7FinalReview.Unfloored-[decimal]$o7OriginalReview.Unfloored; R1Effect=[decimal]0
}

# R1: only O2-O5 should change when the defined settled owner-cash-margin floors are enforced.
foreach ($id in @('O2','O3','O4','O5')) {
    $check = $finalResults | Where-Object { $_.ID -eq $id }
    if ($check.R1Effect -le 0) { throw "R1 failed to increase $id" }
}
foreach ($id in @('O1','O6','O7')) {
    $check = $finalResults | Where-Object { $_.ID -eq $id }
    Assert-Near "R1 zero effect $id" ([decimal]$check.R1Effect) 0 ([decimal]'0.00000001')
}

# R3: the printed first 42 days must use the annual period-1 revenue driver.
[decimal]$o4First42 = [decimal]117430 / [decimal]365 * [decimal]42
Assert-Near 'R3 O4 first 42 days' ([decimal][math]::Round([double]$o4First42,1,[MidpointRounding]::AwayFromZero)) ([decimal]'13512.5')
$o4Period1 = (($audit | Where-Object { $_.ID -eq 'O4' }).Final.Rows | Where-Object { $_.Period -eq 1 })
Assert-Near 'R3 O4 period-1 revenue' ([decimal]$o4Period1.Revenue) 117430

# Timing labels are exactly one through ten years after the valuation date.
if ($periodEnds[0].ToString('yyyy-MM-dd') -ne '2027-11-11' -or $periodEnds[9].ToString('yyyy-MM-dd') -ne '2036-11-11') {
    throw 'Period-end timing check failed.'
}

# The refute change log must contain every applied change; compare adopted none.
$refuteText = Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
$compareText = Get-Content "$PSScriptRoot\..\05-compare.md" -Raw
$expectedLogPatterns = @(
    'R2 .* operating-funding cost \| O1','R2 .* operating-funding cost \| O2',
    'R2 .* operating-funding cost \| O3','R2 .* operating-funding cost \| O4',
    'R2 .* operating-funding cost \| O5','R2 .* operating-funding cost \| O6',
    'R2 .* operating-funding cost \| O7','R1 .* outcome margin definition \| O2',
    'R1 .* outcome margin definition \| O3','R1 .* outcome margin definition \| O4',
    'R1 .* outcome margin definition \| O5','R3 .* period-1 transcription \| O4'
)
foreach ($pattern in $expectedLogPatterns) {
    if ($refuteText -notmatch $pattern) { throw "Missing change-log entry matching: $pattern" }
}
if (-not $compareText.Contains('No outside discrepancy was adopted')) { throw 'Compare change-log check failed.' }

# Final table, exact probability and weighted-value checks.
[decimal]$probabilityTotal = 0
[decimal]$weightedExact = 0
[decimal]$weightedFromRoundedTable = 0
foreach ($result in $finalResults) {
    $probabilityTotal += [decimal]$result.Probability
    $weightedExact += [decimal]$result.Probability * [decimal]$result.Final
    $weightedFromRoundedTable += [decimal]$result.Probability * $expectedRounded[$result.ID]
}
Assert-Near 'probability total' $probabilityTotal 1
Assert-Near 'weighted exact' $weightedExact ([decimal]'47.72813159') ([decimal]'0.000001')
Assert-Near 'weighted rounded table' $weightedFromRoundedTable ([decimal]'47.7283') ([decimal]'0.00000001')
Assert-Near 'weighted values both round to cents' ([decimal][math]::Round([double]$weightedExact,2,[MidpointRounding]::AwayFromZero)) ([decimal]'47.73')
if (($finalResults.ID | Select-Object -Unique).Count -ne 7) { throw 'Outcome IDs are not unique.' }

# Construct and parse exactly the final JSON schema.
$jsonRows = @(
    [ordered]@{id='O1';name='SpaceX combination';description='Tesla and SpaceX close a fair-exchange combination before distress, and TSLA holders receive a claim on the combined entity while Tesla legacy operations continue.';probability=[decimal]0.15;fair_value=[decimal]30.04},
    [ordered]@{id='O2';name='Autonomy network';description='Standalone Tesla scales regulated unsupervised ride service across major markets and fleet and software cash flows settle at a 12.5% to 18.0% owner-cash margin.';probability=[decimal]0.23;fair_value=[decimal]98.03},
    [ordered]@{id='O3';name='Robot labor';description='Optimus achieves repeat external deployments and commercial manufacturing scale while autonomy does not become Tesla primary cash engine.';probability=[decimal]0.05;fair_value=[decimal]70.64},
    [ordered]@{id='O4';name='Vehicle revival';description='Affordable vehicles, Semi and supervised FSD restore utilization and vehicle and software cash economics without transformative autonomy or robotics.';probability=[decimal]0.17;fair_value=[decimal]46.97},
    [ordered]@{id='O5';name='Energy engine';description='Megapack, Powerwall, grid services and data-center storage become the main incremental cash engine while automotive remains mature.';probability=[decimal]0.25;fair_value=[decimal]31.81},
    [ordered]@{id='O6';name='Commodity squeeze';description='Vehicle and software differentiation erodes, energy cannot offset pricing and capex pressure, and Tesla remains solvent while cutting investment toward maintenance.';probability=[decimal]0.12;fair_value=[decimal]10.05},
    [ordered]@{id='O7';name='Funding rupture';description='Losses and investment consume liquidity before a durable cash engine emerges, causing default, restructuring or a coercive recapitalization with no modeled common recovery.';probability=[decimal]0.03;fair_value=[decimal]0.00}
)
$json = $jsonRows | ConvertTo-Json -Depth 3
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 7) { throw 'JSON row count failed.' }
$allowedFields = @('id','name','description','probability','fair_value')
foreach ($row in $parsed) {
    $fields = @($row.PSObject.Properties.Name)
    if ($fields.Count -ne 5 -or @($fields | Where-Object { $_ -notin $allowedFields }).Count -ne 0) {
        throw "JSON schema failed for $($row.id)"
    }
    $tableRow = $finalResults | Where-Object { $_.ID -eq $row.id }
    Assert-Near "JSON probability $($row.id)" ([decimal]$row.probability) ([decimal]$tableRow.Probability)
    Assert-Near "JSON value $($row.id)" ([decimal]$row.fair_value) $expectedRounded[$row.id]
}
if (($parsed.id | Select-Object -Unique).Count -ne 7) { throw 'JSON IDs are not unique.' }

Write-Output ('BASELINE Revenue={0:N0} NI={1:N0} DA={2:N0} Capex={3:N0} WC={4:N0} SBC={5:N0} Borrow={6:N0} OwnerCash={7:N0}' -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmSBC,$ttmBorrow,$ttmOwnerCash)
Write-Output ('R2 funding cost={0:N6}' -f $reviewFundingCost)
foreach ($result in $finalResults | Sort-Object ID) {
    Write-Output ('{0} original={1:N6} costCorrected={2:N6} final={3:N6} R2effect={4:N6} R1effect={5:N6} rounded={6:N2}' -f $result.ID,$result.Original,$result.CostCorrected,$result.Final,$result.R2Effect,$result.R1Effect,$expectedRounded[$result.ID])
}
Write-Output ('CHECKS MaxBSError={0:N12} Probability={1:N12} WeightedExact={2:N9} WeightedRoundedInputs={3:N9} FinalRounded={4:N2}' -f $maxBalanceSheetError,$probabilityTotal,$weightedExact,$weightedFromRoundedTable,([math]::Round([double]$weightedExact,2,[MidpointRounding]::AwayFromZero)))
Write-Output ('TIMING first={0:yyyy-MM-dd} last={1:yyyy-MM-dd}; JSON rows={2} fields=5 uniqueIDs={3}' -f $periodEnds[0],$periodEnds[9],$parsed.Count,($parsed.id|Select-Object -Unique).Count)
Write-Output 'FINAL_JSON'
Write-Output $json
