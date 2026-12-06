# Independent rebuild from Reddit filings and the stated Model assumptions.
# Input amounts are USD millions unless marked as a ratio, date or count.
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-11-30'
$rf = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$probability = [ordered]@{ A = ([decimal]'0.65'); B = ([decimal]'0.09'); C = ([decimal]'0.25'); D = ([decimal]'0.01') }
$basePublished = @{ A = ([decimal]'170.360700834698'); B = ([decimal]'88.499822058808'); C = ([decimal]'32.788093984921'); D = ([decimal]'0') }

# FY25 10-K, income and cash-flow statements and Note 3. Q3 2026 10-Q, same sections.
$filingHistory = @'
Period,Revenue,Ads,Other,Cost,RD,SM,GA,OperatingProfit,OtherIncome,Tax,Net,DA,SBC,Capex,ARCash,PrepaidCash,APCash,AccrualCash,CFO
FY25,2202.506,2062.480,140.026,194.216,783.145,503.863,279.298,441.984,86.706,-1.031,529.721,15.948,343.180,6.706,-241.356,-37.082,18.166,90.691,690.875
9M25,1476.899,1372.757,104.142,135.498,584.260,340.011,206.974,210.156,63.716,-4.246,278.118,11.797,258.002,3.542,-138.754,-23.424,26.940,33.963,424.068
9M26,2363.273,2233.291,129.982,202.362,702.053,556.760,225.884,676.214,75.398,11.519,740.093,12.728,300.594,3.453,-139.278,-26.020,44.964,14.611,937.926
'@ | ConvertFrom-Csv
$septCash = ([decimal]'1357.583')
$septSecurities = ([decimal]'1675.849')
$septReceivables = ([decimal]'730.083')
$septPrepaids = ([decimal]'93.009')
$septPayables = ([decimal]'110.246')
$septAccruals = ([decimal]'238.598')
$septPPE = ([decimal]'11.489')
$septIntangibles = ([decimal]'10.086')
$septLeaseAsset = ([decimal]'28.030')
$septGoodwill = ([decimal]'42.174')
$septOtherAsset = ([decimal]'13.726')
$septShortLease = ([decimal]'8.364')
$septLongLease = ([decimal]'23.045')
$septOtherLiability = ([decimal]'0.068')
$septDebt = ([decimal]'0')
$septClassA = ([decimal]'146964730')
$septClassB = ([decimal]'46151604')
$septOptions = ([decimal]'9611808')
$septUnissuedRSUs = ([decimal]'3564764')
$q3_2025 = @{ Revenue = ([decimal]'584.911'); EBIT = ([decimal]'138.542') }
$q3_2026 = @{ Revenue = ([decimal]'894.957'); EBIT = ([decimal]'261.586'); Ads = ([decimal]'846.996'); Other = ([decimal]'47.961') }
$priorCapital = @{
    FY24Assets = [decimal]'2336.595'; FY24Liabilities = [decimal]'205.846'; FY24Cash = [decimal]'1840.809'
    FY25Assets = [decimal]'3239.173'; FY25Liabilities = [decimal]'310.135'; FY25Cash = [decimal]'2476.811'
}
$fy24Sales = [decimal]'1300.205'
$fy24OperatingLoss = [decimal]'-560.568'
$ipoSbcCatchup = [decimal]'534.700'

$q4RevenueGuide = [decimal[]]@(1000, 1030)
$q4EbitdaGuide = [decimal[]]@(480, 510)
$q4License = ([decimal]'47')
$q4Direct = ([decimal]'2')
$q4SBC = ([decimal]'148')
$q4SBCTax = ([decimal]'8')
$q4DA = ([decimal]'4.5')
$q4NetInterestIncome = ([decimal]'27')
$q4Tax = ([decimal]'0.025')
$q4COR = ([decimal]'0.085')
$q4RD = ([decimal]'0.285')
$q4SM = ([decimal]'0.219')
$q4CapexRatio = ([decimal]'0.0025')
$octNovPart = ([decimal]'0.65')
$decemberShareFY27Onwards = ([decimal]'0.115')
$operatingCashRatio = ([decimal]'0.05')
$prepaidRatio = ([decimal]'0.030')
$payableRatio = ([decimal]'0.036')
$accrualRatio = ([decimal]'0.077')
$depreciationRate = ([decimal]'0.33')
$interestRate = ([decimal]'0.06')
$taxDomestic = ([decimal]'0.95')
$taxFederal = ([decimal]'0.21')
$taxState = ([decimal]'0.04')
$taxForeign = ([decimal]'0.24')
$deductionFederal = ([decimal]'0.80')
$deductionState = ([decimal]'0.50')
$creditUseRatio = ([decimal]'0.50')
$remainingTax = [decimal[]]@(1150, 425, 125, 35)
$originalForeignHoldback = ([decimal]'0.03')
$revolverMaturity = [datetime]'2030-07-01'
$facility = ([decimal]'500')
$liveLC = ([decimal]'5.7')
$unusedFee = ([decimal]'0.0015')
$lcParticipation = ([decimal]'0.0125')
$lcFronting = ([decimal]'0.00125')
$facilityDayBasis = ([decimal]'360')
# ICO penalty register and the Research stage's valuation-date GBP/USD input.
$icoPenaltyGBP = ([decimal]'14.4725')
$researchGbpUsd = ([decimal]'1.3071')
$scenario = @{
    A = @{ G = ([decimal]'.0325'); OriginalR = ([decimal]'.22'); Fade = 5 }
    B = @{ G = ([decimal]'.0275'); OriginalR = ([decimal]'.16'); Fade = 7 }
    C = @{ G = ([decimal]'.015'); OriginalR = ([decimal]'0'); Fade = 1 }
}
$assetRecovery = @{
    ExitYear = 4; Cash = ([decimal]'45'); RemainingAR = ([decimal]'.35'); Collection = ([decimal]'.60'); Equipment = ([decimal]'5')
    Platform = ([decimal]'150'); TradeStaffRent = ([decimal]'210'); CloudLegal = ([decimal]'170'); Administration = ([decimal]'30')
}
$driverGrid = @'
ID,P,Volume,Yield,License,Direct,COR,RD,SM,GA,SBC,Capex,Other,WC
A,1,9,19,145,8,8.8,28,23.3,9.4,13,0.26,0.08,16.2
A,2,11,13,148,9,8.7,26.5,22.6,9.1,12.5,0.29,0.08,16.1
A,3,10,10,150,10,8.6,25,21.7,8.8,12,0.32,0.08,16
A,4,8,8,153,11,8.5,23.8,20.7,8.5,11.5,0.34,0.08,15.8
A,5,6,6,157,12,8.5,23,20,8.2,11,0.36,0.08,15.6
A,6,5,5,161,13,8.6,23,20.2,8.3,10.75,0.36,0.08,15.4
A,7,4,4,165,14,8.7,23.2,20.5,8.4,10.5,0.35,0.08,15.2
A,8,3.5,3,169,15,8.8,23.4,20.8,8.5,10.25,0.35,0.08,15
A,9,3,2.5,173,16,8.9,23.6,21.1,8.6,10,0.35,0.08,14.8
A,10,2.5,1.5,177,17,9,23.8,21.5,8.7,10,0.35,0.08,14.7
B,1,-3,16,245,7,9.1,29.3,23.5,9.8,13.4,0.25,0.16,16.4
B,2,-4,9,385,7,9.3,28.8,23,9.9,13.2,0.30,0.16,16.5
B,3,-2,6,545,8,9.5,27.8,22.4,10,12.8,0.38,0.16,16.4
B,4,-1,4,735,8,9.6,26.8,21.7,10,12.4,0.43,0.16,16.2
B,5,0,3,920,9,9.6,26,21.1,10,12,0.48,0.16,16
B,6,0.5,2.5,1080,9,9.7,25.8,20.9,10,11.8,0.50,0.16,15.8
B,7,0.5,2,1210,10,9.8,25.7,20.8,10,11.5,0.50,0.16,15.6
B,8,0.5,1.75,1320,10,9.8,25.8,20.8,10,11.3,0.50,0.16,15.3
B,9,0.5,1.5,1410,11,9.9,26,20.9,10,11,0.50,0.16,15.1
B,10,0.5,1.5,1480,11,10,26.3,21,10,10.8,0.50,0.16,15
C,1,-8,9,85,7,10.2,30,24.5,10.8,13.8,0.24,0.05,17.3
C,2,-10,-3,65,6,12.5,33,26,11.8,14,0.22,0.05,18
C,3,-8,-3,55,6,14.4,35,26.5,12.5,14.2,0.20,0.05,18
C,4,-5,-1,50,6,15,33.5,25.8,12.5,13.8,0.19,0.025,17.7
C,5,-2,1,45,5,14.8,32.7,25.7,12.8,13.3,0.19,0,17.4
C,6,-1,1.5,43,5,14.3,32.5,25.7,13,12.8,0.19,0,17
C,7,0,1.5,42,5,13.8,32.3,25.8,13.1,12.3,0.19,0,16.7
C,8,0,1.5,42,5,13.5,32.2,26,13.2,12,0.19,0,16.4
C,9,0.25,1.5,43,5,13.3,32.1,26.1,13.3,11.8,0.19,0,16.1
C,10,0.25,1.5,44,5,13.2,32,26.2,13.4,11.6,0.19,0,16
'@ | ConvertFrom-Csv

# One discount factor is multiplied for each completed year.
$testFactor = ([decimal]'1')
foreach ($year in 1..2) { $testFactor *= ([decimal]'1') + ([decimal]'0.10') }
if (([decimal]'121') / $testFactor -ne ([decimal]'100')) { throw 'Known cash-flow test failed.' }
$r = $rf + $erp
$weightSum = ([decimal]'0')
foreach ($p in $probability.Values) { $weightSum += $p }
if ($r -ne ([decimal]'0.0934') -or $weightSum -ne ([decimal]'1')) { throw 'Discount-rate or probability check failed.' }

$ttm = @{}
$q4Prior = @{}
foreach ($field in $filingHistory[0].PSObject.Properties.Name) {
    if ($field -eq 'Period') { continue }
    $q4Prior[$field] = [decimal]$filingHistory[0].$field - [decimal]$filingHistory[1].$field
    $ttm[$field] = $q4Prior[$field] + [decimal]$filingHistory[2].$field
}
$priorQ4WC = -($q4Prior.ARCash + $q4Prior.PrepaidCash + $q4Prior.APCash + $q4Prior.AccrualCash)
$ttmWC = -($ttm.ARCash + $ttm.PrepaidCash + $ttm.APCash + $ttm.AccrualCash)
if ($ttm.Revenue -ne $ttm.Ads + $ttm.Other -or
    $ttm.OperatingProfit -ne $ttm.Revenue - $ttm.Cost - $ttm.RD - $ttm.SM - $ttm.GA -or
    $ttm.Net -ne $ttm.OperatingProfit + $ttm.OtherIncome - $ttm.Tax) {
    throw 'Rebuilt trailing financials do not reconcile.'
}

$shares = ($septClassA + $septClassB + $septOptions + $septUnissuedRSUs) / ([decimal]'1000000')
$fixedAssets = $septLeaseAsset + $septGoodwill + $septOtherAsset
$fixedLiabilities = $septShortLease + $septLongLease + $septOtherLiability
$existingWorkingCapital = $septReceivables + $septPrepaids - $septPayables - $septAccruals
$septCapital = $operatingCashRatio * $ttm.Revenue + $existingWorkingCapital + $septPPE + $septIntangibles +
    $fixedAssets - $fixedLiabilities
$L = $septDebt / $septCapital
$liquid = $septCash + $septSecurities
$q4Revenue = ($q4RevenueGuide[0] + $q4RevenueGuide[1]) / ([decimal]'2')
$q4EBIT = ($q4EbitdaGuide[0] + $q4EbitdaGuide[1]) / ([decimal]'2') - $q4SBC - $q4SBCTax - $q4DA
$q4GA = ([decimal]'1') - $q4EBIT / $q4Revenue - $q4COR - $q4RD - $q4SM
$q4Ad = $q4Revenue - $q4License - $q4Direct
$openingSales = $ttm.Revenue + $octNovPart * ($q4Revenue - $q4Prior.Revenue)
$openingEBIT = $ttm.OperatingProfit + $octNovPart * ($q4EBIT - $q4Prior.OperatingProfit)
$stubWC = $octNovPart * $priorQ4WC * $q4Revenue / $q4Prior.Revenue
$stubDeltaPPE = $octNovPart * ($q4Revenue * $q4CapexRatio - $q4DA)
$stubCash = $octNovPart * ($q4EBIT + $q4NetInterestIncome) * (([decimal]'1') - $q4Tax) - $stubWC - $stubDeltaPPE
$openingOpCash = $openingSales * $operatingCashRatio
$originalExcess = $liquid + $stubCash - $openingOpCash - $originalForeignHoldback * $liquid
$correctedExcess = $liquid + $stubCash - $openingOpCash
$openingNetProductive = $septPPE + $septIntangibles + $stubDeltaPPE
$openingTradeWC = $existingWorkingCapital + $stubWC
$initialEquity = $openingOpCash + $openingTradeWC + $openingNetProductive + $fixedAssets - $fixedLiabilities - $septDebt
$terminalTax = $taxDomestic * ($taxFederal + $taxState) + (([decimal]'1') - $taxDomestic) * $taxForeign
$capital24 = $priorCapital.FY24Assets - $priorCapital.FY24Liabilities - $priorCapital.FY24Cash + $fy24Sales * $operatingCashRatio
$capital25 = $priorCapital.FY25Assets - $priorCapital.FY25Liabilities - $priorCapital.FY25Cash +
    [decimal]$filingHistory[0].Revenue * $operatingCashRatio
$roic24 = ($fy24OperatingLoss + $ipoSbcCatchup) * (1 - $terminalTax) / $capital24
$roic25 = [decimal]$filingHistory[0].OperatingProfit * (1 - $terminalTax) / (($capital24 + $capital25) / 2)
$roicTtm = $ttm.OperatingProfit * (1 - $terminalTax) / $septCapital
$annualFees = ($facility - $liveLC) * $unusedFee + $liveLC * ($lcParticipation + $lcFronting)
$quarterGrowth = $q3_2026.Revenue / $q3_2025.Revenue - ([decimal]'1')
$quarterIncremental = ($q3_2026.EBIT - $q3_2025.EBIT) / ($q3_2026.Revenue - $q3_2025.Revenue)
$nineMonthIncremental = ([decimal]$filingHistory[2].OperatingProfit - [decimal]$filingHistory[1].OperatingProfit) /
    ([decimal]$filingHistory[2].Revenue - [decimal]$filingHistory[1].Revenue)

function Charge-Tax([decimal]$pretax, [decimal]$stateUse, [decimal[]]$pools) {
    if ($pretax -le ([decimal]'0')) { return ([decimal]'0') }

    $domestic = $pretax * $taxDomestic
    $federalUse = [Math]::Min($pools[0], $domestic * $deductionFederal)
    $stateUseAmount = [Math]::Min($pools[1], $domestic * $stateUse)
    $federalLiability = ($domestic - $federalUse) * $taxFederal
    $stateLiability = ($domestic - $stateUseAmount) * $taxState
    $federalCredit = [Math]::Min($pools[2], $federalLiability * $creditUseRatio)
    $stateCredit = [Math]::Min($pools[3], $stateLiability * $creditUseRatio)
    $pools[0] -= $federalUse
    $pools[1] -= $stateUseAmount
    $pools[2] -= $federalCredit
    $pools[3] -= $stateCredit
    return ($federalLiability + $stateLiability - $federalCredit - $stateCredit + ($pretax - $domestic) * $taxForeign)
}

function Measure-Outcome {
    param(
        [string]$Id, [decimal]$Rate,
        [switch]$Fees, [switch]$CorrectCash, [switch]$GateDataReturn,
        [switch]$FreezeRatios, [switch]$NoBorrow
    )
    $inputRows = @($driverGrid | Where-Object ID -eq $Id)
    $rowZero = [pscustomobject]@{ Ad = [decimal]$filingHistory[2].Ads + $q4Ad; License = $q4License; Direct = $q4Direct }
    $fiscal = [System.Collections.Generic.List[object]]::new()
    $fiscal.Add($rowZero)
    foreach ($line in $inputRows) {
        $adsFY = $fiscal[$fiscal.Count - 1].Ad * (([decimal]'1') + [decimal]$line.Volume / ([decimal]'100')) * (([decimal]'1') + [decimal]$line.Yield / ([decimal]'100'))
        $fiscal.Add([pscustomobject]@{ Ad = $adsFY; License = [decimal]$line.License; Direct = [decimal]$line.Direct })
    }
    $taxPools = [decimal[]]$remainingTax.Clone()
    $equity = $initialEquity
    $debt = $septDebt
    $capital = $equity + $debt
    $productive = $openingNetProductive
    $opCash = $openingOpCash
    $tradeWC = $openingTradeWC
    $lastSales = $openingSales
    $lastProfit = $openingEBIT
    $discount = ([decimal]'1')
    $pv = ([decimal]'0')
    $rows = [System.Collections.Generic.List[object]]::new()

    foreach ($p in 1..10) {
        $line = $inputRows[$p - 1]
        $previousWeight = $decemberShareFY27Onwards
        if ($p -eq 1) { $previousWeight = ([decimal]'1') - $octNovPart }
        $currentWeight = ([decimal]'1') - $decemberShareFY27Onwards
        $ad = $previousWeight * $fiscal[$p - 1].Ad + $currentWeight * $fiscal[$p].Ad
        if ($p -eq 1) {
            # P0 annual ad revenue is only the growth anchor. Only Q4 contributes December.
            $ad = $previousWeight * $q4Ad + $currentWeight * $fiscal[$p].Ad
        }
        $license = $previousWeight * $fiscal[$p - 1].License + $currentWeight * $fiscal[$p].License
        $direct = $previousWeight * $fiscal[$p - 1].Direct + $currentWeight * $fiscal[$p].Direct
        $sales = $ad + $license + $direct
        $amountForRates = $sales
        $decRevenue = ([decimal]'0')
        if ($p -eq 1) {
            $decRevenue = $q4Revenue * $previousWeight
            $amountForRates -= $decRevenue
        }
        $cost = $amountForRates * [decimal]$line.COR / ([decimal]'100') + $decRevenue * $q4COR
        $rd = $amountForRates * [decimal]$line.RD / ([decimal]'100') + $decRevenue * $q4RD
        $sm = $amountForRates * [decimal]$line.SM / ([decimal]'100') + $decRevenue * $q4SM
        $ga = $amountForRates * [decimal]$line.GA / ([decimal]'100') + $decRevenue * $q4GA
        $ebit = $sales - ($cost + $rd + $sm + $ga)
        $sbc = $amountForRates * [decimal]$line.SBC / ([decimal]'100')
        if ($p -eq 1) { $sbc += $q4SBC * $previousWeight }
        $capex = $amountForRates * [decimal]$line.Capex / ([decimal]'100') + $decRevenue * $q4CapexRatio
        $intangibles = $sales * [decimal]$line.Other / ([decimal]'100')
        $depreciation = $depreciationRate * ($productive + ($capex + $intangibles) / ([decimal]'2'))
        if ($p -eq 1) {
            $decCapex = $decRevenue * $q4CapexRatio
            $decDA = $q4DA * $previousWeight
            $openingJanuaryNet = $productive + $decCapex - $decDA
            $janDA = ($openingJanuaryNet + ($capex - $decCapex + $intangibles) / ([decimal]'2')) * $depreciationRate * ([decimal]'11') / ([decimal]'12')
            $depreciation = $decDA + $janDA
        }
        $targetWC = $sales * [decimal]$line.WC / ([decimal]'100')
        if ($FreezeRatios -and $p -gt $scenario[$Id].Fade) {
            $reference = $rows[$scenario[$Id].Fade - 1]
            $ebit = $sales * $reference.Margin
            $capex = $sales * $reference.Capex / $reference.Sales
            $depreciation = $sales * $reference.DA / $reference.Sales
            $targetWC = $sales * $reference.TradeWC / $reference.Sales
        }

        $close = $valuationDate.AddYears($p)
        $fee = ([decimal]'0')
        if ($Fees) {
            $start = $valuationDate.AddYears($p - 1).AddDays(1)
            $end = $close.AddDays(1)
            if ($end -gt $revolverMaturity) { $end = $revolverMaturity }
            if ($end -gt $start) { $fee = $annualFees * [decimal]($end - $start).Days / $facilityDayBasis }
        }
        $interest = $debt * $interestRate
        $pretax = $ebit - $interest - $fee
        if ($p -eq 1) {
            $decPretax = $q4EBIT * $previousWeight - $interest / ([decimal]'12')
            if ($Fees) { $decPretax -= $annualFees * ([decimal]'31') / $facilityDayBasis }
            $tax = (Charge-Tax $decPretax ([decimal]'0') $taxPools) + (Charge-Tax ($pretax - $decPretax) $deductionState $taxPools)
        } else {
            $tax = Charge-Tax $pretax $deductionState $taxPools
        }
        $net = $pretax - $tax

        # Compute investment independently as the change in operating assets less operating liabilities.
        $newProductive = $productive + $capex + $intangibles - $depreciation
        $nextOpCash = $sales * $operatingCashRatio
        $prepaids = $sales * $prepaidRatio
        $payables = $sales * $payableRatio
        $accruals = $sales * $accrualRatio
        $receivables = $targetWC - $prepaids + $payables + $accruals
        $assets = $receivables + $prepaids + $nextOpCash + $newProductive + $fixedAssets
        $liabilities = $payables + $accruals + $fixedLiabilities
        $newCapital = $assets - $liabilities
        $investment = $newCapital - $capital
        $borrowed = ([decimal]'0')
        if (!$NoBorrow) { $borrowed = [Math]::Max(-$debt, $investment * $L) }
        $nextDebt = $debt + $borrowed
        $ownerFlow = $net + $borrowed - $investment
        $cashFormula = $net + $depreciation - $capex - $intangibles -
            ($targetWC - $tradeWC) - ($nextOpCash - $opCash) + $borrowed
        $equity += $net - $ownerFlow
        $balanceError = $assets - $liabilities - $nextDebt - $equity
        $cashError = $ownerFlow - $cashFormula
        if ([Math]::Abs($cashError) -gt ([decimal]'0.000001') -or
            [Math]::Abs($balanceError) -gt ([decimal]'0.000001') -or $newProductive -lt ([decimal]'0')) {
            throw "Owner cash or balance-sheet check failed for $Id year $p."
        }
        $discount *= ([decimal]'1') + $Rate
        $pvOwnerFlow = $ownerFlow / $discount
        $pv += $pvOwnerFlow
        $salesChange = $sales - $lastSales
        $incrementalMargin = $null
        $incrementalInvestment = $null
        if ([Math]::Abs($salesChange) -ge [decimal]10) {
            $incrementalMargin = ($ebit - $lastProfit) / $salesChange
            $incrementalInvestment = $investment / $salesChange
        }
        $rows.Add([pscustomobject][ordered]@{
            P = $p; Date = $close.ToString('yyyy-MM-dd'); Sales = $sales; Ads = $ad; License = $license
            GrossPct = ([decimal]'1') - $cost / $sales; OpExpense = $rd + $sm + $ga
            Ebit = $ebit; Margin = $ebit / $sales; Tax = $tax; SBC = $sbc; Fees = $fee
            Net = $net; DA = $depreciation; Capex = $capex; TradeWC = $targetWC
            Investment = $investment; OwnerCF = $ownerFlow; PV = $pvOwnerFlow
            Assets = $assets; OperatingLiabs = $liabilities; Debt = $nextDebt; Equity = $equity
            Growth = $sales / $lastSales - ([decimal]'1'); SalesChange = $salesChange; EBITchange = $ebit - $lastProfit
            IncrementalMargin = $incrementalMargin; IncrementalInvestment = $incrementalInvestment
            BalanceError = $balanceError; CashError = $cashError
        })
        $capital = $newCapital
        $productive = $newProductive
        $opCash = $nextOpCash
        $tradeWC = $targetWC
        $debt = $nextDebt
        $lastSales = $sales
        $lastProfit = $ebit
    }

    $endYear = $rows[9]
    $longRun = $scenario[$Id].G
    $return = $scenario[$Id].OriginalR
    if ($return -eq ([decimal]'0') -or ($Id -eq 'B' -and $GateDataReturn)) { $return = $Rate }
    $nopat = (([decimal]'1') + $longRun) * $endYear.Ebit * (([decimal]'1') - $terminalTax)
    $terminalInvestment = $nopat * ($longRun / $return)
    $terminalBorrowing = ([decimal]'0')
    if (!$NoBorrow) { $terminalBorrowing = $L * $terminalInvestment }
    $income = $nopat - $debt * $interestRate * (([decimal]'1') - $terminalTax)
    $terminalFlow = $income - $terminalInvestment + $terminalBorrowing
    if ($Rate -le $longRun -or [Math]::Abs($endYear.Growth - $longRun) -gt ([decimal]'0.02')) {
        throw "Terminal growth or discount sequencing failed for $Id."
    }
    $terminal = $terminalFlow / ($Rate - $longRun)
    $terminalPV = $terminal / $discount
    $excess = $originalExcess
    if ($CorrectCash) { $excess = $correctedExcess }
    $unfloored = ($pv + $terminalPV + $excess) / $shares
    return [pscustomobject]@{
        ID = $Id; ExplicitPV = $pv; Terminal = $terminal; TerminalPV = $terminalPV; Unfloored = $unfloored
        Price = [Math]::Max(([decimal]'0'), $unfloored); R = $return; G = $longRun; NOPAT = $nopat; Reinvestment = $terminalInvestment
        TerminalFCFE = $terminalFlow; Rows = $rows
    }
}

function Measure-Recovery([decimal]$rate) {
    $gross = $assetRecovery.Cash + $septReceivables * $assetRecovery.RemainingAR * $assetRecovery.Collection +
        $assetRecovery.Equipment + $assetRecovery.Platform
    $residual = $gross - $assetRecovery.TradeStaffRent - $assetRecovery.CloudLegal - $assetRecovery.Administration
    $factor = ([decimal]'1')
    foreach ($year in 1..$assetRecovery.ExitYear) { $factor *= ([decimal]'1') + $rate }
    return [pscustomobject]@{ Res = $residual; Unfloored = $residual / $factor / $shares; Price = [Math]::Max(([decimal]'0'), $residual / $factor / $shares) }
}

[pscustomobject][ordered]@{
    Discount = $r; Weights = $weightSum; DilutedShares = $shares; SepCapital = $septCapital; DebtShare = $L
    TrailRevenue = $ttm.Revenue; TrailAds = $ttm.Ads; TrailOther = $ttm.Other; TrailEBIT = $ttm.OperatingProfit
    TrailNetIncome = $ttm.Net; TrailDA = $ttm.DA; TrailCapex = $ttm.Capex; TrailSBC = $ttm.SBC
    TrailWC = $ttmWC; TrailCFO = $ttm.CFO; TrailGrossMargin = ([decimal]'1') - $ttm.Cost / $ttm.Revenue
    Q4PriorRevenue = $q4Prior.Revenue; Q4PriorEBIT = $q4Prior.OperatingProfit; Q4PriorWC = $priorQ4WC
    Q4Revenue = $q4Revenue; Q4EBIT = $q4EBIT; Q4YoYRevenue = $q4Revenue / $q4Prior.Revenue - ([decimal]'1')
    Q4VsQ3Revenue = $q4Revenue / $q3_2026.Revenue - ([decimal]'1'); Q3YoYRevenue = $quarterGrowth
    Q3IncrementalEBIT = $quarterIncremental; NineMonthIncrementalEBIT = $nineMonthIncremental
    FY24ROIC = $roic24; FY25ROIC = $roic25; TTMROIC = $roicTtm
    StubCash = $stubCash; OpeningCash = $openingOpCash; BaseExcess = $originalExcess; UpdatedExcess = $correctedExcess
    AnnualLoanCosts = $annualFees; OpeningTTMSales = $openingSales; OpeningTTMEBIT = $openingEBIT
    ICOPenaltyUsd = $icoPenaltyGBP * $researchGbpUsd
    ICOPenaltyPerShare = $icoPenaltyGBP * $researchGbpUsd / $shares
} | Format-List

$weighted = [decimal[]]@(0, 0, 0, 0)
foreach ($id in 'A','B','C') {
    $original = Measure-Outcome $id $r
    $feeCase = Measure-Outcome $id $r -Fees
    $cashCase = Measure-Outcome $id $r -Fees -CorrectCash
    $corrected = Measure-Outcome $id $r -Fees -CorrectCash -GateDataReturn
    $freezeBefore = Measure-Outcome $id $r -FreezeRatios
    $freezeAfter = Measure-Outcome $id $r -Fees -CorrectCash -GateDataReturn -FreezeRatios
    $minus = Measure-Outcome $id ($r - ([decimal]'0.01')) -Fees -CorrectCash -GateDataReturn
    $plus = Measure-Outcome $id ($r + ([decimal]'0.01')) -Fees -CorrectCash -GateDataReturn
    $zeroBorrowing = Measure-Outcome $id $r -Fees -CorrectCash -GateDataReturn -NoBorrow
    if ([Math]::Abs($original.Price - $basePublished[$id]) -gt ([decimal]'0.0000001')) { throw "Base value mismatch for $id." }
    $weighted[0] += $probability[$id] * $original.Price
    $weighted[1] += $probability[$id] * $feeCase.Price
    $weighted[2] += $probability[$id] * $cashCase.Price
    $weighted[3] += $probability[$id] * $corrected.Price
    [pscustomobject][ordered]@{
        ID = $id; BaseRecomputed = $original.Price; AfterFees = $feeCase.Price; AfterCash = $cashCase.Price
        Corrected = $corrected.Price; OriginalPV = $original.ExplicitPV; CorrectedPV = $corrected.ExplicitPV
        OriginalR = $original.R; CorrectedR = $corrected.R
        TerminalNopat = $corrected.NOPAT; OriginalTerminalInvestment = $original.Reinvestment
        CorrectedTerminalInvestment = $corrected.Reinvestment; TerminalFCFE = $corrected.TerminalFCFE
        OriginalTerminal = $original.Terminal; CorrectedTerminal = $corrected.Terminal
        CorrectedPVTerminal = $corrected.TerminalPV; CorrectedUnfloored = $corrected.Unfloored
        Minus100 = $minus.Price; Plus100 = $plus.Price; NoBorrow = $zeroBorrowing.Price
        OriginalHeldRatio = $freezeBefore.Price; CorrectedHeldRatio = $freezeAfter.Price
    } | Format-List
    "Original rebuilt period schedule $id"
    $original.Rows | ConvertTo-Csv -NoTypeInformation
    "Corrected period schedule $id"
    $corrected.Rows | ConvertTo-Csv -NoTypeInformation
}
$distress = Measure-Recovery $r
if ($distress.Price -ne $basePublished.D) { throw 'Recovery floor mismatch.' }
"Distressed recovery"
$distress | Format-List
[pscustomobject][ordered]@{
    BaseWeighted = $weighted[0]; FeeEffect = $weighted[1] - $weighted[0]; CashEffect = $weighted[2] - $weighted[1]
    MoatEffect = $weighted[3] - $weighted[2]; CorrectedWeighted = $weighted[3]
} | Format-List
