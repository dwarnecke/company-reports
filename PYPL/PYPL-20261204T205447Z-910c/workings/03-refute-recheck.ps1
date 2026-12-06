$ErrorActionPreference='Stop'
$r=0.0508d+0.0462d
$g=0.035d
$tax=0.205d
$shares=0.830658298d+0.009d
$debt0=13.483d-1.250d
$L=13.483d/(19.483d+13.483d-13.337d+4.5d-1.728d)
$cash=13.337d-1.250d+(64d/92d)*(1.450d-(6d-4.553d))
$excess=$cash-0.14d*0.830658298d-4.5d+0.8d*1.728d
$grossDebt=$debt0+0.081d
$remainingPrincipal=2.911d
$remainingCoupons=1d*0.0325d+1d*0.0505d+0.4d*0.055d+0.5d*0.0525d+0.011d*0.04d
if (121d/(1.10d*1.10d) -ne 100d) { throw 'Known discount calculation failed' }
$report=Get-Content (Join-Path $PSScriptRoot '03-refute-valuation-results.txt') -Raw
$rows=ConvertFrom-Json $report.Substring($report.LastIndexOf('['))
$table=Get-Content (Join-Path $PSScriptRoot '03-refute-final-tables.md')
$ids='A','B','C','D','E'
$probSum=0d
$weighted=0d
for ($index=0;$index -lt $ids.Count;$index++) {
    $id=$ids[$index]
    $printed=$rows[$index]
    $match=@($table | Where-Object { $_ -match ('^\| '+$id+' \| '+[regex]::Escape($printed.name)+' \| ([0-9.]+) \| \$([0-9.]+) \|$') })
    if ($match.Count -ne 1) { throw "Outcome Markdown row missing: $id" }
    if ($match[0] -match ' \| ([0-9.]+) \| \$([0-9.]+) \|$') {
        if ([decimal]$Matches[1] -ne [decimal]$printed.probability -or [decimal]$Matches[2] -ne [decimal]$printed.fair_value) {
            throw "Markdown and JSON disagree: $id"
        }
    }
    $probSum+=[decimal]$printed.probability
    $weighted+=[decimal]$printed.probability*[decimal]$printed.fair_value
    if ($id -eq 'E') {
        $factor=1d
        for ($j=0;$j -lt 4;$j++) { $factor*=1d+$r }
        $raw=(12d-3d-$debt0)/($shares*$factor)
        if ([Math]::Max($raw,0d) -ne [decimal]$printed.fair_value) { throw 'Distress mismatch' }
        'E checked {0:F8} unfloored' -f $raw
        continue
    }
    $schedule=Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")
    $explicit=0d
    $factor=1d
    foreach ($line in $schedule) {
        $owner=[decimal]$line.NI+[decimal]$line.DA-[decimal]$line.CashCapex-[decimal]$line.CapSbc-[decimal]$line.DeltaWC-[decimal]$line.OtherInv+[decimal]$line.Borrow
        $summedAssets=[decimal]$line.Cash+[decimal]$line.Fixed+[decimal]$line.WC+[decimal]$line.Credit+[decimal]$line.OtherCapital
        $funding=[decimal]$line.Debt+[decimal]$line.Equity
        if ([Math]::Abs($summedAssets-$funding) -gt 0.000000001d -or [Math]::Abs($owner-[decimal]$line.Owner) -gt 0.000000001d) {
            throw "Annual balance or cash flow mismatch: $id P$($line.P)"
        }
        $factor*=1d+$r
        $explicit+=$owner/$factor
    }
    $last=$schedule[-1]
    $return=$r
    $refinance=0.056d
    if ($id -in 'A','B') { $return=0.14d; $refinance=0.049d }
    $interest=$refinance*[decimal]$last.Debt + ($remainingCoupons-$remainingPrincipal*$refinance)*$debt0/$grossDebt
    $nopat=[decimal]$last.EBIT*(1d+$g)*(1d-$tax)
    $reinvestment=$g*$nopat/$return
    $tOwner=$nopat-$interest*(1d-$tax)-(1d-$L)*$reinvestment
    $value=($explicit+$tOwner/(($r-$g)*$factor)+$excess)/$shares
    if ([Math]::Round($value,2) -ne [decimal]$printed.fair_value) { throw "Final DCF fails: $id valued $value" }
    '{0} checked {1:F8}' -f $id,$value
}
if ([Math]::Abs($probSum-1d) -gt 0.000000001d -or [Math]::Round($weighted,2) -ne 110.21d) {
    throw 'Weighted outcome table fails'
}
'Weights sum to {0:F9}; printed weighted value {1:F8} rounds to {1:F2}.' -f $probSum,$weighted

