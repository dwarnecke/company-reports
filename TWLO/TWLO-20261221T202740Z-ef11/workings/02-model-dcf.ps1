param([switch]$WriteTables)

$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'

# USD millions and million shares. Twilio Q3 2026 10-Q, Q1-Q3 releases, and FY2025 10-K.
$valuationDate = [datetime]'2026-12-21'
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$growth = 0.03
$shares = 162.101876
$quarters = @(1406.907, 1499.089, 1559.536, 1600.000)
$fiscal2025Revenue = 5067.220
$reportedCash = 1061.531
$securities = 1829.940
$q4FullYearFcfGuidance = 1195.000
$q4AdjustedOperatingIncome = 305.000
$q4GrossMargin = 0.485
$q4Sbc = 155.000
$q4OtherNonGaapAdjustments = 12.000
$q4PlantDa = 18.400
$q4Capex = 20.000
$q4RD = 208.000
$q4SM = 183.000
$reportedNineMonthCfo = 914.755
$reportedNineMonthCapex = 60.136
$q4BuybackRunRate = 127.200
$nineMonthEmployeeCash = 37.293
$trappedOrFriction = 100.000
$syniverseRecovery = 25.000
$cashMinimum = 400.000
$fiscal2026Mix = [ordered]@{ Transport = 3950.000; Verify = 375.000; Apps = 1394.532; AI = 100.000; Fees = 246.000 }

$reported = @{
    AR = 755.015; Prepaid = 338.971; AP = 61.624; Accruals = 646.245; Deposits = 157.046
    Plant = 183.870; PurchasedIntangibles = 105.301; Goodwill = 5291.893
    OtherLong = 230.008; OtherLongLiab = 14.431; LeaseROU = 25.740; LeaseLiab = 63.394
    DeferredTax = 1059.490; Syniverse = 225.180; DebtCarrying = 993.606
    Assets = 11106.939; Liabilities = 1936.346
}
$debtFace = @(500.000, 500.000)
$coupon = @(0.03625, 0.03875)
$maturityPeriods = @(3, 5)
$purchasedAmortByFiscalYear = @(7.851, 27.796, 21.520, 17.353, 16.614, 5.500, 3.452, 0, 0, 0, 0)
$taxInputs = @{
    Federal = 0.21; State = 0.05; Foreign = 0.23; DomesticShare = 0.82; WithholdingFloor = 0.0035
    FedLoss = 2450.0; StateLoss = 2000.0; ForeignLoss = 750.0; FedCredit = 160.0; StateCredit = 110.0
    FedLossLimit = 0.80; StateLossLimit = 0.65; ForeignLossLimit = 0.50
    FedCreditLimit = 0.50; StateCreditLimit = 0.33; ExpiringStateLossPct = 0.02; ExpiringStateCreditPct = 0.03
}
$cashOpDays = 30.0
$plantDepreciation = 0.32
$firstYearCapexDepreciation = 0.16
$depreciationInCogs = 0.55
$sbcInCogs = 0.025

# Percent rates. P1-P10 usage/volume paths are paired with separate realized prices.
# Gross contributions exclude D&A, SBC and the cycle charge. Opex rates exclude D&A and SBC.
# Order of margin/opex/capex endpoints: transport, Verify, apps, AI / R&D, S&M, G&A, SBC / capex.
$cases = [ordered]@{
    A = @{
        Name='Channel Transition'; Probability=[decimal]0.45; Size=@(9500,13200); Refi=0.061
        Transport=@(13,8,2,15,11,9,8,7,6,4.7); TransportPrice=@(-0.5,-0.8,-1.2,-0.7,-0.6,-0.7,-0.6,-0.6,-0.6,-0.5)
        Verify=@(8,5,-3,6,5,4.5,4,3.5,3,3); VerifyPrice=@(-0.5,-0.6,-1,-0.6,-0.5,-0.5,-0.5,-0.5,-0.5,-0.3)
        Apps=@(9,8,4,10,10,9,8,7,6,4.4); AI=@(45,40,15,30,23,17,13,10,8,5.2); FeeLeakage=0.035
        GrossP1=@(46,73,65,60); GrossP7=@(49.2,74,68,63); GrossP10=@(48.4,73,67.5,62)
        OpexP1=@(12.65,11.65,5.35,9.60); OpexP7=@(11.2,10.75,4.45,6.65); OpexP10=@(11.25,10.75,4.45,6.55)
        Capex=@(1.40,1.65,1.60); LongAssetMultiplier=1.00; CapitalStress=0.00
    }
    B = @{
        Name='Orchestration Adoption'; Probability=[decimal]0.25; Size=@(12100,21000); Refi=0.0575
        Transport=@(15,13,7,17,13,12,11,10,8,4.8); TransportPrice=@(0.2,0,-0.5,0,-0.2,-0.2,-0.3,-0.4,-0.4,-0.4)
        Verify=@(10,8,1,9,8,7,6,5,4,3); VerifyPrice=@(0,0,-0.5,0,0,0,0,0,0,0)
        Apps=@(12,13,8,16,17,16,15,13,10,4.6); AI=@(90,88,48,80,70,52,37,26,17,7); FeeLeakage=0.025
        GrossP1=@(46,73,65,60); GrossP7=@(51,74,71,64); GrossP10=@(50,73,70,63)
        OpexP1=@(13.10,11.75,5.30,9.75); OpexP7=@(12.85,10.65,4.20,6.50); OpexP10=@(12.65,10.75,4.20,6.40)
        Capex=@(1.55,2.05,1.90); LongAssetMultiplier=1.10; CapitalStress=0.00
    }
    C = @{
        Name='Routing Unbundled'; Probability=[decimal]0.15; Size=@(6400,8000); Refi=0.070
        Transport=@(12,5,1,9,7,8,7,6,5.5,4.7); TransportPrice=@(-1.4,-4,-6,-4.5,-3,-3,-2.5,-2,-1.5,-1)
        Verify=@(7,3,-4,4,4,4,4,4,3,3); VerifyPrice=@(-1,-2,-3,-2,-1,-1,-1,-0.5,-0.5,-0.5)
        Apps=@(7,4,-4,3,5,6,6,5.5,5,4); AI=@(28,25,4,10,10,9,8,7,6,4); FeeLeakage=0.045
        GrossP1=@(45.2,72,64,59); GrossP7=@(40.5,66,63.5,56); GrossP10=@(40.2,66,63,55)
        OpexP1=@(12.50,11.60,5.25,9.60); OpexP7=@(10.65,9.80,4.45,6.65); OpexP10=@(10.65,9.95,4.55,6.55)
        Capex=@(1.35,1.42,1.42); LongAssetMultiplier=0.90; CapitalStress=0.005
    }
    D = @{
        Name='Authentication Bypass'; Probability=[decimal]0.10; Size=@(7400,10300); Refi=0.066
        Transport=@(13,3,-8,7,10,10,8,7,6,4.9); TransportPrice=@(-0.5,-1.3,-1.8,-0.8,-0.7,-0.6,-0.6,-0.6,-0.6,-0.5)
        Verify=@(5,-23,-34,-18,-8,-5,-3,0,2,3); VerifyPrice=@(-0.8,-2.5,-3,-3,-2,-1.5,-1,-1,-0.5,-0.5)
        Apps=@(9,8,3,9,9,8,7,6.5,5.5,4.5); AI=@(40,35,10,29,23,17,13,10,8,5.5); FeeLeakage=0.055
        GrossP1=@(46,72,65,60); GrossP7=@(47.7,66,67,62); GrossP10=@(47,66,67,61)
        OpexP1=@(12.65,11.65,5.35,9.60); OpexP7=@(11.25,10.6,4.5,6.70); OpexP10=@(11.15,10.65,4.5,6.65)
        Capex=@(1.40,1.57,1.55); LongAssetMultiplier=0.95; CapitalStress=0.004
    }
    E = @{
        Name='Access Restricted'; Probability=[decimal]0.04; Size=@(6000,8300); Refi=0.0825
        Transport=@(12,-12,-9,9,11,8.5,8,7,6,4.7); TransportPrice=@(-1,-2.5,-3,-1.5,-1.2,-0.9,-0.8,-0.7,-0.7,-0.6)
        Verify=@(5,-10,-15,4,7,7,5,5,4,3); VerifyPrice=@(-0.5,-2,-3,-1,-0.6,-0.6,-0.6,-0.6,-0.5,-0.5)
        Apps=@(8,2,-9,4,8,8,7,6,5,4); AI=@(30,15,-15,20,20,17,14,11,8,5); FeeLeakage=0.048
        GrossP1=@(45.7,72,64.5,59.5); GrossP7=@(45.2,69,65,60); GrossP10=@(44.8,68,65,59)
        OpexP1=@(12.70,11.70,5.40,9.65); OpexP7=@(11.10,10.15,5.60,6.70); OpexP10=@(11.10,10.15,5.55,6.60)
        Capex=@(1.45,1.71,1.64); LongAssetMultiplier=1.05; CapitalStress=0.020
    }
}
$cycleGross = @(0,1.50,4.58,1.45,0.30,0,0,0.90,0.85,0.783)
$caseEExtraGross = @(0,2.5,3.0,1.6,0.7,0,0,0,0,0)
$caseECashCharges = @(0,150,220,70,20,0,0,0,0,0)
$caseECompliance = @(0,0.8,1.25,0.75,0.30,0,0,0,0,0)
$inflationInFees = 0.02
$appPriceGrowth = 0.01
$aiPriceChange = -0.02

# F is a resolution at the third anniversary. Realized liquidity is bridged from the
# same as-of-date estimate, with cash paid by then separate from outstanding claims.
$distress = [ordered]@{
    Probability=[decimal]0.01; Year=3; CashPaidOnEarlyClaims=1350; OperatingAndTransitionCashUse=1350
    Receivables=220; Equipment=25; InstalledContractsAndIP=475; OtherRecovery=10
    Notes=1000; TradeAndPayroll=250; ResidualClaims=160; WindDown=100; LeaseCures=35
}

$rate = [double]($treasury + $premium)
$fiscal2026Revenue = ($quarters | Measure-Object -Sum).Sum
$quarterDays = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$elapsedDays = ($valuationDate - [datetime]'2026-09-30').Days
$elapsed = $elapsedDays / $quarterDays
$stub = 1.0 - $elapsed
$q4Cash = $q4FullYearFcfGuidance - $reportedNineMonthCfo + $reportedNineMonthCapex
$q4DandA = $q4PlantDa + $purchasedAmortByFiscalYear[0]
$q4Ebit = $q4AdjustedOperatingIncome - $q4Sbc - $purchasedAmortByFiscalYear[0] - $q4OtherNonGaapAdjustments
$q4Contribution = $quarters[3] * $q4GrossMargin + $q4DandA * $depreciationInCogs + $q4Sbc * $sbcInCogs
$q4GA = $q4Contribution - $q4RD - $q4SM - $q4Sbc - $q4DandA - $q4Ebit
$liquidToday = $reportedCash + $securities + $elapsed * ($q4Cash - $q4BuybackRunRate + $nineMonthEmployeeCash / 3)
$excessAssets = $liquidToday - $cashMinimum - $trappedOrFriction + $syniverseRecovery
$grossDebt = ($debtFace | Measure-Object -Sum).Sum
$bookOperatingCapital = $reported.Assets - $reportedCash - $securities - $reported.Syniverse - $reported.DeferredTax + $cashMinimum - ($reported.Liabilities - $reported.DebtCarrying)
$leverage = $grossDebt / $bookOperatingCapital
$startIntangibles = $reported.PurchasedIntangibles - $purchasedAmortByFiscalYear[0] * $elapsed
$opening = @{
    Cash=$cashMinimum; AR=$reported.AR; Prepaid=$reported.Prepaid; AP=$reported.AP
    Accruals=$reported.Accruals; Deposits=$reported.Deposits; Plant=$reported.Plant
    Intangibles=$startIntangibles; OtherLong=$reported.OtherLong
}
$fixedAssets = $reported.Goodwill + $reported.LeaseROU
$fixedLiabs = $reported.LeaseLiab + $reported.OtherLongLiab
$startingOperatingEquity = $bookOperatingCapital - ($reported.PurchasedIntangibles - $startIntangibles) - $grossDebt

function Get-PathValue($start, $middle, $end, $period) {
    if ($period -le 7) { return $start + ($middle - $start) * ($period - 1) / 6 }
    return $middle + ($end - $middle) * ($period - 7) / 3
}

function Get-Tax($profit, $revenue, $pools, $mature) {
    $foreign = $profit * (1 - $taxInputs.DomesticShare)
    $domestic = $profit - $foreign
    $stateLossUsed = 0.0; $fedLossUsed = 0.0; $foreignLossUsed = 0.0
    $fedCreditUsed = 0.0; $stateCreditUsed = 0.0
    if (!$mature) {
        $pools.StateLoss *= (1 - $taxInputs.ExpiringStateLossPct)
        $pools.StateCredit *= (1 - $taxInputs.ExpiringStateCreditPct)
        if ($domestic -lt 0) { $pools.FedLoss -= $domestic; $pools.StateLoss -= $domestic }
        if ($foreign -lt 0) { $pools.ForeignLoss -= $foreign }
        $stateLossUsed = [math]::Min($pools.StateLoss, [math]::Max(0.0, $domestic * $taxInputs.StateLossLimit))
        $foreignLossUsed = [math]::Min($pools.ForeignLoss, [math]::Max(0.0, $foreign * $taxInputs.ForeignLossLimit))
    }
    $stateGross = [math]::Max(0.0, $domestic - $stateLossUsed) * $taxInputs.State
    if (!$mature) { $stateCreditUsed = [math]::Min($pools.StateCredit, $stateGross * $taxInputs.StateCreditLimit) }
    $stateTax = $stateGross - $stateCreditUsed
    $fedTaxable = [math]::Max(0.0, $domestic - $stateTax)
    if (!$mature) { $fedLossUsed = [math]::Min($pools.FedLoss, $fedTaxable * $taxInputs.FedLossLimit) }
    $fedGross = ($fedTaxable - $fedLossUsed) * $taxInputs.Federal
    if (!$mature) { $fedCreditUsed = [math]::Min($pools.FedCredit, $fedGross * $taxInputs.FedCreditLimit) }
    $foreignTax = [math]::Max($revenue * $taxInputs.WithholdingFloor, ($foreign - $foreignLossUsed) * $taxInputs.Foreign)
    if (!$mature) {
        $pools.FedLoss -= $fedLossUsed; $pools.StateLoss -= $stateLossUsed; $pools.ForeignLoss -= $foreignLossUsed
        $pools.FedCredit -= $fedCreditUsed; $pools.StateCredit -= $stateCreditUsed
    }
    return $stateTax + $fedGross - $fedCreditUsed + $foreignTax
}

function Get-DebtChange($state, $change, $period) {
    for ($j = 0; $j -lt 2; $j++) {
        if ($period -eq $maturityPeriods[$j]) {
            $state.Refi += $state.Original[$j]
            $state.Original[$j] = 0.0
        }
    }
    $state.Refi += $change
    if ($state.Refi -lt 0) {
        $repay = -$state.Refi
        $state.Refi = 0.0
        for ($j = 0; $j -lt 2; $j++) {
            $retired = [math]::Min($repay, $state.Original[$j])
            $state.Original[$j] -= $retired
            $repay -= $retired
        }
    }
}

function Invoke-Case($id, $discountRate, [switch]$NoNewBorrowing, $Peak) {
    $case = $cases[$id]
    $alloc = $leverage
    if ($NoNewBorrowing) { $alloc = 0.0 }
    $balances = $opening.Clone()
    $taxPools = $taxInputs.Clone()
    $debt = @{ Original=[double[]]@($debtFace[0], $debtFace[1]); Refi=0.0 }
    $ownerEquity = $startingOperatingEquity
    $previous = $fiscal2026Mix
    $previousRevenue = $fiscal2026Revenue
    $rows = @()
    $pvExplicit = 0.0

    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        $revenueLines = [ordered]@{
            Transport = $previous.Transport * (1 + $case.Transport[$i] / 100) * (1 + $case.TransportPrice[$i] / 100)
            Verify = $previous.Verify * (1 + $case.Verify[$i] / 100) * (1 + $case.VerifyPrice[$i] / 100)
            Apps = $previous.Apps * (1 + $case.Apps[$i] / 100) * (1 + $appPriceGrowth)
            AI = $previous.AI * (1 + $case.AI[$i] / 100) * (1 + $aiPriceChange)
            Fees = $previous.Fees * (1 + $case.Transport[$i] / 100 - $case.FeeLeakage) * (1 + $inflationInFees)
        }
        $fiscalAnnual = ($revenueLines.Values | Measure-Object -Sum).Sum
        $quarterBridge = @(0.0, 0.0, 0.0, 0.0, 0.0)
        if ($period -eq 1) {
            $quarterBridge[0] = $quarters[3] * $stub
            for ($q = 0; $q -lt 4; $q++) { $quarterBridge[$q + 1] = $quarters[$q] * $fiscalAnnual / $fiscal2026Revenue }
            $quarterBridge[4] *= $elapsed
        }
        # Shift each calendar-year forecast into December 21 trailing annual periods.
        $partial = [ordered]@{}
        foreach ($key in $revenueLines.Keys) {
            $stubWeight = $quarters[3] / $fiscal2026Revenue * $stub
            $partial[$key] = $revenueLines[$key] * (1 - $stubWeight) + $previous[$key] * $stubWeight
        }
        $revenue = ($partial.Values | Measure-Object -Sum).Sum

        $pastFiscalYear = $valuationDate.Year + $period - 1
        $daysInPastYear = ([datetime]::new($pastFiscalYear + 1, 1, 1) - [datetime]::new($pastFiscalYear, 1, 1)).Days
        $daysInNextYear = ([datetime]::new($pastFiscalYear + 2, 1, 1) - [datetime]::new($pastFiscalYear + 1, 1, 1)).Days
        $pastFiscalFraction = ($quarterDays - $elapsedDays) / $daysInPastYear
        if ($period -eq 1) { $pastFiscalFraction = $stub }
        $nextFiscalFraction = 1 - ($quarterDays - $elapsedDays) / $daysInNextYear
        $intAmort = [math]::Min($balances.Intangibles, $purchasedAmortByFiscalYear[$period - 1] * $pastFiscalFraction + $purchasedAmortByFiscalYear[$period] * $nextFiscalFraction)
        $capex = $revenue * (Get-PathValue $case.Capex[0] $case.Capex[1] $case.Capex[2] $period) / 100
        $plantDa = $balances.Plant * $plantDepreciation + $capex * $firstYearCapexDepreciation
        $da = $plantDa + $intAmort
        $marginBeforeDandS = 0.0
        $productIndex = 0
        foreach ($key in @('Transport','Verify','Apps','AI')) {
            $grossRate = Get-PathValue $case.GrossP1[$productIndex] $case.GrossP7[$productIndex] $case.GrossP10[$productIndex] $period
            $marginBeforeDandS += $partial[$key] * $grossRate / 100
            $productIndex++
        }
        $grossShock = $cycleGross[$i]
        $compliance = 0.0
        $special = 0.0
        if ($id -eq 'E') {
            $grossShock += $caseEExtraGross[$i]
            $compliance = $caseECompliance[$i] * $revenue / 100
            $special = $caseECashCharges[$i]
        }
        $marginBeforeDandS -= $revenue * $grossShock / 100
        $rd = $revenue * (Get-PathValue $case.OpexP1[0] $case.OpexP7[0] $case.OpexP10[0] $period) / 100
        $sm = $revenue * (Get-PathValue $case.OpexP1[1] $case.OpexP7[1] $case.OpexP10[1] $period) / 100
        $ga = $revenue * (Get-PathValue $case.OpexP1[2] $case.OpexP7[2] $case.OpexP10[2] $period) / 100 + $compliance
        $sbc = $revenue * (Get-PathValue $case.OpexP1[3] $case.OpexP7[3] $case.OpexP10[3] $period) / 100
        if ($period -eq 1) {
            $forecastFraction = 1 - $quarterBridge[0] / $revenue
            $marginBeforeDandS = $marginBeforeDandS * $forecastFraction + $q4Contribution * $stub
            $rd = $rd * $forecastFraction + $q4RD * $stub
            $sm = $sm * $forecastFraction + $q4SM * $stub
            $ga = $ga * $forecastFraction + $q4GA * $stub
            $sbc = $sbc * $forecastFraction + $q4Sbc * $stub
            $capex = $capex * $forecastFraction + $q4Capex * $stub
            $plantDa = $plantDa * $nextFiscalFraction + $q4PlantDa * $stub
            $da = $plantDa + $intAmort
        }
        if ($null -ne $Peak -and $period -ge $Peak.Year) {
            $capex = $revenue * $Peak.Capex / $Peak.Revenue
            $da = $revenue * $Peak.DA / $Peak.Revenue
            $plantDa = $da - $intAmort
            $marginBeforeDandS = $revenue * $Peak.PreGross / $Peak.Revenue
            $rd = $revenue * $Peak.RD / $Peak.Revenue
            $sm = $revenue * $Peak.SM / $Peak.Revenue
            $ga = $revenue * $Peak.GA / $Peak.Revenue
            $sbc = $revenue * $Peak.SBC / $Peak.Revenue
            $special = $revenue * $Peak.Special / $Peak.Revenue
        }

        $cashCogs = $revenue - $marginBeforeDandS
        $grossProfit = $marginBeforeDandS - $depreciationInCogs * $da - $sbcInCogs * $sbc
        $ebit = $marginBeforeDandS - $rd - $sm - $ga - $sbc - $da - $special
        $openingDebt = $debt.Original[0] + $debt.Original[1] + $debt.Refi
        $interest = $debt.Original[0] * $coupon[0] + $debt.Original[1] * $coupon[1] + $debt.Refi * $case.Refi
        $tax = Get-Tax ($ebit - $interest) $revenue $taxPools $false
        $income = $ebit - $interest - $tax

        $oldWC = $balances.Cash + $balances.AR + $balances.Prepaid - $balances.AP - $balances.Accruals - $balances.Deposits
        $oldOther = $balances.OtherLong
        $stress = 0.0
        if ($period -eq 2 -or $period -eq 3) { $stress = $case.CapitalStress }
        $balances.Cash = ($cashCogs + $rd + $sm + $ga) * $cashOpDays / 365
        $balances.AR = $revenue * ($reported.AR / $fiscal2026Revenue + $stress)
        $balances.Prepaid = $cashCogs * (0.109 + $stress)
        $balances.AP = $cashCogs * 0.020
        $balances.Accruals = $cashCogs * 0.090 + ($rd + $sm + $ga) * 0.192
        $balances.Deposits = ($partial.Apps + $partial.AI) * 0.105
        $balances.OtherLong = ($partial.Apps + $partial.AI) * 0.080 + $cashCogs * (0.0365 * $case.LongAssetMultiplier + $stress / 2)
        if ($null -ne $Peak -and $period -ge $Peak.Year) {
            foreach ($key in @('Cash','AR','Prepaid','AP','Accruals','Deposits','OtherLong')) { $balances[$key] = $Peak.Accounts[$key] * $revenue / $Peak.Revenue }
        }
        $balances.Plant += $capex - $plantDa
        $balances.Intangibles -= $intAmort
        $currentAssets = $balances.Cash + $balances.AR + $balances.Prepaid
        $opLiabs = $balances.AP + $balances.Accruals + $balances.Deposits + $fixedLiabs
        $longAssets = $balances.Plant + $balances.Intangibles + $balances.OtherLong + $fixedAssets
        $wc = $currentAssets - ($opLiabs - $fixedLiabs) - $oldWC
        $other = $balances.OtherLong - $oldOther
        $netInvestment = $capex - $da + $wc + $other
        $borrowing = [math]::Max(-$openingDebt, $alloc * $netInvestment)
        Get-DebtChange $debt $borrowing $period
        $closingDebt = $debt.Original[0] + $debt.Original[1] + $debt.Refi
        $ownerCf = $income - $netInvestment + $borrowing
        $ownerEquity += $income - $ownerCf
        $balanceError = $currentAssets + $longAssets - $opLiabs - $closingDebt - $ownerEquity
        if ([math]::Abs($balanceError) -gt 0.000001 -or $balances.Plant -lt 0 -or $plantDa -lt 0) {
            throw "Invalid operating balance in outcome $id, year $period, error $balanceError"
        }
        $pv = $ownerCf / [math]::Pow(1 + $discountRate, $period)
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Year=$period; Revenue=$revenue; Growth=$revenue/$previousRevenue-1; FiscalRevenue=$fiscalAnnual; QuarterBridge=$quarterBridge
            Transport=$partial.Transport; Verify=$partial.Verify; Apps=$partial.Apps; AI=$partial.AI; Fees=$partial.Fees
            GP=$grossProfit; PreGross=$marginBeforeDandS; GrossShock=$grossShock; RD=$rd; SM=$sm; GA=$ga; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$revenue; Special=$special; OpeningDebt=$openingDebt; Interest=$interest; Tax=$tax; NI=$income
            Capex=$capex; DA=$da; WC=$wc; Other=$other; NetInvestment=$netInvestment; NewDebt=$borrowing; OCF=$ownerCf; PV=$pv
            CurrentA=$currentAssets; LongA=$longAssets; Liabs=$opLiabs; Debt=$closingDebt; Equity=$ownerEquity; Accounts=$balances.Clone()
            FedLoss=$taxPools.FedLoss; FedCredit=$taxPools.FedCredit; StateLoss=$taxPools.StateLoss; StateCredit=$taxPools.StateCredit
            ForeignLoss=$taxPools.ForeignLoss; BalanceError=$balanceError
        }
        $previous = $revenueLines
        $previousRevenue = $revenue
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $growth)
    $terminalEbit = $last.EBIT * (1 + $growth)
    $terminalInterest = $last.Debt * $case.Refi
    $terminalTax = Get-Tax ($terminalEbit - $terminalInterest) $terminalRevenue $taxPools $true
    $terminalNopat = $terminalEbit - (Get-Tax $terminalEbit $terminalRevenue $taxPools $true)
    $terminalIncome = $terminalEbit - $terminalInterest - $terminalTax
    $terminalR = $discountRate
    $invest = $growth / $terminalR * $terminalNopat
    $terminalBorrow = $alloc * $invest
    $terminalCf = $terminalIncome - $invest + $terminalBorrow
    $terminalValue = $terminalCf / ($discountRate - $growth)
    $pvTerminal = $terminalValue / [math]::Pow(1 + $discountRate, $rows.Count)
    $value = ($pvExplicit + $pvTerminal + $excessAssets) / $shares
    $terminalSimpleCapex = $last.Capex * (1 + $growth)
    $terminalSimpleDA = $last.DA * (1 + $growth)
    $terminalWC = ($last.CurrentA - ($last.Liabs - $fixedLiabs)) * $growth
    $terminalOtherBalance = $last.Accounts.OtherLong * $growth
    $terminalExtra = $invest - ($terminalSimpleCapex - $terminalSimpleDA + $terminalWC + $terminalOtherBalance)
    $terminalCurrentAssets = $last.CurrentA * (1 + $growth)
    $terminalLongAssets = $last.LongA + $terminalSimpleCapex - $terminalSimpleDA + $terminalOtherBalance + $terminalExtra
    $terminalOpLiabs = ($last.Liabs - $fixedLiabs) * (1 + $growth) + $fixedLiabs
    $terminalDebt = $last.Debt + $terminalBorrow
    $terminalEquity = $last.Equity + $terminalIncome - $terminalCf
    if ([math]::Abs($terminalCurrentAssets + $terminalLongAssets - $terminalOpLiabs - $terminalDebt - $terminalEquity) -gt 0.000001) {
        throw "Terminal balance sheet failed for $id"
    }
    $peakRow = $rows | Sort-Object @{Expression='Margin';Descending=$true}, @{Expression='Year';Descending=$false} | Select-Object -First 1
    return [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Rows=$rows; Peak=$peakRow
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalNopat=$terminalNopat; TerminalIncome=$terminalIncome; TerminalInvest=$invest; TerminalBorrow=$terminalBorrow
        TerminalOCF=$terminalCf; TerminalValue=$terminalValue; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; R=$terminalR; TerminalExtra=$terminalExtra
        TerminalCurrentA=$terminalCurrentAssets; TerminalLongA=$terminalLongAssets; TerminalLiabs=$terminalOpLiabs; TerminalDebt=$terminalDebt; TerminalEquity=$terminalEquity
        RawPerShare=$value; Value=[math]::Max(0.0,$value)
    }
}

function Get-DistressValue($discountRate) {
    $liquidAtResolution = [math]::Max(0.0, $liquidToday - $trappedOrFriction - $distress.CashPaidOnEarlyClaims - $distress.OperatingAndTransitionCashUse)
    $recoveries = $liquidAtResolution + $distress.Receivables + $distress.Equipment + $distress.InstalledContractsAndIP + $distress.OtherRecovery
    $claims = $distress.Notes + $distress.TradeAndPayroll + $distress.ResidualClaims + $distress.WindDown + $distress.LeaseCures
    $residual = $recoveries - $claims
    $rawValue = $residual / [math]::Pow(1 + $discountRate, $distress.Year) / $shares
    return [pscustomobject]@{ ID='F'; Name='Creditor Restructuring'; Probability=$distress.Probability; Cash=$liquidAtResolution; Recoveries=$recoveries; Claims=$claims; Residual=$residual; RawPerShare=$rawValue; Value=[math]::Max(0.0,$rawValue) }
}

$base = [ordered]@{}
$sensitivities = [ordered]@{}
foreach ($id in $cases.Keys) {
    $base[$id] = Invoke-Case $id $rate
    $sensitivities[$id] = @(
        (Invoke-Case $id ($rate - 0.01)).Value
        (Invoke-Case $id ($rate + 0.01)).Value
        (Invoke-Case $id $rate -NoNewBorrowing).Value
        (Invoke-Case $id $rate -Peak $base[$id].Peak).Value
    )
    $end = $base[$id].Rows[-1]
    if ([math]::Abs($end.Growth - $growth) -gt 0.021) { Write-Warning "Outcome $id terminal growth gap" }
    for ($j=0; $j -lt 2; $j++) {
        $forecast = $base[$id].Rows[4 + 5 * $j].Revenue
        if ([math]::Abs($forecast / $cases[$id].Size[$j] - 1) -gt 0.25) { Write-Warning "Outcome $id sizing gap in P$(5 + 5 * $j)" }
    }
}
$base.F = Get-DistressValue $rate
$sensitivities.F = @((Get-DistressValue ($rate - 0.01)).Value, (Get-DistressValue ($rate + 0.01)).Value, $base.F.Value, $base.F.Value)
$probTotal = [decimal]0
foreach ($item in $base.Values) { $probTotal += $item.Probability }
if ($probTotal -ne [decimal]1.00) { throw 'Probabilities do not sum to one.' }

$constants = 'r = {0:F4} ({1:F4} + {2:F4}); diluted shares {3:F6}m; excess assets {4:F3}m; L {5:P5}; ' -f $rate,$treasury,$premium,$shares,$excessAssets,$leverage
$bridge = 'Bridge: Q4 cash flow {0:F3}; liquid today {1:F3}; opening L capital {2:F3}; Q4 realized fraction {3:F6}; min operating cash {4:F3}' -f $q4Cash,$liquidToday,$bookOperatingCapital,$elapsed,$cashMinimum
$constants
$bridge
'Q4 starting operating bridge: normalized EBIT {0:F3}; GP {1:F3}; SBC {2:F3}; D&A {3:F3}; R&D/S&M/G&A {4:F3}/{5:F3}/{6:F3} before D&A and SBC' -f $q4Ebit,($q4GrossMargin*$quarters[3]),$q4Sbc,$q4DandA,$q4RD,$q4SM,$q4GA
'F: cash {0:F2}; gross recoveries {1:F2}; claims {2:F2}; undiscounted residual {3:F2}; raw/share {4:F2}; raw at lower/higher r {5:F2}/{6:F2}' -f $base.F.Cash,$base.F.Recoveries,$base.F.Claims,$base.F.Residual,$base.F.RawPerShare,(Get-DistressValue ($rate-0.01)).RawPerShare,(Get-DistressValue ($rate+0.01)).RawPerShare

$schedule = @()
foreach ($id in $cases.Keys) {
    $result = $base[$id]
    $row = $result.Rows[0]
    "$id bridge: " + (($row.QuarterBridge | ForEach-Object { '{0:N1}' -f $_ }) -join ' / ') + (' ; FY27 {0:N1}; P5/P10 {1:N1}/{2:N1}; end growth {3:P2}; peak P{4}' -f $row.FiscalRevenue,$result.Rows[4].Revenue,$result.Rows[9].Revenue,$result.Rows[9].Growth,$result.Peak.Year)
    $schedule += "### $id $($result.Name)"
    $schedule += ''
    $schedule += '| P | Transport / Verify / Apps / AI / fees | Sales | Growth | GP | R&D / S&M / G&A | SBC | EBIT (%) | Interest / tax | NI | Capex / D&A | Change in WC / other | Net inv. / borrowing | Owner CF / PV | Current / long op. assets | Op. liabilities / debt / equity |'
    $schedule += '|---:|---|---:|---:|---:|---|---:|---|---|---:|---|---|---|---|---|---|'
    foreach ($row in $result.Rows) {
        $schedule += '| {0} | {1:N0} / {2:N0} / {3:N0} / {4:N0} / {5:N0} | {6:N0} | {7:P1} | {8:N0} | {9:N0} / {10:N0} / {11:N0} | {12:N0} | {13:N0} ({14:P1}) | {15:N0} / {16:N0} | {17:N0} | {18:N0} / {19:N0} | {20:N0} / {21:N0} | {22:N0} / {23:N0} | {24:N0} / {25:N0} | {26:N0} / {27:N0} | {28:N0} / {29:N0} / {30:N0} |' -f $row.Year,$row.Transport,$row.Verify,$row.Apps,$row.AI,$row.Fees,$row.Revenue,$row.Growth,$row.GP,$row.RD,$row.SM,$row.GA,$row.SBC,$row.EBIT,$row.Margin,$row.Interest,$row.Tax,$row.NI,$row.Capex,$row.DA,$row.WC,$row.Other,$row.NetInvestment,$row.NewDebt,$row.OCF,$row.PV,$row.CurrentA,$row.LongA,$row.Liabs,$row.Debt,$row.Equity
    }
    $schedule += ''
    $schedule += 'P11 revenue {0:N1}; EBIT {1:N1}; interest {2:N1}; tax {3:N1}; NOPAT {4:N1}; NI {5:N1}; net investment {6:N1}; borrowing {7:N1}; owner cash flow {8:N1}; TV {9:N1}; PV terminal {10:N1}; PV P1-10 {11:N1}; equity/share {12:N2}.' -f $result.TerminalRevenue,$result.TerminalEbit,$result.TerminalInterest,$result.TerminalTax,$result.TerminalNopat,$result.TerminalIncome,$result.TerminalInvest,$result.TerminalBorrow,$result.TerminalOCF,$result.TerminalValue,$result.PVTerminal,$result.PVExplicit,$result.Value
    $schedule += 'P11 incremental economic capital requirement beyond continuing opening balance ratios: {0:N1}.' -f $result.TerminalExtra
    $schedule += 'P11 current / long operating assets {0:N1} / {1:N1}; operating liabilities / debt / operating equity {2:N1} / {3:N1} / {4:N1}.' -f $result.TerminalCurrentA,$result.TerminalLongA,$result.TerminalLiabs,$result.TerminalDebt,$result.TerminalEquity
    $schedule += ''
    '{0} opening/final federal losses {1:N0}/{2:N0}, federal credit {3:N0}/{4:N0}, state losses {5:N0}/{6:N0}, state credit {7:N0}/{8:N0}, foreign loss {9:N0}/{10:N0}' -f $id,$taxInputs.FedLoss,$result.Rows[-1].FedLoss,$taxInputs.FedCredit,$result.Rows[-1].FedCredit,$taxInputs.StateLoss,$result.Rows[-1].StateLoss,$taxInputs.StateCredit,$result.Rows[-1].StateCredit,$taxInputs.ForeignLoss,$result.Rows[-1].ForeignLoss
}
$summary = @('| ID | Name | Probability | Value | r - 100 bp | r + 100 bp | No new borrowing | Hold peak ratios |','|---|---|---:|---:|---:|---:|---:|---:|')
foreach ($id in $base.Keys) {
    $result = $base[$id]
    $s = $sensitivities[$id]
    $summary += '| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f $id,$result.Name,$result.Probability,$result.Value,$s[0],$s[1],$s[2],$s[3]
}
$summary

if ($WriteTables) {
    $allRows = foreach ($id in $cases.Keys) {
        foreach ($row in $base[$id].Rows) {
            $output = [ordered]@{ Outcome=$id; Date=$valuationDate.AddYears($row.Year).ToString('yyyy-MM-dd') }
            foreach ($property in $row.PSObject.Properties) {
                if ($property.Name -notin @('Accounts','QuarterBridge')) { $output[$property.Name]=$property.Value }
            }
            foreach ($key in $row.Accounts.Keys | Sort-Object) { $output["Balance$key"]=$row.Accounts[$key] }
            [pscustomobject]$output
        }
    }
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    @($constants, $bridge, '') + $schedule | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
    $summary | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.md')
} else {
    $schedule
}
