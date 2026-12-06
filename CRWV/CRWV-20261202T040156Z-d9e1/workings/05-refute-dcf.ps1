param(
    [ValidateSet('Audit','Corrected','All')][string]$Run = 'All',
    [switch]$VerifyReference
)

# Independent Stage 05 reconstruction. USD billions except per-share data and MW yields.
# Financial inputs come from the filings noted below. Forecast series are driver inputs
# stated in Stages 03 and 04. This script does not execute either earlier model.
$ErrorActionPreference = 'Stop'
$rate = [decimal]0.0506 + [decimal]0.0462
$shock = [decimal]0.01
$growth = [decimal]0.03
$eqCashFloor = [decimal]1.25
$scaleCash = [decimal]0.025
$fedRate = [decimal]0.21
$localRate = [decimal]0.04
$incomeTax = $fedRate + $localRate
$amort = [decimal]0.12
$advance = [decimal]0.82
$runoffCoverage = [decimal]1.35
$freezeYear = 7
$givenReturn = [decimal]0.15
$earningsTaxFloor = [decimal]0.001
$interestLimit = [decimal]0.30
$carryUseLimit = [decimal]0.80
$oldLossAnnualLimit = [decimal]0.80
$stateLossAnnualLimit = [decimal]0.15
$stateLossTaxRate = [decimal]0.025
$creditUseLimit = [decimal]0.75
$initialFederalLoss = [decimal]4.3
$initialStateLoss = [decimal]0.905
$initialFederalCredit = [decimal]0.063
$initialStateCredit = [decimal]0.013

# CoreWeave September 2026 Form 10-Q cover, balance sheet and Notes 3-5, 8, 10-13.
$ordinary = [decimal]0.465847732 + [decimal]0.090277992
$options = [decimal]0.023
$rsus = [decimal]0.030
$issuedRsas = [decimal]0.001
$warrants = [decimal]0.004
$debtPrincipal = [decimal]47.505
$recourse = [decimal]41.600
$nonrecourse = [decimal]5.273
$financeLease = [decimal]0.649
$filedEquity = [decimal]4.025
$liquid = [decimal]4.122 + [decimal]0.062
$restricted = [decimal]2.282
$private = [decimal]0.356
$filedPpe = [decimal]56.778
$receivables = [decimal]4.280
$prepaid = [decimal]0.937
$ap = [decimal]2.928
$accrual = [decimal]5.641
$accruedInterest = [decimal]0.618
$ordinaryOtherCurrent = [decimal]0.100
$filedDeposits = [decimal]2.269 + [decimal]7.733 + [decimal]1.915
$rouNet = [decimal]18.922 - [decimal]18.697
$otherAssets = [decimal]2.764
$intangiblesAndGoodwill = [decimal]1.334
$otherLiabilities = [decimal]0.651
$capitalizedInterestNineMonths = [decimal]0.230
$grossPpeAdditionsNineMonths = [decimal]30.613

# CoreWeave FY2025 Form 10-K and Q3 2026 Form 10-Q, statements of operations,
# cash flows and notes. Each history row is FY25, nine months 2025, nine months 2026.
$history = [ordered]@{
    Sales = [decimal[]](5.131,3.559,8.314)
    EBIT = [decimal[]](-.046,.044,.014)
    ConsolidatedNI = [decimal[]](-1.167,-.715,-2.075)
    CommonNI = [decimal[]](-1.196,-.744,-2.075)
    Interest = [decimal[]](1.229,.841,2.022)
    DA = [decimal[]](2.454,1.633,4.429)
    SBC = [decimal[]](.630,.473,.478)
    CapitalizedSBC = [decimal[]](.059,.043,.056)
    CashCapex = [decimal[]](10.309,6.249,23.558)
    ManagementCapex = [decimal[]](14.886,6.645,30.650)
    ContributionsFromDeferredRevenue = [decimal[]](4.174,1.402,3.492)
    ReceivableCash = [decimal[]](-2.749,-1.253,-1.134)
    PrepaidCash = [decimal[]](-.784,-.516,-1.053)
    VendorAndAccrualCash = [decimal[]](.253,.333,.613)
    LeaseLiabilityCash = [decimal[]](-.262,-.181,-.295)
    CFO = [decimal[]](3.058,1.499,5.638)
    AcquisitionsCash = [decimal[]](.108,.056,0)
    NetProceedsFromDebt = [decimal[]](11.829,7.517,27.048)
    DebtRepayment = [decimal[]](3.399,2.979,7.563)
}
# FY25 did not separately disclose this cash-flow line, so only the nine-month
# comparison is used to measure the identifiable change in JV/VIE reinvestment.
$jvCashNine2026 = [decimal]0.960
$jvCashNine2025 = [decimal]0.033
$aws = [ordered]@{Op2023=[decimal]24.631; Op2024=[decimal]39.834; Op2025=[decimal]45.606;
    Assets2023=[decimal]108.533; Assets2024=[decimal]155.953; Assets2025=[decimal]252.588}
$q3Sales = [decimal]3.661
$q3Ebit = [decimal]0.207
$q3Sbc = [decimal]0.160
$q3Interest = [decimal]0.846
$fy2026Revenue = [decimal]13.150
$exitAnnualSales = [decimal]20.500
$fy2026Capex = [decimal]38.000
$fallDa = [decimal]1.400
$fallEbit = [decimal]0.250
$q4InterestExpense = [decimal]1.100
$fallTax = [decimal]0.005
$fallNewDeposits = [decimal]0.700
$fallOther = [decimal]0.150
$fallDraws = [decimal]2.600
$fallRepayments = [decimal]1.600
$stage04Weighted = [decimal]'32.633397472588799013637658236'
$stage04RawPerShare = [ordered]@{
    A=[decimal](-51.73589920); B=[decimal]163.16698736
    C=[decimal](-66.98788043); D=[decimal](-36.00883638)
}

# The zero first entries below are supplied by the December / Jan-Nov stub.
$paths = [ordered]@{
    A = @{
        Name='Merchant Compute'; Probability=[decimal]0.50; JanGw=[decimal]2; JanYield=[decimal]13.45
        JanServices=[decimal]0; AnnualCapex=[decimal]38; OriginalReturn=[decimal]0
        Gw=[decimal[]](0,2.75,3.60,4.35,5,5.85,6.75,7.60,8.35,9)
        Yield=[decimal[]](0,13.5,13,12.5,12,12,11.8,11.65,11.5,11)
        Services=[decimal[]](0,0,0,0,0,0,0,0,0,0)
        ComputeCost=[decimal[]](.36,.355,.38,.39,.41,.42,.43,.445,.455,.465)
        ServiceCost=[decimal]0.25
        Depr=[decimal[]](.43,.415,.4,.39,.375,.355,.34,.325,.31,.30)
        Research=[decimal[]](.045,.043,.041,.04,.038,.036,.035,.034,.034,.034)
        Selling=[decimal[]](.018,.019,.02,.021,.022,.022,.022,.022,.022,.022)
        General=[decimal[]](.06,.053,.05,.048,.046,.044,.042,.04,.039,.039)
        SBC=[decimal[]](.04,.036,.033,.032,.031,.03,.029,.028,.027,.027)
        Capex=[decimal[]](0,43,44,41,38,37,37,36,35,0)
        WC=[decimal[]](-.04,.005,.025,.04,.05,.055,.06,.06,.06,.06)
        Deposits=[decimal[]](18.5,21,22,22,22,23,24,25,26,26.8)
        Other=[decimal[]](1,1.2,1.1,.8,.6,.5,.45,.35,.3,.25)
        Coupon=[decimal[]](.09,.09,.0875,.084,.082,.08,.08,.079,.078,.078)
        Eligible=[decimal[]](.84,.84,.83,.82,.81,.8,.79,.78,.77,.76)
        SoldBook=[decimal[]](0,0,0,0,0,0,0,0,0,0); Recovery=[decimal]0
        Weigh5=[decimal]60; Weigh10=[decimal]100
    }
    B = @{
        Name='Embedded Platform'; Probability=[decimal]0.20; JanGw=[decimal]2; JanYield=[decimal]13.45
        JanServices=[decimal]0.35; AnnualCapex=[decimal]39; OriginalReturn=$givenReturn
        Gw=[decimal[]](0,2.85,3.80,4.80,5.60,6.80,8.25,9.70,10.65,11)
        Yield=[decimal[]](0,13.8,14,14,14,13.8,13.7,13.5,13.25,13)
        Services=[decimal[]](0,1,1.8,2.25,3,3.8,4.3,4.4,4.65,5)
        ComputeCost=[decimal[]](.36,.35,.36,.37,.385,.397,.407,.42,.43,.44)
        ServiceCost=[decimal]0.27
        Depr=[decimal[]](.425,.412,.39,.365,.34,.32,.298,.28,.267,.255)
        Research=[decimal[]](.048,.049,.05,.051,.052,.053,.054,.055,.055,.055)
        Selling=[decimal[]](.019,.021,.023,.025,.028,.03,.031,.031,.032,.032)
        General=[decimal[]](.06,.053,.05,.047,.044,.041,.039,.038,.037,.037)
        SBC=[decimal[]](.043,.042,.041,.04,.039,.038,.037,.036,.035,.035)
        Capex=[decimal[]](0,46,52,55,56,58,60,62,61,0)
        WC=[decimal[]](-.04,0,.02,.035,.045,.05,.055,.055,.055,.055)
        Deposits=[decimal[]](19,23,27,30,32,36,42,48,52,54)
        Other=[decimal[]](1.1,1.4,1.5,1.6,1.5,1.35,1.2,1.1,1,.95)
        Coupon=[decimal[]](.09,.0875,.083,.08,.077,.075,.073,.072,.072,.072)
        Eligible=[decimal[]](.84,.83,.81,.79,.77,.76,.75,.74,.74,.74)
        SoldBook=[decimal[]](0,0,0,0,0,0,0,0,0,0); Recovery=[decimal]0
        Weigh5=[decimal]95; Weigh10=[decimal]200
    }
    C = @{
        Name='Capacity Harvest'; Probability=[decimal]0.15; JanGw=[decimal]1.92; JanYield=[decimal]13.20
        JanServices=[decimal]0; AnnualCapex=[decimal]34; OriginalReturn=[decimal]0
        Gw=[decimal[]](0,2.65,3.10,2.90,2.50,2.20,1.85,1.55,1.45,1.50)
        Yield=[decimal[]](0,12.75,12,11.5,10,9.4,8.9,8.1,8.12,8)
        Services=[decimal[]](0,0,0,0,0,0,0,0,0,0)
        ComputeCost=[decimal[]](.37,.39,.425,.47,.50,.52,.535,.54,.54,.53)
        ServiceCost=[decimal]0.25
        Depr=[decimal[]](.43,.42,.405,.395,.39,.37,.355,.33,.30,.28)
        Research=[decimal[]](.044,.043,.04,.037,.032,.03,.025,.023,.023,.023)
        Selling=[decimal[]](.019,.02,.021,.021,.02,.02,.02,.02,.02,.02)
        General=[decimal[]](.065,.062,.063,.066,.07,.072,.07,.066,.058,.055)
        SBC=[decimal[]](.04,.037,.034,.032,.03,.028,.027,.026,.025,.025)
        Capex=[decimal[]](0,21,12,7,5,4,3.6,3.5,3.5,0)
        WC=[decimal[]](-.04,.015,.03,.045,.05,.055,.06,.06,.06,.06)
        Deposits=[decimal[]](16,16.5,15.5,13,10,8,6,4.5,3.8,3.8)
        Other=[decimal[]](.7,.55,.35,.2,.15,.1,.1,.08,.08,.08)
        Coupon=[decimal[]](.09,.095,.10,.10,.095,.092,.09,.088,.085,.085)
        Eligible=[decimal[]](.81,.70,.60,.55,.5,.5,.5,.5,.5,.5)
        SoldBook=[decimal[]](0,0,4,7,9,9,8,6,2,0); Recovery=[decimal]0.70
        LegacyDebt=[decimal[]](0,0,0,0,0,30,20,12,5,0)
        Weigh5=[decimal]25; Weigh10=[decimal]12
    }
}
$bServiceYield = [decimal]3.50
$distressWeight = [decimal]0.15
$ppeRecovery = [decimal]0.55
$arRecovery = [decimal]0.85
$otherRecovery = [decimal]0.45
$privateRecovery = [decimal]0.50
$depositClaimFraction = [decimal]0.25
$leaseClaims = [decimal]4.0
$exitCosts = [decimal]1.5

$factor = [decimal]1
foreach ($period in 1..2) { $factor *= [decimal]1.10 }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Known discount check failed.' }

$trailing = [ordered]@{}
foreach ($key in $history.Keys) {
    $filed = $history[$key]
    $trailing[$key] = $filed[0] + $filed[2] - $filed[1]
}
$nonDepositWcUse = -($trailing.ReceivableCash + $trailing.PrepaidCash + $trailing.VendorAndAccrualCash)
$trailingNetBorrow = $trailing.NetProceedsFromDebt - $trailing.DebtRepayment
$knownOtherInvestment = $trailing.AcquisitionsCash + $jvCashNine2026 - $jvCashNine2025
$trailingFormulaCheck = $trailing.CommonNI + $trailing.DA - $trailing.CashCapex - $nonDepositWcUse +
    $trailing.ContributionsFromDeferredRevenue + $trailing.LeaseLiabilityCash - $knownOtherInvestment + $trailingNetBorrow
$filedDebt = $recourse + $nonrecourse + $financeLease
$filedCapital = $filedDebt + $filedEquity - ($liquid - $eqCashFloor + $private)
$leverage = $filedDebt / $filedCapital
$financingClassCapital = $filedCapital + $accruedInterest
$financingClassLeverage = $filedDebt / $financingClassCapital
$capInterestRatio = $capitalizedInterestNineMonths / $grossPpeAdditionsNineMonths
$revenueDecember = $exitAnnualSales / 12
$remainingFiscalSales = $fy2026Revenue - $history.Sales[2]
$unbuiltQ4 = $fy2026Capex - $history.ManagementCapex[2]
$projectAdditionsDecember = $unbuiltQ4 / 3
$projectAdditionsOctNov = $unbuiltQ4 - $projectAdditionsDecember
$fallNetDebt = $fallDraws - $fallRepayments
$fallNI = $fallEbit - $q4InterestExpense * 2 / 3 - $fallTax
$fallOwner = $fallNI + $fallDa - $projectAdditionsOctNov + $fallNewDeposits - $fallOther + $fallNetDebt
$liquidityAtValuation = $liquid + $fallOwner
$excessAssets = [math]::Max([decimal]0, $liquidityAtValuation - $eqCashFloor) + $private
$starting = [ordered]@{
    Ppe = $filedPpe + $projectAdditionsOctNov - $fallDa
    WC = $receivables + $prepaid + $eqCashFloor - $ap - $accrual
    Deposits = $filedDeposits + $ordinaryOtherCurrent + $fallNewDeposits
    Other = $restricted + $rouNet + $otherAssets - $private + $intangiblesAndGoodwill - $otherLiabilities + $fallOther
    Debt = $filedDebt + $fallNetDebt
}
$starting.Capital = $starting.Ppe + $starting.WC - $starting.Deposits + $starting.Other
$starting.Equity = $starting.Capital - $starting.Debt
if ($filedCapital -ne $starting.Capital - ($projectAdditionsOctNov - $fallDa - $fallNewDeposits + $fallOther)) {
    throw 'Opening capital reconciliation failed.'
}
$sumProbability = $distressWeight
foreach ($path in $paths.Values) { $sumProbability += $path.Probability }
if ($sumProbability -ne [decimal]1) { throw 'Probability reconciliation failed.' }

function Use-CashTax {
    param([decimal]$Ebit,[decimal]$Da,[decimal]$Interest,[decimal]$Sales,
        [System.Collections.IDictionary]$TaxAttributes)

    $deductionRoom = [math]::Max([decimal]0, ($Ebit + $Da) * $interestLimit)
    $interestAvailable = $Interest + $TaxAttributes.SuspendedInterest
    $interestAllowed = [math]::Min($interestAvailable, $deductionRoom)
    $TaxAttributes.SuspendedInterest = $interestAvailable - $interestAllowed
    $federalPreNol = $Ebit - $interestAllowed
    $positiveFederal = [math]::Max([decimal]0, $federalPreNol)
    $lossRoom = $positiveFederal * $carryUseLimit
    $usedOldLoss = [math]::Min($lossRoom, [math]::Min($TaxAttributes.OldLoss, $oldLossAnnualLimit))
    $usedNewLoss = [math]::Min($lossRoom - $usedOldLoss, $TaxAttributes.NewLoss)
    $TaxAttributes.OldLoss -= $usedOldLoss
    $TaxAttributes.NewLoss = $TaxAttributes.NewLoss - $usedNewLoss - [math]::Min([decimal]0, $federalPreNol)
    $federalTax = ($positiveFederal - $usedOldLoss - $usedNewLoss) * $fedRate
    $creditUsed = [math]::Min($TaxAttributes.Credit, $federalTax * $creditUseLimit)
    $TaxAttributes.Credit -= $creditUsed
    $pretaxPositive = [math]::Max([decimal]0, $Ebit - $Interest)
    $stateLossUsed = [math]::Min($TaxAttributes.StateLoss, [math]::Min($pretaxPositive, $stateLossAnnualLimit))
    $TaxAttributes.StateLoss -= $stateLossUsed
    $local = [math]::Max($Sales * $earningsTaxFloor, $pretaxPositive * $localRate - $stateLossUsed * $stateLossTaxRate)
    $stateCreditUsed = [math]::Min($TaxAttributes.StateCredit, $local - $Sales * $earningsTaxFloor)
    $TaxAttributes.StateCredit -= $stateCreditUsed
    $federalTax - $creditUsed + $local - $stateCreditUsed
}

function Measure-Path {
    param([string]$Id,[decimal]$Discount,[decimal]$Shares,[string]$Stress,
        [bool]$CorrectInterest,[bool]$RemoveReturnPremium,[bool]$ClassCustomerLiabilities,
        [bool]$ClassAccruedInterest,[bool]$ClassTaxCredits)

    $p = $paths[$Id]
    $returns = $p.OriginalReturn
    if ($RemoveReturnPremium -or $returns -eq 0) {
        $returns = $Discount
        $fadeReturn = $rate
    }
    else {
        $fadeReturn = $returns
    }
    $levy = [ordered]@{OldLoss=$initialFederalLoss; NewLoss=[decimal]0; StateLoss=$initialStateLoss;
        Credit=$initialFederalCredit; StateCredit=$initialStateCredit; SuspendedInterest=[decimal]0}
    if (!$ClassTaxCredits) {
        $levy.Credit += $levy.StateCredit
        $levy.StateCredit = [decimal]0
    }
    $ledger = [ordered]@{Ppe=$starting.Ppe; WC=$starting.WC; Deposits=$starting.Deposits;
        Other=$starting.Other; Debt=$starting.Debt; Equity=$starting.Equity;
        InterestPayable=[decimal]0}
    if ($ClassCustomerLiabilities) {
        $ledger.WC -= $ordinaryOtherCurrent
        $ledger.Deposits -= $ordinaryOtherCurrent
    }
    $marginalLeverage = $leverage
    if ($ClassAccruedInterest) {
        $ledger.WC += $accruedInterest
        $ledger.InterestPayable = $accruedInterest
        $marginalLeverage = $financingClassLeverage
    }
    $lastSales = $fy2026Revenue
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $maximumBalanceError = [decimal]0
    $externalCash = [decimal]0
    $periods = foreach ($i in 0..9) {
        $year = $i + 1
        $compute = $p.Gw[$i] * $p.Yield[$i]
        $fullService = $p.Gw[$i] * $p.Services[$i]
        $service = $fullService
        $additions = $p.Capex[$i]
        if ($Id -eq 'B') { $service = $fullService * $bServiceYield / 5 }
        if ($i -eq 0) {
            $compute = $revenueDecember + ($p.JanGw * $p.JanYield * 11 / 12)
            $fullService = $p.JanServices
            $service = $fullService
            $additions = $projectAdditionsDecember + ($p.AnnualCapex * 11 / 12)
        }
        $sales = $compute + $service
        $da = ($compute + $fullService) * $p.Depr[$i]
        $delivery = $compute * $p.ComputeCost[$i] + $service * $p.ServiceCost
        $operatingCosts = ($p.Research[$i] + $p.Selling[$i] + $p.General[$i]) * $sales
        $newWC = ($p.WC[$i] * $sales) + [math]::Max($eqCashFloor, $scaleCash * $sales)
        $customerFunds = $p.Deposits[$i]
        $otherUses = $p.Other[$i]
        $interestExcludedFromCapex = [decimal]0
        if ($CorrectInterest -and $i -lt 9) {
            $interestExcludedFromCapex = $additions * $capInterestRatio
            $additions -= $interestExcludedFromCapex
        }
        if ($Stress -eq 'Freeze' -and $year -gt $freezeYear) {
            $da = $sales * $anchor.DaShare
            $delivery = $sales * $anchor.DirectShare
            $operatingCosts = $sales * $anchor.OpExShare
            $additions = $sales * $anchor.CapexShare
            $newWC = $sales * $anchor.WcShare
            $customerFunds = $sales * $anchor.DepositShare
            $interestExcludedFromCapex = [decimal]0
        }
        $ebit = $sales - $delivery - $da - $operatingCosts
        if ($i -eq 9 -and $Stress -ne 'Freeze') {
            $steadyNopat = $ebit * (1 - $incomeTax)
            $steadyWc = ($newWC - $customerFunds) * (1 - 1 / (1 + $growth))
            $additions = $da + $steadyNopat * $growth / $fadeReturn - $steadyWc - $otherUses
        }
        $saleProceeds = $p.SoldBook[$i] * $p.Recovery
        $netWC = $newWC - $ledger.WC + $ledger.Deposits - $customerFunds
        $operatingUse = $additions - $saleProceeds - $da + $netWC + $otherUses
        $interest = $p.Coupon[$i] * $ledger.Debt
        $taxes = Use-CashTax $ebit $da $interest $sales $levy
        $netIncome = $ebit - $interest - $taxes
        $creditLine = $additions * $p.Eligible[$i] * $advance - $ledger.Debt * $amort
        if ($operatingUse -lt 0) {
            $netLoan = [math]::Max(-$ledger.Debt, $marginalLeverage * $operatingUse)
        }
        elseif ($Stress -eq 'CashOnly') {
            $netLoan = [decimal]0
        }
        else {
            $netLoan = [math]::Max([decimal]0, [math]::Min($creditLine, $marginalLeverage * $operatingUse))
        }
        if ($Id -eq 'C' -and $year -ge 6) {
            $remainingDebtLimit = $p.LegacyDebt[$i] + (
                [math]::Max([decimal]0, $ebit * (1 - $incomeTax)) / ($runoffCoverage * ($p.Coupon[$i] + $amort)))
            $netLoan = [math]::Min($netLoan, $remainingDebtLimit - $ledger.Debt)
        }
        # Existing accrued interest is a separate financing payable.
        # The opening payable is settled in P1. Current interest is paid as incurred.
        $interestPayablePaid = $ledger.InterestPayable
        $allNetBorrowing = $netLoan - $interestPayablePaid
        $ownerCash = $netIncome + $da - ($additions - $saleProceeds) - $netWC - $otherUses + $allNetBorrowing
        $ledger.Equity += $netIncome - ($p.SoldBook[$i] - $saleProceeds) - $ownerCash
        $ledger.Debt += $netLoan
        $ledger.InterestPayable -= $interestPayablePaid
        $ledger.Ppe += $additions - $p.SoldBook[$i] - $da
        $ledger.WC = $newWC
        $ledger.Deposits = $customerFunds
        $ledger.Other += $otherUses
        $capital = $ledger.Ppe + $ledger.WC + $ledger.Other - $ledger.Deposits
        $maximumBalanceError = [math]::Max($maximumBalanceError,
            [math]::Abs($capital - $ledger.Debt - $ledger.InterestPayable - $ledger.Equity))
        if ($ledger.Ppe -lt 0 -or $ledger.Debt -lt 0) { throw "Negative closing PP&E/debt at $Id P$year." }
        $externalCash += [math]::Max([decimal]0, -$ownerCash)
        $discountFactor *= 1 + $Discount
        $pv += $ownerCash / $discountFactor
        $row = [pscustomobject][ordered]@{
            Period=$year; Sales=$sales; Growth=$sales / $lastSales - 1; Compute=$compute; Service=$service
            Direct=$delivery; OpEx=$operatingCosts; SBCMemo=$sales * $p.SBC[$i]
            EBIT=$ebit; EBITMargin=$ebit / $sales; DA=$da; Interest=$interest; Tax=$taxes; NI=$netIncome
            Capex=$additions; CapInterestRemoved=$interestExcludedFromCapex; SoldBook=$p.SoldBook[$i]
            SaleCash=$saleProceeds; WCI=$netWC; OtherReinvestment=$otherUses; NetInvestment=$operatingUse
            LoanNet=$netLoan; InitialFinancingPayablePaid=$interestPayablePaid; Borrowing=$allNetBorrowing
            OwnerCash=$ownerCash; PVCash=$ownerCash / $discountFactor
            PPENet=$ledger.Ppe; WC=$ledger.WC; Deposits=$ledger.Deposits; OtherAssets=$ledger.Other
            Capital=$capital; Debt=$ledger.Debt; Equity=$ledger.Equity
            FederalNOL=$levy.NewLoss + $levy.OldLoss; InterestCarry=$levy.SuspendedInterest
            DaShare=$da / $sales; DirectShare=$delivery / $sales; OpExShare=$operatingCosts / $sales
            CapexShare=$additions / $sales; WcShare=$newWC / $sales; DepositShare=$customerFunds / $sales
        }
        if ($year -eq $freezeYear) { $anchor = $row }
        $lastSales = $sales
        $row
    }
    if ($maximumBalanceError -gt [decimal]0.000000001) { throw "Balance check failed for $Id." }
    $last = $periods[-1]
    $termRevenue = $last.Sales * (1 + $growth)
    $termEbit = $termRevenue * $last.EBITMargin
    $termNopat = $termEbit * (1 - $incomeTax)
    $termInterest = $p.Coupon[-1] * $last.Debt
    $termPretax = $termEbit - $termInterest
    $termTax = [math]::Max([decimal]0, $termPretax) * $incomeTax
    $termNi = $termPretax - $termTax
    $termDepr = $termRevenue * $last.DaShare
    $termWC = ($last.WC - $last.Deposits) * $growth
    $termOther = $last.OtherReinvestment * (1 + $growth)
    $termInvest = $termNopat * ($growth / $returns)
    if ($Stress -eq 'Freeze') {
        $termInvest = $termRevenue * $anchor.CapexShare - $termDepr + $termWC + $termOther
    }
    $termCapex = $termInvest + $termDepr - $termWC - $termOther
    $termLoan = $marginalLeverage * $termInvest
    if ($Stress -eq 'CashOnly') { $termLoan = [math]::Min([decimal]0, $termLoan) }
    $termCF = $termNi - $termInvest + $termLoan
    $termValue = $termCF / ($Discount - $growth)
    $pvTerm = $termValue / $discountFactor
    $rawEquity = $pv + $pvTerm + $excessAssets
    $p10Nopat = $last.EBIT * (1 - $incomeTax)
    $debtGrowth = $null
    if ($last.Debt -gt 0) { $debtGrowth = $termLoan / $last.Debt }
    $removedInterestTotal = [decimal]0
    foreach ($row in $periods) { $removedInterestTotal += $row.CapInterestRemoved }
    [pscustomobject][ordered]@{
        Rows=$periods; P7=$anchor; PVExplicit=$pv; PVSustain=$pvTerm; RawEquity=$rawEquity
        RawPerShare=$rawEquity/$Shares; ShareValue=[math]::Max([decimal]0,$rawEquity/$Shares)
        TerminalSales=$termRevenue; TerminalEbit=$termEbit; TerminalNopat=$termNopat
        TerminalInterest=$termInterest; TerminalTax=$termTax; TerminalNI=$termNi; TerminalDA=$termDepr
        TerminalWC=$termWC; TerminalOther=$termOther; TerminalCapex=$termCapex
        TerminalInvestment=$termInvest; TerminalBorrowing=$termLoan; TerminalOwnerCash=$termCF
        TerminalValue=$termValue; R=$returns; FractionReinvested=$growth/$returns
        DiscountFactorP10=$discountFactor; PeakBalanceError=$maximumBalanceError; GrossCashSupport=$externalCash
        GrowthConsistentDebt=$termLoan/$growth; P10Debt=$last.Debt
        DebtGrowthAtTerminal=$debtGrowth
        P10ReturnOnAverageCapital=$p10Nopat/(($periods[8].Capital+$last.Capital)/2)
        AddedRevenueEBITMargin=($last.EBIT-$anchor.EBIT)/($last.Sales-$anchor.Sales)
        TotalCapInterestRemoved=$removedInterestTotal
        P5VsWeigh=$periods[4].Sales/$p.Weigh5-1; P10VsWeigh=$last.Sales/$p.Weigh10-1
    }
}

function Measure-Recovery {
    param([decimal]$Discount,[decimal]$Shares,[bool]$ClassCustomerLiabilities,[bool]$ClassAccruedInterest)
    $assets = ($liquidityAtValuation + $restricted) + $starting.Ppe * $ppeRecovery + $receivables * $arRecovery +
        ($otherAssets - $private + $fallOther) * $otherRecovery + $private * $privateRecovery
    $financeClaims = $debtPrincipal + $financeLease + $fallNetDebt
    $generalClaims = $ap + $accrual
    $customerClaims = $starting.Deposits
    if ($ClassCustomerLiabilities) {
        $customerClaims -= $ordinaryOtherCurrent
        $generalClaims += $ordinaryOtherCurrent
    }
    if ($ClassAccruedInterest) {
        $financeClaims += $accruedInterest
        $generalClaims -= $accruedInterest
    }
    $claims = $financeClaims + $generalClaims + $customerClaims * $depositClaimFraction + $leaseClaims + $exitCosts
    $equity = ($assets - $claims) / (1 + $Discount)
    [pscustomobject]@{Assets=$assets; Claims=$claims; FinanceClaims=$financeClaims; GeneralClaims=$generalClaims;
        CustomerClaims=$customerClaims*$depositClaimFraction; RawP1=$assets-$claims; RawEquity=$equity;
        BreakEvenPpeRecovery=($claims-$assets)/$starting.Ppe+$ppeRecovery
        RawPerShare=$equity/$Shares; ShareValue=[math]::Max([decimal]0,$equity/$Shares)}
}

function Measure-All {
    param([bool]$ShareFix,[bool]$InterestFix,[bool]$ReturnFix,[bool]$CustomerFix,
        [bool]$AccrualFix,[bool]$TaxCreditFix,[decimal]$Discount,[string]$Stress)
    $shares = $ordinary + $options + $rsus + $warrants
    if (!$ShareFix) { $shares += $issuedRsas }
    $run = [ordered]@{}
    $w = [decimal]0
    foreach ($id in $paths.Keys) {
        $run[$id] = Measure-Path $id $Discount $shares $Stress $InterestFix $ReturnFix $CustomerFix $AccrualFix $TaxCreditFix
        $w += $run[$id].ShareValue * $paths[$id].Probability
    }
    $run.D = Measure-Recovery $Discount $shares $CustomerFix $AccrualFix
    $run.Weighted = $w + $run.D.ShareValue * $distressWeight
    $run.Shares = $shares
    $run
}

function Write-Rows {
    param($Rows, [string[]]$Fields)
    '| ' + ($Fields -join ' | ') + ' |'
    '| ' + (($Fields | ForEach-Object {'---:'}) -join ' | ') + ' |'
    foreach ($item in $Rows) {
        $formatted = foreach ($field in $Fields) {
            if ($item.$field -is [decimal]) { '{0:F4}' -f $item.$field }
            else { $item.$field }
        }
        '| ' + ($formatted -join ' | ') + ' |'
    }
}

$original = Measure-All $false $false $false $false $false $false $rate 'Base'
$correctShares = Measure-All $true $false $false $false $false $false $rate 'Base'
$correctCapex = Measure-All $true $true $false $false $false $false $rate 'Base'
$correctReturn = Measure-All $true $true $true $false $false $false $rate 'Base'
$correctCustomer = Measure-All $true $true $true $true $false $false $rate 'Base'
$correctAccrual = Measure-All $true $true $true $true $true $false $rate 'Base'
$corrected = Measure-All $true $true $true $true $true $true $rate 'Base'
$scenarios = [ordered]@{Opening=$original; R1=$correctShares; R2=$correctCapex; R3=$correctReturn;
    R4=$correctCustomer; R5=$correctAccrual; R6=$corrected}
foreach ($key in $scenarios.Keys) {
    $set = $scenarios[$key]
    '{0}: Weighted {1:F8}, A {2:F8} (raw {3:F8}), B {4:F8}, C {5:F8} (raw {6:F8}), D {7:F8} (raw {8:F8})' -f
        $key,$set.Weighted,$set.A.ShareValue,$set.A.RawPerShare,$set.B.ShareValue,
        $set.C.ShareValue,$set.C.RawPerShare,$set.D.ShareValue,$set.D.RawPerShare
}
if ($VerifyReference) {
    if ([math]::Abs($original.Weighted - $stage04Weighted) -gt [decimal]0.000000001) {
        throw 'Stage 04 published value failed independent reproduction.'
    }
    foreach ($id in $stage04RawPerShare.Keys) {
        if ([math]::Abs($original[$id].RawPerShare - $stage04RawPerShare[$id]) -gt [decimal]0.00000001) {
            throw "Stage 04 value for $id failed independent reproduction."
        }
    }
}
if ($Run -in 'Audit','All') {
    [pscustomobject]$trailing | Format-List | Out-String | Write-Output
    [pscustomobject][ordered]@{
        TrailingWcUseExDeposits=$nonDepositWcUse; TrailingWCUseNetDeposits=$nonDepositWcUse-$trailing.ContributionsFromDeferredRevenue
        TrailingCapexLessCFO=$trailing.CashCapex-$trailing.CFO; CombinedWcLeaseUse=$nonDepositWcUse-$trailing.LeaseLiabilityCash
        TrailingNetCashBorrowing=$trailingNetBorrow; IdentifiableOtherInvestment=$knownOtherInvestment
        TrailingOwnerCashPartialFormula=$trailingFormulaCheck
        Q3SalesAnnualized=$q3Sales*4; Q3EBITMargin=$q3Ebit/$q3Sales; Q3SbcShare=$q3Sbc/$q3Sales
        Q3InterestAnnualized=$q3Interest*4; DecemberSales=$revenueDecember
        OctNovSales=$remainingFiscalSales-$revenueDecember; Dec2026Capex=$projectAdditionsDecember
        OctNovCapex=$projectAdditionsOctNov; OctNovNI=$fallNI; OctNovOwnerCF=$fallOwner
        ValuationLiquidity=$liquidityAtValuation; Excess=$excessAssets; ReportedCapital=$filedCapital
        StartingCapital=$starting.Capital; StartingDebt=$starting.Debt; StartingEquity=$starting.Equity
        Discount=$rate; Leverage=$leverage; SharesCorrected=$corrected.Shares
        CorrectedLeverage=$financingClassLeverage; CorrectedFiledCapital=$financingClassCapital
        CorrectedStartingCapital=$starting.Capital+$accruedInterest
        CorrectedStartingWC=$starting.WC-$ordinaryOtherCurrent+$accruedInterest
        CorrectedStartingDeposits=$starting.Deposits-$ordinaryOtherCurrent
        CapitalizedInterestRatio=$capInterestRatio; WeightSum=$sumProbability
        AwsAvgAssetReturn=($aws.Op2025*(1-$incomeTax))/(($aws.Assets2024+$aws.Assets2025)/2)
        AwsIncrement2025=(($aws.Op2025-$aws.Op2024)*(1-$incomeTax))/($aws.Assets2025-$aws.Assets2024)
        AwsIncrement2023To25=(($aws.Op2025-$aws.Op2023)*(1-$incomeTax))/($aws.Assets2025-$aws.Assets2023)
    } | Format-List | Out-String | Write-Output
    foreach ($id in $paths.Keys) {
        $x = $original[$id]
        'Audit {0}: P1 {1:F3}, P5 {2:F3} ({3:P2}), P10 {4:F3} ({5:P2}), P7 margin {6:P3}, P10 margin {7:P3}, PV explicit {8:F5}, PV terminal {9:F5}, max balance error {10:G}, gross owner cash support {11:F4}' -f
            $id,$x.Rows[0].Sales,$x.Rows[4].Sales,$x.P5VsWeigh,$x.Rows[9].Sales,$x.P10VsWeigh,
            $x.P7.EBITMargin,$x.Rows[9].EBITMargin,$x.PVExplicit,$x.PVSustain,$x.PeakBalanceError,$x.GrossCashSupport
        'Audit terminal {0}: NOPAT {1:F5}, investment {2:F5}, debt raised {3:F5}, opening debt {4:F5}, debt consistent with debt growing at g {5:F5}, NI {6:F5}, owner CF {7:F5}, TV {8:F5}, factor {9:F5}' -f
            $id,$x.TerminalNopat,$x.TerminalInvestment,$x.TerminalBorrowing,$x.P10Debt,$x.GrowthConsistentDebt,
            $x.TerminalNI,$x.TerminalOwnerCash,$x.TerminalValue,$x.DiscountFactorP10
    }
    $original.D | Format-List | Out-String | Write-Output
    $oldFreeze = Measure-All $false $false $false $false $false $false $rate 'Freeze'
    'Audit frozen raw / floored: A {0:F4}/{1:F4}, B {2:F4}/{3:F4}, C {4:F4}/{5:F4}' -f
        $oldFreeze.A.RawPerShare,$oldFreeze.A.ShareValue,$oldFreeze.B.RawPerShare,$oldFreeze.B.ShareValue,
        $oldFreeze.C.RawPerShare,$oldFreeze.C.ShareValue
}
if ($Run -in 'Corrected','All') {
    $minus = Measure-All $true $true $true $true $true $true ($rate-$shock) 'Base'
    $plus = Measure-All $true $true $true $true $true $true ($rate+$shock) 'Base'
    $noDebt = Measure-All $true $true $true $true $true $true $rate 'CashOnly'
    $freeze = Measure-All $true $true $true $true $true $true $rate 'Freeze'
    $sensRows = foreach ($id in @('A','B','C','D')) {
        [pscustomobject][ordered]@{
            ID=$id; Minus=$minus[$id].ShareValue; Plus=$plus[$id].ShareValue
            NoDebt=$noDebt[$id].ShareValue; Freeze=$freeze[$id].ShareValue
            RawMinus=$minus[$id].RawPerShare; RawPlus=$plus[$id].RawPerShare
            RawNoDebt=$noDebt[$id].RawPerShare; RawFreeze=$freeze[$id].RawPerShare
        }
    }
    Write-Rows $sensRows @('ID','Minus','Plus','NoDebt','Freeze','RawMinus','RawPlus','RawNoDebt','RawFreeze')
    $corrected.D | Format-List | Out-String | Write-Output
    foreach ($id in $paths.Keys) {
        $x = $corrected[$id]
        "Corrected $id"
        Write-Rows $x.Rows @('Period','Sales','EBIT','DA','Capex','CapInterestRemoved','WCI','OtherReinvestment',
            'NetInvestment','Borrowing','Interest','Tax','NI','OwnerCash','PVCash','PPENet','WC','Deposits','OtherAssets',
            'Capital','Debt','Equity','FederalNOL')
        $x | Select-Object -Property * -ExcludeProperty Rows,P7 | Format-List | Out-String | Write-Output
    }
}
