[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$rebuild = Join-Path $PSScriptRoot '03-refute-rebuild.ps1'
$originalPrices = @(321.96d, 589.71d, 183.43d, 270.87d, 0d)
$originalSensitivity = @{
    A = @(384.16d, 277.29d, 306.84d, 307.12d)
    B = @(724.46d, 493.93d, 574.71d, 571.40d)
    C = @(214.00d, 161.33d, 175.37d, 173.70d)
    D = @(321.99d, 234.13d, 258.13d, 256.53d)
    E = @(0d, 0d, 0d, 0d)
}
$annualRevenue = @(11.183d, 12.701d, 14.6d)
$annualIncome = @(1.673d, 2.540d, 3.3d)
$quarterRevenue = @(2.852d, 3.146d)
$quarterIncome = @(.4992d, .6717d)
$stub = 41d / 92d
$growth = .035d
$tolerance = .000000001d
$invariant = [Globalization.CultureInfo]::InvariantCulture

function Fixed([decimal]$Value,[int]$Places=2) {
    $Value.ToString("F$Places",$invariant)
}
function Cents([decimal]$Value) { [decimal]::Round($Value,2) }
function Check([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $tolerance) { throw "Mismatched $Label ($Actual versus $Expected)." }
}

$stages = @(foreach ($step in 0..4) { & $rebuild -Stage $step })
$base = $stages[0]
$final = $stages[-1]
$sample = @(@{RateShift=-.01d}, @{RateShift=.01d}, @{NoBorrowing=$true}, @{HoldRatios=$true})
$sensBefore = @(foreach($test in $sample) { & $rebuild -Stage 0 @test })
$sensAfter = @(foreach($test in $sample) { & $rebuild @test })
$quoteRows = [Collections.Generic.List[string]]::new()
$changeRows = [Collections.Generic.List[string]]::new()
$schedule = [Collections.Generic.List[string]]::new()
$table = [Collections.Generic.List[string]]::new()
$probability = 0d
$totalPrinted = 0d

$table.Add('## Workings and final outcomes')
$table.Add('')
$table.Add('| ID | Name | Original published | Original rebuilt | Corrected | Probability |')
$table.Add('|---|---|---:|---:|---:|---:|')
for ($i=0; $i -lt $final.Paths.Count; $i++) {
    $old = $base.Paths[$i]
    $new = $final.Paths[$i]
    Check (Cents $old.Value) $originalPrices[$i] "the published baseline for $($old.ID)"
    $probability += $new.Probability
    $totalPrinted += $new.Probability * (Cents $new.Value)
    if ($new.Probability -ge .10d) { Check ($new.Probability % .05d) 0d "the probability step for $($new.ID)" }
    else { Check ($new.Probability % .01d) 0d "the probability step for $($new.ID)" }
    $table.Add(('| {0} | {1} | {2} | {3} | {4} | {5} |' -f $new.ID,$new.Name,(Fixed $originalPrices[$i]),(Fixed $old.Value),(Fixed $new.Value),(Fixed $new.Probability)))
    $quoteRows.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $new.Name,(Fixed $new.Probability),(Fixed $new.Value)))
    for ($testIndex=0; $testIndex -lt $sample.Count; $testIndex++) {
        Check (Cents $sensBefore[$testIndex].Paths[$i].Value) $originalSensitivity[$new.ID][$testIndex] "the old sensitivity for $($new.ID)"
    }
    if ($null -eq $new.Rows) { continue }

    $schedule.Add("### $($new.ID) $($new.Name)")
    $schedule.Add('')
    $schedule.Add('| P | EDA / S&A / IP | Sales | EBIT % | Interest / tax | Net income | D&A / capex | WC use / other | Borrowing | Owner CF / PV | Capital / debt / equity |')
    $schedule.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $discountFactor = 1d
    $pvTotal = 0d
    $capital = $final.OpeningCapital
    foreach ($row in $new.Rows) {
        $discountFactor *= 1d + $final.Discount
        $pvTotal += $row.OCF / $discountFactor
        Check ($row.Debt + $row.Equity) $row.Capital "$($new.ID) balance sheet $($row.Period)"
        Check ($row.EDA + $row.Sim + $row.IP) $row.Revenue "$($new.ID) revenue $($row.Period)"
        Check ($row.Revenue - $row.COGS - $row.RD - $row.SM - $row.GA - $row.SBC - $row.AcqAmort - $row.Restruct) $row.EBIT "$($new.ID) EBIT $($row.Period)"
        Check ($row.EBIT - $row.Interest - $row.Tax) $row.NetIncome "$($new.ID) net income $($row.Period)"
        Check ($row.NetIncome + $row.DandA - $row.Capex - $row.WCUse - $row.Other + $row.DebtFlow) $row.OCF "$($new.ID) owner cash $($row.Period)"
        Check ($row.Capital - $capital) $row.NetInvestment "$($new.ID) investment $($row.Period)"
        $capital = $row.Capital
        $columns = @(
            ($row.EDA, $row.Sim, $row.IP | ForEach-Object { Fixed $_ }) -join ' / '
            Fixed $row.Revenue
            Fixed (100d*$row.Margin)
            ($row.Interest, $row.Tax | ForEach-Object { Fixed $_ }) -join ' / '
            Fixed $row.NetIncome
            ($row.DandA, $row.Capex | ForEach-Object { Fixed $_ }) -join ' / '
            ($row.WCUse, $row.Other | ForEach-Object { Fixed $_ }) -join ' / '
            Fixed $row.DebtFlow
            ($row.OCF, $row.PV | ForEach-Object { Fixed $_ }) -join ' / '
            ($row.Capital, $row.Debt, $row.Equity | ForEach-Object { Fixed $_ }) -join ' / '
        )
        $schedule.Add('| ' + $row.Period + ' | ' + ($columns -join ' | ') + ' |')
    }
    Check ($new.TerminalNOPAT * $growth / $new.R) $new.TerminalInvest "$($new.ID) terminal investment"
    Check ($new.TerminalNI - $new.TerminalInvest * (1d-$final.L)) $new.TerminalCF "$($new.ID) terminal owner cash"
    $terminalPV = $new.TerminalCF / ($final.Discount - $growth) / $discountFactor
    Check $terminalPV $new.TerminalPV "$($new.ID) terminal PV"
    Check (($pvTotal + $terminalPV + $final.Excess) / $final.Shares) $new.Value "$($new.ID) final value"
    $start = $new.Rows[0]
    $finish = $new.Rows[9]
    $incremental = ($finish.EBIT - $start.EBIT + $finish.AcqAmort - $start.AcqAmort + $finish.Restruct - $start.Restruct) / ($finish.Revenue - $start.Revenue)
    $schedule.Add('')
    $schedule.Add(('P1 adjusted costs {0}, acquisition amortization {1}, restructuring {2}, interest {3}. P1-to-P10 incremental EBIT excluding acquired amortization and restructuring {4}%. Terminal NOPAT {5}, total investment {6}, owner cash {7}, explicit PV {8}, terminal PV {9}, P10 IP {10}.' -f (Fixed ($start.COGS+$start.RD+$start.SM+$start.GA) 4),(Fixed $start.AcqAmort 4),(Fixed $start.Restruct 4),(Fixed $start.Interest 4),(Fixed (100d*$incremental)),(Fixed $new.TerminalNOPAT 4),(Fixed $new.TerminalInvest 4),(Fixed $new.TerminalCF 4),(Fixed $pvTotal 4),(Fixed $terminalPV 4),(Fixed $finish.IP 4)))
    $schedule.Add('')
}
Check $probability 1d 'the probability sum'
Check (Cents $totalPrinted) (Cents $final.Weighted) 'the published weighted value'
$table.Add('')
$table.Add(('Printed row weighted value {0} and model weighted value {1}, both round to {2}.' -f (Fixed $totalPrinted 6),(Fixed $final.Weighted 6),(Fixed $totalPrinted)))

$payload = "[`n" + ($quoteRows -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $payload
if ($decoded.Count -ne $final.Paths.Count) { throw 'The JSON path count is wrong.' }
for ($i=0; $i -lt $decoded.Count; $i++) {
    $props = @($decoded[$i].PSObject.Properties.Name)
    $path = $final.Paths[$i]
    if (($props -join ',') -cne 'name,probability,fair_value' -or $decoded[$i].name -cne $path.Name) { throw 'JSON schema or name does not match.' }
    Check $decoded[$i].probability $path.Probability 'published JSON probability'
    Check $decoded[$i].fair_value (Cents $path.Value) 'published JSON fair value'
}

$changeRows.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$changeRows.Add('|---|---|---:|---:|')
$effects = foreach ($step in 1..4) {
    $before = $stages[$step-1]
    $after = $stages[$step]
    $effect = $after.Weighted - $before.Weighted
    for ($i=0; $i -lt $after.Paths.Count; $i++) {
        $old = $before.Paths[$i]
        $new = $after.Paths[$i]
        if ($old.Value -eq $new.Value -and $old.Probability -eq $new.Probability) { continue }
        $changeRows.Add(('| F{0} | {1} | {2} -> {3} | {4} -> {5} |' -f $step,$new.ID,(Fixed $old.Probability),(Fixed $new.Probability),(Fixed $old.Value),(Fixed $new.Value)))
    }
    'F{0} {1:+0.00;-0.00;0.00}, unrounded {1:+0.000000;-0.000000;0.000000}' -f $step,$effect
}
$table.Add('')
$table.Add('## Finding effects and change log')
$table.Add('')
foreach ($effect in $effects) { $table.Add($effect) }
$table.Add('')
$table.AddRange($changeRows)
$table.Add('')
$table.Add('## Sensitivities')
$table.Add('')
$table.Add('| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Freeze pre-fade |')
$table.Add('|---|---:|---:|---:|---:|')
for ($i=0; $i -lt $final.Paths.Count; $i++) {
    $values = foreach ($test in $sensAfter) { Fixed $test.Paths[$i].Value }
    $table.Add('| ' + $final.Paths[$i].ID + ' | ' + ($values -join ' | ') + ' |')
}

$quarterRevenue += $quarterRevenue[-1] * $annualRevenue[-1] / $annualRevenue[-2]
$quarterIncome += $quarterIncome[-1] * $annualIncome[-1] / $annualIncome[-2]
$table.Add('')
$table.Add(('FY29 January analog revenue {0} and net income {1}.' -f (Fixed $quarterRevenue[-1] 6),(Fixed $quarterIncome[-1] 6)))
$table.Add('')
$table.Add('| Period | Series | Revenue | Net income | EPS |')
$table.Add('|---|---|---:|---:|---:|')
$gaps = foreach ($i in 0..1) {
    $rev = $annualRevenue[$i] + $stub*($quarterRevenue[$i+1]-$quarterRevenue[$i])
    $ni = $annualIncome[$i] + $stub*($quarterIncome[$i+1]-$quarterIncome[$i])
    $primary = $final.Paths[0].Rows[$i]
    $weight = 0d
    $weightedRev = 0d
    $weightedNi = 0d
    foreach ($path in $final.Paths) {
        if ($null -eq $path.Rows) { continue }
        $weight += $path.Probability
        $weightedRev += $path.Probability * $path.Rows[$i].Revenue
        $weightedNi += $path.Probability * $path.Rows[$i].NetIncome
    }
    $table.Add(('| P{0} | Consensus rebased | {1} | {2} | {3} |' -f ($i+1),(Fixed $rev 4),(Fixed $ni 4),(Fixed ($ni/$final.Shares))))
    $table.Add(('| P{0} | Weighted conditional on going concern | {1} | {2} | {3} |' -f ($i+1),(Fixed ($weightedRev/$weight) 4),(Fixed ($weightedNi/$weight) 4),(Fixed ($weightedNi/$weight/$final.Shares))))
    $table.Add(('| P{0} | A | {1} | {2} | {3} |' -f ($i+1),(Fixed $primary.Revenue 4),(Fixed $primary.NetIncome 4),(Fixed ($primary.NetIncome/$final.Shares))))
    $gap = $ni - $primary.NetIncome
    $scale = ($rev-$primary.Revenue) * $primary.NetIncome/$primary.Revenue
    '| P{0} | {1} | {2} | {3} |' -f ($i+1),(Fixed $gap 4),(Fixed $scale 4),(Fixed ($gap-$scale) 4)
}
$table.Add('')
$table.Add('| Period | Consensus minus A net income | Scale | Basis plus margin |')
$table.Add('|---|---:|---:|---:|')
foreach ($g in $gaps) { $table.Add($g) }
$table.Add('')
$table.Add(('Discount {0}, excess {1}, L {2}, opening capital {3}, opening debt {4}, opening stub cash {5}, shares in billions {6}.' -f (Fixed $final.Discount 4),(Fixed $final.Excess 9),(Fixed $final.L 9),(Fixed $final.OpeningCapital 8),(Fixed $final.OpeningDebt 6),(Fixed $final.StubCash 8),(Fixed $final.Shares 6)))

$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding utf8
$schedule | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.md') -Encoding utf8
$payload | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8
$table
$payload
