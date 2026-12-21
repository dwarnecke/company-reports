param(
    [string]$Test,
    [ValidateSet('Low','High')][string]$End,
    [switch]$Rank,
    [switch]$Export,
    [switch]$PriorEvidence
)

$ErrorActionPreference = 'Stop'
$treasury = [decimal]0.0498
$riskPremium = [decimal]0.0462
$baseRate = $treasury + $riskPremium
$shares = [decimal]155.912399
$base = [ordered]@{
    TerminalGrowth = [decimal]0.02
    LegacyPrice = [decimal]1
    LaunchScale = [decimal]1
    NewMarginFade = [decimal]0.110
    ManufacturingSavings = [decimal]105
    CashTaxRate = [decimal]0.20
    WorkingCapitalIntensity = [decimal]1
    DebtCost = [decimal]0
    RefinanceCapacity = [decimal]1
    LegacyCashSpend = [decimal]1
    IndiaReceipts = [decimal]185
    NewarkNet = [decimal]0
    AvailableForeignCash = [decimal]0
    SustainingCapex = [decimal]1
    SGAndA = [decimal]1.15
    ResearchExpense = [decimal]1
    TaxCreditUse = [decimal]1
    CycleDepth = [decimal]0.10
    DefaultAssetValue = [decimal]3050
}

# Endpoints are set independently by input economics, before ranking. For example
# an input of 1.08 for LegacyPrice is a cumulative realized price delta, not a
# standard percentage band applied to every driver.
$ranges = [ordered]@{
    TerminalGrowth = @(0.0125,0.0275)
    LegacyPrice = @(0.90,1.08)
    LaunchScale = @(0.68,1.28)
    NewMarginFade = @(0.065,0.150)
    ManufacturingSavings = @(45,200)
    CashTaxRate = @(0.155,0.255)
    WorkingCapitalIntensity = @(0.82,1.28)
    DebtCost = @(-0.01,0.0175)
    RefinanceCapacity = @(0.82,1.14)
    LegacyCashSpend = @(0.80,1.35)
    IndiaReceipts = @(100,225)
    NewarkNet = @(0,75)
    AvailableForeignCash = @(0,175)
    SustainingCapex = @(0.80,1.40)
    SGAndA = @(1.04,1.22)
    ResearchExpense = @(0.93,1.15)
    TaxCreditUse = @(0,2)
    CycleDepth = @(0.075,0.13)
    DefaultAssetValue = @(2300,4200)
}
if ($PriorEvidence) {
    $base.ManufacturingSavings = [decimal]125
    $base.SGAndA = [decimal]1
    $base.NewMarginFade = [decimal]0.043
}

$quarter = [ordered]@{
    Days = 92; Elapsed = 80; Revenue = 1090; EBITDA = 220; DA = 39; Interest = 75
    Tax = 12; Restructuring = 64.9; Environmental = 23; Capex = 20.3
    CompanyFCF = 38.9; DividendPaid = 12.6
    # Normalized receipts by cohort, no commercial-business revenue from India.
    Branded = 645; Partner = 169; New = 130; Other = 146
    ManufacturingCash = 615; SellingCash = 182; ResearchCash = 66; SBC = 7
}
$sep = [ordered]@{
    Cash = 735.8; ForeignCash = 486.1; CashMinimum = 150; NonOperatingInvestment = 21
    Debt = 4177.7; Equity = 9.5; DeferredTaxAssets = 435; Env = 679.1; Pension = 19.8
    AR = 1723.1; Inventory = 1326.5; Payables = 723.9
    Advances = 67.8; Rebates = 811.9; CreditGuarantees = 51.6
    Property = 491.9; Intangibles = 1995.9; HeldForSale = 282.6; CortevaAdvance = 200
}
$estate = @{ Cash=300; PriorityRefund=200; Fees=80; Environmental=300; PriorityAndOperating=170; ResolutionPeriod=2 }

# Revenue is physical volume expressed at a common reference price for each
# cohort, in USDm. Annual unit realization and the stock/replenishment cycle
# are applied separately. P5 is the local trough; values below are ex-cycle.
$cases = [ordered]@{
    A = @{
        Probability=0.45; Name='Portfolio Reset'
        Branded=@(1880,1920,1990,2010,2020,2040,2070,2110,2150,2190)
        Partner=@(590,550,545,550,550,560,570,580,590,595)
        Fluindapyr=@(245,295,340,360,390,405,410,422,425,430)
        Isoflex=@(91,155,215,230,255,278,290,303,318,325)
        Dodhylex=@(55,95,132,160,190,224,244,260,270,282)
        Rimisoxafen=@(0,20,70,105,120,177,205,232,255,274)
        Other=@(430,433,438,440,450,454,467,482,491,509)
        India=@(0,0,0,0,0,0,0,0,0,0)
        SGFixed=378; RD=240; Ramp=0.00; PricePenalty=0.00; FixedPenalty=0
        CashCostOfDebt=@(.069,.071,.073,.074,.074,.073,.072,.071,.071,.071)
        WC=0.285; Capex=@(66,75,85,92,85,97,105,115,125,125)
        IP=@(4,6,8,10,8,12,16,20,24,26)
        Credit=@(11,15,17,16,14,11,9,6,0,0)
        Prepay=@(0,0,15,25,30,35,35,35,25,0)
        Refi=@(6.25,4.45,3.70,3.50,3.85,3.50,3.35,3.25,3.20,3.20)
    }
    B = @{
        Probability=0.20; Name='Program Adoption'
        Branded=@(1880,1950,2050,2100,2120,2190,2270,2350,2410,2450)
        Partner=@(600,570,600,610,620,630,650,655,660,665)
        Fluindapyr=@(255,330,415,465,515,558,585,615,640,652)
        Isoflex=@(100,185,260,325,385,442,495,538,564,578)
        Dodhylex=@(55,125,210,280,330,400,442,468,495,505)
        Rimisoxafen=@(0,45,145,220,325,425,490,552,602,630)
        Other=@(430,438,445,462,470,493,520,527,539,550)
        India=@(0,0,0,0,0,0,0,0,0,0)
        SGFixed=390; RD=252; Ramp=0.014; PricePenalty=0.00; FixedPenalty=5
        CashCostOfDebt=@(.069,.070,.070,.068,.067,.065,.064,.064,.064,.064)
        WC=0.278; Capex=@(72,92,107,122,120,140,147,155,165,165)
        IP=@(7,11,17,23,25,29,31,34,36,38)
        Credit=@(13,19,22,22,19,15,12,8,0,0)
        Prepay=@(0,10,30,35,40,45,40,0,0,0)
        Refi=@(6.25,4.45,3.70,3.15,3.30,3.00,2.90,2.80,2.75,2.75)
    }
    C = @{
        Probability=0.15; Name='Protection Bypassed'
        Branded=@(1810,1760,1680,1670,1640,1660,1690,1720,1740,1770)
        Partner=@(555,490,470,455,445,450,460,468,473,480)
        Fluindapyr=@(210,220,223,211,204,212,215,219,220,223)
        Isoflex=@(78,92,100,99,100,104,107,111,112,114)
        Dodhylex=@(45,54,57,57,60,63,65,66,68,70)
        Rimisoxafen=@(0,4,12,18,25,27,29,30,32,33)
        Other=@(423,420,411,409,412,414,430,444,455,470)
        India=@(0,0,0,0,0,0,0,0,0,0)
        SGFixed=356; RD=225; Ramp=-0.008; PricePenalty=0.023; FixedPenalty=-25
        CashCostOfDebt=@(.071,.085,.089,.086,.084,.081,.079,.078,.078,.078)
        WC=0.30; Capex=@(60,62,65,67,63,69,76,81,85,85)
        IP=@(4,5,5,6,6,8,10,12,12,14)
        Credit=@(8,7,7,5,5,4,3,0,0,0)
        Prepay=@(0,0,60,10,15,20,25,25,25,20)
        Refi=@(6.25,4.80,4.00,3.70,4.05,3.65,3.45,3.40,3.35,3.35)
    }
    D = @{ Probability=0.15; Name='Creditor Restructuring' }
    E = @{
        Probability=0.05; Name='India Retained'
        Branded=@(1880,1920,1990,2010,2020,2040,2070,2110,2150,2190)
        Partner=@(590,550,545,550,550,560,570,580,590,595)
        Fluindapyr=@(245,295,340,360,390,405,410,422,425,430)
        Isoflex=@(91,155,215,230,255,278,290,303,318,325)
        Dodhylex=@(55,95,132,160,190,224,244,260,270,282)
        Rimisoxafen=@(0,20,70,105,120,177,205,232,255,274)
        Other=@(430,433,438,440,450,454,467,482,491,509)
        India=@(112,137,154,161,169,176,184,190,196,203)
        SGFixed=397; RD=246; Ramp=-0.002; PricePenalty=0; FixedPenalty=6
        CashCostOfDebt=@(.070,.075,.078,.079,.078,.077,.076,.075,.075,.075)
        WC=0.305; Capex=@(72,81,89,97,91,103,112,122,129,129)
        IP=@(5,7,9,11,10,13,17,21,25,27)
        Credit=@(11,15,17,16,14,11,9,6,0,0)
        Prepay=@(0,0,15,25,30,35,35,35,25,0)
        Refi=@(6.25,4.55,3.75,3.55,3.85,3.50,3.35,3.25,3.20,3.20)
    }
}

$priceBranded = @(1,.975,.952,.935,.920,.910,.905,.903,.902,.901)
$pricePartner = @(1,.94,.91,.90,.90,.90,.90,.90,.90,.90)
$priceNew = @(1,1.02,1.02,1.02,1.01,1,.99,.984,.980,.976)
$cycle = @(0,0,0,.044,.10,.071,.041,.008,0,0)
$savingRamp = @(.24,.57,.83,.93,1,1,1,1,1,1)
$phase = @(0,.21,.43,.64,.80,.89,.95,.98,1,1)
$licenseFade = @(0,0,0,0,0,.12,.24,.50,.76,1)
$debtReprice = @(0.20,0.40,0.55,0.60,0.85,0.90,0.94,0.97,1,1)
$assetDA = @(59,61,62,62,60,61,63,64,66,68)
$purchasedAmortization = @(72,71,67,66,64,59,56,53,50,47)
$remediation = @(69,66,63,58,54,49,45,40,37,33)
$pensionRunoff = @(4,4,4,3.8,2.2,0,0,0,0,0)
$transition = @(80,31,14,6,3,0,0,0,0,0)
$creditCollectionExposure = @(55,35,10,0,0,0,0,0,0,0)
$creditSettlement = [decimal]100

function D($value) { return [decimal]$value }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Get-Factor([decimal]$rate,[int]$period) {
    $product = [decimal]1
    for ($n=0; $n -lt $period; $n++) { $product *= 1+$rate }
    return $product
}

if ((Get-Factor 0.10 2) -ne [decimal]1.21 -or ([decimal]121 / (Get-Factor 0.10 2)) -ne 100) {
    throw 'Discount factor check failed.'
}

function Get-Opening($settings) {
    $elapsed = (D $quarter.Elapsed)/(D $quarter.Days)
    $stub = 1-$elapsed
    $domesticMinimum = D $sep.CashMinimum
    $operatingCash = $domesticMinimum + (D $sep.ForeignCash) - $settings.AvailableForeignCash
    $sepExcess = (D $sep.Cash)-$operatingCash+(D $sep.NonOperatingInvestment)
    $excess = $sepExcess + (D $quarter.CompanyFCF)*$elapsed-(D $quarter.DividendPaid)
    $investedCapital = (D $sep.Debt)+(D $sep.Equity)+(D $sep.Env)+(D $sep.Pension)-$sepExcess-(D $sep.DeferredTaxAssets)
    $wcInvestment = (D $quarter.EBITDA)-(D $quarter.Interest)-(D $quarter.Tax)-
        (D $quarter.Restructuring)-(D $quarter.Environmental)-(D $quarter.Capex)-(D $quarter.CompanyFCF)
    $receivables = (D $sep.AR)-60
    $inventory = (D $sep.Inventory)+50
    $advances = (D $sep.Advances)+300
    $rebates = (D $sep.Rebates)-310-$creditSettlement
    $payables = (D $sep.Payables)-$wcInvestment*$elapsed
    $netWC = $receivables+$inventory-$payables-$advances-$rebates-(D $sep.CreditGuarantees)
    $ppe = (D $sep.Property)+((D $quarter.Capex)-21)*$elapsed
    $intangibles = (D $sep.Intangibles)-18*$elapsed
    $env = (D $sep.Env)-(D $quarter.Environmental)*$elapsed
    $pension = (D $sep.Pension)-[decimal]1.8
    $assetsOther = $investedCapital-(D $sep.HeldForSale)-(D $sep.Property)-(D $sep.Intangibles)-
        ((D $sep.AR)+(D $sep.Inventory)-(D $sep.Payables)-(D $sep.Advances)-(D $sep.Rebates)-(D $sep.CreditGuarantees))-
        $operatingCash+(D $sep.CortevaAdvance)
    return @{
        Elapsed=$elapsed; Stub=$stub; OperatingCash=$operatingCash; Excess=$excess; Invested=$investedCapital
        L=(D $sep.Debt)/$investedCapital; WC=$netWC; SepWCInvestment=$wcInvestment
        PPE=$ppe; Intangibles=$intangibles; Env=$env; Pension=$pension; Other=$assetsOther
        AR=$receivables; Inventory=$inventory; AP=$payables; Advances=$advances; Rebates=$rebates; Settlement=$creditSettlement
    }
}

function Get-CaseValue($id,$settings,[decimal]$rate,[string]$variant='Base') {
    $scenario = $cases[$id]
    $opening = Get-Opening $settings
    if ($id -eq 'D') {
        $realizedAssets = $settings.DefaultAssetValue + (D $estate.Cash)
        $claims = (D $sep.Debt)+(D $estate.PriorityRefund)+(D $estate.Fees)+(D $estate.Environmental)+(D $estate.PriorityAndOperating)
        $unfloored = ($realizedAssets-$claims)/(Get-Factor $rate $estate.ResolutionPeriod)/$shares
        return [pscustomobject]@{ ID=$id; Value=(MaxD 0 $unfloored); Unfloored=$unfloored; Realized=$realizedAssets; Claims=$claims }
    }
    $previousWC = $opening.WC
    $debt = [decimal]$sep.Debt
    $ppe = $opening.PPE
    $intangibles = $opening.Intangibles
    $env = $opening.Env
    $pension = $opening.Pension
    $prepay = D $sep.CortevaAdvance
    $settlement = $opening.Settlement
    $held = D $sep.HeldForSale
    $otherAssets = $opening.Other
    $basePool = $settings.TaxCreditUse
    $ownerPV = [decimal]0
    $operatingPV = [decimal]0
    $discount = [decimal]1
    $equity = $opening.OperatingCash+$previousWC+$ppe+$intangibles+$held+$otherAssets-$debt-$env-$pension-$prepay-$settlement
    $rows = @()
    $prefade = $null
    $priorRevenue = [decimal]0
    $forwardEnv = [decimal]12*$settings.LegacyCashSpend
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $cycleFactor = 1-(D $cycle[$i])*$settings.CycleDepth/[decimal]0.10
        $billedLegacy = (D $scenario.Branded[$i])*(D $priceBranded[$i])
        $billedPartner = (D $scenario.Partner[$i])*(D $pricePartner[$i])
        $legacyAdjustment = 1+($settings.LegacyPrice-1)*(D $phase[$i])
        $newFactor = (D $priceNew[$i])*(1+($settings.LaunchScale-1)*(D $phase[$i]))
        $brand = $billedLegacy*$legacyAdjustment*$cycleFactor
        $partner = $billedPartner*(1+($settings.LegacyPrice-1)*(D $phase[$i])*[decimal]0.6)*$cycleFactor
        $fluindapyr = (D $scenario.Fluindapyr[$i])*$newFactor*$cycleFactor
        $isoflex = (D $scenario.Isoflex[$i])*$newFactor*$cycleFactor
        $dodhylex = (D $scenario.Dodhylex[$i])*$newFactor*$cycleFactor
        $rimisoxafen = (D $scenario.Rimisoxafen[$i])*$newFactor*$cycleFactor
        $newSales = $fluindapyr+$isoflex+$dodhylex+$rimisoxafen
        $other = (D $scenario.Other[$i])*$cycleFactor
        $india = (D $scenario.India[$i])*$cycleFactor
        $sales = $brand+$partner+$newSales+$other+$india
        $savings = $settings.ManufacturingSavings*(D $savingRamp[$i])
        # Incumbent volume changes do not cause equal manufacturing cost changes
        # when the price input is sensitized. Price in the scenario table is net.
        $variableCost = $cycleFactor*($billedLegacy*[decimal]0.532+$billedPartner*[decimal]0.685)+
            $newSales*([decimal]0.405+$settings.NewMarginFade*(D $licenseFade[$i])-(D $scenario.Ramp))+
            $other*[decimal]0.60+$india*[decimal]0.68
        $plant = 139+(D $scenario.FixedPenalty)+[decimal]2.0*$i-$savings
        $manufacturing = $variableCost+$plant+$sales*(D $scenario.PricePenalty)
        $sg = ((D $scenario.SGFixed)*(Get-Factor .016 $i)+$sales*[decimal]0.043)*$settings.SGAndA
        $cashRD = ((D $scenario.RD)*(Get-Factor .017 $i)+$newSales*[decimal]0.027)*$settings.ResearchExpense
        $sbc = [decimal]25*(Get-Factor .02 $i)
        $depreciation = D $assetDA[$i]
        $amortization = D $purchasedAmortization[$i]
        if ($id -eq 'B') { $depreciation += [decimal]1.9*$i }
        if ($id -eq 'C') { $depreciation -= [decimal]1.1*$i }
        $capex = (D $scenario.Capex[$i])*$settings.SustainingCapex
        $ip = D $scenario.IP[$i]
        $ar = $sales*([decimal]0.405-(D $phase[$i])*[decimal]0.050)
        $inv = $manufacturing*([decimal]0.61-(D $phase[$i])*[decimal]0.14)
        $ap = $manufacturing*[decimal]0.34
        $customerAdvances = $sales*[decimal]0.063
        $rebateAndGuarantees = $ar+$inv-$ap-$customerAdvances-$sales*(D $scenario.WC)*$settings.WorkingCapitalIntensity
        $rebateAndGuarantees = MaxD $rebateAndGuarantees ($sales*[decimal]0.026)
        $saleProceeds = [decimal]0
        $carryDisposed = [decimal]0
        if ($i -eq 0) {
            $fiscalShare = 1-$opening.Stub*(D $quarter.Days)/365
            $brand = $brand*$fiscalShare+(D $quarter.Branded)*$opening.Stub
            $partner = $partner*$fiscalShare+(D $quarter.Partner)*$opening.Stub
            $q4New = (D $quarter.New)*$opening.Stub
            $fluindapyr = $fluindapyr*$fiscalShare+$q4New*[decimal]0.71
            $isoflex = $isoflex*$fiscalShare+$q4New*[decimal]0.23
            $dodhylex = $dodhylex*$fiscalShare+$q4New*[decimal]0.06
            $rimisoxafen *= $fiscalShare
            $newSales = $fluindapyr+$isoflex+$dodhylex+$rimisoxafen
            $other = $other*$fiscalShare+(D $quarter.Other)*$opening.Stub
            $sales = $brand+$partner+$newSales+$other+$india
            $manufacturing = $manufacturing*$fiscalShare+(D $quarter.ManufacturingCash)*$opening.Stub
            $sg = $sg*$fiscalShare+(D $quarter.SellingCash)*$opening.Stub
            $cashRD = $cashRD*$fiscalShare+(D $quarter.ResearchCash)*$opening.Stub
            $sbc = $sbc*$fiscalShare+(D $quarter.SBC)*$opening.Stub
            $depreciation = $depreciation*$fiscalShare+21*$opening.Stub
            $amortization = $amortization*$fiscalShare+18*$opening.Stub
            $capex = $capex*$fiscalShare+(D $quarter.Capex)*$opening.Stub
            $carryDisposed = $held
            if ($id -eq 'E') {
                # Retain productive assets and local working balances. Release
                # the held-sale presentation with a noncash book reset.
                $otherAssets += 75
                $ar += 23
            } else {
                $saleProceeds = $settings.IndiaReceipts*[decimal]0.68
            }
        }
        if ($i -eq 1 -and $id -ne 'E') { $saleProceeds = $settings.IndiaReceipts*[decimal]0.32 }
        if ($i -eq 1) { $saleProceeds += $settings.NewarkNet }
        $wc = $ar+$inv-$ap-$customerAdvances-$rebateAndGuarantees
        $da = $depreciation+$amortization
        $ebitda = $sales-$manufacturing-$sg-$cashRD-$sbc
        $ebit = $ebitda-$da
        if ($variant -eq 'PreFade' -and $year -gt 7) {
            $manufacturing = $sales*$prefade.Manufacturing
            $sg = $sales*$prefade.SG
            $cashRD = $sales*$prefade.RD
            $sbc = $sales*$prefade.SBC
            $capex = $sales*$prefade.Capex
            $depreciation = $sales*$prefade.Dep
            $amortization = $sales*$prefade.Amort
            $da = $depreciation+$amortization
            $ebitda = $sales-$manufacturing-$sg-$cashRD-$sbc
            $ebit = $ebitda-$da
            $wc = $sales*$prefade.WC
            $rebateAndGuarantees = $ar+$inv-$ap-$customerAdvances-$wc
        }
        if ($year -ge 8 -and $variant -ne 'PreFade') {
            # Fade investment to the mandated marginal-return economics.
            # Extra capital at maturity is shared between productive capex and
            # purchased rights. It is excluded from expensed development.
            $terminalInvestmentAtCurrentScale = ($settings.TerminalGrowth/$rate)*$ebit*(1-$settings.CashTaxRate)
            $impliedCapex = $terminalInvestmentAtCurrentScale -
                $wc*$settings.TerminalGrowth/(1+$settings.TerminalGrowth) - $ip + $da
            $weight = (D ($year-7))/3
            $capex = (1-$weight)*$capex+$weight*$impliedCapex
        }
        if ($year -eq 7) {
            $prefade = @{ Manufacturing=$manufacturing/$sales; SG=$sg/$sales; RD=$cashRD/$sales
                SBC=$sbc/$sales; Capex=$capex/$sales; Dep=$depreciation/$sales; Amort=$amortization/$sales; WC=$wc/$sales }
        }
        $workingInvestment = $wc-$previousWC
        $legacySpend = MinD $env ((D $remediation[$i])*$settings.LegacyCashSpend)
        $pensionSpend = MinD $pension (D $pensionRunoff[$i])
        $customerPrepayUsed = MinD $prepay (D $scenario.Prepay[$i])
        $settlementSpent = MinD $settlement (D $creditCollectionExposure[$i])
        $restructure = D $transition[$i]
        if ($i -eq 0) { $restructure += (D $quarter.Restructuring)*$opening.Stub }
        if ($id -eq 'C' -and $year -le 4) { $restructure += (D @(10,28,30,16)[$i]) }
        $netInvestment = $capex-$da+$workingInvestment+$ip
        $debtRate = MaxD .05 ((D $scenario.CashCostOfDebt[$i])+$settings.DebtCost*(D $debtReprice[$i]))
        $interest = $debt*$debtRate
        $pbt = $ebit-$interest
        $credits = MinD ((D $scenario.Credit[$i])*$basePool) ((MaxD 0 $pbt)*[decimal]0.10)
        $cashTax = (MaxD 0 $pbt)*$settings.CashTaxRate-$credits
        # Continuing noncontrolling interests receive approximately historical
        # income annually. Expenses and capital already include SBC.
        $nci = [decimal]2*(Get-Factor .02 $i)
        $normalizedNI = $pbt-$cashTax-$nci
        $debtCapacity = (MaxD 0 $ebitda)*(D $scenario.Refi[$i])*$settings.RefinanceCapacity+
            (MinD 300 ($opening.OperatingCash-(D $sep.CashMinimum)))
        if ($id -eq 'C' -and $year -le 3) { $debtCapacity += 125 }
        # Repayment of disposal cash is included in the total change in debt.
        $netBorrowing = $opening.L*$netInvestment-$saleProceeds
        if ($variant -eq 'NoBorrow') { $netBorrowing = MinD 0 $netBorrowing }
        $netBorrowing = MinD $netBorrowing ($debtCapacity-$debt)
        $endDebt = MaxD 0 ($debt+$netBorrowing)
        $netBorrowing = $endDebt-$debt
        $otherInvestment = $ip+$legacySpend+$pensionSpend+$customerPrepayUsed+$settlementSpent+$restructure-$saleProceeds
        $ownerCF = $normalizedNI+$da-$capex-$workingInvestment-$otherInvestment+$netBorrowing
        $discount *= 1+$rate
        $periodPV = $ownerCF/$discount
        $ownerPV += $periodPV
        $operatingCF = $ebit-(MaxD 0 $ebit)*$settings.CashTaxRate+$da-$capex-$workingInvestment-$otherInvestment
        $operatingPV += $operatingCF/$discount
        $ppe += $capex-$depreciation
        $intangibles += $ip-$amortization
        $held -= $carryDisposed
        $env -= $legacySpend
        $pension -= $pensionSpend
        $prepay -= $customerPrepayUsed
        $settlement -= $settlementSpent
        $retainedValue = [decimal]0
        if ($id -eq 'E' -and $year -eq 1) { $retainedValue = 75 }
        $bookDisposalEffect = $saleProceeds-$carryDisposed+$retainedValue
        $equity += $normalizedNI-$restructure+$bookDisposalEffect-$ownerCF
        $operatingAssets = $opening.OperatingCash+$wc+$ppe+$intangibles+$held+$otherAssets
        $liabilityAndEquity = $endDebt+$env+$pension+$prepay+$settlement+$equity
        if ((MaxD ($operatingAssets-$liabilityAndEquity) ($liabilityAndEquity-$operatingAssets)) -gt [decimal]0.0001) {
            throw "Balance sheet mismatch for $id year $year."
        }
        $growth = if ($priorRevenue -gt 0) { $sales/$priorRevenue-1 } else { $null }
        $rows += [pscustomobject][ordered]@{
            ID=$id; Period=$year; FiscalEnd=(2026+$year); Brand=$brand; Partner=$partner; NewActives=$newSales
            Fluindapyr=$fluindapyr; Isoflex=$isoflex; Dodhylex=$dodhylex; Rimisoxafen=$rimisoxafen
            OtherRevenue=$other; India=$india; Revenue=$sales; Growth=$growth; Manufacturing=$manufacturing
            Selling=$sg; RD=$cashRD; SBC=$sbc; EBITDA=$ebitda; DA=$da; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$cashTax; Credits=$credits; NCI=$nci; NI=$normalizedNI
            Capex=$capex; ChangeWC=$workingInvestment; IP=$ip; Legacy=$legacySpend+$pensionSpend
            Corteva=$customerPrepayUsed; CommercialCredits=$settlementSpent; Transition=$restructure; Proceeds=$saleProceeds
            OtherInvestment=$otherInvestment; Borrowing=$netBorrowing; OwnerCF=$ownerCF; PV=$periodPV
            AR=$ar; Inventory=$inv; AP=$ap; CustomerAdvances=$customerAdvances
            RebatesAndGuarantees=$rebateAndGuarantees; WC=$wc; PPE=$ppe; Intangibles=$intangibles
            Held=$held; OperatingCash=$opening.OperatingCash; OtherOperatingAssets=$otherAssets
            OperatingAssets=$operatingAssets; Debt=$endDebt; DebtCapacity=$debtCapacity; EnvironmentalLiability=$env
            PensionLiability=$pension; PrepaymentLiability=$prepay; CreditLiability=$settlement; Equity=$equity; BalanceCheck=$operatingAssets-$liabilityAndEquity
        }
        $previousWC = $wc
        $debt = $endDebt
        $priorRevenue = $sales
    }
    $last = $rows[-1]
    $g = $settings.TerminalGrowth
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalInterest = $debt*(MaxD .05 ((D $scenario.CashCostOfDebt[-1])+$settings.DebtCost))
    $terminalNOPAT = $terminalEBIT*(1-$settings.CashTaxRate)
    $terminalTax = (MaxD 0 ($terminalEBIT-$terminalInterest))*$settings.CashTaxRate
    $terminalNI = $terminalEBIT-$terminalInterest-$terminalTax-($last.NCI*(1+$g))-$forwardEnv
    $terminalInvestment = ($g/$rate)*$terminalNOPAT
    $terminalDA = $last.DA*(1+$g)
    $terminalCapex = $last.Capex*(1+$g)
    $terminalIP = $last.IP*(1+$g)
    $terminalWorkingInvestment = $last.WC*$g
    if ($variant -eq 'PreFade') { $terminalIP = $terminalInvestment-$terminalCapex+$terminalDA-$terminalWorkingInvestment }
    $terminalCapitalDifference = $terminalCapex-$terminalDA+$terminalIP+$terminalWorkingInvestment-$terminalInvestment
    if ((MaxD $terminalCapitalDifference (-$terminalCapitalDifference)) -gt [decimal]0.0001) {
        throw "Terminal reinvestment mismatch for $id."
    }
    $terminalBorrowing = MinD ($opening.L*$terminalInvestment) ($g*$debt)
    if ($variant -eq 'NoBorrow') { $terminalBorrowing = 0 }
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($rate-$g)
    $terminalPV = $terminalValue/$discount
    $operatingPV += ($terminalNOPAT-$forwardEnv-$terminalInvestment)/($rate-$g)/$discount
    $unflooredValue = ($ownerPV+$terminalPV+$opening.Excess)/$shares
    return [pscustomobject]@{
        ID=$id; Value=(MaxD 0 $unflooredValue); Unfloored=$unflooredValue; Rows=$rows
        OwnerPV=$ownerPV; OperatingPV=$operatingPV; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNI
        TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalInvestment
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalIP=$terminalIP; TerminalWorkingInvestment=$terminalWorkingInvestment
        TerminalL=$(if ($terminalInvestment -gt 0) { $terminalBorrowing/$terminalInvestment } else { 0 })
        TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        TerminalPV=$terminalPV; TerminalRate=$rate; ReinvestmentFraction=$g/$rate
    }
}

function Get-Portfolio($settings,[decimal]$rate,[string]$variant='Base') {
    $weighted = [decimal]0
    $values = [ordered]@{}
    $probability = [decimal]0
    foreach ($id in $cases.Keys) {
        $values[$id] = Get-CaseValue $id $settings $rate $variant
        $weight = D $cases[$id].Probability
        $probability += $weight
        $weighted += $weight*$values[$id].Value
    }
    if ($probability -ne 1) { throw "Probability sum is $probability." }
    return @{ Values=$values; Weighted=$weighted }
}

if ($Rank) {
    $impact = foreach ($key in $ranges.Keys) {
        $settings = [ordered]@{}
        foreach ($setting in $base.Keys) { $settings[$setting]=$base[$setting] }
        $settings[$key] = D $ranges[$key][0]
        $lower = (Get-Portfolio $settings $baseRate).Weighted
        $settings[$key] = D $ranges[$key][1]
        $upper = (Get-Portfolio $settings $baseRate).Weighted
        [pscustomobject]@{ Assumption=$key; Low=$ranges[$key][0]; High=$ranges[$key][1]; ValueLow=$lower;
            ValueHigh=$upper; Spread=(MaxD ($upper-$lower) ($lower-$upper)) }
    }
    $impact | Sort-Object Spread -Descending | Format-Table -AutoSize
    if ($Export) { $impact | Sort-Object Spread -Descending | Export-Csv (Join-Path $PSScriptRoot '02-model-assumption-ranks.csv') -NoTypeInformation }
    return
}

if ($Test) {
    if (-not $ranges.Contains($Test) -or -not $End) { throw 'Provide a named test and Low or High.' }
    $base[$Test] = if ($End -eq 'Low') { D $ranges[$Test][0] } else { D $ranges[$Test][1] }
}

$opening = Get-Opening $base
$main = Get-Portfolio $base $baseRate
$rateDown = Get-Portfolio $base ($baseRate-[decimal]0.01)
$rateUp = Get-Portfolio $base ($baseRate+[decimal]0.01)
$without = Get-Portfolio $base $baseRate 'NoBorrow'
$heldRatios = Get-Portfolio $base $baseRate 'PreFade'
$summary = foreach ($id in $cases.Keys) {
    $item = $main.Values[$id]
    $periodFive = $null
    $periodTen = $null
    $marginTen = $null
    if ($id -ne 'D') {
        $periodFive = $item.Rows[4].Revenue
        $periodTen = $item.Rows[-1].Revenue
        $marginTen = $item.Rows[-1].Margin
    }
    [pscustomobject]@{
        ID=$id; Probability=$cases[$id].Probability; Value=$item.Value; Unfloored=$item.Unfloored
        PVExplicit=$item.OwnerPV; PVTerminal=$item.TerminalPV; OperatingPV=$item.OperatingPV; PeriodFive=$periodFive
        PeriodTen=$periodTen; MarginTen=$marginTen
        RateDown=$rateDown.Values[$id].Value; RateUp=$rateUp.Values[$id].Value
        NoBorrow=$without.Values[$id].Value; PreFade=$heldRatios.Values[$id].Value
    }
}

$opening.GetEnumerator() | Sort-Object Name | Format-Table -AutoSize
$summary | Format-List
'Weighted per share (base, minus 100bp, plus 100bp, no new borrowing, prefade): {0:N4}, {1:N4}, {2:N4}, {3:N4}, {4:N4}' -f
    $main.Weighted,$rateDown.Weighted,$rateUp.Weighted,$without.Weighted,$heldRatios.Weighted

if ($Export) {
    $main.Values.Values | ForEach-Object { $_.Rows } | Where-Object { $_ } |
        Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $main.Values.Values | Select-Object ID,OwnerPV,OperatingPV,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalTax,TerminalNI,TerminalNOPAT,TerminalInvestment,TerminalDA,TerminalCapex,TerminalIP,TerminalWorkingInvestment,TerminalL,TerminalBorrowing,TerminalOwner,TerminalValue,TerminalPV,ReinvestmentFraction,Realized,Claims |
        Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
}

