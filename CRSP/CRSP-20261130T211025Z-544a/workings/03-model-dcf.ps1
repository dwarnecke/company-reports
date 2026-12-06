$ErrorActionPreference = 'Stop'

# Sourced rates and balance sheet inputs. Dates and sources are in 03-model.md.
# Monetary units are USD millions, shares are millions, and prices are USD millions per treatment.
$treasury = [decimal]0.0493
$riskPremium = [decimal]0.0441
$discountRate = $treasury + $riskPremium
$shares = [decimal]98.836904
$valuationDate = [datetime]'2026-11-30'
$cashAndListed = [decimal]2276.569
$privateInvestments = [decimal]31.9
$privateRecovery = [decimal]0.50
$trappedCash = [decimal]0
$minimumCash = [decimal]100
$faceDebt = [decimal]600
$bookDebt = [decimal]586.934
$bookEquity = [decimal]1648.068
$noteCoupon = [decimal]0.017308
$noteAccruedSeptember = [decimal]0.9
$opCurrentAssetsSeptember = [decimal]12.531
$opCurrentLiabilitiesSeptember = [decimal]20.586 + [decimal]82.018 + [decimal]2.546 + [decimal]0.132 + [decimal]17 - $noteAccruedSeptember
$ppeSeptember = [decimal]104.295
$leaseAssetSeptember = [decimal]122.611
$leaseLiabilitySeptember = [decimal]18.680 + [decimal]174.213
$otherOperatingAssets = [decimal]7.629 + [decimal]32.777 - $privateInvestments
$otherOperatingLiabilities = [decimal]6.235
$partnerShare = [decimal]0.40
$vertexDeferredCosts = [decimal]221.8
$modeledAnnualRecoveryCap = [decimal]40

# Quarterly forecast for Q4 2026. The forecast uses one third for December and
# two thirds for the opening cash bridge. Clinical milestone paid by the cutoff is a judgment.
$q4 = @{
    Units = [decimal]55; Price = [decimal]1.80; VertexFixed = [decimal]122
    VertexVariable = [decimal]0.36; VertexDevelopment = [decimal]33; OwnCasgevy = [decimal]5
    Grant = [decimal]0.35; Development = [decimal]75; Overhead = [decimal]18
    DandA = [decimal]4.2; Capex = [decimal]0.6; WcUse = [decimal]0.5
    LeaseNetInvestment = [decimal]1.5; Sbc = [decimal]18; CashTax = [decimal]0.75
    InvestmentIncome = [decimal]22; SiriusPaid = [decimal]12.5
}

# Tax basis, expiries, and usable credits. U.S. state rate is incremental to federal.
$swissTax = [decimal]0.119
$federalTax = [decimal]0.21
$stateTax = [decimal]0.04
$usBaseTaxableIncome = [decimal]12
$filedSwissNol = [decimal]2017.4
$estimated2026SwissNol = [decimal]450
$federalCredits = [decimal]31.1 + [decimal]27.0
$incrementalFederalCreditUse = [decimal]0.50
$filedNolVintages = 7
$swissLossYears = 10

# Volume and realized price are annual. The first entries are calendar 2027 inputs.
$casgevyHold = @{
    Units = [decimal[]]@(285,410,590,775,920,1010,1040,1020,1000,1010)
    Price = [decimal[]]@(1.76,1.71,1.66,1.61,1.56,1.52,1.49,1.48,1.49,1.49)
    Fixed = [decimal[]]@(490,470,440,410,385,370,355,345,332,335)
    Variable = [decimal[]]@(.36,.36,.365,.37,.375,.38,.385,.39,.39,.39)
    VertexDevelopment = [decimal[]]@(132,140,135,120,105,90,78,72,67,67.7)
    OwnCasgevy = [decimal[]]@(18,17,15,13,12,10,9,8,8,8.1)
}
$casgevyLoss = @{
    Units = [decimal[]]@(250,285,270,235,205,178,165,157,154,153)
    Price = [decimal[]]@(1.70,1.58,1.47,1.36,1.27,1.24,1.22,1.21,1.21,1.21)
    Fixed = [decimal[]]@(490,460,375,285,200,125,75,48,32,28)
    Variable = [decimal[]]@(.36,.38,.42,.44,.47,.48,.49,.49,.49,.49)
    VertexDevelopment = [decimal[]]@(132,125,105,85,60,35,23,16,12,11)
    OwnCasgevy = [decimal[]]@(18,16,13,11,9,7,5,4,3,3)
}

# Independent economics. Zugo-cel volume and price are the partner's, with royalties at CRISPR.
$ctxUnits = [decimal[]]@(0,0,0,0,250,750,1750,3250,4500,4750)
$ctxPrice = [decimal[]]@(0,0,0,0,.170,.165,.160,.158,.157,.157)
$ctxCostShare = [decimal]0.22
$ctxFixed = [decimal[]]@(0,0,0,0,8,13,18,21,23,24)
$zugoUnits = [decimal[]]@(0,0,0,0,0,700,1400,2300,3250,3400)
$zugoPrice = [decimal[]]@(0,0,0,0,0,.260,.255,.250,.245,.245)
$zugoUsMix = [decimal]0.50
$zugoUsProgramMargin = [decimal]0.62
$zugoUsProfitShare = [decimal]0.50
$zugoExUsRoyalty = [decimal]0.15
$zugoRetainedShare = $zugoUsMix * $zugoUsProgramMargin * $zugoUsProfitShare + (1 - $zugoUsMix) * $zugoExUsRoyalty
$partnerCashMilestones = [decimal[]]@(0,0,0,100,0,55,0,20,0,0)

# Attributable recurring other revenue, core R&D and G&A (each includes any embedded SBC),
# capital, leases, and financing by outcome. Legacy working capital is run off as a liability.
$cases = [ordered]@{
    A = @{
        Probability = [decimal]0.40; Franchise = $casgevyHold; G = [decimal]0.015; US = [decimal]0.15; Refi = [decimal]0.08
        OtherRevenue = [decimal[]]@(2,2,2,2,2,2,2,2,2,2)
        Development = [decimal[]]@(290,265,225,180,145,115,95,85,80,79)
        Overhead = [decimal[]]@(72,70,66,60,56,52,50,49,48,48.5)
        SBC = [decimal[]]@(69,64,57,49,42,36,32,30,29,29)
        Capex = [decimal[]]@(4,6,8,10,12,13,15,18,23,24)
        DandA = [decimal[]]@(17,16,15,13,13,13,14,15,16,16)
        Acquired = [decimal[]]@(3,5,8,5,4,0,0,0,0,0)
        Cash = [decimal[]]@(100,100,100,100,100,95,90,85,85,85)
        Lease = [decimal[]]@(174,157,140,123,106,89,76,68,64,64.6)
        LeaseGap = [decimal[]]@(63,55,48,40,33,26,20,16,14,13.8)
        Legacy = [decimal[]]@(78,65,50,38,26,14,5,0,0,0); WC = [decimal]0.03
        Draw = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Repay = [decimal[]]@(0,0,0,0,0,100,110,120,130,140)
    }
    B = @{
        Probability = [decimal]0.20; Franchise = $casgevyHold; G = [decimal]0.02; US = [decimal]0.25; Refi = [decimal]0.085
        OtherRevenue = [decimal[]]@(2,2,2,2,2,2,2,2,2,2)
        Development = [decimal[]]@(310,355,380,415,390,338,285,268,245,249)
        Overhead = [decimal[]]@(75,80,89,103,130,155,180,187,195,199)
        SBC = [decimal[]]@(72,77,81,88,93,95,92,90,88,89)
        Capex = [decimal[]]@(6,10,18,30,50,56,62,70,84,90)
        DandA = [decimal[]]@(17,17,18,21,24,27,30,34,37,39)
        Acquired = [decimal[]]@(3,5,10,10,12,12,7,0,0,0)
        Cash = [decimal[]]@(100,100,110,115,125,130,140,145,150,150)
        Lease = [decimal[]]@(178,165,154,143,132,125,121,119,119,121)
        LeaseGap = [decimal[]]@(64,56,49,42,36,31,26,23,20,20)
        Legacy = [decimal[]]@(78,65,50,38,26,14,5,0,0,0); WC = [decimal]0.06
        Draw = [decimal[]]@(0,0,0,0,0,25,35,0,0,0)
        Repay = [decimal[]]@(0,0,0,0,0,0,0,180,220,260)
    }
    C = @{
        Probability = [decimal]0.10; Franchise = $casgevyLoss; G = [decimal]0.015; US = [decimal]0.20; Refi = [decimal]0.10
        OtherRevenue = [decimal[]]@(2,2,2,2,2,2,2,2,2,2)
        Development = [decimal[]]@(290,265,230,186,150,116,93,80,70,71)
        Overhead = [decimal[]]@(72,68,62,54,48,42,38,37,36,36.5)
        SBC = [decimal[]]@(69,64,58,48,42,36,32,29,26,26)
        Capex = [decimal[]]@(4,5,7,9,11,14,18,21,25,29)
        DandA = [decimal[]]@(17,16,14,13,12,12,12,13,13,13)
        Acquired = [decimal[]]@(3,5,3,3,0,0,0,0,0,0)
        Cash = [decimal[]]@(100,100,95,90,85,80,75,75,75,75)
        Lease = [decimal[]]@(173,154,135,115,96,74,62,53,50,50.5)
        LeaseGap = [decimal[]]@(63,56,48,42,32,26,20,15,10,9.9)
        Legacy = [decimal[]]@(76,60,43,30,20,12,5,0,0,0); WC = [decimal]0.04
        Draw = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Repay = [decimal[]]@(0,0,0,0,50,75,100,110,125,140)
    }
    D = @{
        Probability = [decimal]0.25; Franchise = $casgevyLoss; G = [decimal]0; US = [decimal]0.15; Refi = [decimal]0.11
        OtherRevenue = [decimal[]]@(2,2,3,4,5,5,5,5,5,5)
        Development = [decimal[]]@(275,220,167,115,80,50,29,20,11,7)
        Overhead = [decimal[]]@(71,64,57,48,38,29,23,19,14,11)
        SBC = [decimal[]]@(67,56,45,34,24,18,13,10,8,7)
        Capex = [decimal[]]@(3,3,3,3,3,3,4,4,4,4)
        DandA = [decimal[]]@(17,16,14,11,9,7,5,4,4,4)
        Acquired = [decimal[]]@(2,0,0,0,0,0,0,0,0,0)
        Cash = [decimal[]]@(100,95,85,75,65,55,50,45,40,40)
        Lease = [decimal[]]@(172,151,130,108,85,64,45,32,26,26)
        LeaseGap = [decimal[]]@(63,55,46,38,29,21,15,9,6,6)
        Legacy = [decimal[]]@(76,62,47,33,22,12,5,0,0,0); WC = [decimal]0.02
        Draw = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Repay = [decimal[]]@(0,0,0,0,100,125,125,125,125,0)
    }
}

# Distressed process. Cash burn excludes legacy claims separately listed here.
$distressProbability = [decimal]0.05
$distressBurn = [decimal[]]@(440,460,485,475,130)
$distressYear = 5
$distressRights = [decimal]145
$distressNetPhysicalProceeds = [decimal]25
$distressLeaseAndExit = [decimal]90
$distressOtherClaims = [decimal]100
$distressAccruedInterest = [decimal]12
$preFadePeriod = 7

# Historical balance sheet inputs in 2022-25 order. No financial debt was outstanding.
$historicalBookEquity = [decimal[]]@(1875.479,1882.803,1932.080,1921.813)
$historicalCashAndSecurities = [decimal[]]@(1868.448,1695.665,1903.826,1975.828)
$historicalPrivateInvestments = [decimal[]]@(0,0,12.9,22.6)
$historicalEbit = [decimal[]]@(-222.538,-466.566,-664.571)
$historicalCurrentTaxes = [decimal[]]@(3.312,4.071,2.719)
$remainingTaxYears = 10
$creditExpiryIndex = 13

function Get-PresentFactor([decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    for ($year = 0; $year -lt $Years; $year++) {
        $factor *= 1 + $Rate
    }
    return 1 / $factor
}

if ([Math]::Abs([decimal]121 * (Get-PresentFactor ([decimal]0.10) 2) - [decimal]100) -gt [decimal]0.000000000001) {
    throw 'Known-answer check failed: 121 discounted at 10% for two years is 100.'
}

$septemberWc = $opCurrentAssetsSeptember - $opCurrentLiabilitiesSeptember
$leaseGapSeptember = $leaseLiabilitySeptember - $leaseAssetSeptember
$septOperatingCapital = $minimumCash + $septemberWc + $ppeSeptember - $leaseGapSeptember + $otherOperatingAssets - $otherOperatingLiabilities
$bookLeverage = $bookDebt / $septOperatingCapital
$grossBookLeverage = $bookDebt / ($bookDebt + $bookEquity)
$q4Casgevy = $q4.Units * $q4.Price
$q4CasgevyCost = $q4.VertexFixed + $q4.VertexVariable * $q4Casgevy
$q4OperatingIncome = $q4.Grant + $partnerShare * ($q4Casgevy - $q4CasgevyCost - $q4.VertexDevelopment) - $q4.OwnCasgevy - $q4.Development - $q4.Overhead
$preValueFraction = [decimal]2 / [decimal]3
$cashBridge = ($q4OperatingIncome - $q4.CashTax + $q4.DandA - $q4.Capex - $q4.WcUse - $q4.LeaseNetInvestment + $q4.Sbc + $q4.InvestmentIncome) * $preValueFraction - $q4.SiriusPaid
$openingFinancialAssets = $cashAndListed + $cashBridge + $privateInvestments * $privateRecovery - $trappedCash
$openingAccruedInterest = $noteAccruedSeptember + $faceDebt * $noteCoupon * [decimal]2 / [decimal]12
$excessAssets = $openingFinancialAssets - $minimumCash - $openingAccruedInterest
$openingWc = $septemberWc + $q4.WcUse * $preValueFraction + $q4.SiriusPaid
$openingPpe = $ppeSeptember + ($q4.Capex - $q4.DandA) * $preValueFraction
$openingLease = $leaseLiabilitySeptember - [decimal]3
$openingLeaseGap = $leaseGapSeptember - $q4.LeaseNetInvestment * $preValueFraction
$openingOperatingCapital = $minimumCash + $openingWc + $openingPpe - $openingLeaseGap + $otherOperatingAssets - $otherOperatingLiabilities
$historicalCapital = [decimal[]]::new(4)
for ($i = 0; $i -lt $historicalCapital.Count; $i++) {
    $historicalCapital[$i] = $historicalBookEquity[$i] - $historicalCashAndSecurities[$i] - $historicalPrivateInvestments[$i] + $minimumCash
}
$historicalReturns = for ($i = 0; $i -lt $historicalEbit.Count; $i++) {
    $averageCapital = ($historicalCapital[$i] + $historicalCapital[$i+1]) / [decimal]2
    $historicNopat = $historicalEbit[$i] - $historicalCurrentTaxes[$i]
    [pscustomobject]@{
        FY = 2023 + $i; StartingCapital = $historicalCapital[$i]; EndingCapital = $historicalCapital[$i+1]
        NOPAT = $historicNopat; AverageCapital = $averageCapital; ROIC = $historicNopat / $averageCapital
    }
}

function Get-FirstPeriodValue([decimal]$Annual2027, [decimal]$Quarter2026) {
    return $Annual2027 * [decimal]11 / [decimal]12 + $Quarter2026 / [decimal]3
}

function Get-Taxes([decimal]$Pretax, [decimal]$US, [decimal[]]$Nols, [int]$Index, [ref]$Credits, [bool]$Terminal) {
    [decimal]$positive = [Math]::Max([decimal]0, $Pretax)
    [decimal]$usTaxable = $usBaseTaxableIncome + $positive * $US
    [decimal]$swissTaxable = $Pretax - $usTaxable
    [decimal]$creditUsed = 0
    if (!$Terminal) {
        if ($swissTaxable -gt 0) {
            for ($vintage = $Index; $vintage -lt $Nols.Count -and $swissTaxable -gt 0; $vintage++) {
                $used = [Math]::Min($Nols[$vintage], $swissTaxable)
                $Nols[$vintage] -= $used
                $swissTaxable -= $used
            }
        } else {
            $Nols[$Index + $swissLossYears] -= $swissTaxable
        }
        $Nols[$Index] = 0
        $creditUsed = [Math]::Min([decimal]$Credits.Value, $positive * $US * $federalTax * $incrementalFederalCreditUse)
        $Credits.Value -= $creditUsed
    }
    return $usTaxable * ($federalTax + $stateTax) + [Math]::Max([decimal]0, $swissTaxable) * $swissTax - $creditUsed
}

function Get-CaseForecast([string]$Id, [hashtable]$Case, [decimal]$Rate, [bool]$NoDraw, [bool]$HoldRatios) {
    $nols = [decimal[]]::new(10 + $remainingTaxYears + $swissLossYears)
    # The oldest, estimated 2019 vintage expires at the start of FY2027.
    # The Swiss 2028 extension applies to 2020 and later vintages.
    for ($expiryIndex = 3; $expiryIndex -le 8; $expiryIndex++) {
        $nols[$expiryIndex] = $filedSwissNol / $filedNolVintages
    }
    $nols[9] = $estimated2026SwissNol
    [decimal]$credits = $federalCredits
    $franchise = $Case.Franchise
    $debt = $faceDebt
    $equity = $openingOperatingCapital - $debt
    $cash = $minimumCash
    $workingCapital = $openingWc
    $ppe = $openingPpe
    $leaseBalance = $openingLease
    $leaseGap = $openingLeaseGap
    $vertexRecoverable = $vertexDeferredCosts
    [decimal]$discountDivisor = 1
    [decimal]$pv = 0
    $schedule = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $casUnits = $franchise.Units[$i]
        $casSales = $casUnits * $franchise.Price[$i]
        $vertexCost = $franchise.Fixed[$i] + $casSales * $franchise.Variable[$i]
        $vertexRd = $franchise.VertexDevelopment[$i]
        $ownCas = $franchise.OwnCasgevy[$i]
        $otherRevenue = $Case.OtherRevenue[$i]
        $development = $Case.Development[$i]
        $overhead = $Case.Overhead[$i]
        $sbc = $Case.SBC[$i]
        $capex = $Case.Capex[$i]
        $dandA = $Case.DandA[$i]
        if ($i -eq 0) {
            $casUnits = Get-FirstPeriodValue $casUnits $q4.Units
            $casSales = Get-FirstPeriodValue $casSales $q4Casgevy
            $vertexCost = Get-FirstPeriodValue $vertexCost $q4CasgevyCost
            $vertexRd = Get-FirstPeriodValue $vertexRd $q4.VertexDevelopment
            $ownCas = Get-FirstPeriodValue $ownCas $q4.OwnCasgevy
            $otherRevenue = Get-FirstPeriodValue $otherRevenue $q4.Grant
            $development = Get-FirstPeriodValue $development $q4.Development
            $overhead = Get-FirstPeriodValue $overhead $q4.Overhead
            $sbc = Get-FirstPeriodValue $sbc $q4.Sbc
            $capex = Get-FirstPeriodValue $capex $q4.Capex
            $dandA = Get-FirstPeriodValue $dandA $q4.DandA
        }
        [decimal]$independentSales = 0
        [decimal]$independentRevenue = 0
        [decimal]$independentCost = 0
        [decimal]$milestone = 0
        if ($Id -eq 'B') {
            $independentSales = $ctxUnits[$i] * $ctxPrice[$i]
            $independentRevenue = $independentSales
            $independentCost = $independentSales * $ctxCostShare + $ctxFixed[$i]
        }
        if ($Id -eq 'C') {
            $independentSales = $zugoUnits[$i] * $zugoPrice[$i]
            $independentRevenue = $independentSales * $zugoRetainedShare
            $milestone = $partnerCashMilestones[$i]
        }
        $reportedRevenue = $independentRevenue + $otherRevenue + $milestone
        $recurringRevenue = $partnerShare * $casSales + $reportedRevenue - $milestone
        $revenue = $recurringRevenue + $milestone
        $programIncome = $partnerShare * ($casSales - $vertexCost - $vertexRd) - $ownCas
        $ebit = $reportedRevenue + $programIncome - $independentCost - $development - $overhead
        $workingCapitalEnd = $recurringRevenue * $Case.WC - $Case.Legacy[$i]
        if ($HoldRatios -and $i -ge $preFadePeriod) {
            $preFade = $schedule[$preFadePeriod - 1]
            $ebit = $recurringRevenue * $preFade.Margin + $milestone
            $capex = $recurringRevenue * $preFade.Capex / $preFade.RecurringRevenue
            $dandA = $recurringRevenue * $preFade.DandA / $preFade.RecurringRevenue
            $workingCapitalEnd = $recurringRevenue * $preFade.Wc / $preFade.RecurringRevenue
        }
        $interest = $debt * $noteCoupon
        if ($i -gt 4) {
            $interest = $debt * $Case.Refi
        } elseif ($i -eq 4) {
            $interest = $debt * ($noteCoupon / [decimal]4 + $Case.Refi * [decimal]3 / [decimal]4)
        }
        $pretax = $ebit - $interest
        $tax = Get-Taxes $pretax $Case.US $nols $i ([ref]$credits) $false
        $netIncome = $pretax - $tax
        $workingCapitalInvestment = $workingCapitalEnd - $workingCapital + $Case.Cash[$i] - $cash
        $operatingLeaseInvestment = $leaseGap - $Case.LeaseGap[$i]
        $vertexPayment = [Math]::Min($vertexRecoverable, [Math]::Min($modeledAnnualRecoveryCap, [Math]::Max([decimal]0, $programIncome)))
        $vertexRecoverable -= $vertexPayment
        $otherReinvestment = $Case.Acquired[$i] + $vertexPayment + $operatingLeaseInvestment
        $netInvestment = $capex - $dandA + $workingCapitalInvestment + $otherReinvestment
        [decimal]$draw = 0
        if (!$NoDraw) {
            $draw = [Math]::Min($Case.Draw[$i], [Math]::Max([decimal]0, $bookLeverage * $netInvestment))
        }
        # Repay contractual base debt in a no-draw sensitivity and omit repayments
        # for financing that has never been drawn. The last year retires the balance.
        $repayment = [Math]::Min($debt, $Case.Repay[$i])
        $netBorrowing = $draw - $repayment
        $ownerCash = $netIncome - $netInvestment + $netBorrowing
        $discountDivisor *= 1 + $Rate
        $pv += $ownerCash / $discountDivisor

        $cash = $Case.Cash[$i]
        $workingCapital = $workingCapitalEnd
        $ppe += $capex - $dandA
        $leaseBalance = $Case.Lease[$i]
        $leaseGap = $Case.LeaseGap[$i]
        $debt += $netBorrowing
        $leaseAsset = $leaseBalance - $leaseGap
        $currentAssets = [Math]::Max([decimal]4, $workingCapital + [decimal]4) + $recurringRevenue * [decimal]0.045
        $currentLiabilities = $currentAssets - $workingCapital
        $assets = $cash + $currentAssets + $ppe + $leaseAsset + $otherOperatingAssets
        $liabilities = $currentLiabilities + $leaseBalance + $otherOperatingLiabilities + $debt
        # Equity contributions are the signed residual owner funding. Cash-acquired R&D and
        # deferred Vertex costs are expensed outside normalized income with no asset created.
        $equity += $netIncome - $Case.Acquired[$i] - $vertexPayment - $ownerCash
        if ([Math]::Abs($assets - $liabilities - $equity) -gt [decimal]0.00000000001) {
            throw "Unbalanced operating balance sheet for case $Id, period $($i+1)."
        }
        if ([Math]::Min($ppe, $debt) -lt 0) {
            throw "Negative PPE or debt for case $Id, period $($i+1)."
        }
        [decimal]$remainingNol = 0
        foreach ($vintageBalance in $nols) { $remainingNol += $vintageBalance }
        $schedule.Add([pscustomobject]@{
            Period = $i+1; End = $valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            CasUnits = $casUnits; CasSales = $casSales; VertexCost = $vertexCost; VertexRd = $vertexRd; OwnCas = $ownCas
            IndependentSales = $independentSales; IndependentRevenue = $independentRevenue; IndependentCost = $independentCost
            Milestone = $milestone; ReportedRevenue = $reportedRevenue; RecurringRevenue = $recurringRevenue; Revenue = $revenue
            ProgramIncome = $programIncome; RnD = $development; Gna = $overhead; Sbc = $sbc
            Ebit = $ebit; Margin = ($ebit - $milestone)/$recurringRevenue; Interest = $interest; Tax = $tax; NI = $netIncome
            DandA = $dandA; Capex = $capex; ChangeWc = $workingCapitalInvestment; Other = $otherReinvestment
            VertexPayment = $vertexPayment; Acquired = $Case.Acquired[$i]; LeaseInvestment = $operatingLeaseInvestment
            NetInv = $netInvestment; NewDebt = $draw; NetDebt = $netBorrowing; FCFE = $ownerCash
            Cash = $cash; CurrentAssets = $currentAssets; CurrentLiabilities = $currentLiabilities; Wc = $workingCapital; PPE = $ppe
            ROU = $leaseAsset; Lease = $leaseBalance; Assets = $assets; Liabilities = $liabilities; Debt = $debt; Equity = $equity
            NOL = $remainingNol; RemainingCredits = $credits
        })
    }

    $last = $schedule[9]
    $growth = $Case.G
    $returnOnCapital = $Rate
    $terminalRevenue = $last.RecurringRevenue * (1 + $growth)
    $terminalEbit = $terminalRevenue * $last.Margin
    [decimal]$terminalCredits = 0
    $unleveredTax = Get-Taxes $terminalEbit $Case.US $nols 10 ([ref]$terminalCredits) $true
    $terminalNopat = $terminalEbit - $unleveredTax
    $terminalInterest = $debt * $Case.Refi
    $terminalTax = Get-Taxes ($terminalEbit - $terminalInterest) $Case.US $nols 10 ([ref]$terminalCredits) $true
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax
    $reinvestmentRate = $growth / $returnOnCapital
    $terminalReinvestment = $reinvestmentRate * $terminalNopat
    # There is no evidenced perpetual incremental facility. Debt outstanding is rolled at par.
    [decimal]$terminalBorrowing = 0
    $terminalCash = $terminalNi - $terminalReinvestment + $terminalBorrowing
    $runRateValue = $terminalCash / ($Rate - $growth)
    [decimal]$postPeriodTaxPv = 0
    [decimal]$postPeriodVertexPv = 0
    [decimal]$termFactor = 1
    [decimal]$termScale = 1
    # Surviving tax benefits and Vertex catch-up are finite. Capitalize the normalized
    # run-rate separately so neither finite item becomes a perpetual flow.
    for ($index = 10; $index -lt 40; $index++) {
        $termFactor *= 1 + $Rate
        $termScale *= 1 + $growth
        if ($index -lt 10 + $remainingTaxYears) {
            if ($index -ge $creditExpiryIndex) { $credits = 0 }
            $laterEbit = $last.RecurringRevenue * $termScale * $last.Margin
            $fullTax = Get-Taxes $laterEbit $Case.US $nols $index ([ref]$terminalCredits) $true
            $cashTax = Get-Taxes $laterEbit $Case.US $nols $index ([ref]$credits) $false
            $postPeriodTaxPv += ($fullTax - $cashTax) / $termFactor
        }
        if ($vertexRecoverable -gt 0) {
            $yearlyCapacity = [Math]::Max([decimal]0, $last.ProgramIncome * $termScale)
            $payment = [Math]::Min($vertexRecoverable, [Math]::Min($modeledAnnualRecoveryCap,$yearlyCapacity))
            $vertexRecoverable -= $payment
            $postPeriodVertexPv += $payment / $termFactor
        }
    }
    if ($vertexRecoverable -gt [decimal]0.0001 -and $last.ProgramIncome -gt 0) {
        throw "Extend the Vertex recovery schedule for case $Id."
    }
    $terminalValue = $runRateValue + $postPeriodTaxPv - $postPeriodVertexPv
    $terminalPv = $terminalValue / $discountDivisor
    $rawEquity = $pv + $terminalPv + $excessAssets
    return [pscustomobject]@{
        Id = $Id; Rows = $schedule; P10Margin = $last.Margin; P10Growth = $last.RecurringRevenue / $schedule[8].RecurringRevenue - 1
        Growth = $growth; R = $returnOnCapital; ReinvestmentRate = $reinvestmentRate; TerminalRevenue = $terminalRevenue
        TerminalEbit = $terminalEbit; TerminalTax = $terminalTax; TerminalInterest = $terminalInterest
        Nopat = $terminalNopat; TNI = $terminalNi; TInvestment = $terminalReinvestment; TNetDebt = $terminalBorrowing
        TFCFE = $terminalCash; RunRateTV = $runRateValue; PostPeriodTaxPV = $postPeriodTaxPv
        PostPeriodVertexPV = $postPeriodVertexPv; TV = $terminalValue; PVFCFE = $pv; PVTV = $terminalPv; RawEquity = $rawEquity
        RawShare = $rawEquity / $shares; Share = [Math]::Max([decimal]0,$rawEquity) / $shares
    }
}

function Get-DistressValue([decimal]$Rate) {
    [decimal]$burn = 0
    foreach ($periodSpend in $distressBurn) {
        $burn += $periodSpend
    }
    $estate = $openingFinancialAssets - $burn + $distressRights + $distressNetPhysicalProceeds
    $claims = $faceDebt + $distressAccruedInterest + $distressLeaseAndExit + $distressOtherClaims
    $residual = $estate - $claims
    $factor = Get-PresentFactor $Rate $distressYear
    return [pscustomobject]@{
        Estate = $estate; Claims = $claims; Residual = $residual; Burn = $burn; RawEquity = $residual * $factor
        RawShare = $residual * $factor / $shares; Share = [Math]::Max([decimal]0,$residual) * $factor / $shares
    }
}

"Known-answer check passed. Discount rate $discountRate."
[pscustomobject]@{
    Shares = $shares; CashBridge = $cashBridge; Q4EBIT = $q4OperatingIncome; Q4Casgevy = $q4Casgevy
    Q4VertexCost = $q4CasgevyCost; OperatingCapitalSeptember = $septOperatingCapital; BookL = $bookLeverage
    GrossBookL = $grossBookLeverage; OpeningFinancialAssets = $openingFinancialAssets; InterestReserve = $openingAccruedInterest
    Excess = $excessAssets; OpCapitalOpening = $openingOperatingCapital; OpeningWc = $openingWc
    OpeningPpe = $openingPpe; OpeningLease = $openingLease; OpeningLeaseGap = $openingLeaseGap
} | Format-List | Out-String -Width 200
$historicalReturns | Format-Table -AutoSize | Out-String -Width 200

[decimal]$weightedValue = 0
[decimal]$probabilitySum = 0
foreach ($item in $cases.GetEnumerator()) {
    $id = $item.Key
    $case = $item.Value
    $base = Get-CaseForecast $id $case $discountRate $false $false
    $minus = Get-CaseForecast $id $case ($discountRate - [decimal]0.01) $false $false
    $plus = Get-CaseForecast $id $case ($discountRate + [decimal]0.01) $false $false
    $noDraw = Get-CaseForecast $id $case $discountRate $true $false
    $held = Get-CaseForecast $id $case $discountRate $false $true
    "OUTCOME $id"
    $base.Rows | Select-Object Period, CasUnits, CasSales, VertexCost, VertexRd, OwnCas, ProgramIncome, IndependentSales, IndependentRevenue, IndependentCost, Milestone, ReportedRevenue, Revenue, RnD, Gna, Sbc, Ebit, Margin, Interest, Tax, NI | Format-Table -AutoSize | Out-String -Width 380
    $base.Rows | Select-Object Period, DandA, Capex, ChangeWc, Acquired, VertexPayment, LeaseInvestment, Other, NetInv, NewDebt, NetDebt, FCFE, Cash, CurrentAssets, CurrentLiabilities, Wc, PPE, ROU, Lease, Assets, Liabilities, Debt, Equity, NOL, RemainingCredits | Format-Table -AutoSize | Out-String -Width 420
    $base | Select-Object * -ExcludeProperty Rows | Format-List | Out-String -Width 220
    [pscustomobject]@{Base=$base.Share; Minus=$minus.Share; Plus=$plus.Share; WithoutNew=$noDraw.Share; PreFade=$held.Share} | Format-List | Out-String -Width 140
    $weightedValue += $base.Share * $case.Probability
    $probabilitySum += $case.Probability
}
$distress = Get-DistressValue $discountRate
'OUTCOME E'
$distress | Format-List | Out-String -Width 180
[pscustomobject]@{
    Base = $distress.Share
    Minus = (Get-DistressValue ($discountRate - [decimal]0.01)).Share
    Plus = (Get-DistressValue ($discountRate + [decimal]0.01)).Share
    WithoutNew = $distress.Share
    PreFade = $distress.Share
} | Format-List | Out-String -Width 140
$weightedValue += $distress.Share * $distressProbability
$probabilitySum += $distressProbability
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to 1 without rescaling.' }
"Probability-weighted USD per share: $weightedValue"
