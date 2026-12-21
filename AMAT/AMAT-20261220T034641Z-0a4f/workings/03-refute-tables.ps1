param([switch]$NoFiles)

$ErrorActionPreference = 'Stop'
$baseShares = [decimal]0.792127571
$excessAssets = 10.3876471058997
$baseDate = [datetime]'2026-12-19'
$fy27Q1Start = [datetime]'2026-10-25'
$fy27Q1End = [datetime]'2027-01-31'
$fy28Q1Start = [datetime]'2027-10-31'
$fy28Q1End = [datetime]'2028-01-30'
$fy29Q1Start = [datetime]'2028-10-29'
$fy29Q1End = [datetime]'2029-01-28'
# MarketScreener U.S. forecast tables, December 20 retrieval, USD billions.
$fyRevenue = @(48.170,58.152,63.868)
$fyNetIncome = @(15.164,19.102,21.069)
$q1Revenue = @(11.122,13.420)
$q1NetIncome = @(3.460,4.498)

function Format-Number([decimal]$value) { $value.ToString('0.00',[cultureinfo]::InvariantCulture) }
function Group-Values($row,[string[]]$keys) { ($keys | ForEach-Object { Format-Number $row.$_ }) -join '/' }
function Weighted($cases,[string]$property) {
    $v = [decimal]0
    foreach ($case in $cases) { $v += [decimal]$case.Probability * [decimal]$case.$property }
    [math]::Round($v,2,[MidpointRounding]::AwayFromZero)
}

$cases = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv'))
$periods = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$f27 = ($baseDate-$fy27Q1Start).Days/($fy27Q1End-$fy27Q1Start).Days
$f28 = ($baseDate.AddYears(1)-$fy28Q1Start).Days/($fy28Q1End-$fy28Q1Start).Days
$f29 = ($baseDate.AddYears(2)-$fy29Q1Start).Days/($fy29Q1End-$fy29Q1Start).Days
$q29Revenue = $fyRevenue[2]*$q1Revenue[1]/$fyRevenue[1]
$q29NI = $fyNetIncome[2]*$q1NetIncome[1]/$fyNetIncome[1]
$diagnostics = foreach ($p in 1,2) {
    $pRows = @($periods | Where-Object P -eq $p)
    $weightedRevenue = $weightedNI = 0.
    foreach ($row in $pRows) {
        $w = [double]($cases | Where-Object ID -eq $row.ID).Probability
        $weightedRevenue += $w*[double]$row.Revenue
        $weightedNI += $w*[double]$row.NI
    }
    # H has a separate waterfall and no modeled operating period. Its zero
    # contribution makes the displayed expectations unconditional.
    $branch = $pRows | Where-Object ID -eq 'A'
    $consRevenue = if ($p -eq 1) { $fyRevenue[0]-$f27*$q1Revenue[0]+$f28*$q1Revenue[1] }
        else { $fyRevenue[1]-$f28*$q1Revenue[1]+$f29*$q29Revenue }
    $consNI = if ($p -eq 1) { $fyNetIncome[0]-$f27*$q1NetIncome[0]+$f28*$q1NetIncome[1] }
        else { $fyNetIncome[1]-$f28*$q1NetIncome[1]+$f29*$q29NI }
    foreach ($series in @(@('Consensus',$consRevenue,$consNI),@('Weighted model',$weightedRevenue,$weightedNI),
            @('A Broad Adoption',[double]$branch.Revenue,[double]$branch.NI))) {
        [pscustomobject]@{P=$p; Series=$series[0]; Revenue=$series[1]; NI=$series[2]; EPS=$series[2]/$baseShares}
    }
}

$schedulesMd = @(
    '| ID/P | Systems/AGS/Other | Revenue | COGS/R&D/SG&A | EBIT | Interest/Tax/NI | Capex/D&A | WC change/Grant | Net investment | Borrowing/Owner CF | Capital/Debt/Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $periods) {
        "| $($row.ID)$($row.P) | $(Group-Values $row @('Sys','AGS','Other')) | $(Format-Number $row.Revenue) | $(Group-Values $row @('COGS','RD','SGA')) | $(Format-Number $row.EBIT) | $(Group-Values $row @('Interest','Tax','NI')) | $(Group-Values $row @('Capex','DA')) | $(Group-Values $row @('DeltaWC','Grant')) | $(Format-Number $row.NetInv) | $(Group-Values $row @('Borrow','OCF')) | $(Group-Values $row @('IC','Debt','OpEquity')) |"
    }
)
$termMd = @(
    '| ID | P5 and P10 sales | Terminal margin | Terminal NOPAT/NI | Terminal investment/borrow | Terminal owner CF | Explicit PV | Terminal PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $cases | Where-Object ID -ne 'H') {
        "| $($row.ID) | $(Group-Values $row @('P5','P10')) | $(Format-Number (100*[double]$row.M10))% | $(Group-Values $row @('TNOPAT','TNI')) | $(Group-Values $row @('TInv','TBorrow')) | $(Format-Number $row.TCF) | $(Format-Number $row.Explicit) | $(Format-Number $row.Terminal) |"
    }
)
$workingsMd = @(
    '| Outcome | Modeled value | Independently recomputed value |'
    '|---|---:|---:|'
    foreach ($row in $cases) { "| $($row.ID) $($row.Name) | $(Format-Number $row.Before) | $(Format-Number $row.Rebuilt) |" }
)
$consensusMd = @(
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($row in $diagnostics) {
        "| $($row.P) | $($row.Series) | $(Format-Number $row.Revenue) | $(Format-Number $row.NI) | $(Format-Number $row.EPS) |"
    }
)
$sensMd = @(
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $cases | Where-Object ID -ne 'H') {
        "| $($row.ID) | $(Format-Number $row.Minus100) | $(Format-Number $row.Plus100) | $(Format-Number $row.Unlevered) | $(Format-Number $row.PeakValue) |"
    }
)
$changesMd = @(
    '| Finding | ID | Probability before -> after | Value before -> after |'
    '|---|---|---:|---:|'
    $names = @('Before','F1','F2','Value')
    for ($i=1; $i -lt $names.Count; $i++) {
        foreach ($row in $cases | Where-Object ID -ne 'H') {
            "| F$i | $($row.ID) | $(Format-Number $row.Probability) -> $(Format-Number $row.Probability) | $(Format-Number $row.($names[$i-1])) -> $(Format-Number $row.($names[$i])) |"
        }
    }
)
$outcomeMd = @(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($row in $cases) { "| $($row.ID) | $($row.Name) | $(Format-Number $row.Probability) | $(Format-Number $row.Value) |" }
)
$jsonRows = foreach ($row in $cases) {
    $escapedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {"name": ' + $escapedName + ', "probability": ' + (Format-Number $row.Probability) + ', "fair_value": ' + (Format-Number $row.Value) + '}'
}
$endJson = '[',($jsonRows -join ",`n"),']' -join "`n"
$readBack = ConvertFrom-Json -InputObject $endJson
$jsonTotal = [decimal]0
$weights = [decimal]0
for ($i=0; $i -lt $cases.Count; $i++) {
    if ($readBack[$i].name -cne $cases[$i].Name -or [decimal]$readBack[$i].fair_value -ne [decimal]$cases[$i].Value -or
        [decimal]$readBack[$i].probability -ne [decimal]$cases[$i].Probability) { throw 'JSON mismatch.' }
    $weights += [decimal]$readBack[$i].probability
    $jsonTotal += [decimal]$readBack[$i].probability*[decimal]$readBack[$i].fair_value
}
$rounded = Weighted $cases Value
if ($weights -ne 1 -or [math]::Round($jsonTotal,2) -ne $rounded) { throw 'Final weighted check failed.' }
$troughChecks = foreach ($case in $cases | Where-Object ID -ne 'H') {
    $rows = @($periods | Where-Object ID -eq $case.ID)
    $pv = ($rows | Measure-Object -Property PV -Sum).Sum
    $checkValue = ($pv+[double]$case.Terminal+$excessAssets)/$baseShares
    if ([math]::Round($checkValue,2) -ne [decimal]$case.Value) { throw "Schedule and outcome differ for $($case.ID)." }
    $start = if ($case.ID -in 'F','G') { $rows[0] } else { $rows[1] }
    [pscustomobject]@{ID=$case.ID; SalesFallPct=100*([double]$rows[2].Revenue/[double]$start.Revenue-1);
        MarginFallPoints=100*([double]$rows[2].Margin-[double]$start.Margin);
        TerminalPVShare=[double]$case.Terminal/($pv+[double]$case.Terminal+$excessAssets)}
}

[pscustomobject]@{FY27Q1Removed=$f27; FY28Q1=$f28; FY29Q1Added=$f29; FY29Q1Revenue=$q29Revenue;
    FY29Q1NI=$q29NI; ExactWeightedFromPrintedRows=$jsonTotal; WeightedFair=$rounded;
    F1Effect=(Weighted $cases F1)-(Weighted $cases Before); F2Effect=(Weighted $cases F2)-(Weighted $cases F1);
    F3Effect=$rounded-(Weighted $cases F2)} | Format-List | Out-Host
$troughChecks | Format-Table -AutoSize | Out-Host
$report = @($schedulesMd; ''; $termMd; ''; $workingsMd; ''; $consensusMd; ''; $sensMd; ''; $changesMd; '';
    $outcomeMd; ''; ('**Weighted fair value $' + (Format-Number $rounded) + ' per share.**'); ''; '```json'; $endJson; '```')
if (!$NoFiles) { $report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-calculated-tables.md') -Encoding UTF8 }
$report
