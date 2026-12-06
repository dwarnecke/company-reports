$ErrorActionPreference = 'Stop'

# Import the prior driver inputs only.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '05-refute-recompute.ps1') -Raw
$start = $source.IndexOf('$asOf =')
$end = $source.IndexOf('function Get-OverlapDays')
if ($start -lt 0 -or $end -le $start) { throw 'Refute driver block missing.' }
. ([scriptblock]::Create($source.Substring($start,$end-$start)))

$dayCount = [decimal]360 # Existing SOFR loan, Amended Credit Agreement section 2.8(d).
$amendment = [datetime]'2026-11-09'
$effectsExpected = [decimal[]](3.41085,-0.02946,-0.22151,-0.00139,0,0.05280,0.02322)

function Round-Cents {
    param([decimal]$Number)
    [decimal]::Round($Number,2,[MidpointRounding]::AwayFromZero)
}

function Update-LossLedger {
    param([decimal[]]$Bank,[decimal]$EBT,[decimal]$Revenue,[int]$Period)
    $domestic = $EBT*$taxInputs.Domestic
    $positive = [math]::Max([decimal]0,$domestic)
    $loss = [math]::Max([decimal]0,-$domestic)
    $fedUsed = [math]::Min($Bank[0],$positive*$taxInputs.FedLimit)
    $stateUsed = [math]::Min($Bank[1],$positive*$taxInputs.StateLimit)
    $Bank[0] += $loss*$taxInputs.NewFed-$fedUsed
    $Bank[1] += $loss*$taxInputs.NewState-$stateUsed
    $fed = ($positive-$fedUsed)*$taxInputs.Federal
    $state = ($positive-$stateUsed)*$taxInputs.State
    $foreign = [math]::Max([math]::Min([decimal]25,$Revenue*[decimal]0.01),
        $EBT*(1-$taxInputs.Domestic)*$taxInputs.Foreign)
    $credit = [math]::Min([math]::Min($Bank[2],$taxInputs.MaxCredits),$fed/2)
    $Bank[2] -= $credit
    if ($Period -ge 4) { $Bank[2] = [math]::Max([decimal]0,$Bank[2]-$taxInputs.Expiry) }
    [decimal[]]@(($fed+$state+$foreign-$credit),($fedUsed*$taxInputs.Federal+$stateUsed*$taxInputs.State+$credit))
}

function Sum-CommitmentFee {
    param([datetime]$From,[datetime]$To,[decimal]$OpeningUndrawn,[decimal]$Advance)
    $fee = [decimal]0
    $expiry = if ($To -lt $drawDeadline) { $To } else { $drawDeadline }
    $advanceDate = if ($To -gt $drawDeadline) { $drawDeadline.AddDays(-1) } else { $To }
    $firstAnniversary = $amendment.AddYears(1)
    $secondAnniversary = $amendment.AddYears(2)
    for ($day=$From; $day -lt $expiry; $day=$day.AddDays(1)) {
        $tier = 0
        if ($day -gt $firstAnniversary) { $tier++ }
        if ($day -gt $secondAnniversary) { $tier++ }
        $undrawn = if ($day -ge $advanceDate) { $OpeningUndrawn-$Advance } else { $OpeningUndrawn }
        $fee += $undrawn*$fees[$tier]/$dayCount
    }
    $fee
}

function Measure-ReviewCase {
    param([string]$ID,[decimal]$Discount,[int]$Step,[switch]$DayCountFix,[switch]$NoDraw,
        [switch]$Freeze,[switch]$TaxFloor)
    $inputCase = $cases[$ID]
    $isD = $ID -eq 'D'
    $accrual = if ($Step -ge 7) { $interestReceivable } else { [decimal]0 }
    $financialExcess = $cashBridge+$accrual-$reserve
    $leverage = $septBookDebt/($septEquity+$septBookDebt-($septCash+$accrual-$reserve))
    $wc = $septWC-$autumnWCRelease-$accrual
    $fixed = $fixedStart
    $term = $principalTerm
    $notes = $principalNotes
    $lease = $principalLease
    $opEquity = $wc+$fixed+$reserve+$otherOperating-$term-$notes-$lease
    $commitment = $draw0
    $bank = [decimal[]]($taxInputs.NOL,$taxInputs.StateNOL,$taxInputs.Credits)
    $df = [decimal]1
    $pv = [decimal]0

    $years = for ($p=1; $p -le 10; $p++) {
        $i = $p-1
        $from = $asOf.AddYears($i)
        $to = $asOf.AddYears($p)
        $length = [decimal]($to-$from).Days
        $vax = $inputCase.CovidDoses[$i]*$inputCase.CovidPrice[$i]+
            $inputCase.OtherDoses[$i]*$inputCase.OtherPrice[$i]+$inputCase.Ready[$i]
        $other = $inputCase.OtherRevenue[$i]
        $starts = $inputCase.OncologyStarts[$i]
        if ($p -gt 1 -and $starts -gt 0) { $starts *= $revisedStarts[$ID]/$inputCase.OncologyStarts[9] }
        $oncology = $starts*$inputCase.OncologyPrice[$i]
        $booked = if ($Step -ge 1) { $oncology } else { $oncology*$oldPriceFactor }
        $revenue = $vax+$other+$booked
        $cogs = $vax*$inputCase.VaxCost[$i]+$oncology*$inputCase.OncCost[$i]+$other*[decimal]0.15
        $rd = $inputCase.RD[$i]
        $sga = $inputCase.SGA[$i]
        $da = $inputCase.DA[$i]
        $capex = $inputCase.Capex[$i]
        if ($p -eq 1) {
            $revenue += $december.Covid+$december.OtherVax+$december.Ready+$december.Other
            $cogs += $december.Cost
            $rd += $december.RD
            $sga += $december.SGA
            $da += $december.DA
            $capex += $december.Capex
        }
        $ebit = $revenue-$cogs-$rd-$sga # Includes SBC.
        $wcRate = $inputCase.WC[$i]
        if ($p -eq $inputCase.FadeYear) { $lock = [decimal[]](($ebit/$revenue),($capex/$revenue),($da/$revenue),$wcRate) }
        if ($Freeze -and $p -gt $inputCase.FadeYear) {
            $ebit = $revenue*$lock[0]
            $capex = $revenue*$lock[1]
            $da = $revenue*$lock[2]
            $wcRate = $lock[3]
        }
        $wcEnd = $revenue*$wcRate
        $workingInvestment = $wcEnd-$wc
        $otherInvestment = $inputCase.OtherInvestment[$i]
        $netInvestment = $capex-$da+$workingInvestment+$otherInvestment
        $advance = [decimal]0
        if ($inputCase.Draw -and -not $NoDraw -and $p -le 3) {
            $want = [math]::Min($commitment,[math]::Max([decimal]0,$netInvestment*$leverage))
            $unit = if ($commitment -eq $draw0) { [decimal]1 } else { [decimal]0.5 }
            if ($want -ge 10*$unit) { $advance = [math]::Floor($want/$unit)*$unit }
        }
        $termPaid = if ($isD -and $p -eq 5) { [decimal]200 } else { [decimal]0 }
        $notePaid = if ($isD -and $p -eq 6) { $notes } else { [decimal]0 }
        $termInterest = if ($p -le 5) { $term*$termRate } else { $term*$inputCase.TermRefi }
        if ($p -le 5 -and $Step -ge 4) {
            $contractDays = if ($p -eq 5) { [decimal]($termMaturity-$from).Days } else { $length }
            $divisor = if ($DayCountFix) { $dayCount } else { $length }
            $termInterest = $term*$termRate*($contractDays/$divisor)+
                ($term-$termPaid)*$inputCase.TermRefi*(($length-$contractDays)/$length)
        }
        $noteInterest = [decimal]0
        if (-not $isD -and $p -ge 6) {
            $fraction = [decimal]1
            if ($p -eq 6) {
                $fraction = if ($Step -ge 4) { [decimal]($to-$noteMaturity).Days/$length } else { [decimal]0.75 }
            }
            $noteInterest = $notes*$inputCase.NoteRefi*$fraction
        }
        $fee = [decimal]0
        if ($p -le 3) {
            $undrawn = $commitment+$contingentDraw
            $fee = if ($Step -ge 4) { Sum-CommitmentFee $from $to $undrawn $advance } else { $undrawn*$fees[$i] }
        }
        $interest = $termInterest+$noteInterest+$lease*$leaseRate+$fee
        $ebt = $ebit-$interest
        $tax = Update-LossLedger $bank $ebt $revenue $p
        $ni = $ebt-$tax[0]
        $borrowing = $advance-$termPaid-$notePaid-$lease
        $ownerCash = $ni-$netInvestment+$borrowing
        $impairment = if ($isD) { $inputCase.NoncashExit[$i] } else { [decimal]0 }
        $fixed += $capex-$da+$otherInvestment-$impairment
        $wc = $wcEnd
        $opEquity += $ni-$ownerCash-$impairment
        $term += $advance-$termPaid
        $notes -= $notePaid
        $lease = [decimal]0
        $commitment -= $advance
        $capital = $fixed+$wc+$reserve+$otherOperating
        if ([math]::Abs($capital-$opEquity-$term-$notes) -gt [decimal]0.00000001) {
            throw "Operating balance sheet mismatch $ID P$p"
        }
        $df *= 1+$Discount
        $pv += $ownerCash/$df
        [pscustomobject][ordered]@{
            Period=$p; Revenue=$revenue; EBIT=$ebit; TermInterest=$termInterest; Interest=$interest
            Tax=$tax[0]; NetIncome=$ni; OwnerCash=$ownerCash; FedNOL=$bank[0]; StateNOL=$bank[1]
            Capital=$capital; Debt=$term+$notes; OpEquity=$opEquity
        }
    }

    $g = $inputCase.Growth
    $terminalReturn = $inputCase.Return
    if ($terminalReturn -eq $r -or ($ID -eq 'C' -and $Step -ge 2) -or
        ($ID -eq 'A' -and $Step -ge 3)) { $terminalReturn = $Discount }
    $taxRate = $taxInputs.Domestic*($taxInputs.Federal+$taxInputs.State)+(1-$taxInputs.Domestic)*$taxInputs.Foreign
    $p11Ebit = $years[9].EBIT*(1+$g)
    $ongoingInterest = $term*$inputCase.TermRefi+$notes*$inputCase.NoteRefi
    $p11Pretax = $p11Ebit-$ongoingInterest
    $opTax = $p11Ebit*$taxRate
    $niTax = $p11Pretax*$taxRate
    if ($Step -ge 5 -or $TaxFloor) {
        $opTax = [math]::Max([decimal]0,$opTax)
        $niTax = [math]::Max([decimal]0,$niTax)
    }
    $nopat = $p11Ebit-$opTax
    $p11Investment = $nopat*$g/$terminalReturn
    $p11Cash = $p11Pretax-$niTax-$p11Investment
    $terminal = $p11Cash/($Discount-$g)
    $pvTerminal = $terminal/$df
    $pvShields = [decimal]0
    $laterEBIT = $p11Ebit
    $laterEBT = $p11Pretax
    $laterRevenue = $years[9].Revenue*(1+$g)
    for ($p=11; $p -le 40 -and $bank[0]+$bank[1]+$bank[2] -gt 0; $p++) {
        $df *= 1+$Discount
        $shield = Update-LossLedger $bank $laterEBT $laterRevenue $p
        $pvShields += $shield[1]/$df
        $laterRevenue *= 1+$g
        $laterEBIT *= 1+$g
        $laterEBT = if ($Step -ge 6) { $laterEBIT-$ongoingInterest } else { $laterEBT*(1+$g) }
    }
    $equity = $pv+$pvTerminal+$pvShields+$financialExcess-$legal/(1+$Discount)
    [pscustomobject][ordered]@{
        ID=$ID; Probability=$inputCase.Probability; Raw=$equity/$shares; Value=[math]::Max([decimal]0,$equity/$shares)
        Equity=$equity; PVExplicit=$pv; PVTerminal=$pvTerminal; PVShields=$pvShields; Terminal=$terminal
        P11Cash=$p11Cash; P11Nopat=$nopat; P11Investment=$p11Investment; P11CashTax=$niTax; Rows=$years
    }
}

function Measure-ReviewRecovery {
    param([int]$Step)
    $accrued = if ($Step -ge 7) { $interestReceivable } else { [decimal]0 }
    $cash = $cashBridge+$accrued-$distress.Years*$distress.Burn-$distress.Contingency
    $residual = $cash+$distress.Sale-$principalTerm-$principalNotes-$distress.OtherPriority
    $df = [decimal]1
    for ($p=1; $p -le $distress.Years; $p++) { $df *= 1+$r }
    $raw = $residual/$df/$shares
    [pscustomobject]@{ ID='E'; Probability=$distress.Probability; Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
}

function Measure-ReviewWeighted {
    param($Results)
    $sum = [decimal]0
    $weight = [decimal]0
    foreach ($item in $Results) { $sum += $item.Value*$item.Probability; $weight += $item.Probability }
    if ([math]::Abs($weight-1) -gt [decimal]0.000000001) { throw 'Probability weights fail.' }
    $sum
}

if ([decimal]121/([decimal]1.1*[decimal]1.1) -ne 100 -or $r -ne [decimal]0.0955) { throw 'Decimal check failed.' }
$netCapital = $septEquity+$septBookDebt-($septCash+$interestReceivable-$reserve)
$operatingAssets = $septWC-$interestReceivable+($fixedStart-30+36)+$otherOperating+$reserve
if ($netCapital -ne $operatingAssets -or $netCapital -ne 3142 -or
    $cashBridge+$interestReceivable-$reserve -ne 7471 -or $shares -ne [decimal]428.620975) {
    throw 'Baseline reconciliation failed.'
}
"Opening invested capital / excess assets / diluted share proxy: $netCapital / $($cashBridge+$interestReceivable-$reserve) / $shares"

$historyByStep = @{}
$lastTotal = [decimal]0
for ($step=0; $step -le 7; $step++) {
    $runs = @($(foreach ($id in $cases.Keys) { Measure-ReviewCase $id $r $step })) + @(Measure-ReviewRecovery $step)
    $historyByStep[$step] = $runs
    $total = Measure-ReviewWeighted $runs
    if ($step -gt 0) {
        $effect = $total-$lastTotal
        if ([decimal]::Round($effect,5) -ne $effectsExpected[$step-1]) { throw "R$step effect mismatch: $effect" }
        "R$step reproduced: $effect"
    }
    $lastTotal = $total
}
$oldB = Measure-ReviewCase 'B' $r 0
$taxFloorB = Measure-ReviewCase 'B' $r 0 -TaxFloor
"R5 original tax and standalone raw B: $($oldB.P11CashTax); $($oldB.Raw) -> $($taxFloorB.Raw)"
$previous = $historyByStep[7]
$corrected = @($(foreach ($id in $cases.Keys) { Measure-ReviewCase $id $r 7 -DayCountFix })) + @(Measure-ReviewRecovery 7)
$previousExact = Measure-ReviewWeighted $previous
$correctedExact = Measure-ReviewWeighted $corrected
if ([math]::Abs($previousExact-[decimal]'5.7420478635751552194919978980') -gt [decimal]0.0000000001) {
    throw 'Compare unrounded value does not reproduce.'
}

$compareMd = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\06-compare.md') -Raw -Encoding UTF8
$refuteMd = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-refute.md') -Raw -Encoding UTF8
$weighMd = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\02-weigh.md') -Raw -Encoding UTF8
$outcomePattern = '(?m)^\|\s*([A-E])\s*\|\s*([^|\r\n]+?)\s*\|\s*(\d+)%\s*\|\s*\$(\d+\.\d{2})\s*\|'
$compareRows = [regex]::Matches($compareMd,$outcomePattern)
$refuteRows = [regex]::Matches($refuteMd,$outcomePattern)
if ($compareRows.Count -ne 5 -or $refuteRows.Count -ne 5 -or $compareMd -notmatch 'No outside discrepancy adopted') {
    throw 'Prior outcome tables or adoption status differ.'
}

$refuteLogPattern = '(?m)^\|\s*R([1-7])\s*\|\s*([A-E])\s*\|\s*(\d+)%\s*[^\d|]+?\s*(\d+)%\s*\|\s*\$(\d+\.\d{2})\s*[^\d|]+?\s*\$(\d+\.\d{2})\s*\|'
$logged = [regex]::Matches($refuteMd,$refuteLogPattern)
$expectedLog = @{}
for ($step=1; $step -le 7; $step++) {
    for ($i=0; $i -lt $previous.Count; $i++) {
        $a = $historyByStep[$step-1][$i]
        $b = $historyByStep[$step][$i]
        if ([math]::Abs($a.Value-$b.Value) -gt [decimal]0.000000001) { $expectedLog["$step-$($b.ID)"] = @($a,$b) }
    }
}
foreach ($line in $logged) {
    $f = $line.Groups
    $key = "$($f[1].Value)-$($f[2].Value)"
    $pair = $expectedLog[$key]
    if ($null -eq $pair -or (Round-Cents $pair[0].Value) -ne [decimal]$f[5].Value -or
        (Round-Cents $pair[1].Value) -ne [decimal]$f[6].Value -or
        $pair[0].Probability*100 -ne [decimal]$f[3].Value -or $pair[1].Probability*100 -ne [decimal]$f[4].Value) {
        throw "Refute change log mismatch $key"
    }
    $expectedLog.Remove($key)
}
if ($expectedLog.Count -ne 0) { throw 'Refute change log omits an outcome.' }
"Verified $($logged.Count) Refute change log rows."

$seen = @{}
$previousPrinted = [decimal]0
$correctedPrinted = [decimal]0
$table = for ($i=0; $i -lt $compareRows.Count; $i++) {
    $prior = $compareRows[$i].Groups
    $refute = $refuteRows[$i].Groups
    $old = $previous[$i]
    $new = $corrected[$i]
    $id = $new.ID
    $name = $prior[2].Value
    $probability = $new.Probability
    if ($prior[1].Value -cne $id -or $refute[1].Value -cne $id -or
        $refute[2].Value -cne $name -or $seen.ContainsKey($id)) { throw "Outcome identity mismatch: $id" }
    $seen[$id] = $true
    if ((Round-Cents $old.Value) -ne [decimal]$prior[4].Value -or $prior[4].Value -ne $refute[4].Value -or
        100*$probability -ne [decimal]$prior[3].Value -or $prior[3].Value -ne $refute[3].Value) {
        throw "Previous case figures do not reproduce: $id"
    }
    $weighName = [regex]::Escape($name)
    $weighRow = [regex]::Match($weighMd,"(?m)^\|\s*$id\s*\|\s*$weighName\s*\|\s*[^|\r\n]+\|\s*(0\.\d+)\s*\|")
    if (-not $weighRow.Success -or [decimal]$weighRow.Groups[1].Value -ne $probability) {
        throw "Weigh outcome mismatch: $id"
    }
    $allowedStep = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability % $allowedStep -ne 0) { throw "Probability step mismatch: $id" }
    $previousPrinted += $probability*[decimal]$prior[4].Value
    $newCents = Round-Cents $new.Value
    $correctedPrinted += $probability*$newCents
    [pscustomobject][ordered]@{
        ID=$id; Name=$name; Probability=$probability; PreviouslyPrinted=[decimal]$prior[4].Value
        Recomputed=$old.Value; CorrectedRaw=$new.Raw; FairValue=$newCents
    }
}
'Verified outcome table'
$table | ConvertTo-Csv -NoTypeInformation
"Prior full-precision weighted value: $previousExact"
"Prior printed table weighted value: $previousPrinted -> $(Round-Cents $previousPrinted)"
"Corrected full-precision weighted value: $correctedExact; day-count effect=$($correctedExact-$previousExact)"
"Corrected printed table weighted value: $correctedPrinted -> $(Round-Cents $correctedPrinted)"

'Restated sensitivities'
foreach ($id in $cases.Keys) {
    $lower = Measure-ReviewCase $id ($r-[decimal]0.01) 7 -DayCountFix
    $higher = Measure-ReviewCase $id ($r+[decimal]0.01) 7 -DayCountFix
    $noNew = Measure-ReviewCase $id $r 7 -DayCountFix -NoDraw
    $frozen = Measure-ReviewCase $id $r 7 -DayCountFix -Freeze
    [pscustomobject][ordered]@{
        ID=$id; Minus100=(Round-Cents $lower.Value); Plus100=(Round-Cents $higher.Value)
        NoNewBorrowing=(Round-Cents $noNew.Value); HeldRatios=(Round-Cents $frozen.Value)
    } | ConvertTo-Csv -NoTypeInformation
}
'Restated financing and cash lines'
for ($i=0; $i -lt $cases.Count; $i++) {
    $new = $corrected[$i]
    $old = $previous[$i]
    "Bridge $($new.ID): PV owner cash=$($new.PVExplicit); PV terminal=$($new.PVTerminal); PV tax shields=$($new.PVShields); equity=$($new.Equity); P10 fed/state NOL=$($new.Rows[9].FedNOL)/$($new.Rows[9].StateNOL)"
    $changedLines = for ($j=0; $j -lt 10; $j++) {
        $a = $old.Rows[$j]
        $b = $new.Rows[$j]
        if ([math]::Abs($a.Interest-$b.Interest) -gt [decimal]0.000000001 -or
            [math]::Abs($a.OwnerCash-$b.OwnerCash) -gt [decimal]0.000000001) {
            $b | Select-Object Period,TermInterest,Interest,Tax,OwnerCash,FedNOL,StateNOL,OpEquity
        }
    }
    $changedLines | ConvertTo-Csv -NoTypeInformation
}

$invariant = [Globalization.CultureInfo]::InvariantCulture
$jsonLines = foreach ($row in $table) {
    $label = ConvertTo-Json -InputObject $row.Name -Compress
    $prob = $row.Probability.ToString('0.00',$invariant)
    $quote = $row.FairValue.ToString('0.00',$invariant)
    '  {"name": '+$label+', "probability": '+$prob+', "fair_value": '+$quote+'}'
}
$nl = [Environment]::NewLine
$json = '['+$nl+($jsonLines -join (','+$nl))+$nl+']'
if (-not $json.StartsWith('[') -or -not $json.EndsWith(']')) { throw 'Expected bare JSON array.' }
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $table.Count) { throw 'JSON outcome count differs.' }
$jsonWeighted = [decimal]0
for ($i=0; $i -lt $table.Count; $i++) {
    $item = $parsed[$i]
    $row = $table[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $row.Name -or [decimal]$item.probability -ne $row.Probability -or
        [decimal]$item.fair_value -ne $row.FairValue) { throw "JSON mismatch $i" }
    $jsonWeighted += [decimal]$item.probability*[decimal]$item.fair_value
}
if ($jsonWeighted -ne $correctedPrinted) { throw 'JSON weighting mismatch.' }
$json

