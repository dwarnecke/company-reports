$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$rate = [double]($treasury + $erp)
$noteCoupon = 0.0
for ($i = 0; $i -lt $noteFaces.Count; $i++) { $noteCoupon += $noteFaces[$i] * $noteRates[$i] }
$minimumCash = $minDomesticCash + $minForeignOperatingCash
$foreignCashWithheld = $book.ForeignCash - $minForeignOperatingCash
$ltOpAssets = $book.Goodwill + $book.TradeName + $book.DTA + $book.OtherAssets - $book.EastonOther
$ltOpLiabilities = $book.DTL + $book.OtherLiabilities - $book.FinanceLeaseLong
$initialDebtBook = $book.Notes + $book.FinanceLeaseCurrent + $book.FinanceLeaseLong
$initialDebt = $book.NotesFace + $book.FinanceLeaseCurrent + $book.FinanceLeaseLong - $financeLeasePrincipalBeforeValuation
$octOperatingWC = $minimumCash + $book.AR + $book.Inv + $book.OtherCurrent - $book.AP - $book.Accruals + $book.FinanceLeaseCurrent - $book.TaxPayable
$latestIC = $octOperatingWC + $book.PPandE + $ltOpAssets - $ltOpLiabilities
$L = $initialDebtBook / $latestIC
$priorInvestedCapital = $minimumCash + $priorQ3.AR + $priorQ3.Inv + $priorQ3.OtherCurrent - $priorQ3.AP -
    ($priorQ3.Accrual - $book.FinanceLeaseCurrent) - $priorQ3.TaxPayable + $priorQ3.PPE + $book.Goodwill +
    $book.TradeName + $priorQ3.DTA + $priorQ3.Other - $priorQ3.EastonOther - $priorQ3.DTL -
    ($priorQ3.LTliab - $book.FinanceLeaseLong)
$ttmReturnOnNetCapital = $ttmUnderlyingEBIT * (1 - $operatingTax) / (($priorInvestedCapital + $latestIC) / 2)

$q4Fy25Total = ($fy25Q4 | Measure-Object -Sum).Sum
$q4Fy26Total = $q4Fy25Total * (1 + $q4SalesGrowth)
$q4Stores = $fy25Q4[0] * (1 + $q4StoreSalesGrowth)
$q4Direct = $fy25Q4[1] * (1 + $q4DirectGrowth)
$q4Fy26 = @($q4Stores,$q4Direct,($q4Fy26Total - $q4Stores - $q4Direct))
$fy26 = for ($i = 0; $i -lt 3; $i++) { $q4Fy26[$i] + $fy26Ytd[$i] }
$fy26Revenue = ($fy26 | Measure-Object -Sum).Sum
$period1Stub = for ($i = 0; $i -lt 3; $i++) { $q4Fy26[$i] * (1 - $q4SalesFractionsBeforeValuation[$i]) }
$stubRevenue = ($period1Stub | Measure-Object -Sum).Sum
$q4Days = ($fy26End - $asOfBalance).Days
$elapsedQ4 = ($valuationDate - $asOfBalance).Days / $q4Days
$fy27TailDayRate = ($fy26End - $valuationDate).Days / 364.0
$q4Cfo = $fy26CfoLessCapex + $fy26Capex - $ytdCfo
$elapsedCfo = $q4Cfo * $q4CfoFractionBeforeValuation
$q4Capex = $fy26Capex - $ytdCapex
$preValCapex = $q4Capex * $elapsedQ4
$preValDA = $fy26Q4DA * $elapsedQ4
$preValSbc = $q4Sbc * $elapsedQ4
$q4Ebit = $q4Fy26Total * ($q4GrossMargin - $q4SgaRate)
$preValEbit = $q4Ebit * $q4EbitFractionBeforeValuation
$preValInterest = ($noteCoupon + $financeLeaseRate * ($book.FinanceLeaseCurrent + $book.FinanceLeaseLong)) * ($valuationDate - $asOfBalance).Days / 365.0
$preValNetIncome = ($preValEbit - $preValInterest) * (1 - $q4Tax)
$preValNoncashAndProfit = $preValNetIncome + $preValDA + $preValSbc
$preValNoncashWorkingCapital = $preValNoncashAndProfit - $elapsedCfo
$openingWC = $octOperatingWC + $preValNoncashWorkingCapital
$openingPPE = $book.PPandE + $preValCapex - $preValDA
$dividendPaid = $q4DividendPerShare * $actualShareCount
$asOfCash = $book.Cash + $elapsedCfo - $preValCapex - $financeLeasePrincipalBeforeValuation - $dividendPaid - $assumedRepurchaseAfterOctober + $assetSalesAfterOctober
$excessCash = [math]::Max(0.0,$asOfCash - $minimumCash - $foreignCashWithheld)
$easton = $book.EastonSale * $eastonSaleRealization + $book.EastonOther * $eastonOtherRealization
$excessAssets = $excessCash + $easton - $guaranteePV
$openingEquity = $openingWC + $openingPPE + $ltOpAssets - $ltOpLiabilities - $initialDebt
$stubOperatingCost = $stubRevenue - ($q4Ebit - $preValEbit)
$q4ExpenseRatioTotal = ($q4ExpenseRatios | Measure-Object -Sum).Sum
$holidayTailCosts = for ($i=0; $i -lt 5; $i++) {
    $stubOperatingCost * $q4ExpenseRatios[$i] / $q4ExpenseRatioTotal
}
if ([math]::Abs(($holidayTailCosts | Measure-Object -Sum).Sum - $stubOperatingCost) -gt .000001) { throw 'Holiday costs do not tie to the fiscal stub.' }

function Get-RevenueAndExpenses($case) {
    $storeProductivity = $fy26[0] / $fy26StoreAverageSqFt
    $directSales = $fy26[1]
    for ($i = 0; $i -lt 10; $i++) {
        $space = $case.Space[$i]
        $storeProductivity *= (1 + $case.Traffic[$i]) * (1 + $case.Basket[$i])
        $directSales *= (1 + $case.Orders[$i]) * (1 + $case.DirectTicket[$i])
        $store = $space * $storeProductivity
        $intl = $case.IntDoors[$i] * $case.DoorNet[$i]
        $ulta = $case.UltaDoors[$i] * $case.UltaNet[$i]
        $amazon = $case.Amazon[$i]
        $wholesale = $ulta + $amazon
        $partner = $intl + $wholesale
        $sales = $store + $directSales + $partner
        $costInflation = [math]::Pow((1 + $wageGrowth),$i)
        $cogs = ($store + $directSales) * $case.RetailCogs[$i] +
            $intl * ((1 - $intlRoyaltyShare) * $intlProductCost + $intlRoyaltyShare * $royaltyServiceCost) +
            $wholesale * $wholesaleCogsRate
        $depreciation = $sales * $case.DA[$i]
        $capex = $sales * $case.Capex[$i]
        $buying = $space * $buyFixedPerSqFt * $costInflation + $sales * $buyVariableRate + $directSales * $buyDirectRate + $depreciation * $buyDepShare
        $selling = $space * $sellFixedPerSqFt * $costInflation + $store * $case.StoreSell[$i] + $directSales * $sellDirectRate + $partner * $sellPartnerRate
        $marketing = $sales * $case.Marketing[$i]
        $sbc = $sales * $sbcRate
        $ga = $gaFixed * $costInflation * $case.Central[$i] + $sales * $gaVariableRate + $sbc + $case.Transition[$i]
        if ($i -eq 0) {
            $removedStore = $store * $fy27Q4ChannelShares[0] * (1-$q4SalesFractionsBeforeValuation[0])
            $removedDirect = $directSales * $fy27Q4ChannelShares[1] * (1-$q4SalesFractionsBeforeValuation[1])
            $removedPartner = $partner * $fy27Q4ChannelShares[2] * (1-$q4SalesFractionsBeforeValuation[2])
            $removedSales = $removedStore + $removedDirect + $removedPartner
            $fy27EarlyRevenue = $sales - $removedSales
            $fy27FullRevenue = $sales
            $fy27EarlyEbit = 0
            $fy27Costs = @($cogs,$buying,$selling,$marketing,$ga)
            $p1Costs = for ($k=0; $k -lt 5; $k++) {
                $fy27Costs[$k] * (1 - $removedSales / $sales * $fy27Q4ExpenseMultipliers[$k]) + $holidayTailCosts[$k]
            }
            $fy27EarlyEbit = $fy27EarlyRevenue - (($p1Costs | Measure-Object -Sum).Sum - ($holidayTailCosts | Measure-Object -Sum).Sum)
            $partnerP1 = $partner - $removedPartner + $period1Stub[2]
            $wholesale *= $partnerP1 / $partner
            $ulta *= $partnerP1 / $partner
            $amazon *= $partnerP1 / $partner
            $intl = $partnerP1 - $wholesale
            $partner = $partnerP1
            $store += $period1Stub[0] - $removedStore
            $directInPeriod = $directSales - $removedDirect + $period1Stub[1]
            $sales = $store + $directInPeriod + $partner
            $cogs,$buying,$selling,$marketing,$ga = $p1Costs
            $capex = $capex * (1 - $fy27TailDayRate) + $q4Capex - $preValCapex
            $depreciation = $depreciation * (1 - $fy27TailDayRate) + $fy26Q4DA - $preValDA
            $sbc = $sbc * (1 - $fy27TailDayRate) + $q4Sbc - $preValSbc
        } else {
            $directInPeriod = $directSales
            $fy27EarlyRevenue = $null
            $fy27FullRevenue = $null
            $fy27EarlyEbit = $null
        }
        [pscustomobject]@{ Period=($i+1); Revenue=$sales; Store=$store; Direct=$directInPeriod; Intl=$intl
            Ulta=$ulta; Amazon=$amazon; Partner=$partner; Space=$space; Productivity=$storeProductivity
            COGS=$cogs; Buy=$buying; Sell=$selling; Mkt=$marketing; GA=$ga; SBC=$sbc
            EBIT=($sales-$cogs-$buying-$selling-$marketing-$ga); Capex=$capex; DA=$depreciation
            FYEarly=$fy27EarlyRevenue; FYFull=$fy27FullRevenue; FYEarlyEBIT=$fy27EarlyEbit }
    }
}

function Get-OutcomeValue($id,$discount,$borrowShare,$holdPeak) {
    $case = $cases[$id]
    $opRows = @(Get-RevenueAndExpenses $case)
    $peak = $opRows | Sort-Object -Property @{Expression={-($_.EBIT/$_.Revenue)}},Period | Select-Object -First 1
    $peakIdx = $peak.Period - 1
    $wcRatiosIdx = $null
    $previousWC = $openingWC
    $ppe = $openingPPE
    $equity = $openingEquity
    $debt = $initialDebt
    $interestCarry = 0.0
    $nolCarry = 0.0
    $pvPeriods = 0.0
    $revenuePrior = $fy26Revenue
    $priorSpace = $fy26StoreAverageSqFt
    $baseTax = if ($id -eq 'B') { $intlTax } else { $operatingTax }
    $terminalReturn = if ($case.R -gt 0) { $case.R } else { $discount }

    $rows = for ($i = 0; $i -lt 10; $i++) {
        $op = $opRows[$i]
        $sales = $op.Revenue
        $p = $i+1
        $ebit = $op.EBIT
        $capex = $op.Capex
        $da = $op.DA
        $wcIdx = $i
        $minOpCash = $minimumCash * [math]::Pow(1+$cashReserveGrowth,$p)
        if ($holdPeak) {
            $ebit = $sales * $peak.EBIT / $peak.Revenue
            $capex = $sales * $peak.Capex / $peak.Revenue
            $da = $sales * $peak.DA / $peak.Revenue
            $wcIdx = $peakIdx
            $minOpCash = $sales * $minimumCash * [math]::Pow(1+$cashReserveGrowth,$peak.Period) / $peak.Revenue
        }
        $ar = $sales * $case.AR[$wcIdx]
        $inventory = $sales * $case.Inv[$wcIdx]
        $otherCurrent = $sales * $oaCurrentRate
        $ap = $inventory * $case.AP[$wcIdx]
        $accrued = $sales * $case.Accrued[$wcIdx]
        $assetsCurrent = $minOpCash + $ar + $inventory + $otherCurrent
        $operatingWC = $assetsCurrent - $ap - $accrued
        $wcInvestment = $operatingWC - $previousWC
        $netInvestment = $capex - $da + $wcInvestment
        $squareFeetAdded = [math]::Max(0.0,$op.Space-$priorSpace)
        $digitalCapex = [math]::Min($op.Direct*$digitalCapexToDirect,$capex*.20)
        $storeCapex = [math]::Min($capex-$digitalCapex,
            ($op.Space*$storeMaintenancePerSqFt + $squareFeetAdded*$storeIncrementalSpaceCost) * [math]::Pow(1+$wageGrowth,$i))
        $sharedCapex = $capex - $storeCapex - $digitalCapex
        $openingDebt = $debt
        $interest = $openingDebt * $case.Credit[$i] + $financingFeePerYear
        $ebt = $ebit - $interest

        # Section 163(j) proxy. Apply the interest limit to domestic EBITDA.
        $interestCapacity = [math]::Max(0.0,($ebit + $da) * $usEarningsShare * $interestLimit)
        $excessInterest = [math]::Max(0.0,$interest - $interestCapacity)
        $usedInterest = [math]::Min($interestCarry,[math]::Max(0.0,$interestCapacity - $interest))
        $interestCarry += $excessInterest - $usedInterest
        $federalBase = $ebt + $excessInterest - $usedInterest
        $usedNol = [math]::Min($nolCarry,[math]::Max(0.0,$federalBase) * $lossUseLimit)
        $nolCarry += [math]::Max(0.0,-$federalBase) - $usedNol
        $complementaryTax = [math]::Max(0.0,$ebt) * ($baseTax - $federalRate)
        $tax = [math]::Max(0.0,([math]::Max(0.0,$federalBase - $usedNol) * $federalRate + $complementaryTax - $openingTaxShields[$i]))
        $netIncome = $ebt - $tax - $noncontrollingAnnual
        $desiredBorrowing = $borrowShare * $netInvestment
        # A term refinancing rolls existing principal. Incremental borrowing is limited to observed undrawn liquidity/eligible asset proxy.
        $assetBackedRoom = [math]::Max(0.0,[math]::Min($newBorrowingMax,$inventory * $inventoryAdvanceEstimate + $ar * $receivableAdvanceEstimate) - $fixedChargeCashReserve)
        $netBorrowing = [math]::Max(-$openingDebt,[math]::Min($desiredBorrowing,$assetBackedRoom))
        $debt += $netBorrowing
        $cashFlow = $netIncome - $netInvestment + $netBorrowing
        $ppe += $capex - $da
        $equity += $netIncome - $cashFlow
        $assetsOperating = $assetsCurrent + $ppe + $ltOpAssets
        $liabOperating = $ap + $accrued + $ltOpLiabilities
        $balanceCheck = $assetsOperating - $liabOperating - $debt - $equity
        if ([math]::Abs($balanceCheck) -gt .000001) { throw "Year $p does not balance for $id." }
        if ($ppe -le 0 -or $debt -lt 0) { throw "Unusable PP&E or debt for $id period $p." }
        $pv = $cashFlow / [math]::Pow(1 + $discount,$p)
        $pvPeriods += $pv
        [pscustomobject]@{
            Period=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue=$sales; Growth=($sales/$revenuePrior-1); Store=$op.Store; Direct=$op.Direct; Intl=$op.Intl; Ulta=$op.Ulta; Amazon=$op.Amazon; Partner=$op.Partner
            Space=$op.Space; Productivity=$op.Productivity; COGS=$op.COGS; Buy=$op.Buy; Sell=$op.Sell; Mkt=$op.Mkt; GA=$op.GA; SBC=$op.SBC; EBIT=$ebit; Margin=($ebit/$sales)
            DA=$da; Capex=$capex; StoreCapex=$storeCapex; DigitalCapex=$digitalCapex; SharedCapex=$sharedCapex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Borrow=$netBorrowing; OCF=$cashFlow; PV=$pv; Debt=$debt; WC=$operatingWC; OperatingCash=$minOpCash; AR=$ar; Inv=$inventory
            OtherCurrent=$otherCurrent; AP=$ap; Accrued=$accrued; PPE=$ppe; OtherOperatingAssets=$ltOpAssets; OtherOperatingLiabilities=$ltOpLiabilities
            OpAssets=$assetsOperating; OpLiab=$liabOperating; Equity=$equity; Coverage=($ebit/$interest); InterestCarry=$interestCarry; Nol=$nolCarry
            FYEarly=$op.FYEarly; FYFull=$op.FYFull; FYEarlyEBIT=$op.FYEarlyEBIT; ABLRoom=$assetBackedRoom; BalanceCheck=$balanceCheck }
        $previousWC = $operatingWC
        $revenuePrior = $sales
        $priorSpace = $op.Space
    }
    $last = $rows[-1]
    $termSales = $last.Revenue * (1 + $g)
    $termEBIT = $termSales * $last.Margin
    $termNopat = $termEBIT * (1 - $baseTax)
    $termDA = $last.DA * (1 + $g)
    $termInterest = $last.Debt * $case.Credit[-1] + $financingFeePerYear
    $termTax = [math]::Max(0.0,($termEBIT-$termInterest) * $baseTax)
    $termIncome = $termEBIT - $termInterest - $termTax - $noncontrollingAnnual
    $termInvestment = ($g / $terminalReturn) * $termNopat
    $termWC = $last.WC * $g
    $termCapex = $termDA + $termInvestment - $termWC
    $termBorrow = $borrowShare * $termInvestment
    $termOCF = $termIncome - $termInvestment + $termBorrow
    $terminal = $termOCF / ($discount - $g)
    $pvTerminal = $terminal / [math]::Pow(1+$discount,10)
    $unfloored = $pvPeriods + $pvTerminal + $excessAssets
    return [pscustomobject]@{
        ID=$id; Rows=$rows; Peak=$peak.Period; TerminalR=$terminalReturn; ReinvestRate=($g/$terminalReturn)
        TermRevenue=$termSales; TermEBIT=$termEBIT; TermNOPAT=$termNopat; TermInterest=$termInterest; TermTax=$termTax; TermNI=$termIncome
        TermDA=$termDA; TermWC=$termWC; TermCapex=$termCapex; TermInvestment=$termInvestment; TermBorrow=$termBorrow; TermOCF=$termOCF
        TV=$terminal; PVExplicit=$pvPeriods; PVTerminal=$pvTerminal; TotalUnfloored=$unfloored; Value=([math]::Max(0.0,$unfloored)/$shares) }
}

function Get-DistressValue($discount,$finance,$holdPeak) {
    $ebitda = $distress.EBITDA
    if ($holdPeak) { $ebitda = $distress.Revenue * ($distress.PeakEBIT + $distress.PeakDA) }
    $distributable = $ebitda * $distress.EVmultiple + $distress.Cash + $distress.Easton - $distress.CashLeakage
    $ablDraw = if ($finance) { $distress.Revolver } else { 0.0 }
    $seniorClaims = $ablDraw + $distress.DIPandAdmin + $distress.FinanceLeaseClaims + $distress.OtherPriority
    $subsequentClaims = $distress.NoteClaims + $distress.ExcessLeaseClaims
    $raw = $distributable - $seniorClaims - $subsequentClaims
    $discountFactor = [math]::Pow(1 + $discount,$distress.Period)
    return [pscustomobject]@{ ID='E'; EBITDA=$ebitda; Proceeds=$distributable; Priority=$seniorClaims; OtherClaims=$subsequentClaims
        EventUnfloored=$raw; TotalUnfloored=($raw/$discountFactor); Value=([math]::Max(0.0,$raw)/$discountFactor/$shares) }
}

$results = [ordered]@{}
$otherResults = [ordered]@{}
foreach ($id in $cases.Keys) {
    $results[$id] = Get-OutcomeValue $id $rate $L $false
    $otherResults[$id] = [pscustomobject]@{
        Low=(Get-OutcomeValue $id ($rate-.01) $L $false).Value; High=(Get-OutcomeValue $id ($rate+.01) $L $false).Value
        NoBorrow=(Get-OutcomeValue $id $rate 0 $false).Value; Peak=(Get-OutcomeValue $id $rate $L $true).Value }
}
$results.E = Get-DistressValue $rate $true $false
$otherResults.E = [pscustomobject]@{
    Low=(Get-DistressValue ($rate-.01) $true $false).Value; High=(Get-DistressValue ($rate+.01) $true $false).Value
    NoBorrow=(Get-DistressValue $rate $false $false).Value; Peak=(Get-DistressValue $rate $true $true).Value }
$weighted = 0.0
$probabilitySum = ($probabilities.Values | Measure-Object -Sum).Sum
if ([math]::Abs($probabilitySum-1) -gt .00000001) { throw 'Outcome probabilities do not sum to 1.' }
foreach ($id in $results.Keys) {
    $weighted += $results[$id].Value * $probabilities[$id]
    if ($id -eq 'E') { continue }
    $series = $results[$id].Rows
    if ([math]::Abs($series[9].Growth-$g) -gt .021) { Write-Warning "$id terminal growth differs more than two points from g." }
    foreach ($idx in @(4,9)) {
        $target = $researchSize[$id][[int]($idx -eq 9)]
        if ([math]::Abs($series[$idx].Revenue/$target-1) -gt .25) { throw "$id period $($idx+1) differs by over 25 percent from research size." }
    }
}

$bridge = [pscustomobject]@{
    R=$rate; Treasury=$treasury; ERP=$erp; Growth=$g; Shares=$shares; L=$L; BookIC=$latestIC; BookDebt=$initialDebtBook
    ForecastDebt=$initialDebt; FY26Sales=$fy26Revenue; Q4Sales=$q4Fy26Total; Q4Ebit=$q4Ebit
    Q4Cfo=$q4Cfo; PreCFO=$elapsedCfo; PreCapex=$preValCapex; PreDA=$preValDA; PreSbc=$preValSbc; PreEbit=$preValEbit; PreInterest=$preValInterest
    PreNetIncome=$preValNetIncome; PreWCInvestment=$preValNoncashWorkingCapital; Dividend=$dividendPaid; Cash=$asOfCash
    OctWC=$octOperatingWC; OpeningWC=$openingWC; OpeningPPE=$openingPPE; OpeningEquity=$openingEquity
    OperatingCash=$minimumCash; ForeignWithheld=$foreignCashWithheld; ExcessCash=$excessCash
    Easton=$easton; ExcessAssets=$excessAssets; StubSales=$stubRevenue; StubEBIT=($q4Ebit-$preValEbit);
    OperatingOtherAssets=$ltOpAssets; OperatingOtherLiab=$ltOpLiabilities; FY26Intl=$fy26CombinedInternational; PriorIC=$priorInvestedCapital; TtmROIC=$ttmReturnOnNetCapital; WeightedValue=$weighted
}

if ($MyInvocation.InvocationName -ne '.') {
    $bridge | Format-List
    foreach ($id in $results.Keys) {
        if ($id -ne 'E') {
            $results[$id].Rows | Format-Table Period,Revenue,Store,Direct,Intl,Ulta,Amazon,Margin,EBIT,NetIncome,Capex,DA,WCInvestment,Borrow,OCF,PV -AutoSize
        }
        $results[$id] | Select-Object * -ExcludeProperty Rows | Format-List
        $otherResults[$id] | Format-List
    }
}
