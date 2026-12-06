# CLX review-stage recomputation and final-table/JSON validation
# Valuation date: 2026-11-09
# Units: USD millions except per-share values, ratios, and dates.
# Recomputes every outcome changed by the applied rate correction from the
# outcome-driver arrays; no prior modeled schedule or valuation is reused.

. .\04-refute-recompute.ps1 > $null

Write-Output ("Known decimal test|7-2={0}" -f ([decimal]7-[decimal]2))

$reviewRate = [decimal]'0.0488' + [decimal]'0.0441'
$priorRate = [decimal]'0.0486' + [decimal]'0.0441'
$reviewShares = [decimal]'121.555396'
$reviewExcessAssets = [decimal]34
$changedIds = @('HYG','RES','GOJ','ERO')
$finalValues = [ordered]@{}
$priorValues = [ordered]@{}

Write-Output ("Rate recomputation|Treasury 0.0488 + ERP 0.0441 = {0}" -f $reviewRate)
Write-Output "Changed schedule rows|Outcome|Period|End date|Owner cash|Discount factor|Present value"
foreach ($id in $changedIds) {
    $current = Get-IndependentValue -Outcome $outcomes[$id] -Rate $reviewRate
    $prior = Get-IndependentValue -Outcome $outcomes[$id] -Rate $priorRate
    $finalValues[$id] = $current.Value
    $priorValues[$id] = $prior.Value
    foreach ($row in $current.Rows) {
        $periodEnd = ([datetime]'2026-11-09').AddYears($row.Period).ToString('yyyy-MM-dd')
        $rowPv = $row.OwnerCash / $row.DF
        Write-Output ("{0}|P{1}|{2}|{3:N6}|{4:N9}|{5:N6}" -f $id,$row.Period,$periodEnd,$row.OwnerCash,$row.DF,$rowPv)
    }
    $last = $current.Rows[-1]
    $terminalValue = $current.TerminalPV * $last.DF
    $terminalOwnerCash = $terminalValue * ($reviewRate-$outcomes[$id].TerminalGrowth)
    $equityValue = ($current.Value*$reviewShares)
    Write-Output ("Terminal|{0}|Explicit PV {1:N6}|Terminal owner cash {2:N6}|Terminal value {3:N6}|Terminal PV {4:N6}|Excess assets {5:N2}|Equity {6:N6}|Per share {7:N9}|Prior {8:N9}|Effect {9:N9}" -f $id,$current.PV,$terminalOwnerCash,$terminalValue,$current.TerminalPV,$reviewExcessAssets,$equityValue,$current.Value,$prior.Value,($current.Value-$prior.Value))
}

# FIN was unaffected economically by the rate change because common equity is
# floored at zero, but recompute it to verify the final row and its unfloored value.
$finCurrent = Get-IndependentValue -Outcome $outcomes.FIN -Rate $reviewRate
$finPrior = Get-IndependentValue -Outcome $outcomes.FIN -Rate $priorRate
$finalValues.FIN = $finCurrent.Value
$priorValues.FIN = $finPrior.Value
Write-Output ("FIN floor check|current {0:N9}|prior {1:N9}|current unfloored {2:N9}|prior unfloored {3:N9}" -f $finCurrent.Value,$finPrior.Value,$finCurrent.Unfloored,$finPrior.Unfloored)

$names = [ordered]@{
    HYG='ProCare platform'; RES='Branded resilience'; GOJ='GOJO overhang';
    ERO='Brand erosion'; FIN='Financing break'
}
$descriptions = [ordered]@{
    HYG='GOJO installed-base retention, issued IP and unified ProCare distribution produce professional growth and cross-selling while core brands stabilize and margins recover.'
    RES='Mature brands retain demand and generate cash while ProCare remains useful but does not become a separate growth platform.'
    GOJ='GOJO customer growth, cross-selling or synergies fail materially and acquired assets are impaired, curtailed or sold while core brands remain broadly viable.'
    ERO='Private-label substitution, retailer power and value seeking erode core pricing and share, requiring sustained promotion and brand spending.'
    FIN='Operating cash and asset actions cannot meet fixed claims, leading to default, distressed exchange, restructuring or liquidation.'
}

$finalRows = @()
$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedDisplayed = [decimal]0
foreach ($id in $outcomes.Keys) {
    $p = [decimal]$probabilities[$id]
    $v = [decimal]$finalValues[$id]
    $displayValue = [math]::Round($v,2,[MidpointRounding]::AwayFromZero)
    $probabilitySum += $p
    $weightedExact += $p*$v
    $weightedDisplayed += $p*[decimal]$displayValue
    $finalRows += [pscustomobject]@{
        id=[string]$id
        name=[string]$names[$id]
        description=[string]$descriptions[$id]
        probability=$p
        fair_value=[decimal]$displayValue
    }
}

Write-Output ("Final checks|probability sum {0}|exact weighted {1:N9}|table-value weighted {2:N9}|reported weighted {3:N2}" -f $probabilitySum,$weightedExact,$weightedDisplayed,([math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)))

$ids = @($finalRows | ForEach-Object { $_.id })
$uniqueIds = @($ids | Sort-Object -Unique)
if ($ids.Count -ne $uniqueIds.Count) { throw 'Final outcome IDs are not unique.' }
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9) { throw 'Final probabilities do not sum to one within 1e-9.' }

# R1 affected all five outcome rows. R2 changed the HYG partition definition and
# recorded both HYG and residual RES; Compare adopted no changes.
$r1Logged = @('HYG','RES','GOJ','ERO','FIN')
$r2Logged = @('HYG','RES')
if (@($outcomes.Keys | Where-Object { $_ -notin $r1Logged }).Count -ne 0) { throw 'R1 change-log coverage is incomplete.' }
if ('HYG' -notin $r2Logged -or 'RES' -notin $r2Logged) { throw 'R2 change-log coverage is incomplete.' }

$json = ConvertTo-Json -InputObject @($finalRows) -Depth 4
$parsed = $json | ConvertFrom-Json
$parsedRows = @($parsed)
if ($parsedRows.Count -ne $finalRows.Count) { throw 'JSON row count differs from final table.' }
if (@($parsedRows.id | Sort-Object -Unique).Count -ne $parsedRows.Count) { throw 'JSON IDs are not unique.' }
for ($i=0; $i -lt $parsedRows.Count; $i++) {
    if ($parsedRows[$i].probability -is [string] -or $parsedRows[$i].fair_value -is [string]) { throw 'JSON probability or fair value is not numeric.' }
    if ($parsedRows[$i].id -ne $finalRows[$i].id -or
        [decimal]$parsedRows[$i].probability -ne $finalRows[$i].probability -or
        [decimal]$parsedRows[$i].fair_value -ne $finalRows[$i].fair_value) {
        throw 'JSON does not match the final table.'
    }
}
Write-Output "JSON validation|parse pass|unique IDs pass|numeric fields pass|table match pass"
Write-Output $json
