$ErrorActionPreference = 'Stop'

# USD millions, except rates and per-share values. Filed anchors and Model assumptions.
$valuationDate = [datetime]'2026-11-30'
$r = [decimal]0.0493 + [decimal]0.0441
$tax = [decimal]0.25
$reserve = [decimal]0.03
$shares = [decimal]1037.917 + ([decimal]1043.011 - [decimal]1034.942)
$taxDraws = [decimal[]](75,60,40,25,0,0,0,0,0,0)
$legacyCalendar = [decimal[]](0,783,730,702,649,300,180,53,0,0,0)
$q4Legacy = [decimal]197
$q4SubGuidance = [decimal[]](4245,4255)
$q4Services = [decimal]120
$q4PpeDep = [decimal]160
$q4OtherDep = [decimal]32
$guidanceMargin = [decimal]0.12
$severanceRatio = [decimal]0.01
$q4SbcRatio = [decimal]0.14
$q4InterestIncome = [decimal]65
$fyCfoRatio = [decimal]0.37
$fyCapexRatio = [decimal]0.03
$purchasedShare = [decimal]0.55
$life = 5
$settings = [ordered]@{
    A=@{Growth=[decimal]0.03; Return=[decimal]0.15; Reset=[decimal]0.055}
    B=@{Growth=[decimal]0.035; Return=[decimal]0.20; Reset=[decimal]0.0525}
    C=@{Growth=[decimal]0.02; Return=$r; Reset=[decimal]0.0675}
}
$noteInputs = @'
Face,Coupon,Maturity
750,0.0425,2028-05-15
1500,0.0140,2030-09-01
600,0.0470,2031-08-15
650,0.0505,2033-05-15
1250,0.0540,2036-05-15
750,0.0630,2056-05-15
'@ | ConvertFrom-Csv
$notes = foreach ($note in $noteInputs) {
    @{Face=[decimal]$note.Face; Coupon=[decimal]$note.Coupon; Maturity=[datetime]$note.Maturity}
}
$filed = @{
    FY25=@{Subs=12883; Services=395; EBIT=1824; Net=1748; DA=738; Capex=868; CFO=5444; SBC=1955}
    YTD25=@{Subs=9417; Services=293; EBIT=1381; Net=1347; DA=526; Capex=630; CFO=3206; SBC=1461}
    YTD26=@{Subs=11536; Services=327; EBIT=1050; Net=1044; DA=1055; Capex=346; CFO=3096; SBC=1846}
}
$sept = @{
    Cash=[decimal]2393; ShortSecurities=[decimal]2214; LongSecurities=[decimal]2354; Private=[decimal]2050;
    Assets=[decimal]31830; Liabilities=[decimal]18734; AR=[decimal]2222; Commissions=[decimal](606+1158);
    Prepaids=[decimal]1042; Payables=[decimal]231; Accruals=[decimal]1760; DeferredRevenue=[decimal](7600+133);
    PPE=[decimal]2145; Intangibles=[decimal]3594; Goodwill=[decimal]10012; OtherAssets=[decimal]2040;
    OtherLiabilities=[decimal]1486; Debt=[decimal]7600; DebtCarrying=[decimal]7524; PaperCoupon=[decimal]0.0405
}
$root = Split-Path -Parent $PSScriptRoot
$model = Get-Content -LiteralPath (Join-Path $root '03-model.md') -Encoding UTF8
$weigh = Get-Content -LiteralPath (Join-Path $root '02-weigh.md') -Encoding UTF8
$refute = Get-Content -LiteralPath (Join-Path $root '04-refute.md') -Encoding UTF8
$compare = Get-Content -LiteralPath (Join-Path $root '05-compare.md') -Encoding UTF8

function Assert-Near([decimal]$actual, [decimal]$expected, [decimal]$tolerance, [string]$label) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) { throw "$label ($actual vs $expected)" }
}
$known = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
Assert-Near ([math]::Round($known,2)) 82.64 0 'Decimal test'
$ttm = @{}
foreach ($field in $filed.FY25.Keys) {
    $ttm[$field] = [decimal]$filed.FY25[$field] + $filed.YTD26[$field] - $filed.YTD25[$field]
}
$ttmRevenue = $ttm.Subs + $ttm.Services
$septLiquid = $sept.Cash + $sept.ShortSecurities + $sept.LongSecurities
$septWC = $sept.AR + $sept.Commissions + $sept.Prepaids + $ttmRevenue*$reserve -
    $sept.Payables - $sept.Accruals - $sept.DeferredRevenue
$septCapital = $sept.Assets - $septLiquid - $sept.Private + $ttmRevenue*$reserve - ($sept.Liabilities-$sept.DebtCarrying)
$debtShare = $sept.Debt/$septCapital
$q4Sub = ($q4SubGuidance[0]+$q4SubGuidance[1])/2
$q4Revenue = $q4Sub+$q4Services
$fySub = $filed.YTD26.Subs+$q4Sub
$fyServices = $filed.YTD26.Services+$q4Services
$q4Cfo = ($fySub+$fyServices)*$fyCfoRatio-$filed.YTD26.CFO
$q4Capex = ($fySub+$fyServices)*$fyCapexRatio-$filed.YTD26.Capex
$fixedFace = [decimal]0
$fixedInterest = [decimal]0
foreach ($note in $notes) {
    $fixedFace += $note.Face
    $fixedInterest += $note.Face*$note.Coupon
}
$q4Interest = ($fixedInterest+($sept.Debt-$fixedFace)*$sept.PaperCoupon)/4
$q4Net = ($q4Revenue*$guidanceMargin+$q4InterestIncome-$q4Interest)*(1-$tax)
$stubWC = ($q4Net+$q4PpeDep+$q4Legacy+$q4Revenue*$q4SbcRatio)*2/3-$q4Cfo/3
$priorQ4 = $filed.FY25.Subs+$filed.FY25.Services-$filed.YTD25.Subs-$filed.YTD25.Services
$novRevenue = $ttmRevenue+($q4Revenue-$priorQ4)*2/3
$novLiquid = $septLiquid+$q4Cfo/3-2*$q4Capex/3
$novWC = $septWC+$stubWC+($novRevenue-$ttmRevenue)*$reserve
$novPPE = $sept.PPE+($q4Capex-$q4PpeDep)*2/3
$novInt = $sept.Intangibles-2*$q4Legacy/3
$novCapital = $novWC+$novPPE+$novInt+$sept.Goodwill+$sept.OtherAssets-$sept.OtherLiabilities
$excess = $novLiquid-$novRevenue*$reserve+$sept.Private*[decimal]0.75

# Parse the published driver grid, independently of the Model and Refute scripts.
$driverNames = [ordered]@{
    Core='Core subscription contribution'; New='New-customer contribution'; Adjacent='Incremental attachment contribution';
    Services='Services growth %'; SubGM='Subscription gross margin before purchased amortization %'; SvcGM='Services gross margin %';
    Sales='S&M / revenue %'; Research='R&D / revenue %'; Admin='G&A / revenue %'; Capex='Capex / revenue %';
    PpeDep='PP&E depreciation / revenue %'; AR='Closing receivables / revenue %'; Commissions='Closing deferred commissions / revenue %';
    Deferred='Closing deferred revenue / revenue %'; Technology='Purchased technology and routine acquisitions / revenue %'
}
$drivers = @{A=@{}; B=@{}; C=@{}}
foreach ($key in $driverNames.Keys) {
    $prefix = '| '+$driverNames[$key]+' |'
    $rows = @($model | Where-Object { $_.StartsWith($prefix) })
    if ($rows.Count -ne 1) { throw "Expected one published driver for $key" }
    $cells = $rows[0].Trim('|').Split('|')
    $column = 1
    foreach ($id in $settings.Keys) {
        $raw = $cells[$column].Split(',')
        if ($raw.Count -ne 10) { throw "Expected ten $key forecasts for $id" }
        $drivers[$id][$key] = [decimal[]]($raw | ForEach-Object { [decimal]$_.Trim()/100 })
        $column++
    }
}

function Get-Interest([decimal]$principal, [int]$periodStart, [decimal]$refinanceRate, [bool]$split) {
    $face = [decimal]0
    $couponDifferential = [decimal]0
    $start = $valuationDate.AddYears($periodStart)
    $end = $start.AddYears(1)
    foreach ($note in $notes) {
        if ($note.Maturity -le $start) { continue }
        $face += $note.Face
        $originalDays = [decimal]360
        if ($split -and $note.Maturity -lt $end) {
            $originalDays = 360*($note.Maturity.Year-$start.Year) + 30*($note.Maturity.Month-$start.Month) +
                $note.Maturity.Day-$start.Day
        }
        $couponDifferential += $note.Face*($note.Coupon-$refinanceRate)*$originalDays/360
    }
    if ($face -gt $principal) { $couponDifferential *= $principal/$face }
    return $principal*$refinanceRate+$couponDifferential
}

function Invoke-ReviewCase([string]$id, [bool]$split, [bool]$straight, [decimal]$rate, [switch]$NoNewDebt, [switch]$HoldP5) {
    $d = $drivers[$id]
    $terms = $settings[$id]
    $periods = [Collections.Generic.List[object]]::new()
    $cohorts = [Collections.Generic.List[decimal]]::new()
    $priorSub = [decimal]$fySub
    $priorServices = [decimal]$fyServices
    $priorWC = $novWC
    $ppe = $novPPE
    $legacyAssets = $novInt
    $newAssets = [decimal]0
    $goodwill = $sept.Goodwill
    $otherAssets = $sept.OtherAssets
    $priorCapital = $novCapital
    $debt = $sept.Debt
    $equity = $novCapital-$debt
    $df = [decimal]1
    $pv = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $subscriptionGrowth = $d.Core[$i]+$d.New[$i]+$d.Adjacent[$i]
        $calendar = [decimal]1
        $december = [decimal]0
        if ($i -eq 0) {
            $subscriptionGrowth += [decimal]0.01
            $calendar = [decimal]11/12
            $december = [decimal]1/3
        }
        $sub = $priorSub*(1+$subscriptionGrowth)*$calendar
        $services = $priorServices*(1+$d.Services[$i])*$calendar
        $operatingSales = $sub+$services
        $revenue = $operatingSales+$december*$q4Revenue
        $priorSub = $sub+$december*$q4Sub
        $priorServices = $services+$december*$q4Services

        $legacyDep = ($legacyCalendar[$i]+11*$legacyCalendar[$i+1])/12+$december*$q4Legacy
        $newDep = $newAssets/$life
        if ($straight) {
            $newDep = [decimal]0
            for ($age=1; $age -le [math]::Min($i,$life); $age++) { $newDep += $cohorts[$i-$age]/$life }
        }
        $gross = $sub*$d.SubGM[$i]+$services*$d.SvcGM[$i]
        $opex = $operatingSales*($d.Sales[$i]+$d.Research[$i]+$d.Admin[$i])
        $ebit = $gross-$opex+$december*($q4Revenue*($guidanceMargin+$severanceRatio)+$q4Legacy)-$legacyDep-$newDep
        $capex = $operatingSales*$d.Capex[$i]+$december*$q4Capex
        $tangibleDep = $operatingSales*$d.PpeDep[$i]+$december*$q4PpeDep
        $leaseDep = $operatingSales*[decimal]0.008+$december*$q4OtherDep
        $buyTechnology = $operatingSales*$d.Technology[$i]
        $wcAssetRate = $reserve+[decimal]0.065+$d.AR[$i]+$d.Commissions[$i]
        $wcLiabilityRate = [decimal]0.126+$d.Deferred[$i]
        if ($HoldP5 -and $i -ge 5) {
            $p5 = $periods[4]
            $scale = $revenue/$p5.Revenue
            $ebit = $p5.EBIT*$scale
            $capex = $p5.Capex*$scale
            $leaseDep = $p5.LeaseDep*$scale
            $tangibleDep = $p5.DA*$scale-$leaseDep-$legacyDep-$newDep
            $wcAssetRate = $p5.WCAssetRate
            $wcLiabilityRate = $p5.WCLiabilityRate
        }
        $workingAssets = $revenue*$wcAssetRate
        $workingLiabilities = $revenue*$wcLiabilityRate
        $workingCapital = $workingAssets-$workingLiabilities
        $interest = Get-Interest $debt $i $terms.Reset $split
        $pretax = $ebit-$interest
        $provision = [math]::Max([decimal]0,$pretax*$tax)
        $benefit = [math]::Min($taxDraws[$i],$provision)
        $netIncome = $pretax-$provision
        $totalDep = $tangibleDep+$legacyDep+$newDep+$leaseDep
        $investment = $capex-$totalDep+$workingCapital-$priorWC+$buyTechnology+$leaseDep-$benefit
        $netDebt = [math]::Max(-$debt,$debtShare*$investment)
        if ($NoNewDebt) { $netDebt = [math]::Min([decimal]0,$netDebt) }
        $ownerCash = $netIncome-$investment+$netDebt
        $debt += $netDebt
        $equity += $netIncome-$ownerCash

        $cohort = $purchasedShare*$buyTechnology
        $cohorts.Add($cohort)
        $newAssets += $cohort-$newDep
        $legacyAssets -= $legacyDep
        $goodwill += $buyTechnology-$cohort
        $ppe += $capex-$tangibleDep
        $otherAssets -= $benefit
        $assets = $workingAssets+$ppe+$legacyAssets+$newAssets+$goodwill+$otherAssets
        $operatingLiabilities = $workingLiabilities+$sept.OtherLiabilities
        $closingCapital = $assets-$operatingLiabilities
        $totalLiabilities = $operatingLiabilities+$debt
        Assert-Near ($closingCapital-$priorCapital) $investment 0.00000001 "$id P$($i+1) capital roll"
        Assert-Near ($totalLiabilities+$equity) $assets 0.00000001 "$id P$($i+1) balance"
        $df *= 1+$rate
        $pv += $ownerCash/$df
        $periods.Add([pscustomobject]@{
            Revenue=$revenue; EBIT=$ebit; Net=$netIncome; Capex=$capex; DA=$totalDep; LeaseDep=$leaseDep;
            WCAssetRate=$wcAssetRate; WCLiabilityRate=$wcLiabilityRate; Owner=$ownerCash;
            Interest=$interest; NewAmort=$newDep; Liabilities=$totalLiabilities
        })
        $priorWC = $workingCapital
        $priorCapital = $closingCapital
    }
    $return = $terms.Return
    if ($id -eq 'C') { $return = $rate }
    $nopat = $periods[9].EBIT*(1+$terms.Growth)*(1-$tax)
    $terminalInvestment = $terms.Growth/$return*$nopat
    $terminalNetDebt = $terminalInvestment*$debtShare
    if ($NoNewDebt) { $terminalNetDebt = [decimal]0 }
    $terminalInterest = Get-Interest $debt 10 $terms.Reset $split
    $terminalOwner = $nopat-$terminalInterest*(1-$tax)-$terminalInvestment+$terminalNetDebt
    $terminal = $terminalOwner/($rate-$terms.Growth)
    $unfloored = ($pv+$terminal/$df+$excess)/$shares
    [pscustomobject]@{
        Periods=$periods; PV=$pv; Terminal=$terminal; PVTerminal=$terminal/$df; Denominator=$df; NOPAT=$nopat;
        TerminalInvestment=$terminalInvestment; TerminalDebt=$terminalNetDebt; TerminalOwner=$terminalOwner;
        Price=[math]::Max([decimal]0,$unfloored)
    }
}

function Read-Outcomes([string[]]$document) {
    $table = [ordered]@{}
    foreach ($line in $document) {
        if ($line -match '^\| ([A-D]) \| ([^|]+?) \| (0\.[0-9]+) \| \$([0-9]+\.[0-9]{2}) \|$') {
            $id = $Matches[1]
            if ($table.Contains($id)) { throw "Duplicate outcome $id" }
            $table[$id] = [pscustomobject]@{
                Name=$Matches[2]; Probability=[decimal]$Matches[3]; Value=[decimal]$Matches[4]
            }
        }
    }
    return $table
}

$refuteTable = Read-Outcomes $refute
$compareTable = Read-Outcomes $compare
$modelTable = Read-Outcomes $model
$weighTable = @{}
foreach ($line in $weigh) {
    if ($line -match '^\| ([A-D]) \| ([^|]+?) \| [^|]+ \| (0\.[0-9]+) \|') {
        $weighTable[$Matches[1]] = @($Matches[2],[decimal]$Matches[3])
    }
}
if ($refuteTable.Count -ne 4 -or $compareTable.Count -ne 4 -or $weighTable.Count -ne 4 -or $modelTable.Count -ne 4) {
    throw 'Outcome table incomplete'
}
if ($compare -match '^\| C[0-9]+ \| .* \| Confirmed \|') { throw 'Compare has an adopted discrepancy' }

'TTM revenue={0:F0}; EBIT={1:F0}; net income={2:F0}; D&A={3:F0}; capex={4:F0}; SBC={5:F0}' -f $ttmRevenue,$ttm.EBIT,$ttm.Net,$ttm.DA,$ttm.Capex,$ttm.SBC
'Opening r={0:F4}; shares={1:F3}; L={2:P8}; Sep capital={3:F6}; excess={4:F6}; Q4 subscription midpoint={5:F3}; Nov WC={6:F6}; Q4 CFO={7:F3}; Q4 capex={8:F3}' -f $r,$shares,$debtShare,$septCapital,$excess,$q4Sub,$novWC,$q4Cfo,$q4Capex
$totalProbability = [decimal]0
$weightedPrinted = [decimal]0
$weightedOriginal = [decimal]0
$weightedR2 = [decimal]0
$weightedRebuilt = [decimal]0
$jsonObjects = @()
foreach ($id in $compareTable.Keys) {
    $outcome = $compareTable[$id]
    $prob = $outcome.Probability
    $validStep = ($prob % [decimal]0.01 -eq 0) -and ($prob -lt [decimal]0.10 -or $prob % [decimal]0.05 -eq 0)
    if (!$validStep -or $prob -le 0 -or $prob -ge 1) { throw "Invalid probability step: $id" }
    foreach ($other in @($refuteTable[$id],$modelTable[$id])) {
        if ($outcome.Name -ne $other.Name -or $prob -ne $other.Probability) { throw "Outcome name or probability mismatch: $id" }
    }
    if ($outcome.Name -ne $weighTable[$id][0] -or $prob -ne $weighTable[$id][1] -or $outcome.Value -ne $refuteTable[$id].Value) {
        throw "Outcome history mismatch: $id"
    }
    $totalProbability += $prob
    $weightedPrinted += $prob*$outcome.Value
    if ($id -eq 'D') {
        $proceeds = $novLiquid*[decimal]0.25+$sept.AR*[decimal]0.70+$novPPE*[decimal]0.40+
            $novInt*[decimal]0.50+$sept.Private*[decimal]0.25
        $claims = $sept.Debt+$sept.Payables+$sept.Accruals+$sept.OtherLiabilities*[decimal]0.50+
            ($sept.DeferredRevenue-$stubWC)*[decimal]0.15+250
        $factor = (1+$r)*(1+$r)
        $unfloored = ($proceeds-$claims)/$factor/$shares
        $recomputed = [math]::Max([decimal]0,$unfloored)
        'D proceeds={0:F6}; claims={1:F6}; unfloored={2:F8}; common={3:F2}' -f $proceeds,$claims,$unfloored,$recomputed
    } else {
        $original = Invoke-ReviewCase $id $false $false $r
        $r2 = Invoke-ReviewCase $id $true $false $r
        $current = Invoke-ReviewCase $id $true $true $r
        $recomputed = $current.Price
        $weightedOriginal += $prob*$original.Price
        $weightedR2 += $prob*$r2.Price
        Assert-Near ([math]::Round($original.Price,2)) $modelTable[$id].Value 0 "$id original value"
        foreach ($change in @(@{Finding='R2'; Before=$original.Price; After=$r2.Price},@{Finding='R3'; Before=$r2.Price; After=$current.Price})) {
            $arrow = [char]0x2192
            $row = '| {0} | {1} | {2:F2} {3} {2:F2} | {4}{5:F2} {3} {4}{6:F2} |' -f $change.Finding,$id,$prob,$arrow,'$',$change.Before,$change.After
            if ($row -notin $refute) { throw "Refute change log mismatch: $row" }
        }
        $down = Invoke-ReviewCase $id $true $true ($r-[decimal]0.01)
        $up = Invoke-ReviewCase $id $true $true ($r+[decimal]0.01)
        $noBorrow = Invoke-ReviewCase $id $true $true $r -NoNewDebt
        $held = Invoke-ReviewCase $id $true $true $r -HoldP5
        $sensitivityRow = '| {0} | {1}{2:F2} | {1}{3:F2} | {1}{4:F2} | {1}{5:F2} |' -f $id,'$',$down.Price,$up.Price,$noBorrow.Price,$held.Price
        if ($sensitivityRow -notin $refute -or $sensitivityRow -notin $compare) { throw "Sensitivity mismatch: $sensitivityRow" }

        '{0}: original={1:F8}; R2={2:F8}; R2+R3={3:F8}; P1 revenue={4:F4}; NI={5:F4}; owner cash={6:F4}; P10 new amort={7:F4}; discount denominator={8:F8}' -f $id,$original.Price,$r2.Price,$current.Price,$current.Periods[0].Revenue,$current.Periods[0].Net,$current.Periods[0].Owner,$current.Periods[9].NewAmort,$current.Denominator
        '  NOPAT={0:F4}; P11 reinvestment={1:F4}; P11 debt={2:F4}; P11 owner cash={3:F4}; TV={4:F4}; PV cash={5:F4}; PVTV={6:F4}' -f $current.NOPAT,$current.TerminalInvestment,$current.TerminalDebt,$current.TerminalOwner,$current.Terminal,$current.PV,$current.PVTerminal
        '  Sensitivities: {0:F8}; {1:F8}; {2:F8}; {3:F8}' -f $down.Price,$up.Price,$noBorrow.Price,$held.Price
        if ($id -eq 'A') {
            '  R2 P4 interest increment={0:F6}' -f ($r2.Periods[3].Interest-$original.Periods[3].Interest)
        }
        if ($id -eq 'C') {
            $liabLines = @($model | Where-Object { $_.StartsWith('| Total liabilities |') })
            $printedLiabs = $liabLines[-1].Trim('|').Split('|')
            foreach ($period in 7..9) {
                '  R1 P{0}: originally printed {1}; original correct {2:F6}; after R2/R3 {3:F6}' -f $period,$printedLiabs[$period].Trim(),($original.Periods[$period-1].Liabilities/1000),($current.Periods[$period-1].Liabilities/1000)
            }
        }
    }
    Assert-Near ([math]::Round($recomputed,2)) $outcome.Value 0 "$id per-share value"
    $weightedRebuilt += $prob*$recomputed
    $jsonObjects += [ordered]@{name=$outcome.Name; probability=$prob; fair_value=$outcome.Value}
}
Assert-Near $totalProbability 1 0.000000001 'Probability sum'
Assert-Near ([math]::Round($weightedPrinted,2)) ([math]::Round($weightedRebuilt,2)) 0 'Weighted cents'
$weightedRow = '| **Total** | **Probability-weighted fair value** | **{0:F2}** | **{1}{2:F2}** |' -f $totalProbability,'$',$weightedPrinted
if ($weightedRow -notin $compare) { throw "Compare weighted row mismatch: $weightedRow" }

$deltaR2 = $weightedR2-$weightedOriginal
$deltaR3 = $weightedRebuilt-$weightedR2
Assert-Near ([math]::Round($deltaR2,4)) (-[decimal]0.0131) 0 'R2 published effect'
Assert-Near ([math]::Round($deltaR3,4)) (-[decimal]0.3112) 0 'R3 published effect'
'R2 effect={0:F8}; R3 effect={1:F8}; total={2:F8}; from printed cents={3:F8}; rounded={4:F2}' -f $deltaR2,$deltaR3,$weightedRebuilt,$weightedPrinted,$weightedPrinted
$jsonRows = foreach ($entry in $jsonObjects) {
    $fields = '"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}' -f `
        (ConvertTo-Json -InputObject $entry.name -Compress),$entry.probability,$entry.fair_value
    '  {'+$fields+'}'
}
$newline = [Environment]::NewLine
$json = '[' + $newline + ($jsonRows -join (','+$newline)) + $newline + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $compareTable.Count) { throw 'JSON array object count' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $entry = $parsed[$i]
    $expected = $jsonObjects[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $entry.name -ne $expected.name -or [decimal]$entry.probability -ne $expected.probability -or
        [decimal]$entry.fair_value -ne $expected.fair_value) { throw 'JSON table mismatch' }
}
$json
