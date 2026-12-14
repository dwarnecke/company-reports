param([switch]$Export)
$ErrorActionPreference = 'Stop'
# This reads the record of operating drivers, without executing the earlier model.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$modelRate = $treasury + $erp
$shareUnits = $basicShares + $employeeAndOtherShares
$sepRevenue = 756.762d
$sepSpinSales = 1236.5d # Biogen nine-month global sales, rounded in the filing's MD&A
$year2026Mortgage = 8.561d - .128d # Reported carrying value less reported 2026 principal
$voucherGross = (203d + 205d) / 2d # November transaction comparables
$voucherCosts = 4d
$voucherCash = ($voucherGross - $voucherCosts) * (1d - .035d)
$restrictedEquityCash = 55.4d * (1d - .035d) # September marked value, January release, zero tax basis proxy
$chinaApprovalCash = 35d * (1d - .035d) # GSK approval trigger; amount and collection not yet reported
$postOptOutWainRoyalty = .10d # Q3 Ionis royalty of 6.847 on AstraZeneca sales of 68
$smaShareOfBasket = @(0d,0d,0d,.10d,.20d,.25d,.25d,.25d,.25d,.25d)
$interestLimit = .30d

function Low([decimal]$a,[decimal]$b) { if ($a -le $b) { return $a }; $b }
function Pos([decimal]$a) { if ($a -gt 0d) { return $a }; 0d }
function Get-NumericGap([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $b - $a }; $a - $b }
if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Decimal arithmetic check failed.' }
$quarterDaysAudit = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$stubDaysAudit = ([datetime]'2026-12-31' - $valuationDate).Days
$stubAudit = [decimal]$stubDaysAudit / $quarterDaysAudit
$cutoffCash = $cashDec + ($cashSep + 30d - $cashDec) * $stubAudit
$baseExcess = $cutoffCash - $cashMinimum + $freelyTradableSharesHeld
$q4AuditRevenue = 0d
foreach ($key in $q4.Keys) { if ($key -notin @('CostOfGoods','Rd','Sga','Sbc')) { $q4AuditRevenue += $q4[$key] } }

function Fiscal-Inputs([string]$id,[int]$j,[int]$stage) {
    $path = $cases[$id]
    $f = $assumptions
    $price = $lipidUSPrice[$j]
    if ($id -eq 'C') { $price = @(27,25,23,22,21,21,20.5,20,20,20)[$j] }
    $usa = [decimal]$path.Lipid[$j] * $f.LipidVolume
    $foreign = [decimal]$path.Ex[$j] * $f.LipidVolume
    $lipid = $f.LipidNet * ($usa * [decimal]$price + $foreign * [decimal]$lipidExPrice[$j])
    $haeTreated = [decimal]$dawnPatients[$j] * $f.HaeVolume * $path.Dawn
    $haePrice = 1d + (Low (0.2d * $j) 1d) * ($f.HaeNet - 1d)
    $dawn = $haeTreated * [decimal]$dawnPrice[$j] * $haePrice
    $zan = [decimal]$zanPatients[$j] * [decimal]$zanPrice[$j]
    $angelTreated = 0d
    $angelForeign = 0d
    $tau = 0d
    $milestones = $path.Other * ([decimal]$services[$j] + $f.MilestoneFlow * [decimal]$licenses[$j])
    if ($id -eq 'D') {
        $angelTreated = [decimal]$angelPatients[$j] * $f.AngelmanVolume
        $angelForeign = [decimal]$angelExPatients[$j] * 120d * $f.AngelmanVolume
    }
    if ($id -eq 'G') {
        $tau = [decimal]$alzPatients[$j] * 20d * $f.AlzheimerRate
        if ($j -eq 0) { $milestones += 25d }
    }
    $spinSales = [decimal]$spinPartner[$j] * $f.SpanSpinraza
    if ($id -eq 'E') { $spinSales = [decimal]$spinEarly[$j] * $f.SpanSpinraza }
    $spinRoyalty = .13d * $spinSales
    $wainRate = .17d
    if ($stage -ge 8) { $wainRate = $postOptOutWainRoyalty }
    $wain = $wainRate * [decimal]$wainPartner[$j]
    $hib = 2.75d * [decimal]$hibCourses[$j]
    $basketSales = [decimal]$otherPartner[$j] * $path.Other * $f.ReplacementRoyalties
    $salanSales = $basketSales * $smaShareOfBasket[$j]
    $otherRoy = .10d * $basketSales + 36d * [decimal]$dawnExPatients[$j] * $haePrice * $f.HaeVolume + 35.2d * [decimal]$zanExPatients[$j]
    $direct = $lipid + $dawn + $zan + 250d * $angelTreated
    $supplyAndReimbursement = [decimal]$supply[$j] + [decimal]$publicPassThrough[$j]
    $royalty = $spinRoyalty + $wain + $hib + $tau + $otherRoy
    $cogs = $f.Manufacturing * (2.65d * ($usa + $foreign) + 24d * $haeTreated + 35d * [decimal]$zanPatients[$j] + 30d * $angelTreated + .15d * $angelForeign) + .40d * [decimal]$supply[$j] + .0175d * $spinSales + .025d * ($royalty - $spinRoyalty)
    $fadeWeight = Low (Pos (([decimal]$j - 3d) / 5d)) 1d
    $rdSpend = [decimal]$path.Rd[$j] * (1d + $fadeWeight * ($f.RAndD - 1d)) + .039d * $direct + [decimal]$publicPassThrough[$j]
    $sgSpend = [decimal]$path.Sga[$j] * (1d + $fadeWeight * ($f.CommercialFloor - 1d)) + .095d * $direct
    $sharePay = [decimal]$sbc[$j]
    if ($id -in @('C','E')) { $sharePay -= 24d * $fadeWeight }
    $initialSaleRate = .45d
    if ($j -eq 0) { $initialSaleRate = .25d }
    @{
        Revenue = $direct + $angelForeign + $royalty + $supplyAndReimbursement + $milestones
        Owned = $direct + $angelForeign; Spin = $spinRoyalty; Cogs = $cogs; RD = $rdSpend; SGA = $sgSpend; SBC = $sharePay
        Sale = $initialSaleRate * (Low $spinRoyalty 195d); SpinSales = $spinSales; SalanSales = $salanSales
    }
}

function Calendar-Royalty([decimal]$spin,[decimal]$salan,[decimal]$from,[decimal]$to,[decimal]$rate,[decimal]$ceiling) {
    $total = $spin + $salan
    if ($total -eq 0d) { return 0d }
    $eligible = (Low ($to * $total) $ceiling) - (Low ($from * $total) $ceiling)
    $rate * $eligible * ((.13d * $spin + .10d * $salan) / $total)
}

function Price-Case([string]$id,[decimal]$rate,[int]$stage,[bool]$none,[bool]$freeze) {
    $case = $cases[$id]
    $principalMortgage = $openingMortgage
    if ($stage -ge 4) { $principalMortgage = $year2026Mortgage }
    $carryingDebt = 569.974d + 754.289d + $principalMortgage
    $borrowing = $carryingDebt / ($carryingDebt + 393.640d)
    if ($none) { $borrowing = 0d }
    $principal = 575d + 770d + $principalMortgage
    $voucher = 0d
    if ($stage -ge 3) { $voucher = $voucherCash }
    $releasedInvestment = 0d
    if ($stage -ge 6) { $releasedInvestment = $restrictedEquityCash }
    $china = 0d
    if ($stage -ge 7) { $china = $chinaApprovalCash }
    if ($id -eq 'F') {
        $assetsF = 600d + 430d + 65d + $voucher + $releasedInvestment + $china
        $claimsF = $principal + 100d + 100d
        $rawF = ($assetsF - $claimsF) / ((1d + $rate) * (1d + $rate)) / $shareUnits
        return [pscustomobject]@{ ID=$id; Probability=$case.Probability; Value=(Pos $rawF); Raw=$rawF; DistressAssets=$assetsF; DistressClaims=$claimsF; Rows=@() }
    }
    $q4Sales = $q4.Spin / .13d
    $oldQuarterShare = 1d - $stubAudit
    $prev = @{ Revenue=$q4AuditRevenue-$q4HibMilestone; Owned=$q4.Lipid+$q4.Dawn+$q4.Zan+$q4.Angel; Spin=$q4.Spin; Cogs=$q4.CostOfGoods; RD=$q4.Rd; SGA=$q4.Sga; SBC=$q4.Sbc; Sale=.25d*$q4.Spin; SpinSales=$q4Sales; SalanSales=0d }
    $remaining = 550d - 178d - $prev.Sale * $oldQuarterShare
    if ($stage -ge 2) {
        $room = Pos (1500d - $sepSpinSales)
        $remaining = 550d - 178d - (Calendar-Royalty $q4Sales 0d 0d $oldQuarterShare .25d $room)
    }
    $norm = $normalizedRate
    $annuity = 1d + $rate
    $assetsEx = $baseExcess + ($voucher + $releasedInvestment + $china) / $annuity
    $newYield = $case.Refi + $assumptions.RefiSpread
    $refis = @(@{Par=$principalMortgage; Coupon=.042d; Maturity=[datetime]'2027-08-31'},@{Par=575d; Coupon=.0175d; Maturity=[datetime]'2028-06-15'},@{Par=770d; Coupon=0d; Maturity=[datetime]'2030-12-01'})
    $working = (88.340d + 73.366d + (360.676d - 57.279d)) - (238.824d + 70.203d + 48.755d)
    $otherFixed = 160.995d - 44.788d - 19.816d
    $plant = 162.059d
    $ip = 0d
    $debt = $principal
    $book = 150d + $working + $plant + 228.035d + $otherFixed - 262.477d - $debt
    $maxCredit = 285.5d * .55d * $assumptions.NOL
    $lossCarry = 1206.5d * .80d * $assumptions.NOL
    $interestCarry = 0d
    $discountDenom = 1d
    $discountedPeriods = 0d
    $lastRevenue = 0d
    $rows = @(for ($p = 1; $p -le 10; $p++) {
        $j = $p - 1
        $start = $valuationDate.AddYears($j)
        $finish = $valuationDate.AddYears($p)
        $outsideYearEnd = [datetime]::new($start.Year,12,31)
        $days = [decimal]($finish - $start).Days
        $daysFirst = [decimal]($outsideYearEnd - $start).Days
        $newDays = [decimal]($outsideYearEnd.AddYears(1) - $outsideYearEnd).Days
        $oldDays = [decimal]($outsideYearEnd - $outsideYearEnd.AddYears(-1)).Days
        if ($p -eq 1) { $oldDays = $quarterDaysAudit }
        $f1 = $daysFirst / $oldDays
        $f2 = ($days - $daysFirst) / $newDays
        $next = Fiscal-Inputs $id $j $stage
        $period = @{}
        foreach ($field in @('Revenue','Owned','Spin','Cogs','RD','SGA','SBC','Sale')) { $period[$field] = $f1*$prev[$field] + $f2*$next[$field] }
        $saleDue = $period.Sale
        if ($stage -ge 2) {
            $earlyRate = .45d; $lateRate = .45d; $earlyLimit = 1500d
            if ($p -le 2) { $earlyRate = .25d }
            if ($p -eq 1) { $lateRate = .25d; $earlyLimit = Pos (1500d - $sepSpinSales) }
            $saleDue = (Calendar-Royalty $prev.SpinSales $prev.SalanSales (1d-$f1) 1d $earlyRate $earlyLimit) + (Calendar-Royalty $next.SpinSales $next.SalanSales 0d $f2 $lateRate 1500d)
        }
        $prev = $next
        $rev = $period.Revenue
        $grossGrowth = 0d
        if ($p -gt 1) { $grossGrowth = $rev / $lastRevenue - 1d }
        $lastRevenue = $rev
        $op = $rev - $period.Cogs - $period.RD - $period.SGA - $period.SBC
        $cap = (28d + .022d * $rev) * $assumptions.Capex
        if ($p -le 3) { $cap += (31d - 7d * $p) * $assumptions.Capex }
        $depr = 12d + .048d * $plant + .04d * $ip
        $arNew = $rev * .092d
        $invNew = $assumptions.Inventory * (30d + (Pos ($period.Cogs - .1346d * $period.Spin - 41d)))
        if ($id -in @('C','E')) { $invNew *= .91d }
        $prepaidNew = 185d + .13d * $period.RD
        $opPayable = .147d*($period.RD + $period.SGA + $period.Cogs) + .072d*$period.Owned + 14d
        $deferredNew = [decimal]$defContract[$j]
        $wcEnd = $arNew + $invNew + $prepaidNew - $opPayable - $deferredNew
        if ($p -eq 7) { $pre = @{ Margin=($op/$rev); Cap=($cap/$rev); DA=($depr/$rev); WC=($wcEnd/$rev) } }
        if ($freeze -and $p -ge 8) {
            $op = $pre.Margin * $rev
            $period.SGA = $rev - $period.Cogs - $period.RD - $period.SBC - $op
            $cap = $pre.Cap * $rev
            $depr = $pre.DA * $rev
            $newWC = $pre.WC * $rev
            $prepaidNew += $newWC - $wcEnd
            $wcEnd = $newWC
        }
        $dwc = $wcEnd - $working
        $working = $wcEnd
        $buy = [decimal]$otherReinvestment[$j]
        if ($p -ge 8) {
            $required = Pos ($g / $rate * (1d-$norm) * (Pos $op) - ($cap - $depr + $dwc + $buy))
            $buy += $required * $assumptions.TransitionReinvestment * ([decimal]($p-7)/3d)
        }
        $net = $cap + $dwc + $buy - $depr
        $increment = $net * $borrowing
        $interest = $debt * $newYield
        foreach ($loan in $refis) {
            $oldFraction = (Low (Pos ([decimal]($loan.Maturity - $start).Days)) $days) / $days
            $interest += $loan.Par * ($loan.Coupon - $newYield) * $oldFraction
        }
        $debt += $increment
        $sold = Low $saleDue $remaining
        $remaining -= $sold
        $beforeTax = $op - $interest - $sold
        $federalIncome = $beforeTax
        if ($stage -ge 5) {
            $interestAvailable = $interest + $interestCarry
            $deductibleInterest = Low $interestAvailable ($interestLimit * (Pos ($op + $depr - $sold)))
            $interestCarry = $interestAvailable - $deductibleInterest
            $federalIncome = $op - $sold - $deductibleInterest
        }
        $tax = $cashTaxFloor
        if ($federalIncome -le 0d) { $lossCarry -= .65d * $federalIncome * $assumptions.NOL }
        else {
            $lossUsed = Low $lossCarry (.8d*$federalIncome)
            $lossCarry -= $lossUsed
            $fed = ($federalIncome-$lossUsed)*.21d
            $creditUsed = Low $maxCredit (.75d*$fed)
            $maxCredit -= $creditUsed
            $tax += Pos ($fed-$creditUsed+.035d*(Pos $beforeTax)-$tax)
        }
        $income = $beforeTax - $tax
        $owner = $income + $depr - $cap - $dwc - $buy + $increment
        $discountDenom *= $annuity
        $discountedPeriods += $owner / $discountDenom
        $plant += $cap - .87d*$depr
        $ip += $buy - .13d*$depr
        $book += $income - $owner
        $assets = 150d + $arNew + $invNew + $prepaidNew + $plant + $ip + 228.035d + $otherFixed
        $opLiability = $opPayable + $deferredNew + 262.477d
        $check = $assets - ($opLiability + $debt + $book)
        if ((Get-NumericGap $check 0d) -gt .000001d) { throw "Unbalanced $id year $p" }
        [pscustomobject]@{ ID=$id; Period=$p; End=$finish.ToString('yyyy-MM-dd'); Revenue=$rev; Growth=$grossGrowth; Owned=$period.Owned; Spin=$period.Spin; Cogs=$period.Cogs; RD=$period.RD; SGA=$period.SGA; SBC=$period.SBC; EBIT=$op; Margin=($op/$rev); SaleRoyalty=$sold; Interest=$interest; Tax=$tax; NI=$income; DA=$depr; Capex=$cap; WCInvestment=$dwc; OtherInvest=$buy; NewDebt=$increment; OCF=$owner; PV=($owner/$discountDenom); Receivables=$arNew; Inventory=$invNew; Prepaids=$prepaidNew; PPE=$plant; BoughtAssets=$ip; Assets=$assets; OpLiabs=$opLiability; Debt=$debt; CommonBook=$book; Check=$check; NOL=$lossCarry; Credits=$maxCredit; InterestCarry=$interestCarry }
    })
    $last = $rows[-1]
    $termEBIT = $last.EBIT * (1d + $g)
    $nopat = $termEBIT * (1d - $norm)
    $termInvestment = ($g / $rate) * $nopat
    $termBorrow = $borrowing * $termInvestment
    $termPretax = $termEBIT - $debt*$newYield
    $termIncome = $termPretax - $norm * (Pos $termPretax)
    $termOwner = $termIncome - $termInvestment + $termBorrow
    $termPv = $termOwner / ($rate - $g) / $discountDenom
    $steadyDebt = $termBorrow / $g
    $debtBridge = 0d
    if ($stage -ge 1) {
        # The growing perpetuity priced opening debt as if it grew at g from year 11.
        # Actual opening debt is a growing origination-funded amount plus fixed legacy debt.
        $debtBridge = ($debt - $steadyDebt) * $newYield * (1d - $norm) * (1d/($rate-$g) - 1d/$rate) / $discountDenom
    }
    $leftRoyalty = 0d
    $leftTax = 0d
    $interestTaxPV = 0d
    $legacy = $last.Spin
    $tailDenom = $discountDenom
    $carryDebt = $debt
    $carryTermBorrow = $termBorrow
    $carryTermEbit = $termEBIT
    $carryDA = $last.DA * (1d+$g)
    $tailEnd = 21
    if ($stage -ge 5) { $tailEnd = 560 }
    for ($p = 11; $p -le $tailEnd; $p++) {
        $tailDenom *= $annuity
        $royaltyPaid = 0d
        if ($p -le 20) {
            $legacy *= .78d
            $royaltyPaid = Low (.45d*$legacy) $remaining
            $remaining -= $royaltyPaid
            $leftRoyalty += $royaltyPaid*(1d-$norm)/$tailDenom
        }
        $taxable = $termPretax
        if ($stage -ge 1) { $taxable = $carryTermEbit - $carryDebt * $newYield }
        else { for ($yr=11; $yr -lt $p; $yr++) { $taxable *= 1d + $g } }
        if ($stage -ge 5) {
            $interestAvailable = $carryDebt * $newYield + $interestCarry
            $deductibleInterest = Low $interestAvailable ($interestLimit * (Pos ($carryTermEbit + $carryDA - $royaltyPaid)))
            $interestCarry = $interestAvailable - $deductibleInterest
            $permittedTaxable = $carryTermEbit - $royaltyPaid - $deductibleInterest
            $interestTaxPV += .21d * ((Pos $permittedTaxable) - (Pos ($taxable - $royaltyPaid))) / $tailDenom
            $taxable = $permittedTaxable
        }
        $carryDebt += $carryTermBorrow
        $carryTermBorrow *= 1d + $g
        $carryTermEbit *= 1d + $g
        $carryDA *= 1d + $g
        if ($p -le 21 -and $taxable -gt 0d -and ($lossCarry -gt 0d -or $maxCredit -gt 0d)) {
            $maxCredit *= .88d
            $lossUsed = Low $lossCarry (.8d*$taxable)
            $lossCarry -= $lossUsed
            $creditUsed = Low $maxCredit (.75d*($taxable-$lossUsed)*.21d)
            $maxCredit -= $creditUsed
            $leftTax += (.21d*$lossUsed+$creditUsed)/$tailDenom
        }
    }
    $raw = ($discountedPeriods + $termPv + $debtBridge - $leftRoyalty + $leftTax - $interestTaxPV + $assetsEx) / $shareUnits
    [pscustomobject]@{
        ID=$id; Probability=$case.Probability; Value=(Pos $raw); Raw=$raw; Rows=$rows; DistressAssets=$null; DistressClaims=$null
        P5=$rows[4].Revenue; P10=$last.Revenue; Sizing5=($rows[4].Revenue/$case.Target5-1d); Sizing10=($last.Revenue/$case.Target10-1d)
        Margin=$last.Margin; Growth10=$last.Growth; PvPeriods=$discountedPeriods; PvTerm=$termPv; DebtTimingPV=$debtBridge; RoyaltyTailPV=$leftRoyalty; TaxTailPV=$leftTax; InterestTaxPV=$interestTaxPV; Excess=$assetsEx
        TermEBIT=$termEBIT; NOPAT=$nopat; TermInvestment=$termInvestment; TermBorrow=$termBorrow; TermNI=$termIncome; TermOwner=$termOwner; R=$rate; ReinvestmentShare=($g/$rate); DebtP10=$debt; TermSteadyDebt=$steadyDebt
    }
}

function Make-Portfolio([decimal]$rate,[int]$stage,[bool]$noDebt=$false,[bool]$freeze=$false) {
    $result = @(foreach ($id in $cases.Keys) { Price-Case $id $rate $stage $noDebt $freeze })
    $sumP = 0d; $weighted = 0d; $printed = 0d
    foreach ($entry in $result) {
        $sumP += $entry.Probability
        $weighted += $entry.Probability * $entry.Value
        $printed += $entry.Probability * [decimal]::Round($entry.Value,2,[MidpointRounding]::AwayFromZero)
    }
    if ($sumP -ne 1d) { throw 'Probability sum failed.' }
    [pscustomobject]@{ Stage=$stage; Weighted=$weighted; FromPrinted=$printed; Results=$result }
}

$steps = @(for ($stage=0; $stage -le 8; $stage++) { Make-Portfolio $modelRate $stage })
$base = $steps[-1]
$priorFiles = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$priorRows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
foreach ($entry in $steps[0].Results) {
    $prior = $priorFiles | Where-Object Id -eq $entry.ID
    if ((Get-NumericGap $entry.Raw ([decimal]$prior.Unfloored)) -gt .000001d) { throw "Prior value mismatch $($entry.ID) $($entry.Raw) $($prior.Unfloored)" }
    foreach ($r in $entry.Rows) {
        $previous = $priorRows | Where-Object { $_.ID -eq $r.ID -and [int]$_.Period -eq $r.Period }
        foreach ($col in @('Revenue','Cogs','RD','SGA','SBC','EBIT','SaleRoyalty','Interest','Tax','NI','DA','Capex','WCInvestment','OtherInvest','NewDebt','OCF','PV','Assets','Debt','CommonBook')) {
            if ((Get-NumericGap $r.$col ([decimal]$previous.$col)) -gt .000001d) { throw "Prior annual mismatch $($r.ID) P$($r.Period) $col" }
        }
    }
}
$lowRate = Make-Portfolio ($modelRate-.01d) 8
$highRate = Make-Portfolio ($modelRate+.01d) 8
$noNewDebt = Make-Portfolio $modelRate 8 $true
$preFade = Make-Portfolio $modelRate 8 $false $true
$checkSens = @(for ($i=0; $i -lt $base.Results.Count; $i++) {
    [pscustomobject]@{ID=$base.Results[$i].ID; Lower=$lowRate.Results[$i].Value; Higher=$highRate.Results[$i].Value; NoNewBorrowing=$noNewDebt.Results[$i].Value; HoldP7=$preFade.Results[$i].Value}
})
$movements = @(for ($stage=1; $stage -lt $steps.Count; $stage++) {
    for ($i=0; $i -lt $base.Results.Count; $i++) {
        $before=$steps[$stage-1].Results[$i]; $after=$steps[$stage].Results[$i]
        [pscustomobject]@{ Finding="F$stage"; ID=$after.ID; ProbabilityBefore=$before.Probability; ProbabilityAfter=$after.Probability; Before=$before.Value; After=$after.Value; RawBefore=$before.Raw; RawAfter=$after.Raw }
    }
})
'Historical reproduction passed for {0} outcomes and {1} annual rows.' -f $priorFiles.Count,$priorRows.Count
'Rate {0:P4}; shares {1:N6}m; mortgage {2:N3}m; opening excess {3:N3}m; voucher cash {4:N3}m.' -f $modelRate,$shareUnits,$year2026Mortgage,$baseExcess,$voucherCash
'FY26 P1 bridge: Q4 {0:N3}; FY26 {1:N3}; cutoff cash {2:N3}.' -f $q4AuditRevenue,($sepRevenue+$q4AuditRevenue),$cutoffCash
foreach ($step in $steps) { 'Stage {0} weighted {1:N8}; from cents {2:N6}.' -f $step.Stage,$step.Weighted,$step.FromPrinted }
foreach ($entry in $base.Results) { '{0} raw {1:N8} value {2:N2} P5 {3:N2} P10 {4:N2} terminal debt timing PV {5:N2}' -f $entry.ID,$entry.Raw,$entry.Value,$entry.P5,$entry.P10,$entry.DebtTimingPV }
if ($Export) {
    $steps[6].Results | Select-Object * -ExcludeProperty Rows | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-before-outside.csv')
    $base.Results | Select-Object * -ExcludeProperty Rows | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $base.Results.Rows | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    $checkSens | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $movements | Export-Csv -Encoding UTF8 -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-changes.csv')
}
