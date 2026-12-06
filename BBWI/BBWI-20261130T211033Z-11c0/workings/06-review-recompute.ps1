$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions, except shares (millions), dates, rates and per-share amounts.
# Filed amounts: FY25 10-K consolidated statements; FY26 Q3 10-Q, Notes 1, 3, 7, 8 and 10.
# Forecast inputs: Model as corrected in Refute. Only its literal driver table is read below.
$asOf = [datetime]'2026-11-30'
$discount = [decimal]0.0493+[decimal]0.0441
$shares = [decimal]197.824759+1
$normalTax = [decimal]0.255
$holidayTax = [decimal]0.257
$cap = [decimal]2.8
$holidayShare = [decimal]0.34
$novTime = [decimal]30/91
$feeExpiry = [datetime]'2030-05-22'
$feeAnnual = [decimal]741*[decimal]0.003+[decimal]9*[decimal]0.0125
$bondFace = @(444,232,844,284,802,575,201,20)
$bondRates = @(0.0525,0.075,0.06625,0.0695,0.06875,0.0675,0.076,0.07)
$bondDates = @('2028-02-01','2029-06-15','2030-10-01','2033-03-01','2035-11-01','2036-07-01','2037-07-15','2028-11-30')
$fy25 = [ordered]@{ Sales=7291; EBIT=1126; NI=649; CFO=1102; DA=254; Capex=237; SBC=31; Store=5582; Direct=1395; Other=314 }
$ytd26 = [ordered]@{ Sales=4469; EBIT=555; NI=339; CFO=251; DA=177; Capex=155; SBC=17; Store=3363; Direct=827; Other=279 }
$ytd25 = [ordered]@{ Sales=4567; EBIT=527; NI=246; CFO=225; DA=191; Capex=174; SBC=25; Store=3529; Direct=815; Other=223 }
$q4Cost = @(0.426,0.150,0.157,0.040,0.053)
$pE = [decimal]0.01

function Sum-Decimal([array]$Items) {
    $sum = [decimal]0
    foreach ($item in $Items) { $sum += [decimal]$item }
    $sum
}
function Require([bool]$Pass,[string]$What) {
    if (!$Pass) { throw $What }
}
function Close-To([decimal]$Actual,[decimal]$Expected,[string]$What) {
    Require ([math]::Abs($Actual-$Expected) -le [decimal]0.000000001) "$What : $Actual vs $Expected"
}
function Compound([decimal]$Rate,[int]$Years) {
    $factor = [decimal]1
    for ($i=0; $i -lt $Years; $i++) { $factor *= 1+$Rate }
    $factor
}
function Round-N([decimal]$Value,[int]$Places=2) {
    [math]::Round($Value,$Places,[MidpointRounding]::AwayFromZero)
}
Close-To (121/(Compound ([decimal]0.1) 2)) 100 'Known discount check'

$tokens = $null
$errors = $null
$refuteAst = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $PSScriptRoot '04-refute-recompute.ps1'),[ref]$tokens,[ref]$errors)
Require ($errors.Count -eq 0) 'Cannot parse the stage driver input.'
$caseAssignment = $refuteAst.Find({
    param($Node)
    $Node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
    $Node.Left.Extent.Text -eq '$caseInputs'
},$false)
$caseLiteral = $caseAssignment.Right.Find({
    param($Node)
    $Node -is [System.Management.Automation.Language.HashtableAst]
},$true)
$drivers = $caseLiteral.SafeGetValue()

$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) {
    $ttm[$line] = [decimal]$fy25[$line]+$ytd26[$line]-$ytd25[$line]
}
Close-To ($ttm.Store+$ttm.Direct+$ttm.Other) $ttm.Sales 'Trailing channel reconciliation'
$normalEBIT = $ttm.EBIT-88-80
$baseline = ($ttm.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join ', '
"Trailing October 31: $baseline, EBIT excluding disclosed gains=$normalEBIT"

function Fiscal-End([int]$CalendarYear) {
    $jan31 = [datetime]::new($CalendarYear,1,31)
    foreach ($days in -3..3) {
        $date = $jan31.AddDays($days)
        if ($date.DayOfWeek -eq [DayOfWeek]::Saturday) { return $date }
    }
}
$fy26End = Fiscal-End 2027
$fy27End = Fiscal-End 2028
$p1End = $asOf.AddYears(1)
$fy27Q3End = $fy26End.AddDays(39*7)
$p1Q4Days = ($p1End-$fy27Q3End).Days
$fullQ4Days = ($fy27End-$fy27Q3End).Days
Close-To (($fy26End-$asOf).Days+273+$p1Q4Days) ($p1End-$asOf).Days 'P1 day count'
"P1 days: $(($fy26End-$asOf).Days) + 273 + $p1Q4Days; fiscal 2027 Q4: $fullQ4Days"

$grossDebt = Sum-Decimal $bondFace
$legacyInterest = Sum-Decimal @(for ($i=0; $i -lt $bondFace.Count; $i++) {
    $bondFace[$i]*[decimal]$bondRates[$i]
})
$leverage = [decimal](3367+20)/(3367+20-1109-(318-250)-81)
$priorQ4 = @($fy25.Store-$ytd25.Store; $fy25.Direct-$ytd25.Direct; $fy25.Other-$ytd25.Other)
$q4Sales = (Sum-Decimal $priorQ4)*[decimal]0.9625
$q4Direct = $priorQ4[1]*[decimal]1.02
$q4Other = $priorQ4[2]*[decimal]1.15
$q4Channel = @($q4Sales-$q4Direct-$q4Other; $q4Direct; $q4Other)
$q4EBIT = $q4Sales*(1-(Sum-Decimal $q4Cost))
$q4Capex = [decimal](215-$ytd26.Capex)
$q4DA = [decimal]61
$octWC = [decimal](250+183+1131+139-801-601)
$novWC = [decimal](6-150+115-12)
$novNI = ($q4EBIT*$holidayShare-$legacyInterest*$novTime/4)*(1-$holidayTax)
$unadjustedExcess = 318+$novNI+($q4DA-$q4Capex)*$novTime-$novWC-[decimal]0.20*($shares-1)-20-250+65

function Facility-Cost([datetime]$Start,[datetime]$Finish) {
    if ($Finish -gt $feeExpiry) { $Finish = $feeExpiry }
    $feeAnnual*[math]::Max(0,($Finish-$Start).Days)/360
}
function Interest-OnDebt([decimal]$Debt,[decimal]$NewRate,[datetime]$Start,[datetime]$Finish,[bool]$Prorate) {
    $remaining = [decimal]0
    $adjustment = [decimal]0
    for ($i=0; $i -lt $bondFace.Count; $i++) {
        $maturity = [datetime]$bondDates[$i]
        if (!$Prorate -and $i -in @(1,6)) { $maturity = $maturity.AddDays(1-$maturity.Day) }
        if ($maturity -le $Start) { continue }
        $remaining += $bondFace[$i]
        $fraction = [decimal]1
        if ($Prorate -and $maturity -lt $Finish) {
            $months = 12*($maturity.Year-$Start.Year)+$maturity.Month-$Start.Month
            $fraction = [decimal](30*$months+[math]::Min(30,$maturity.Day)-[math]::Min(30,$Start.Day))/360
        }
        $adjustment += $bondFace[$i]*([decimal]$bondRates[$i]-$NewRate)*$fraction
    }
    if ($remaining -gt $Debt) { $adjustment *= $Debt/$remaining }
    $Debt*$NewRate+$adjustment
}
function Move-Toward([decimal]$From,[decimal]$To,[decimal]$Progress) {
    $From+($To-$From)*$Progress
}
function WC-Lines([array]$Channels,[array]$Ratios) {
    $revenue = Sum-Decimal $Channels
    $inventory = $revenue*[decimal]$Ratios[0]
    $assets = $inventory+$revenue*[decimal]0.0543+($Channels[0]+$Channels[1])*[decimal]0.014+$Channels[2]*[decimal]0.18
    $liabilities = $inventory*[decimal]$Ratios[1]+$revenue*[decimal]$Ratios[2]
    @{ Net=$assets-$liabilities; Assets=$assets; Liabilities=$liabilities }
}

function Value-Case([hashtable]$Case,[int]$Revision) {
    $correctCoupon = $Revision -ge 1
    $withFee = $Revision -ge 3
    $stubShare = $holidayShare
    if ($Revision -ge 2) { $stubShare += [decimal]($p1Q4Days-30)/$fullQ4Days }
    $seasonBase = @($ytd26.Store,$ytd26.Direct,$ytd26.Other)
    $first39 = [decimal]0
    $futureStub = [decimal]0
    $channel = @(for ($i=0; $i -lt 3; $i++) {
        $scale = 1+[decimal]$Case.Growth[$i][0]
        $first39 += $seasonBase[$i]*$scale
        $futureStub += $q4Channel[$i]*$scale*$stubShare
        $q4Channel[$i]*(1-$holidayShare)+($seasonBase[$i]+$q4Channel[$i]*$stubShare)*$scale
    })
    $projected = @(,$channel)
    for ($y=1; $y -lt 10; $y++) {
        $channel = @(for ($i=0; $i -lt 3; $i++) {
            $channel[$i]*(1+[decimal]$Case.Growth[$i][$y])
        })
        $projected += ,$channel
    }
    $g = [decimal]$Case.G
    $return = $discount
    if ($null -ne $Case.Return) { $return = [decimal]$Case.Return }
    $p11Sales = (Sum-Decimal $channel)*(1+$g)
    $p11EBIT = $p11Sales*(1-(Sum-Decimal $Case.Costs[2]))
    $investment = $g/$return*$p11EBIT*(1-$normalTax)
    $p11DA = $p11Sales*[decimal]$Case.DA[3]
    $p11WC = (WC-Lines $channel $Case.Working[2]).Net*$g
    $lastCapexRatio = ($investment+$p11DA-$p11WC)/$p11Sales
    $debt = $grossDebt
    $working = $octWC
    $fixed = 1103+($q4Capex-$q4DA)*$novTime
    $otherAssets = [decimal](793+108+93)
    $otherLiabilities = [decimal](1112-996+118+84-8)
    $nci = [decimal]2
    $equity = $working+$fixed+$otherAssets-$otherLiabilities-$debt-$nci
    $pv = [decimal]0
    $dated = $asOf
    $rebuiltFirst = $null
    $rebuiltP2Interest = [decimal]0
    for ($y=1; $y -le 10; $y++) {
        $end = $asOf.AddYears($y)
        $revenue = Sum-Decimal $projected[$y-1]
        $coupon = Interest-OnDebt $debt ([decimal]$Case.Refi) $dated $end $correctCoupon
        $fee = [decimal]0
        if ($withFee) { $fee = Facility-Cost $dated $end }
        if ($y -eq 1) {
            $first = $Case.First
            $baseCosts = $first39*[decimal]$first[0]+$futureStub*[decimal]$Case.NovPenalty+
                857*[decimal]$first[1]+832*([decimal]0.60*$first39/$ytd26.Sales+[decimal]0.40*[decimal]$first[2])+
                $first39*[decimal]$first[3]+388*[decimal]$first[4]
            $cost = $baseCosts+($q4Sales*(1-$holidayShare)+$futureStub)*(Sum-Decimal $q4Cost)
            $capex = $q4Capex*(1-$novTime)+($first39+$futureStub)*[decimal]$Case.Capex[0]
            $da = $q4DA*(1-$novTime)+($first39+$futureStub)*[decimal]$Case.DA[0]
            $wcRatios = $Case.Working[0]
        } else {
            if ($y -le 5) {
                $from = 0; $to = 1; $weight = [decimal]($y-2)/3; $wcWeight = [decimal]($y-1)/4
                $capex = $revenue*(Move-Toward $Case.Capex[1] $Case.Capex[2] $weight)
            } else {
                $from = 1; $to = 2; $weight = [decimal]($y-5)/5; $wcWeight = $weight
                $capex = $revenue*(Move-Toward $Case.Capex[2] $lastCapexRatio $weight)
            }
            $da = $revenue*(Move-Toward $Case.DA[$from+1] $Case.DA[$to+1] $weight)
            $costRatio = Move-Toward (Sum-Decimal $Case.Costs[$from]) (Sum-Decimal $Case.Costs[$to]) $weight
            $cost = $revenue*$costRatio
            $wcRatios = @(for ($i=0; $i -lt 3; $i++) {
                Move-Toward $Case.Working[$from][$i] $Case.Working[$to][$i] $wcWeight
            })
        }
        $ebit = $revenue-$cost
        $preTax = $ebit-$coupon-$fee
        $tax = [math]::Max([decimal]0,$preTax*$normalTax)
        if ($y -eq 1) {
            $oldTaxBase = $q4EBIT*(1-$holidayShare)-$coupon*(1-$novTime)/4
            if ($withFee) { $oldTaxBase -= Facility-Cost $asOf $fy26End }
            $tax = [math]::Max([decimal]0,$oldTaxBase*$holidayTax)+[math]::Max([decimal]0,($preTax-$oldTaxBase)*$normalTax)
        }
        $ni = $preTax-$tax
        $workingLines = WC-Lines $projected[$y-1] $wcRatios
        $netInvestment = $capex-$da+$workingLines.Net-$working
        $netBorrow = [math]::Min($netInvestment*$leverage,[math]::Max([decimal]0,$cap*($ebit+$da)-$debt))
        $owner = $ni-$netInvestment+$netBorrow
        $fixed += $capex-$da
        $debt += $netBorrow
        $equity += $ni-$owner
        $rou = 996*(1+[decimal]0.60*($projected[$y-1][0]/$ttm.Store-1))
        Close-To ($workingLines.Assets+$fixed+$otherAssets+$rou) ($workingLines.Liabilities+$otherLiabilities+$rou+$debt+$equity+$nci) "P$y balance sheet"
        $pv += $owner/(Compound $discount $y)
        $working = $workingLines.Net
        $dated = $end
        if ($y -eq 1) {
            $rebuiltFirst = @($revenue,$ebit,$ni,$da,$capex,$netBorrow,$owner,$fee)
        }
        if ($y -eq 2) { $rebuiltP2Interest = $coupon }
    }
    Close-To ($p11Sales*$lastCapexRatio-$p11DA+$working*$g) $investment 'P11 operating reinvestment'
    $p11Interest = Interest-OnDebt $debt ([decimal]$Case.Refi) $dated $asOf.AddYears(11) $correctCoupon
    $p11NI = ($p11EBIT-$p11Interest)*(1-$normalTax)
    $p11Headroom = [math]::Max([decimal]0,$cap*($p11EBIT+$p11DA)-$debt)
    $p11Borrow = [math]::Min($investment*$leverage,[math]::Min($debt*$g,$p11Headroom))
    $tv = ($p11NI-$investment+$p11Borrow)/($discount-$g)
    $tvPV = $tv/(Compound $discount 10)
    $excess = $unadjustedExcess
    if ($withFee) { $excess -= (Facility-Cost $asOf.AddDays(-30) $asOf)*(1-$holidayTax) }
    $rawValue = ($pv+$tvPV+$excess)/$shares
    @{ Value=[math]::Max([decimal]0,$rawValue); P1=$rebuiltFirst; P2Interest=$rebuiltP2Interest;
       Stub=$futureStub; PV=$pv; TV=$tv; TVPV=$tvPV; Investment=$investment; Excess=$excess }
}

function Read-StageOutcomes([string]$File,[string]$Heading) {
    $document = Get-Content (Join-Path (Split-Path $PSScriptRoot -Parent) $File) -Encoding UTF8 -Raw
    $section = [regex]::Match($document,"(?ms)^#{1,6} $Heading\r?\n(.*?)(?=^#|\z)")
    Require $section.Success "Missing outcomes section in $File"
    $entries = [ordered]@{}
    foreach ($line in ($section.Groups[1].Value -split '\r?\n')) {
        if (!$line.StartsWith('|')) { continue }
        $fields = $line.Trim().Trim('|').Split('|').Trim()
        if ($fields[0] -notmatch '^[A-E]$') { continue }
        Require (!$entries.Contains($fields[0])) "Duplicate ID in $File"
        if ($Heading -eq 'Outcomes') {
            $entries[$fields[0]] = @{ Name=$fields[1]; P=[decimal]$fields[3].Trim('*') }
        } else {
            $entries[$fields[0]] = @{ Name=$fields[1]; P=[decimal]$fields[2].Trim('*'); Value=[decimal]$fields[3].Trim('$*') }
        }
    }
    Require ($entries.Count -eq 5) "Missing IDs in $File"
    $entries
}
$weigh = Read-StageOutcomes '02-weigh.md' 'Outcomes'
$model = Read-StageOutcomes '03-model.md' 'Outcome table'
$refute = Read-StageOutcomes '04-refute.md' 'Outcome table'
$compare = Read-StageOutcomes '05-compare.md' 'Outcome table'
$refuteText = Get-Content (Join-Path (Split-Path $PSScriptRoot -Parent) '04-refute.md') -Encoding UTF8 -Raw
$compareText = Get-Content (Join-Path (Split-Path $PSScriptRoot -Parent) '05-compare.md') -Encoding UTF8 -Raw
Require (![regex]::IsMatch($compareText,'(?m)^\| C\d+ .*\| Confirmed')) 'Compare has an applied finding to review.'
$changes = [regex]::Matches($refuteText,'(?m)^\| (R[123]) \| ([A-D]) \| (\d\.\d\d) \u2192 (\d\.\d\d) \| \$(\d+\.\d\d) \u2192 \$(\d+\.\d\d) \|')
Require ($changes.Count -eq 12) 'Missing Refute change-log rows.'
$weighted = [decimal[]]@(0,0,0,0)
$printedTotal = [decimal]0
$totalP = [decimal]0
$final = [ordered]@{}
foreach ($id in $compare.Keys) {
    $logged = $compare[$id]
    Require ($logged.Name.Length -gt 0 -and $logged.Name -ceq $weigh[$id].Name -and
        $logged.Name -ceq $model[$id].Name -and $logged.Name -ceq $refute[$id].Name) "Name mismatch in $id"
    $p = $pE
    if ($id -ne 'E') { $p = [decimal]$drivers[$id].P }
    Close-To $p $weigh[$id].P "$id weight from Weigh"
    Close-To $p $model[$id].P "$id weight from Model"
    Close-To $p $refute[$id].P "$id weight from Refute"
    Close-To $p $logged.P "$id weight from Compare"
    Require ($p % [decimal]0.01 -eq 0 -and ($p -lt [decimal]0.10 -or $p % [decimal]0.05 -eq 0)) "Invalid probability step for $id"
    $totalP += $p
    if ($id -ne 'E') {
        $stages = @(0..3 | ForEach-Object { Value-Case $drivers[$id] $_ })
        Close-To (Round-N $stages[0].Value) $model[$id].Value "$id modeled value"
        for ($j=0; $j -lt 4; $j++) { $weighted[$j] += $p*$stages[$j].Value }
        foreach ($change in $changes) {
            if ($change.Groups[2].Value -ne $id) { continue }
            $revision = [int]$change.Groups[1].Value.Substring(1)
            Close-To $p ([decimal]$change.Groups[3].Value) "R$revision $id before probability"
            Close-To $p ([decimal]$change.Groups[4].Value) "R$revision $id after probability"
            Close-To (Round-N $stages[$revision-1].Value) ([decimal]$change.Groups[5].Value) "R$revision $id before value"
            Close-To (Round-N $stages[$revision].Value) ([decimal]$change.Groups[6].Value) "R$revision $id after value"
        }
        $last = $stages[3]
        $value = $last.Value
        "$id prior=$($logged.Value) rebuild=$value PV explicit=$($last.PV) TV=$($last.TV) PV terminal=$($last.TVPV) investment=$($last.Investment) excess=$($last.Excess)"
        "$id P1 sales, EBIT, NI, DA, capex, borrowing, FCFE, fees = $($last.P1 -join ', '); P2 coupon $($stages[0].P2Interest) -> $($stages[1].P2Interest); missing date sales $($stages[2].Stub-$stages[1].Stub)"
    } else {
        $recovery = 318+177*[decimal]0.90+1281*[decimal]0.60+139*[decimal]0.20+
            1103*[decimal]0.45+81*[decimal]0.80+93*[decimal]0.20+500
        $claims = $grossDebt+916+601-12+100
        $rawRecovery = ($recovery-$claims)/($shares*(Compound $discount 2))
        $value = [math]::Max([decimal]0,$rawRecovery)
        Close-To (Round-N $value) $model[$id].Value "$id modeled recovery"
        "$id prior=$($logged.Value) rebuild=$value recoveries=$recovery claims=$claims raw=$rawRecovery"
    }
    $rounded = Round-N $value
    Close-To $rounded $refute[$id].Value "$id value from Refute"
    Close-To $rounded $logged.Value "$id value from Compare"
    $printedTotal += $p*$rounded
    $final[$id] = @{ Name=$logged.Name; P=$p; Value=$rounded }
}
Close-To $totalP 1 'Total probability'
foreach ($revision in 1..3) {
    $effect = $weighted[$revision]-$weighted[$revision-1]
    $effectPattern = '(?m)^\| R{0} .*?\| Confirmed, applied \| ([+\-\u2212])\$(\d+\.\d+) \|' -f $revision
    $reported = [regex]::Match($refuteText,$effectPattern)
    Require $reported.Success "Missing reported effect for R$revision"
    $expected = [decimal]$reported.Groups[2].Value
    if ($reported.Groups[1].Value -ne '+') { $expected = -$expected }
    Close-To (Round-N $effect 4) $expected "R$revision weighted effect"
    "R$revision weighted effect $effect"
}
Close-To (Round-N $printedTotal) (Round-N $weighted[3]) 'Published versus unrounded weighted total'
$totalPattern = '(?im)^\|[^\r\n]*\*\*(?:Probability-)?weighted(?: fair value)?\*\*[^\r\n]*\*\*1\.00\*\*[ ]*\|[ ]*\*\*\$(\d+\.\d{2})\*\*[ ]*\|'
foreach ($document in @($refuteText,$compareText)) {
    $publishedTotal = [regex]::Match($document,$totalPattern)
    Require $publishedTotal.Success 'Missing published weighted total.'
    Close-To (Round-N $printedTotal) ([decimal]$publishedTotal.Groups[1].Value) 'Published total'
}
"Weighted before=$($weighted[0]) after=$($weighted[3]); printed-table calculation=$printedTotal."

$culture = [cultureinfo]::InvariantCulture
$objects = @(foreach ($entry in $final.Values) {
    $nameLiteral = ConvertTo-Json $entry.Name -Compress
    '  {"name": '+$nameLiteral+', "probability": '+$entry.P.ToString('0.00',$culture)+
        ', "fair_value": '+$entry.Value.ToString('0.00',$culture)+'}'
})
$json = "[`n"+($objects -join ",`n")+"`n]"
[array]$parsed = ConvertFrom-Json $json
Require ($parsed.Count -eq $final.Count) 'Wrong JSON array length.'
$i = 0
foreach ($entry in $final.Values) {
    $item = $parsed[$i]
    Require (($item.PSObject.Properties.Name -join ',') -ceq 'name,probability,fair_value') 'Unexpected JSON fields.'
    Require ($item.name -ceq $entry.Name) 'JSON name mismatch.'
    Close-To ([decimal]$item.probability) $entry.P 'JSON probability mismatch'
    Close-To ([decimal]$item.fair_value) $entry.Value 'JSON value mismatch'
    $i++
}
$json
