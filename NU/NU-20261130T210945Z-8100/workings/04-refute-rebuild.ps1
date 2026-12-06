# Nu Holdings refutation reconstruction. USD billions and Class A-equivalent billions.
param([switch]$Annual)
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$rate = $treasury + $erp
$sources = @{
    Equity = [decimal]14.344937
    Assets = [decimal]87.428575
    Liabilities = [decimal]73.083638
    Bills = [decimal]3.081238
    Cash = [decimal]13.772277
    Securities = [decimal]21.151515
    Reserves = [decimal]10.220487
    NetCards = [decimal]22.361493
    NetLoans = [decimal]12.209458
    CardEcl = [decimal]4.884428
    LoanEcl = [decimal]2.202391
    GrossCards = [decimal]27.176528
    GrossLoans = [decimal]14.411849
    JuneGross = [decimal]25.961122 + [decimal]13.437254
    BrazilCustomer = [decimal]4.035623
    MexicoCustomer = [decimal]0.348676
    OtherCustomer = [decimal]0.142957
    CardIncome = [decimal]1.905602
    LoanIncome = [decimal]1.770960
    Revenue = [decimal]5.820364
    Deposits = [decimal]47.486801
    Network = [decimal]16.853704
    Repos = [decimal]1.004997
    SecuredMargin = [decimal]1.898884
    Acquired = [decimal]0.045176
    PPE = [decimal]0.078959
    Intangibles = [decimal]0.812107
    LeaseAsset = [decimal]0.067099
    Goodwill = [decimal]0.409371
    Dta = [decimal]3.345530
    Ecl = [decimal]1.668487
    EclOther3 = [decimal]0.111998
    EclOther9 = [decimal]0.135372
    Legacy9 = [decimal]0.133551
    BillAccrual9 = [decimal]0.286162
    BillAccrual6 = [decimal]0.185043
    ParentLiquid = [decimal]3.6
    SeptemberShares = [decimal]3.815933617 + [decimal]1.022600698
    Dilution = [decimal]0.044299 + [decimal]0.002108 + [decimal]0.013577733
}
# FY25, 9M26, 9M25. Sources: filed IFRS statements and their notes.
$baseHistory = [ordered]@{
    Revenue = 15.774741,16.301539,11.088875
    GrossProfit = 6.625002,6.648309,4.681963
    Opex = 2.752894,3.093358,1.887914
    Pretax = 3.868419,3.540912,2.790724
    Tax = 0.996747,0.516834,0.813851
    NetCommon = 2.868892,3.023091,1.976514
    ExpectedCreditLoss = 4.204876,4.868715,2.963219
    DA = 0.097968,0.120553,0.069962
    PPE = 0.007215,0.038847,0.006949
    IntangibleCapex = 0.333554,0.305881,0.271213
    StockComp = 0.329456,0.330852,0.253074
    CashTax = 1.641663,2.057201,1.479284
    Acquisitions = 0.001539,0,0
    Associates = 0,0.004957,0
    InternalIntangibles = 0.285670,0.260285,0.208153
    CashFromOps = 3.500464,-1.049562,2.669433
    SecuritiesMovement = -4.812896,-4.874138,-3.643301
    CardsMovement = -12.445835,-11.659724,-8.605990
    LoansMovement = -10.306930,-9.893393,-7.706230
    BcbDepositMovement = -2.749819,-0.686307,-1.340493
    DepositMovement = 12.861282,5.591089,9.347544
    NetworkMovement = 4.132411,3.207093,2.436827
    OtherReceivablesMovement = 0.406251,0.555299,0.401170
    OtherAssetsMovement = -0.828600,-0.897811,-0.780969
    DeferredIncomeMovement = 0.005791,0.012766,0.036215
    OtherLiabilityMovement = 2.659676,2.009086,2.490960
}
# Model judgments retained for reconciliation and revised cases.
$holdcoReserve = [decimal]2
$excessYield = [decimal]0.045
$leaseCapex = [decimal]0.025
$minority = [decimal]0.001
$taxUse = [decimal[]](0.050,0.045,0.035,0.025099,0,0,0,0,0,0)
$rollTaxAsset = [decimal]0.155099
$regionalSettlement = [decimal]1 / 27
$q4 = @{
    BookGrowth=[decimal]0.06; Active=[decimal[]](0.02,0.045,0.095); Fees=[decimal]1.1
    Float=[decimal]1.03; Deposits=[decimal]0.045
    DepInterest=[decimal]1.304; SecInterest=[decimal]0.072; OtherInterest=[decimal]0.128
    Transaction=[decimal]0.025; Guidance=[decimal]0.1925
    NineMonthNetRev=[decimal]3.672 + [decimal]4.132 + [decimal]4.386
    NineMonthOpEx=[decimal]0.648 + [decimal]0.806 + [decimal]0.846
    ManagerialNet=[decimal]4.7; Bridge=[decimal]0.233; Global=[decimal]0.012
    CashCapex=[decimal]0.126; DA=[decimal]0.048; SBC=[decimal]0.125; Tax=[decimal]0.28
    BillRate=[decimal]0.1425; Associate=[decimal]0.008; OtherInv=[decimal]0.003
}
# Comparator and historical return checks. Inter filing amounts are BRL thousands.
$ptax = [decimal]5.5501
$interEquity26 = [decimal]11045299
$interEquity25 = [decimal]9679815
$interProfit26 = [decimal]1241139
$interProfit25 = [decimal]937998
$nuEquitySep25 = [decimal]10.553540
$nuBillsSep25 = [decimal]2.050148
$nuCashSep25 = [decimal]3.4
$nuTtmBills = [decimal]0.255926 + [decimal]0.286162 - [decimal]0.166610
$nuNormalizedTax = [decimal]0.29
$oldValues = @{ B=[decimal]17.251130; R=[decimal]19.229796; G=[decimal]19.731091; C=[decimal]9.114062; T=[decimal]4.866031 }

$cases = [ordered]@{
 B = @{
  Name='Brazil Deepening'; P=[decimal]0.40; G=[decimal]0.035; R=[decimal]0.14
  BR=7,6,5,4,3.5,3,2.7,2.4,2.2,2; MX=14,12,10,8,7,6,5,4.5,4,3.5; CO=21,17,14,11,8,7,6,5,4.5,4
  Intensity=11,9,8,6,5,4,3,2.5,2,1.7; FeeActive=8,7,6,5,4,3.5,3,2.5,2.2,2
  Yield=35.1,34.2,33.2,32.3,31.5,31,30.5,30.1,29.8,29.8; ECL=14.5,14.4,14.25,14.1,13.95,13.8,13.65,13.55,13.5,13.5
  Tax=28,29,29.5,30,30,30,30,30,30,30; Ops=12.5,12.3,12.15,12,11.9,11.8,11.7,11.65,11.6,11.6
  Capex=2.05,2,1.95,1.9,1.85,1.8,1.75,1.73,1.7,1.7; DA=0.78,0.85,0.94,1.02,1.1,1.19,1.25,1.31,1.36,1.42
  WC=25.5,24.8,24.1,23.5,23,22.65,22.3,22.1,22,22; Dep=113,112,111,110,109,108.5,108,107.5,107,107
  CardEnd=[decimal]0.59; AllowEnd=[decimal]0.143; DepEnd=[decimal]0.084; FloatEnd=[decimal]0.085; Other=[decimal]0.001
  RegionalIntensity=0; Global=0.055,0.085,0.115,0.145,0.17,0.195,0.215,0.231,0.244,0.256
 }
 R = @{
  Name='Regional Replication'; P=[decimal]0.25; G=[decimal]0.038; R=[decimal]0.14
  BR=6.5,5.8,5,4,3.5,3,2.7,2.4,2.2,2; MX=19,17,15,13,11,9,8,7,6,5; CO=26,23,20,17,14,11,9,8,7,5.5
  Intensity=11,9,8,7,5,4,3.5,2.8,2.2,1.7; FeeActive=8,8,7,6,5,4,3,2.7,2.4,2
  Yield=35.1,34.3,33.5,32.7,32,31.4,30.9,30.5,30.1,30.1; ECL=15.5,15.2,14.8,14.5,14.2,13.95,13.7,13.5,13.35,13.35
  Tax=28,28.7,29,29.3,29.5,29.5,29.5,29.5,29.5,29.5; Ops=13.15,13.05,12.8,12.55,12.3,12.05,11.85,11.7,11.6,11.6
  Capex=2.3,2.28,2.2,2.1,2,1.92,1.87,1.82,1.8,1.8; DA=0.79,0.9,1.02,1.11,1.2,1.28,1.36,1.42,1.47,1.53
  WC=26.5,25.8,25,24.2,23.5,22.95,22.50,22.2,22,22; Dep=112,112,113,114,115,116,117,117.5,118,118
  CardEnd=[decimal]0.59; AllowEnd=[decimal]0.15; DepEnd=[decimal]0.082; FloatEnd=[decimal]0.084; Other=[decimal]0.0015
  RegionalIntensity=4; Global=0.055,0.085,0.115,0.145,0.17,0.195,0.215,0.231,0.244,0.256
 }
 G = @{
  Name='Cross-Border Scale'; P=[decimal]0.05; G=[decimal]0.04; R=[decimal]0.14
  BR=7,6,5,4,3.5,3,2.7,2.4,2.2,2; MX=14,12,10,8,7,6,5,4.5,4,3.5; CO=21,17,14,11,8,7,6,5,4.5,4
  Intensity=11,9,8,6,5,4,3,2.5,2,1.7; FeeActive=8,7,6,5,4,3.5,3,2.5,2.2,2
  Yield=35.1,34.2,33.2,32.3,31.5,31,30.5,30.1,29.8,29.8; ECL=14.5,14.4,14.25,14.1,13.95,13.8,13.65,13.55,13.5,13.5
  Tax=28,29,29.5,30,30,30,30,30,30,30; Ops=12.55,12.35,12.20,12.05,11.95,11.85,11.75,11.70,11.65,11.65
  Capex=2.2,2.3,2.35,2.3,2.15,2,1.94,1.9,1.87,1.85; DA=0.79,0.9,1.04,1.17,1.29,1.4,1.48,1.54,1.59,1.63
  WC=25.5,24.8,24.1,23.5,23,22.65,22.3,22.1,22,22; Dep=113,112,111,110,109,108.5,108,107.5,107,107
  CardEnd=[decimal]0.59; AllowEnd=[decimal]0.143; DepEnd=[decimal]0.084; FloatEnd=[decimal]0.085; Other=[decimal]0.0015
  RegionalIntensity=0
  # USD bn of settled flow and effective revenue as percent of flow, including cards and balance services.
  CrossVolume=7,24,65,130,228,345,454,550,628,683
  CrossYield=0.72,0.78,0.83,0.88,0.91,0.94,0.95,0.95,0.95,0.95
  CrossDirect=80,72,66,61,58,55,53,52,51,51
  CrossOpex=0.19,0.26,0.36,0.48,0.59,0.69,0.80,0.89,0.96,1.00
 }
 C = @{
  Name='Competitive Convergence'; P=[decimal]0.20; G=[decimal]0.0275; R=$null
  BR=5.5,4.2,3.5,3,2.6,2.3,2,1.9,1.8,1.8; MX=12,10,8,7,6,5,4,3.5,3,3; CO=17,14,11,9,7,6,5,4,3.5,3
  Intensity=8,6,4.5,3.5,3,2.5,2,1.6,1.35,1.25; FeeActive=4,3.5,3,2.5,2,1.7,1.55,1.5,1.4,1.35
  Yield=34.4,32.8,31.5,30.4,29.5,28.7,28.0,27.4,27.1,27.1; ECL=15.2,14.9,14.55,14.2,13.85,13.5,13.2,12.9,12.75,12.75
  Tax=28,29,30,30,30,30,30,30,30,30; Ops=13.2,13.45,13.65,13.85,14.05,14.2,14.35,14.45,14.5,14.55
  Capex=2.06,2,1.96,1.92,1.87,1.83,1.8,1.77,1.75,1.75; DA=0.79,0.88,0.97,1.05,1.15,1.23,1.32,1.38,1.43,1.49
  WC=26,25.8,25.5,25.2,25,24.8,24.65,24.5,24.4,24.4; Dep=113,112,111,110,109,108,107,106,105,105
  CardEnd=[decimal]0.64; AllowEnd=[decimal]0.154; DepEnd=[decimal]0.092; FloatEnd=[decimal]0.083; Other=[decimal]0.0007
  RegionalIntensity=0; Global=0.045,0.058,0.066,0.073,0.078,0.081,0.083,0.085,0.087,0.089
 }
 T = @{
  Name='Capital Retrenchment'; P=[decimal]0.08; G=[decimal]0.025; R=$null
  BR=3,0,0.5,1,2,2.5,2.5,2.3,2.1,2; MX=8,2,1.5,2,4,5,5,4.4,4,3.5; CO=10,3,2,3,5,6,5.5,5,4.5,4
  Intensity=-3,-9,-6,0,2,3,3,2.5,1.8,1.3; FeeActive=1,-1,0,1,2,2.5,2.2,2,1.8,1.5
  Yield=34,31.3,29,27.8,27.1,26.8,26.6,26.5,26.5,26.5; ECL=21.5,22,18.5,15.7,14.6,14.0,13.6,13.25,13,13
  Tax=30,31,31,31,31,31,31,31,31,31; Ops=15.4,16.2,16.1,15.7,15.45,15.2,15.05,14.95,14.85,14.85
  Capex=1.9,1.7,1.6,1.6,1.64,1.67,1.7,1.7,1.7,1.7; DA=0.82,0.91,1.02,1.1,1.18,1.25,1.32,1.37,1.42,1.46
  WC=30,35,35.5,34,32,30.5,29.5,28.5,28,28; Dep=108,105,104,104,104,105,105,105,105,105
  CardEnd=[decimal]0.53; AllowEnd=[decimal]0.152; DepEnd=[decimal]0.091; FloatEnd=[decimal]0.081; Other=[decimal]0.0003
  RegionalIntensity=0; Global=0.035,0.041,0.044,0.046,0.048,0.05,0.052,0.054,0.056,0.058
 }
}
$distressAssetsHaircut = [decimal]0.50
$distressLiquidityHaircut = [decimal]0.04
$distressResolutionCosts = [decimal]0.75
$distressP = [decimal]0.02
$parentCashDeployedInResolution = [decimal]3.6
# Extra restricted operating liquidity for local capital restoration in T.
$retainedStressCash = [decimal[]](0, 0, 0.65, 1.30, 1.80, 2, 1.75, 1.25, 0.75, 0)



function Dec ($x) { [decimal]$x }
function Mean ([decimal]$a,[decimal]$b) { ($a+$b)/2 }
function Trend ([decimal]$start,[decimal]$end,[decimal]$progress) { $start+($end-$start)*$progress }
function Total ($numbers) {
    $sum = [decimal]0
    foreach ($number in $numbers) { $sum += [decimal]$number }
    $sum
}
function Fmt ($numbers) { ($numbers | ForEach-Object { ([decimal]$_).ToString('0.000000',[cultureinfo]::InvariantCulture) }) -join '|' }
function Check ([decimal]$actual,[decimal]$expected,[string]$message) {
    if ([math]::Abs($actual-$expected) -gt [decimal]0.00000001) { throw "$message ($actual, $expected)" }
}
$known = [decimal]1
foreach ($i in 1..2) { $known *= [decimal]1.10 }
Check ([decimal]121/$known) 100 'Known discounting example'
Check $sources.Assets ($sources.Equity+$sources.Liabilities) 'Filed balance sheet'
Check $rate ([decimal]0.0934) 'Discount rate sum'
$ttm = @{}
foreach ($line in $baseHistory.Keys) {
    $values = $baseHistory[$line]
    $ttm[$line] = (Dec $values[0]) + (Dec $values[1]) - (Dec $values[2])
}
$ttmOp = $ttm.GrossProfit-$ttm.Opex
$ttmCapex = $ttm.PPE+$ttm.IntangibleCapex
$ttmOther = $ttm.Acquisitions+$ttm.Associates
$ttmCfWorking = - (Total ($ttm.Keys | Where-Object { $_ -like '*Movement' } | ForEach-Object { $ttm[$_] }))
$shares = $sources.SeptemberShares+$sources.Dilution
$cash = $sources.Cash+$sources.Securities+$sources.Reserves
$netCredit = $sources.NetCards+$sources.NetLoans
$secured = $sources.Repos+$sources.SecuredMargin
$otherLiab = $sources.Liabilities-$sources.Bills-$sources.Deposits-$sources.Network-$secured
$product = $sources.PPE+$sources.Intangibles+$sources.LeaseAsset-$sources.Acquired
$miscAssets = $sources.Assets-$netCredit-$cash-$product-$sources.Acquired
$excess = $sources.ParentLiquid-$holdcoReserve
$ic = $sources.Equity+$sources.Bills-$excess
$borrowRatio = $sources.Bills/$ic
$septWC = $ic-$product-$sources.Acquired
$weights = [decimal[]]($sources.BrazilCustomer,$sources.MexicoCustomer,$sources.OtherCustomer)
$covered = Total $weights
$weights = [decimal[]]@($weights | ForEach-Object { $_/$covered })
$customerFees = $covered-$sources.CardIncome-$sources.LoanIncome
$feesSep = [decimal[]]@($weights | ForEach-Object { 4*$customerFees*$_ })
$opFloatSep = $sources.Revenue-$covered
$actualBillsQ3 = $sources.BillAccrual9-$sources.BillAccrual6
$legacyMin = $sources.Legacy9-($sources.EclOther9-$sources.EclOther3)
$legacyMax = $sources.EclOther3
$sep25Capital = $nuEquitySep25+$nuBillsSep25-($nuCashSep25-$holdcoReserve)
$ttmNOPAT = ($ttm.Pretax+$nuTtmBills+$sources.Legacy9-$excess*$excessYield)*(1-$nuNormalizedTax)
$nuROIC = $ttmNOPAT/(Mean $sep25Capital $ic)
$adjustedQ3Margin = ([decimal]2.436898-[decimal]1.078264+$actualBillsQ3+$legacyMin-$excess*$excessYield/4)/($sources.Revenue-$excess*$excessYield/4)
$interAddEquity = ($interEquity26-$interEquity25)/$ptax/1000
$interAddProfit = ($interProfit26-$interProfit25)*4/3/$ptax/1000
$month12 = $valuationDate.AddYears(1)
$month120 = $valuationDate.AddYears(10)
"TIMING|$($valuationDate.ToString('yyyy-MM-dd'))|$($month12.ToString('yyyy-MM-dd'))|$($month120.ToString('yyyy-MM-dd'))"
"BENCH|$(Fmt @($sep25Capital,$ttmNOPAT,$nuROIC,$adjustedQ3Margin,$interAddEquity,$interAddProfit,($interAddProfit/$interAddEquity)))"
"RATE|$(Fmt @($rate,$shares,$excess,$ic,$borrowRatio,$actualBillsQ3,$legacyMin,$legacyMax))"
"TTM|$(Fmt @($ttm.Revenue,$ttmOp,$ttm.NetCommon,$ttm.ExpectedCreditLoss,$ttm.DA,$ttmCapex,$ttm.StockComp,$ttmOther,$ttmCfWorking,$ttm.CashTax,$ttm.Pretax,$ttm.Tax,$ttm.CashFromOps,$ttm.InternalIntangibles))"

function Opening ([int]$step) {
    $grossCards = $sources.NetCards+$sources.CardEcl
    $june = [decimal]39.4
    if ($step -ge 1) {
        $grossCards = $sources.GrossCards
        $june = $sources.JuneGross
    }
    $gross = $grossCards+$sources.GrossLoans
    $legacy = [decimal]0.110
    if ($step -ge 4) { $legacy = $legacyMin }
    $allow = ($gross-$netCredit)/$gross
    $cards = $grossCards/$gross
    $yield = 4*($sources.CardIncome+$sources.LoanIncome)/(Mean $june $gross)
    $loss = 4*($sources.Ecl-$legacy)/(Mean $june $gross)
    $quarterAverage = $gross*(1+$q4.BookGrowth/2)
    $credit = $quarterAverage*$yield/4
    $fee = $customerFees*$q4.Fees
    $float = $opFloatSep*$q4.Float-$excess*$excessYield/4
    $rev = $credit+$fee+$float+$q4.Global
    $ecl = $quarterAverage*$loss/4
    $billInt = $sources.Bills*$q4.BillRate/4
    $opCost = $q4.Guidance*($q4.NineMonthNetRev+$q4.ManagerialNet)-$q4.NineMonthOpEx+$q4.Bridge
    $gp = $rev-$q4.DepInterest-$q4.SecInterest-$q4.OtherInterest-$ecl-$rev*$q4.Transaction
    $pretax = $gp-$opCost-$billInt-$q4.Associate
    $tax = $pretax*$q4.Tax
    $ni = ($pretax-$tax)*(1-$minority)
    $capex = $q4.CashCapex+$leaseCapex/4

    $g = 1+$q4.BookGrowth*[decimal]2/3
    $nov = @{
        Loans=[decimal[]]@($weights | ForEach-Object { $gross*$g*$_ })
        Fees=[decimal[]]@(for($k=0;$k -lt 3;$k++) { $feesSep[$k]*(1+$q4.Active[$k]*[decimal]2/3) })
        Dep=$sources.Deposits*(1+$q4.Deposits*[decimal]2/3)
        Network=$sources.Network*$g
        WC=$septWC+($ni-$capex+$q4.DA-$q4.OtherInv)*[decimal]2/3
        Product=$product+($capex-$q4.DA)*[decimal]2/3
        Acquire=$sources.Acquired+$q4.OtherInv*[decimal]2/3
        Equity=$sources.Equity-$excess+$ni*[decimal]2/3
        Debt=$sources.Bills; Restricted=[decimal]0
    }
    $nov.Secured=$nov.Dep*$secured/$sources.Deposits
    $nov.Liquid=$nov.WC-$gross*$g*(1-$allow)-$miscAssets+$nov.Dep+$nov.Network+$nov.Secured+$otherLiab
    Check ($nov.WC+$nov.Product+$nov.Acquire) ($nov.Equity+$nov.Debt) 'November opening'
    $gDec = 1+$q4.BookGrowth
    $dec = @{
        Loans=[decimal[]]@($weights | ForEach-Object { $gross*$gDec*$_ })
        Fees=[decimal[]]@(for($k=0;$k -lt 3;$k++) { $feesSep[$k]*(1+$q4.Active[$k]) })
        Dep=$sources.Deposits*(1+$q4.Deposits)
        Network=$sources.Network*$gDec
        WC=$septWC+$ni-$capex+$q4.DA-$q4.OtherInv
    }
    $dec.Secured=$dec.Dep*$secured/$sources.Deposits
    $dec.Liquid=$dec.WC-$gross*$gDec*(1-$allow)-$miscAssets+$dec.Dep+$dec.Network+$dec.Secured+$otherLiab
    @{
        Nov=$nov;Dec=$dec;Gross=$gross;GrossCards=$grossCards;LossRate=$loss;Yield=$yield;Allowance=$allow;Cards=$cards
        Rev=$rev;Fees=$fee;Credit=$credit;Float=$float;Opex=$opCost;GP=$gp;Ecl=$ecl;NI=$ni;DA=$q4.DA
        Capex=$capex;BillInt=$billInt;Pretax=$pretax;Tax=$tax;Legacy=$legacy
    }
}

function Recompute ([string]$id,[int]$step,[decimal]$discount,[bool]$noDebt=$false,[bool]$hold=$false) {
    $case = $cases[$id]
    $start = Opening $step
    $prev = $start.Nov
    $years = [System.Collections.Generic.List[object]]::new()
    $pv = [decimal]0
    $divisor = [decimal]1
    $debtFraction = $borrowRatio
    if ($id -eq 'T' -or $noDebt) { $debtFraction = [decimal]0 }
    $remain = $rollTaxAsset
    $geo = 'BR','MX','CO'

    for ($j=0; $j -lt 10; $j++) {
        $period = $j+1
        $frac = (Dec $period)/10
        $janFraction = [decimal]1
        $reference = $prev
        if ($period -eq 1) {
            $janFraction = [decimal]11/12
            if ($step -ge 2) { $reference = $start.Dec }
        }
        $gLoans = [decimal[]]::new(3)
        $feeRun = [decimal[]]::new(3)
        $creditRev = [decimal[]]::new(3)
        $feeRev = [decimal[]]::new(3)
        $loanYield = (Dec $case.Yield[$j])/100
        for ($i=0; $i -lt 3; $i++) {
            $accounts = 1+(Dec ($case[$geo[$i]][$j]))/100
            $li = (Dec $case.Intensity[$j])/100
            if ($i -gt 0) { $li += (Dec $case.RegionalIntensity)*(1-$frac)/100 }
            $gLoans[$i] = $prev.Loans[$i]*$accounts*(1+$li)
            $feeRun[$i] = $prev.Fees[$i]*$accounts*(1+(Dec $case.FeeActive[$j])/100)
            $creditRev[$i] = (Mean $reference.Loans[$i] $gLoans[$i])*$loanYield*$janFraction
            $feeRev[$i] = (Mean $reference.Fees[$i] $feeRun[$i])*$janFraction
            if ($period -eq 1) {
                $creditRev[$i] += $start.Credit*$weights[$i]/3
                $feeRev[$i] += $start.Fees*$weights[$i]/3
            }
        }
        $region = [decimal[]]@(for($k=0;$k -lt 3;$k++) { $creditRev[$k]+$feeRev[$k] })
        $crossContribution = [decimal]0
        $crossOperating = [decimal]0.070
        $crossDirect = [decimal]0.75
        if ($id -eq 'G') {
            $cross = (Dec $case.CrossVolume[$j])*(Dec $case.CrossYield[$j])/100
            $crossDirect = (Dec $case.CrossDirect[$j])/100
            $crossOperating = Dec $case.CrossOpex[$j]
        } else { $cross = Dec $case.Global[$j] }
        $janCross = $cross
        if ($period -eq 1) { $cross = $janCross*$janFraction+$q4.Global/3 }
        $gross = Total $gLoans
        $dep = $gross*(Dec $case.Dep[$j])/100
        $assetSecured = $dep*$secured/$sources.Deposits
        if ($id -eq 'T') { $assetSecured *= [decimal]0.85 }
        $newNetCredit = $gross*(1-(Trend $start.Allowance $case.AllowEnd $frac))
        $cardMix = Trend $start.Cards $case.CardEnd $frac
        if ($step -lt 3) { $network = $gross*$cardMix*$sources.Network/$start.GrossCards }
        else {
            $weightedExposure = $gLoans[0]+($gLoans[1]+$gLoans[2])*$regionalSettlement
            $septWeights = $weights[0]+(1-$weights[0])*$regionalSettlement
            $network = $weightedExposure*$cardMix*$sources.Network/($start.GrossCards*$septWeights)
        }
        $feeGrowth = (Total $feeRun)/(Total $feesSep)
        $newMisc = $sources.Goodwill+$sources.Dta+($miscAssets-$sources.Goodwill-$sources.Dta)*$feeGrowth-($rollTaxAsset-$remain)
        $newOtherLiab = $otherLiab*$feeGrowth
        $restricted = [decimal]0
        if ($id -eq 'T') { $restricted = $retainedStressCash[$j] }
        $bankWc = $gross*(Dec $case.WC[$j])/100+$restricted
        $wc = $bankWc+$newMisc-$newOtherLiab+$cross*[decimal]0.10
        $cashOffset = $dep+$network+$assetSecured+$newOtherLiab-$newNetCredit-$newMisc
        $floatYield = Trend ([decimal]0.116) $case.FloatEnd $frac
        $customerRev = Total $region
        if ($hold -and $period -gt 5) {
            $wcToRevenue = $years[4].WC/$years[4].Revenue
            $revAtZeroWC = $customerRev+$cross+(Mean ($prev.Liquid-$prev.Restricted) ($cashOffset-$restricted))*$floatYield
            $wc = $wcToRevenue*$revAtZeroWC/(1-$wcToRevenue*$floatYield/2)
        }
        $liquid = $wc+$cashOffset
        $float = (Mean ($reference.Liquid-$prev.Restricted) ($liquid-$restricted))*$floatYield*$janFraction
        if ($period -eq 1) { $float += $start.Float/3 }
        $bankRev = $customerRev+$float
        $revenue = $bankRev+$cross
        Check $revenue ((Total $region)+$cross+$float) "$id P$period revenue totals"
        $depRate = Trend ([decimal]0.109) $case.DepEnd $frac
        $secRate = Trend ([decimal]0.096) ([decimal]0.076) $frac
        $billRate = Trend $q4.BillRate ([decimal]0.104) $frac
        if ($id -eq 'C') { $billRate += [decimal]0.005*$frac }
        if ($id -eq 'T') {
            $secRate += [decimal]0.028*(1-$frac)
            $billRate += [decimal]0.018*(1-$frac)+[decimal]0.008
        }
        $depCost = (Mean $reference.Dep $dep)*$depRate*$janFraction
        $secCost = (Mean $reference.Secured $assetSecured)*$secRate*$janFraction
        $ecl = (Mean (Total $reference.Loans) $gross)*(Dec $case.ECL[$j])/100*$janFraction
        $newFinanceRatio = Trend ([decimal]0.021) ([decimal]0.015) $frac
        $transactionRatio = Trend $q4.Transaction ([decimal]0.0225) $frac
        $bankRun = $bankRev
        $crossRun = $cross
        if ($period -eq 1 -and $step -ge 2) {
            $bankRun = $bankRev-($start.Credit+$start.Fees+$start.Float)/3
            $crossRun = $cross-$q4.Global/3
        }
        $financeOther = $bankRev*$newFinanceRatio*$janFraction
        $transaction = $bankRev*$transactionRatio+$cross*$crossDirect
        if ($period -eq 1) {
            $depCost += $q4.DepInterest/3
            $secCost += $q4.SecInterest/3
            $ecl += $start.Ecl/3
            if ($step -ge 2) {
                $financeOther = $bankRun*$newFinanceRatio+$q4.OtherInterest/3
                $transaction = $bankRun*$transactionRatio+$crossRun*$crossDirect+$start.Rev*$q4.Transaction/3
            } else { $financeOther += $q4.OtherInterest/3 }
        }
        $grossProfit = $revenue-$depCost-$secCost-$ecl-$financeOther-$transaction
        $sbcRate = Trend ([decimal]0.020) ([decimal]0.014) $frac
        $taxRate = (Dec $case.Tax[$j])/100
        $capex = ($revenue*(Dec $case.Capex[$j])/100+$leaseCapex)*$janFraction
        $da = $revenue*(Dec $case.DA[$j])/100*$janFraction
        $sbc = $revenue*$sbcRate*$janFraction
        $cashOps = ($bankRev*(Dec $case.Ops[$j])/100+$crossOperating)*$janFraction
        $revTax = $bankRev*[decimal]0.0265*$janFraction
        $assoc = $revenue*[decimal]0.0013
        $investOther = $bankRev*$case.Other
        if ($period -eq 1) {
            if ($step -ge 2) {
                $runRevenue = $bankRun+$crossRun
                $capex = $runRevenue*(Dec $case.Capex[$j])/100+$leaseCapex*$janFraction
                $da = $runRevenue*(Dec $case.DA[$j])/100
                $sbc = $runRevenue*$sbcRate
                $cashOps = $bankRun*(Dec $case.Ops[$j])/100+$crossOperating*$janFraction
                $revTax = $bankRun*[decimal]0.0265
                $assoc = $runRevenue*[decimal]0.0013+$q4.Associate/3
                $investOther = $bankRun*$case.Other+$q4.OtherInv/3
            }
            $capex += $start.Capex/3
            $da += $start.DA/3
            $sbc += $q4.SBC/3
        }
        $operating = $grossProfit-$cashOps-$revTax-$da-$sbc
        if ($period -eq 1) {
            $operating += $start.DA/3+$q4.SBC/3-$start.Opex/3
        }
        if ($hold -and $period -gt 5) {
            $yr5 = $years[4]
            $operating=$revenue*$yr5.OI/$yr5.Revenue
            $da=$revenue*$yr5.DA/$yr5.Revenue
            $capex=$revenue*$yr5.Capex/$yr5.Revenue
        }
        $debtInterest = $prev.Debt*$billRate*$janFraction
        if ($period -eq 1) { $debtInterest += $start.BillInt/3 }
        $pretax = $operating-$debtInterest-$assoc
        $bookTax = [math]::Max([decimal]0,$pretax*$taxRate)
        if ($period -eq 1 -and $step -ge 2) {
            $bookTax = [math]::Max([decimal]0,($pretax-$start.Pretax/3)*$taxRate+$start.Tax/3)
        }
        $creditUsed = [math]::Min($remain,[math]::Min($taxUse[$j],$bookTax*[decimal]0.30))
        $remain -= $creditUsed
        $newMisc -= $creditUsed
        $wc -= $creditUsed
        $cashTax = $bookTax-$creditUsed
        $profit = $pretax-$bookTax
        $common = $profit-[math]::Max([decimal]0,$profit*$minority)
        $deltaWC = $wc-$prev.WC
        $investment = $deltaWC+$capex-$da+$investOther
        $newDebt = [math]::Max(-$prev.Debt,$debtFraction*$investment)
        $owner = $common+$da-$capex-$deltaWC-$investOther+$newDebt
        $debt = $prev.Debt+$newDebt
        $equity = $prev.Equity+$common-$owner
        $fixed = $prev.Product+$capex-$da
        $acquired = $prev.Acquire+$investOther
        $assets = $newNetCredit+$liquid+$newMisc+$fixed+$acquired
        $opLiab = $dep+$network+$assetSecured+$newOtherLiab
        $opex = $grossProfit-$operating
        Check ($assets-$opLiab) ($equity+$debt) "$id period $period operating balance sheet"
        Check ($wc+$fixed+$acquired) ($equity+$debt) "$id period $period sources and uses"
        Check ($common-$investment+$newDebt) $owner "$id period $period owner cash"
        if ($liquid -lt $dep*[decimal]0.22+$assetSecured -or $equity -lt $holdcoReserve+$gross*[decimal]0.955*[decimal]0.135 -or $fixed -le 0) {
            throw "$id period $period modeled operating floor"
        }
        if ($hold -and $period -gt 5) {
            Check ($operating/$revenue) ($yr5.OI/$yr5.Revenue) "$id held margin"
            Check ($capex/$revenue) ($yr5.Capex/$yr5.Revenue) "$id held capex"
            Check ($da/$revenue) ($yr5.DA/$yr5.Revenue) "$id held DA"
            Check ($wc/$revenue) ($yr5.WC/$yr5.Revenue) "$id held WC"
        }
        $divisor *= 1+$discount
        $pv += $owner/$divisor
        $state = @{
            Loans=$gLoans;Fees=$feeRun;Dep=$dep;Secured=$assetSecured;Liquid=$liquid;Restricted=$restricted
            WC=$wc;Product=$fixed;Acquire=$acquired;Equity=$equity;Debt=$debt
            Revenue=$revenue;OI=$operating;DA=$da;Capex=$capex;Assoc=$assoc;Rate=$billRate;Tax=$taxRate
            Common=$common;Owner=$owner;Interest=$debtInterest;BookTax=$bookTax;CashTax=$cashTax
            WCUse=$deltaWC;OtherInv=$investOther;Borrow=$newDebt;GP=$grossProfit;Opex=$opex
            Assets=$assets;OpLiab=$opLiab;Network=$network;Regions=$region;Float=$float;Global=$cross
            DepositCost=$depCost;SecuredCost=$secCost;Ecl=$ecl;FinanceOther=$financeOther;Transaction=$transaction;Sbc=$sbc
        }
        $years.Add($state)
        $prev=$state
    }
    $end = $years[9]
    $growth = $case.G
    $newReturn = $discount
    if ($null -ne $case.R) { $newReturn = $case.R }
    $opProfit = ($end.OI-$end.Assoc)*(1+$growth)
    $nopat = $opProfit*(1-$end.Tax)
    $ni11 = ($opProfit-$end.Debt*$end.Rate)*(1-$end.Tax)*(1-$minority)
    $inv11 = $growth*$nopat/$newReturn
    Check $inv11 (($growth/$newReturn)*$nopat) "$id terminal reinvestment"
    $owner11 = $ni11-$inv11*(1-$debtFraction)
    $terminal = $owner11/($discount-$growth)
    if ([math]::Abs($end.Revenue/$years[8].Revenue-1-$growth) -gt [decimal]0.02) { throw "$id fade threshold" }
    $raw = ($pv+$terminal/$divisor+$excess)/$shares
    @{ Value=[math]::Max([decimal]0,$raw);Raw=$raw;PVOwner=$pv;PVTV=$terminal/$divisor;TV=$terminal;NI11=$ni11
       NOPAT=$nopat;Investment11=$inv11;Owner11=$owner11;Rows=$years;Discount10=$divisor }
}


$distressResidual = $sources.Equity-$netCredit*$distressAssetsHaircut-($cash-$sources.ParentLiquid)*$distressLiquidityHaircut-$distressResolutionCosts
$parentNet = [math]::Max([decimal]0,$sources.ParentLiquid-$parentCashDeployedInResolution)
$distressCash = $parentNet+[math]::Max([decimal]0,$distressResidual-$parentNet)
$distressRaw = $distressResidual/(1+$rate)/$shares
$distressValue = $distressCash/(1+$rate)/$shares
$probability = $distressP+(Total @($cases.Keys | ForEach-Object { $cases[$_].P }))
Check $probability 1 'Probability total'
$priorWeighted = [decimal]0
$priorCase = @{}
"DISTRESS|$(Fmt @($distressResidual,$distressRaw,$distressValue,($sources.ParentLiquid/(1+$rate)/$shares)))"
for ($step=0; $step -le 4; $step++) {
    $o = Opening $step
    "START|$step|$(Fmt @($o.Gross,$o.Yield,$o.LossRate,$o.Rev,$o.NI,$o.GP,$o.Opex,$o.Ecl,$o.Nov.WC,(Total $o.Dec.Loans),$o.Dec.Dep,$o.Dec.Liquid))"
    $weighted = $distressValue*$distressP
    foreach ($id in $cases.Keys) {
        $base = Recompute $id $step $rate
        if ($step -eq 0 -and [math]::Abs($base.Value-$oldValues[$id]) -gt [decimal]0.00000051) {
            throw "Unreconciled reported base: $id, $($base.Value) vs $($oldValues[$id])"
        }
        $weighted += $base.Value*$cases[$id].P
        if ($step -gt 0) {
            "DELTA|$step|$id|$(Fmt @(($base.Value-$priorCase[$id])))"
        }
        $priorCase[$id]=$base.Value
        "VALUE|$step|$id|$(Fmt @($base.Value,$base.PVOwner,$base.PVTV,$base.NOPAT,$base.NI11,$base.Investment11,$base.Owner11,$base.TV,$base.Discount10))"
        if ($step -eq 0 -or $step -eq 4) {
            $low = Recompute $id $step ($rate-[decimal]0.01)
            $high = Recompute $id $step ($rate+[decimal]0.01)
            $no = Recompute $id $step $rate $true
            $held = Recompute $id $step $rate $false $true
            "SENS|$step|$id|$(Fmt @($low.Value,$high.Value,$no.Value,$held.Value))"
        }
        if ($step -eq 0 -or $step -eq 4) {
            $first = $base.Rows[0]; $fifth = $base.Rows[4]; $last = $base.Rows[9]
            $incremental = ($last.OI-$first.OI)/($last.Revenue-$first.Revenue)
            $shift = ($last.Revenue-$fifth.Revenue)
            $incrementalLate = ($last.OI-$fifth.OI)/$shift
            $lastCapital = $last.WC+$last.Product+$last.Acquire
            $fifthCapital = $fifth.WC+$fifth.Product+$fifth.Acquire
            $lastNOPAT = ($last.OI-$last.Assoc)*(1-$last.Tax)
            $fifthNOPAT = ($fifth.OI-$fifth.Assoc)*(1-$fifth.Tax)
            $incrementalROIC = ($lastNOPAT-$fifthNOPAT)/($lastCapital-$fifthCapital)
            "CASH|$step|$id|$(Fmt @($base.Rows | ForEach-Object { $_.Owner }))"
            "REINVEST|$step|$id|$(Fmt @($fifthCapital,$lastCapital,$fifthNOPAT,$lastNOPAT,$incrementalROIC,($cases[$id].G*$lastCapital)))"
            "DIAG|$step|$id|$(Fmt @($first.Revenue,$first.OI,$first.Common,$first.Owner,$first.Network,$first.DepositCost,$first.Ecl,$last.Revenue,$last.OI,$last.Common,$last.Owner,$last.Network,($last.OI/$last.Revenue),($last.Revenue/$base.Rows[8].Revenue-1),$incremental,$incrementalLate,($fifth.OI/$fifth.Revenue),($fifth.Capex/$fifth.Revenue),($fifth.DA/$fifth.Revenue),($fifth.WC/$fifth.Revenue),($last.WC+$last.Product+$last.Acquire),$last.Float,$last.Global))"
            if ($Annual) {
                for ($n=0; $n -lt 10; $n++) {
                    $x=$base.Rows[$n]
                    "ANNUAL|$step|$id|$($n+1)|$(Fmt @($x.Revenue,$x.GP,$x.Opex,$x.OI,$x.Interest,$x.BookTax,$x.Common,$x.DA,$x.Capex,$x.WCUse,$x.OtherInv,$x.Borrow,$x.Owner,$x.Assets,$x.OpLiab,$x.Debt,$x.Equity))"
                }
            }
        }
    }
    "WEIGHTED|$step|$(Fmt @($weighted,$probability,($weighted-$priorWeighted)))"
    $priorWeighted=$weighted
}

