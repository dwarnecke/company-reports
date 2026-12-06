param(
    [switch] $UseLegalFees,
    [switch] $UseRegistryRamp,
    [switch] $Json
)
$ErrorActionPreference = 'Stop'
# Import only the published driver vectors. No model functions, schedules, or valuations are read.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$asOf = [datetime] '2026-12-04'
$newYear = [datetime] '2027-01-01'
$q4Start = [datetime] '2026-10-01'
$daysQ4 = [decimal] ($newYear - $q4Start).Days
$daysAfter = [decimal] ($newYear - $asOf).Days - 1
$remaining = $daysAfter / $daysQ4
$fy25 = [decimal] 1944
$fy26NineMonth = [decimal] 1847
$estimatedFiscal26 = $fy25 * [decimal] '1.20'
$stub26 = ($estimatedFiscal26 - $fy26NineMonth) * $remaining
$stub27 = [decimal] 2100 + [decimal] 750 * (1 - $remaining)
$startSales = $stub26 + $stub27
$septemberCashAssets = [decimal] 1195 + 3976 + 2805
$excessAtDate = $septemberCashAssets * $remaining + 8200 * (1 - $remaining) - 500 - 100
$latestBasicShares = [decimal] 404620975 / 1000000
$shares = $latestBasicShares + 24
$discount = [decimal] '.0508' + [decimal] '.0462'
$growth = [decimal] '.025'
$workingCapitalAtDate = [decimal] 1367 + 313 + 493 - 259 - 1395 - 268 - 106
$otherNoncurrent = [decimal] 687 + 596 - 60 - 1 - 139 - 630 - 285
$bookDebt = [decimal] 591 + 2958
$investedAtStatement = [decimal] 6837 + $bookDebt + 500 - $septemberCashAssets
$debtMonths = ([datetime] '2032-12-04' - [datetime] '2032-03-01').Days
$yearSixDays = ([datetime] '2032-12-04' - [datetime] '2031-12-04').Days
$marginalTax = [decimal] '.2375'

if (([decimal] 1331 * [decimal] 1 / ([decimal] '1.1' * [decimal] '1.1' * [decimal] '1.1')) -ne 1000) {
    throw 'Decimal discounting check failed'
}

function Get-ContractFee([datetime] $begin, [datetime] $end, [decimal] $unused) {
    # Half-open accrual intervals. Anniversary days retain the preceding fee under 2.11(a).
    $stepDates = @([datetime] '2026-11-09', [datetime] '2027-11-10', [datetime] '2028-11-10', [datetime] '2029-11-24')
    $feeRates = @([decimal] '.005', [decimal] '.010', [decimal] '.015')
    $fee = [decimal] 0
    for ($j = 0; $j -lt 3; $j++) {
        $first = if ($begin -gt $stepDates[$j]) { $begin } else { $stepDates[$j] }
        $last = if ($end -lt $stepDates[$j + 1]) { $end } else { $stepDates[$j + 1] }
        if ($last -gt $first) { $fee += $unused * $feeRates[$j] * [decimal] ($last - $first).Days / 360 }
    }
    return $fee
}

function Invoke-AuditCase($code, [decimal] $rate, $useFee, $useRamp, $noDraw, $holdRatios) {
    if ($code -eq 'E') {
        $waterfall = [decimal] 2250 - 500 - 600 - 3000
        $factor = [decimal] 1
        $step = [decimal] 1 / (1 + $rate)
        foreach ($unused in 1..6) { $factor *= $step }
        return [pscustomobject] @{ ID = $code; Name = 'Financial Restructuring'; Probability = [decimal] '.05'; Raw = $waterfall * $factor / $shares; Value = [decimal] 0 }
    }
    $d = $portfolios[$code]
    $loan = [decimal] 600
    $convert = [decimal] 3000
    $debt = $loan + $convert
    $wc = $workingCapitalAtDate
    $tangible = [decimal] 2036
    $rights = [decimal] 56
    $bookEq = 500 + $wc + $tangible + $rights + $otherNoncurrent - $debt
    $stateExpiring = [decimal] 1700
    $stateLong = [decimal] 1600
    $federalLoss = [decimal] 4100
    $credits = [decimal] 300
    $loanCoupon = [decimal] '.0848'
    $df = [decimal] 1
    $dfStep = [decimal] 1 / (1 + $rate)
    $pv = [decimal] 0
    $rows = @(foreach ($i in 0..9) {
        $period = $i + 1
        $product = [decimal] $d.Doses[$i] * [decimal] $d.VaccinePrice[$i]
        if ($i -eq 0) { $product = $startSales - $d.Ready[$i] - $d.Other[$i] }
        $resp = $product + $d.Ready[$i]
        $lung = [decimal] $d.Lung[$i]
        if ($useRamp -and $code -eq 'B') { $lung = @(0,0,0,0,12,34,57,81,97,102)[$i] }
        $starts = [decimal] $d.Melanoma[$i] + $lung
        $onc = 60 * $starts
        $sales = $resp + $onc + $d.Other[$i]
        $doseCost = $product / [decimal] $d.VaccinePrice[$i] * [decimal] $d.VaccineUnit[$i]
        $cost = $doseCost + $d.VaccineFixed[$i] + $product * [decimal] '.045'
        if ($period -in @(4,6) -and $code -eq 'C') { $cost += 75 }
        if ($period -eq 5 -and $code -in @('A','B')) { $cost += 50 }
        $early = [Math]::Max([decimal] 0, [decimal] (6 - $period) / 4)
        $oncCost = $starts * (18 + $early * 6)
        $ebit = $sales - $cost - $oncCost - $d.RD[$i] - $d.SGA[$i]
        $receivables = $product * [decimal] '.16' + $onc * [decimal] '.08'
        $stocks = $cost * [decimal] '.24' + $oncCost * [decimal] '.08'
        $prepaids = ([decimal] $d.RD[$i] + $cost) * [decimal] '.045'
        $vendorLabor = ($cost + $oncCost + $d.RD[$i] + $d.SGA[$i]) * [decimal] '.11'
        $advances = $product * [decimal] '.04' + [decimal] $d.Ready[$i] * [decimal] '.12'
        $closeWC = $receivables + $stocks + $prepaids - $vendorLabor - $advances
        $capex = [decimal] $d.Capex[$i]
        $writeoff = [decimal] $d.Retirements[$i]
        $purchase = [decimal] $d.Rights[$i]
        $amort = $rights / 4
        $da = ($tangible - $writeoff) * [decimal] '.11' + $amort
        if ($period -eq 8) {
            $held = @{ EBIT = $ebit / $sales; DA = $da / $sales; Capex = $capex / $sales; WC = $closeWC / $sales }
        }
        if ($period -gt 8) {
            if ($holdRatios) {
                $ebit = $held.EBIT * $sales
                $da = $held.DA * $sales
                $capex = $held.Capex * $sales
                $closeWC = $held.WC * $sales
            } else {
                $normalizedNopat = $ebit - [Math]::Max([decimal] 0, $ebit * $marginalTax)
                $steadyCapex = $growth * $normalizedNopat / $discount + $da - ($closeWC - $wc) - $purchase
                $stage = [decimal] ($period - 8) / 2
                $capex = $capex * (1 - $stage) + [Math]::Max([decimal] 35, $steadyCapex) * $stage
            }
        }
        $draw = [decimal] 0
        if ($period -eq 2 -and $code -eq 'B' -and -not $noDraw) { $draw = [decimal] 400 }
        $fees = [decimal] 0
        if ($period -le 3) {
            if ($useFee) {
                $unused = [decimal] 900
                if ($code -eq 'B' -and $period -eq 3 -and -not $noDraw) { $unused -= 400 }
                $fees = Get-ContractFee $asOf.AddYears($i) $asOf.AddYears($period) $unused
            } else { $fees = [decimal] 8 }
        }
        if ($period -lt 6) {
            $interest = ($debt - $convert) * $loanCoupon + $fees
        } elseif ($period -eq 6) {
            $refiEquivalent = $debt - $convert + $convert * $debtMonths / $yearSixDays
            $interest = $refiEquivalent * $d.RefiRate
            $draw = -[decimal] $d.RefiPaydown
        } else { $interest = $debt * $d.RefiRate }
        $pretax = $ebit - $interest
        $local = $pretax / 4
        $us = $pretax - $local
        $floor = [decimal] 20
        if ($code -eq 'D' -and $period -ge 4) { $floor = [decimal] 6 }
        $tax = [Math]::Max($floor, $local * [decimal] '.23')
        if ($period -ge 6) { $stateExpiring = [decimal] 0 }
        if ($us -le 0) {
            $federalLoss -= $us
            $stateLong -= $us
        } else {
            $offsetFed = [Math]::Min($federalLoss, $us * [decimal] '.80')
            $federalLoss -= $offsetFed
            $beforeCredit = ($us - $offsetFed) * [decimal] '.21'
            $credit = [Math]::Min($credits, $beforeCredit * [decimal] '.75')
            $credits -= $credit
            $allowed = $us * [decimal] '.60'
            $finiteUsed = [Math]::Min($stateExpiring, $allowed)
            $stateExpiring -= $finiteUsed
            $indefiniteUsed = [Math]::Min($stateLong, $allowed - $finiteUsed)
            $stateLong -= $indefiniteUsed
            $tax += $beforeCredit - $credit + ($us - $finiteUsed - $indefiniteUsed) * [decimal] '.03'
        }
        $net = $pretax - $tax
        $increaseWC = $closeWC - $wc
        $operatingInvestment = $capex + $increaseWC + $purchase - $da
        $owner = $net - $operatingInvestment + $draw
        $tangible += $capex + $amort - $da - $writeoff
        $rights += $purchase - $amort
        $debt += $draw
        $bookEq += $net - $owner - $writeoff
        $capital = 500 + $closeWC + $tangible + $rights + $otherNoncurrent
        $balanceError = $capital - $debt - $bookEq
        if ([Math]::Abs($balanceError) -gt [decimal] '.000000001') { throw "Balance failure $code/$period" }
        $wc = $closeWC
        $df *= $dfStep
        $pv += $owner * $df
        [pscustomobject] @{ P = $period; Resp = $resp; Onc = $onc; Revenue = $sales; Lung = $lung
            EBIT = $ebit; Margin = $ebit / $sales; Cost = $cost + $oncCost; CommitFee = $fees; Interest = $interest
            Tax = $tax; NI = $net; DA = $da; Capex = $capex; DeltaWC = $increaseWC; Rights = $purchase
            Borrow = $draw; FCFE = $owner; WC = $closeWC; Capital = $capital; Debt = $debt; Equity = $bookEq
            Discount = $df; BalanceError = $balanceError }
    })
    $p10 = $rows[-1]
    $terminalEBIT = $p10.EBIT * (1 + $growth)
    $terminalPretax = $terminalEBIT - $debt * $d.RefiRate
    $terminalNI = $terminalPretax - [Math]::Max([decimal] 0, $terminalPretax * $marginalTax)
    $terminalNOPAT = $terminalEBIT - [Math]::Max([decimal] 0, $terminalEBIT * $marginalTax)
    $investment = $terminalNOPAT * $growth / $rate
    $terminalOwner = $terminalNI - $investment
    $terminal = $terminalOwner / ($rate - $growth)
    $terminalPV = $terminal * $df
    $raw = ($pv + $terminalPV + $excessAtDate) / $shares
    return [pscustomobject] @{ ID = $code; Name = $d.Name; Probability = $d.Probability
        Value = [Math]::Max([decimal] 0, $raw); Raw = $raw; ExpenseAndBalance = $rows; OperatingPV = $pv; TerminalPV = $terminalPV
        TerminalValue = $terminal; TerminalFCFE = $terminalOwner; TerminalNI = $terminalNI
        TerminalInvestment = $investment; TerminalNOPAT = $terminalNOPAT }
}

$ids = @('A','B','C','D','E')
$cases = @(foreach ($code in $ids) { Invoke-AuditCase $code $discount $UseLegalFees $UseRegistryRamp $false $false })
$probability = [decimal] 0
$price = [decimal] 0
$unroundedPrice = [decimal] 0
foreach ($row in $cases) {
    $probability += $row.Probability
    $price += $row.Probability * [decimal]::Round($row.Value, 2)
    $unroundedPrice += $row.Probability * $row.Value
}
if ([Math]::Abs($probability - 1) -gt [decimal] '.000000001') { throw 'Probability sum failure' }
$sens = @(foreach ($code in $ids) {
    [pscustomobject] @{ ID = $code
        Minus100 = (Invoke-AuditCase $code ($discount - [decimal] '.01') $UseLegalFees $UseRegistryRamp $false $false).Value
        Plus100 = (Invoke-AuditCase $code ($discount + [decimal] '.01') $UseLegalFees $UseRegistryRamp $false $false).Value
        NoDraw = (Invoke-AuditCase $code $discount $UseLegalFees $UseRegistryRamp $true $false).Value
        HoldP8 = (Invoke-AuditCase $code $discount $UseLegalFees $UseRegistryRamp $false $true).Value }
})
$result = [pscustomobject] @{ r = $discount; Growth = $growth; Shares = $shares; Excess = $excessAtDate
    DebtShare = $bookDebt / $investedAtStatement; Fiscal26 = $estimatedFiscal26; Stub26 = $stub26; Stub27 = $stub27
    WeightedPrinted = $price; WeightedUnrounded = $unroundedPrice; Probability = $probability; Results = $cases; Sensitivities = $sens }
if ($Json) { $result | ConvertTo-Json -Depth 7 } else {
    $result | Select-Object r,Growth,Shares,Excess,DebtShare,Stub26,Stub27,WeightedPrinted,WeightedUnrounded | Format-List
    $cases | Format-Table ID,Name,Probability,Value,Raw,OperatingPV,TerminalPV
    $sens | Format-Table -AutoSize
}
