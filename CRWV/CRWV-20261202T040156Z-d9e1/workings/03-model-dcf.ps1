# CoreWeave model stage. USD billions and billions of Class A equivalent shares.
# All inputs precede calculations. Case rows are periods 1 through 10.
$treasuryYield = [decimal]0.0506
$equityRiskPremium = [decimal]0.0462
$terminalGrowth = [decimal]0.03
$rateShock = [decimal]0.01
$dilutedShares = [decimal]0.614125724
$minimumCash = [decimal]1.25
$cashPct = [decimal]0.025
$federalTax = [decimal]0.21
$stateForeignTax = [decimal]0.04
$stateRateForNol = [decimal]0.025
$minTaxPct = [decimal]0.001
$interestDeductiblePct = [decimal]0.30
$maximumNolPct = [decimal]0.80
$legacyAnnualLimit = [decimal]0.80
$stateAnnualLimit = [decimal]0.15
$federalCreditPctLimit = [decimal]0.75
$legacyNol = [decimal]4.3
$stateNol = [decimal]0.905
$taxCredit = [decimal]0.076
$scheduledAmortPct = [decimal]0.12
$assetAdvancePct = [decimal]0.82
$retainedFleetDSCR = [decimal]1.35
$preFadePeriod = 7

$sep = [ordered]@{
    CashAndSecurities = [decimal]4.184
    RestrictedCash = [decimal]2.282
    Receivables = [decimal]4.280
    PrepaidAndOtherCurrent = [decimal]0.937
    Payables = [decimal]2.928
    Accruals = [decimal]5.641
    DepositsAndCustomerLiabilities = [decimal]12.017
    NetPPE = [decimal]56.778
    NetOperatingLeaseAsset = [decimal]0.225
    OtherAssets = [decimal]2.764
    StrategicInvestments = [decimal]0.356
    IntangiblesAndGoodwill = [decimal]1.334
    OtherLongTermLiabilities = [decimal]0.651
    DebtCarrying = [decimal]46.873
    DebtPrincipal = [decimal]47.505
    FinanceLeases = [decimal]0.649
    Equity = [decimal]4.025
}
$stub = [ordered]@{
    FYRevenueMidpoint = [decimal]13.150
    RevenueNineMonths = [decimal]8.314
    ExitAnnualizedRevenue = [decimal]20.5
    FYCapexMidpoint = [decimal]38.0
    CapexNineMonths = [decimal]30.650
    OctNovDA = [decimal]1.400
    OctNovEBIT = [decimal]0.250
    Q4InterestMidpoint = [decimal]1.1
    OctNovTax = [decimal]0.005
    OctNovDepositIncrease = [decimal]0.700
    OctNovOtherReinvestment = [decimal]0.150
    OctNovNewDraws = [decimal]2.600
    OctNovDebtRepayments = [decimal]1.600
}
$history = [ordered]@{
    AWS2024SegmentAssets = [decimal]155.953
    AWS2025SegmentAssets = [decimal]252.588
    AWS2025EBIT = [decimal]45.606
    CRWV2024Capital = [decimal]9.113
    CRWV2025Capital = [decimal]22.934
    CRWV2024EBIT = [decimal]0.324
    CRWV2025EBIT = [decimal]-0.046
    CRWVTrailingEBIT = [decimal]-0.076
}
# Capex is gross additions except period 10, when the model uses the sustainable replacement/growth blend.
# C sale receipts equal the book value of retired assets times ProceedsToBook.
$cases = @(
    @{
        ID = 'A'; Name = 'Merchant Compute'; Probability = [decimal]0.50
        TerminalReturn = [decimal]0
        JanNovGW = [decimal]2.0; JanNovComputeYield = [decimal]13.45
        JanNovServiceRevenue = [decimal]0; Annual2027Capex = [decimal]38.0
        GW = [decimal[]](0,2.75,3.60,4.35,5.00,5.85,6.75,7.60,8.35,9.0)
        ComputeYield = [decimal[]](0,13.5,13.0,12.5,12.0,12.0,11.8,11.65,11.5,11.0)
        ServiceYield = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        Direct = [decimal[]](.36,.355,.38,.39,.41,.42,.43,.445,.455,.465)
        ServiceDirect = [decimal]0.25
        DA = [decimal[]](.43,.415,.40,.39,.375,.355,.34,.325,.31,.30)
        RnD = [decimal[]](.045,.043,.041,.04,.038,.036,.035,.034,.034,.034)
        Selling = [decimal[]](.018,.019,.02,.021,.022,.022,.022,.022,.022,.022)
        Admin = [decimal[]](.06,.053,.05,.048,.046,.044,.042,.04,.039,.039)
        SBC = [decimal[]](.04,.036,.033,.032,.031,.030,.029,.028,.027,.027)
        GrossCapex = [decimal[]](0,43,44,41,38,37,37,36,35,0)
        NondepositWC = [decimal[]](-.04,.005,.025,.04,.05,.055,.06,.06,.06,.06)
        Deposits = [decimal[]](18.5,21,22,22,22,23,24,25,26,26.8)
        Other = [decimal[]](1,1.2,1.1,.8,.6,.5,.45,.35,.30,.25)
        Interest = [decimal[]](.09,.09,.0875,.084,.082,.08,.08,.079,.078,.078)
        Eligible = [decimal[]](.84,.84,.83,.82,.81,.80,.79,.78,.77,.76)
        Disposals = [decimal[]](0,0,0,0,0,0,0,0,0,0); ProceedsToBook = [decimal]0
        LegacyDebtRunoff = $null
        Weigh5 = [decimal]60; Weigh10 = [decimal]100
    }
    @{
        ID = 'B'; Name = 'Embedded Platform'; Probability = [decimal]0.20
        TerminalReturn = [decimal]0.15
        JanNovGW = [decimal]2.0; JanNovComputeYield = [decimal]13.45
        JanNovServiceRevenue = [decimal]0.35; Annual2027Capex = [decimal]39.0
        GW = [decimal[]](0,2.85,3.80,4.80,5.60,6.80,8.25,9.70,10.65,11)
        ComputeYield = [decimal[]](0,13.8,14,14,14,13.8,13.7,13.5,13.25,13)
        ServiceYield = [decimal[]](0,1.0,1.8,2.25,3,3.8,4.3,4.4,4.65,5)
        Direct = [decimal[]](.36,.35,.36,.37,.385,.397,.407,.420,.430,.440)
        ServiceDirect = [decimal]0.27
        DA = [decimal[]](.425,.412,.39,.365,.34,.32,.298,.28,.267,.255)
        RnD = [decimal[]](.048,.049,.05,.051,.052,.053,.054,.055,.055,.055)
        Selling = [decimal[]](.019,.021,.023,.025,.028,.03,.031,.031,.032,.032)
        Admin = [decimal[]](.060,.053,.05,.047,.044,.041,.039,.038,.037,.037)
        SBC = [decimal[]](.043,.042,.041,.04,.039,.038,.037,.036,.035,.035)
        GrossCapex = [decimal[]](0,46,52,55,56,58,60,62,61,0)
        NondepositWC = [decimal[]](-.04,0,.02,.035,.045,.05,.055,.055,.055,.055)
        Deposits = [decimal[]](19,23,27,30,32,36,42,48,52,54)
        Other = [decimal[]](1.1,1.4,1.5,1.6,1.5,1.35,1.2,1.10,1.0,.95)
        Interest = [decimal[]](.09,.0875,.083,.08,.077,.075,.073,.072,.072,.072)
        Eligible = [decimal[]](.84,.83,.81,.79,.77,.76,.75,.74,.74,.74)
        Disposals = [decimal[]](0,0,0,0,0,0,0,0,0,0); ProceedsToBook = [decimal]0
        LegacyDebtRunoff = $null
        Weigh5 = [decimal]95; Weigh10 = [decimal]200
    }
    @{
        ID = 'C'; Name = 'Capacity Harvest'; Probability = [decimal]0.15
        TerminalReturn = [decimal]0
        JanNovGW = [decimal]1.92; JanNovComputeYield = [decimal]13.20
        JanNovServiceRevenue = [decimal]0; Annual2027Capex = [decimal]34.0
        GW = [decimal[]](0,2.65,3.10,2.90,2.50,2.20,1.85,1.55,1.45,1.50)
        ComputeYield = [decimal[]](0,12.75,12,11.5,10,9.4,8.9,8.1,8.12,8.0)
        ServiceYield = [decimal[]](0,0,0,0,0,0,0,0,0,0)
        Direct = [decimal[]](.37,.39,.425,.47,.50,.52,.535,.54,.54,.53)
        ServiceDirect = [decimal]0.25
        DA = [decimal[]](.43,.42,.405,.395,.39,.37,.355,.33,.30,.28)
        RnD = [decimal[]](.044,.043,.04,.037,.032,.03,.025,.023,.023,.023)
        Selling = [decimal[]](.019,.02,.021,.021,.02,.02,.02,.02,.02,.02)
        Admin = [decimal[]](.065,.062,.063,.066,.07,.072,.07,.066,.058,.055)
        SBC = [decimal[]](.04,.037,.034,.032,.03,.028,.027,.026,.025,.025)
        GrossCapex = [decimal[]](0,21,12,7,5,4,3.6,3.5,3.5,0)
        NondepositWC = [decimal[]](-.04,.015,.03,.045,.05,.055,.06,.06,.06,.06)
        Deposits = [decimal[]](16,16.5,15.5,13,10,8,6,4.5,3.8,3.8)
        Other = [decimal[]](.7,.55,.35,.20,.15,.1,.1,.08,.08,.08)
        Interest = [decimal[]](.09,.095,.10,.10,.095,.092,.09,.088,.085,.085)
        Eligible = [decimal[]](.81,.70,.60,.55,.50,.50,.50,.50,.50,.50)
        Disposals = [decimal[]](0,0,4,7,9,9,8,6,2,0); ProceedsToBook = [decimal]0.70
        LegacyDebtRunoff = [decimal[]](0,0,0,0,0,30,20,12,5,0)
        Weigh5 = [decimal]25; Weigh10 = [decimal]12
    }
)
$distress = [ordered]@{
    Probability = [decimal]0.15
    PpeRecovery = [decimal]0.55
    ReceivablesRecovery = [decimal]0.85
    OtherOperatingRecovery = [decimal]0.45
    StrategicRecovery = [decimal]0.50
    DepositClaimsPct = [decimal]0.25
    LeaseClaims = [decimal]4.0
    ExitCosts = [decimal]1.5
}

$ErrorActionPreference = 'Stop'
$knownFactor = [decimal]1
foreach ($i in 1..2) { $knownFactor *= [decimal]1.10 }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Decimal check failed.' }

$r = $treasuryYield + $equityRiskPremium
$normalizedTax = $federalTax + $stateForeignTax
$sepDebt = $sep.DebtCarrying + $sep.FinanceLeases
$sepExcess = $sep.CashAndSecurities - $minimumCash + $sep.StrategicInvestments
$capital = $sepDebt + $sep.Equity - $sepExcess
$L = $sepDebt / $capital
$sepNondepositWC = $sep.Receivables + $sep.PrepaidAndOtherCurrent - $sep.Payables - $sep.Accruals
$sepOther = $sep.RestrictedCash + $sep.NetOperatingLeaseAsset + $sep.OtherAssets -
    $sep.StrategicInvestments + $sep.IntangiblesAndGoodwill - $sep.OtherLongTermLiabilities
$sepIC = $sep.NetPPE + $sepNondepositWC + $minimumCash - $sep.DepositsAndCustomerLiabilities + $sepOther
if ($sepIC -ne $capital) { throw 'Opening IC reconciliation failed.' }

$stubCapex = ($stub.FYCapexMidpoint - $stub.CapexNineMonths) * [decimal]2 / [decimal]3
$decCapex = ($stub.FYCapexMidpoint - $stub.CapexNineMonths) / [decimal]3
$decSales = $stub.ExitAnnualizedRevenue / [decimal]12
$stubSales = $stub.FYRevenueMidpoint - $stub.RevenueNineMonths - $decSales
$stubIncome = $stub.OctNovEBIT - $stub.Q4InterestMidpoint * [decimal]2 / [decimal]3 - $stub.OctNovTax
$stubBorrow = $stub.OctNovNewDraws - $stub.OctNovDebtRepayments
$stubNetInvestment = $stubCapex - $stub.OctNovDA - $stub.OctNovDepositIncrease + $stub.OctNovOtherReinvestment
$stubOwner = $stubIncome - $stubNetInvestment + $stubBorrow
$openLiquidity = $sep.CashAndSecurities + $stubOwner
$excess = [math]::Max([decimal]0, $openLiquidity - $minimumCash) + $sep.StrategicInvestments
$open = [ordered]@{
    Debt = $sepDebt + $stubBorrow
    PPE = $sep.NetPPE + $stubCapex - $stub.OctNovDA
    CoreWC = $sepNondepositWC + $minimumCash
    Deposits = $sep.DepositsAndCustomerLiabilities + $stub.OctNovDepositIncrease
    Other = $sepOther + $stub.OctNovOtherReinvestment
}
$open.IC = $open.PPE + $open.CoreWC - $open.Deposits + $open.Other
$open.Equity = $open.IC - $open.Debt

function Get-CaseValuation {
    param([hashtable]$Case, [decimal]$Discount, [string]$Mode)

    $return = $Case.TerminalReturn
    if ($return -eq 0) { $return = $Discount }
    $fadeReturn = $Case.TerminalReturn
    if ($fadeReturn -eq 0) { $fadeReturn = $r }
    $debt = $open.Debt
    $ppe = $open.PPE
    $coreWC = $open.CoreWC
    $deposits = $open.Deposits
    $other = $open.Other
    $eq = $open.Equity
    $oldNol = $legacyNol
    $newNol = [decimal]0
    $stateLoss = $stateNol
    $credit = $taxCredit
    $interestCarry = [decimal]0
    $factor = [decimal]1
    $pvOperating = [decimal]0
    $rows = @()
    $anchor = $null
    $priorSales = $stub.FYRevenueMidpoint
    $priorIC = $open.IC

    for ($p = 1; $p -le 10; $p++) {
        $j = $p - 1
        $compute = $Case.GW[$j] * $Case.ComputeYield[$j]
        $service = $Case.GW[$j] * $Case.ServiceYield[$j]
        $grossCapex = $Case.GrossCapex[$j]
        if ($p -eq 1) {
            $compute = $decSales + $Case.JanNovGW * $Case.JanNovComputeYield * [decimal]11 / [decimal]12
            $service = $Case.JanNovServiceRevenue
            $grossCapex = $decCapex + $Case.Annual2027Capex * [decimal]11 / [decimal]12
        }
        $sales = $compute + $service
        $da = $sales * $Case.DA[$j]
        $direct = $compute * $Case.Direct[$j] + $service * $Case.ServiceDirect
        $rAndD = $sales * $Case.RnD[$j]
        $sell = $sales * $Case.Selling[$j]
        $admin = $sales * $Case.Admin[$j]
        $cashFloor = [math]::Max($minimumCash, $sales * $cashPct)
        $newCoreWC = $sales * $Case.NondepositWC[$j] + $cashFloor
        $newDeposits = $Case.Deposits[$j]
        $otherInvestment = $Case.Other[$j]
        if ($Mode -eq 'Frozen' -and $p -gt $preFadePeriod) {
            $da = $sales * $anchor.DARatio
            $direct = $sales * $anchor.DirectRatio
            $rAndD = $sales * $anchor.RnDRatio
            $sell = $sales * $anchor.SellingRatio
            $admin = $sales * $anchor.AdminRatio
            $grossCapex = $sales * $anchor.CapexRatio
            $newCoreWC = $sales * $anchor.CoreWCRatio
            $newDeposits = $sales * $anchor.DepositRatio
        }
        $grossProfit = $sales - $direct - $da
        $ebit = $grossProfit - $rAndD - $sell - $admin
        $wci = $newCoreWC - $coreWC - ($newDeposits - $deposits)
        $disposed = $Case.Disposals[$j]
        $saleCash = $disposed * $Case.ProceedsToBook
        if ($p -eq 10 -and $Mode -ne 'Frozen') {
            # Translate the prescribed sustainable NOPAT reinvestment into capex,
            # given terminal depreciation and the forward working capital/other ratios.
            $steadyWcInvestment = ($newCoreWC - $newDeposits) * $terminalGrowth /
                ([decimal]1 + $terminalGrowth)
            $steadyNetInvestment = $terminalGrowth / $fadeReturn * $ebit * ([decimal]1 - $normalizedTax)
            $grossCapex = $da + $steadyNetInvestment - $steadyWcInvestment - $otherInvestment
        }
        $netCapex = $grossCapex - $saleCash
        $netInvestment = $netCapex - $da + $wci + $otherInvestment
        $openingDebt = $debt
        $interest = $openingDebt * $Case.Interest[$j]
        $pretax = $ebit - $interest
        $interestLimit = [math]::Max([decimal]0, ($ebit + $da) * $interestDeductiblePct)
        $interestCurrentDeduction = [math]::Min($interest, $interestLimit)
        $interestPriorDeduction = [math]::Min($interestCarry, $interestLimit - $interestCurrentDeduction)
        $interestCarry += $interest - $interestCurrentDeduction - $interestPriorDeduction
        $federalIncome = $ebit - $interestCurrentDeduction - $interestPriorDeduction
        $positiveFederal = [math]::Max([decimal]0, $federalIncome)
        $offsetLimit = $positiveFederal * $maximumNolPct
        $legacyUsed = [math]::Min($oldNol, [math]::Min($legacyAnnualLimit, $offsetLimit))
        $newUsed = [math]::Min($newNol, $offsetLimit - $legacyUsed)
        $oldNol -= $legacyUsed
        $newNol += [math]::Max([decimal]0, -$federalIncome) - $newUsed
        $fedTax = ($positiveFederal - $legacyUsed - $newUsed) * $federalTax
        $positivePretax = [math]::Max([decimal]0, $pretax)
        $stateUsed = [math]::Min($stateLoss, [math]::Min($stateAnnualLimit, $positivePretax))
        $stateLoss -= $stateUsed
        $tax = $fedTax + [math]::Max($sales * $minTaxPct,
            $positivePretax * $stateForeignTax - $stateUsed * $stateRateForNol)
        $usedCredit = [math]::Min($credit, $fedTax * $federalCreditPctLimit)
        $tax -= $usedCredit
        $credit -= $usedCredit
        $income = $pretax - $tax

        $grossCreditCapacity = $grossCapex * $Case.Eligible[$j] * $assetAdvancePct
        $amortization = $openingDebt * $scheduledAmortPct
        if ($netInvestment -ge 0) {
            $borrowing = [math]::Min($L * $netInvestment,
                [math]::Max([decimal]0, $grossCreditCapacity - $amortization))
            if ($Mode -eq 'NoBorrow') { $borrowing = [decimal]0 }
        }
        else {
            $borrowing = -[math]::Min($openingDebt, -$L * $netInvestment)
        }
        if ($null -ne $Case.LegacyDebtRunoff -and $p -ge 6) {
            $cashAvailableForDebtService = [math]::Max([decimal]0, $ebit * (1 - $normalizedTax))
            $retainedFleetDebtCapacity = $cashAvailableForDebtService /
                ($retainedFleetDSCR * ($Case.Interest[$j] + $scheduledAmortPct))
            $refinanceLimit = $Case.LegacyDebtRunoff[$j] + $retainedFleetDebtCapacity
            $borrowing = [math]::Min($borrowing, $refinanceLimit - $openingDebt)
        }

        $owner = $income - $netInvestment + $borrowing
        $debt += $borrowing
        $ppe += $grossCapex - $da - $disposed
        $coreWC = $newCoreWC
        $deposits = $newDeposits
        $other += $otherInvestment
        $netDisposalLoss = $disposed - $saleCash
        $eq += $income - $netDisposalLoss - $owner
        $ic = $ppe + $coreWC - $deposits + $other
        if ([math]::Abs($ic - $debt - $eq) -gt [decimal]0.000000001) {
            throw ('Balance check failed for {0} P{1}' -f $Case.ID, $p)
        }
        if ($ppe -lt 0 -or $debt -lt 0) { throw 'A modeled asset or debt balance is negative.' }
        $factor *= ([decimal]1 + $Discount)
        $pv = $owner / $factor
        $pvOperating += $pv
        $row = [pscustomobject][ordered]@{
            Period = $p; Sales = $sales; Growth = $sales / $priorSales - 1
            Compute = $compute; Service = $service; Direct = $direct; GrossProfit = $grossProfit
            RnD = $rAndD; Selling = $sell; Admin = $admin; SBCMemo = $sales * $Case.SBC[$j]
            EBIT = $ebit; Margin = $ebit / $sales; Interest = $interest; Tax = $tax
            Income = $income; AccountingIncome = $income - $netDisposalLoss
            DA = $da; GrossCapex = $grossCapex; DisposedBook = $disposed; Proceeds = $saleCash
            WCI = $wci; OtherInvestment = $otherInvestment; NetInvestment = $netInvestment
            NetBorrow = $borrowing; OwnerCF = $owner; PV = $pv
            PPE = $ppe; CoreWC = $coreWC; Deposits = $deposits; OtherNetAssets = $other
            IC = $ic; Debt = $debt; Equity = $eq
            NOL = $oldNol + $newNol; InterestCarry = $interestCarry
            DARatio = $da / $sales; DirectRatio = $direct / $sales; RnDRatio = $rAndD / $sales
            SellingRatio = $sell / $sales; AdminRatio = $admin / $sales
            CapexRatio = $grossCapex / $sales; CoreWCRatio = $coreWC / $sales
            DepositRatio = $deposits / $sales
            InvestmentROIC = $ebit * ([decimal]1 - $normalizedTax) / (($priorIC + $ic) / [decimal]2)
        }
        if ($p -eq $preFadePeriod) { $anchor = $row }
        $rows += $row
        $priorSales = $sales
        $priorIC = $ic
    }

    $last = $rows[-1]
    $terminalSales = $last.Sales * ([decimal]1 + $terminalGrowth)
    $terminalEBIT = $terminalSales * $last.Margin
    $terminalNOPAT = $terminalEBIT * ([decimal]1 - $normalizedTax)
    $terminalInterest = $last.Debt * $Case.Interest[-1]
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = [math]::Max([decimal]0, $terminalPretax) * $normalizedTax
    $terminalIncome = $terminalPretax - $terminalTax
    $terminalDA = $terminalSales * $last.DARatio
    $terminalWCI = ($last.CoreWC - $last.Deposits) * $terminalGrowth
    $terminalOther = $last.OtherInvestment * ([decimal]1 + $terminalGrowth)
    $terminalInvestment = $terminalGrowth / $return * $terminalNOPAT
    if ($Mode -eq 'Frozen') {
        $terminalInvestment = $anchor.CapexRatio * $terminalSales -
            $terminalDA + $terminalWCI + $terminalOther
    }
    $terminalCapex = $terminalDA + $terminalInvestment - $terminalWCI - $terminalOther
    $terminalBorrow = $L * $terminalInvestment
    if ($Mode -eq 'NoBorrow' -and $terminalBorrow -gt 0) { $terminalBorrow = [decimal]0 }
    $terminalOwner = $terminalIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($Discount - $terminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $raw = $pvOperating + $pvTerminal + $excess
    [pscustomobject]@{
        Rows = $rows; R = $return; DiscountRate = $Discount
        TerminalSales = $terminalSales; TerminalEBIT = $terminalEBIT; TerminalNOPAT = $terminalNOPAT
        TerminalInterest = $terminalInterest; TerminalTax = $terminalTax; TerminalNI = $terminalIncome
        TerminalDA = $terminalDA; TerminalWCI = $terminalWCI; TerminalOther = $terminalOther
        TerminalCapex = $terminalCapex; TerminalInvestment = $terminalInvestment
        TerminalBorrow = $terminalBorrow; TerminalOwner = $terminalOwner
        TerminalValue = $terminalValue; PVOperating = $pvOperating; PVTerminal = $pvTerminal
        ReinvestmentPct = $terminalInvestment / $terminalNOPAT
        RawEquity = $raw; RawPerShare = $raw / $dilutedShares
        PerShare = [math]::Max([decimal]0, $raw / $dilutedShares)
    }
}

function Write-MarkdownRows {
    param([object[]]$Rows, [string[]]$Fields)
    '| ' + ($Fields -join ' | ') + ' |'
    '| ' + (($Fields | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $values = foreach ($field in $Fields) {
            if ($field -eq 'Margin' -or $field -eq 'Growth' -or $field -eq 'InvestmentROIC') {
                '{0:0.0%}' -f $row.$field
            }
            elseif ($row.$field -is [decimal]) { '{0:0.00}' -f $row.$field }
            else { [string]$row.$field }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}

[pscustomobject]@{
    DiscountRate = $r; TerminalGrowth = $terminalGrowth; DilutedShares = $dilutedShares
    ReportedIC = $capital; LatestDebt = $sepDebt; L = $L; ExcessAssets = $excess
    StubSales = $stubSales; DecemberSales = $decSales; StubCapex = $stubCapex
    DecemberCapex = $decCapex; StubNetInvestment = $stubNetInvestment; StubNI = $stubIncome
    StubNetBorrowing = $stubBorrow; StubOwnerCF = $stubOwner; ValuationLiquidity = $openLiquidity
    OpenPPE = $open.PPE; OpenCoreWC = $open.CoreWC; OpenDeposits = $open.Deposits; OpenOther = $open.Other
    OpenDebt = $open.Debt; OpenEquity = $open.Equity; OpenIC = $open.IC
    AWSReturnProxy = $history.AWS2025EBIT * (1 - $normalizedTax) /
        (($history.AWS2024SegmentAssets + $history.AWS2025SegmentAssets) / [decimal]2)
    FY24EndCapitalROIC = $history.CRWV2024EBIT * (1 - $normalizedTax) / $history.CRWV2024Capital
    FY25EndCapitalROIC = $history.CRWV2025EBIT * (1 - $normalizedTax) / $history.CRWV2025Capital
    TTMEndCapitalROIC = $history.CRWVTrailingEBIT * (1 - $normalizedTax) / $capital
} | Format-List | Out-String | Write-Output

$weighted = [decimal]0
$pSum = $distress.Probability
$sensitivities = @()
foreach ($case in $cases) {
    $pSum += $case.Probability
    $base = Get-CaseValuation $case $r 'Base'
    $lower = Get-CaseValuation $case ($r - $rateShock) 'Base'
    $higher = Get-CaseValuation $case ($r + $rateShock) 'Base'
    $noBorrow = Get-CaseValuation $case $r 'NoBorrow'
    $frozen = Get-CaseValuation $case $r 'Frozen'
    $weighted += $case.Probability * $base.PerShare
    $case.ID + ' ' + $case.Name
    Write-MarkdownRows $base.Rows @('Period','Compute','Service','Sales','Growth','Direct','GrossProfit',
        'RnD','Selling','Admin','SBCMemo','EBIT','Margin','Interest','Tax','Income')
    Write-MarkdownRows $base.Rows @('Period','DA','GrossCapex','DisposedBook','Proceeds','WCI',
        'OtherInvestment','NetInvestment','NetBorrow','OwnerCF','PV')
    Write-MarkdownRows $base.Rows @('Period','PPE','CoreWC','Deposits','OtherNetAssets','IC','Debt','Equity','NOL')
    $base.PSObject.Properties | Where-Object { $_.Name -ne 'Rows' } |
        ForEach-Object { '{0} = {1:0.0000}' -f $_.Name, $_.Value }
    'Weigh P5={0}; P10={1}; model differences {2:0.00%}, {3:0.00%}' -f $case.Weigh5,
        $case.Weigh10, ($base.Rows[4].Sales / $case.Weigh5 - 1), ($base.Rows[9].Sales / $case.Weigh10 - 1)
    'Pre-fade margin={0:0.00%}, gross capex={1:0.00%}, D&A={2:0.00%}, ordinary WC={3:0.00%}, deposits={4:0.00%}' -f
        $base.Rows[$preFadePeriod - 1].Margin, $base.Rows[$preFadePeriod - 1].CapexRatio,
        $base.Rows[$preFadePeriod - 1].DARatio, $base.Rows[$preFadePeriod - 1].CoreWCRatio,
        $base.Rows[$preFadePeriod - 1].DepositRatio
    $sensitivities += [pscustomobject]@{
        ID = $case.ID; Minus100bp = $lower.PerShare; Plus100bp = $higher.PerShare
        NoNewDebt = $noBorrow.PerShare; FrozenRatios = $frozen.PerShare
        RawMinus = $lower.RawPerShare; RawPlus = $higher.RawPerShare
        RawNoDebt = $noBorrow.RawPerShare; RawFrozen = $frozen.RawPerShare
    }
}

$distressCash = $openLiquidity + $sep.RestrictedCash
$distressPpe = $open.PPE * $distress.PpeRecovery
$distressAr = $sep.Receivables * $distress.ReceivablesRecovery
$distressOther = ($sep.OtherAssets - $sep.StrategicInvestments + $stub.OctNovOtherReinvestment) *
    $distress.OtherOperatingRecovery + $sep.StrategicInvestments * $distress.StrategicRecovery
$distressAssetValue = $distressCash + $distressPpe + $distressAr + $distressOther
$distressDebt = $sep.DebtPrincipal + $sep.FinanceLeases + $stubBorrow
$distressTrade = $sep.Payables + $sep.Accruals
$distressDeposits = $open.Deposits * $distress.DepositClaimsPct
$claims = $distressDebt + $distressTrade + $distressDeposits + $distress.LeaseClaims + $distress.ExitCosts
$distressRaw = ($distressAssetValue - $claims) / ([decimal]1 + $r)
$distressShare = [math]::Max([decimal]0, $distressRaw / $dilutedShares)
$distressRawMinus = ($distressAssetValue - $claims) / ([decimal]1 + $r - $rateShock) / $dilutedShares
$distressRawPlus = ($distressAssetValue - $claims) / ([decimal]1 + $r + $rateShock) / $dilutedShares
$sensitivities += [pscustomobject]@{
    ID = 'D'; Minus100bp = [math]::Max([decimal]0, $distressRawMinus)
    Plus100bp = [math]::Max([decimal]0, $distressRawPlus)
    NoNewDebt = $distressShare; FrozenRatios = $distressShare
    RawMinus = $distressRawMinus; RawPlus = $distressRawPlus
    RawNoDebt = $distressRaw / $dilutedShares; RawFrozen = $distressRaw / $dilutedShares
}
$weighted += $distressShare * $distress.Probability
if ($pSum -ne [decimal]1) { throw 'Probabilities must sum to one.' }

[pscustomobject]@{
    DistressCash = $distressCash; DistressPPE = $distressPpe; DistressAR = $distressAr
    DistressOther = $distressOther; DistressAssets = $distressAssetValue; DistressDebt = $distressDebt
    DistressTrade = $distressTrade; DistressDeposits = $distressDeposits; DistressClaims = $claims
    DistressUnflooredPV = $distressRaw; DistressUnflooredPerShare = $distressRaw / $dilutedShares
    DistressPerShare = $distressShare; ProbabilityWeightedFairValue = $weighted
} | Format-List | Out-String | Write-Output
Write-MarkdownRows $sensitivities @('ID','Minus100bp','Plus100bp','NoNewDebt','FrozenRatios',
    'RawMinus','RawPlus','RawNoDebt','RawFrozen')

