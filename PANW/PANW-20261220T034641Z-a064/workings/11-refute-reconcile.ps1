$ErrorActionPreference = 'Stop'
$shareCount = 0.838
$asOf = [datetime]'2026-12-19'
$research = @{A=@(27,51);B=@(34,76);C=@(19,27);D=@(21,35);E=@(16,24)}
$consensusQuarter = [ordered]@{
    FY27Q2 = @(3.546,.2470)
    FY27Q3 = @(3.619,.2244)
    FY27Q4 = @(3.957,.3483)
    FY28Q1 = @(3.933,.4292)
    FY28Q2 = @(4.056,.4686)
    FY28Q3 = @(4.137,.4359)
    FY28Q4 = @(4.531,.5854)
    FY29Q1 = @(4.511,.5566)
}
$consensusFY29 = @(19.265,2.649)
$outsideCashFlow = @(1.4,1.7,2.0,2.4,2.4,2.4,2.3,2.1,1.7,1.3)
$outsideWacc = .09
$outsideGrowth = .035
$outsideShare = .6815
$outsideNetCash = .014

$paths = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '09-refute-values.csv')
$annual = @{}
$weight = [decimal]0
foreach($case in $paths) {
    $weight += [decimal]$case.Probability
    if($case.ID -eq 'F'){continue}
    $annual[$case.ID] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "09-refute-$($case.ID).csv"))
    foreach($year in $annual[$case.ID]) {
        $gap = [double]$year.OpAssets - [double]$year.OpLiabilities - [double]$year.Debt - [double]$year.Equity
        if([math]::Abs($gap)-gt 1e-8){throw "Balance failure $($case.ID) period $($year.P)"}
    }
}
if($weight -ne 1){throw "Outcome probability is $weight"}
function Format-Money([double]$n) { '{0:0.00}' -f $n }
function Format-Billion([double]$n) { '{0:0.000}' -f $n }
function Get-Weighted($cases, [string]$field) {
    $total = [decimal]0
    foreach($case in $cases){$total += ([decimal]$case.Probability * [decimal]$case.$field)}
    return $total
}
$old = Get-Weighted $paths 'Original'
$calendar = Get-Weighted $paths 'CalendarOnly'
$corrected = Get-Weighted $paths 'Corrected'
$effect1 = $calendar - $old
$effect2 = $corrected - $calendar
$op = @($paths | Where-Object ID -ne F)
$opWeight = ($op | Measure-Object -Property Probability -Sum).Sum
$remain = (([datetime]'2027-02-01') - $asOf.AddDays(1)).Days / 92.0
$front = ($asOf.AddYears(1).AddDays(1) - [datetime]'2027-11-01').Days / 92.0
$p1 = @()
$p2 = @()
$estimatedQ2 = @()
for($i=0; $i -lt 2; $i++) {
    $seasonalShare = $consensusQuarter.FY28Q2[$i] / ($consensusQuarter.FY28Q2[$i]+$consensusQuarter.FY28Q3[$i]+$consensusQuarter.FY28Q4[$i])
    $estimatedQ2 += ($consensusFY29[$i]-$consensusQuarter.FY29Q1[$i])*$seasonalShare
    $p1 += $remain*$consensusQuarter.FY27Q2[$i]+$consensusQuarter.FY27Q3[$i]+$consensusQuarter.FY27Q4[$i]+$consensusQuarter.FY28Q1[$i]+$front*$consensusQuarter.FY28Q2[$i]
    $p2 += $remain*$consensusQuarter.FY28Q2[$i]+$consensusQuarter.FY28Q3[$i]+$consensusQuarter.FY28Q4[$i]+$consensusQuarter.FY29Q1[$i]+$front*$estimatedQ2[$i]
}
$vcpPV = $outsideNetCash
for($i=0;$i -lt $outsideCashFlow.Count;$i++){$vcpPV+=$outsideCashFlow[$i]/[math]::Pow(1+$outsideWacc,$i+1)}
$vcpPV += $outsideCashFlow[-1]*(1+$outsideGrowth)/($outsideWacc-$outsideGrowth)/[math]::Pow(1+$outsideWacc,$outsideCashFlow.Count)
$tables = [System.Collections.Generic.List[string]]::new()
$tables.AddRange([string[]]@('## Workings','','| Outcome | Modeled value | Your recomputed value |','|---|---:|---:|'))
foreach($case in $paths){$tables.Add("| $($case.ID) | $(Format-Money $case.Original) | $(Format-Money $case.Rebuilt) |")}
$tables.AddRange([string[]]@('','## Consensus','','| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|'))
for($period=1;$period -le 2;$period++) {
    $outside = if($period -eq 1){$p1}else{$p2}
    $revenueField = "P"+$period+"Revenue"
    $incomeField = "P"+$period+"NI"
    $series = @(
       @('Rebased consensus',$outside[0],$outside[1]),
       @('Weighted going-concern model',((Get-Weighted $op $revenueField)/$opWeight),((Get-Weighted $op $incomeField)/$opWeight)),
       @('A. Platform Adoption',$paths[0].$revenueField,$paths[0].$incomeField)
    )
    foreach($row in $series){$tables.Add("| P$period | $($row[0]) | $(Format-Billion $row[1]) | $(Format-Billion $row[2]) | $(Format-Money ($row[2]/$shareCount)) |")}
}
$tables.AddRange([string[]]@('','## Sensitivities','','| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|'))
foreach($case in $op){$tables.Add("| $($case.ID) | $(Format-Money $case.Minus100) | $(Format-Money $case.Plus100) | $(Format-Money $case.NoBorrow) | $(Format-Money $case.HoldPeak) |")}
$tables.AddRange([string[]]@('','## Change log','','| Finding | ID | Probability before → after | Value before → after |','|---|---|---:|---:|'))
foreach($change in @(@('F1','Original','CalendarOnly'),@('F2','CalendarOnly','Corrected'))){
    foreach($case in $op){
        $before = [decimal]$case.($change[1])
        $after = [decimal]$case.($change[2])
        $tables.Add("| $($change[0]) | $($case.ID) | $($case.Probability) → $($case.Probability) | $(Format-Money $before) → $(Format-Money $after) |")
    }
}
$tables.Add('')
$tables.Add(('Weighted fair value {0}{1} per share.' -f [char]36,(Format-Money $corrected)))
$tables.AddRange([string[]]@('','## Outcome table','','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|'))
$json = @(
    foreach($case in $paths) {
        $tables.Add("| $($case.ID) | $($case.Name) | $(Format-Money $case.Probability) | $(Format-Money $case.Corrected) |")
        '  {"name": "'+$case.Name+'", "probability": '+(Format-Money $case.Probability)+', "fair_value": '+(Format-Money $case.Corrected)+'}'
    }
)
$json = @('[')+@($json -join (','+[Environment]::NewLine))+@(']')
$check = ($json -join [Environment]::NewLine) | ConvertFrom-Json
$weightedJson = Get-Weighted $check 'fair_value'
if($weightedJson -ne $corrected -or [decimal]($check|Measure-Object -Property probability -Sum).Sum -ne 1){throw 'JSON reconciliation failed'}
for($i=0;$i -lt $paths.Count;$i++) {
    if($check[$i].name -ne $paths[$i].Name -or [decimal]$check[$i].probability -ne [decimal]$paths[$i].Probability -or [decimal]$check[$i].fair_value -ne [decimal]$paths[$i].Corrected){throw "JSON row $i failed"}
}
$tables|Set-Content -LiteralPath (Join-Path $PSScriptRoot '11-refute-tables.md') -Encoding UTF8
$json|Set-Content -LiteralPath (Join-Path $PSScriptRoot '11-refute-outcomes.json') -Encoding UTF8

$display = [System.Collections.Generic.List[string]]::new()
$display.AddRange([string[]]@('## Corrected schedules','','| Period | Legacy amort. | A | B | C | D | E |','|---:|---:|---:|---:|---:|---:|---:|'))
for($p=0;$p -lt 20;$p++) {
    $cells = foreach($case in $op){
        $rows=$annual[$case.ID]
        if($p -ge $rows.Count){'—'; continue}
        $row=$rows[$p]
        ($row.NI,$row.NetInvestment,$row.NewDebt,$row.OwnerCF | ForEach-Object {Format-Money $_}) -join ' / '
    }
    $display.Add("| $($p+1) | $(Format-Money $annual.A[$p].LegacyAmort) | $($cells -join ' | ') |")
}
$display.AddRange([string[]]@('','| ID | P5 revenue, research / model | P10 revenue, research / model | Final EBIT margin | PV explicit | PV terminal | Terminal owner CF |','|---|---:|---:|---:|---:|---:|---:|'))
foreach($case in $op) {
    $targets=$research[$case.ID]
    $rows=$annual[$case.ID]
    $margin = '{0:P2}' -f [double]$rows[-1].Margin
    $display.Add("| $($case.ID) | $($targets[0]) / $(Format-Money $case.Year5) | $($targets[1]) / $(Format-Money $case.Year10) | $margin | $(Format-Money $case.PVExplicit) | $(Format-Money $case.PVTerminal) | $(Format-Money $case.TerminalCF) |")
}
$display|Set-Content -LiteralPath (Join-Path $PSScriptRoot '11-refute-schedules.md') -Encoding UTF8

'Printed weighted arithmetic | original {0:F5} | calendar {1:F5} | corrected {2:F5} | F1 {3:+0.00000;-0.00000} | F2 {4:+0.00000;-0.00000}' -f $old,$calendar,$corrected,$effect1,$effect2
'Consensus | start fraction {0:F6} | end fraction {1:F6} | FY29 Q2 estimated revenue {2:F6}, net income {3:F6}' -f $remain,$front,$estimatedQ2[0],$estimatedQ2[1]
'VCP DCF reconstruction from rounded FCFF and page inputs: {0:F2}' -f ($vcpPV/$outsideShare)
$display
$tables
$json
