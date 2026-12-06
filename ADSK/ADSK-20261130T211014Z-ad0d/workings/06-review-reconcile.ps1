$ErrorActionPreference = 'Stop'

# Millions of USD or shares. The tax rate and prior portfolio credit come from Model.
$saleProceeds = [decimal]286
$guidedQ4PortfolioGainPerShare = [decimal]0.12
$filedQ3DilutedShares = [decimal]210
$probabilityTolerance = [decimal]0.000000001
$comparisonTolerance = [decimal]0.000001
$invariant = [cultureinfo]::InvariantCulture
$folder = Split-Path $PSScriptRoot

# Verify decimal discount factors before rebuilding the outcomes.
$knownFactor = [decimal]1
foreach ($period in 1..2) { $knownFactor *= [decimal]1.10 }
$knownResult = [decimal]::Round([decimal]100 / $knownFactor, 6)
if ($knownResult -ne [decimal]82.644628) { throw 'Known discounting check failed.' }
Write-Output "Known check: $knownResult"

# This independent engine reads only Model's driver literals and transcribed filings.
$refuteChecks = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
$refuteText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $folder '04-refute.md')
$compareText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $folder '05-compare.md')
$weighText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $folder '02-weigh.md')

function Get-Section([string]$Text, [string]$Heading) {
    $section = [regex]::Match($Text, ('(?ms)^## ' + [regex]::Escape($Heading) + '\s*\r?\n(.*?)(?=^## |\z)'))
    if (-not $section.Success) { throw "Missing section $Heading." }
    $section.Groups[1].Value
}

function Read-TableRows([string]$Section, [string]$KeyPattern) {
    foreach ($line in ($Section -split '\r?\n')) {
        if ($line -match ('^\|\s*' + $KeyPattern + '\s*\|')) {
            $cells = @($line.Trim().Trim('|').Split('|').Trim())
            ,$cells
        }
    }
}

function Read-DecimalCell([string]$Cell) {
    [decimal]::Parse($Cell.Trim().TrimStart('$'), $invariant)
}

function Read-OutcomeTable([string]$Document) {
    $table = [ordered]@{}
    foreach ($row in @(Read-TableRows (Get-Section $Document 'Outcome table') '[A-E]')) {
        if ($row.Count -ne 4 -or [string]::IsNullOrWhiteSpace($row[1]) -or $table.Contains($row[0])) {
            throw "Malformed or duplicate outcome row: $($row -join '|')."
        }
        if ($row[3] -notmatch '^\$\d+\.\d{2}$') { throw 'Outcome value must be printed to the cent.' }
        $table.Add($row[0], [pscustomobject]@{
            Name = $row[1]
            Probability = Read-DecimalCell $row[2]
            Value = Read-DecimalCell $row[3]
        })
    }
    if ($table.Count -ne 5) { throw 'Expected five unique outcome IDs.' }
    $table
}

function Assert-Review([decimal]$Actual, [decimal]$Expected, [string]$Label, [decimal]$Tolerance=0) {
    if ([math]::Abs($Actual-$Expected) -gt $Tolerance) { throw "$Label expected $Expected, got $Actual." }
}

$refuteTable = Read-OutcomeTable $refuteText
$compareTable = Read-OutcomeTable $compareText
$weighOutcomes = [ordered]@{}
foreach ($row in @(Read-TableRows (Get-Section $weighText 'Outcomes') '[A-E]')) {
    $weighOutcomes.Add($row[0], [pscustomobject]@{Name=$row[1]; Probability=(Read-DecimalCell $row[3])})
}
$compareSensitivity = @{}
foreach ($row in @(Read-TableRows (Get-Section $compareText 'Sensitivities') '[A-E]')) {
    if ($row.Count -ne 5) { throw 'Malformed Compare sensitivity row.' }
    $compareSensitivity.Add($row[0], @(foreach ($cell in $row[1..4]) { Read-DecimalCell $cell }))
}

# Check Refute's first finding and all seven corrected cells against Model's published schedule.
$contraction = $refuteChecks | Where-Object { $_ -is [string] -and $_ -like 'C declining AutoCAD periods:*' }
if ($contraction -ne 'C declining AutoCAD periods: 3, 4, 5, 6, 7') { throw 'R1 duration did not reproduce.' }
$r2Changes = @(
    'A P5 MaintainX: 293 -> 292'
    'B P4 EBIT: 3178 -> 3177'
    'B P7 WC investment: 157 -> 156'
    'B P9 Capex: 272 -> 271'
    'D P5 D&A: 155 -> 154'
    'D P7 Op liabilities: 5060 -> 5059'
    'D P10 Gross profit: 6527 -> 6526'
)
$differences = @($refuteChecks | Where-Object { $_ -is [string] -and $_ -match '^[A-D] P\d+ .+ \(unrounded' })
foreach ($expectedCell in $r2Changes) {
    $hit = @($differences | Where-Object { $_.StartsWith($expectedCell+' (') })
    if ($hit.Count -ne 1) { throw "R2 cell did not reproduce: $expectedCell." }
}
if ($differences.Count -ne $r2Changes.Count) { throw 'Unexpected differences in Model annual schedules.' }
Write-Output $contraction
Write-Output $differences

# Convert the sale from an already credited private asset into net cash.
$gainProxy = $guidedQ4PortfolioGainPerShare * $filedQ3DilutedShares
$soldBookProxy = $saleProceeds - $gainProxy
$cashTaxProxy = $gainProxy * $policy.Tax
$newLiquid = $openingLiquid + $saleProceeds - $cashTaxProxy
$newPrivateBook = [decimal]$october.Private - $soldBookProxy
if ($newPrivateBook -lt 0) { throw 'Implied private portfolio carrying amount is negative.' }
$refuteExcess = $excess
$excess = $newLiquid - $policy.OperatingCash + $newPrivateBook * $policy.PrivateCredit
$changeInExcess = $excess - $refuteExcess
$newRecoveryAssets = $distress.Franchise + $newLiquid*$distress.Liquid + $october.Receivables*$distress.AR +
    $october.Prepaids*$distress.Prepaid + $october.PPE*$distress.PPE + $newPrivateBook*$distress.Private
$netRecovery = $newRecoveryAssets - $claimPool
$reviewRecoveryRaw = $netRecovery * (Get-PVFactor $r $distress.Year) / $shares
Write-Output ("Opening: October liquid {0:F3}, modeled November movement {1:F3}, gross proceeds {2:F3}, gain proxy {3:F3}, tax proxy {4:F3}, remaining private book {5:F3}, revised excess {6:F3}, effect {7:F3}" -f
    $liquidOctober, ($openingLiquid-$liquidOctober), $saleProceeds, $gainProxy, $cashTaxProxy, $newPrivateBook, $excess, $changeInExcess)
Write-Output ("E: assets {0:F6}, claims {1:F6}, residual {2:F6}, raw price {3:F6}" -f $newRecoveryAssets,$claimPool,$netRecovery,$reviewRecoveryRaw)
Write-Output ("Baseline: TTM revenue {0}, EBIT {1}, NI {2}, D&A {3}, capex {4}, SBC {5}, reported FCF {6}; Oct capital {7}; L {8:P6}" -f
    $ttm.Revenue,$ttm.EBIT,$ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.SBC,$ttm.FCF,$invested,$leverageShare)

$fullWeighted = [decimal]0
$printedWeighted = [decimal]0
$probabilityTotal = [decimal]0
foreach ($id in $compareTable.Keys) {
    $priorRow = $refuteTable[$id]
    $publishedRow = $compareTable[$id]
    if ($publishedRow.Name -cne $priorRow.Name -or $publishedRow.Name -cne $weighOutcomes[$id].Name) {
        throw "$id name differs across stages."
    }
    $chance = $publishedRow.Probability
    Assert-Review $chance $priorRow.Probability "$id prior probability"
    Assert-Review $chance $weighOutcomes[$id].Probability "$id Weigh probability"
    if ($chance -lt 0 -or $chance -gt 1 -or ($chance % [decimal]0.01) -ne 0) { throw "$id invalid probability." }
    if ($chance -ge [decimal]0.10 -and ($chance % [decimal]0.05) -ne 0) { throw "$id probability requires a 0.05 step." }

    if ($id -eq 'E') {
        $fullValue = [math]::Max([decimal]0,$reviewRecoveryRaw)
        $valueBefore = $eValue
        $sens = @([math]::Max([decimal]0,$netRecovery*(Get-PVFactor ($r-[decimal]0.01) $distress.Year)/$shares)
            [math]::Max([decimal]0,$netRecovery*(Get-PVFactor ($r+[decimal]0.01) $distress.Year)/$shares)
            $fullValue
            $fullValue)
    } else {
        $path = Compute-Case $id $r
        $fullValue = $path.Value
        $valueBefore = ($path.YearsPV + $path.TerminalPV + $refuteExcess) / $shares
        $sens = @((Compute-Case $id ($r-[decimal]0.01)).Value
            (Compute-Case $id ($r+[decimal]0.01)).Value
            (Compute-Case $id $r -ZeroDebtFlow).Value
            (Compute-Case $id $r -Freeze).Value)

        $pvFactor = [decimal]1
        $explicitPV = [decimal]0
        foreach ($annual in $path.Annual) {
            $netInvestment = $annual.Capex - $annual.DA + $annual.WC + $annual.Other
            $cash = $annual.NI - $netInvestment + $annual.NetDebt
            Assert-Review $cash $annual.CF "$id P$($annual.P) cash flow tie" $comparisonTolerance
            $pvFactor *= 1+$r
            $explicitPV += $cash / $pvFactor
        }
        $g = $drivers[$id].g
        $termInvestment = $g / $path.R * $path.NOPAT
        $terminalCash = $path.NextNI - (1-$leverageShare)*$termInvestment
        $terminal = $terminalCash / ($r-$g)
        Assert-Review $termInvestment $path.NextCAP "$id terminal investment" $comparisonTolerance
        Assert-Review ($terminal/$pvFactor) $path.TerminalPV "$id terminal PV" $comparisonTolerance
        Assert-Review $explicitPV $path.YearsPV "$id cash flow PV" $comparisonTolerance
        Assert-Review (($explicitPV + $terminal/$pvFactor + $excess)/$shares) $fullValue "$id total equity" $comparisonTolerance
        Write-Output ("{0}: P1 sales {1:F6}, P1 NI {2:F6}, P1 owner cash {3:F6}, P10 factor {4:F10}, P11 NOPAT {5:F6}, P11 investment {6:F6}, P11 owner cash {7:F6}, terminal {8:F6}, term PV {9:F6}, explicit PV {10:F6}" -f
            $id,$path.Annual[0].Revenue,$path.Annual[0].NI,$path.Annual[0].CF,$pvFactor,$path.NOPAT,$termInvestment,$terminalCash,$terminal,$path.TerminalPV,$explicitPV)
    }
    Assert-Review (Round-Cents $valueBefore) $priorRow.Value "$id Refute price"
    Assert-Review (Round-Cents $fullValue) $publishedRow.Value "$id Compare price"
    for ($index=0; $index -lt 4; $index++) {
        Assert-Review (Round-Cents $sens[$index]) $compareSensitivity[$id][$index] "$id sensitivity $index"
    }
    $probabilityTotal += $chance
    $fullWeighted += $chance * $fullValue
    $printedWeighted += $chance * $publishedRow.Value
    Write-Output ("{0}: probability {1:F2}, before {2:F8}, after {3:F8}, sensitivities {4}" -f
        $id,$chance,$valueBefore,$fullValue,(($sens | ForEach-Object { $_.ToString('0.00',$invariant) }) -join ', '))
}
Assert-Review $probabilityTotal 1 'Probability sum' $probabilityTolerance
$weightedLine = [regex]::Match((Get-Section $compareText 'Outcome table'), '(?m)^\|\s*\|.*?\|[^|]+\|\s*\*\*\$(\d+\.\d{2})\*\*\s*\|')
if (-not $weightedLine.Success) { throw 'Missing published weighted value.' }
$printedPrice = Read-DecimalCell $weightedLine.Groups[1].Value
Assert-Review (Round-Cents $printedWeighted) $printedPrice 'Weighted value from printed outcomes'
Assert-Review (Round-Cents $fullWeighted) $printedPrice 'Weighted value from full model precision'
$weightedEffect = $fullWeighted - $weighted
Assert-Review $weightedEffect (($probabilityTotal-$compareTable.E.Probability)*$changeInExcess/$shares) 'C1 weighted effect' $comparisonTolerance
Assert-Review (Round-Cents $weightedEffect) ([decimal]0.40) 'C1 displayed weighted effect'

# Reconcile every logged transition, including the no-price C2 commercial refinement.
$logged = @{}
foreach ($row in @(Read-TableRows (Get-Section $compareText 'Change log') 'C[12]')) {
    if ($row.Count -ne 4) { throw 'Malformed Compare change log.' }
    $finding, $id, $probabilityCell, $priceCell = $row
    $logged.Add("$finding/$id", $true)
    $before = $compareTable[$id]
    if ($finding -eq 'C1') { $before = $refuteTable[$id] }
    $after = $compareTable[$id]
    $arrows = @{ Probability = $probabilityCell; Value = $priceCell }
    foreach ($field in $arrows.Keys) {
        $values = $arrows[$field] -split [string][char]0x2192
        if ($values.Count -ne 2) { throw 'Change log lacks a transition.' }
        Assert-Review (Read-DecimalCell $values[0]) $before.$field "$finding $id $field before"
        Assert-Review (Read-DecimalCell $values[1]) $after.$field "$finding $id $field after"
    }
}
foreach ($id in $compareTable.Keys) {
    if (-not $logged.ContainsKey("C1/$id")) { throw "Missing C1 log row for $id." }
}
foreach ($id in 'A','B','C') {
    if (-not $logged.ContainsKey("C2/$id")) { throw "Missing C2 log row for $id." }
}
if ($logged.Count -ne 8) { throw 'Unexpected Compare change log entries.' }

Write-Output ('Probability sum {0:F9}, weighted from printed {1:F8}, full weighted {2:F8}, C1 effect {3:F8}' -f
    $probabilityTotal,$printedWeighted,$fullWeighted,$weightedEffect)

# Print the handoff JSON with exact field casing and the same cents as the table.
$jsonRows = foreach ($row in $compareTable.Values) {
    $quotedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {"name": '+$quotedName+', "probability": '+$row.Probability.ToString('0.00',$invariant)+
        ', "fair_value": '+$row.Value.ToString('0.00',$invariant)+'}'
}
$handoff = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $handoff
$outcomeIDs = @($compareTable.Keys)
if ($parsed -isnot [array] -or $parsed.Count -ne $compareTable.Count -or -not $handoff.StartsWith('[') -or -not $handoff.EndsWith(']')) {
    throw 'JSON handoff shape differs.'
}
for ($index=0; $index -lt $parsed.Count; $index++) {
    $item = $parsed[$index]
    $expected = $compareTable[$outcomeIDs[$index]]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $item.name -cne $expected.Name) {
        throw 'JSON field set or outcome name differs.'
    }
    if ($item.probability -is [string] -or $item.fair_value -is [string]) { throw 'JSON fields must be numeric.' }
    Assert-Review ([decimal]$item.probability) $expected.Probability 'JSON probability'
    Assert-Review ([decimal]$item.fair_value) $expected.Value 'JSON fair value'
}
Write-Output $handoff
