$ErrorActionPreference = 'Stop'

# Sourced rates and balance sheet inputs. Dates and sources are in 03-model.md.
# Monetary units are USD millions, shares are millions, and prices are USD millions per treatment.
$treasury = [decimal]0.0493
$riskPremium = [decimal]0.0441
$discountRate = $treasury + $riskPremium
$quarterEndShares = [decimal]96.855526
$restrictedAwards = [decimal]1.976199
$esppAwards = [decimal]0.005179
$shares = $quarterEndShares + $restrictedAwards + $esppAwards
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


# Restated inputs from the filed tax note and Swiss Federal Tax Administration.
# The old model's credit sunset is tested separately from the revised dates.
$orphanCredit = [decimal]27
$researchCredit = [decimal]31.1
$orphanFirstExpiry = 2040
$researchFirstExpiry = 2041
$swissBalances = [decimal[]]@(988.4, 1115.6, 1489.7, 2017.4)
$swissThresholdEur = [decimal]750
$usdPerEur = [decimal]1.0894
$minimumSwissRate = [decimal]0.15
# Steady-state carveout estimate, as share of the positive Swiss income base.
$swissExcludedShare = [decimal]0.05

# SEC consolidated operations and cash flows for FY25, 9M26, 9M25. USD millions.
$historical = [ordered]@{
    Revenue = @(3.510,24.308,2.646); EBIT = @(-664.571,-377.562,-509.807)
    NI = @(-581.599,-325.522,-450.986); DA = @(19.479,12.837,13.818)
    Capex = @(0.914,1.566,0.397); SBC = @(72.499,51.601,54.423)
    CashIPRD = @(25,1.648,25); EquityPurchases = @(9.700,22.843,9.700)
    RD = @(284.806,207.614,201.280); GA = @(73.542,52.603,55.143)
    Receivables = @(25,0,25); Prepaids = @(3.337,-5.267,-0.515)
    PayablesAccruals = @(44.894,2.294,40.473); DeferredRevenue = @(-0.397,-13.225,-2.550)
    AcquiredExpense = @(96.253,14.148,96.253); CollaborationRevenue = @(0,23.323,0)
    LicensorExpense = @(13,3.8,0); CFO = @(-345.014,-282.079,-252.461)
}
function Measure-Trailing([decimal[]]$Line) {
    return $Line[1] + ($Line[0] - $Line[2])
}
function Get-DiscountDenominator([decimal]$Rate, [int]$Periods) {
    [decimal]$divisor = 1
    for ($t = 1; $t -le $Periods; $t++) { $divisor *= 1 + $Rate }
    return $divisor
}
if (121 / (Get-DiscountDenominator ([decimal]0.1) 2) -ne 100 -or (Measure-Trailing @(100,40,30)) -ne 110) {
    throw 'Known-answer discount and stub checks failed.'
}
$ttm = [ordered]@{}
foreach ($entry in $historical.GetEnumerator()) {
    $ttm[$entry.Key] = Measure-Trailing $entry.Value
}
$ttm.WC = -($ttm.Receivables + $ttm.Prepaids + $ttm.PayablesAccruals + $ttm.DeferredRevenue)
$ttm.AdjustedEBIT = $ttm.EBIT - $ttm.CollaborationRevenue + $ttm.AcquiredExpense + $ttm.LicensorExpense
$ttm.PhysicalAfterCapexAndIPRD = $ttm.CFO - $ttm.Capex - $ttm.CashIPRD

$q4Sales = $q4.Units * $q4.Price
$q4Commercial = $q4.VertexFixed + $q4Sales * $q4.VertexVariable
$q4Operations = $q4.Grant - $q4.OwnCasgevy - $q4.Development - $q4.Overhead +
    ($q4Sales - $q4Commercial - $q4.VertexDevelopment) * $partnerShare
$q4CashOperations = $q4Operations + $q4.DandA + $q4.Sbc + $q4.InvestmentIncome -
    $q4.CashTax - $q4.Capex - $q4.WcUse - $q4.LeaseNetInvestment
$cashAtCutoff = $cashAndListed - $q4.SiriusPaid + $q4CashOperations / 3 * 2 +
    $privateRecovery * $privateInvestments - $trappedCash
$reservedInterest = $noteAccruedSeptember + $noteCoupon * $faceDebt / 6
$excess = $cashAtCutoff - $minimumCash - $reservedInterest
$septOperatingCapital = $bookEquity + $bookDebt + $noteAccruedSeptember -
    $cashAndListed - $privateInvestments + $minimumCash
$leverage = $bookDebt / $septOperatingCapital
$startWc = $opCurrentAssetsSeptember - $opCurrentLiabilitiesSeptember + $q4.SiriusPaid + $q4.WcUse / 3 * 2
$startPpe = $ppeSeptember + ($q4.Capex - $q4.DandA) / 3 * 2
$startLeaseGap = $leaseLiabilitySeptember - $leaseAssetSeptember - $q4.LeaseNetInvestment / 3 * 2
$fixedNetAssets = $otherOperatingAssets - $otherOperatingLiabilities
$startCapital = $minimumCash + $startWc + $startPpe - $startLeaseGap + $fixedNetAssets
$historicCapital = @(
    for ($i = 0; $i -lt $historicalBookEquity.Length; $i++) {
        $historicalBookEquity[$i] - $historicalCashAndSecurities[$i] - $historicalPrivateInvestments[$i] + $minimumCash
    }
)
$historicReturns = @(
    for ($i = 0; $i -lt $historicalEbit.Length; $i++) {
        ($historicalEbit[$i] - $historicalCurrentTaxes[$i]) / (($historicCapital[$i]+$historicCapital[$i+1])/2)
    }
)

function Get-TaxBill([decimal]$Income, [decimal]$UsMix, [int]$Period, [hashtable]$Ledger) {
    $earned = [Math]::Max([decimal]0, $Income)
    $usIncome = $usBaseTaxableIncome + $earned * $UsMix
    $swissIncome = $Income - $usIncome
    $bill = $usIncome * ($stateTax + $federalTax)
    if ($null -eq $Ledger) {
        return $bill + $swissTax * [Math]::Max([decimal]0, $swissIncome)
    }
    if ($swissIncome -le 0) {
        $Ledger.Loss[$Period + $swissLossYears] -= $swissIncome
    } else {
        for ($expiry = $Period; $expiry -lt $Ledger.Loss.Length; $expiry++) {
            if ($swissIncome -le 0) { break }
            $sheltered = [Math]::Min($swissIncome, $Ledger.Loss[$expiry])
            $swissIncome -= $sheltered
            $Ledger.Loss[$expiry] -= $sheltered
        }
        $bill += $swissIncome * $swissTax
    }
    $Ledger.Loss[$Period] = 0
    $calendarYear = $valuationDate.Year + $Period
    $creditCapacity = $earned * $UsMix * $federalTax * $incrementalFederalCreditUse
    $creditExpiries = @($orphanFirstExpiry, $researchFirstExpiry)
    if (!$Ledger.CorrectCredits) { $creditExpiries[1] = $creditExpiries[0] }
    for ($bucket = 0; $bucket -lt 2; $bucket++) {
        if ($calendarYear -ge $creditExpiries[$bucket]) { $Ledger.Credit[$bucket] = 0 }
        $claim = [Math]::Min($creditCapacity, $Ledger.Credit[$bucket])
        $Ledger.Credit[$bucket] -= $claim
        $creditCapacity -= $claim
        $bill -= $claim
    }
    return $bill
}

function Measure-Outcome(
    [string]$Id, [decimal]$Rate, [bool]$NoNewDebt, [bool]$Freeze,
    [bool]$CorrectCredits, [bool]$UpdateLossVintages, [bool]$GlobalMinimum
) {
    $case = $cases[$Id]
    $f = $case.Franchise
    $ledger = @{ Loss = [decimal[]]::new(32); Credit = [decimal[]]@($orphanCredit,$researchCredit); CorrectCredits = $CorrectCredits }
    # The FY2019 loss is outside the statutory extension and excluded on the model's convention.
    for ($p = 4; $p -le 9; $p++) { $ledger.Loss[$p] = $filedSwissNol / $filedNolVintages }
    if ($UpdateLossVintages) {
        for ($p = 4; $p -le 6; $p++) { $ledger.Loss[$p] = $swissBalances[0] / 4 }
        for ($p = 7; $p -le 9; $p++) { $ledger.Loss[$p] = $swissBalances[$p - 6] - $swissBalances[$p - 7] }
    }
    $ledger.Loss[10] = $estimated2026SwissNol
    $debt = $faceDebt
    $working = $startWc
    $ppe = $startPpe
    $operatingCash = $minimumCash
    $leaseGap = $startLeaseGap
    $paidIn = $startCapital - $debt
    $vertexBalance = $vertexDeferredCosts
    [decimal]$pvOwners = 0
    $rows = @(
        for ($p = 1; $p -le 10; $p++) {
            $i = $p - 1
            $fullSales = $f.Units[$i] * $f.Price[$i]
            $annualCommercial = $f.Fixed[$i] + $fullSales * $f.Variable[$i]
            $quantities = [decimal[]]@($fullSales,$annualCommercial,$f.VertexDevelopment[$i],
                $f.OwnCasgevy[$i],$case.OtherRevenue[$i],$case.Development[$i],
                $case.Overhead[$i],$case.Capex[$i],$case.DandA[$i])
            if ($p -eq 1) {
                $stub = [decimal[]]@($q4Sales,$q4Commercial,$q4.VertexDevelopment,$q4.OwnCasgevy,
                    $q4.Grant,$q4.Development,$q4.Overhead,$q4.Capex,$q4.DandA)
                for ($j = 0; $j -lt $quantities.Count; $j++) {
                    $quantities[$j] = $quantities[$j] / 12 * 11 + $stub[$j] / 3
                }
            }
            $sales,$commercial,$devVertex,$devOwn,$other,$dev,$ga,$capex,$da = $quantities
            $casResult = ($sales - $commercial - $devVertex) * $partnerShare - $devOwn
            [decimal]$ownSales = 0
            [decimal]$productCosts = 0
            [decimal]$mile = 0
            switch ($Id) {
                B {
                    $ownSales = $ctxUnits[$i] * $ctxPrice[$i]
                    $productCosts = $ctxFixed[$i] + $ownSales * $ctxCostShare
                }
                C {
                    $retained = $zugoUsMix * $zugoUsProfitShare * $zugoUsProgramMargin + (1 - $zugoUsMix) * $zugoExUsRoyalty
                    $ownSales = $zugoUnits[$i] * $zugoPrice[$i] * $retained
                    $mile = $partnerCashMilestones[$i]
                }
            }
            $reported = $other + $ownSales + $mile
            $recurring = $other + $ownSales + $sales * $partnerShare
            $runRateEbit = $other + $ownSales - $productCosts + $casResult - $dev - $ga
            $closingWc = $case.WC * $recurring - $case.Legacy[$i]
            if ($Freeze -and $p -gt $preFadePeriod) {
                $runRateEbit = $recurring * $anchor[0]
                $capex = $recurring * $anchor[1]
                $da = $recurring * $anchor[2]
                $closingWc = $recurring * $anchor[3]
            }
            $margin = $runRateEbit / $recurring
            if ($p -eq $preFadePeriod) {
                $anchor = @($margin, ($capex / $recurring), ($da / $recurring), ($closingWc / $recurring))
            }
            $ebit = $runRateEbit + $mile
            $oldCouponWeight = [decimal]1
            if ($p -eq 5) { $oldCouponWeight = [decimal]0.25 }
            if ($p -gt 5) { $oldCouponWeight = [decimal]0 }
            $interest = $debt * ($oldCouponWeight * $noteCoupon + (1 - $oldCouponWeight) * $case.Refi)
            $tax = Get-TaxBill ($ebit - $interest) $case.US $p $ledger
            $ni = $ebit - $interest - $tax
            $offset = [Math]::Min($vertexBalance, [Math]::Max([decimal]0, [Math]::Min($modeledAnnualRecoveryCap, $casResult)))
            $vertexBalance -= $offset
            $wcUse = $closingWc + $case.Cash[$i] - $working - $operatingCash
            $netInv = ($capex - $da) + $wcUse + $case.Acquired[$i] + $offset + $leaseGap - $case.LeaseGap[$i]
            [decimal]$newDraw = 0
            if (!$NoNewDebt -and $netInv -gt 0) { $newDraw = [Math]::Min($leverage * $netInv, $case.Draw[$i]) }
            $netDebt = $newDraw - [Math]::Min($debt, $case.Repay[$i])
            $owners = $ni - $netInv + $netDebt
            $pvOwners += $owners / (Get-DiscountDenominator $Rate $p)
            $paidIn += $ni - $owners - $case.Acquired[$i] - $offset
            $ppe += $capex - $da
            $debt += $netDebt
            $working = $closingWc
            $operatingCash = $case.Cash[$i]
            $leaseGap = $case.LeaseGap[$i]
            $receivablesAndOther = [Math]::Max([decimal]4, $working + 4) + [decimal]0.045 * $recurring
            $operatingPayables = $receivablesAndOther - $working
            $leaseObligation = $case.Lease[$i]
            $leaseRightOfUse = $leaseObligation - $leaseGap
            $assets = $operatingCash + $receivablesAndOther + $ppe + $leaseRightOfUse + $otherOperatingAssets
            $liabilities = $operatingPayables + $leaseObligation + $otherOperatingLiabilities + $debt
            $balanceError = $assets - $liabilities - $paidIn
            if ([Math]::Abs($balanceError) -gt [decimal]0.00000001) { throw "Balance check failed for $Id at $p." }
            [pscustomobject]@{
                Period=$p; Reported=$reported; Sales=$sales; Revenue=$recurring+$mile; Recurring=$recurring
                CasResult=$casResult; Margin=$margin; EBIT=$ebit; Interest=$interest; Tax=$tax; NI=$ni
                WC=$working; Cash=$operatingCash; PPE=$ppe; LeaseGap=$leaseGap; NetInv=$netInv; WCUse=$wcUse
                Capex=$capex; DA=$da; NetDebt=$netDebt; Debt=$debt; Assets=$assets; Liabilities=$liabilities
                Equity=$paidIn; CashToOwners=$owners
                VertexOffset=$offset; Gap=$balanceError; CreditOrphan=$ledger.Credit[0]; CreditRD=$ledger.Credit[1]
            }
        }
    )
    $last = $rows[-1]
    $g = $case.G
    $normalEbit = $last.EBIT * (1 + $g)
    $normalTax = Get-TaxBill $normalEbit $case.US 11 $null
    $nopat = $normalEbit - $normalTax
    $termInvestment = $g / $Rate * $nopat
    if ($debt -ne 0) { throw "Terminal debt assumption failed for $Id." }
    $perpetuity = ($nopat - $termInvestment) / ($Rate - $g)
    [decimal]$pvTaxShield10 = 0
    [decimal]$pvVertex10 = 0
    [decimal]$ebitFuture = $last.EBIT
    [decimal]$casFuture = $last.CasResult
    for ($p = 11; $p -le 40; $p++) {
        $ebitFuture *= 1 + $g
        $casFuture *= 1 + $g
        $divisor = Get-DiscountDenominator $Rate ($p - 10)
        if ($p -le (10 + $remainingTaxYears)) {
            $normal = Get-TaxBill $ebitFuture $case.US $p $null
            $usingAttributes = Get-TaxBill $ebitFuture $case.US $p $ledger
            $pvTaxShield10 += ($normal - $usingAttributes) / $divisor
        }
        $offset = [Math]::Min($vertexBalance, [Math]::Min($modeledAnnualRecoveryCap, [Math]::Max([decimal]0,$casFuture)))
        $vertexBalance -= $offset
        $pvVertex10 += $offset / $divisor
    }
    # Swiss QDMTT: earliest scope year is after two qualifying prior fiscal years.
    # The exact GloBE income, deferred taxes and employee/asset carveouts are unavailable.
    # Use a normalized top-up proxy after scope starts, including the reinvestment formula's tax effect.
    [decimal]$pvTopup10 = 0
    $scope = 0
    if ($GlobalMinimum -and $g -gt 0 -and $last.EBIT -gt 0) {
        $qualifying = 0
        $reportedFuture = $last.Reported
        $futureEbit = $last.EBIT
        $threshold = $swissThresholdEur * $usdPerEur
        for ($p = 11; $p -le 600; $p++) {
            $reportedFuture *= 1 + $g
            $futureEbit *= 1 + $g
            if ($qualifying -eq 2) { $scope = $p; break }
            if ($reportedFuture -ge $threshold) { $qualifying++ }
        }
        if ($scope -gt 0) {
            $topupPct = ($minimumSwissRate-$swissTax) * (1-$swissExcludedShare)
            # Present value each positive Swiss component. Unlike consolidated EBIT,
            # the twelve-million-dollar US floor is nominal in the underlying model.
            $variableTopup = $futureEbit * (1-$case.US) * $topupPct / ($Rate-$g)
            $fixedUsOffset = $usBaseTaxableIncome * $topupPct / $Rate
            $pvTopup10 = ($variableTopup - $fixedUsOffset) *
                (1 - $g / $Rate) / (Get-DiscountDenominator $Rate ($scope-11))
        }
    }
    $terminal = $perpetuity + $pvTaxShield10 - $pvVertex10 - $pvTopup10
    $pvTerminal = $terminal / (Get-DiscountDenominator $Rate 10)
    $raw = ($pvOwners + $pvTerminal + $excess)/$shares
    [pscustomobject]@{
        Id=$Id; Raw=$raw; Share=[Math]::Max([decimal]0,$raw); ExplicitPV=$pvOwners; NormalTV=$perpetuity
        Shield10=$pvTaxShield10; Offset10=$pvVertex10; Topup10=$pvTopup10; Scope=$scope; TerminalPV=$pvTerminal
        NOPAT=$nopat; Investment=$termInvestment; P1=$rows[0]; P7=$rows[6]; P10=$last; Rows=$rows
    }
}

$distressCashUsed = [decimal]0
foreach ($burn in $distressBurn) { $distressCashUsed += $burn }
$estate = $cashAtCutoff - $distressCashUsed + $distressRights + $distressNetPhysicalProceeds
$claims = $faceDebt + $distressAccruedInterest + $distressLeaseAndExit + $distressOtherClaims
$rawDistress = ($estate - $claims) / (Get-DiscountDenominator $discountRate $distressYear) / $shares

'Known-answer checks passed. USD millions unless per share.'
[pscustomobject]$ttm | Format-List
[pscustomobject]@{
    Rate=$discountRate; Cutoff=$valuationDate; Shares=$shares; CashAtCutoff=$cashAtCutoff; InterestReserve=$reservedInterest
    Excess=$excess; Q4EBIT=$q4Operations; LatestCapital=$septOperatingCapital; L=$leverage; OpeningCapital=$startCapital
    GrossL=$bookDebt/($bookDebt+$bookEquity); FY23to25ROIC=($historicReturns -join ', ')
    DistressEstate=$estate; DistressClaims=$claims; DistressRaw=$rawDistress
} | Format-List
$weighted = [decimal[]]::new(4)
$probability = $distressProbability
foreach ($id in $cases.Keys) {
    $p = $cases[$id].Probability
    $probability += $p
    $old = Measure-Outcome $id $discountRate $false $false $false $false $false
    $credit = Measure-Outcome $id $discountRate $false $false $true $false $false
    $vintages = Measure-Outcome $id $discountRate $false $false $true $true $false
    $final = Measure-Outcome $id $discountRate $false $false $true $true $true
    $down = Measure-Outcome $id ($discountRate-[decimal]0.01) $false $false $true $true $true
    $up = Measure-Outcome $id ($discountRate+[decimal]0.01) $false $false $true $true $true
    $noNew = Measure-Outcome $id $discountRate $true $false $true $true $true
    $frozen = Measure-Outcome $id $discountRate $false $true $true $true $true
    [decimal]$grossFunding = 0
    [decimal]$netFunding = 0
    foreach ($row in $old.Rows) {
        $grossFunding -= [Math]::Min([decimal]0, $row.CashToOwners)
        $netFunding -= $row.CashToOwners
    }
    $weighted[0] += $p * $old.Share
    $weighted[1] += $p * $credit.Share
    $weighted[2] += $p * $vintages.Share
    $weighted[3] += $p * $final.Share
    [pscustomobject]@{
        Id=$id; Original=$old.Share; Credit=$credit.Share; Vintages=$vintages.Share; Corrected=$final.Share
        CreditEffect=$credit.Share-$old.Share; VintageEffect=$vintages.Share-$credit.Share
        TopupEffect=$final.Share-$vintages.Share
        Minus=$down.Share; Plus=$up.Share; NoNew=$noNew.Share; Frozen=$frozen.Share; FrozenRaw=$frozen.Raw
        OldExplicitPV=$old.ExplicitPV; NormalTV=$old.NormalTV; OldShield10=$old.Shield10
        CorrectedShield10=$final.Shield10; Offset10=$old.Offset10; Topup10=$final.Topup10; Scope=$final.Scope
        TerminalPV=$final.TerminalPV; NOPAT11=$old.NOPAT; Investment11=$old.Investment
        P1OperatingIncome=$old.P1.EBIT; P1OwnerCash=$old.P1.CashToOwners
        P10Growth=$old.P10.Recurring/$old.Rows[8].Recurring-1; P10CoreInvestment=$old.P10.NetInv-$old.P10.VertexOffset
        GrossFunding=$grossFunding; NetFunding=$netFunding
    } | Format-List
    $old.Rows | Select-Object Period, @{N='Revenue';E={ '{0:F3}' -f $_.Revenue }},
        @{N='EBIT';E={ '{0:F3}' -f $_.EBIT }}, @{N='NetIncome';E={ '{0:F3}' -f $_.NI }},
        @{N='Investment';E={ '{0:F3}' -f $_.NetInv }}, @{N='NetDebt';E={ '{0:F3}' -f $_.NetDebt }},
        @{N='OwnerCF';E={ '{0:F3}' -f $_.CashToOwners }}, @{N='Assets';E={ '{0:F3}' -f $_.Assets }},
        @{N='Liabilities';E={ '{0:F3}' -f $_.Liabilities }}, @{N='Equity';E={ '{0:F3}' -f $_.Equity }} |
        Format-Table -AutoSize | Out-String -Width 180
}
if ($probability -ne 1) { throw 'Probabilities fail to sum to 1.' }
[pscustomobject]@{
    Original=$weighted[0]; Credit=$weighted[1]; Vintages=$weighted[2]; Corrected=$weighted[3]
    CreditEffect=$weighted[1]-$weighted[0]; VintageEffect=$weighted[2]-$weighted[1]; TopupEffect=$weighted[3]-$weighted[2]
} | Format-List
