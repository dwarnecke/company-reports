$ErrorActionPreference = 'Stop'

# Review-stage recomputation of the post-refute/post-compare ALB outcomes.
# USD millions except per-share amounts; all arithmetic is decimal unless noted.

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal arithmetic test failed.' }

# Reuse the fully stated drivers and calculation engine from the refute stage,
# while suppressing that script's report output.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

$reviewRate = [decimal]'0.0488' + [decimal]'0.0441'
if ($reviewRate -ne [decimal]'0.0929') { throw 'Hurdle-rate addition failed.' }

$reviewConfig = [pscustomobject]@{
    Name = 'Review-rate'
    R = $reviewRate
    Equity = $correctEquity
    NWC = $correctNWC
    PreferredDividend = $correctPreferredDividend
    RemoveO4Assets = $true
}
$review = Run-Model $reviewConfig
$prior = $final

function Round-Cents([decimal]$x) {
    return [math]::Round($x, 2, [MidpointRounding]::AwayFromZero)
}

function Assert-Equal([object]$a, [object]$b, [string]$label) {
    if ($a -ne $b) { throw "$label failed: $a versus $b" }
}

function Assert-ReviewClose([decimal]$a, [decimal]$b, [decimal]$tol, [string]$label) {
    if ([math]::Abs([double]($a-$b)) -gt [double]$tol) { throw "$label failed: $a versus $b" }
}

$probability = [decimal]0
$weightedFromRows = [decimal]0
$weightedRoundedTable = [decimal]0
$table = @()

$descriptions = @{
    O1 = 'Existing resources ramp, then at least one qualifying expansion adds at least 25 kt of annual capacity and completes twelve consecutive months of positive project owner cash.'
    O2 = 'Albemarle harvests current resources and preserves conversion capacity without a qualifying expansion, retreat, transaction, or restructuring.'
    O3 = 'Albemarle permanently abandons additional material lithium-conversion capacity and stabilizes around resource and Specialties cash flows.'
    O4 = 'A solvent change of control, core-segment separation, or disposal of at least 25% of the reference assets or revenue occurs.'
    O5 = 'A qualifying default, coercive restructuring, bankruptcy, liquidation, or emergency equity issuance occurs and existing common receives no recovery.'
}

foreach ($o in $review.Outcomes) {
    $probability += $o.Probability

    # Independently add period PVs and repeat the equity bridge.
    [decimal]$explicit = 0
    foreach ($row in $o.Rows) { $explicit += $row.PV }
    Assert-ReviewClose $explicit $o.PVExplicit ([decimal]'0.0000001') "$($o.ID) explicit PV"

    [decimal]$pvTerminal = 0
    if ($o.ID -ne 'O5') {
        $sp = $S | Where-Object ID -eq $o.ID
        $last = $o.Rows[9]
        [decimal]$g = $sp.G
        [decimal]$es11 = $last.ESRevenue * (1 + $g)
        [decimal]$spec11 = $sp.SpecRev[9] * (1 + $g)
        [decimal]$otherRevenue11 = $sp.OtherRev[9] * (1 + $g)
        [decimal]$ebitda11 = $es11*$sp.ESMargin[9] + $spec11*$sp.SpecMargin[9] + $sp.Corp[9]*(1+$g)
        [decimal]$da11 = $last.DA * (1 + $g)
        [decimal]$pretax11 = $ebitda11 - $da11 - $last.Debt*$interestRates[9]
        [decimal]$tax11 = 0
        if ($pretax11 -gt 0) { $tax11 = $pretax11 * $sp.Tax[9] }
        [decimal]$ni11 = $pretax11 - $tax11
        [decimal]$fixedInvestment11 = $last.PPE * $g
        [decimal]$wcInvestment11 = $last.NWC * $g
        [decimal]$otherInvestment11 = $last.OtherIC * $g
        [decimal]$netInvestment11 = $fixedInvestment11 + $wcInvestment11 + $otherInvestment11
        [decimal]$netBorrowing11 = $o.L * $netInvestment11
        [decimal]$capex11 = $da11 + $fixedInvestment11
        [decimal]$terminalCash11 = $ni11 + $da11 - $capex11 - $wcInvestment11 - $otherInvestment11 + $netBorrowing11
        [decimal]$terminalValue = $terminalCash11 / ($reviewRate - $g)
        $pvTerminal = $terminalValue / $last.DF
        Assert-ReviewClose $terminalCash11 $o.TerminalCash ([decimal]'0.0000001') "$($o.ID) terminal cash"
        Assert-ReviewClose $terminalValue $o.TV ([decimal]'0.0000001') "$($o.ID) terminal value"
        Assert-ReviewClose $pvTerminal $o.PVTerminal ([decimal]'0.0000001') "$($o.ID) terminal PV"
    }

    [decimal]$unfloored = $explicit + $pvTerminal + $excessAssets
    Assert-ReviewClose $unfloored $o.Unfloored ([decimal]'0.0000001') "$($o.ID) equity bridge"
    [decimal]$recomputedValue = $unfloored / $shares
    if ($o.ID -eq 'O5' -or $recomputedValue -lt 0) { $recomputedValue = 0 }
    Assert-ReviewClose $recomputedValue $o.Value ([decimal]'0.0000001') "$($o.ID) per share"

    [decimal]$roundedValue = Round-Cents $o.Value
    $weightedFromRows += $o.Probability * $o.Value
    $weightedRoundedTable += $o.Probability * $roundedValue
    $table += [pscustomobject]@{
        id = $o.ID
        name = $o.Name
        description = $descriptions[$o.ID]
        probability = $o.Probability
        fair_value = $roundedValue
    }
}

Assert-Equal $probability ([decimal]1) 'Probability sum'
Assert-ReviewClose $weightedFromRows $review.Weighted ([decimal]'0.0000001') 'Weighted unrounded value'

$ids = @($table | ForEach-Object id)
Assert-Equal (@($ids | Select-Object -Unique).Count) $table.Count 'Unique IDs'
Assert-Equal $table.Count 5 'Outcome count'

# Serialize and parse the exact final object to validate the runner-facing JSON.
$json = $table | ConvertTo-Json -Depth 4 -Compress
$parsed = $json | ConvertFrom-Json
Assert-Equal @($parsed).Count $table.Count 'JSON outcome count'
Assert-Equal @($parsed.id | Select-Object -Unique).Count $table.Count 'JSON unique IDs'
for ($i=0; $i -lt $table.Count; $i++) {
    Assert-Equal $parsed[$i].id $table[$i].id "JSON ID $i"
    Assert-Equal $parsed[$i].name $table[$i].name "JSON name $i"
    Assert-Equal $parsed[$i].description $table[$i].description "JSON description $i"
    Assert-ReviewClose ([decimal]$parsed[$i].probability) $table[$i].probability ([decimal]'0.0000000001') "JSON probability $i"
    Assert-ReviewClose ([decimal]$parsed[$i].fair_value) $table[$i].fair_value ([decimal]'0.0000000001') "JSON value $i"
}

Write-Output 'REVIEW CONSTANTS'
Write-Output ("Treasury={0:P2}|ERP={1:P2}|r={2:P2}|probability={3:N10}|L={4:P6}|shares={5:N6}|excess assets={6:N3}" -f ([decimal]'.0488'),([decimal]'.0441'),$reviewRate,$probability,$review.L,$shares,$excessAssets)

Write-Output ''
Write-Output 'PRIOR VERSUS REVIEW VALUES'
Write-Output 'ID|Prior value|Review value|Effect|Probability'
foreach ($o in $review.Outcomes) {
    $before = $prior.Outcomes | Where-Object ID -eq $o.ID
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}" -f $o.ID,$before.Value,$o.Value,($o.Value-$before.Value),$o.Probability)
}
Write-Output ("Weighted unrounded|{0:N6}|{1:N6}|{2:N6}" -f $prior.Weighted,$review.Weighted,($review.Weighted-$prior.Weighted))

Write-Output ''
Write-Output 'CHANGED DISCOUNT SCHEDULES'
foreach ($o in $review.Outcomes) {
    Write-Output ("OUTCOME {0} {1}" -f $o.ID,$o.Name)
    Write-Output 'P|End date|Revenue|NI|DA|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|Receipt|Discount factor|PV'
    $limit = 10
    if ($o.ID -eq 'O5') { $limit = 2 }
    foreach ($row in $o.Rows | Select-Object -First $limit) {
        $end = $valuationDate.AddYears($row.P).ToString('yyyy-MM-dd')
        Write-Output ("{0}|{1}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N9}|{12:N3}" -f $row.P,$end,$row.Revenue,$row.NI,$row.DA,$row.Capex,$row.WC,$row.OtherInv,$row.NB,$row.Owner,$row.Receipt,$row.DF,$row.PV)
    }
    Write-Output ("Valuation|PV explicit={0:N6}|terminal cash={1:N6}|terminal value={2:N6}|PV terminal={3:N6}|unfloored equity={4:N6}|per share={5:N6}" -f $o.PVExplicit,$o.TerminalCash,$o.TV,$o.PVTerminal,$o.Unfloored,$o.Value)
}

Write-Output ''
Write-Output 'FINAL TABLE CHECK'
Write-Output 'ID|Name|Probability|Fair value'
foreach ($row in $table) { Write-Output ("{0}|{1}|{2:N10}|{3:N2}" -f $row.id,$row.name,$row.probability,$row.fair_value) }
Write-Output ("Weighted from unrounded outcomes={0:N6}|rounded={1:N2}" -f $review.Weighted,(Round-Cents $review.Weighted))
Write-Output ("Weighted from displayed outcome cents={0:N6}|rounded={1:N2}" -f $weightedRoundedTable,(Round-Cents $weightedRoundedTable))
Write-Output ("JSON={0}" -f $json)

