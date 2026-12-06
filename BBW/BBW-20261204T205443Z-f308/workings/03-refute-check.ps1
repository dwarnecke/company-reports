$ErrorActionPreference='Stop'
$floorRows = Import-Csv -LiteralPath 03-refute-revised-values.csv
$prior = Import-Csv -LiteralPath 02-model-valuations.csv
$base = Import-Csv -LiteralPath 03-refute-baseline-values.csv
$deltaOne = Import-Csv -LiteralPath 03-refute-dividend-values.csv
$expected = @('A','B','C','D')
$requiredReturn = 0.0508d + 0.0462d
$sumProb=0d
$rawWeighted=0d
$fromPrint=0d
$basePrint=0d
$prevPrint=0d
$out = @()
$consensusBridge=@{}
for ($i=0; $i -lt $expected.Count; $i++) {
    $id=$expected[$i]
    $f=$floorRows[$i]
    $orig=$base[$i]
    $d=$deltaOne[$i]
    if ($f.ID -ne $id -or [string]::IsNullOrWhiteSpace($f.Name)) { throw 'Outcome identity' }
    $prob=[decimal]$f.Probability
    if ($prob -ge 0.1d) {
        if ($prob % 0.05d -ne 0d) { throw 'Probability step' }
    } elseif ($prob % 0.01d -ne 0d) { throw 'Small probability step' }
    $fair=[decimal]::Round([decimal]$f.Value,2)
    $baseFair=[decimal]::Round([decimal]$orig.Value,2)
    $dividendFair=[decimal]::Round([decimal]$d.Value,2)
    if ($baseFair -ne [decimal]::Round([decimal]$prior[$i].Value,2)) { throw "Baseline mismatch $id" }
    foreach ($check in @('Down100','Up100','NoNewDebt','PreFade')) {
        $otherKey=@{Down100='Minus100';Up100='Plus100';NoNewDebt='NoBorrow';PreFade='Freeze'}[$check]
        if ([decimal]::Round([decimal]$orig.$check,2) -ne [decimal]::Round([decimal]$prior[$i].$otherKey,2)) { throw "Baseline sensitivity $check mismatch $id" }
    }
    $sumProb+=$prob
    $rawWeighted+=[decimal]$f.Value*$prob
    $fromPrint+=$fair*$prob
    $basePrint+=$baseFair*$prob
    $prevPrint+=$dividendFair*$prob
    $out+=[pscustomobject][ordered]@{ name=$f.Name; probability=$prob; fair_value=$fair }
    if ($id -eq 'D') { continue }
    $rows=Import-Csv -LiteralPath "03-refute-revised-$id.csv"
    if ($rows.Count -ne 10) { throw "Horizon $id" }
    $consensusBridge[$id]=$rows
    $pv=0d
    $df=1d
    foreach ($row in $rows) {
        $cashToOwners=[decimal]$row.NetIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.DeltaWC-
            [decimal]$row.Film+[decimal]$row.Borrow
        $assetsLessClaims=[decimal]$row.Assets-[decimal]$row.Liabilities-[decimal]$row.Equity
        if ([math]::Abs($assetsLessClaims) -gt 0.000000001d) { throw "Balance sheet $id P$($row.P)" }
        if ([math]::Abs($cashToOwners-[decimal]$row.Owner) -gt 0.000000001d) { throw "Cash flow $id P$($row.P)" }
        $df*=1d+$requiredReturn
        $pv+=$cashToOwners/$df
    }
    $impliedInvestment=(0.025d/[decimal]$f.R)*[decimal]$f.NOPAT
    if ([math]::Abs($impliedInvestment-[decimal]$f.TerminalInvestment) -gt 0.000000001d) { throw 'Capital requirement' }
    $termPV=([decimal]$f.TerminalNI-$impliedInvestment)/($requiredReturn-0.025d)/$df
    $perShare=($pv+$termPV)/12.166096d
    if ([decimal]::Round($perShare,2) -ne $fair) { throw "Revised DCF mismatch $id" }
    '{0} stage changes {1:N2} {2:N2} {3:N2}' -f $id,$baseFair,$dividendFair,$fair
    foreach ($j in @(0,7,8,9)) {
        $x=$rows[$j]
        $display=@($x.Revenue,$x.EBIT,([decimal]$x.EBIT/[decimal]$x.Revenue*100d),$x.Tax,$x.NetIncome,$x.DA,
            $x.Capex,$x.DeltaWC,$x.Owner,$x.NWC,$x.PPE,$x.Assets,$x.Liabilities,$x.Equity)
        "P$($x.P) " + (($display | ForEach-Object { '{0:F2}' -f [decimal]$_ }) -join ' / ')
    }
}
if ([math]::Abs($sumProb-1d) -gt 0.000000001d) { throw 'Probability sum' }
$json=ConvertTo-Json -InputObject $out
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $expected.Count) { throw 'JSON array shape' }
$weightedFromJSON=0d
for ($i=0;$i -lt $parsed.Count;$i++) {
    $element=$parsed[$i]
    if ($element.psobject.Properties.Count -join ',' -ne '3') {
        if (@($element.psobject.Properties).Count -ne 3) { throw 'JSON keys' }
    }
    if ($element.name -ne $out[$i].name -or [decimal]$element.probability -ne $out[$i].probability -or
        [decimal]$element.fair_value -ne $out[$i].fair_value) { throw 'JSON row mismatch' }
    $weightedFromJSON+=[decimal]$element.probability*[decimal]$element.fair_value
}
if ($weightedFromJSON -ne $fromPrint) { throw 'JSON weighted value mismatch' }
$json | Set-Content -LiteralPath 03-refute-outcomes-verified.json -Encoding utf8
"Weighted raw $rawWeighted. Weighted from printed $fromPrint. From prior printed $basePrint. After dividend printed $prevPrint."
for ($i=0;$i -lt 2;$i++) {
    $weightedRevenue=0d
    $weightedNI=0d
    foreach ($id in @('A','B','C')) {
        $prob=[decimal]($floorRows | Where-Object ID -eq $id).Probability
        $a=$consensusBridge[$id][$i]
        $weightedRevenue += $prob*[decimal]$a.Revenue
        $weightedNI += $prob*[decimal]$a.NetIncome
    }
    $proxy=$consensusBridge.C[$i]
    $ref=$consensusBridge.A[$i]
    'P{0} Weighted known 95% {1:N5} revenue {2:N5} income; including D proxy {3:N5} revenue {4:N5} income; A {5:N5} revenue {6:N5} income' -f ($i+1),$weightedRevenue,$weightedNI,($weightedRevenue+0.05d*[decimal]$proxy.Revenue),($weightedNI+0.05d*[decimal]$proxy.NetIncome),[decimal]$ref.Revenue,[decimal]$ref.NetIncome
}

