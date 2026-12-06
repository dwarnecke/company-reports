param(
    [switch]$ApplySbc,
    [switch]$ApplyExercise,
    [decimal]$TreasuryRate = 0.0508,
    [ValidateSet('None','NoBorrow','Freeze')] [string]$Mode = 'None',
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
# Read forecast driver assumptions only. No forecast results or valuation routines are imported.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$partnerFee = [decimal]0.30
$asOf = [datetime]'2026-12-04'
$erp = [decimal]0.0462
$rate = $TreasuryRate + $erp
$g = [decimal]0.035
$minCash = [decimal]5
$annualDays = [decimal]365
# Prospectus F-6, F-36, F-39 and capital-stock offering statistics.
$openingAccounts = [ordered]@{ AR = [decimal]7.892; Prepay = [decimal]1.283 - [decimal]0.050
    AP = [decimal]9.426 - [decimal]0.349 - [decimal]1.960 - [decimal]0.552 - [decimal]0.907 - [decimal]0.345
    Deferred = [decimal]1.971; PPE = [decimal]3.061
    Other = [decimal]0.595 + [decimal]0.094 + [decimal]0.684
    Lease = [decimal]2.810; LeaseNet = [decimal]2.839 - [decimal]2.810
    Debt = [decimal]1.674
}
$shares = ([decimal]7730103996 + [decimal]5636538278 + [decimal]1410845 + [decimal]27991850 +
    [decimal]1774342693 + [decimal]1026660010 + [decimal]47041287 +
    [decimal]1547676309 + [decimal]553441297) / [decimal]1000000000
$exercise = [decimal]1774342693 * [decimal]2.91 / [decimal]1000000000
$openingCashSecurities = [decimal]95.562 + [decimal]36.283 + [decimal]117 - [decimal]4.281
$oldCashClaims = [decimal]0.552 + [decimal]0.907 + [decimal]0.345
if (([decimal]20 * [decimal]1.10 * [decimal]1.10) -ne [decimal]24.2) { throw 'Decimal multiplication check failed' }
function Get-OperatingBalance($accounts) {
    $nwc = $accounts.AR + $accounts.Prepay - $accounts.AP - $accounts.Deferred
    $assets = $minCash + $accounts.AR + $accounts.Prepay + $accounts.PPE + $accounts.Other + $accounts.Lease + $accounts.LeaseNet
    $liabilities = $accounts.AP + $accounts.Deferred + $accounts.Lease
    @{
        WC = $nwc
        IC = $assets - $liabilities
        Assets = $assets
        Liabilities = $liabilities
        Debt = $accounts.Debt
        Equity = $assets - $liabilities - $accounts.Debt
    }
}
function Get-MeteredAndSeatSales([decimal]$jobs,[decimal]$yield,[decimal]$mix,[decimal]$seatCount,[decimal]$price) {
    $volumeDirect = $jobs * (1 - $mix)
    $volumePartner = $jobs * $mix
    $direct = $volumeDirect * $yield
    $partner = $volumePartner * $yield * ([decimal]1 - [decimal]0.12)
    $subscriptions = $seatCount * $price
    @{
        Direct = $direct; Partner = $partner; Subscription = $subscriptions
        Revenue = $direct + $partner + $subscriptions
    }
}
function Get-SbcFloor([datetime]$from, [datetime]$through) {
    # 424B4 Risk Factors, equity-award recognition disclosures, allocated straight line.
    # Each pool has its own stated weighted-average recognition period.
    $pools = @(
        @{Amount=[decimal]24.1; From=[datetime]'2026-09-30'; Days=730}
        @{Amount=[decimal]2.1; From=[datetime]'2026-09-30'; Days=511}
        @{Amount=[decimal]3.7; From=[datetime]'2026-11-20'; Days=1387}
    )
    $amount = [decimal]0
    foreach ($pool in $pools) {
        $begin = if ($from -gt $pool.From) { $from } else { $pool.From }
        $poolEnd = $pool.From.AddDays($pool.Days)
        $end = if ($through -lt $poolEnd) { $through } else { $poolEnd }
        if ($end -gt $begin) {
            $amount += $pool.Amount * [decimal]($end - $begin).Days / [decimal]$pool.Days
        }
    }
    $amount
}
$sep = Get-OperatingBalance $openingAccounts
$l = $openingAccounts.Debt / $sep.IC
$q4 = Get-MeteredAndSeatSales $cfg.Q4Jobs $cfg.Q4Rate $cfg.Q4Channel $cfg.Q4Seats $cfg.Q4SeatQuarterYield
$lastReport = [datetime]'2026-09-30'
$fiscalYearEnd = [datetime]'2026-12-31'
$fullQ = [decimal]($fiscalYearEnd - $lastReport).Days
$q4Run = [decimal]($asOf - $lastReport).Days / $fullQ
$q4Left = [decimal]($fiscalYearEnd - $asOf).Days / $fullQ
$fy27Proration = [decimal]($asOf.AddYears(1) - $fiscalYearEnd).Days / $annualDays
$mark = @{}
foreach ($k in $openingAccounts.Keys) { $mark[$k]=$openingAccounts[$k] }
$mark.AR += [decimal]0.70
$mark.Prepay += [decimal]0.30
$mark.AP += [decimal]1.20
$mark.Deferred += [decimal]0.30
$mark.PPE += [decimal]5.05
$mark.Other += [decimal]2.2
$mark.Lease = [decimal]4.2
$predateWC = (Get-OperatingBalance $mark).WC - $sep.WC
$stubNetInvestment = [decimal]5.05 + [decimal]2.2 + $predateWC
$stubDebt = $l * $stubNetInvestment
$stubCash = $q4.Revenue*$q4Run*[decimal]-0.08 - [decimal]0.12 - [decimal]5.5 - $predateWC - [decimal]2.2 + $stubDebt
$mark.Debt += $stubDebt
$baseEquityCash = $openingCashSecurities + $stubCash - $minCash - $oldCashClaims
$settledStrike = [decimal]0
if ($ApplyExercise) {
    # December 1 Form 4, Table I and II: November 27 exercise; gross diluted shares are unchanged.
    $settledStrike = [decimal]830000 * [decimal]1.299 / [decimal]1000000000
}
$extraAssets = $baseEquityCash + $settledStrike + ($exercise-$settledStrike) / ((1 + $rate)*(1 + $rate))
$annual = [System.Collections.Generic.List[object]]::new()
$term = [System.Collections.Generic.List[object]]::new()
$results = foreach ($id in @('A','B','C','D','E')) {
    $case = $raw[$id]
    $a = @{}
    foreach ($k in $mark.Keys) { $a[$k]=$mark[$k] }
    $last = Get-OperatingBalance $a
    $wcdays = $capitalTerms[$id]
    $federalLoss = [decimal]8.2
    $credits = [decimal]0.656
    $explicitPV = [decimal]0
    $discount = [decimal]1
    $lastRevenue = [decimal]0
    $retainedEquity = $last.Equity
    $borrowing = if ($Mode -eq 'NoBorrow') { [decimal]0 } else { $l }
    $early = $case.FY27
    $fy27 = Get-MeteredAndSeatSales $early[0] $early[1] $early[2] $early[3] $early[4]
    $lowestLiquidity = $baseEquityCash + $minCash
    $nominalOwnerFlow = [decimal]0
    $capacitySpend = [decimal]0
    for ($p=1;$p -le 10;$p++) {
        if ($p -eq 1) {
            $jobs = $q4Left * $cfg.Q4Jobs + $fy27Proration * $early[0]
            $seatCount = $q4Left * $cfg.Q4Seats + $fy27Proration * $early[3]
            $s = @{}
            foreach ($component in @('Direct','Partner','Subscription','Revenue')) {
                $s[$component] = $q4[$component]*$q4Left + $fy27[$component]*$fy27Proration
            }
        } else {
            $k = $p-2
            $quantityFactor = [decimal]1
            if ($p -eq 3) { $k=0; $quantityFactor=[decimal]0.73 }
            $jobs = $case.Jobs[$k]*$quantityFactor
            $seatCount = $case.Seats[$k]*$quantityFactor
            $s = Get-MeteredAndSeatSales $jobs $case.Yield[$k] $case.Partner[$k] $seatCount $case.SeatYield[$k]
        }
        $year = $p-1
        $revenue = $s.Revenue
        $serve = $case.UnitServe[$year]*$jobs + $seatCount*[decimal]0.075
        $train = $revenue*$case.Train[$year]
        $committedCost = $computeFloor[$id][$year]
        $compute = [math]::Max([decimal]($serve + $train), $committedCost)
        $cashPayroll = $revenue*$case.Payroll[$year]
        $baseSbc = $revenue*$case.SBC[$year]
        $sbc = $baseSbc
        $awardFloor = Get-SbcFloor ($asOf.AddYears($p-1)) ($asOf.AddYears($p))
        if ($ApplySbc) { $sbc = [math]::Max($sbc, $awardFloor) }
        $fee = $partnerFee*$s.Partner
        $otherCost = $case.OtherCost[$year]*$revenue
        $capex = $case.Capex[$year]
        $da = $a.PPE*[decimal]0.20 + $capex*[decimal]0.10
        $otherReinvestment = $case.OtherInvestment[$year]
        $ebit = $revenue-$compute-$cashPayroll-$sbc-$fee-$otherCost-$da
        $arDays = ($wcdays[0]*(9-$year)+$wcdays[4]*$year)/[decimal]9
        $prepayDays = ($wcdays[1]*(9-$year)+$wcdays[5]*$year)/[decimal]9
        $apDays = ($wcdays[2]*(9-$year)+$wcdays[6]*$year)/[decimal]9
        $defDays = ($wcdays[3]*(9-$year)+$wcdays[7]*$year)/[decimal]9
        if ($p -eq 7) {
            $freeze = @(($ebit/$revenue),($capex/$revenue),($da/$revenue),$arDays,$prepayDays,$apDays,$defDays)
        }
        if ($p -gt 7 -and $Mode -eq 'Freeze') {
            $ebit = $revenue*$freeze[0]
            $capex = $revenue*$freeze[1]
            $da = [math]::Min([decimal]($a.PPE+$capex), [decimal]($revenue*$freeze[2]))
            $arDays=$freeze[3]; $prepayDays=$freeze[4]; $apDays=$freeze[5]; $defDays=$freeze[6]
        }
        $legacyLoan = if ($p -le 5) { [math]::Min($a.Debt, $openingAccounts.Debt) } else { [decimal]0 }
        $interest = $a.Debt*$case.CostOfDebt - $legacyLoan*($case.CostOfDebt-[decimal]0.066)
        $preTax = $ebit - $interest
        $positive = [math]::Max([decimal]0,$preTax)
        $deduction = [math]::Min($federalLoss, $positive*[decimal]0.80)
        $preCredit = ($positive - $deduction)*[decimal]0.21
        $usedCredit = [math]::Min($credits,$preCredit)
        $tax = $preCredit - $usedCredit + [math]::Max($positive*[decimal]0.025,$revenue*[decimal]0.002)
        $federalLoss += -$deduction + [math]::Max([decimal]0,-$preTax)
        $credits -= $usedCredit
        $netIncome = $preTax-$tax
        $a.AR=$revenue*$arDays/$annualDays
        $a.Prepay=$revenue*$prepayDays/$annualDays
        $a.AP=$revenue*$apDays/$annualDays
        $a.Deferred=$revenue*$defDays/$annualDays
        $a.PPE += $capex-$da
        $a.Other += $otherReinvestment
        $a.Lease = $committedCost*[decimal]0.30
        $book = Get-OperatingBalance $a
        $netInvestment = $capex-$da+$book.WC-$last.WC+$otherReinvestment
        $newLoan = [math]::Max(-$a.Debt,$netInvestment*$borrowing)
        $a.Debt += $newLoan
        $ownerFlow = $netIncome + $da - $capex - ($book.WC-$last.WC) - $otherReinvestment + $newLoan
        $discount *= 1+$rate
        $pv = $ownerFlow/$discount
        $explicitPV += $pv
        $nominalOwnerFlow += $ownerFlow
        $lowestLiquidity = [math]::Min($lowestLiquidity, $baseEquityCash+$minCash+$nominalOwnerFlow)
        $capacitySpend += $compute + $capex + $otherReinvestment
        $retainedEquity += $netIncome-$ownerFlow
        if ([math]::Abs($book.Assets-$book.Liabilities-$a.Debt-$retainedEquity) -gt [decimal]0.00000001 -or
            [math]::Abs($book.IC-$last.IC-$netInvestment) -gt [decimal]0.00000001) {
            throw "Unbalanced forecast $id P$p"
        }
        $growth = if ($p -gt 1) { $revenue/$lastRevenue-1 } else { [decimal]0 }
        $annual.Add([pscustomobject]@{
            ID=$id; P=$p; Revenue=$revenue; Direct=$s.Direct; Channel=$s.Partner; Subscription=$s.Subscription
            Growth=$growth; Serving=$serve; Training=$train; CashCompute=$compute; Payroll=$cashPayroll
            SBC=$sbc; SBCFloor=$awardFloor; PartnerFee=$fee; OtherCost=$otherCost; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; DWC=$book.WC-$last.WC
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; Borrow=$newLoan; Debt=$a.Debt; OwnerCF=$ownerFlow
            PV=$pv; Assets=$book.Assets; Liabilities=$book.Liabilities; Equity=$retainedEquity
            NOL=$federalLoss; GrossCapacityCashToDate=$capacitySpend; CashAtLowest=$lowestLiquidity
        })
        $last = $book
        $lastRevenue = $revenue
    }
    $tEBIT = $ebit*(1+$g)
    $tInterest = $a.Debt*$case.CostOfDebt
    $preTaxTerminal = $tEBIT-$tInterest
    $tNI = $preTaxTerminal*[decimal]0.765
    $nopat = $tEBIT*[decimal]0.765
    $investment = $nopat * ($g/$rate)
    $terminalFlow = $tNI - $investment + $investment * $borrowing
    $termPV = ($terminalFlow/($rate-$g))/$discount
    $lossPV = [decimal]0
    $discount2 = $discount
    $income = [math]::Max([decimal]0,$preTaxTerminal)
    $years=0
    while ($years -lt 50 -and $income -gt 0 -and $federalLoss + $credits -gt 0) {
        $years++
        $discount2 *= 1+$rate
        $used = [math]::Min($federalLoss,$income*[decimal]0.80)
        $c = [math]::Min($credits,($income-$used)*[decimal]0.21)
        $lossPV += ($used*[decimal]0.21+$c)/$discount2
        $federalLoss -= $used
        $credits -= $c
        $income *= 1+$g
    }
    $eq = $explicitPV + $termPV + $lossPV + $extraAssets
    $term.Add([pscustomobject]@{ID=$id; Period11Sales=$lastRevenue*(1+$g); NOPAT=$nopat; R=$rate; Reinvestment=$investment
        NetIncome=$tNI; TerminalOwnerCF=$terminalFlow; TermPV=$termPV; FiniteTaxShieldPV=$lossPV; Excess=$extraAssets; ExplicitPV=$explicitPV})
    [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.Probability
        Unfloored=$eq/$shares; Value=[math]::Max([decimal]0,$eq/$shares) }
}
$recovery = [decimal]30 - [decimal]16 - [decimal]5.5903 - [decimal]38 - [decimal]4
$fourthPeriod = [decimal]1
for ($p=0;$p -lt 4;$p++) { $fourthPeriod *= 1+$rate }
$unfloored = $recovery/$fourthPeriod/$shares
$results += [pscustomobject]@{ID='F'; Name='Financial Restructuring'; Probability=[decimal]0.05; Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)}
$sum = [decimal]0
$weighted = [decimal]0
$wide = [decimal]0
foreach ($r in $results) {
    $sum += $r.Probability
    $weighted += $r.Probability * [math]::Round($r.Value,2,[MidpointRounding]::AwayFromZero)
    $wide += $r.Probability * $r.Value
}
if ([math]::Abs($sum-1) -gt [decimal]0.000000001) { throw 'Probability sum not 1' }
$label = if ($ApplyExercise) { 'corrected' } elseif ($ApplySbc) { 'sbc-only' } else { 'original' }
[pscustomobject]@{Basis=$label; Mode=$Mode; R=$rate; Shares=$shares; L=$l; Excess=$extraAssets; WeightedFromPrinted=[math]::Round($weighted,2); Weighted=$wide} | Format-List
$results | Format-Table ID,Probability,Value,Unfloored -AutoSize
if ($Export) {
    if ($TreasuryRate -ne [decimal]0.0508) { $label = "$label-$TreasuryRate" }
    $annual | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$label-$Mode-annual.csv")
    $term | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$label-$Mode-terminal.csv")
    $results | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$label-$Mode-values.csv")
}





