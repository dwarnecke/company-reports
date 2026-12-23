$ErrorActionPreference='Stop'

# Consensus inputs from the dated MarketScreener annual and quarterly tables.
# FY29 is used only to approximate December 2028, the final 21 days of P2.
$fiscalRevenue=@(26655.0,29252.0,30800.0)
$fiscalIncome=@(603.1,986.9,(9.86*238))
$quarterRevenue=@(5682.0,5933.0,(5933.0*30800.0/29252.0))
$quarterDays=@(90.0,91.0,90.0)
$yearDays=@(365.0,366.0,365.0)
$stubDays=21.0
$shares=238.0
$olderPrinted=@(95.45,128.48,50.11,36.18,0.00)
$currentWeights=@(.55,.20,.15,.08,.02)
$origExpected=[decimal]88.60
$bullExit=195.0
$bullShareShrinkage=0.05
$bullYears=4
$auditRate=0.096
$outsideBearTarget=48.0
$outsideBearMultiple=18.0

$audited=@(Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv'))
$steps=@(Import-Csv (Join-Path $PSScriptRoot '03-refute-stages.csv'))
$periods=@(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$jsonRows=[System.Collections.Generic.List[string]]::new()
$totals=[ordered]@{Original=[decimal]0; F1=[decimal]0; F2=[decimal]0; Final=[decimal]0; Probability=[decimal]0}
for ($i=0;$i -lt $audited.Count;$i++) {
    $current=$audited[$i]
    $p=[decimal]$current.Weight
    $val=[math]::Round([decimal]$current.Base,2)
    $inputComparison=[math]::Round([decimal]$steps[$i].Rebuilt,2)
    if ($inputComparison -ne [decimal]$olderPrinted[$i]) { throw "Original reconstruction differs for $($current.ID)" }
    if ($p -ne [decimal]$currentWeights[$i]) { throw "Unexpected probability edit $($current.ID)" }
    if ($val -ne [math]::Round([decimal]$steps[$i].F3,2)) { throw "Stage/valuation mismatch $($current.ID)" }
    $totals.Original += [decimal]$olderPrinted[$i]*$p
    $totals.F1 += [math]::Round([decimal]$steps[$i].F1,2)*$p
    $totals.F2 += [math]::Round([decimal]$steps[$i].F2,2)*$p
    $totals.Final += $val*$p
    $totals.Probability += $p
    $separator = if ($i -lt $audited.Count-1) { ',' } else { '' }
    $jsonRows.Add(('  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}{3}' -f $current.Name,$p,$val,$separator))
    '{0} {1:P0} {2:F2} -> {3:F2} -> {4:F2} -> {5:F2}; sens {6:F2} / {7:F2} / {8:F2} / {9:F2}' -f $current.ID,$p,$olderPrinted[$i],[decimal]$steps[$i].F1,[decimal]$steps[$i].F2,$val,[decimal]$current.Minus,[decimal]$current.Plus,[decimal]$current.NoNew,[decimal]$current.Peak
}
if ($totals.Probability -ne 1 -or [math]::Round($totals.Original,2) -ne $origExpected) { throw 'The probability or original total fails.' }
$json='['+[Environment]::NewLine+($jsonRows -join [Environment]::NewLine)+[Environment]::NewLine+']'
$parsed=$json | ConvertFrom-Json
$computedJson = [decimal]0
foreach ($entry in $parsed) { $computedJson += [decimal]$entry.probability*[decimal]$entry.fair_value }
if ($computedJson -ne $totals.Final) { throw 'JSON valuation mismatch.' }
$json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding ascii

'Weighted unrounded from printed numbers: original {0:F4}, F1 {1:F4}, F2 {2:F4}, F3 {3:F4}' -f $totals.Original,$totals.F1,$totals.F2,$totals.Final
'Weighted fair value {0:F2}' -f $totals.Final
'Outside bull exit discounted at audit r and holding shares fixed {0:F2}; BofA implied FY28 EPS {1:F2}' -f ($bullExit*[math]::Pow((1-$bullShareShrinkage)/(1+$auditRate),$bullYears)),($outsideBearTarget/$outsideBearMultiple)
for($i=0;$i -le 1;$i++) {
    $next=$i+1
    $rev=$fiscalRevenue[$i]-$quarterRevenue[$i]*$stubDays/$quarterDays[$i]+$quarterRevenue[$next]*$stubDays/$quarterDays[$next]
    $ni=$fiscalIncome[$i]*(1-$stubDays/$yearDays[$i])+$fiscalIncome[$next]*$stubDays/$yearDays[$next]
    $expectedRevenue=0.0
    $expectedIncome=0.0
    $coverage=0.0
    $a=$null
    foreach ($current in $audited) {
        $row=$periods | Where-Object { $_.ID -eq $current.ID -and [int]$_.P -eq $next }
        if (-not $row) { continue }
        $expectedRevenue += [double]$current.Weight*[double]$row.Revenue
        $expectedIncome += [double]$current.Weight*[double]$row.CommonNI
        $coverage += [double]$current.Weight
        if ($current.ID -eq 'A') { $a=$row }
    }
    'P{0} consensus {1:N2} / {2:N2} / {3:N2}' -f $next,$rev,$ni,($ni/$shares)
    'P{0} conditional weighted model {1:N2} / {2:N2} / {3:N2}' -f $next,($expectedRevenue/$coverage),($expectedIncome/$coverage),($expectedIncome/$coverage/$shares)
    'P{0} A {1:N2} / {2:N2} / {3:N2}' -f $next,[double]$a.Revenue,[double]$a.CommonNI,([double]$a.CommonNI/$shares)
}

$md=[System.Collections.Generic.List[string]]::new()
foreach ($current in $audited) {
    $rows=@($periods | Where-Object ID -eq $current.ID)
    if ($rows.Count -eq 0) { continue }
    $md.Add('')
    $md.Add(('### {0} {1}' -f $current.ID,$current.Name))
    $md.Add('')
    $md.Add('| P | Revenue | EBIT | Cash tax | Common income | Capex / D&A | Change WC / other | Net investment | Net borrowing | Capital / debt | Owner CF / PV |')
    $md.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        $md.Add(('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} / {6:N0} | {7:N0} / {8:N0} | {9:N0} | {10:N0} | {11:N0} / {12:N0} | {13:N0} / {14:N0} |' -f $row.P,[double]$row.Revenue,[double]$row.EBIT,[double]$row.Tax,[double]$row.CommonNI,[double]$row.Capex,[double]$row.DA,[double]$row.ChangeWC,[double]$row.OtherInvestment,[double]$row.Investment,[double]$row.Borrowing,[double]$row.OpCapital,[double]$row.Debt,[double]$row.OwnerCash,[double]$row.PV))
    }
    $md.Add('')
    $md.Add(('P11 revenue {0:N1}, EBIT {1:N1}, NOPAT {2:N1}, common income {3:N1}, net investment {4:N1}, borrowing {5:N1} and owner cash {6:N1}. Explicit PV {7:N1}; terminal PV {8:N1}.' -f [double]$current.TermRev,[double]$current.TermEBIT,[double]$current.TermNopat,[double]$current.TermNI,[double]$current.TermInvestment,[double]$current.TermBorrowing,[double]$current.TermOwner,[double]$current.PVExplicit,[double]$current.PVTerm))
}
$md | Set-Content (Join-Path $PSScriptRoot '03-refute-revised-schedules.md') -Encoding utf8
