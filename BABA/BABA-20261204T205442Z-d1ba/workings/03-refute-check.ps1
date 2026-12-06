$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$oldInc = Import-Csv (Join-Path $PSScriptRoot '02-model-income.csv')
$oldCap = Import-Csv (Join-Path $PSScriptRoot '02-model-capital.csv')
$new = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$computed = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$threshold=[decimal]'.0000001'
$expected=@{A=135.83;B=138.73;C=124.31;D=68.39;E=79.95;F=49.38;G=55.25;H=0.00}
$size=@{A=@(235,303);B=@(270,435);C=@(190,231);D=@(196,222);E=@(220,272);F=@(158,151);G=@(235,303)}
if ($new.Count -ne 80 -or $oldInc.Count -ne 80 -or $oldCap.Count -ne 80) { throw 'Annual count' }
for ($i=0;$i -lt $new.Count;$i++) {
    $n=$new[$i]; $inc=$oldInc[$i]; $c=$oldCap[$i]
    if ($n.ID -ne $inc.ID -or $n.Period -ne $inc.P) { throw 'Row alignment' }
    foreach ($k in 'Revenue','EBIT','SBC','Interest','Tax','NI') {
        if ([math]::Abs([decimal]$n.$k-[decimal]$inc.$k) -gt $threshold) { throw "Income difference $k at $i" }
    }
    foreach ($k in 'DA','Capex','Debt','Borrow') {
        if ([math]::Abs([decimal]$n.$k-[decimal]$c.$k) -gt $threshold) { throw "Capital difference $k at $i" }
    }
    if ([math]::Abs([decimal]$n.FCFE-[decimal]$c.Owner) -gt $threshold) { throw "Cash difference at $i" }
    $segmentSum=[decimal]$n.Core+[decimal]$n.Quick+[decimal]$n.CommerceOther+[decimal]$n.Cloud+[decimal]$n.AI+[decimal]$n.OtherSales
    if ([math]::Abs($segmentSum-[decimal]$n.Revenue) -gt $threshold) { throw "Segment total at $i" }
}
$json = foreach ($row in $computed) {
    $dec=[decimal]::Round([decimal]$row.Value,2)
    if ($dec -ne [decimal]$expected[$row.ID]) { throw "Displayed outcome mismatch $($row.ID)" }
    if ($row.ID -ne 'H') {
        $R = if ($row.ID -eq 'B') { [decimal]'.12' } else { [decimal]'.097' }
        if ([math]::Abs([decimal]$row.TerminalInv-[decimal]$row.TerminalNopat*[decimal]'.035'/$R) -gt $threshold) { throw "Terminal reinvestment $($row.ID)" }
        foreach ($j in 0..1) {
            $period=5+5*$j
            $observed=[decimal]$row.("P"+$period)
            $delta=$observed/[decimal]$size[$row.ID][$j]-1
            if ([math]::Abs($delta) -gt [decimal]'.25') { throw "Review magnitude of P$period in $($row.ID)" }
        }
    }
    [pscustomobject]@{name=$paths[$row.ID].Name; probability=[decimal]$row.Probability; fair_value=$dec}
}
$jsonPath=Join-Path $PSScriptRoot '03-refute-final-table.json'
$json | ConvertTo-Json | Set-Content -Encoding UTF8 $jsonPath
$converted=Get-Content -Raw $jsonPath | ConvertFrom-Json
$parsed=@($converted | ForEach-Object { $_ })
[decimal]$totalP=0; [decimal]$weighted=0
foreach ($r in $parsed) {
    $fields=@($r.PSObject.Properties | ForEach-Object Name)
    if (($fields -join ',') -ne 'name,probability,fair_value') { throw "Unexpected fields: $fields" }
    $p=[decimal]$r.probability
    if ($p -ge [decimal]'.10' -and $p % [decimal]'.05' -ne 0) { throw 'Probability step' }
    if ($p % [decimal]'.01' -ne 0) { throw 'Probability precision' }
    $totalP += $p
    $weighted += $p * [decimal]$r.fair_value
}
if ($parsed.Count -ne 8 -or [math]::Abs($totalP-1) -gt [decimal]'.000000001') { throw 'Invalid JSON outcomes' }
'80 prior rows independently reproduced. Terminal reinvestment and all P5/P10 size checks passed.'
'JSON rows={0} probability={1} exact printed-value weight={2:F5} round={3:F2}' -f $parsed.Count,$totalP,$weighted,[decimal]::Round($weighted,2)
$altAds=([decimal]19916161114+118000000)/8000000000
'HKEX equity-only share diagnostic: {0:F9} billion ADS and {1:F2} weighted per ADS' -f $altAds,($weighted*$shares/$altAds)
foreach ($p in 1..2) {
    $selected=@($new | Where-Object Period -eq $p)
    [decimal]$weightedRevenue=0; [decimal]$weightedNI=0
    foreach ($row in $selected) {
        $weightedRevenue += [decimal]$paths[$row.ID].P*[decimal]$row.Revenue
        $weightedNI += [decimal]$paths[$row.ID].P*[decimal]$row.NI
    }
    $a=$selected | Where-Object ID -eq A
    'P{0} weighted {1:F6} / {2:F6} / {3:F6}; A {4:F6} / {5:F6} / {6:F6}; A SBC {7:F6}' -f $p,$weightedRevenue,$weightedNI,($weightedNI/$shares),([decimal]$a.Revenue),([decimal]$a.NI),([decimal]$a.NI/$shares),([decimal]$a.SBC)
}
