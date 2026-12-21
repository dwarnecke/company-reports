$ErrorActionPreference = 'Stop'
# Use only the earlier driver's input file. No calculated revenue, cash flow or value schedules are used.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$baseRate = [double]($treasury + $erp)
$fixes = @('DebtRoll','TerminalTax','MarginalReturn','Calendar')
$fy27End = [datetime]'2028-01-29'
$p1End = $valuationDate.AddYears(1)
$stableYears = 550
$saleMultiple = 7.75
$saleCostFraction = 0.015
$salePeriod = 2
$saleProbability = 0.05
$openingCapexDays = ($valuationDate - $asOfBalance).Days
$quarterDays = ($fy26End - $asOfBalance).Days
$fy27Days = ($fy27End - $fy26End).Days
$quoted = [ordered]@{A=42.88;B=65.57;C=9.39;D=17.73;E=0.00}

# Company filings, earnings outlook and opening balance sheet.
$annual26 = @(
    $fy26Ytd[0]+$fy25Q4[0]*(1+$q4StoreSalesGrowth)
    $fy26Ytd[1]+$fy25Q4[1]*(1+$q4DirectGrowth)
    ($fy26Ytd | Measure-Object -Sum).Sum + ($fy25Q4 | Measure-Object -Sum).Sum*(1+$q4SalesGrowth)
)
$annual26[2] -= $annual26[0]+$annual26[1]
$q4Sales = ($fy25Q4 | Measure-Object -Sum).Sum*(1+$q4SalesGrowth)
$q4Profit = $q4Sales*($q4GrossMargin-$q4SgaRate)
$remaining26 = for($channel=0;$channel -lt 3;$channel++) {
    ($annual26[$channel]-$fy26Ytd[$channel])*(1-$q4SalesFractionsBeforeValuation[$channel])
}
$stubSales = ($remaining26 | Measure-Object -Sum).Sum
$stubEbit = $q4Profit*(1-$q4EbitFractionBeforeValuation)
$stubCost = $stubSales-$stubEbit
$spends = $fy26Capex-$ytdCapex
$elapsed = $openingCapexDays/$quarterDays
$oldCapex = $spends*$elapsed
$oldDep = $fy26Q4DA*$elapsed
$coupon = 0.0
for($j=0;$j -lt $noteFaces.Count;$j++){ $coupon += $noteFaces[$j]*$noteRates[$j] }
$lease = $book.FinanceLeaseCurrent+$book.FinanceLeaseLong
$capDebt = $book.Notes+$lease
$opCash = $minDomesticCash+$minForeignOperatingCash
$foreignResidual = $book.ForeignCash-$minForeignOperatingCash
$octWC = $opCash+$book.AR+$book.Inv+$book.OtherCurrent-$book.AP-($book.Accruals-$book.FinanceLeaseCurrent)-$book.TaxPayable
$otherNet = $book.Goodwill+$book.TradeName+$book.DTA+$book.OtherAssets-$book.EastonOther-$book.DTL-($book.OtherLiabilities-$book.FinanceLeaseLong)
$invested = $octWC+$book.PPandE+$otherNet
$bookDebtShare = $capDebt/$invested
$preCfo = ($fy26CfoLessCapex+$fy26Capex-$ytdCfo)*$q4CfoFractionBeforeValuation
$preNI = ($q4Profit-$stubEbit-($coupon+$lease*$financeLeaseRate)*$openingCapexDays/365)*(1-$q4Tax)
$open = @{
    WC=$octWC+$preNI+$oldDep+$q4Sbc*$elapsed-$preCfo
    PPE=$book.PPandE+$oldCapex-$oldDep
    Debt=$book.NotesFace+$lease-$financeLeasePrincipalBeforeValuation
    Excess=$book.Cash+$preCfo-$oldCapex-$financeLeasePrincipalBeforeValuation-$q4DividendPerShare*$actualShareCount+
        $assetSalesAfterOctober-$assumedRepurchaseAfterOctober-$opCash-$foreignResidual+
        $book.EastonSale*$eastonSaleRealization+$book.EastonOther*$eastonOtherRealization-$guaranteePV
}

function Get-DriverProjection($inputCase,[bool]$calendar) {
    $pStore = $annual26[0]/$fy26StoreAverageSqFt
    $direct = $annual26[1]
    $expenseWeight = ($q4ExpenseRatios | Measure-Object -Sum).Sum
    for($j=0;$j -lt 10;$j++){
        $vStore = $inputCase.Space[$j]
        $pStore = $pStore*(1+$inputCase.Traffic[$j])*(1+$inputCase.Basket[$j])
        $direct *= (1+$inputCase.Orders[$j])*(1+$inputCase.DirectTicket[$j])
        $international = $inputCase.IntDoors[$j]*$inputCase.DoorNet[$j]
        $ulta = $inputCase.UltaDoors[$j]*$inputCase.UltaNet[$j]
        $amazon = $inputCase.Amazon[$j]
        $partner = $international+$ulta+$amazon
        $stores = $vStore*$pStore
        $grossSales = $stores+$direct+$partner
        $infl = [math]::Pow(1+$wageGrowth,$j)
        $fullDA = $grossSales*$inputCase.DA[$j]
        $cost = @(
            $inputCase.RetailCogs[$j]*($stores+$direct)+$international*((1-$intlRoyaltyShare)*$intlProductCost+$intlRoyaltyShare*$royaltyServiceCost)+($ulta+$amazon)*$wholesaleCogsRate
            $buyFixedPerSqFt*$vStore*$infl+$buyVariableRate*$grossSales+$buyDirectRate*$direct+$buyDepShare*$fullDA
            $sellFixedPerSqFt*$vStore*$infl+$inputCase.StoreSell[$j]*$stores+$sellDirectRate*$direct+$sellPartnerRate*$partner
            $grossSales*$inputCase.Marketing[$j]
            $gaFixed*$infl*$inputCase.Central[$j]+$grossSales*($gaVariableRate+$sbcRate)+$inputCase.Transition[$j]
        )
        $pRevenue = $grossSales
        $capex = $grossSales*$inputCase.Capex[$j]
        $da = $fullDA
        $fyEarly = $null; $earlyEbit = $null
        if($j -eq 0){
            $channelSales = @($stores,$direct,$partner)
            $late = 0.0
            for($k=0;$k -lt 3;$k++){
                $late += $channelSales[$k]*$fy27Q4ChannelShares[$k]*(1-$q4SalesFractionsBeforeValuation[$k])
            }
            $fyEarly = $grossSales-$late
            $pRevenue = $fyEarly+$stubSales
            for($k=0;$k -lt $cost.Count;$k++){
                $cost[$k] *= 1-$late/$grossSales*$fy27Q4ExpenseMultipliers[$k]
            }
            $earlyEbit = $fyEarly-($cost | Measure-Object -Sum).Sum
            for($k=0;$k -lt $cost.Count;$k++){
                $cost[$k] += $stubCost*$q4ExpenseRatios[$k]/$expenseWeight
            }
            if($calendar){ $tail = ($fy27End-$p1End).Days/[double]$fy27Days } else { $tail = ($fy26End-$valuationDate).Days/364.0 }
            $capex = $capex*(1-$tail)+$spends-$oldCapex
            $da = $da*(1-$tail)+$fy26Q4DA-$oldDep
        }
        [pscustomobject]@{Index=$j; Year=$j+1; Sales=$pRevenue; Ebit=$pRevenue-($cost|Measure-Object -Sum).Sum; Costs=$cost
            Capex=$capex; DA=$da; FullFiscalSales=$grossSales; FYearly=$fyEarly; EarlyEbit=$earlyEbit}
    }
}

function Get-FederalAndOtherTax($ebit,$da,$interest,$taxRate,$legacyCredit,$carry) {
    $deductionLimit = [math]::Max(0.0,($ebit+$da)*$usEarningsShare*$interestLimit)
    $denied = [math]::Max(0.0,$interest-$deductionLimit)
    $released = [math]::Min($carry.Interest,[math]::Max(0.0,$deductionLimit-$interest))
    $carry.Interest += $denied-$released
    $preTax = $ebit-$interest
    $federalEarnings = $preTax+$denied-$released
    $used = [math]::Min($carry.Loss,$lossUseLimit*[math]::Max(0.0,$federalEarnings))
    $carry.Loss += [math]::Max(0.0,-$federalEarnings)-$used
    $fed = $federalRate*[math]::Max(0.0,$federalEarnings-$used)
    $other = [math]::Max(0.0,$preTax)*($taxRate-$federalRate)
    return [math]::Max(0.0,$fed+$other-$legacyCredit)
}

function Measure-Concern($id,$discount,$capitalShare,[bool]$atPeak,$apply,[int]$peakHorizon=10) {
    $inputCase = $cases[$id]
    $drivers = @(Get-DriverProjection $inputCase ($apply -contains 'Calendar'))
    $peakIndex = 0
    for($j=1;$j -lt $peakHorizon;$j++){
        if($drivers[$j].Ebit/$drivers[$j].Sales -gt $drivers[$peakIndex].Ebit/$drivers[$peakIndex].Sales){$peakIndex=$j}
    }
    $peak = $drivers[$peakIndex]
    $debt = $open.Debt
    $wc = $open.WC
    $ppe = $open.PPE
    $eq = $wc+$ppe+$otherNet-$debt
    $carry = @{Interest=0.0;Loss=0.0}
    $taxRate = if($id -eq 'B'){ $intlTax } else { $operatingTax }
    $annual = for($j=0;$j -lt 10;$j++){
        $d = $drivers[$j]
        $s = $d.Sales
        $idx = $j
        $requiredCash = $opCash*[math]::Pow(1+$cashReserveGrowth,$j+1)
        $ebit = $d.Ebit
        $da = $d.DA
        $capex = $d.Capex
        if($atPeak){
            $idx = $peakIndex
            $scaler = $s/$peak.Sales
            $requiredCash = $opCash*[math]::Pow(1+$cashReserveGrowth,$peakIndex+1)*$scaler
            $ebit = $peak.Ebit*$scaler
            $da = $peak.DA*$scaler
            $capex = $peak.Capex*$scaler
        }
        $ar = $s*$inputCase.AR[$idx]
        $inv = $s*$inputCase.Inv[$idx]
        $endWC = $requiredCash+$ar+$inv+$s*($oaCurrentRate-$inputCase.Accrued[$idx])-$inv*$inputCase.AP[$idx]
        $changeWC = $endWC-$wc
        $reinvestment = $capex-$da+$changeWC
        $allowed = [math]::Max(0.0,[math]::Min($newBorrowingMax,$inv*$inventoryAdvanceEstimate+$ar*$receivableAdvanceEstimate)-$fixedChargeCashReserve)
        $netBorrow = [math]::Max(-$debt,[math]::Min($allowed,$capitalShare*$reinvestment))
        $expense = $debt*$inputCase.Credit[$j]+$financingFeePerYear
        $cashTax = Get-FederalAndOtherTax $ebit $da $expense $taxRate $openingTaxShields[$j] $carry
        $income = $ebit-$expense-$cashTax-$noncontrollingAnnual
        $owners = $income-$reinvestment+$netBorrow
        $debt += $netBorrow
        $ppe += $capex-$da
        $eq += $income-$owners
        $wc = $endWC
        if([math]::Abs($wc+$ppe+$otherNet-$debt-$eq) -gt 0.000001){throw "Balance failure $id P$($j+1)"}
        [pscustomobject]@{P=$j+1; Revenue=$s; Classes=$d.Costs; EBIT=$ebit; Margin=$ebit/$s
            Interest=$expense; Tax=$cashTax; NI=$income; Capex=$capex; DA=$da; ChangeWC=$changeWC; WC=$wc
            NetInvestment=$reinvestment; Borrow=$netBorrow; Equity=$eq; PPE=$ppe; Debt=$debt
            FCFE=$owners; PV=$owners/[math]::Pow(1+$discount,$j+1); Fiscal=$d.FullFiscalSales
            FYearly=$d.FYearly; EarlyEBIT=$d.EarlyEBIT}
    }
    $last = $annual[9]
    $rNew = if($inputCase.R -eq 0 -or $apply -contains 'MarginalReturn'){$discount}else{$inputCase.R}
    $normEbit = $last.EBIT*(1+$g)
    $normDA = $last.DA*(1+$g)
    $normNopat = $normEbit*(1-$taxRate)
    $normInvestment = $normNopat*$g/$rNew
    $normBorrow = $capitalShare*$normInvestment
    $normWC = $last.WC*$g
    $normCapex = $normDA+$normInvestment-$normWC
    $kDebt = $inputCase.Credit[9]
    $termDebt = $last.Debt
    $fixedFees = $financingFeePerYear
    $minority = $noncontrollingAnnual
    $termYear = $null
    $termValue = 0.0
    for($j=1;$j -le $stableYears;$j++){
        $f = [math]::Pow(1+$g,$j-1)
        $int = $termDebt*$kDebt+$fixedFees*$f
        $normalizedTax = if($apply -contains 'TerminalTax'){
            Get-FederalAndOtherTax ($normEbit*$f) ($normDA*$f) $int $taxRate 0 $carry
        }else{
            [math]::Max(0.0,$normEbit*$f-$int)*$taxRate
        }
        $net = $normEbit*$f-$int-$normalizedTax-$minority*$f
        $flow = $net+($normBorrow-$normInvestment)*$f
        if($j -eq 1){
            $termYear = @{ Revenue=$last.Revenue*(1+$g); EBIT=$normEbit; NOPAT=$normNopat; DA=$normDA; Capex=$normCapex
                ChangeWC=$normWC; Interest=$int; Tax=$normalizedTax; NI=$net; NetInvestment=$normInvestment; Borrow=$normBorrow; FCFE=$flow }
        }
        if($apply -notcontains 'DebtRoll'){
            $termValue = $flow/($discount-$g)
            break
        }
        $termValue += $flow/[math]::Pow(1+$discount,$j)
        $termDebt += $normBorrow*$f
    }
    $pvExplicit = ($annual|Measure-Object PV -Sum).Sum
    $terminalPV = $termValue/[math]::Pow(1+$discount,10)
    $aggregate = $pvExplicit+$terminalPV+$open.Excess
    return [pscustomobject]@{ID=$id; Value=[math]::Max(0.0,$aggregate)/$shares; Unfloored=$aggregate; Rows=$annual
        Terminal=$termYear; TerminalValue=$termValue; TerminalPV=$terminalPV; PVExplicit=$pvExplicit
        Peak=$peakIndex+1; R=$rNew; DebtGrowth=$normBorrow/$last.Debt}
}

function Measure-Distress($discount,[bool]$funded,[bool]$peak){
    $saleProfit = if($peak){$distress.Revenue*($distress.PeakEBIT+$distress.PeakDA)}else{$distress.EBITDA}
    $sale = $saleProfit*$distress.EVmultiple+$distress.Cash+$distress.Easton-$distress.CashLeakage
    $obligations = $distress.DIPandAdmin+$distress.ExcessLeaseClaims+$distress.FinanceLeaseClaims+$distress.NoteClaims+$distress.OtherPriority
    if($funded){$obligations += $distress.Revolver}
    $residual = ($sale-$obligations)/[math]::Pow(1+$discount,$distress.Period)
    [pscustomobject]@{ID='E';Value=[math]::Max(0.0,$residual)/$shares;Unfloored=$residual; Sale=$sale; Claims=$obligations}
}

function Measure-StrategicSale($discount,$capitalShare,[bool]$peak){
    $preClose = Measure-Concern 'A' $discount $capitalShare $peak @('Calendar') $salePeriod
    $rows = @($preClose.Rows | Select-Object -First $salePeriod)
    $last = $rows[-1]
    $ebitda = $last.EBIT+$last.DA
    $ev = $saleMultiple*$ebitda
    $fees = $ev*$saleCostFraction
    $saleEquity = [math]::Max(0.0,$ev-$fees-$last.Debt)
    $pvSale = $saleEquity/[math]::Pow(1+$discount,$salePeriod)
    $pvFlows = ($rows | Measure-Object PV -Sum).Sum
    [pscustomobject]@{ID='F';Value=($pvSale+$pvFlows+$open.Excess)/$shares;Rows=$rows; EBITDA=$ebitda;
        EV=$ev;Fees=$fees;SaleEquity=$saleEquity;PVSale=$pvSale;PreSalePV=$pvFlows;Debt=$last.Debt;Peak=$preClose.Peak}
}

function Measure-Run($apply){
    $runs = [ordered]@{}
    foreach($id in $cases.Keys){ $runs[$id] = Measure-Concern $id $baseRate $bookDebtShare $false $apply }
    $runs.E = Measure-Distress $baseRate $true $false
    return $runs
}
function Get-PrintedWeight($runs){
    $sum = [decimal]0
    foreach($id in $runs.Keys){$sum += [decimal]$probabilities[$id]*[decimal][math]::Round($runs[$id].Value,2)}
    return $sum
}

$reproduction = Measure-Run @()
foreach($id in $quoted.Keys){ if([math]::Round($reproduction[$id].Value,2) -ne $quoted[$id]){throw "Independent reproduction mismatch for $id."} }

$steps = [ordered]@{}
$previous = $reproduction
$runningFixes = @()
foreach($fix in $fixes){
    $runningFixes += $fix
    $result = Measure-Run $runningFixes
    $steps[$fix] = @{Before=$previous; After=$result; ExactEffect=(Get-PrintedWeight $result)-(Get-PrintedWeight $previous)}
    $previous = $result
}
$final = $previous
$priorProbabilities = [ordered]@{}
foreach($id in $probabilities.Keys){$priorProbabilities[$id]=$probabilities[$id]}
$beforeDeal = Get-PrintedWeight $final
$probabilities.A -= $saleProbability
$probabilities.F = $saleProbability
$names.F = 'Strategic Sale'
$final.F = Measure-StrategicSale $baseRate $bookDebtShare $false
$dealEffect = (Get-PrintedWeight $final)-$beforeDeal

$sens = [ordered]@{}
foreach($id in $cases.Keys){
    $sens[$id] = [pscustomobject]@{ID=$id
        Low=(Measure-Concern $id ($baseRate-.01) $bookDebtShare $false $fixes).Value
        High=(Measure-Concern $id ($baseRate+.01) $bookDebtShare $false $fixes).Value
        NoBorrow=(Measure-Concern $id $baseRate 0 $false $fixes).Value
        Peak=(Measure-Concern $id $baseRate $bookDebtShare $true $fixes).Value}
}
$sens.E = [pscustomobject]@{ID='E';Low=(Measure-Distress ($baseRate-.01) $true $false).Value
    High=(Measure-Distress ($baseRate+.01) $true $false).Value; NoBorrow=(Measure-Distress $baseRate $false $false).Value
    Peak=(Measure-Distress $baseRate $true $true).Value}
$sens.F = [pscustomobject]@{ID='F';Low=(Measure-StrategicSale ($baseRate-.01) $bookDebtShare $false).Value
    High=(Measure-StrategicSale ($baseRate+.01) $bookDebtShare $false).Value; NoBorrow=(Measure-StrategicSale $baseRate 0 $false).Value
    Peak=(Measure-StrategicSale $baseRate $bookDebtShare $true).Value}

$probs = [decimal]0
foreach($id in $probabilities.Keys){$probs += [decimal]$probabilities[$id]}
if($probs -ne [decimal]1){throw 'Probability sum is different from one.'}
$printedTotal = [math]::Round((Get-PrintedWeight $final),2)
if ($MyInvocation.InvocationName -ne '.') {
    [pscustomobject]@{OpeningCashExcess=$open.Excess; InvestedCapital=$invested; DebtShare=$bookDebtShare; StubRevenue=$stubSales; StubEbit=$stubEbit
        FY2027ExcludedDays=($fy27End-$p1End).Days; OriginalExcludedDays=($fy26End-$valuationDate).Days; FairValue=$printedTotal} | Format-List
    foreach($id in $final.Keys){
       $o=$final[$id]
       [pscustomobject]@{ID=$id; RebuiltOriginal=$reproduction[$id].Value; Revised=$o.Value; RevisedR=$o.R
           TerminalPV=$o.TerminalPV; OriginalTerminalDebtGrowth=$reproduction[$id].DebtGrowth; RevisedTerminalDebtGrowth=$o.DebtGrowth} | Format-List
    }
    foreach($fix in $steps.Keys){ "$fix $($steps[$fix].ExactEffect)" }
    "StrategicSale $dealEffect"
    $sens.Values | Format-Table -AutoSize
}
