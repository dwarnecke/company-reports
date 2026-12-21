$ErrorActionPreference = 'Stop'
$calculator = Join-Path $PSScriptRoot '03-refute-rebuild.ps1'
$marketScreenerNetSales = @(43.976,48.120,53.044)
$marketScreenerIncome = @(5.131,6.717,8.421)
$marketScreenerQ1NetSales = @(8.445,9.343)
$marketScreenerQ1Income = @(.7741,.935)
$lastRevenues = 47.704
$lastEquipmentSales = 41.292
$lastQ1Revenue = 9.611
$lastQ1EquipmentSales = 8.001
$daysPerFiscalQuarter = 91

$stages = @(
    (& $calculator -NoFiles -AsData),
    (& $calculator -NoFiles -AsData -FixCash),
    (& $calculator -NoFiles -AsData -FixCash -FixCalendar),
    (& $calculator -NoFiles -AsData -FixCash -FixCalendar -FixCapacity),
    (& $calculator -NoFiles -AsData -FixCash -FixCalendar -FixCapacity -FixTrust),
    (& $calculator -AsData -ApplyCorrections)
)
$final = $stages[-1]
$culture = [Globalization.CultureInfo]::InvariantCulture
function Number([double]$value,[int]$places=2) { $value.ToString("F$places",$culture) }
function Write-Table([string]$file,[string[]]$lines) {
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot $file) -Encoding UTF8
}

$log = @('| Finding | ID | Probability before → after | Value before → after |','|---|---|---:|---:|')
$effects = @()
for ($step=1; $step -lt $stages.Count; $step++) {
    $before = $stages[$step-1]
    $after = $stages[$step]
    $effects += [pscustomobject]@{Finding="F$step"; Effect=([decimal]$after.Weighted-[decimal]$before.Weighted); NewWeighted=$after.Weighted}
    for ($j=0; $j -lt $after.Values.Count; $j++) {
        $a = $before.Values[$j]
        $b = $after.Values[$j]
        if ($a.Rebuilt -ne $b.Rebuilt -or $a.Probability -ne $b.Probability) {
            $log += "| F$step | $($b.ID) | $(Number $a.Probability) → $(Number $b.Probability) | $(Number $a.Rebuilt) → $(Number $b.Rebuilt) |"
        }
    }
}
Write-Table '03-refute-change-log.md' $log

$compact = @('| ID | P | Revenue | EBIT | NI | Capex | D&A | ΔWC | Other | Net borrowing | FCFE | IC / debt |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $final.Annual) {
    $capitalAndDebt = "$(Number $row.Capital) / $(Number $row.Debt)"
    $cells = @($row.Revenue,$row.EBIT,$row.NI,$row.Capex,$row.DA,$row.WCChange,$row.Other,$row.Borrowing,$row.OwnerCF | ForEach-Object { Number $_ })
    $compact += "| $($row.ID) | $($row.Period) | $($cells -join ' | ') | $capitalAndDebt |"
}
Write-Table '03-refute-corrected-schedules.md' $compact

$bridge = @('| ID | P5 / P10 revenue gap | P10 margin | R | Terminal NOPAT / investment / FCFE | Explicit PV / terminal PV |','|---|---:|---:|---:|---:|---:|')
$sens = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |','|---|---:|---:|---:|---:|')
$outcome = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$workings = @('| ID | Modeled value | Rebuilt before fixes | Recomputed after fixes |','|---|---:|---:|---:|')
$jsonRows = @()
foreach ($value in $final.Values) {
    if ($value.ID -ne 'F') {
        $p10 = $final.Annual | Where-Object {$_.ID -eq $value.ID -and $_.Period -eq 10}
        $bridge += "| $($value.ID) | $(Number (100*$value.Gap5) 1)% / $(Number (100*$value.Gap10) 1)% | $(Number (100*$p10.Margin))% | $(Number (100*$value.TermR))% | $(Number $value.TermNOPAT) / $(Number $value.TermInvestment) / $(Number $value.TermOwnerCF) | $(Number $value.PVExplicit) / $(Number $value.PVTerminal) |"
    }
    $sens += "| $($value.ID) | $(Number $value.LowRate) | $(Number $value.HighRate) | $(Number $value.NoBorrow) | $(Number $value.HeldPeak) |"
    $outcome += "| $($value.ID) | $($value.Name) | $(Number $value.Probability) | $(Number $value.Rebuilt) |"
    $before = $stages[0].Values | Where-Object ID -eq $value.ID
    $workings += "| $($value.ID) | $(Number $value.Modeled) | $(Number $before.Rebuilt) | $(Number $value.Rebuilt) |"
    $nameString = ConvertTo-Json -InputObject $value.Name -Compress
    $jsonRows += '  {"name": '+$nameString+', "probability": '+(Number $value.Probability)+', "fair_value": '+(Number $value.Rebuilt)+'}'
}
Write-Table '03-refute-valuation-tables.md' ($bridge+@('')+$workings+@('')+$sens+@('')+$outcome)
$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = $json | ConvertFrom-Json
$decimalWeight = [decimal]0
$printedWeighted = [decimal]0
foreach ($row in $parsed) {
    $decimalWeight += [decimal]$row.probability
    $printedWeighted += [decimal]$row.probability*[decimal]$row.fair_value
}
if ($decimalWeight -ne 1 -or $printedWeighted -ne [decimal]$final.Weighted) { throw 'Printed outcome table and JSON disagree.' }
Write-Table '03-refute-outcomes.json' @($json)

$marketScreenerQ1NetSales += $marketScreenerNetSales[2]*$marketScreenerQ1NetSales[1]/$marketScreenerNetSales[1]
$marketScreenerQ1Income += $marketScreenerIncome[2]*$marketScreenerQ1Income[1]/$marketScreenerIncome[1]
$tables = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$going = @($final.Values | Where-Object ID -ne F)
$survival = ($going | Measure-Object Probability -Sum).Sum
for ($i=1; $i -le 2; $i++) {
    $inWeight = $final.StubDays[$i-1]/$daysPerFiscalQuarter
    $outWeight = $final.StubDays[$i]/$daysPerFiscalQuarter
    $equipmentConsensus = $marketScreenerNetSales[$i-1]-$marketScreenerQ1NetSales[$i-1]*$inWeight+$marketScreenerQ1NetSales[$i]*$outWeight
    $revenueBridge = $lastRevenues-$lastEquipmentSales+($lastQ1Revenue-$lastQ1EquipmentSales)*($outWeight-$inWeight)
    $consensusRevenue = $equipmentConsensus+$revenueBridge
    $consensusIncome = $marketScreenerIncome[$i-1]-$marketScreenerQ1Income[$i-1]*$inWeight+$marketScreenerQ1Income[$i]*$outWeight
    $modelRevenue = "P${i}Revenue"
    $modelIncome = "P${i}NetIncome"
    $weightedRev = ($going | ForEach-Object { $_.$modelRevenue*$_.Probability/$survival } | Measure-Object -Sum).Sum
    $weightedIncome = ($going | ForEach-Object { $_.$modelIncome*$_.Probability/$survival } | Measure-Object -Sum).Sum
    $tables += "| $i | Consensus, consolidated sales proxy | $(Number $consensusRevenue) | $(Number $consensusIncome) | $(Number ($consensusIncome/$final.Shares)) |"
    $tables += "| $i | Weighted going concerns | $(Number $weightedRev) | $(Number $weightedIncome) | $(Number ($weightedIncome/$final.Shares)) |"
    $tables += "| $i | Fleet Renewal | $(Number $going[0].$modelRevenue) | $(Number $going[0].$modelIncome) | $(Number ($going[0].$modelIncome/$final.Shares)) |"
    "Rebased equipment sales P${i}: $(Number $equipmentConsensus), adjustment $(Number $revenueBridge)"
}
Write-Table '03-refute-consensus.md' $tables
$effects | Format-Table -AutoSize
"Verified probability sum $decimalWeight, weighted fair value $(Number $printedWeighted), before rounding $printedWeighted"
"Fiscal ends $(($final.FiscalClose | ForEach-Object { $_.ToString('yyyy-MM-dd') }) -join ', ')"
"Stub days $($final.StubDays -join ', ')"

