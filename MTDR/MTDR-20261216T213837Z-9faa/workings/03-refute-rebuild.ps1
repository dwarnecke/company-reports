param(
    [ValidateRange(0,7)][int]$Stage = 7,
    [decimal]$RateShift = 0d,
    [switch]$NoNewBorrowing,
    [switch]$HoldRatios,
    [switch]$Objects
)
$ErrorActionPreference = 'Stop'

$date = [datetime]'2026-12-16'
$r = 0.0490d + 0.0462d + $RateShift
$g = 0.02d
$shares = 123.747774d + 0.080d
$taxRate = 0.245d
$federalRate = 0.21d
$minority = 0.49d
$parentRate = 0.066d
$jointRate = 0.07d
$minimum = 11.756d
$excess = 0d
$historicalLease = 2.288d
$additionalFinancing = 0d
if ($Stage -ge 2) { $additionalFinancing = 24d - 0.684d }
$latestDebt = 3351d + 1652d + $historicalLease + $additionalFinancing
$latestEquity = 6415.262d
$L = $latestDebt / ($latestDebt + $latestEquity)
$initialParent = 2250d + 2400d + $historicalLease + $additionalFinancing
$initialJoint = 1002d - 160d + 850d
$unadjustedCurrentAssets = 1254.352d - 11.756d - 58.357d - 6.815d
$unadjustedCurrentLiabilities = 2279.676d - 647.266d - 198.376d
$openingWorking = $unadjustedCurrentAssets - $unadjustedCurrentLiabilities - 63.75d
$filedPpe = 12880.951d + 263.883d + 54.864d
$openingPpe = $filedPpe + 1255d + 75d + (458d-349d) * 77d / 92d
$openingDeferred = 1205.997d
$otherOperating = $latestDebt + $latestEquity - $filedPpe - ($openingWorking + 63.75d) - $minimum + $openingDeferred + 198.376d + 12.130d - 6.815d - 1.231d
$fixedOperating = $minimum + $otherOperating
$decks = @{WtiCentral=67d; WtiSupply=52d; WtiScarcity=83d}
# Contingent remaining Pronto payments, gross, as forecast by case (USD millions).
$incentives = @{A=@(13d,13d,3d); B=@(8d,6d,1d); C=@(17d,17d,5d); D=@(15d,15d,4d); E=@(10d,10d,2d); F=@(7d,6d,1d)}
$preFade = 6
. (Join-Path $PSScriptRoot '03-refute-operating-inputs.ps1')

if ([math]::Round(100d / (1.10d * 1.10d), 6) -ne 82.644628d) { throw 'Known-value decimal test failed.' }
if ($r -le $g) { throw 'Invalid discount rate.' }

function CollarPayoff([decimal]$price, [decimal]$put, [decimal]$call, [decimal]$quantity) {
    $quantity * ([math]::Max(0d,$put-$price) - [math]::Max(0d,$price-$call))
}

function Rebuild($case) {
    $state = @{
        Parent=$initialParent; Joint=$initialJoint; Ppe=$openingPpe; Working=$openingWorking; Deferred=$openingDeferred
        Equity=$fixedOperating+$openingPpe+$openingWorking-$openingDeferred-$initialParent-$initialJoint
        OldOil=137d; OldGas=618d; OpeningTaxRelief=30.8d; NewLosses=0d
    }
    [decimal]$df = 1d
    [decimal]$inflation = 1d
    [decimal]$pvCash = 0d
    $annual = @(
        for ($year=1; $year -le 10; $year++) {
            $i = $year-1
            $df *= 1d+$r
            $inflation *= 1d+$g
            $periodStart = $date.AddYears($i)
            $periodEnd = $date.AddYears($year)
            $oilRate = [decimal]$case.Oil[$i]
            $gasRate = [decimal]$case.Gas[$i]
            $remaining2026 = 0d
            $wti = $decks[$case.Deck]*$oilCycle[$i]*$inflation
            $gasPrice = 2.8d*$gasCycle[$i]*$inflation
            if ($year -eq 1) {
                $remaining2026 = ([datetime]'2026-12-31' - $periodStart).Days/365d
                $wti = [decimal]$case.Wti2027
                $gasPrice = 2.91d-0.36d
            }
            $oil = ($oilRate*(1d-$remaining2026)+137d*$remaining2026)*0.365d
            $gas = ($gasRate*(1d-$remaining2026)+618d*$remaining2026)*0.365d
            $volume = $oil+$gas/6d
            $oilSales = (($wti-2d*$inflation)*$oilRate*(1d-$remaining2026)+76d*137d*$remaining2026)*0.365d
            $gasSales = ($gasRate*$gasPrice*(1d-$remaining2026)+618d*2.70d*$remaining2026)*0.365d
            $thirdVolume = $case.Third[$i]*0.365d
            $feeIndex = $inflation
            if ($case.Id -eq 'E') { $feeIndex *= 1d-[math]::Min(0.12d,0.024d*[math]::Max(0,$year-2)) }
            $feeRevenue = $thirdVolume*$feeIndex*(0.46d*0.43d+0.36d*0.93d+0.08d*0.9725d)
            $merchant = [decimal]$case.Marketed[$i]*0.365d*($gasPrice+0.22d*$inflation)
            $marketingProfit = 0.095d*$merchant
            $sales = $oilSales+$gasSales+$feeRevenue+$merchant

            $intersegment = $volume*4.92d*$inflation
            $midOp = 0.39d*$intersegment+0.44d*$feeRevenue+9d*$inflation
            $leaseCost = $volume*5.60d*$case.CostScale*$realLeaseTrend[$i]*$inflation
            $transport = ($volume*0.96d+10d)*$inflation
            $productionTax = 0.088d*$oilSales+0.062d*$gasSales
            $retirement = $volume*0.17d*$inflation
            $cashGna = (126d+($volume-84d)*0.72d)*$inflation
            $sbc = (36d+($volume-84d)*0.12d)*$inflation
            $jointWeight = 0.86d*(1d+($case.JointScale-1d)*[math]::Min($year/3d,1d))
            $jointEbitda = ($intersegment+$feeRevenue-$midOp+$marketingProfit/2d)*$jointWeight
            $jointDa = (88d+[math]::Max(0d,($processingCap[$i]-1040d))*0.061d)*$inflation
            $midDa = $jointDa+(28d+($volume-84d)*0.12d)*$inflation
            $unitDepletion = (15.05d+[math]::Min($i,5)*0.11d)*(1d+($case.DeplScale-1d)*[math]::Min($i/4d,1d))
            $da = $midDa+$volume*$unitDepletion*$inflation
            $ebit = $oilSales+$gasSales+$feeRevenue+$marketingProfit-$midOp-$leaseCost-$transport-$productionTax-$retirement-$cashGna-$sbc-$da

            $decline = 0.30d
            $newWellOil = 0.385d*$case.Productivity
            if ($case.Id -eq 'D' -and $year -ge 4) { $decline += 0.008d; $newWellOil *= 1.07d }
            if ($case.Id -eq 'F' -and $year -ge 6) { $newWellOil *= 1d+0.022d*($year-5) }
            $wells = [math]::Max(0d,($oilRate-$state.OldOil*(1d-$decline))/$newWellOil)
            $state.OldOil = $oilRate
            $state.OldGas = $gasRate
            $capex = (64d+$wells*((795d*11900d/1000000d)+2.85d)*$realCostCycle[$i]*$case.CostScale)*$inflation
            if ($case.Id -eq 'D' -and $year -le 4) { $capex += 32d*$inflation }
            if ($case.Id -eq 'F') { $capex += (32d-[math]::Max(0,$year-7)*20d/3d)*$inflation }
            $jCapex = $jointCapex[$i]*$inflation
            if ($year -ge 4) { $jCapex *= $case.JointScale }
            if ($case.Id -eq 'E' -and $year -gt 3) { $jCapex *= 0.88d }
            $capex += $jCapex+(48d+($volume-84d)*0.27d)*$inflation
            if ($year -eq 1) { $capex = $capex*(1d-$remaining2026)+458d*15d/92d }
            $land = 195d*$landTiming[$i]*$case.LandScale*$inflation
            if ($case.Id -eq 'F' -and $year -gt 6) { $land *= 1d-0.085d*($year-6) }
            $working = -0.045d*$sales
            if ($year -le 3) { $working -= 9d*(4-$year) }
            if ($year -eq $preFade) { $ratios = @($ebit/$sales; $capex/$sales; $da/$sales; $working/$sales; $land/$sales) }
            if ($HoldRatios -and $year -gt $preFade) {
                $ebit = $sales*$ratios[0]
                $capex = $sales*$ratios[1]
                $da = $sales*$ratios[2]
                $working = $sales*$ratios[3]
                if ($Stage -lt 5) { $land = $sales*$ratios[4] }
            }

            $hedge = 0d
            if ($year -eq 1) {
                $hedge += CollarPayoff $wti 55d 76d 3.50d
                $hedge += CollarPayoff 78d 52.75d 66.36d (6.164d*15d/92d)
                $hedge += CollarPayoff 3.15d 3.50d 6.70d (13.8d*15d/92d)
                $hedge += (-2.52d+2.20d)*(13.8d*15d/92d)
                if ($Stage -ge 7) { $hedge += ([math]::Max(0d,78d-100d)-5.16d)*6.118d*15d/92d }
            }
            if ($year -eq 2) {
                $settlementWti = $wti
                if ($Stage -ge 1) { $settlementWti = [decimal]$case.Wti2027 }
                $hedge += CollarPayoff $settlementWti 55d 76d 0.15d
            }
            if ($year -le 3) {
                $hscVolume = 41.648d
                if ($year -eq 3) { $hscVolume = 32d }
                if ($Stage -ge 1) {
                    $hscEnd = [datetime]'2029-09-30'
                    if ($periodEnd -lt $hscEnd) { $hscEnd = $periodEnd }
                    $days = ($hscEnd-$periodStart).Days
                    $contractDays = ([datetime]'2029-10-01'-[datetime]'2026-10-01').Days
                    $hscVolume = 124.944d*$days/$contractDays
                }
                $hedge += (-0.37d+0.35d)*$hscVolume
            }

            $jointIncome = $jointEbitda-$jointDa-$state.Joint*$jointRate
            $beforeTax = $ebit+$hedge-$state.Parent*$parentRate-$state.Joint*$jointRate-$minority*$jointIncome
            $taxAccrued = $taxRate*[math]::Max(0d,$beforeTax)
            $timingRelief = [math]::Min($taxTiming[$i],$taxAccrued)
            $historicalRelief = [math]::Min($state.OpeningTaxRelief,$taxAccrued-$timingRelief)
            $state.OpeningTaxRelief -= $historicalRelief
            $taxPaid = $taxAccrued-$timingRelief-$historicalRelief
            if ($Stage -ge 3) {
                if ($beforeTax -lt 0d) { $state.NewLosses -= $beforeTax }
                $federalBase = [math]::Max(0d,$beforeTax-$timingRelief/$taxRate)
                $usedLoss = [math]::Min($state.NewLosses,[math]::Min(0.80d*$federalBase,[math]::Max(0d,$federalBase-$historicalRelief/$federalRate)))
                $state.NewLosses -= $usedLoss
                $taxPaid -= [math]::Min($taxPaid,$federalRate*$usedLoss)
            }
            $netIncome = $beforeTax-$taxAccrued
            $cashEarnings = $beforeTax-$taxPaid
            $deltaWorking = $working-$state.Working
            $investment = $capex-$da+$deltaWorking+$land
            $jointInvestment = $jCapex-$jointDa+0.06d*$deltaWorking
            $desiredJoint = $L*$jointInvestment
            $desiredParent = $L*($investment-$jointInvestment)
            if ($NoNewBorrowing) { $desiredJoint=0d; $desiredParent=0d }

            $jointLimit = [math]::Min(2250d,[math]::Min(5d*$jointEbitda,$jointEbitda/(2.50d*$jointRate)))
            $jointAvailable = $jointIncome-$jointInvestment
            if ($state.Joint+$desiredJoint -gt 4.50d*$jointEbitda -or 2250d-$state.Joint-$desiredJoint -lt 140d) {
                $desiredJoint = [math]::Min($desiredJoint,-[math]::Max(0d,$jointAvailable))
            }
            $drawJoint = [math]::Max(-$state.Joint,[math]::Min($desiredJoint,$jointLimit-$state.Joint))
            $jointCash = $jointAvailable+$drawJoint
            $lenderEbitda = $ebit+$da+$hedge-$minority*$jointEbitda
            if ($Stage -ge 4) {
                $eligibleDistribution = 0d
                $jointClosing = $state.Joint+$drawJoint
                if ($jointClosing -le 4.50d*$jointEbitda -and 2250d-$jointClosing -ge 140d) { $eligibleDistribution = [math]::Max(0d,$jointCash) }
                $noncashSbcAddback = $sbc*21.215d/36d
                $lenderEbitda = $ebit+$da+$hedge-$jointEbitda+(1d-$minority)*$eligibleDistribution+$noncashSbcAddback
            }
            $parentLimit = [math]::Min(5097d,3.5d*$lenderEbitda)
            if ($year -eq 1) {
                $discretionaryRepayment = [math]::Min(375d,0.50d*[math]::Max(0d,$cashEarnings-$investment+$minority*$jointInvestment))
                $desiredParent = [math]::Min($desiredParent,-$discretionaryRepayment)
            }
            $drawParent = [math]::Max(-$state.Parent,[math]::Min($desiredParent,$parentLimit-$state.Parent))
            $transactionProceeds = 0d
            if ($Stage -ge 6 -and $year -le 3) { $transactionProceeds = $incentives[$case.Id][$i]*(1d-$federalRate) }
            $owner = $cashEarnings-$investment+$drawParent+$drawJoint+$minority*($jointInvestment-$drawJoint)+$transactionProceeds
            $consolidatedDisbursement = $owner+$minority*$jointCash
            $state.Ppe += $capex+$land-$da
            $state.Working = $working
            $state.Deferred += $taxAccrued-$taxPaid
            $state.Parent += $drawParent
            $state.Joint += $drawJoint
            $state.Equity += $netIncome+$minority*$jointIncome+$transactionProceeds-$consolidatedDisbursement
            $capital = $fixedOperating+$state.Ppe+$state.Working-$state.Deferred
            $gap = $capital-$state.Parent-$state.Joint-$state.Equity
            if ([math]::Abs($gap) -gt 0.0000001d) { throw "Balance sheet: $($case.Id) P$year residual $gap" }
            $pvCash += $owner/$df
            [pscustomobject]@{
                Period=$year; End=$periodEnd; Sales=$sales; RealSales=$sales/$inflation; DailyBoe=$volume/0.365d
                EandP=$oilSales+$gasSales+0.45d*$merchant; Midstream=$feeRevenue+0.55d*$merchant
                EBIT=$ebit; Margin=$ebit/$sales; Sbc=$sbc; DA=$da-$minority*$jointDa; Capex=$capex-$minority*$jCapex
                WorkingInvestment=$deltaWorking*(1d-0.06d*$minority); Land=$land; NetBorrow=$drawParent+(1d-$minority)*$drawJoint
                Hedge=$hedge; CashTax=$taxPaid; BookNI=$netIncome; CashEarnings=$cashEarnings; DealProceeds=$transactionProceeds; Owner=$owner; PV=$owner/$df
                Ppe=$state.Ppe; Working=$working; DeferredTax=$state.Deferred; Capital=$capital; Equity=$state.Equity; Gap=$gap
                Parent=$state.Parent; Joint=$state.Joint; JointEBIT=($jointEbitda-$jointDa); LenderEbitda=$lenderEbitda
                NewLosses=$state.NewLosses
            }
        }
    )
    $last = $annual[-1]
    $terminalCommonEbit = ($last.EBIT-$minority*$last.JointEBIT)*(1d+$g)
    $terminalNopat = $terminalCommonEbit*(1d-$taxRate)
    $terminalInterest = $last.Parent*$parentRate+(1d-$minority)*$last.Joint*$jointRate
    $terminalNi = $terminalNopat-$terminalInterest*(1d-$taxRate)
    $terminalInvestment = $terminalNopat*$g/$r
    $terminalBorrow = $L*$terminalInvestment
    if ($NoNewBorrowing) { $terminalBorrow = 0d }
    $tv = ($terminalNi-$terminalInvestment+$terminalBorrow)/($r-$g)
    $raw = ($pvCash+$tv/$df+$excess)/$shares
    [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.Prob; Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$annual
        PV=$pvCash; TerminalNopat=$terminalNopat; TerminalNI=$terminalNi; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalNi-$terminalInvestment+$terminalBorrow; TerminalPV=$tv/$df
    }
}

$outcomes = @($cases | ForEach-Object { Rebuild $_ })
$jointResidual = (1d-$minority)*[math]::Max(0d,1560d-$initialJoint)
$recovery = 3300d+$jointResidual-$initialParent-170d
$thirdYearDf = (1d+$r)*(1d+$r)*(1d+$r)
$outcomes += [pscustomobject]@{Id='G'; Name='Credit Restructuring'; Probability=0.02d; Value=[math]::Max(0d,$recovery)/$thirdYearDf/$shares; Raw=$recovery/$thirdYearDf/$shares}
[decimal]$probSum = 0d
[decimal]$weighted = 0d
foreach ($outcome in $outcomes) {
    $probSum += $outcome.Probability
    $weighted += $outcome.Probability*[math]::Round($outcome.Value,2)
}
if ([math]::Abs($probSum-1d) -gt 0.000000001d) { throw 'Probability sum failed.' }
$report = [pscustomobject]@{Outcomes=$outcomes; Weighted=[math]::Round($weighted,2); Shares=$shares; Rate=$r; Growth=$g; L=$L; OpeningParent=$initialParent; OpeningJoint=$initialJoint; Excess=$excess}
if ($Objects) { $report; return }
$outcomes | Format-Table Id,Name,Probability,@{n='Raw';e={'{0:F4}' -f $_.Raw}},@{n='Value';e={'{0:F2}' -f $_.Value}}
'Weighted ${0:F2}; R {1:P2}; L {2:P6}; shares {3:F6} million' -f $report.Weighted,$r,$L,$shares

