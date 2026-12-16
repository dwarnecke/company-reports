param([switch]$Save)
$ErrorActionPreference = 'Stop'

# USD millions. Read the published forecast's input declarations only.
# No earlier functions, cash flows, balances or values enter this calculation.
$prior = Get-Content -Raw (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$declaration = $prior.Substring($prior.IndexOf('$valuationDate ='), $prior.IndexOf('function Get-Sum') - $prior.IndexOf('$valuationDate ='))
. ([scriptblock]::Create($declaration))

$correctFY27Days = @(62d, 62d, 65d, 63d)
$contractAccretionRate = .055d
$grossDebtAdjustment = 1.301d
$treasuryChecked = .0484d
$erpChecked = .0462d
$taxRate = .25d
$g = .025d
$normalDebtRate = .055d
$purchaserRate = .0475d
$cashFloor = 40d
$recurringCloud = .0013d
$efficiencyRevision = -.0025d
$groupNames = @('Core','National','Public')
$declaredDividend = .89d
$declaredPayDate = [datetime]'2027-01-27'

function Sum-Decimal([decimal[]]$Amounts) {
    [decimal]$sum = 0
    foreach ($amount in $Amounts) { $sum += $amount }
    $sum
}

function Get-DailyFactor([decimal]$AnnualRate, [int]$Days) {
    [decimal]$low = 1d
    [decimal]$high = 1d + $AnnualRate
    foreach ($step in 1..70) {
        $middle = ($low + $high) / 2d
        [decimal]$annualFactor = 1d
        foreach ($day in 1..365) { $annualFactor *= $middle }
        if ($annualFactor -gt 1d + $AnnualRate) { $high = $middle } else { $low = $middle }
    }
    [decimal]$factor = 1d
    foreach ($day in 1..$Days) { $factor *= ($low + $high) / 2d }
    $factor
}

function Measure-Case([string]$Stage, [decimal]$RateShift=0d, [switch]$NoBorrow, [switch]$HoldRatios) {
    [decimal]$rate = $treasuryChecked + $erpChecked + $RateShift
    $useNewCalendar = $Stage -ne 'Published'
    $cashContract = $Stage -in @('Contract','Principal','Final')
    $principalClaim = $Stage -in @('Principal','Final')
    $days27 = $stub.QuarterDays
    if ($useNewCalendar) { $days27 = $correctFY27Days }
    $days27Total = Sum-Decimal $days27
    [decimal]$elapsed = $days27[0] + $stub.FY27Q2ElapsedDays
    [decimal]$elapsedYear = $elapsed / $days27Total
    [decimal]$forecastFY28Fraction = ($days27[0] + $stub.FY28Q2ElapsedDays) / 253d
    $sales27 = [decimal[,]]::new(4,3)
    $growth27 = @($stub.CoreADS, $stub.NationalADS, $stub.PublicADS)
    for ($j = 0; $j -lt 3; $j++) {
        for ($q = 0; $q -lt 4; $q++) {
            $ads = $stub.FY26QuarterSales[$q] / $stub.QuarterDays[$q]
            $growth = $stub.FY27Q1ADS
            if ($q -gt 0) { $growth = $growth27[$j][$q-1] }
            $sales27[$q,$j] = $ads * $days27[$q] * $stub.OpeningCustomerMix[$j] * (1d + $growth)
        }
    }
    [decimal]$priorQ1 = 0; [decimal]$priorQ2Stub = 0; [decimal]$fy27 = 0
    for ($j = 0; $j -lt 3; $j++) {
        $priorQ1 += $sales27[0,$j]
        $priorQ2Stub += $sales27[1,$j] / $days27[1] * $stub.FY27Q2ElapsedDays
        for ($q = 0; $q -lt 4; $q++) { $fy27 += $sales27[$q,$j] }
    }

    $stubIncome = ($priorQ1 * $stub.FY27Q1AdjustedMargin + $priorQ2Stub * $stub.FY27Q2Margin - $stub.StubInterest - $filed.SoldAR * $purchaserRate * $elapsedYear) * (1d - $taxRate)
    $stubDepreciation = $stub.FY27DA * $elapsedYear
    $stubCapex = $stub.FY27Capex * $elapsedYear
    $stubCloud = $stub.FY27Cloud * $elapsedYear
    $ar0 = $filed.AR + $filed.SoldAR + $stub.ARBuild
    $inventory0 = $filed.Inventory + $stub.InventoryBuild
    $prepaids0 = $filed.Prepaid + $stub.PrepaidBuild
    $payables0 = $filed.AP + $stub.APBuild
    $accruals0 = $filed.Accrued + $filed.OtherLiabilities - $filed.ExitCost - $filed.AcquisitionPayable + $stub.AccruedBuild
    $wc0 = $cashFloor + $ar0 - $filed.SoldAR + $inventory0 + $prepaids0 - $payables0 - $accruals0
    $wcStub = ($ar0 - $filed.SoldAR + $inventory0 + $prepaids0 - $payables0) - ($filed.AR + $filed.Inventory + $filed.Prepaid - $filed.AP) - $stub.AccruedBuild
    $rawCash = $filed.Cash + $stubIncome + $stubDepreciation - $stubCapex - $stubCloud - $wcStub + $stub.PastCashSBC - $stub.Dividend - $stub.Buybacks - $stub.RevolverRepayment
    $openingDraw = [math]::Max(0d, $cashFloor - $rawCash)
    $excess = [math]::Max(0d, $rawCash - $cashFloor)
    $augustExcess = $filed.Cash - $cashFloor
    $openingDebt = $filed.Debt - $stub.RevolverRepayment + $openingDraw
    $bookL = $filed.Debt / ($filed.Equity + $filed.Debt - $augustExcess)
    $L = $bookL
    if ($NoBorrow) { $L = 0d }
    $fixedAssets = $filed.Goodwill + $filed.ROU + $filed.OtherAssets
    $fixedClaims = $filed.Lease + $filed.DeferredTax
    $productive0 = $filed.PPE + $filed.Intangibles + $stubCapex + $stubCloud - $stubDepreciation
    $openingAssets = $fixedAssets + $productive0 + $cashFloor + $ar0 - $filed.SoldAR + $inventory0 + $prepaids0
    $openingOperatingLiabilities = $payables0 + $accruals0 + $fixedClaims + $filed.ExitCost + $filed.AcquisitionPayable
    $openingEquity = $openingAssets - $openingOperatingLiabilities - $openingDebt
    $periodRows = [collections.generic.list[object]]::new()
    $values = [ordered]@{}
    foreach ($id in @('A','B','C')) {
        $p = $paths[$id]
        $debt = $openingDebt; $wc = $wc0; $facility = $filed.SoldAR
        $productive = $productive0; $equity = $openingEquity
        $bookExit = $filed.ExitCost; $acqOpening = $filed.AcquisitionPayable
        $customers = [decimal[]]::new(3)
        [decimal]$factor = 1; [decimal]$pv = 0; [decimal]$expenseAccretor = 1
        $caseRows = [collections.generic.list[object]]::new()
        foreach ($i in 0..9) {
            $n = $i + 1
            for ($j = 0; $j -lt 3; $j++) {
                if ($i -eq 0) {
                    $retainedFY27 = $sales27[1,$j] / $days27[1] * ($days27[1] - $stub.FY27Q2ElapsedDays) + $sales27[2,$j] + $sales27[3,$j]
                    $fy28Basis = $sales27[0,$j] + $sales27[1,$j] / $days27[1] * $stub.FY28Q2ElapsedDays
                    $customers[$j] = $retainedFY27 + $fy28Basis * (1d + $stub.Q1FY28Growth[$id][$j])
                } else {
                    $usage = $p.Usage[$i]
                    if ($j -eq 2) { $usage /= 2d }
                    $quantityFactor = 1d + $usage + $p[$groupNames[$j]][$i]
                    $customers[$j] = $customers[$j] * $quantityFactor * (1d + $p.Price[$i])
                }
            }
            $sales = Sum-Decimal $customers
            $cogs = $sales * (1d - $p.Gross[$i])
            $scaledEfficiency = $efficiencyRevision * $n / 10d
            $payroll = $sales * ($p.Payroll[$i] - .65d * $scaledEfficiency)
            $freight = $sales * $p.Freight[$i]
            $sbc = $sales * $p.SBC[$i]
            $overhead = $sales * ($p.Other[$i] - .35d * $scaledEfficiency)
            $dep = $sales * $p.DA[$i]
            $capex = $sales * $p.Capex[$i]
            if ($i -eq 0) {
                $dep = $stub.FY27DA * (1d - $elapsedYear) + $stub.DAFY28[$id] * $forecastFY28Fraction
                $capex = $stub.FY27Capex * (1d - $elapsedYear) + $stub.CapexFY28[$id] * $forecastFY28Fraction
            }
            $fee = $facility * $purchaserRate
            $cash = $cashFloor * $sales / $filed.Revenue
            $ar = $sales * $p.ARDays[$i] / 365d
            $inventory = $cogs * $p.InventoryDays[$i] / 365d
            $payables = $cogs * $p.APDays[$i] / 365d
            $prepaids = $sales * .0315d
            $accruals = $sales * .038d
            $facilityLimit = $filed.SoldAR
            if ($n -gt 2) { $facilityLimit *= $sales / $filed.Revenue }
            $facility = [math]::Min($facilityLimit, $ar * $filed.SoldAR / ($filed.AR + $filed.SoldAR))
            $ebit = $sales - (Sum-Decimal @($cogs,$payroll,$freight,$sbc,$overhead,$dep,$fee))
            if ($n -eq 5) {
                $hold = @(($ar/$sales),($inventory/$sales),($payables/$sales),($prepaids/$sales),($accruals/$sales),($facility/$sales),($dep/$sales),($capex/$sales),($ebit/$sales))
            }
            if ($HoldRatios -and $n -gt 5) {
                $ar=$sales*$hold[0]; $inventory=$sales*$hold[1]; $payables=$sales*$hold[2]
                $prepaids=$sales*$hold[3]; $accruals=$sales*$hold[4]; $facility=$sales*$hold[5]
                $dep=$sales*$hold[6]; $capex=$sales*$hold[7]; $ebit=$sales*$hold[8]
                $overhead=$sales-(Sum-Decimal @($cogs,$payroll,$freight,$sbc,$dep,$fee,$ebit))
            }
            $wcEnd = $cash + $ar - $facility + $inventory + $prepaids - $payables - $accruals
            $deltaWC = $wcEnd - $wc
            $cloud = $recurringCloud * $sales
            $bookSettlement = $stub.ExitPayments[$i]
            $expenseAccretor *= 1d + $contractAccretionRate
            $settlement = $bookSettlement
            if ($cashContract) { $settlement *= $expenseAccretor }
            $acquisition = 0d
            if ($n -eq 1) { $acquisition = $filed.AcquisitionPayable }
            $outlay = $cloud + $settlement + $acquisition
            $investment = $capex + $outlay + $deltaWC - $dep
            $financing = $investment * $L
            $interest = $debt * $normalDebtRate
            $incomeTax = ($ebit - $interest) * $taxRate
            if ($n -eq 1) { $incomeTax -= $stub.FederalNOL * $stub.FederalTax }
            $ni = $ebit - $interest - $incomeTax
            $owner = $ni + $dep - $capex - $deltaWC - $outlay + $financing
            $factor *= 1d + $rate
            $pv += $owner / $factor

            $productive += $capex + $cloud - $dep
            $bookExit -= $bookSettlement
            $acqOpening -= $acquisition
            $assets = $fixedAssets + $productive + $cash + $ar - $facility + $inventory + $prepaids
            $claims = $fixedClaims + $bookExit + $acqOpening + $payables + $accruals
            $debt += $financing
            $equity += $ni - $owner - ($settlement - $bookSettlement)
            $difference = $assets - $claims - $debt - $equity
            if ([math]::Abs($difference) -gt 0.000000001d) { throw "Balance sheet fails for $id/$n" }
            $row = [pscustomobject][ordered]@{
                ID=$id; Period=$n; End=$valuationDate.AddYears($n).ToString('yyyy-MM-dd'); Core=$customers[0]; National=$customers[1]; Public=$customers[2]
                Sales=$sales; COGS=$cogs; Payroll=$payroll; Freight=$freight; OtherOpex=$overhead; SBC=$sbc; DA=$dep; RPAFee=$fee
                EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Taxes=$incomeTax; NI=$ni
                Capex=$capex; WCInvestment=$deltaWC; ExtraInvestment=$outlay; Settlement=$settlement; NetInvestment=$investment
                NetBorrow=$financing; OwnerCF=$owner; PV=$owner/$factor; Cash=$cash; GrossAR=$ar; RPA=$facility; NetAR=$ar-$facility
                Inventory=$inventory; Prepaid=$prepaids; Productive=$productive; OtherOpAssets=$fixedAssets; AP=$payables; Accrued=$accruals
                OtherOpLiab=$fixedClaims+$bookExit+$acqOpening; OperatingAssets=$assets; OperatingLiab=$claims; IC=$assets-$claims; Debt=$debt; Equity=$equity; Check=$difference
            }
            $periodRows.Add($row); $caseRows.Add($row)
            $wc = $wcEnd
        }
        $last = $caseRows[9]
        $terminalRevenue = $last.Sales * (1d + $g)
        $terminalEBIT = $last.EBIT * (1d + $g)
        $terminalNOPAT = $terminalEBIT * (1d - $taxRate)
        $terminalInvestment = ($g / $rate) * $terminalNOPAT
        $terminalInterest = $debt * $normalDebtRate
        $terminalNI = ($terminalEBIT - $terminalInterest) * (1d - $taxRate)
        $terminalBorrow = $terminalInvestment * $L
        $terminalCF = $terminalNI - $terminalInvestment + $terminalBorrow
        $terminalValue = $terminalCF / ($rate - $g)
        $unfloored = ($pv + $terminalValue / $factor + $excess) / $shares
        $values[$id] = [pscustomobject][ordered]@{
            ID=$id; Value=[math]::Max(0d,$unfloored); Raw=$unfloored; PVExplicit=$pv; PVTerminal=$terminalValue/$factor; TerminalValue=$terminalValue
            TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; NOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest
            TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCF; Margin10=$last.Margin
            Sales5=$caseRows[4].Sales; SizeGap5=$caseRows[4].Sales/$size5[$id]-1d; Sales10=$last.Sales; SizeGap10=$last.Sales/$size10[$id]-1d
        }
    }
    $failure = $periodRows | Where-Object { $_.ID -eq 'C' -and $_.Period -eq 3 }
    $debtClaim = $failure.Debt
    if ($principalClaim) { $debtClaim += $grossDebtAdjustment }
    $grossRecovery = $failure.Cash + .61d * $failure.NetAR + .24d * $failure.Inventory + .21d * $failure.Productive + .10d * $failure.Prepaid + 20d
    $totalClaims = $debtClaim + $failure.AP + .72d * $failure.Accrued + 30d + 38d + 20d
    [decimal]$failureFactor = 1
    foreach ($n in 1..3) { $failureFactor *= 1d + $rate }
    $failurePV = ($grossRecovery - $totalClaims) / $failureFactor
    [decimal]$dividendPV = 0d
    if ($Stage -eq 'Final') {
        $dividendPV = $declaredDividend / (Get-DailyFactor $rate ($declaredPayDate-$valuationDate).Days)
    }
    $values.D = [pscustomobject][ordered]@{
        ID='D'; Value=[math]::Max(0d,$failurePV/$shares)+$dividendPV; Raw=$failurePV/$shares
        GrossRecovery=$grossRecovery; CreditorClaims=$totalClaims; DebtClaim=$debtClaim; PriorDividendPV=$dividendPV
    }
    $weighted = Sum-Decimal @(foreach ($id in $probability.Keys) { $probability[$id] * $values[$id].Value })
    [pscustomobject]@{
        Stage=$Stage; Values=$values; Rows=$periodRows; Weighted=$weighted; FY27=$fy27; StubSales=$priorQ1+$priorQ2Stub
        StubWC=$wcStub; StubNI=$stubIncome; PriorQ1=$priorQ1; RawCash=$rawCash; Draw=$openingDraw; Excess=$excess; L=$bookL
        OpeningDebt=$openingDebt; OpeningAssets=$openingAssets; OpeningOperatingLiabilities=$openingOperatingLiabilities; OpeningEquity=$openingEquity
    }
}

[decimal]$known = 100d / (1.1d * 1.1d)
if ([decimal]::Round($known, 4) -ne 82.6446d) { throw 'Decimal check failed.' }
if ([math]::Abs((Sum-Decimal $probability.Values)-1d) -gt .000000001d) { throw 'Probability sum failed.' }
$steps = foreach ($stage in @('Published','Calendar','Contract','Principal','Final')) { Measure-Case $stage }
$unrevised = $steps[0]
$final = $steps[-1]
$oldSummaries = Import-Csv (Join-Path $PSScriptRoot '02-model-summary.csv')
foreach ($old in $oldSummaries) {
    if ([math]::Abs([decimal]$old.Unfloored - $unrevised.Values[$old.ID].Raw) -gt .000000001d) { throw "Independent valuation does not reproduce $($old.ID)" }
}
$oldRows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
foreach ($i in 0..29) {
    foreach ($field in @('Sales','EBIT','NI','Capex','WCInvestment','ExtraInvestment','OwnerCF','PV','OperatingAssets','OperatingLiab','Debt','Equity')) {
        if ([math]::Abs([decimal]$oldRows[$i].$field - $unrevised.Rows[$i].$field) -gt .000000001d) { throw "Independent schedule line fails for row $i, $field" }
    }
}
$oldHold = Measure-Case Published -HoldRatios
foreach ($old in (Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv'))) {
    if ([math]::Abs([decimal]$old.HoldP5Ratios - $oldHold.Values[$old.ID].Value) -gt .000000001d) { throw "Independent fade does not reproduce $($old.ID)" }
}
$low = Measure-Case Final (-.01d)
$high = Measure-Case Final .01d
$noBorrow = Measure-Case Final -NoBorrow
$hold = Measure-Case Final -HoldRatios
$sensitivities = foreach ($id in $probability.Keys) {
    [pscustomobject]@{ID=$id; Minus100=$low.Values[$id].Value; Plus100=$high.Values[$id].Value; NoBorrow=$noBorrow.Values[$id].Value; HoldRatios=$hold.Values[$id].Value}
}
$stepRows = foreach ($step in $steps) {
    [pscustomobject]@{Stage=$step.Stage; A=$step.Values.A.Value; B=$step.Values.B.Value; C=$step.Values.C.Value; D=$step.Values.D.Value; RawD=$step.Values.D.Raw; Weighted=$step.Weighted}
}
if ($Save) {
    $columns = @('ID','Value','Raw','PVExplicit','PVTerminal','TerminalValue','TerminalRevenue','TerminalEBIT','NOPAT','TerminalNI','TerminalInterest','TerminalInvestment','TerminalBorrow','TerminalCF','Margin10','Sales5','SizeGap5','Sales10','SizeGap10','GrossRecovery','CreditorClaims','DebtClaim','PriorDividendPV')
    $final.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    $final.Values.Values | Select-Object $columns | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-summary.csv')
    $sensitivities | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
    $stepRows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-steps.csv')
}
$steps | Select-Object Stage, FY27, PriorQ1, StubSales, StubNI, RawCash, Draw, OpeningDebt, OpeningAssets,OpeningOperatingLiabilities,OpeningEquity | Format-Table
$stepRows | Format-Table
$final.Values.Values | Select-Object ID,Value,Raw,SaleS5,Sales10,PVExplicit,PVTerminal,TerminalInvestment,GrossRecovery,CreditorClaims | Format-Table
$sensitivities | Format-Table
"Decimal test $([decimal]::Round($known,4)). Reproduced 30 original schedules, 30 corrected balances, and original P5-ratio hold."
