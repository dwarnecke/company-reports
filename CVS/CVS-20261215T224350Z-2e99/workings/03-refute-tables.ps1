$ErrorActionPreference = 'Stop'
$outputDirectory = $PSScriptRoot
$shareCount = [decimal]'1.288474188'
# MarketScreener /finances, annual and quarterly projected income statement,
# retrieved 2026-12-15. All reporting periods are calendar December year ends.
$annualSales = @{2026=[decimal]'422.543';2027=[decimal]'431.819';2028=[decimal]'449.535'}
$annualIncome = @{2026=[decimal]'8.995';2027=[decimal]'9.411';2028=[decimal]'10.745'}
$q4Sales = @{2026=[decimal]'107.642';2027=[decimal]'109.311';2028=$annualSales[2028]-[decimal]'105.731'-[decimal]'111.254'-[decimal]'113.492'}
$q4Income = @{2026=[decimal]'.927';2027=[decimal]'1.138';2028=$annualIncome[2028]-[decimal]'3.479'-[decimal]'3.486'-[decimal]'2.596'}
$epsilon = [decimal]'.000000001'
$lastDays = [decimal]16/92
$history = Import-Csv (Join-Path $outputDirectory '03-refute-chain.csv')
$schedules = Import-Csv (Join-Path $outputDirectory '03-refute-schedules.csv')
$terminal = Import-Csv (Join-Path $outputDirectory '03-refute-terminal.csv')
$sens = Import-Csv (Join-Path $outputDirectory '03-refute-sensitivities.csv')
$finalOutcomes = @($history | Where-Object Stage -eq '5')
$invariant = [cultureinfo]::InvariantCulture

function F([decimal]$v, [int]$digits = 2) { $v.ToString("F$digits",$invariant) }
function Row([object[]]$values) { '| ' + ($values -join ' | ') + ' |' }

$w = [decimal]0
$wRaw = [decimal]0
$pTotal = [decimal]0
$jsonObjects = foreach ($o in $finalOutcomes) {
    $p = [decimal]$o.Probability
    $price = [decimal](F $o.Value)
    if ($p -le 0 -or $p -ge 1 -or ($p -ge [decimal]'.10' -and $p %[decimal]'.05' -ne 0) -or ($p %[decimal]'.01' -ne 0)) { throw "Probability increment $($o.ID)" }
    if (!$o.ID -or !$o.Name -or $price -lt 0) { throw 'Outcome row invalid' }
    $w += $p*$price
    $wRaw += $p*[decimal]$o.Value
    $pTotal += $p
    $encodedName = ConvertTo-Json $o.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $encodedName,(F $p),(F $price)
}
if ([math]::Abs($pTotal - 1) -gt $epsilon -or (F $w) -ne (F $wRaw)) { throw 'Probability or rounded weighted value failed' }
$jsonText = "[`n"+($jsonObjects -join ",`n")+"`n]"
$parsed = ConvertFrom-Json $jsonText
if ($parsed.Count -ne $finalOutcomes.Count) { throw 'Wrong number of objects in JSON' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $p = $parsed[$i]
    $o = $finalOutcomes[$i]
    if (($p.PSObject.Properties.Name -join '+') -ne 'name+probability+fair_value' -or
        $p.name -ne $o.Name -or [decimal]$p.probability -ne [decimal]$o.Probability -or (F $p.fair_value) -ne (F $o.Value)) { throw 'JSON mismatch' }
}
$jsonText | Set-Content -LiteralPath (Join-Path $outputDirectory '03-refute-outcomes-verified.json') -Encoding ASCII

$consensus = foreach ($period in 1,2) {
    $year = 2026+$period
    $revenue = $annualSales[$year] + ($q4Sales[$year-1]-$q4Sales[$year])*$lastDays
    $ni = $annualIncome[$year] + ($q4Income[$year-1]-$q4Income[$year])*$lastDays
    $s1 = $schedules | Where-Object { $_.Period -eq $period -and $_.ID -eq 'S1' }
    [decimal]$weightedSales = 0
    [decimal]$weightedNi = 0
    foreach ($line in $schedules | Where-Object Period -eq $period) {
        $o = $finalOutcomes | Where-Object ID -eq $line.ID
        $weightedSales += [decimal]$line.Revenue*[decimal]$o.Probability
        $weightedNi += [decimal]$line.NI*[decimal]$o.Probability
    }
    $gap = $ni-[decimal]$s1.NI
    $scale = ($revenue-[decimal]$s1.Revenue)*[decimal]$s1.NI/[decimal]$s1.Revenue
    [pscustomobject]@{Period=$period; Revenue=$revenue; NI=$ni; EPS=$ni/$shareCount; WeightedSales=$weightedSales
        WeightedNi=$weightedNi; WeightedEPS=$weightedNi/$shareCount; S1Sales=[decimal]$s1.Revenue
        S1NI=[decimal]$s1.NI; S1EPS=[decimal]$s1.NI/$shareCount; Gap=$gap; Scale=$scale; Residual=$gap-$scale}
}

$changes = foreach ($stage in 1..5) {
    $findings = @('','F1','F2','F3','F10','F11')
    foreach ($after in $history | Where-Object Stage -eq $stage) {
        $before = $history | Where-Object { $_.ID -eq $after.ID -and $_.Stage -eq ($stage-1) }
        if ([decimal]$before.Value -eq [decimal]$after.Value -and $before.Probability -eq $after.Probability) { continue }
        [pscustomobject]@{Finding=$findings[$stage]; ID=$after.ID; ProbabilityBefore=F $before.Probability
            ProbabilityAfter=F $after.Probability; ValueBefore=F $before.Value; ValueAfter=F $after.Value }
    }
}
$changes | Export-Csv -LiteralPath (Join-Path $outputDirectory '03-refute-change-log.csv') -NoTypeInformation -Encoding UTF8
$consensus | Export-Csv -LiteralPath (Join-Path $outputDirectory '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8

$sections = @('| ID | P | Revenue B/S/P/C-E | Revenue | EBIT/margin | Cash NI | D&A/capex | WC/other use | Draw | Owner CF | Assets/debt/equity |',
              '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$sections += foreach ($s in $schedules) {
    $lineRevenue = @($s.Benefits,$s.Services,$s.Pharmacy,$s.CorpNet) | ForEach-Object { F $_ 1 }
    $invest = @($s.WCUse,$s.Other) | ForEach-Object { F $_ }
    $capital = @($s.Assets,$s.Debt,$s.Equity) | ForEach-Object { F $_ 1 }
    Row @($s.ID,$s.Period,($lineRevenue -join '/'),(F $s.Revenue 1),((F $s.EBIT)+'/'+(F ([decimal]$s.Margin*100))+'%'),
         (F $s.CashNI),((F $s.DA)+'/'+(F $s.Capex)),($invest -join '/'),(F $s.Borrow),(F $s.OwnerCF),($capital -join '/'))
}
$sections += @('', '| ID | P5 rev. | P10 rev. | P10 growth | P11 NOPAT | P11 net investment | P11 owner CF | PV explicit | PV terminal |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|')
$sections += foreach ($t in $terminal) {
    $p5 = $schedules | Where-Object { $_.Period -eq '5' -and $_.ID -eq $t.ID }
    $p10 = $schedules | Where-Object { $_.Period -eq '10' -and $_.ID -eq $t.ID }
    Row @($t.ID,(F $p5.Revenue),(F $p10.Revenue),((F ([decimal]$p10.Growth*100))+'%'),(F $t.NOPAT),(F $t.TerminalInvest),
         (F $t.TerminalOwner),(F $t.ExplicitPV),(F $t.TerminalPV))
}
$sections += @('', '| P | Series | Revenue | Net income | EPS |', '|---|---|---:|---:|---:|')
$sections += foreach ($c in $consensus) {
    Row @($c.Period,'MarketScreener reprorated',(F $c.Revenue),(F $c.NI),(F $c.EPS))
    Row @($c.Period,'Weighted model',(F $c.WeightedSales),(F $c.WeightedNI),(F $c.WeightedEPS))
    Row @($c.Period,'S1',(F $c.S1Sales),(F $c.S1NI),(F $c.S1EPS))
}
$sections += @('', '| P | Gap | Scale | Margin plus any basis |', '|---|---:|---:|---:|')
$sections += foreach ($c in $consensus) { Row @($c.Period,(F $c.Gap 4),(F $c.Scale 4),(F $c.Residual 4)) }
$sections += @('', '| ID | Minus 100 bp | Plus 100 bp | No draws | Pre-fade |', '|---|---:|---:|---:|---:|')
$sections += foreach ($c in $sens) { Row @($c.ID,(F $c.Minus100),(F $c.Plus100),(F $c.NoBorrow),(F $c.PreFade)) }
$sections += @('', '| Finding | ID | Probability before -> after | Value before -> after |', '|---|---|---:|---:|')
$sections += foreach ($c in $changes) {
    Row @($c.Finding,$c.ID,($c.ProbabilityBefore+' -> '+$c.ProbabilityAfter),($c.ValueBefore+' -> '+$c.ValueAfter))
}
$sections += @('', ('Printed weighted calculation {0}, exact model {1}, rounded {2}' -f $w,$wRaw,(F $w)), '', $jsonText)
$sections | Set-Content -LiteralPath (Join-Path $outputDirectory '03-refute-tables.md') -Encoding UTF8
$sections
