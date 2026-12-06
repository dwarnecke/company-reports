$ErrorActionPreference='Stop'

# USD billions and filed shares. Refute source locations are listed in 06-review.
[decimal]$closingCash=8.500d
[decimal]$remaining2026=1.241d-.856d
[decimal]$interim2027=.828d
[decimal]$sellerShares=.2618d
[decimal]$oldSpaceCount=13.579d
[decimal]$newSpaceCount=(8246541218+5334522491)/1000000000d
[decimal]$teslaHolding=.018990195d
[decimal]$gpuPrincipal=40d
[int]$tranches=6
[int]$quarterlyPayments=20
[datetime]$firstDelivery='2027-01-15'
$keys='M','A','R','E','C','P','D'
$steps='Original','Spectrum','Timing','Corrected'
. (Join-Path $PSScriptRoot '03-model-dcf.ps1') > $null

function Check-Value([decimal]$actual,[decimal]$expected,[string]$label,[decimal]$tolerance=.00000001d) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) { throw "$label differs: $actual vs $expected" }
}
Check-Value (.1d+.2d) .3d 'Decimal check' 0
Check-Value (121d/(1.1d*1.1d)) 100d 'Discount check' 0
Check-Value $r .0934d 'Discount rate' 0
Check-Value $shares 3.543585269d 'TSLA count' 0

function Get-ReviewPrincipal {
    $calendar=[decimal[]]::new(10)
    $installment=$gpuPrincipal/($tranches*$quarterlyPayments)
    for ($i=0; $i -lt $tranches; $i++) {
        $delivery=$firstDelivery.AddMonths($i)
        for ($j=0; $j -lt $quarterlyPayments; $j++) {
            $date=$delivery.AddMonths(3*$j)
            $period=$date.Year-$valuationDate.Year
            if ($date -gt $valuationDate.AddYears($period)) { $period++ }
            if ($period -lt 1 -or $period -gt 10) { throw 'Unallocated lease payment' }
            $calendar[$period-1]+=$installment
        }
    }
    [decimal]$total=0
    foreach ($amount in $calendar) { $total+=$amount }
    Check-Value $total $gpuPrincipal 'Total GPU principal'
    return $calendar
}
function Test-ReviewCash($calc,$op,[decimal]$discountRate,[string]$mode,[decimal]$seller,[decimal]$share) {
    [decimal]$factor=1
    [decimal]$explicitPV=0
    foreach ($row in $calc.Rows) {
        $ownerCash=$row.NI+$row.DA+$row.Borrow-$row.Capex-$row.dWC-$row.Other
        Check-Value $ownerCash $row.OCF "$($calc.ID) P$($row.N) owner cash"
        Check-Value ($row.Assets-$row.Liab-$row.Debt) $row.Equity "$($calc.ID) P$($row.N) balances"
        $factor*=1+$discountRate
        Check-Value ($ownerCash/$factor) $row.PV "$($calc.ID) P$($row.N) present value"
        $explicitPV+=$ownerCash/$factor
    }
    Check-Value $explicitPV $calc.PV "$($calc.ID) explicit present value"
    if ($mode -eq 'Base') {
        $nopat=$calc.Rows[9].EBIT*(1+$calc.G)*(1-$policies[$calc.ID].Tax)
        Check-Value $nopat $calc.NOPAT11 "$($calc.ID) terminal NOPAT"
        Check-Value ($nopat*$calc.G/$calc.R) $calc.Inv11 "$($calc.ID) terminal reinvestment"
    }
    $terminal=($calc.NI11-$calc.Inv11+$calc.Borrow11)/($discountRate-$calc.G)
    Check-Value $terminal $calc.TV "$($calc.ID) terminal value"
    Check-Value ($terminal/$factor) $calc.PVTV "$($calc.ID) terminal PV"
    return [math]::Max(0d,($explicitPV+$terminal/$factor+$op.Excess-$seller)*$share/$shares)
}
function Invoke-ReviewPass([int]$version) {
    $qTReview=Get-TeslaQuarter
    $qSReview=Get-SpaceQuarter
    $ts=Get-Opening $t $qTReview
    $sp=Get-Opening $s $qSReview
    if ($version -ge 1) {
        $sp.CashNov-=$remaining2026
        $sp.BridgeCash-=$remaining2026
        $sp.Excess-=$remaining2026
        $sp.Fixed+=$remaining2026
        $sp.Equity+=$remaining2026
    }
    $combined=Get-MergerOpening $ts $sp
    $projected=@{}
    foreach ($key in 'A','R','E','C','P') {
        $projected[$key]=@(Get-Timing @(Get-TeslaYears $key) $qTReview $ts)
    }
    $projected.S=@(Get-Timing @(Get-SpaceYears) $qSReview $sp)
    if ($version -ge 1) { $projected.S[0].Other+=$closingCash+$interim2027 }
    if ($version -ge 2) {
        $lease=@(Get-ReviewPrincipal)
        for ($i=0; $i -lt $lease.Count; $i++) { $projected.S[$i].LeaseRepay=$lease[$i] }
    }
    $projected.M=@(Get-MergerYears $projected.C $projected.S)
    foreach ($key in 'A','R','E','C','P') { Set-SustainableCapex $key $projected[$key] $ts }
    Set-SustainableCapex S $projected.S $sp
    Set-SustainableCapex M $projected.M $combined
    $ts.Excess-=$t.EquityInvestment
    $netTesla=(Invoke-DCF C $projected.C $ts $r Base 1).Eq
    $netSpace=(Invoke-DCF S $projected.S $sp $r Base 1).Eq
    $count=$oldSpaceCount
    if ($version -ge 3) { $count=$newSpaceCount }
    [decimal]$seller=0
    if ($version -ge 1) {
        $seller=$netSpace*$sellerShares/($count+$sellerShares)
        $netSpace-=$seller
    }
    $stake=$teslaHolding/$count*$netSpace
    $share=($netTesla+$stake)/($netTesla+$netSpace)
    $ts.Excess+=$stake

    $out=[ordered]@{}
    foreach ($key in $keys) {
        if ($key -eq 'D') {
            $distressed=Get-DiscountedRecovery $r
            $out[$key]=@{Value=$distressed.Value; Raw=$distressed.Unfloored}
            continue
        }
        $op=$ts
        [decimal]$fraction=1
        [decimal]$priority=0
        if ($key -eq 'M') { $op=$combined; $fraction=$share; $priority=$seller }
        $base=Invoke-DCF $key $projected[$key] $op $r Base 1
        $value=Test-ReviewCash $base $op $r Base $priority $fraction
        $record=[ordered]@{Value=$value; Cash=$base; Share=$fraction; Seller=$priority; Opening=$op}
        if ($version -eq 3) {
            $variants=@(
                @{Key='Down'; Rate=$r-.01d; Mode='Base'},
                @{Key='Up'; Rate=$r+.01d; Mode='Base'},
                @{Key='NoBorrow'; Rate=$r; Mode='NoBorrow'},
                @{Key='Ratios'; Rate=$r; Mode='Ratios'}
            )
            foreach ($variant in $variants) {
                $calc=Invoke-DCF $key $projected[$key] $op $variant.Rate $variant.Mode 1
                $record[$variant.Key]=Test-ReviewCash $calc $op $variant.Rate $variant.Mode $priority $fraction
            }
        }
        $out[$key]=$record
    }
    return $out
}
function Get-ReviewWeighted($outcomes) {
    [decimal]$total=0
    foreach ($key in $keys) { $total+=$odds[$key]*$outcomes[$key].Value }
    return $total
}
function Read-ReviewTable([string]$path) {
    $reading=$false
    $out=[ordered]@{}
    foreach ($line in (Get-Content -LiteralPath $path -Encoding UTF8)) {
        if ($line -match '^## Outcome table\s*$') { $reading=$true; continue }
        if ($reading -and $line -match '^## ') { break }
        if ($reading -and $line -match '^\|\s*([A-Z])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$(\d+\.\d{2})\s*\|') {
            if ($out.Contains($Matches[1])) { throw "Duplicate outcome $($Matches[1])" }
            $out[$Matches[1]]=@{Name=$Matches[2]; P=[decimal]$Matches[3]; Value=[decimal]$Matches[4]}
        }
    }
    Check-Value $out.Count $keys.Count 'Outcome count' 0
    return $out
}

$all=[ordered]@{}
for ($pass=0; $pass -lt $steps.Count; $pass++) { $all[$steps[$pass]]=Invoke-ReviewPass $pass }
$final=$all.Corrected
$prior=[ordered]@{}
$label=''
foreach ($line in (Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-ledger.txt'))) {
    if ($line -match '^(Original|Spectrum|Timing|Corrected) weighted=(.+)$') {
        $label=$Matches[1]
        $prior[$label]=@{Weighted=[decimal]$Matches[2]}
    } elseif ($label -and $line -match '^[MARECPD]\|') {
        $cells=$line.Split('|')
        $prior[$label][$cells[0]]=$cells
    }
}
[decimal]$previousWeighted=0
foreach ($label in $steps) {
    $thisWeighted=Get-ReviewWeighted $all[$label]
    Check-Value $thisWeighted $prior[$label].Weighted "Refute $label weighted"
    "PASS $label weighted=$thisWeighted"
    if ($label -ne 'Original') { "Weighted finding effect=$($thisWeighted-$previousWeighted)" }
    $previousWeighted=$thisWeighted
    foreach ($key in $keys) {
        $row=$all[$label][$key]
        $recorded=$prior[$label][$key]
        Check-Value $row.Value ([decimal]$recorded[1]) "Refute $label $key value"
        if ($label -eq 'Corrected' -and $key -ne 'D') {
            $cols='Down','Up','NoBorrow','Ratios'
            for ($i=0; $i -lt $cols.Count; $i++) {
                Check-Value $row[$cols[$i]] ([decimal]$recorded[$i+3]) "$key $($cols[$i])" .00000051d
            }
        }
    }
}

$refutePath=Join-Path $PSScriptRoot '..\04-refute.md'
$comparePath=Join-Path $PSScriptRoot '..\05-compare.md'
$refuteTable=Read-ReviewTable $refutePath
$compareTable=Read-ReviewTable $comparePath
$refuteLog=@(Get-Content -LiteralPath $refutePath -Encoding UTF8 | Where-Object {
    $_ -match '^\|\s*R[123]\s*\|\s*[MARECP]\s*\|\s*\d'
})
$seen=@{}
foreach ($line in $refuteLog) {
    $v=$line.Split('|')
    $step=[int]$v[1].Trim().Substring(1)
    $key=$v[2].Trim()
    $marker="$step/$key"
    if ($seen.ContainsKey($marker)) { throw "Duplicate change log entry $marker" }
    $seen[$marker]=$true
    $ps=[regex]::Matches($v[3],'\d+\.\d+')
    $vs=[regex]::Matches($v[4],'\d+\.\d+')
    Check-Value ([decimal]$ps[0].Value) $odds[$key] "$marker probability before" 0
    Check-Value ([decimal]$ps[1].Value) $odds[$key] "$marker probability after" 0
    Check-Value ([decimal]$vs[0].Value) ([math]::Round($all[$steps[$step-1]][$key].Value,2)) "$marker log before" 0
    Check-Value ([decimal]$vs[1].Value) ([math]::Round($all[$steps[$step]][$key].Value,2)) "$marker log after" 0
}
Check-Value $seen.Count 18 'Refute change log rows' 0
$compareLog=@(Get-Content -LiteralPath $comparePath -Encoding UTF8 | Where-Object {
    $_ -match '^\|\s*C[123]\s*\|\s*[MARECP](?:\s|,)'
})
Check-Value $compareLog.Count 3 'Compare change log rows' 0
foreach ($line in $compareLog) {
    $v=$line.Split('|')
    $ids=[regex]::Matches(($v[2] -split [char]0x00b7)[0],'\b[MARECP]\b')
    $ps=[regex]::Matches($v[3],'\d+\.\d+')
    $vs=[regex]::Matches($v[4],'\d+\.\d+')
    for ($i=0; $i -lt $ids.Count; $i++) {
        $key=$ids[$i].Value
        Check-Value ([decimal]$ps[$i].Value) $refuteTable[$key].P "$key Compare log before probability" 0
        Check-Value ([decimal]$vs[$i].Value) $refuteTable[$key].Value "$key Compare log before value" 0
        if ($ids.Count -eq 1) {
            Check-Value ([decimal]$ps[1].Value) $compareTable[$key].P "$key Compare log after probability" 0
            Check-Value ([decimal]$vs[1].Value) $compareTable[$key].Value "$key Compare log after value" 0
        }
    }
}

$culture=[Globalization.CultureInfo]::InvariantCulture
[decimal]$probabilitySum=0
[decimal]$printedWeight=0
$jsonRows=[Collections.Generic.List[string]]::new()
foreach ($key in $keys) {
    $row=$compareTable[$key]
    if ([string]::IsNullOrWhiteSpace($row.Name) -or $row.Name -cne $refuteTable[$key].Name) {
        throw "Missing or different name $key"
    }
    $pp=$row.P*100
    if ($row.P -lt 0 -or $row.P -gt 1 -or $pp -ne [math]::Truncate($pp) -or
        ($row.P -ge .10d -and $pp % 5 -ne 0)) { throw "Probability increments failed for $key" }
    Check-Value $row.P $odds[$key] "$key Weigh probability" 0
    Check-Value $row.P $refuteTable[$key].P "$key Compare probability" 0
    Check-Value $row.Value $refuteTable[$key].Value "$key Compare value" 0
    Check-Value $row.Value ([math]::Round($final[$key].Value,2)) "$key reproduced final value" 0
    $probabilitySum+=$row.P
    $printedWeight+=$row.P*$row.Value
    $name=ConvertTo-Json -InputObject $row.Name -Compress
    $jsonRows.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        $name,$row.P.ToString('0.00',$culture),$row.Value.ToString('0.00',$culture)))
    "$key reproduced=$($final[$key].Value) | printed=$($row.Value) | p=$($row.P)"
}
Check-Value $probabilitySum 1 'Probability sum' .000000001d
Check-Value ([math]::Round($printedWeight,2)) ([math]::Round((Get-ReviewWeighted $final),2)) 'Weighted value to cents' 0
$nl=[Environment]::NewLine
$json='['+$nl+($jsonRows -join (','+$nl))+$nl+']'
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed -isnot [array]) { throw 'Expected a JSON array' }
Check-Value $parsed.Count $keys.Count 'JSON array length' 0
[decimal]$jsonWeight=0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item=$parsed[$i]
    $row=$compareTable[$keys[$i]]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $row.Name -or $item.probability -is [string] -or $item.fair_value -is [string]) {
        throw "JSON schema mismatch at item $i"
    }
    $p=[decimal]$item.probability
    $value=[decimal]$item.fair_value
    Check-Value $p $row.P "JSON probability at $i" 0
    Check-Value $value $row.Value "JSON fair value at $i" 0
    $jsonWeight += $p*$value
}
Check-Value $jsonWeight $printedWeight 'JSON weighted value vs printed' 0

"M opening excess=$($final.M.Opening.Excess), seller=$($final.M.Seller), allocation=$($final.M.Share)"
"M period PV=$($final.M.Cash.PV), terminal PV=$($final.M.Cash.PVTV), equity=$($final.M.Cash.Eq-$final.M.Seller)"
"Standalone excess=$($final.C.Opening.Excess)"
"Lease principal by explicit period=$(@(Get-ReviewPrincipal) -join '/')"
"Probability sum=$probabilitySum, printed weighted=$printedWeight, JSON weighted=$jsonWeight"
$json
