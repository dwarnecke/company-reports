$ErrorActionPreference = 'Stop'

# USD millions, millions of shares, and years ending December 1. Reuse only
# the recorded operating drivers and filing inputs of the Refute rebuild.
$publishedRefute = [decimal]6.17823702
$printedWeights = [ordered]@{ A = .30d; B = .35d; C = .20d; D = .10d; E = .05d }
$publishedNames = [ordered]@{
    A = 'Multi-Tumor Oncology'; B = 'Melanoma Franchise'; C = 'Respiratory Refocus'
    D = 'Procurement Erosion'; E = 'Financial Restructuring'
}
$previousValues = @{ A = 3.24d; B = 5.94d; C = 13.10d; D = 5.08d; E = 0.00d }
$previousEffects = @(-.00884d,-.00044d,-.04094d,.27653d,0d,.06467d)
$filingCash = @(1195d,3976d,2805d)
$capitalPayablesFiled = 32d
$openingLoans = @(600d,3000d,27d)
$basicSharesFiled = 404620975d
$awardDilution = 24d

. (Join-Path $PSScriptRoot '05-refute-recompute.ps1') | Out-Null

function Discount-Review([decimal]$Rate, [int]$Periods) {
    $presentFactor = [decimal]1
    $annualFactor = 1 / (1 + $Rate)
    for ($n = 0; $n -lt $Periods; $n++) { $presentFactor *= $annualFactor }
    $presentFactor
}

function Assert-Near([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "${Label}: expected $Expected, got $Actual"
    }
}

function Interval-Days([datetime]$Start, [datetime]$End, [datetime]$BandStart, [datetime]$BandEnd) {
    $first = $Start
    $last = $End
    if ($BandStart -gt $first) { $first = $BandStart }
    if ($BandEnd -lt $last) { $last = $BandEnd }
    [math]::Max(0, ($last - $first).Days)
}

function Review-FederalTax([decimal]$Taxable, [decimal]$AvailableLoss, [decimal]$AvailableCredit) {
    if ($Taxable -le 0) {
        return @{ Tax = [decimal]0; RemainingLoss = $AvailableLoss - $eligibleLosses * $Taxable; RemainingCredit = $AvailableCredit }
    }
    $lossDeducted = [math]::Min($AvailableLoss, $Taxable * $nolUsage)
    $grossTax = ($Taxable - $lossDeducted) * $federalRate
    $creditDeducted = [math]::Min($AvailableCredit, $grossTax / 2)
    @{ Tax = $grossTax - $creditDeducted; RemainingLoss = $AvailableLoss - $lossDeducted; RemainingCredit = $AvailableCredit - $creditDeducted }
}

Assert-Near (121d * (Discount-Review .10d 2)) 100d .000000000000001d 'Two-year discount'
$filedShareCount = $basicSharesFiled / 1000000 + $awardDilution
Assert-Near $filedShareCount $shares 0 'Share count'
$filedCash = $filingCash[0] + $filingCash[1] + $filingCash[2]
$estimatedFY26Revenue = [math]::Round([decimal]$history.Revenue[0] * 1.20d, 0)
$decemberRevenue = [decimal]$december.Vaccine + $december.Other
$estimatedQ4Revenue = $estimatedFY26Revenue - $history.Revenue[1]
$q4Cost = [decimal]$fy26.Costs - $history.Costs[1]
$q4RD = [decimal]$fy26.RD - $history.RD[1]
$q4SGA = [decimal]$fy26.SGA - $history.SGA[1]
$q4Investment = [decimal]$fy26.Capex - $history.Capex[1]
$decOperatingProfit = $decemberRevenue - $december.Costs - ($q4RD + $q4SGA) / 3
$octNovOperatingProfit = $estimatedQ4Revenue - $q4Cost - $q4RD - $q4SGA - $decOperatingProfit
$cashAtOpening = $filedCash + $octNovOperatingProfit + $octNov.DA - $q4Investment * 2 / 3 +
    $octNov.WCRelease - $octNov.Tax - $octNov.Lease - $octNov.Interest + $octNov.Yield
$assetCredit = $cashAtOpening - $reserve + $financialReceivable + $quotedEquities - $taxPayableNet
$oldWc = [decimal](1367 + 313 + 408 + 69 + 87) - (259 + 1395 + 268 + 56 + 139)
$oldFixed = [decimal](2036 + 102 + 52 + 687 + 43) - (653 + 2 + 1 + 27)
$initialWC = $oldWc - $octNov.WCRelease
$initialFixed = $oldFixed + $q4Investment * 2 / 3 - $octNov.DA
$loanRatio = ($openingLoans[0] + $openingLoans[1] + $openingLoans[2]) / ($oldWc + $oldFixed + $reserve)
Assert-Near $assetCredit 7550d 0 'Opening excess assets'
Assert-Near ($initialWC + $initialFixed + $reserve) 2160d 0 'Opening invested capital'
Assert-Near ($oldWc + $capitalPayablesFiled) 159d 0 'Adjusted September working capital'
Assert-Near ($oldFixed - $capitalPayablesFiled) 2205d 0 'Adjusted September fixed capital'

$trailing = [ordered]@{}
foreach ($line in @('Revenue','EBIT','NI','DA','SBC','Capex','BoughtIntangibles','CFO')) {
    $filedLine = $history[$line]
    $trailing[$line] = [decimal]$filedLine[0] + $filedLine[1] - $filedLine[2]
}
$trailingWC = 0d
foreach ($line in @('ARrelease','InventoryRelease','PrepaidRelease','PayableRelease','AccruedRelease','DeferredRelease')) {
    $filedLine = $history[$line]
    $trailingWC -= [decimal]$filedLine[0] + $filedLine[1] - $filedLine[2]
}
Row (@('Trailing history') + @($trailing.Values) + $trailingWC)

# November 24, 2029 is a Saturday. The Thursday and Friday immediately
# before it are Thanksgiving and the expressly excluded following day.
$novemberFirst = [datetime]::new($lastDraw.Year, 11, 1)
$firstThursday = $novemberFirst.AddDays((7 + [int][DayOfWeek]::Thursday - [int]$novemberFirst.DayOfWeek) % 7)
$thanksgiving = $firstThursday.AddDays(21)
$permittedDrawDate = $lastDraw.AddDays(-1)
while ($permittedDrawDate.DayOfWeek -in @([DayOfWeek]::Saturday,[DayOfWeek]::Sunday) -or
    $permittedDrawDate -eq $thanksgiving -or $permittedDrawDate -eq $thanksgiving.AddDays(1)) {
    $permittedDrawDate = $permittedDrawDate.AddDays(-1)
}
if ($permittedDrawDate -ne [datetime]'2029-11-21') { throw 'Unexpected final funding date' }
Row @('Final Ares draw date, before and after', $lastDraw.AddDays(-1).ToString('yyyy-MM-dd'), $permittedDrawDate.ToString('yyyy-MM-dd'))

function Invoke-ReviewCase([string]$Id, [int]$Applied, [decimal]$CostOfEquity, [switch]$CalendarFix, [switch]$NoBorrowing, [switch]$HoldRatios) {
    if ($Id -eq 'E') {
        $gross = [decimal]$recovery.Cash + $recovery.Assets + $recovery.WC
        $claims = $openingLoans[0] + $openingLoans[1] + $recovery.Claims + $recovery.Litigation
        $raw = ($gross - $claims) * (Discount-Review $CostOfEquity $recovery.Period) / $filedShareCount
        return @{ Raw = $raw; Value = [math]::Max(0d,$raw) }
    }
    $driver = $inputs[$Id]
    $termBalance = $openingLoans[0]
    $noteBalance = $openingLoans[1]
    $leaseBalance = $openingLoans[2] - $octNov.Lease
    $wc = $initialWC
    $netFixed = $initialFixed
    if ($Applied -ge 6) {
        $wc += $capitalPayablesFiled
        $netFixed -= $capitalPayablesFiled
    }
    $loss = $openingNol
    $taxCredit = $openingCredits
    $carry = $openingInterestCarry
    $cumulativeDraws = 0d
    $annual = [System.Collections.Generic.List[object]]::new()
    $operatingPV = 0d
    $lastFunding = $lastDraw.AddDays(-1)
    if ($CalendarFix) { $lastFunding = $permittedDrawDate }
    $secondFeeBand = $contractChange.AddYears(1).AddDays(1)
    $thirdFeeBand = $contractChange.AddYears(2).AddDays(1)
    $feeBands = @(
        @{ Begin = $contractChange; End = $secondFeeBand; Rate = .005d },
        @{ Begin = $secondFeeBand; End = $thirdFeeBand; Rate = .010d },
        @{ Begin = $thirdFeeBand; End = $lastDraw; Rate = .015d }
    )
    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        $begin = $valuationDate.AddYears($i)
        $ending = $valuationDate.AddYears($period)
        $actualDays = ($ending - $begin).Days
        $respRev = [decimal]$driver.Resp.Doses[$i] * [decimal]$driver.Resp.Price[$i] + [decimal]$driver.Resp.Other[$i]
        $respGross = $respRev * [decimal]$driver.Resp.GM[$i]
        $oncoRev = ([decimal]$driver.Mel[$i] + [decimal]$driver.Lung[$i]) * $newPrice * $split / 1000
        $oncoGross = $oncoRev + $originalPrice * $split / 1000 * (
            [decimal]$driver.Mel[$i] * ([decimal]$melMargin[$i] - 1) + [decimal]$driver.Lung[$i] * ([decimal]$lungMargin[$i] - 1))
        $fixedOperatingCosts = [decimal]$driver.RD[$i] + [decimal]$driver.SGA[$i]
        $da = [decimal]$driver.DA[$i]
        $capex = [decimal]$driver.Capex[$i]
        $otherCapex = [decimal]$driver.Other[$i]
        if ($period -eq 1) {
            $respRev = $decemberRevenue + [decimal]$janNov.Doses * $janNov.Price + $janNov.Other
            $respGross = $respRev - $december.Costs - $janNov.Costs
            $fixedOperatingCosts = $q4RD / 3 + $q4SGA / 3 + $janNov.RD + $janNov.SGA
            $da = [decimal]$december.DA + $janNov.DA
            $capex = $q4Investment / 3 + $janNov.Capex
            if ($oncoRev -gt 0) { $capex += $earlyLaunchCapex }
        }
        $revenue = $respRev + $oncoRev
        $opProfit = $respGross + $oncoGross - $fixedOperatingCosts
        $newWC = $respRev * [decimal]$driver.Resp.WC[$i] + $oncoRev * $oncWc
        if ($HoldRatios -and $period -gt 8) {
            $ratio = $revenue / $annual[7].Revenue
            $opProfit = $annual[7].EBIT * $ratio
            $da = $annual[7].DA * $ratio
            $capex = $annual[7].Capex * $ratio
            $newWC = $annual[7].WC * $ratio
        }
        $investment = $capex + $otherCapex - $da + $newWC - $wc
        $draw = 0d
        if ($driver.Draw -and !$NoBorrowing -and $period -le 3) {
            $limit = $firstDrawCommitment
            if ($Applied -ge 5) { $limit = $undrawnAll }
            $draw = [math]::Max(0d,[math]::Min($limit - $cumulativeDraws, $investment * $loanRatio))
            if ($Applied -ge 1) {
                $step = 1d
                $minimum = 10d
                if ($cumulativeDraws -gt 0) { $step = .5d; $minimum = 5d }
                $draw = [math]::Floor($draw / $step) * $step
                if ($draw -lt $minimum) { $draw = 0d }
            }
        }
        $commitmentCash = 0d
        $newDrawInterest = 0d
        if ($period -le 3) {
            $undrawnOpening = $undrawnAll - $cumulativeDraws
            if ($Applied -eq 0) {
                $commitmentCash = $undrawnOpening * $period * .005d
            } else {
                foreach ($band in $feeBands) {
                    $commitmentCash += $undrawnOpening * $band.Rate * (Interval-Days $begin $ending $band.Begin $band.End) / 360
                    if ($period -eq 3 -and $draw -gt 0) {
                        $commitmentCash -= $draw * $band.Rate * (Interval-Days $lastFunding $ending $band.Begin $band.End) / 360
                    }
                }
                if ($period -eq 3) { $newDrawInterest = $draw * $baseTermRate * ($ending - $lastFunding).Days / 360 }
            }
        }
        $cumulativeDraws += $draw
        $prePayment = 0d
        if ($Applied -ge 2 -and $Id -eq 'D' -and $period -le 5 -and $otherCapex -lt 0) {
            $prePayment = [math]::Max(0d, -$otherCapex - [math]::Max(5d, $revenue * .0025d))
        }
        $termRefiRate = [decimal]$driver.RefiTerm
        $noteRefiRate = [decimal]$driver.RefiNote
        $termReduction = 0d
        $noteReduction = 0d
        $refiFee = 0d
        $interest = $termBalance * $baseTermRate + $newDrawInterest
        if ($Applied -ge 1 -and $period -lt 5) {
            $interest = $termBalance * $baseTermRate * $actualDays / 360 + $newDrawInterest
        }
        if ($period -eq 5) {
            $targetTerm = $openingLoans[0] - [decimal]$driver.TermPay + $cumulativeDraws
            $termReduction = [math]::Max(0d,$termBalance - $prePayment - $targetTerm)
            $newTerm = $termBalance - $prePayment - $termReduction
            $refiFee = $newTerm * $newFinancingFee
            if ($Applied -ge 1) {
                $replacementDays = ($ending - $termMaturity).Days
                $interest = $termBalance * $baseTermRate * ($actualDays - $replacementDays) / 360 +
                    $newTerm * $termRefiRate * $replacementDays / $actualDays
            }
        }
        if ($period -gt 5) { $interest = $termBalance * $termRefiRate }
        if ($period -eq 6) {
            $noteReduction = [decimal]$driver.NotePay
            $refiFraction = .75d
            if ($Applied -ge 1) { $refiFraction = [decimal]($ending - $noteMaturity).Days / $actualDays }
            $interest += ($noteBalance - $noteReduction) * $noteRefiRate * $refiFraction
            $refiFee = ($noteBalance - $noteReduction) * $newFinancingFee
        }
        if ($period -gt 6) { $interest += $noteBalance * $noteRefiRate }
        if ($period -eq 1) { $interest += 1 }
        $pretax = $opProfit - $interest - $commitmentCash - $refiFee
        $federalBase = $pretax
        if ($Applied -ge 3) {
            $interestLimit = $atiShare * [math]::Max(0d,$opProfit + $da)
            $deduction = [math]::Min($interest + $carry,$interestLimit)
            $carry += $interest - $deduction
            $federalBase += $interest - $deduction
        }
        if ($period -gt 7) { $taxCredit = 0d }
        $currentTax = Review-FederalTax $federalBase $loss $taxCredit
        $loss = $currentTax.RemainingLoss
        $taxCredit = $currentTax.RemainingCredit
        $otherLevy = [math]::Max([decimal]$driver.TaxFloor[$i], $otherTaxRate * $pretax)
        if ($period -eq 1) { $otherLevy = [decimal]$december.Tax + $janNov.Tax }
        $ni = $pretax - $currentTax.Tax - $otherLevy
        $claim = 0d
        if ($period -eq 1 -and $Applied -lt 4) { $claim = [decimal]$driver.Claim }
        $netCredit = $draw - $prePayment - $termReduction - $noteReduction - $leaseBalance
        $fcfe = $ni - $investment + $netCredit - $claim
        $openingEquity = $reserve + $wc + $netFixed - $termBalance - $noteBalance - $leaseBalance
        $termBalance += $draw - $prePayment - $termReduction
        $noteBalance -= $noteReduction
        $leaseBalance = 0d
        $netFixed += $capex + $otherCapex - $da
        $wc = $newWC
        $endingEquity = $reserve + $wc + $netFixed - $termBalance - $noteBalance
        Assert-Near $fcfe ($ni - $claim + $openingEquity - $endingEquity) .000000001d "$Id P$period owner cash"
        $operatingPV += $fcfe * (Discount-Review $CostOfEquity $period)
        $annual.Add(@{
            P = $period; Revenue = $revenue; EBIT = $opProfit; Income = $ni; WC = $wc; Fixed = $netFixed
            DA = $da; Capex = $capex; Cash = $fcfe; Interest = $interest; Fee = $commitmentCash; RefiFee = $refiFee
            Draw = $draw; NOL = $loss; Carry = $carry; Sweep = $prePayment; Debt = $termBalance + $noteBalance
        })
    }
    $terminalEbit = $annual[9].EBIT * (1 + $growth)
    $terminalDA = $annual[9].DA * (1 + $growth)
    $terminalInterest = $termBalance * [decimal]$driver.RefiTerm + $noteBalance * [decimal]$driver.RefiNote
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalFederalBase = $terminalPretax
    if ($Applied -ge 3) { $terminalFederalBase = $terminalEbit - [math]::Min($terminalInterest, $atiShare * [math]::Max(0d,$terminalEbit + $terminalDA)) }
    $terminalCash = $terminalPretax - [math]::Max(0d,$terminalFederalBase) * $federalRate -
        [math]::Max([decimal]$driver.TaxFloor[9] * (1 + $growth), $terminalPretax * $otherTaxRate)
    $terminalInvestment = $growth * ($terminalEbit * (1 - $federalRate - $otherTaxRate)) / $CostOfEquity
    $terminalCash -= $terminalInvestment
    $terminalValue = $terminalCash / ($CostOfEquity - $growth)
    $terminalPV = $terminalValue * (Discount-Review $CostOfEquity 10)
    $shieldPV = 0d
    $scale = 1d
    for ($tail = 11; $tail -le 210 -and ($loss -gt 0 -or $carry -gt 0) -and $terminalFederalBase -gt 0; $tail++) {
        $taxBase = $terminalPretax * $scale
        if ($Applied -ge 3) {
            $businessInterest = $terminalInterest * $scale
            $limit = $atiShare * [math]::Max(0d,($terminalEbit + $terminalDA) * $scale)
            $deduction = [math]::Min($businessInterest + $carry,$limit)
            $carry += $businessInterest - $deduction
            $taxBase += $businessInterest - $deduction
        }
        $taxWithShields = Review-FederalTax $taxBase $loss 0d
        $loss = $taxWithShields.RemainingLoss
        $saving = $terminalFederalBase * $scale * $federalRate - $taxWithShields.Tax
        $shieldPV += $saving * (Discount-Review $CostOfEquity $tail)
        if ($loss -le 0 -and $saving -eq 0 -and $Applied -ge 3 -and $businessInterest -gt $deduction) { break }
        $scale *= 1 + $growth
    }
    $raw = ($operatingPV + $terminalPV + $shieldPV + $assetCredit) / $filedShareCount
    @{
        Raw = $raw; Value = [math]::Max(0d,$raw); Rows = $annual; ForecastPV = $operatingPV
        Terminal = $terminalValue; TerminalPV = $terminalPV; TerminalInvestment = $terminalInvestment; ShieldPV = $shieldPV
    }
}

function Invoke-ReviewAll([int]$Applied, [switch]$CalendarFix) {
    $result = [ordered]@{}
    $value = 0d
    foreach ($id in $printedWeights.Keys) {
        $result[$id] = Invoke-ReviewCase $id $Applied $rate -CalendarFix:$CalendarFix
        $value += $printedWeights[$id] * $result[$id].Value
    }
    @{ ById = $result; Weighted = $value }
}

function Read-RecordedChanges([string]$FileName) {
    $document = Get-Content -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) $FileName) -Raw -Encoding UTF8
    $arrow = [char]0x2192
    $pattern = '(?m)^\|\s*(?<finding>[RC]\d+)[^|]*\|\s*(?<id>[A-E])\s*\|\s*' +
        "(?<beforeWeight>\d+\.\d+)\s*$arrow\s*(?<afterWeight>\d+\.\d+)\s*\|\s*" +
        ('\$(?<beforeValue>\d+\.\d+)\s*{0}\s*\$(?<afterValue>\d+\.\d+)' -f $arrow)
    $result = @{}
    foreach ($match in [regex]::Matches($document,$pattern)) {
        $fields = $match.Groups
        $key = $fields['finding'].Value + $fields['id'].Value
        if ($result.ContainsKey($key)) { throw "Repeated change log entry $key in $FileName" }
        $result[$key] = @{
            BeforeWeight = [decimal]$fields['beforeWeight'].Value; AfterWeight = [decimal]$fields['afterWeight'].Value
            BeforeValue = [decimal]$fields['beforeValue'].Value; AfterValue = [decimal]$fields['afterValue'].Value
        }
    }
    $result
}

'Recorded findings replayed from drivers'
$refuteChanges = Read-RecordedChanges '05-refute.md'
$compareChanges = Read-RecordedChanges '06-compare.md'
$previous = Invoke-ReviewAll 0
Row @('Reinforce',(P $previous.Weighted 8))
$refuteFlags = @{ Contract = $false; AssetSweep = $false; InterestTax = $false; SharedClaim = $false; LoanEligibility = $false; CapitalPayables = $false }
$sequence = @('Contract','AssetSweep','InterestTax','SharedClaim','LoanEligibility','CapitalPayables')
for ($n = 1; $n -le $sequence.Count; $n++) {
    $current = Invoke-ReviewAll $n
    $refuteFlags[$sequence[$n - 1]] = $true
    $reference = AuditAll $refuteFlags
    $delta = $current.Weighted - $previous.Weighted
    Assert-Near ([math]::Round($delta,5)) $previousEffects[$n - 1] 0 "R$n reported weighted effect"
    Row @("R$n",(P $delta 8))
    foreach ($id in $printedWeights.Keys) {
        Assert-Near $current.ById[$id].Value $reference.Cases[$id].Value .000000001d "R$n $id"
        if ([math]::Abs($current.ById[$id].Value - $previous.ById[$id].Value) -gt .000000001d) {
            $key = "R$n$id"
            if (!$refuteChanges.ContainsKey($key)) { throw "Missing Refute change log row $key" }
            $record = $refuteChanges[$key]
            Assert-Near $record.BeforeWeight $printedWeights[$id] 0 "$key before probability"
            Assert-Near $record.AfterWeight $printedWeights[$id] 0 "$key after probability"
            Assert-Near $record.BeforeValue ([math]::Round($previous.ById[$id].Value,2)) 0 "$key before value"
            Assert-Near $record.AfterValue ([math]::Round($current.ById[$id].Value,2)) 0 "$key after value"
            $refuteChanges.Remove($key)
            Row @("R$n", $id, (P $previous.ById[$id].Value 6), (P $current.ById[$id].Value 6))
        }
    }
    $previous = $current
}
Assert-Near ([math]::Round($previous.Weighted,8)) $publishedRefute 0 'Refute weighted value'
if ($refuteChanges.Count -ne 0 -or $compareChanges.Count -ne 2) { throw 'Unexpected earlier change log rows' }
foreach ($id in @('A','B')) {
    $key = "C5$id"
    if (!$compareChanges.ContainsKey($key)) { throw "Missing Compare change log row $key" }
    $record = $compareChanges[$key]
    Assert-Near $record.BeforeWeight $printedWeights[$id] 0 "$key before probability"
    Assert-Near $record.AfterWeight $printedWeights[$id] 0 "$key after probability"
    Assert-Near $record.BeforeValue ([math]::Round($previous.ById[$id].Value,2)) 0 "$key before value"
    Assert-Near $record.AfterValue ([math]::Round($previous.ById[$id].Value,2)) 0 "$key after value"
}
Row @('C5', 'A and B descriptions only', (P $previous.Weighted 8), 'Earlier change logs checked')

$revised = Invoke-ReviewAll 6 -CalendarFix
$recalculatedProb = 0d
$printedWeighted = 0d
$probabilityUnit = .05d
$jsonEntries = [System.Collections.Generic.List[string]]::new()
'Case valuations before and after V1, with terminal checks'
foreach ($id in $printedWeights.Keys) {
    $case = $revised.ById[$id]
    $old = $previous.ById[$id]
    $weight = $printedWeights[$id]
    $driverWeight = [decimal]$recovery.Weight
    if ($id -ne 'E') { $driverWeight = [decimal]$inputs[$id].Weight }
    Assert-Near $weight $driverWeight 0 "$id probability"
    if ($weight -le 0 -or ($weight -ge .10d -and $weight % $probabilityUnit -ne 0) -or
        ($weight -lt .10d -and $weight % .01d -ne 0)) { throw "Invalid probability for $id" }
    Assert-Near ([math]::Round($old.Value,2)) $previousValues[$id] 0 "Prior $id value"
    $shownValue = [math]::Round($case.Value,2)
    $recalculatedProb += $weight
    $printedWeighted += $weight * $shownValue
    $encodedName = ConvertTo-Json -InputObject $publishedNames[$id] -Compress
    $jsonEntries.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $encodedName, (P $weight 2), (P $shownValue 2)))
    Row @($id,(P $old.Value 8),(P $case.Value 8),(P $case.Raw 8),(P $weight 2),(P $shownValue 2))
    if ($id -eq 'E') { continue }
    Row @($id, 'Terminal check', (P $case.ForecastPV 6), (P $case.TerminalInvestment 6), (P $case.Terminal 6), (P $case.TerminalPV 6), (P $case.ShieldPV 6))
    if ([math]::Abs($case.Value - $old.Value) -le .000000001d) { continue }
    Row @($id, 'Old and new forecast PV, old and new finite shield PV', (P $old.ForecastPV 6), (P $case.ForecastPV 6), (P $old.ShieldPV 6), (P $case.ShieldPV 6))
    foreach ($i in 2..9) {
        $before = $old.Rows[$i]
        $after = $case.Rows[$i]
        if ([math]::Abs($after.Income - $before.Income) -le .000000001d -and [math]::Abs($after.Carry - $before.Carry) -le .000000001d) { continue }
        Row @($id, $after.P, (P $before.Interest 6), (P $after.Interest 6), (P $before.Fee 6), (P $after.Fee 6),
            (P $after.Income 6), (P $after.Cash 6), (P $after.Carry 6), (P $after.NOL 6))
    }
    $lower = Invoke-ReviewCase $id 6 ($rate - .01d) -CalendarFix
    $higher = Invoke-ReviewCase $id 6 ($rate + .01d) -CalendarFix
    $noDebt = Invoke-ReviewCase $id 6 $rate -CalendarFix -NoBorrowing
    $held = Invoke-ReviewCase $id 6 $rate -CalendarFix -HoldRatios
    Row @('Sensitivity',$id,(P $lower.Value 2),(P $higher.Value 2),(P $noDebt.Value 2),(P $held.Value 2))
}
Assert-Near $recalculatedProb 1d .000000001d 'Probability sum'
Assert-Near ([math]::Round($printedWeighted,2)) ([math]::Round($revised.Weighted,2)) 0 'Printed and full-precision weighted cents'
Row @('V1 effect, revised weighted, weighted from printed cells', (P ($revised.Weighted - $previous.Weighted) 8), (P $revised.Weighted 8), (P $printedWeighted 5))

$json = "[`n" + ($jsonEntries -join ",`n") + "`n]"
$roundTrip = @(ConvertFrom-Json -InputObject $json | ForEach-Object { $_ })
if ($roundTrip.Count -ne $printedWeights.Count) { throw 'Incorrect JSON count' }
$j = 0
foreach ($id in $printedWeights.Keys) {
    $entry = $roundTrip[$j]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $entry.name -ne $publishedNames[$id]) {
        throw "Incorrect JSON shape or name for $id"
    }
    Assert-Near ([decimal]$entry.probability) $printedWeights[$id] 0 "JSON $id probability"
    Assert-Near ([decimal]$entry.fair_value) ([math]::Round($revised.ById[$id].Value,2)) 0 "JSON $id value"
    $j++
}
$json
