Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions and billions of shares unless stated otherwise. Filed September balances and forecast inputs.
$discountRate = [decimal]0.0493 + [decimal]0.0441
$usdPerEur = [decimal]1.0894
$shares = [decimal]2.214472367 + [decimal]0.341768886 + [decimal]2.573 - [decimal]2.552
$cases = [ordered]@{
    A=@('Durable Ad Franchise','0.50','0.030','0.160','0.060')
    B=@('AI Commerce Platform','0.20','0.035','0.160','0.0625')
    C=@('Ad Signal Loss','0.15','0.025','0.120','0.069')
    D=@('Attention Migration','0.10','0.020','0','0.075')
    E=@('Forced Separation','0.03','0.027','0.120','0.065')
    F=@('Financial Restructuring','0.02')
}
$publishedEffects = @('-0.002247','-0.016156','0.100171','-0.152123','0.094278')
$sep = @{
    Cash=[decimal]82.449; PPE=[decimal]253.222; Goodwill=[decimal]23.421; Private=[decimal]32.624
    AR=[decimal]22.716; OtherCurrent=[decimal]14.735; AP=[decimal]19.097; Accrued=[decimal]41.392
    RestrictedCurrent=[decimal]0.597; RestrictedLong=[decimal]12.535; DebtCurrent=[decimal]2.747
    DebtLong=[decimal]80.922; OpeningFinanceLease=[decimal]1.184; CurrentFinanceLease=[decimal]0.308
    CapPayables=[decimal]21.109; LegalCurrent=[decimal]11.577; LegalLong=[decimal]8.304
    LeaseAssets=[decimal]26.576; LeaseLiabs=[decimal]31.173; OtherAssets=[decimal]23.093
    OtherLiabs=[decimal]13.345; UncertainTax=[decimal]7.110; TotalTax=[decimal]20.521
    DataCenterVentures=[decimal]4.732; Equity=[decimal]272.386
}
$nineMonths = @{Ads=[decimal]177.449; Other=[decimal]2.987; RL=[decimal]1.276; Costs=[decimal]127.077; Capex=[decimal]85.824}
$q4 = @{
    Revenue=[decimal]74.500; Other=[decimal]1.300; RL=[decimal]1.250
    DA=[decimal]7.900; SBC=[decimal]8.200; Acq=[decimal]0.650; Tax=[decimal]0.16
    LeasePrincipal=[decimal]1; NewFinanceAssets=[decimal]1.2; HeldForSale=[decimal]0.750
}
$fullYearExpense = [decimal]177
$fullYearCapex = [decimal]140
$octNovInterest = [decimal]0.820
$octNovTax = [decimal]2.200
$octNovWC = [decimal]2.500
$octNovRSU = [decimal]2.800
$cashReserve = [decimal]12
$cashRevenueRatio = [decimal]0.04
$privateMark = [decimal]0.75
$december2026Revenue = [decimal]0.38
$decemberCalendarWeight = [decimal]0.105
$decemberInterestWeight = [decimal]1/12
$prefBaseFace = [decimal]0.250 * 1000 / 20
$prefNewFace = [decimal]0.0375 * 1000 / 20
$prefAdditionalNet = [decimal]1.869
$prefBaseBeforeExpense = [decimal]12.458375
$prefExpense = [decimal]0.004
$usdProceeds = [decimal]14.947075
$usdIssuerExpense = [decimal]0.009
$usdUnderwriterPayment = [decimal]0.013
$eurProceeds = [decimal]8.9642625
$eurIssuerExpense = [decimal]0.005
$eurUnderwriterPayment = [decimal]0.0078
$initialForwardPrice = [decimal]622.91875
$forwardBase = [decimal]0.040
$forwardAdditional = [decimal]0.006
$commonExpenses = [decimal]0.005
$escrowRelease = @('0','2.7','3.6','4.5','0','0','0','0','0','0')
$leaseAdditions = @('14','19','23','24','22','19','15','12','10','8')
$legacyPayments = @('2.070','1.495','10.270','3.270','7.270','1.270','1.270','1.270','1.270','1.270')
$refuteFile = Join-Path $PSScriptRoot '..\04-refute.md'
$compareFile = Join-Path $PSScriptRoot '..\05-compare.md'
$driverPath = Join-Path $PSScriptRoot '03-model-meta-dcf.ps1'
$fields = 'Imps,Px,Other,Units,Mix,Delivery,RD,Sales,Gna,RLFixed,Cap,DA,WC,Acq,SBC,Tax'.Split(',')

function Check([decimal]$actual,[decimal]$expected,[int]$places,[string]$where) {
    if ([decimal]::Round($actual-$expected,$places) -ne 0) { throw "$where actual $actual expected $expected" }
}
function Accumulation([decimal]$rate,[int]$years) {
    $x = [decimal]1
    for ($i = 1; $i -le $years; $i++) { $x *= 1+$rate }
    $x
}
Check ([decimal]::Round(100/(Accumulation ([decimal]0.10) 2),4)) ([decimal]82.6446) 4 'Known present value'

# Retrieve only the static fiscal driver and coupon data from Model.
$driverText = [IO.File]::ReadAllText($driverPath)
$plans = @{}
foreach ($m in [regex]::Matches($driverText, '(?ms)^([A-E]) = @''\r?\n(.*?)\r?\n''@')) {
    $plans[$m.Groups[1].Value] = @($m.Groups[2].Value | ConvertFrom-Csv -Header $fields)
}
$aiText = [regex]::Match($driverText, '(?ms)^\$ai = @''\r?\n(.*?)\r?\n''@').Groups[1].Value
$ai = @($aiText | ConvertFrom-Csv)
if ($plans.Count -ne 5 -or $ai.Count -ne 10) { throw 'Can not load the stated calendar inputs.' }
$noteFace = $coupon = [decimal]0
$notesByMaturity = @{}
foreach ($curr in @('usd','eur')) {
    $block = [regex]::Match($driverText,'(?ms)^\$'+$curr+'Notes = @\((.*?)^\)').Groups[1].Value
    $fx = [decimal]1
    if ($curr -eq 'eur') { $fx = $usdPerEur }
    foreach ($m in [regex]::Matches($block, '@\((\d{4}),([\d.]+),([\d.]+)\)')) {
        $maturity = [int]$m.Groups[1].Value
        $face = [decimal]$m.Groups[2].Value*$fx
        $rate = [decimal]$m.Groups[3].Value
        $noteFace += $face
        $coupon += $face*$rate
        if (!$notesByMaturity.ContainsKey($maturity)) { $notesByMaturity[$maturity] = @([decimal]0,[decimal]0) }
        $notesByMaturity[$maturity][0] += $face
        $notesByMaturity[$maturity][1] += $face*$rate
    }
}
Check $noteFace ([decimal]99+9*$usdPerEur) 9 'November note face'

$q4Costs = $fullYearExpense-$nineMonths.Costs
$q4CashInvestment = $fullYearCapex-$nineMonths.Capex
$q4Economic = $q4CashInvestment-$q4.LeasePrincipal+$q4.NewFinanceAssets+$q4.HeldForSale
$calendarStart = @(($nineMonths.Ads+$q4.Revenue-$q4.Other-$q4.RL),($nineMonths.Other+$q4.Other),($nineMonths.RL+$q4.RL))
$decemberFirst = [ordered]@{
    Rev=$q4.Revenue*$december2026Revenue
    Ebit=$q4.Revenue*$december2026Revenue-$q4Costs/3
    DA=$q4.DA/3; CAP=$q4Economic/3; Acq=$q4.Acq/3
}
$octNovCash = $sep.Cash + $q4.Revenue*(1-$december2026Revenue) - $octNovInterest - $octNovTax - $octNovWC - $octNovRSU +
    ([decimal]2/3)*($q4.DA+$q4.SBC-$q4Costs-$q4CashInvestment-$q4.HeldForSale-$q4.Acq)
$novLeases = $sep.OpeningFinanceLease+([decimal]2/3)*($q4.NewFinanceAssets-$q4.LeasePrincipal)
$novDebt = $noteFace+$novLeases
$initialInterest = $coupon+$novLeases*[decimal]0.041
$sepFinancingDebt = $sep.DebtCurrent+$sep.DebtLong+$sep.OpeningFinanceLease
$sepWC = $sep.AR+$sep.OtherCurrent-$sep.RestrictedCurrent-$sep.AP-$sep.Accrued+$sep.DebtCurrent+$sep.LegalCurrent+$sep.CapPayables
$baseOtherAssets = $sep.LeaseAssets+$sep.OtherAssets-$sep.RestrictedLong+$sep.DataCenterVentures
$baseOtherLiabs = $sep.LeaseLiabs+$sep.OtherLiabs-$sep.LegalLong-$sep.OpeningFinanceLease+$sep.TotalTax-$sep.UncertainTax
$initialPPE = $sep.PPE+([decimal]2/3)*($q4Economic-$q4.DA)
$initialGoodwill = $sep.Goodwill+([decimal]2/3)*$q4.Acq
$initialRestricted = $sep.RestrictedCurrent+$sep.RestrictedLong
$sepCapital = $sep.PPE-$sep.CapPayables+$sep.Goodwill+$initialRestricted+$sepWC+$cashReserve+$baseOtherAssets-$baseOtherLiabs
$sepCapitalEquityCheck = $sep.Equity+$sepFinancingDebt+$sep.LegalCurrent+$sep.LegalLong+$sep.UncertainTax-
    ($sep.Cash-$cashReserve)-($sep.Private-$sep.DataCenterVentures)
Check $sepCapital $sepCapitalEquityCheck 9 'September capital'
$debtShare = $sepFinancingDebt/$sepCapital
$openingCapital = $sepCapital+($initialPPE-$sep.PPE)+($initialGoodwill-$sep.Goodwill)+$octNovWC

$forecasts = @{}
foreach ($id in 'A','B','C','D','E') {
    $ads,$other,$rl = $calendarStart
    $forecasts[$id] = @()
    $dec = $decemberFirst
    $priorTax = $q4.Tax
    for ($y=0; $y -lt 10; $y++) {
        $d = $plans[$id][$y]
        $ads *= (1+[decimal]$d.Imps/100)*(1+[decimal]$d.Px/100)
        $other *= 1+[decimal]$d.Other/100
        $rl *= (1+[decimal]$d.Units/100)*(1+[decimal]$d.Mix/100)
        $aiSales = $aiDirect = $aiOverhead = [decimal]0
        if ($id -eq 'B') {
            $a = $ai[$y]
            $aiSales = [decimal]$a.Paid*[decimal]$a.Arpu/1000+[decimal]$a.Gmv*[decimal]$a.Take/100+[decimal]$a.Api*[decimal]$a.Price
            $aiDirect = $aiSales*[decimal]$a.Serving/100
            $aiOverhead = $aiSales*[decimal]$a.Overhead/100
        }
        $core = $ads+$other
        $rev = $core+$rl+$aiSales
        $da = $rev*[decimal]$d.DA/100
        $costRatio = ([decimal]$d.Delivery+[decimal]$d.RD+[decimal]$d.Sales+[decimal]$d.Gna)/100
        $ebit = $rev-$core*$costRatio-$rl*[decimal]0.95-[decimal]$d.RLFixed-$aiDirect-$aiOverhead-$da
        $salesCost = $core*[decimal]$d.Sales/100+[decimal]$d.RLFixed*[decimal]0.13+$aiOverhead*[decimal]0.15
        $curr = [ordered]@{Rev=$rev; Ebit=$ebit; DA=$da; CAP=($rev*[decimal]$d.Cap/100); Acq=($rev*[decimal]$d.Acq/100)}
        $period = @{}
        foreach ($k in $curr.Keys) { $period[$k] = $dec[$k]+(1-$decemberCalendarWeight)*$curr[$k] }
        $period['DecemberEBIT'] = $dec.Ebit
        $period['DecemberTax'] = $priorTax
        $period['OtherTax'] = $priorTax = [decimal]$d.Tax/100
        $period['WCRatio'] = [decimal]$d.WC/100
        if ($id -eq 'E' -and $y -in 7,8) {
            if ($y -eq 7) { $p8Sales = $salesCost }
            else { Check ($p8Sales*$decemberCalendarWeight+$salesCost*(1-$decemberCalendarWeight)) ([decimal]30.650264) 6 'R6 sales cost' }
        }
        $forecasts[$id] += [pscustomobject]$period
        $dec = @{}
        foreach ($k in $curr.Keys) { $dec[$k] = $curr[$k]*$decemberCalendarWeight }
    }
}

function Calculate([string]$id,[int]$step,[decimal]$rate,[switch]$NoBorrow,[switch]$HoldRatios) {
    $preferred = $prefBaseFace
    $prefCash = $prefBaseFace
    $usd = $usdProceeds
    $eur = $eurProceeds
    $forwardCost = [decimal]0
    $forward = $forwardBase
    if ($step -ge 1) { $preferred += $prefNewFace; $prefCash += $prefAdditionalNet }
    if ($step -ge 2) {
        $usd += $usdUnderwriterPayment-$usdIssuerExpense
        $eur += $eurUnderwriterPayment-$eurIssuerExpense
        $prefCash += $prefBaseBeforeExpense-$prefExpense-$prefBaseFace
        $forwardCost = $commonExpenses
    }
    if ($step -ge 4) { $forward += $forwardAdditional }
    $estimatedCash = $octNovCash+$usd+$eur*$usdPerEur+$prefCash
    $netExcess = $estimatedCash-$cashReserve+($sep.Private-$sep.DataCenterVentures)*$privateMark-$preferred
    if ($id -eq 'F') {
        $recoveries = 30+$initialPPE*[decimal]0.42+$sep.AR*[decimal]0.72+$sep.Private*[decimal]0.45+55+2
        $claims = $novDebt+$preferred+28+8+56+43+12
        $raw = ($recoveries-$claims)/(Accumulation $rate 2)/$shares
        return [pscustomobject]@{Value=([math]::Max([decimal]0,$raw)); Raw=$raw; Claims=$claims; Recovery=$recoveries}
    }

    $g = [decimal]$cases[$id][2]
    $newReturn = [decimal]$cases[$id][3]
    if ($newReturn -eq 0) { $newReturn = $rate }
    $reprice = [decimal]$cases[$id][4]
    $lend = $debtShare
    if ($NoBorrow) { $lend = [decimal]0 }
    $requiredCash = $cashReserve
    $wc = $sepWC+$octNovWC
    $opLiabs = $baseOtherLiabs
    if ($step -ge 5) { $wc += $sep.CurrentFinanceLease; $opLiabs += $sep.CurrentFinanceLease }
    $ppe = $initialPPE
    $goodwill = $initialGoodwill
    $restricted = $initialRestricted
    $opAssets = $baseOtherAssets
    $debt = $novDebt
    $int = $initialInterest
    $opEquity = $openingCapital-$debt
    $prevCapital = $openingCapital
    $pvOwners = $pvLegacy = [decimal]0
    $anchor = $forecasts[$id][3]
    for ($k = 0; $k -lt 10; $k++) {
        $f = $forecasts[$id][$k]
        $cap = $f.CAP
        $da = $f.DA
        $ebit = $f.Ebit
        $operatingRatio = $f.WCRatio
        if ($HoldRatios -and $k -ge 4) {
            $scale = $f.Rev/$anchor.Rev
            $cap = $scale*$anchor.CAP
            $da = $scale*$anchor.DA
            $ebit = $scale*$anchor.Ebit
            $operatingRatio = $anchor.WCRatio
        }
        $overallPretax = $ebit-$int
        $tax = $overallPretax*$f.OtherTax
        if ($step -ge 3) {
            $decemberPretax = $f.DecemberEBIT/$f.Ebit*$ebit-$int*$decemberInterestWeight
            $tax += $decemberPretax*($f.DecemberTax-$f.OtherTax)
        } elseif ($k -eq 0) {
            $tax += $overallPretax*$f.DecemberEBIT/$f.Ebit*($f.DecemberTax-$f.OtherTax)
        }
        $net = $overallPretax-$tax
        $nextWC = $f.Rev*$operatingRatio
        $nextCash = [math]::Max($cashReserve,$cashRevenueRatio*$f.Rev)
        $escrow = [decimal]$escrowRelease[$k]
        $investment = $cap-$da+$nextWC-$wc+$nextCash-$requiredCash+$f.Acq-$escrow
        $debtDraw = $lend*$investment
        $ownerCF = $net-$investment+$debtDraw
        $ppe += $cap-$da
        $goodwill += $f.Acq
        $restricted -= $escrow
        $opAssets += [decimal]$leaseAdditions[$k]
        $opLiabs += [decimal]$leaseAdditions[$k]
        $capital = $ppe-$sep.CapPayables+$goodwill+$nextWC+$nextCash+$restricted+$opAssets-$opLiabs
        $opEquity += $net-$ownerCF
        $debt += $debtDraw
        Check ($capital-$prevCapital) $investment 9 "$id P$($k+1) investment"
        Check $capital ($opEquity+$debt) 9 "$id P$($k+1) balance"
        $factor = Accumulation $rate ($k+1)
        $pvOwners += $ownerCF/$factor
        $pvLegacy += [decimal]$legacyPayments[$k]/$factor
        $maturity = 2027+$k
        $int += $debtDraw*$reprice
        if ($notesByMaturity.ContainsKey($maturity)) {
            $termsAtMaturity = $notesByMaturity[$maturity]
            $int += $termsAtMaturity[0]*$reprice-$termsAtMaturity[1]
        }
        $wc = $nextWC
        $requiredCash = $nextCash
        $prevCapital = $capital
    }
    $terminalTax = $forecasts[$id][9].OtherTax
    $nopat = $ebit*(1+$g)*(1-$terminalTax)
    $inv11 = $nopat*$g/$newReturn
    $free11 = $nopat-$int*(1-$terminalTax)-$inv11*(1-$lend)
    $terminal = $free11/($rate-$g)
    $pvTerminal = $terminal/(Accumulation $rate 10)
    $forwardPV = ($forward*$initialForwardPrice-$forwardCost)/(1+$rate)
    $beforeForward = $pvOwners+$pvTerminal+$netExcess-$pvLegacy
    $common = $beforeForward+$forwardPV-($beforeForward+$forwardPV)*$forward/($shares+$forward)
    $raw = $common/$shares
    return [pscustomobject]@{
        Value=([math]::Max([decimal]0,$raw)); Raw=$raw; PVOwners=$pvOwners; Terminal=$terminal; PVTerminal=$pvTerminal
        Inv11=$inv11; PVLegacy=$pvLegacy; Cash=$estimatedCash; NetExcess=$netExcess; ForwardPV=$forwardPV
    }
}

function Read-Table([string]$path,[string]$title) {
    $doc = [IO.File]::ReadAllText($path)
    $section = [regex]::Match($doc, '(?ms)^## '+[regex]::Escape($title)+'[ \t]*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    if ($section.Length -eq 0) { throw "Missing $title in $path" }
    foreach ($line in ($section -split '\r?\n')) {
        if ($line.StartsWith('|')) { ,@($line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }) }
    }
}
function Read-Number([string]$display) {
    [decimal]($display.Replace('$','').Replace(',','').Trim())
}
$sumWeights = [decimal]0
$totals = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$results = @{}
$tests = @{}
$json = @()
foreach ($id in $cases.Keys) {
    $w = [decimal]$cases[$id][1]
    $sumWeights += $w
    if ($w -le 0 -or $w -gt 1 -or ($w -ge [decimal]0.10 -and $w % [decimal]0.05 -ne 0) -or $w % [decimal]0.01 -ne 0) {
        throw "Weight out of range or step for $id"
    }
    $values = @(foreach ($step in 0..5) { Calculate $id $step $discountRate })
    $results[$id] = $values
    foreach ($step in 0..5) { $totals[$step] += $w*$values[$step].Value }
    "$id corrected=$($values[5].Value.ToString('F9'))"
    if ($id -eq 'F') {
        'F unfloored before {0:F9} after {1:F9}, proceeds {2:F6}, claims {3:F6}' -f
            $values[0].Raw,$values[5].Raw,$values[5].Recovery,$values[5].Claims
    } else {
        'PV explicit {0:F6} | TV at P10 {1:F6} | PV terminal {2:F6} | P11 investment {3:F6}' -f
            $values[5].PVOwners,$values[5].Terminal,$values[5].PVTerminal,$values[5].Inv11
        $tests[$id] = @(
            (Calculate $id 5 ($discountRate-[decimal]0.01)).Value
            (Calculate $id 5 ($discountRate+[decimal]0.01)).Value
            (Calculate $id 5 $discountRate -NoBorrow).Value
            (Calculate $id 5 $discountRate -HoldRatios).Value
        )
    }
    $json += [ordered]@{name=$cases[$id][0]; probability=$w; fair_value=[decimal]::Round($values[5].Value,2)}
}
Check $sumWeights 1 9 'Weight sum'
foreach ($step in 1..5) {
    $effect = $totals[$step]-$totals[$step-1]
    Check ([decimal]::Round($effect,6)) ([decimal]$publishedEffects[$step-1]) 6 "R$step effect"
    'R{0} weighted effect {1:F9}' -f $step,$effect
}
$displayedWeighted = [decimal]0
foreach ($file in @($refuteFile,$compareFile)) {
    $table = @(Read-Table $file 'Outcome table')
    $rows = @($table | Where-Object { $_[0] -match '^[A-F]$' })
    if ($rows.Count -ne 6 -or (@($rows | ForEach-Object { $_[0] } | Sort-Object -Unique)).Count -ne 6) { throw "Bad outcome count in $file" }
    $displayedWeighted = [decimal]0
    foreach ($row in $rows) {
        $id = $row[0]
        if ($row.Count -ne 4 -or $row[1] -cne $cases[$id][0]) { throw "Bad outcome fields for $id in $file" }
        Check (Read-Number $row[2]) ([decimal]$cases[$id][1]) 9 "Printed $id weight"
        Check (Read-Number $row[3]) ([decimal]::Round($results[$id][5].Value,2)) 2 "Printed $id value"
        $displayedWeighted += (Read-Number $row[2])*(Read-Number $row[3])
    }
    Check ([decimal]::Round($displayedWeighted,2)) ([decimal]::Round($totals[5],2)) 2 "Printed weighted value in $file"
    $summaryRows = @($table | Where-Object { $_[1] -match 'Probability-weighted fair value' })
    if ($summaryRows.Count -ne 1) { throw "Missing displayed total in $file" }
    Check (Read-Number $summaryRows[0][2].Replace('*','')) $sumWeights 9 "Displayed probability total in $file"
    Check (Read-Number $summaryRows[0][3].Replace('*','')) ([decimal]::Round($displayedWeighted,2)) 2 "Displayed fair value in $file"
    foreach ($row in @(Read-Table $file 'Sensitivities' | Where-Object { $_[0] -match '^[A-E]$' })) {
        foreach ($j in 0..3) {
            Check (Read-Number $row[$j+1]) ([decimal]::Round($tests[$row[0]][$j],2)) 2 "Published sensitivity $($row[0]) / $j"
        }
    }
}

$reviewedLog = @{}
foreach ($file in @($refuteFile,$compareFile)) {
    foreach ($row in @(Read-Table $file 'Change log' | Where-Object { $_[0] -match '^(R[1-5]|C[12])$' })) {
        $id = $row[1]
        $finding = $row[0]
        $logKey = "$finding/$id"
        if ($reviewedLog.ContainsKey($logKey)) { throw "Duplicate change log $logKey" }
        $reviewedLog[$logKey] = $true
        $prob = @([regex]::Matches($row[2],'\d+\.\d+') | ForEach-Object { [decimal]$_.Value })
        $val = @([regex]::Matches($row[3],'\d+\.\d+') | ForEach-Object { [decimal]$_.Value })
        $step = 5
        $before = 5
        if ($finding.StartsWith('R')) { $step = [int]$finding.Substring(1); $before = $step-1 }
        Check $prob[0] ([decimal]$cases[$id][1]) 9 "$finding $id probability before"
        Check $prob[1] ([decimal]$cases[$id][1]) 9 "$finding $id probability after"
        Check $val[0] ([decimal]::Round($results[$id][$before].Value,2)) 2 "$finding $id value before"
        Check $val[1] ([decimal]::Round($results[$id][$step].Value,2)) 2 "$finding $id value after"
        if ($id -eq 'F') {
            Check $val[2] (-[decimal]::Round($results.F[0].Raw,2)) 2 'F raw before log'
            Check $val[3] (-[decimal]::Round($results.F[1].Raw,2)) 2 'F raw after log'
        }
    }
}
foreach ($id in $cases.Keys) {
    foreach ($step in 1..5) {
        if ($results[$id][$step].Raw -ne $results[$id][$step-1].Raw -and !$reviewedLog.ContainsKey("R$step/$id")) {
            throw "Missing changed outcome R$step/$id"
        }
    }
}
foreach ($expected in 'C1/B','C2/A','C2/B') { if (!$reviewedLog.ContainsKey($expected)) { throw "Missing $expected" } }

$invariant = [Globalization.CultureInfo]::InvariantCulture
$lines = foreach ($entry in $json) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json -InputObject $entry.name -Compress),$entry.probability.ToString('F2',$invariant),
        $entry.fair_value.ToString('F2',$invariant)
}
$newline = [environment]::NewLine
$encoded = "[$newline" + ($lines -join ",$newline") + "$newline]"
$decoded = ConvertFrom-Json -InputObject $encoded
if ($decoded -isnot [array] -or $decoded.Length -ne 6) { throw 'JSON is not the expected array.' }
$cy = 0
$sumJSON = [decimal]0
foreach ($id in $cases.Keys) {
    $obj = $decoded[$cy]
    $properties = @($obj.PSObject.Properties | ForEach-Object Name)
    if (($properties -join ',') -cne 'name,probability,fair_value' -or $obj.name -cne $cases[$id][0] -or
        $obj.probability -is [string] -or $obj.fair_value -is [string]) { throw "JSON form failed for $id" }
    Check ([decimal]$obj.probability) ([decimal]$cases[$id][1]) 9 "JSON probability $id"
    Check ([decimal]$obj.fair_value) ([decimal]::Round($results[$id][5].Value,2)) 2 "JSON value $id"
    $sumJSON += [decimal]$obj.probability*[decimal]$obj.fair_value
    $cy++
}
Check $sumJSON $displayedWeighted 9 'Exact JSON match to printed prices'
'R2 opening cash {0:F9}; preferred-adjusted excess {1:F9}; R4 forward PV {2:F9}' -f $results.A[5].Cash,$results.A[5].NetExcess,$results.A[5].ForwardPV
'R5 September capital {0:F6}; financing debt {1:F6}; WC after {2:F6}; P1 borrowing reduction {3:F12}' -f
    $sepCapital,$sepFinancingDebt,($sepWC+$sep.CurrentFinanceLease),($debtShare*$sep.CurrentFinanceLease)
'Weighted exact {0:F9}; weighted from printed outcomes {1:F9}; change-log entries verified {2}' -f $totals[5],$displayedWeighted,$reviewedLog.Count
$encoded




