$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Sources: Treasury 11/30, Damodaran 11/01, FIS 09/30 Form 10-Q and 11/04 deck.
# Units are USD millions, except fees, shares in millions, and ratios.
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0441
$shares = [decimal]516.470244
$valuationDate = [datetime]'2026-11-30'
$sep = @{
    GrossDebt = 20769; Cash = 740; CommonEquity = 16228; Noncontrolling = 3
    Property = 1103; Software = 5119; Intangible = 4127; Goodwill = 25002; Contract = 1306
    TradeReceivables = 2357; OtherReceivables = 247; Prepaid = 1294; RestrictedCash = 25
    CurrentPayables = 2361; DeferredRevenue = 939; CurrentLease = 77; AccruedInterest = 93
    CurrentDerivatives = 96; SettlementAssets = 587; SettlementPayables = 638
    OtherAssets = 1840; OtherLiabilities = 1965; DeferredTax = 832
    DerivativeAssets = [decimal[]]@(65, 171, 51, 16)
    DerivativeLiabilities = [decimal[]]@(482, 326)
    EquityMethod = 13; EquitySecurities = 196; Earnout = 125
}
$minimumCash = [decimal]400
$trappedCash = [decimal]100

# Q4 derived from 2026 guidance and nine-month actuals. Other Q4 splits are estimates.
$q4 = @{
    FiscalRevenueLow = 13445; FiscalRevenueHigh = 13505; NineMonthRevenue = 10126
    FiscalEBITDALow = 5565; FiscalEBITDAHigh = 5605; NineMonthEBITDA = 4195
    FiscalCashExpensesLow = 680; FiscalCashExpensesHigh = 700; NineMonthCashExpenses = 382
    FiscalOrdinaryDA = 1400; NineMonthOrdinaryDA = 1038
    PurchaseAmortization = 320; IntangibleAmortization = 193; ContractAmortization = 100
    FiscalFreeCashFlowLow = 2150; FiscalFreeCashFlowHigh = 2250; NineMonthExTaxFCF = 1861
    BankRecurring = 2100; BankNonrecurring = 300; CapitalRecurring = 620; Corporate = 65
    NineBankSales = 7405; NineBankRecurring = 6285; NineCapitalSales = 2456
    NineCapitalRecurring = 1829; NineCorporate = 265; NinePrepaidRevenue = 61
    StockCompensation = 46; Capex = 365; WorkingCapital = 30; ContractAdditions = 115
    InterestRate = [decimal]0.044
}
$bridge = @{
    MonthsElapsed = 2; QuarterMonths = 3; MonthsFY27 = 11; FiscalMonths = 12
    SaleGrossProceeds = 100; SaleFriction = 10; SaleOperatingBookValue = 50
    DebtRepayment = 125; EstimatedTotalWorldpayCashTax = 700; WorldpayCashTaxPaidToSeptember = 477
}
$normalizedBookTax = [decimal]0.24
$nciIncome = [decimal]3
$preFadeYear = 7
$capexFade = [decimal[]]@(0,0,0,0,0,0,0,0.3333333333333333333333333333,0.6666666666666666666666666667,1)
$ordinaryDARate = [decimal[]]@(.115,.116,.117,.117,.1165,.116,.116,.1155,.115,.115)
$contractAmortRate = [decimal[]]@(.029,.030,.031,.032,.032,.032,.032,.032,.032,.032)
$purchaseAmort = [decimal[]]@(1200,1080,980,855,725,610,490,375,260,150)
$intangibleAmort = [decimal[]]@(710,630,575,495,410,335,250,185,115,65)
$cashTaxRate = [decimal[]]@(.13,.14,.155,.17,.185,.20,.215,.225,.235,.24)
$cashTaxAddbackWeight = [decimal[]]@(1,.9,.8,.7,.6,.5,.4,.3,.15,0)
$taxCarryBenefit = [decimal[]]@(15,12,9,6,3,0,0,0,0,0)
$credit = @{
    MaximumNetLeverage = [decimal]3.75; QualifiedCash = [decimal]350
    PrincipalOverCarryingValue = [decimal]274
}
$rail = @{
    Participants = [decimal[]]@(0,0,12,20,30,42,54,66,78,90)
    Transactions = [decimal[]]@(0,0,120,320,650,1150,1850,2650,3500,4500)
    PlatformFee = [decimal]2; FeePerTransaction = [decimal]0.06; Substitution = [decimal]0.15
    DirectMargin = [decimal[]]@(0,0,.48,.50,.53,.56,.58,.60,.62,.63)
    ExtraOverhead = [decimal[]]@(25,45,60,65,60,50,40,32,27,25)
    ExtraCapex = [decimal[]]@(40,70,90,95,90,80,70,60,55,50)
    ExtraDA = [decimal[]]@(0,8,20,38,57,75,82,85,79,68)
    ExtraNetWorkingCapitalRate = [decimal]0.10
}
$incumbent = @{
    BankRecurringGrowth = [decimal[]]@(.030,.045,.044,.042,.038,.035,.032,.030,.028,.027)
    BankNonrecurringGrowth = [decimal[]]@(-.110,-.020,-.020,-.010,0,.010,.015,.020,.023,.023)
    CapitalRecurringGrowth = [decimal[]]@(.050,.050,.047,.044,.041,.038,.034,.031,.029,.027)
    CapitalNonrecurringGrowth = [decimal[]]@(-.150,-.030,-.020,0,.010,.014,.018,.020,.022,.023)
    CorporateGrowth = [decimal[]]@(-.120,-.100,-.080,-.060,-.050,-.040,-.030,-.020,0,.010)
    BankRecurringGross = [decimal[]]@(.590,.593,.598,.603,.606,.608,.609,.610,.610,.610)
    BankNonrecurringGross = [decimal[]]@(.640,.636,.632,.629,.627,.625,.622,.621,.620,.620)
    CapitalRecurringGross = [decimal[]]@(.660,.661,.663,.664,.665,.666,.666,.667,.667,.667)
    CapitalNonrecurringGross = [decimal[]]@(.680,.674,.668,.665,.662,.660,.659,.658,.658,.658)
    SalesRate = [decimal[]]@(.075,.074,.074,.0735,.073,.073,.0725,.0725,.072,.072)
    ExpensedResearchRate = [decimal[]]@(.030,.031,.031,.031,.031,.031,.031,.031,.031,.031)
    AdminRate = [decimal[]]@(.078,.078,.077,.077,.076,.076,.076,.075,.075,.075)
    Integration = [decimal[]]@(450,340,260,220,190,170,160,150,145,145)
    CapexRate = [decimal[]]@(.112,.118,.117,.116,.114,.113,.112,.111,.110,.110)
    ContractAdditionRate = [decimal[]]@(.035,.036,.036,.035,.0345,.034,.034,.0335,.033,.033)
    WorkingCapitalRate = [decimal[]]@(.065,.067,.067,.067,.066,.065,.065,.064,.064,.064)
    InterestRate = [decimal[]]@(.047,.048,.049,.050,.050,.050,.050,.050,.050,.050)
}
$displacement = @{
    BankRecurringGrowth = [decimal[]]@(.020,.010,-.005,-.015,-.012,-.006,.001,.006,.012,.017)
    BankNonrecurringGrowth = [decimal[]]@(-.130,-.080,-.070,-.050,-.030,-.010,0,.010,.010,.014)
    CapitalRecurringGrowth = [decimal[]]@(.045,.030,.028,.025,.023,.021,.020,.019,.018,.018)
    CapitalNonrecurringGrowth = [decimal[]]@(-.160,-.070,-.050,-.040,-.020,0,.005,.008,.010,.014)
    CorporateGrowth = [decimal[]]@(-.180,-.140,-.110,-.080,-.060,-.040,-.025,-.015,0,.010)
    BankRecurringGross = [decimal[]]@(.587,.582,.574,.563,.554,.548,.546,.546,.546,.547)
    BankNonrecurringGross = [decimal[]]@(.635,.625,.615,.606,.599,.594,.590,.588,.588,.589)
    CapitalRecurringGross = [decimal[]]@(.659,.658,.656,.654,.652,.651,.651,.652,.653,.654)
    CapitalNonrecurringGross = [decimal[]]@(.677,.668,.660,.651,.646,.642,.639,.638,.638,.639)
    SalesRate = [decimal[]]@(.076,.077,.078,.078,.078,.077,.076,.075,.075,.075)
    ExpensedResearchRate = [decimal[]]@(.031,.033,.034,.035,.036,.036,.035,.035,.034,.034)
    AdminRate = [decimal[]]@(.079,.080,.081,.082,.082,.081,.080,.079,.078,.078)
    Integration = [decimal[]]@(495,425,380,335,300,270,240,220,200,185)
    CapexRate = [decimal[]]@(.118,.127,.128,.126,.123,.120,.118,.117,.116,.116)
    ContractAdditionRate = [decimal[]]@(.037,.038,.038,.037,.036,.035,.034,.033,.032,.032)
    WorkingCapitalRate = [decimal[]]@(.072,.078,.082,.083,.083,.082,.081,.080,.079,.078)
    InterestRate = [decimal[]]@(.0475,.051,.054,.057,.058,.058,.058,.057,.057,.057)
}
$corporateGrossMargin = [decimal]0.35
$sbcRate = [decimal]0.015
$scenarios = [ordered]@{
    A = @{ Name = 'Installed Base'; Probability = [decimal]0.60; Growth = [decimal]0.025; Return = [decimal]0.12; Drivers = $incumbent }
    B = @{ Name = 'Shared Bank Rails'; Probability = [decimal]0.07; Growth = [decimal]0.026; Return = [decimal]0.12; Drivers = $incumbent }
    C = @{ Name = 'Modular Displacement'; Probability = [decimal]0.30; Growth = [decimal]0.015; Return = [decimal]0; Drivers = $displacement }
    D = @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.03 }
}
$historical = @{
    Fis2024Debt = 11290; Fis2024Equity = 15700; Fis2024Cash = 834; Fis2024EquityMethod = 3858
    Fis2025Debt = 13082; Fis2025Equity = 13902; Fis2025Cash = 599; Fis2025EquityMethod = 3681
    Fis2025EBIT = 1741; Fis2025TaxRate = [decimal]0.225; FisTTMEBIT = 2119
    Peer2025Equity = [decimal]2130.832; Peer2025Debt = 0; Peer2025Cash = [decimal]101.953
    Peer2026Equity = [decimal]2051.949; Peer2026Debt = 40; Peer2026Cash = [decimal]12.056
    Peer2026EBIT = [decimal]635.033; PeerTaxRate = [decimal]0.24
}
$distress = @{
    Year = 3; Revenue = 12100; OperatingMargin = [decimal]0.17
    ReinvestmentNetOfDA = 250; PendingDebtPrincipal = 19500; PriorityAndRestructuring = 450
    FreeCashAtResolution = 100
}

$knownFactor = [decimal]1
for ($index = 0; $index -lt 2; $index++) {
    $knownFactor *= [decimal]1.1
}
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Known discount calculation failed.' }
$baseDiscountRate = $treasury + $equityPremium

function Sum-Decimal([decimal[]]$items) {
    $sum = [decimal]0
    foreach ($item in $items) { $sum += $item }
    $sum
}
function Assert-Close([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt [decimal]0.000000001) {
        throw "$label does not reconcile: $actual vs $expected"
    }
}
function Blend-FirstPeriod([decimal]$decemberQuarterAmount, [decimal]$nextFiscalAmount) {
    $decemberQuarterAmount / [decimal]$bridge.QuarterMonths +
        $nextFiscalAmount * [decimal]$bridge.MonthsFY27 / [decimal]$bridge.FiscalMonths
}

$hedgeAssets = Sum-Decimal $sep.DerivativeAssets
$hedgeLiabilities = Sum-Decimal $sep.DerivativeLiabilities
$netFixedFinancing = $hedgeLiabilities - $hedgeAssets + [decimal]$sep.AccruedInterest
$investments = [decimal]$sep.EquityMethod + [decimal]$sep.EquitySecurities
$heldCash = $minimumCash + $trappedCash
$sepGrossExcess = [decimal]$sep.Cash - $heldCash + $investments
$sepNwc = [decimal]$sep.TradeReceivables + [decimal]$sep.OtherReceivables +
    [decimal]$sep.Prepaid - [decimal]$sep.RestrictedCash - [decimal]$sep.CurrentPayables +
    [decimal]$sep.CurrentLease + [decimal]$sep.AccruedInterest +
    [decimal]$sep.CurrentDerivatives - [decimal]$sep.DeferredRevenue
$noncurrentOpLiability = [decimal]$sep.OtherLiabilities -
    ($hedgeLiabilities - [decimal]$sep.CurrentDerivatives) - [decimal]$sep.Earnout
$sepOtherOperating = [decimal]$sep.OtherAssets - [decimal]$sep.EquitySecurities - $hedgeAssets -
    $noncurrentOpLiability - [decimal]$sep.CurrentLease + [decimal]$sep.RestrictedCash +
    [decimal]$sep.SettlementAssets - [decimal]$sep.SettlementPayables
$sepFixedAssets = [decimal]$sep.Property + [decimal]$sep.Software
$investedCapital = $heldCash + $sepFixedAssets + [decimal]$sep.Intangible + [decimal]$sep.Goodwill +
    [decimal]$sep.Contract + $sepNwc + $sepOtherOperating - [decimal]$sep.DeferredTax
$externalFunding = [decimal]$sep.GrossDebt + [decimal]$sep.CommonEquity + [decimal]$sep.Noncontrolling +
    $netFixedFinancing + [decimal]$sep.Earnout - $sepGrossExcess
Assert-Close $investedCapital $externalFunding 'September operating capital'
$debtShare = [decimal]$sep.GrossDebt / $investedCapital

$q4Revenue = ([decimal]$q4.FiscalRevenueLow + [decimal]$q4.FiscalRevenueHigh) / 2 - [decimal]$q4.NineMonthRevenue
$q4Ebitda = ([decimal]$q4.FiscalEBITDALow + [decimal]$q4.FiscalEBITDAHigh) / 2 - [decimal]$q4.NineMonthEBITDA
$q4TransientCost = ([decimal]$q4.FiscalCashExpensesLow + [decimal]$q4.FiscalCashExpensesHigh) / 2 -
    [decimal]$q4.NineMonthCashExpenses
$q4OrdinaryDA = [decimal]$q4.FiscalOrdinaryDA - [decimal]$q4.NineMonthOrdinaryDA
$q4AllDA = $q4OrdinaryDA + [decimal]$q4.PurchaseAmortization
$q4Ebit = $q4Ebitda - $q4TransientCost - $q4AllDA
$q4Fcf = ([decimal]$q4.FiscalFreeCashFlowLow + [decimal]$q4.FiscalFreeCashFlowHigh) / 2 - [decimal]$q4.NineMonthExTaxFCF
$q4CapitalNonrec = $q4Revenue - [decimal]$q4.BankRecurring - [decimal]$q4.BankNonrecurring -
    [decimal]$q4.CapitalRecurring - [decimal]$q4.Corporate
$base26 = @{
    BankRecurring = [decimal]$q4.NineBankRecurring + [decimal]$q4.BankRecurring - [decimal]$q4.NinePrepaidRevenue
    BankNonrecurring = [decimal]$q4.NineBankSales - [decimal]$q4.NineBankRecurring + [decimal]$q4.BankNonrecurring
    CapitalRecurring = [decimal]$q4.NineCapitalRecurring + [decimal]$q4.CapitalRecurring
    CapitalNonrecurring = [decimal]$q4.NineCapitalSales - [decimal]$q4.NineCapitalRecurring + $q4CapitalNonrec
    Corporate = [decimal]$q4.NineCorporate + [decimal]$q4.Corporate
}

$elapsed = [decimal]$bridge.MonthsElapsed / [decimal]$bridge.QuarterMonths
$remainingSaleTax = [decimal]$bridge.EstimatedTotalWorldpayCashTax - [decimal]$bridge.WorldpayCashTaxPaidToSeptember
$sinceSepSaleTax = $remainingSaleTax * $elapsed
$unpaidSaleTax = $remainingSaleTax - $sinceSepSaleTax
$openDebt = [decimal]$sep.GrossDebt - [decimal]$bridge.DebtRepayment
$openCash = [decimal]$sep.Cash + $q4Fcf * $elapsed + [decimal]$bridge.SaleGrossProceeds -
    [decimal]$bridge.SaleFriction - $sinceSepSaleTax - [decimal]$bridge.DebtRepayment
$grossExcess = $openCash - $heldCash + $investments
$excess = $grossExcess - [decimal]$sep.Earnout - $unpaidSaleTax

# This is an operating capital bridge, separate from the cash balance estimate above.
$openFixedAssets = $sepFixedAssets + $elapsed * ([decimal]$q4.Capex -
    ($q4AllDA - [decimal]$q4.IntangibleAmortization - [decimal]$q4.ContractAmortization))
$openIntangible = [decimal]$sep.Intangible - $elapsed * [decimal]$q4.IntangibleAmortization
$openContract = [decimal]$sep.Contract + $elapsed * ([decimal]$q4.ContractAdditions - [decimal]$q4.ContractAmortization)
$openNwc = $sepNwc + $elapsed * [decimal]$q4.WorkingCapital
$openOtherOp = $sepOtherOperating - [decimal]$bridge.SaleOperatingBookValue
$openDeferredTax = [decimal]$sep.DeferredTax
$goodwill = [decimal]$sep.Goodwill
$openCapital = $heldCash + $openFixedAssets + $openIntangible + $openContract + $openNwc +
    $openOtherOp + $goodwill - $openDeferredTax
$openOperatingEquity = $openCapital - $openDebt - $netFixedFinancing - [decimal]$sep.Noncontrolling

$ic2024 = [decimal]$historical.Fis2024Debt + [decimal]$historical.Fis2024Equity - [decimal]$historical.Fis2024Cash - [decimal]$historical.Fis2024EquityMethod
$ic2025 = [decimal]$historical.Fis2025Debt + [decimal]$historical.Fis2025Equity - [decimal]$historical.Fis2025Cash - [decimal]$historical.Fis2025EquityMethod
$fisROIC2025 = [decimal]$historical.Fis2025EBIT * (1 - $historical.Fis2025TaxRate) / (($ic2024 + $ic2025) / 2)
$ttmEndROIC = [decimal]$historical.FisTTMEBIT * (1 - $normalizedBookTax) / $investedCapital
$peerIC2025 = $historical.Peer2025Equity + [decimal]$historical.Peer2025Debt - $historical.Peer2025Cash
$peerIC2026 = $historical.Peer2026Equity + [decimal]$historical.Peer2026Debt - $historical.Peer2026Cash
$peerROIC = $historical.Peer2026EBIT * (1 - $historical.PeerTaxRate) / (($peerIC2025 + $peerIC2026) / 2)

function Get-Forecast([string]$id, [decimal]$discountRate, [bool]$noNewBorrowing, [bool]$holdRatios) {
    $scenario = $scenarios[$id]
    $d = $scenario.Drivers
    $g = [decimal]$scenario.Growth
    $returnOnNewCapital = [decimal]$scenario.Return
    if ($returnOnNewCapital -eq 0) { $returnOnNewCapital = $discountRate }
    $returnUsedForCapex = [decimal]$scenario.Return
    if ($returnUsedForCapex -eq 0) { $returnUsedForCapex = $baseDiscountRate }
    if ($discountRate -le $g) { throw "$id terminal growth must be below the discount rate." }

    $bankRecurring = $base26.BankRecurring
    $bankNonrecurring = $base26.BankNonrecurring
    $capitalRecurring = $base26.CapitalRecurring
    $capitalNonrecurring = $base26.CapitalNonrecurring
    $corporate = $base26.Corporate
    $capexBase = $openFixedAssets
    $intangible = $openIntangible
    $contract = $openContract
    $nwc = $openNwc
    $deferredTax = $openDeferredTax
    $debt = $openDebt
    $bookEquity = $openOperatingEquity
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $priorRevenue = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $frozen = $null
    $fiscal27 = $null

    for ($index = 0; $index -lt 10; $index++) {
        $year = $index + 1
        $bankRecurring *= (1 + $d.BankRecurringGrowth[$index])
        $bankNonrecurring *= (1 + $d.BankNonrecurringGrowth[$index])
        $capitalRecurring *= (1 + $d.CapitalRecurringGrowth[$index])
        $capitalNonrecurring *= (1 + $d.CapitalNonrecurringGrowth[$index])
        $corporate *= (1 + $d.CorporateGrowth[$index])

        $coreRevenue = $bankRecurring + $bankNonrecurring + $capitalRecurring + $capitalNonrecurring + $corporate
        $grossCash = $bankRecurring * $d.BankRecurringGross[$index] +
            $bankNonrecurring * $d.BankNonrecurringGross[$index] +
            $capitalRecurring * $d.CapitalRecurringGross[$index] +
            $capitalNonrecurring * $d.CapitalNonrecurringGross[$index] + $corporate * $corporateGrossMargin
        $sales = $coreRevenue * $d.SalesRate[$index]
        $research = $coreRevenue * $d.ExpensedResearchRate[$index]
        $admin = $coreRevenue * $d.AdminRate[$index]
        $stockPay = $coreRevenue * $sbcRate
        $integration = $d.Integration[$index]
        $ordinaryDA = $coreRevenue * $ordinaryDARate[$index]
        $acquiredDA = $purchaseAmort[$index]
        $intangibleDA = $intangibleAmort[$index]
        $contractDA = $coreRevenue * $contractAmortRate[$index]
        $capex = $coreRevenue * $d.CapexRate[$index]
        $contractAdds = $coreRevenue * $d.ContractAdditionRate[$index]
        $interestRate = $d.InterestRate[$index]

        if ($year -eq 1) {
            $fiscal27 = [pscustomobject][ordered]@{
                Banking = $bankRecurring + $bankNonrecurring
                Capital = $capitalRecurring + $capitalNonrecurring
                Corporate = $corporate
                Revenue = $coreRevenue
                AdjustedOperatingEBITDA = $grossCash - $sales - $research - $admin - $stockPay
                EBIT = $grossCash - $sales - $research - $admin - $stockPay - $integration - $ordinaryDA - $acquiredDA
            }
            $bankRecurring = Blend-FirstPeriod $q4.BankRecurring $bankRecurring
            $bankNonrecurring = Blend-FirstPeriod $q4.BankNonrecurring $bankNonrecurring
            $capitalRecurring = Blend-FirstPeriod $q4.CapitalRecurring $capitalRecurring
            $capitalNonrecurring = Blend-FirstPeriod $q4CapitalNonrec $capitalNonrecurring
            $corporate = Blend-FirstPeriod $q4.Corporate $corporate
            $coreRevenue = $bankRecurring + $bankNonrecurring + $capitalRecurring + $capitalNonrecurring + $corporate
            $q4Sales = $q4Revenue * $incumbent.SalesRate[0]
            $q4Research = $q4Revenue * $incumbent.ExpensedResearchRate[0]
            $q4Admin = $q4Revenue * $incumbent.AdminRate[0]
            $q4GrossCash = $q4Ebitda + $q4Sales + $q4Research + $q4Admin + [decimal]$q4.StockCompensation

            $grossCash = Blend-FirstPeriod $q4GrossCash $grossCash
            $sales = Blend-FirstPeriod $q4Sales $sales
            $research = Blend-FirstPeriod $q4Research $research
            $admin = Blend-FirstPeriod $q4Admin $admin
            $stockPay = Blend-FirstPeriod $q4.StockCompensation $stockPay
            $integration = Blend-FirstPeriod $q4TransientCost $integration
            $ordinaryDA = Blend-FirstPeriod $q4OrdinaryDA $ordinaryDA
            $acquiredDA = Blend-FirstPeriod $q4.PurchaseAmortization $acquiredDA
            $intangibleDA = Blend-FirstPeriod $q4.IntangibleAmortization $intangibleDA
            $contractDA = Blend-FirstPeriod $q4.ContractAmortization $contractDA
            $capex = Blend-FirstPeriod $q4.Capex $capex
            $contractAdds = Blend-FirstPeriod $q4.ContractAdditions $contractAdds
            $interestRate = ([decimal]$q4.InterestRate + $interestRate * $bridge.MonthsFY27) / [decimal]$bridge.FiscalMonths
        }

        $railRevenue = [decimal]0
        if ($id -eq 'B') {
            $railRevenue = ($rail.Participants[$index] * $rail.PlatformFee +
                $rail.Transactions[$index] * $rail.FeePerTransaction) * (1 - $rail.Substitution)
            $grossCash += $railRevenue * $rail.DirectMargin[$index]
            $admin += $rail.ExtraOverhead[$index]
            $stockPay += $railRevenue * $sbcRate
            $capex += $rail.ExtraCapex[$index]
            $ordinaryDA += $rail.ExtraDA[$index]
        }
        $revenue = $coreRevenue + $railRevenue
        $totalDA = $ordinaryDA + $acquiredDA
        $closingNwc = $coreRevenue * $d.WorkingCapitalRate[$index] + $railRevenue * $rail.ExtraNetWorkingCapitalRate
        $ebit = $grossCash - $sales - $research - $admin - $stockPay - $integration - $totalDA
        if ($capexFade[$index] -gt 0) {
            # Match the prescribed terminal reinvestment at the base discount rate,
            # using P10 D&A, contract additions, and a constant working-capital stock ratio.
            $sustainableCapex = $totalDA - $contractAdds - $closingNwc * $g / (1 + $g) +
                $g / $returnUsedForCapex * $ebit * (1 - $normalizedBookTax)
            $capex = $capex + ($sustainableCapex - $capex) * $capexFade[$index]
        }

        if ($holdRatios -and $year -gt $preFadeYear) {
            $newDA = $frozen.DARatio * $revenue
            $intangibleDA = $intangibleDA * $newDA / $totalDA
            $contractDA = $contractDA * $newDA / $totalDA
            $totalDA = $newDA
            $targetEbit = $frozen.Margin * $revenue
            $admin = $grossCash - $sales - $research - $stockPay - $integration - $totalDA - $targetEbit
            $ebit = $targetEbit
            $capex = $frozen.CapexRatio * $revenue
            $closingNwc = $frozen.NwcRatio * $revenue
        }
        $intangibleDA = [math]::Min($intangible, $intangibleDA)
        $fixedDA = $totalDA - $intangibleDA - $contractDA

        $interest = $debt * $interestRate
        $preTax = $ebit - $interest
        $bookTax = [math]::Max([decimal]0, $preTax * $normalizedBookTax)
        $cashTaxBase = $preTax + ($acquiredDA + $integration) * $cashTaxAddbackWeight[$index]
        $cashTax = [math]::Max([decimal]0, $cashTaxBase * $cashTaxRate[$index] - $taxCarryBenefit[$index])
        $taxTiming = $bookTax - $cashTax
        $netIncome = $preTax - $bookTax - $nciIncome
        $nwcInvestment = $closingNwc - $nwc
        $otherInvestment = $contractAdds - $taxTiming
        $netInvestment = $capex - $totalDA + $nwcInvestment + $otherInvestment
        # The agreement permits defined adjustments including noncash stock pay.
        # Use the ordinary threshold as a conservative proxy for borrowing capacity.
        $creditEbitda = $ebit + $totalDA + $integration + $stockPay
        $debtCeiling = $credit.MaximumNetLeverage * $creditEbitda +
            $credit.QualifiedCash - $credit.PrincipalOverCarryingValue
        $policyBorrowing = $debtShare * $netInvestment
        $borrowing = [math]::Min($policyBorrowing, $debtCeiling - $debt)
        if ($noNewBorrowing) { $borrowing = [math]::Min([decimal]0, $borrowing) }
        $ownerCash = $netIncome - $netInvestment + $borrowing
        $discountFactor *= (1 + $discountRate)
        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv

        $capexBase += $capex - $fixedDA
        $intangible -= $intangibleDA
        $contract += $contractAdds - $contractDA
        $deferredTax += $taxTiming
        $nwc = $closingNwc
        $endDebt = $debt + $borrowing
        $bookEquity += $netIncome - $ownerCash
        $netOpAssets = $heldCash + $capexBase + $intangible + $goodwill + $contract +
            $nwc + $openOtherOp - $deferredTax
        $netOpCapital = $endDebt + $netFixedFinancing + [decimal]$sep.Noncontrolling + $bookEquity
        Assert-Close $netOpAssets $netOpCapital "$id period $year operating balance sheet"
        if ($capexBase -lt 0 -or $intangible -lt 0 -or $contract -lt 0) { throw "$id period $year negative asset." }
        $growth = [decimal]0
        if ($priorRevenue -gt 0) { $growth = $revenue / $priorRevenue - 1 }

        $row = [pscustomobject][ordered]@{
            Period = $year; End = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            BankRecurring = $bankRecurring; BankNonrecurring = $bankNonrecurring; Bank = $bankRecurring + $bankNonrecurring + $railRevenue
            CapitalRecurring = $capitalRecurring; CapitalNonrecurring = $capitalNonrecurring; Capital = $capitalRecurring + $capitalNonrecurring
            Corporate = $corporate; Rails = $railRevenue; Revenue = $revenue; Growth = $growth
            CashGross = $grossCash; Sales = $sales; Research = $research; Admin = $admin; SBC = $stockPay; Integration = $integration
            AdjustedOperatingEBITDA = $ebit + $totalDA + $integration
            DA = $totalDA; EBIT = $ebit; Margin = $ebit / $revenue
            Interest = $interest; BookTax = $bookTax; CashTax = $cashTax
            NetIncome = $netIncome; Capex = $capex
            ContractAdds = $contractAdds; WorkingCapitalInvestment = $nwcInvestment; OtherInvestment = $otherInvestment
            NetInvestment = $netInvestment; Borrowing = $borrowing; CreditAdjustment = $borrowing - $policyBorrowing
            OwnerCash = $ownerCash; PV = $pv
            FixedSoftwareAssets = $capexBase; AcquiredIntangibles = $intangible; DeferredContracts = $contract
            WorkingCapital = $nwc; DeferredTax = $deferredTax; NetOpCapital = $netOpAssets
            OpeningDebt = $debt; ClosingDebt = $endDebt; Equity = $bookEquity
            CovenantLeverage = ($endDebt + $credit.PrincipalOverCarryingValue - $credit.QualifiedCash) / $creditEbitda
            CapexRatio = $capex / $revenue; DARatio = $totalDA / $revenue; NwcRatio = $nwc / $revenue
            InterestRate = $interestRate
        }
        $rows.Add($row)
        if ($year -eq $preFadeYear) { $frozen = $row }
        $debt = $endDebt
        $priorRevenue = $revenue
    }

    $last = $rows[9]
    $revenue11 = $last.Revenue * (1 + $g)
    $ebit11 = $last.Margin * $revenue11
    $nopat11 = $ebit11 * (1 - $normalizedBookTax)
    $interest11 = $last.ClosingDebt * $last.InterestRate
    $netIncome11 = ($ebit11 - $interest11) * (1 - $normalizedBookTax) - $nciIncome * (1 + $g)
    $reinvestmentShare = $g / $returnOnNewCapital
    $reinvestment11 = $reinvestmentShare * $nopat11
    $borrowing11 = $debtShare * $reinvestment11
    if ($noNewBorrowing) { $borrowing11 = [decimal]0 }
    $owner11 = $netIncome11 - $reinvestment11 + $borrowing11
    $value10 = $owner11 / ($discountRate - $g)
    $pvTerminal = $value10 / $discountFactor
    $netEquityValue = $pvExplicit + $pvTerminal + $excess
    $ratioReinvestment = ($last.CapexRatio - $last.DARatio + $last.ContractAdds / $last.Revenue) * $revenue11 +
        $last.NwcRatio * ($revenue11 - $last.Revenue)
    if (!$holdRatios -and $discountRate -eq $baseDiscountRate) {
        Assert-Close $ratioReinvestment $reinvestment11 "$id terminal operating ratios"
        if ([math]::Abs($last.Growth - $g) -gt [decimal]0.02) { throw "$id growth is outside the terminal range." }
    }
    $creditEbitda11 = ($last.AdjustedOperatingEBITDA + $last.SBC) * (1 + $g)
    $creditLeverage11 = ($last.ClosingDebt + $borrowing11 + $credit.PrincipalOverCarryingValue -
        $credit.QualifiedCash) / $creditEbitda11
    if ($creditLeverage11 -gt $credit.MaximumNetLeverage) {
        throw "$id terminal borrowing exceeds projected financing capacity."
    }

    [pscustomobject][ordered]@{
        ID = $id; Name = $scenario.Name; Rows = $rows; FY27 = $fiscal27; Growth = $g; Return = $returnOnNewCapital
        ReinvestmentShare = $reinvestmentShare; Revenue11 = $revenue11; EBIT11 = $ebit11; NOPAT11 = $nopat11
        Interest11 = $interest11; NetIncome11 = $netIncome11; Reinvestment11 = $reinvestment11; Borrowing11 = $borrowing11
        OwnerCash11 = $owner11; TerminalValue = $value10; PVExplicit = $pvExplicit; PVTerminal = $pvTerminal; Excess = $excess
        UnflooredEquity = $netEquityValue; UnflooredPerShare = $netEquityValue / $shares
        PerShare = [math]::Max([decimal]0, $netEquityValue / $shares)
        PreFade = $frozen
    }
}

function Get-Recovery([decimal]$discountRate) {
    $factor = [decimal]1
    for ($period = 0; $period -lt $distress.Year; $period++) { $factor *= (1 + $discountRate) }
    $distressedEbit = [decimal]$distress.Revenue * $distress.OperatingMargin
    $estateCash = $distressedEbit * (1 - $normalizedBookTax) - [decimal]$distress.ReinvestmentNetOfDA
    $estateValue = $estateCash / $discountRate + [decimal]$distress.FreeCashAtResolution
    $claims = [decimal]$distress.PendingDebtPrincipal + [decimal]$distress.PriorityAndRestructuring
    $residual = $estateValue - $claims
    [pscustomobject][ordered]@{
        Year = $distress.Year; EBIT = $distressedEbit; EstateCash = $estateCash
        EstateValue = $estateValue; Claims = $claims; UnflooredResidual = $residual
        UnflooredPerShare = $residual / $factor / $shares
        PerShare = [math]::Max([decimal]0, $residual / $factor / $shares)
    }
}

function Write-Schedule($rows, [string[]]$columns) {
    $columns -join '|'
    foreach ($row in $rows) {
        $values = foreach ($name in $columns) {
            $value = $row.$name
            if ($value -is [decimal]) {
                if ($name -in @('Margin','Growth','CapexRatio','DARatio','NwcRatio','InterestRate')) {
                    '{0:F2}' -f ($value * [decimal]100)
                } elseif ($name -eq 'CovenantLeverage') {
                    '{0:F2}' -f $value
                } else { '{0:F0}' -f $value }
            } else { $value }
        }
        $values -join '|'
    }
}

[pscustomobject][ordered]@{
    Treasury = $treasury; EquityPremium = $equityPremium; DiscountRate = $baseDiscountRate
    ValuationDate = $valuationDate; DilutedShares = $shares
    SeptemberInvestedCapital = $investedCapital; DebtShare = $debtShare
    SeptemberCoreWorkingCapital = $sepNwc; SeptemberOtherOperatingNetBeforeTax = $sepOtherOperating
    OtherFixedNetFinancing = $netFixedFinancing; OperatingAndTrappedCash = $heldCash
    ValuationCash = $openCash; ValuationDebt = $openDebt; Investments = $investments
    GrossExcessAssets = $grossExcess; Earnout = $sep.Earnout; RemainingWorldpayTax = $unpaidSaleTax
    NetExcessAssets = $excess; BridgeCashFlowBeforeDisposal = $q4Fcf * $elapsed
    BridgeWorldpayTax = $sinceSepSaleTax; Q4Revenue = $q4Revenue; Q4EBIT = $q4Ebit; Q4DA = $q4AllDA
    Q4AdjustedEBITDA = $q4Ebitda; Q4CashCosts = $q4TransientCost; Q4FCFBeforeDisposalTax = $q4Fcf
    OpeningFixedSoftware = $openFixedAssets; OpeningIntangibles = $openIntangible
    OpeningDeferredContracts = $openContract; OpeningWorkingCapital = $openNwc
    OpeningOtherOperatingNetBeforeTax = $openOtherOp; OpeningOperatingCapital = $openCapital
    OpeningOperatingEquity = $openOperatingEquity; Goodwill = $goodwill
    FY2025HistoricalIC2024 = $ic2024; FY2025HistoricalIC2025 = $ic2025
    FY2025ReportedROIC = $fisROIC2025; TTMEndCapitalROIC = $ttmEndROIC; JackHenryFY2026ROIC = $peerROIC
} | Format-List

$sensitivity = [System.Collections.Generic.List[object]]::new()
$weighted = [decimal]0
foreach ($id in @('A','B','C')) {
    $base = Get-Forecast $id $baseDiscountRate $false $false
    $lower = Get-Forecast $id ($baseDiscountRate - [decimal]0.01) $false $false
    $higher = Get-Forecast $id ($baseDiscountRate + [decimal]0.01) $false $false
    $zeroNewDebt = Get-Forecast $id $baseDiscountRate $true $false
    $hold = Get-Forecast $id $baseDiscountRate $false $true
    $weighted += $base.PerShare * $scenarios[$id].Probability
    ''
    "$id $($base.Name)"
    'FY2027 CALENDAR BRIDGE'
    $base.FY27 | Format-List
    'OPERATING SCHEDULE'
    Write-Schedule $base.Rows @('Period','BankRecurring','BankNonrecurring','Bank','CapitalRecurring','CapitalNonrecurring','Capital','Corporate','Rails','Revenue','Growth','CashGross','Sales','Research','Admin','SBC','Integration','DA','EBIT','Margin','OpeningDebt','Interest','BookTax','CashTax','NetIncome')
    'CASH FLOW SCHEDULE'
    Write-Schedule $base.Rows @('Period','NetIncome','DA','Capex','WorkingCapitalInvestment','ContractAdds','OtherInvestment','NetInvestment','Borrowing','CreditAdjustment','OwnerCash','PV')
    'OPERATING BALANCE SHEET'
    Write-Schedule $base.Rows @('Period','FixedSoftwareAssets','AcquiredIntangibles','DeferredContracts','WorkingCapital','DeferredTax','NetOpCapital','ClosingDebt','Equity','CovenantLeverage','CapexRatio','DARatio','NwcRatio','InterestRate')
    'TERMINAL AND VALUE'
    $base | Select-Object -ExcludeProperty Rows,FY27,PreFade -Property * | Format-List
    $sensitivity.Add([pscustomobject]@{
        ID = $id; Base = $base.PerShare; LowerRate = $lower.PerShare
        HigherRate = $higher.PerShare; NoNewBorrowing = $zeroNewDebt.PerShare; PreFadeRatios = $hold.PerShare
    })
}

$recovery = Get-Recovery $baseDiscountRate
' D Creditor Restructuring'
$recovery | Format-List
$sensitivity.Add([pscustomobject]@{
    ID = 'D'; Base = $recovery.PerShare
    LowerRate = (Get-Recovery ($baseDiscountRate - [decimal]0.01)).PerShare
    HigherRate = (Get-Recovery ($baseDiscountRate + [decimal]0.01)).PerShare
    NoNewBorrowing = $recovery.PerShare; PreFadeRatios = $null
})
$weighted += $recovery.PerShare * $scenarios.D.Probability
'SENSITIVITIES'
'ID|Base|LowerRate|HigherRate|NoNewBorrowing|PreFadeRatios'
foreach ($row in $sensitivity) {
    '{0}|{1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}' -f $row.ID,$row.Base,$row.LowerRate,
        $row.HigherRate,$row.NoNewBorrowing,$row.PreFadeRatios
}
'Weighted per share: {0:F4}' -f $weighted
