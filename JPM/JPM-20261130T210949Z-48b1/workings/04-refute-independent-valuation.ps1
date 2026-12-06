$ErrorActionPreference = 'Stop'
# All amounts are USD billions, except share amounts in billions and decimal rates.
# SEC 3Q26 balance sheet, sources of funds, capital risk management and EPS note.
$cash = [decimal]21.259 + [decimal]305.012 + [decimal]821.755
$otherAssets = [decimal]164.997 + [decimal]231.540 - [decimal]21.600
$fixed = [decimal]38.678 + [decimal]64.870 + [decimal]21.600
$netLoans = [decimal]1558.369
$tradingBalance = [decimal]461.851 + [decimal]329.862 + [decimal]1093.352
$deposits = [decimal]2780.793
$accruals = [decimal]377.354
$totalDebtLines = [decimal]703.392 + [decimal]71.339 + [decimal]297.911 + [decimal]28.228 + [decimal]460.160
$debt = [decimal]13.232 + [decimal]208.522 + [decimal]24.925
$matched = $totalDebtLines - $debt
$preferred = [decimal]21.040
$common = [decimal]372.368 - $preferred
$cet1 = [decimal]304.146
$rwa = [decimal]2177.516
$bridgeRwa = [decimal]30
$spotShares = [decimal]2655.609509
$quarterDiluted = [decimal]2683.0
$quarterBasic = [decimal]2678.6
$shares = ($spotShares + $quarterDiluted - $quarterBasic) / [decimal]1000
$octoberDividend = $spotShares / [decimal]1000 * [decimal]1.65
$interestRate = [decimal]0.049
$preferredCash = [decimal]0.305 * [decimal]4
$participant = [decimal]0.0045
$excess = [decimal]0
$recovery = [decimal]0

# Series counts from Note 17 of JPM's 3Q26 Form 10-Q, before any subsequent
# redemptions. Amounts per preferred share in the dated JPM dividend notices.
$preferredCounts = [ordered]@{CC=125750; DD=169625; EE=185000; GG=90000; II=150000; JJ=150000
    LL=185000; MM=200000; NN=250000; OO=300000; PP=300000}
$augustDeclaration = @{II=[decimal]165.36; OO=[decimal]162.50; PP=[decimal]152.50}
$septemberDeclaration = @{CC=[decimal]168.16}
$octoberDeclaration = @{DD=[decimal]143.75; EE=[decimal]150.00; GG=[decimal]118.75; JJ=[decimal]113.75
    LL=[decimal]115.63; MM=[decimal]105.00; NN=[decimal]171.88}
$novemberDeclaration = @{II=[decimal]180.52; OO=[decimal]162.50; PP=[decimal]152.50}

# Treasury par yield 2026-11-30 and NYU implied adjusted payout ERP 2026-11-01.
$r = [decimal]0.0493 + [decimal]0.0441
$bp100 = [decimal]0.01
$prefade = 4
$probability = [ordered]@{A=[decimal]0.60; B=[decimal]0.09; C=[decimal]0.15; D=[decimal]0.10; E=[decimal]0.05; F=[decimal]0.01}
$published = [ordered]@{A=[decimal[]]@(352.20,419.80,303.06,312.50,341.22); B=[decimal[]]@(363.72,434.63,312.24,321.83,343.28); C=[decimal[]]@(325.09,383.95,281.74,289.78,312.37); D=[decimal[]]@(313.17,370.01,271.30,279.21,292.56); E=[decimal[]]@(335.88,397.44,290.58,298.10,323.52)}
$publishedWeighted = [decimal]340.93

# Fiscal and scenario assumptions transcribed from 03-model and its inputs.

$quarter4 = [decimal[]]@(8.90,7.35,5.30,6.30,6.00,10.50,1.95,5.00,1.00,0.10)
$fiscal27 = [decimal[]]@(38.0,31.0,21.2,25.8,23.0,43.0,8.2,21.0,4.0,0.4)
$q4MarketsNii = [decimal]2.50
$fy27MarketsNii = [decimal]9.50
$q4Fte = [decimal]0.735
$fy27Fte = [decimal]3.05
$q4Expense = [decimal[]]@(11.65,10.90,4.45,.60)
$fy27Expense = [decimal[]]@(47.8,45,18.2,2.4)
$q4Credit = [decimal[]]@(2.10,.60,.05,0)
$fy27Credit = [decimal[]]@(9.4,1.9,.1,0)
$q4Tax = [decimal]0.225
$fteRatio = [decimal]0.014
$corporateExpenseGrowth = [decimal]0.035
$driverNames = @('ConsumerDeposit','ConsumerLoan','ConsumerFees','WholesaleNii','WholesaleFees',
    'Markets','WealthNii','WealthFees','CorporateNii','CorporateFees')

# Fiscal 2028 through 2036.
$driverGrowth = [ordered]@{
    ConsumerDeposit = [decimal[]]@(.052,.049,.047,.043,.040,.038,.036,.034,.032)
    ConsumerLoan    = [decimal[]]@(.073,.056,.049,.044,.041,.039,.037,.035,.033)
    ConsumerFees    = [decimal[]]@(.054,.051,.048,.045,.042,.040,.038,.035,.033)
    WholesaleNii    = [decimal[]]@(.052,.049,.046,.043,.040,.038,.036,.034,.032)
    WholesaleFees   = [decimal[]]@(.056,.052,.048,.045,.042,.040,.038,.035,.033)
    Markets         = [decimal[]]@(.015,.030,.033,.034,.033,.032,.031,.031,.030)
    WealthNii       = [decimal[]]@(.063,.058,.052,.047,.043,.040,.038,.036,.034)
    WealthFees      = [decimal[]]@(.068,.061,.054,.049,.045,.042,.040,.038,.035)
    CorporateNii    = [decimal[]]@(.043,.040,.038,.036,.035,.034,.033,.032,.031)
    CorporateFees   = [decimal[]]@(.030,.030,.030,.030,.030,.030,.030,.030,.030)
}
$overheads = @{
    Ccb = [decimal[]]@(.529,.526,.523,.521,.519,.518,.517,.516,.515)
    Cib = [decimal[]]@(.493,.494,.492,.490,.488,.487,.486,.485,.485)
    Awm = [decimal[]]@(.626,.626,.624,.622,.621,.620,.619,.619,.619)
}
$creditToNii = @{
    Ccb = [decimal[]]@(.312,.312,.309,.305,.302,.300,.298,.296,.295)
    Cib = [decimal[]]@(.074,.075,.075,.074,.073,.072,.071,.071,.070)
    Awm = [decimal[]]@(.013,.013,.013,.013,.013,.013,.013,.013,.013)
}

# November-ended periods 1 through 10. Gross years and operating working capital
# share the same bank capital constraint. Capex/D&A use pre-financing net revenue.
$operating = @{
    RwaGrowth = [decimal[]]@(.045,.049,.047,.044,.041,.039,.037,.035,.033,.031)
    Cet1 = [decimal[]]@(.140,.143,.143,.1425,.142,.1415,.141,.1405,.140,.140)
    LoanGrowth = [decimal[]]@(.055,.055,.050,.046,.042,.040,.038,.036,.034,.032)
    DepositGrowth = [decimal[]]@(.045,.045,.043,.041,.039,.037,.035,.033,.032,.031)
    FirstTradingGrowth = [decimal]0.020
    Capex = [decimal[]]@(.057,.058,.057,.056,.055,.054,.053,.052,.051,.051)
    Da = [decimal[]]@(.045,.045,.045,.045,.045,.0445,.0445,.044,.044,.044)
    OtherInvestment = [decimal]0.002
    Tax = [decimal[]]@(.225,.225,.225,.226,.226,.227,.227,.228,.228,.228)
}

# Additions to fiscal driver/overhead rates and period-end balance rates, P2 to P10.
$cases = [ordered]@{
    A = @{ Name='Franchise Compounds'; G=[decimal]0.030; R=[decimal]0.115; Growth=@{}; Costs=@{}; Balance=@{} }
    B = @{
        Name='Settlement Network'; G=[decimal]0.030; R=[decimal]0.115
        Growth=@{
            WholesaleNii  = [decimal[]]@(.006,.017,.030,.035,.031,.025,.017,.010,.003)
            WholesaleFees = [decimal[]]@(.004,.014,.025,.034,.028,.019,.014,.008,.003)
        }
        Costs=@{ Cib=[decimal[]]@(.008,.012,.009,.003,-.004,-.008,-.010,-.011,-.011) }
        Balance=@{
            RwaGrowth = [decimal[]]@(.001,.002,.004,.005,.005,.004,.003,.002,.001)
            DepositGrowth = [decimal[]]@(.002,.004,.006,.007,.007,.005,.004,.003,.001)
            Capex = [decimal[]]@(.004,.006,.007,.006,.004,.002,.001,0,0)
        }
    }
    C = @{
        Name='Deposit Disintermediation'; G=[decimal]0.0275; R=[decimal]0.105
        Growth=@{
            ConsumerDeposit = [decimal[]]@(-.040,-.065,-.045,-.032,-.021,-.013,-.007,-.004,-.002)
            ConsumerLoan    = [decimal[]]@(-.010,-.018,-.019,-.016,-.011,-.007,-.005,-.003,-.002)
            ConsumerFees    = [decimal[]]@(-.012,-.020,-.021,-.017,-.011,-.007,-.005,-.003,-.002)
        }
        Costs=@{ Ccb=[decimal[]]@(.008,.018,.029,.034,.034,.031,.028,.026,.025) }
        Balance=@{
            RwaGrowth = [decimal[]]@(-.005,-.009,-.011,-.010,-.007,-.005,-.003,-.002,-.001)
            LoanGrowth = [decimal[]]@(-.009,-.016,-.018,-.014,-.010,-.007,-.004,-.003,-.002)
            DepositGrowth = [decimal[]]@(-.017,-.024,-.025,-.020,-.014,-.009,-.006,-.004,-.003)
            Capex = [decimal[]]@(.002,.003,.002,0,-.001,-.002,-.002,-.002,-.002)
        }
    }
    D = @{
        Name='Wholesale Retrenchment'; G=[decimal]0.0275; R=[decimal]0.105
        Growth=@{
            WholesaleNii  = [decimal[]]@(-.075,-.065,-.043,-.025,-.014,-.008,-.005,-.003,-.002)
            WholesaleFees = [decimal[]]@(-.045,-.040,-.030,-.018,-.011,-.006,-.004,-.003,-.002)
            Markets       = [decimal[]]@(-.105,-.080,-.050,-.025,-.014,-.008,-.005,-.003,-.002)
        }
        Costs=@{ Cib=[decimal[]]@(.018,.040,.047,.041,.033,.026,.021,.017,.015) }
        Balance=@{
            RwaGrowth = [decimal[]]@(-.035,-.046,-.029,-.018,-.014,-.009,-.005,-.004,-.003)
            Cet1 = [decimal[]]@(.008,.012,.013,.0135,.013,.0125,.012,.012,.012)
            LoanGrowth = [decimal[]]@(-.023,-.029,-.021,-.014,-.010,-.007,-.004,-.003,-.002)
            DepositGrowth = [decimal[]]@(-.004,-.006,-.007,-.006,-.004,-.003,-.002,-.001,-.001)
            Capex = [decimal[]]@(.001,0,-.002,-.003,-.003,-.003,-.002,-.002,-.002)
        }
    }
    E = @{
        Name='Wealth Unbundling'; G=[decimal]0.0275; R=[decimal]0.105
        Growth=@{
            WealthNii  = [decimal[]]@(-.015,-.035,-.041,-.035,-.023,-.013,-.008,-.004,-.002)
            WealthFees = [decimal[]]@(-.020,-.043,-.054,-.044,-.028,-.015,-.008,-.004,-.002)
        }
        Costs=@{ Awm=[decimal[]]@(.012,.026,.040,.043,.039,.034,.030,.027,.025) }
        Balance=@{
            RwaGrowth = [decimal[]]@(-.001,-.002,-.003,-.003,-.002,-.002,-.001,0,0)
            LoanGrowth = [decimal[]]@(-.002,-.004,-.005,-.005,-.003,-.002,-.001,0,0)
            DepositGrowth = [decimal[]]@(-.001,-.003,-.004,-.004,-.002,-.002,-.001,0,0)
            Capex = [decimal[]]@(.001,.002,.002,.001,0,0,-.001,-.001,-.001)
        }
    }
}

function Sum-Decimal([decimal[]]$Values) {
    $result = [decimal]0
    foreach ($value in $Values) { $result += $value }
    $result
}

function Check-Equal([decimal]$Actual,[decimal]$Expected,[string]$Item,[decimal]$Tolerance = 0.00000001) {
    $difference = $Actual - $Expected
    if ($difference -gt $Tolerance -or $difference -lt (-$Tolerance)) {
        throw "$Item differed: actual $Actual, expected $Expected"
    }
}

function Preferred-Declaration($Payout) {
    $distribution = [decimal]0
    foreach ($series in $Payout.Keys) { $distribution += [decimal]$preferredCounts[$series] * $Payout[$series] }
    $distribution / [decimal]1000000000
}

function Rate-At($Rates,[string]$Name,[int]$Index) {
    if ($Rates.ContainsKey($Name)) { $Rates[$Name][$Index] }
    else { [decimal]0 }
}

function Fiscal-Schedule($Scenario,[decimal]$FullYearInterest) {
    $decRevenue = (Sum-Decimal $quarter4) - $q4Fte + $FullYearInterest / [decimal]4
    $decExpense = Sum-Decimal $q4Expense
    $decCredit = Sum-Decimal $q4Credit
    $sales = [decimal[]]$fiscal27.Clone()
    $sales[8] += $FullYearInterest
    $expense = Sum-Decimal $fy27Expense
    $credit = Sum-Decimal $fy27Credit
    $segmentRevenue = [decimal[]]@(($sales[0] + $sales[1] + $sales[2]),($sales[3] + $sales[4] + $sales[5]),($sales[6] + $sales[7]),($sales[8] + $sales[9]))
    [pscustomobject]@{ Revenue=(Sum-Decimal $segmentRevenue) - $fy27Fte; Expense=$expense; Credit=$credit
        PriorRevenue=$decRevenue; PriorExpense=$decExpense; PriorCredit=$decCredit; Segment=$segmentRevenue; Fte=$fy27Fte }
    $corpExpense = $fy27Expense[3]
    for ($f = 0; $f -lt $driverNames.Count - 1; $f++) {
        for ($col = 0; $col -lt $driverNames.Count; $col++) {
            $name = $driverNames[$col]
            $sales[$col] += $sales[$col] * ($driverGrowth[$name][$f] + (Rate-At $Scenario.Growth $name $f))
        }
        $segmentRevenue = [decimal[]]@(($sales[0] + $sales[1] + $sales[2]),($sales[3] + $sales[4] + $sales[5]),($sales[6] + $sales[7]),($sales[8] + $sales[9]))
        $fte = (Sum-Decimal $segmentRevenue) * $fteRatio
        $corpExpense += $corpExpense * $corporateExpenseGrowth
        $expense = $corpExpense
        $expense += $segmentRevenue[0] * ($overheads.Ccb[$f] + (Rate-At $Scenario.Costs 'Ccb' $f))
        $expense += $segmentRevenue[1] * ($overheads.Cib[$f] + (Rate-At $Scenario.Costs 'Cib' $f))
        $expense += $segmentRevenue[2] * ($overheads.Awm[$f] + (Rate-At $Scenario.Costs 'Awm' $f))
        $credit = $sales[1] * $creditToNii.Ccb[$f] + $sales[3] * $creditToNii.Cib[$f] + $sales[6] * $creditToNii.Awm[$f]
        [pscustomobject]@{ Revenue=(Sum-Decimal $segmentRevenue) - $fte; Expense=$expense; Credit=$credit; Segment=$segmentRevenue; Fte=$fte }
    }
}

function Rebuild([string]$Id,$Scenario,[string]$Mode,$Against,$Bridge) {
    $fiscal = @(Fiscal-Schedule $Scenario ($debt * $interestRate))
    if ($fiscal.Count -ne 10) { throw 'Missing fiscal year' }
    $cashAssets = $cash + $Bridge.Retained - $octoberDividend - $Bridge.Paid + $Bridge.Payable
    $operatingAccrual = $accruals - $octoberDividend - $Bridge.Paid
    $projectedOtherAssets = $otherAssets
    $projectedLoans = $netLoans
    $projectedTrade = $tradingBalance
    $projectedDeposits = $deposits
    $projectedMatched = $matched
    $projectedRwa = $rwa + $bridgeRwa
    $projectedDebt = $debt
    $projectedFixed = $fixed
    $summary = [System.Collections.Generic.List[object]]::new()
    $commonEquity = $common + $Bridge.Retained
    # Declared-but-unpaid preferred distributions sit in opening other
    # payables. Their settlement lowers cash and payables by the same amount.
    $openingNetOperatingAssets = $cashAssets + $projectedLoans + $projectedTrade + $projectedOtherAssets + $projectedFixed -
        $projectedDeposits - $projectedMatched - $operatingAccrual - $Bridge.Payable
    Check-Equal $openingNetOperatingAssets ($commonEquity + $preferred + $projectedDebt) "$Id opening balance"
    $netOperatingAssets = $openingNetOperatingAssets
    $previousSales = $fiscal[0].PriorRevenue * [decimal]4
    for ($n = 0; $n -lt 10; $n++) {
        $p = $n + 1
        $priorNOA = $netOperatingAssets
        $priorWC = $priorNOA - $projectedFixed
        $priorDebt = $projectedDebt
        $filingYear = $fiscal[$n]
        if ($n -eq 0) {
            $oldRevenue = $filingYear.PriorRevenue * [decimal]4
            $oldExpense = $filingYear.PriorExpense * [decimal]4
            $oldCredit = $filingYear.PriorCredit * [decimal]4
            $tradeGrowth = $operating.FirstTradingGrowth
        } else {
            $previous = $fiscal[$n - 1]
            $oldRevenue = $previous.Revenue
            $oldExpense = $previous.Expense
            $oldCredit = $previous.Credit
            $tradeGrowth = $driverGrowth.Markets[$n - 1] + (Rate-At $Scenario.Growth 'Markets' ($n - 1))
        }
        $sales = ($oldRevenue + [decimal]11 * $filingYear.Revenue) / [decimal]12
        $cost = ($oldExpense + [decimal]11 * $filingYear.Expense) / [decimal]12
        $loss = ($oldCredit + [decimal]11 * $filingYear.Credit) / [decimal]12
        $opProfit = $sales - $cost - $loss
        $capexRate = $operating.Capex[$n]
        $daRate = $operating.Da[$n]
        $rwaGrowth = $operating.RwaGrowth[$n]
        $loanGrowth = $operating.LoanGrowth[$n]
        $depGrowth = $operating.DepositGrowth[$n]
        $capitalRatio = $operating.Cet1[$n]
        if ($n -gt 0) {
            $capexRate += Rate-At $Scenario.Balance 'Capex' ($n - 1)
            $rwaGrowth += Rate-At $Scenario.Balance 'RwaGrowth' ($n - 1)
            $loanGrowth += Rate-At $Scenario.Balance 'LoanGrowth' ($n - 1)
            $depGrowth += Rate-At $Scenario.Balance 'DepositGrowth' ($n - 1)
            $capitalRatio += Rate-At $Scenario.Balance 'Cet1' ($n - 1)
        }
        if ($Mode -eq 'Hold' -and $p -gt $prefade) {
            $anchor = $summary[$prefade - 1]
            $opProfit = $anchor.Margin * $sales
            $daRate = $anchor.DaRate
            $capexRate = $anchor.CapexRate
        }
        $da = $daRate * $sales
        $capex = $capexRate * $sales
        $otherInvestment = $operating.OtherInvestment * $sales
        $taxRate = $operating.Tax[$n]
        $interest = $priorDebt * $interestRate
        $tax = ($opProfit - $interest) * $taxRate
        $commonIncome = ($opProfit - $interest - $tax - $preferredCash) * ([decimal]1 - $participant)

        $projectedFixed += $capex + $otherInvestment - $da
        $projectedRwa += $projectedRwa * $rwaGrowth
        $equityRequired = $projectedRwa * $capitalRatio + $cet1Deduction
        if ($Mode -eq 'NoDebt') {
            $netOperatingAssets = $Against[$n].NOA
        } elseif ($Mode -eq 'Hold' -and $p -gt $prefade) {
            $netOperatingAssets = $anchor.WcRate * $sales + $projectedFixed
        } else {
            # Solve net assets = target common + preferred + opening debt + L x change in net assets.
            $netOperatingAssets = ($equityRequired + $preferred + $priorDebt - $leverage * $priorNOA) / ([decimal]1 - $leverage)
        }
        $growth = $sales / $previousSales - [decimal]1
        $projectedLoans += $projectedLoans * $loanGrowth
        $projectedDeposits += $projectedDeposits * $depGrowth
        $projectedTrade += $projectedTrade * $tradeGrowth
        $projectedMatched += $projectedMatched * $tradeGrowth
        $projectedOtherAssets += $projectedOtherAssets * $growth
        $operatingAccrual += $operatingAccrual * $growth
        $cashAssets = $netOperatingAssets + $projectedDeposits + $projectedMatched + $operatingAccrual -
            ($projectedFixed + $projectedTrade + $projectedLoans + $projectedOtherAssets)
        $investment = $netOperatingAssets - $priorNOA
        $wc = $netOperatingAssets - $projectedFixed
        $wcSpend = $wc - $priorWC
        $borrowing = [decimal]0
        if ($Mode -ne 'NoDebt') { $borrowing = $investment * $leverage }
        $projectedDebt += $borrowing
        $ownerCash = $commonIncome - ($investment - $borrowing)
        Check-Equal $ownerCash ($commonIncome + $da - $capex - $wcSpend - $otherInvestment + $borrowing) "$Id $Mode P$p owner cash flow"
        $commonEquity += $commonIncome - $ownerCash
        $assets = $cashAssets + $projectedLoans + $projectedTrade + $projectedOtherAssets + $projectedFixed
        $funding = $projectedDeposits + $projectedMatched + $operatingAccrual + $projectedDebt + $preferred + $commonEquity
        Check-Equal $assets $funding "$Id $Mode P$p gross balance"
        if ($Mode -eq 'Base') { Check-Equal $commonEquity $equityRequired "$Id P$p target common equity" }
        if ($cashAssets -lt 0) { throw "$Id $Mode P$p has negative liquidity" }
        $summary.Add([pscustomobject]@{
            Period=$p; Rev=$sales; Growth=$growth; EBIT=$opProfit; Margin=$opProfit/$sales; Expense=$cost; Credit=$loss
            Interest=$interest; Tax=$tax; TaxRate=$taxRate; Earnings=$commonIncome; Da=$da; Capex=$capex; DaRate=$daRate
            CapexRate=$capexRate; Other=$otherInvestment; WC=$wc; WcRate=$wc/$sales; WcSpend=$wcSpend
            NOA=$netOperatingAssets; Investment=$investment; Cash=$ownerCash; Borrow=$borrowing
            Assets=$assets; Funding=$funding; Debt=$projectedDebt; Common=$commonEquity; Rwa=$projectedRwa; Liquid=$cashAssets
            Cet1=($commonEquity - $cet1Deduction)/$projectedRwa
        })
        $previousSales = $sales
    }
    $summary
}

function Value-Cash([string]$Id,$Rows,$Scenario,[decimal]$Rate,[bool]$Borrow) {
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $Rows) {
        $factor /= [decimal]1 + $Rate
        $pv += $factor * $row.Cash
    }
    $end = $Rows[9]
    $maxGap = [decimal]0.02
    if ($end.Growth - $Scenario.G -gt $maxGap -or $Scenario.G - $end.Growth -gt $maxGap) { throw "$Id P10 growth missed the terminal band" }
    $p11Growth = [decimal]1 + $Scenario.G
    $p11Profit = $end.EBIT * $p11Growth
    $p11Nopat = $p11Profit - $p11Profit * $end.TaxRate
    $p11Investment = $p11Nopat * $Scenario.G / $Scenario.R
    $p11Borrow = [decimal]0
    if ($Borrow) { $p11Borrow = $leverage * $p11Investment }
    $p11Pretax = $p11Profit - $end.Debt * $interestRate
    $p11Net = ($p11Pretax * ([decimal]1 - $end.TaxRate) - $preferredCash) * ([decimal]1 - $participant)
    $p11Cash = $p11Net + $p11Borrow - $p11Investment
    $terminal = $p11Cash / ($Rate - $Scenario.G)
    $pvTerminal = $factor * $terminal
    $unfloored = ($pv + $pvTerminal + $excess) / $shares
    $value = $unfloored
    if ($value -lt 0) { $value = [decimal]0 }
    [pscustomobject]@{
        Value=$value; Unfloored=$unfloored; PV=$pv; P11NOPAT=$p11Nopat; P11Net=$p11Net; P11Cash=$p11Cash
        P11Reinvest=$p11Investment; P11Borrow=$p11Borrow; Terminal=$terminal; PVTerminal=$pvTerminal
        Factor=$factor
    }
}

$test = [decimal]121
for ($k=0; $k -lt 2; $k++) { $test /= [decimal]1.10 }
Check-Equal $test 100 'Discount check'
Check-Equal (Sum-Decimal $probability.Values) ([decimal]1) 'Probability total'
Check-Equal ($cash + $otherAssets + $fixed + $netLoans + $tradingBalance) ([decimal]5091.545) 'Filed total assets'
Check-Equal ($deposits + $accruals + $totalDebtLines + $common + $preferred) ([decimal]5091.545) 'Filed liabilities and equity'
$cet1Deduction = $common - $cet1
$capital = $common + $preferred + $debt - $excess
$leverage = $debt / $capital
$gaapQ4 = (Sum-Decimal $quarter4) - $q4Fte
$pretaxQ4 = $gaapQ4 - (Sum-Decimal $q4Expense) - (Sum-Decimal $q4Credit)
$openingPostTax = $pretaxQ4 * ([decimal]1 - $q4Tax) * [decimal]2 / [decimal]3
$openingPreferredEstimate = $preferredCash / [decimal]6
$oldBridge = @{ Retained=($openingPostTax - $openingPreferredEstimate) * ([decimal]1 - $participant)
    Paid=[decimal]0; Payable=[decimal]0 }
$octoberPreferredPaid = Preferred-Declaration $augustDeclaration
$novemberPreferredPaid = Preferred-Declaration $septemberDeclaration
$decemberPreferredPayable = Preferred-Declaration $octoberDeclaration
$januaryPreferredPayable = Preferred-Declaration $novemberDeclaration
$paidPreferred = $octoberPreferredPaid + $novemberPreferredPaid
$unpaidPreferred = $decemberPreferredPayable + $januaryPreferredPayable
$newBridge = @{ Retained=($openingPostTax - $unpaidPreferred) * ([decimal]1 - $participant)
    Paid=$paidPreferred; Payable=$unpaidPreferred }
$exMarketColumns = @(0,1,3,6,8)
$q4ExMarkets = Sum-Decimal $quarter4[$exMarketColumns]
$fy27ExMarkets = Sum-Decimal $fiscal27[$exMarketColumns]
Check-Equal $q4ExMarkets 25.5 'Q4 ex-Markets NII guidance'
Check-Equal ($q4ExMarkets + $q4MarketsNii) 28 'Q4 total NII guidance'
Check-Equal $fy27ExMarkets 107 'FY2027 ex-Markets preliminary NII'
'Discount rate {0:P4} | L {1:P6} | shares {2:F9} | Q4 net revenue {3:F3} | opening earnings accrued {4:F6} | October common cash dividend estimate {5:F6}' -f $r,$leverage,$shares,$gaapQ4,$oldBridge.Retained,$octoberDividend
'R1 preferred cash October {0:F9} and November {1:F9} | new preferred liabilities payable December {2:F9} and January {3:F9} | imputed amount in model {4:F9}' -f $octoberPreferredPaid,$novemberPreferredPaid,$decemberPreferredPayable,$januaryPreferredPayable,$openingPreferredEstimate
'R1 corrected opening common {0:F9} | operating liquidity {1:F9} | other payables incl. unpaid preferred {2:F9} | assets {3:F9}' -f ($common+$newBridge.Retained),($cash+$newBridge.Retained-$octoberDividend-$newBridge.Paid+$newBridge.Payable),($accruals-$octoberDividend-$newBridge.Paid+$newBridge.Payable),([decimal]5091.545+$newBridge.Retained-$octoberDividend-$newBridge.Paid+$newBridge.Payable)
$outcomes = @{}
$weighted = $probability.F * $recovery / $shares
$correctedWeighted = $weighted
foreach ($id in $cases.Keys) {
    $scenario = $cases[$id]
    $base = @(Rebuild $id $scenario 'Base' $null $oldBridge)
    $hold = @(Rebuild $id $scenario 'Hold' $base $oldBridge)
    $unlevered = @(Rebuild $id $scenario 'NoDebt' $base $oldBridge)
    $plain = Value-Cash $id $base $scenario $r $true
    $lower = Value-Cash $id $base $scenario ($r - $bp100) $true
    $higher = Value-Cash $id $base $scenario ($r + $bp100) $true
    $noDebt = Value-Cash $id $unlevered $scenario $r $false
    $held = Value-Cash $id $hold $scenario $r $true
    $reported = [decimal[]]@($plain.Value,$lower.Value,$higher.Value,$noDebt.Value,$held.Value)
    for ($i=0; $i -lt $reported.Count; $i++) {
        Check-Equal ([decimal]::Round($reported[$i],2)) $published[$id][$i] "$id published value/sensitivity index $i"
    }
    $weighted += $plain.Value * $probability[$id]
    $outcomes[$id] = $base
    'Outcome {0} | base {1:F6} | minus 100 {2:F6} | plus 100 {3:F6} | no new debt {4:F6} | hold {5:F6}' -f $id,$plain.Value,$lower.Value,$higher.Value,$noDebt.Value,$held.Value
    'Terminal {0} | D10 {1:F8} | NOPAT {2:F6} | investment {3:F6} | net borrowing {4:F6} | cash {5:F6} | value {6:F6} | PV1-10 {7:F6} | PVTV {8:F6}' -f $id,$plain.Factor,$plain.P11NOPAT,$plain.P11Reinvest,$plain.P11Borrow,$plain.P11Cash,$plain.Terminal,$plain.PV,$plain.PVTerminal
    $incrementalMargin = ($base[9].EBIT - $base[0].EBIT) / ($base[9].Rev - $base[0].Rev)
    $assetGrowth = ($base[9].NOA - $base[0].NOA)
    'Economics {0} | P1-to-P10 incremental EBIT margin {1:P4} | incremental operating capital {2:F6} | P4 caps {3:P4}/{4:P4}/{5:P4}/{6:P4} | minimum held capital target gap {7:P4}' -f $id,$incrementalMargin,$assetGrowth,$base[3].Margin,$base[3].CapexRate,$base[3].DaRate,$base[3].WcRate,(($hold | ForEach-Object { $_.Cet1 - $base[$_.Period - 1].Cet1 } | Sort-Object)[0])

    $revised = @(Rebuild $id $scenario 'Base' $null $newBridge)
    $revisedNoDebt = @(Rebuild $id $scenario 'NoDebt' $revised $newBridge)
    $revisedHold = @(Rebuild $id $scenario 'Hold' $revised $newBridge)
    $corrected = Value-Cash $id $revised $scenario $r $true
    $correctedMinus = Value-Cash $id $revised $scenario ($r - $bp100) $true
    $correctedPlus = Value-Cash $id $revised $scenario ($r + $bp100) $true
    $correctedNoDebt = Value-Cash $id $revisedNoDebt $scenario $r $false
    $correctedHold = Value-Cash $id $revisedHold $scenario $r $true
    $correctedWeighted += $corrected.Value * $probability[$id]
    'Corrected {0} | base {1:F6} | delta {2:F6} | minus 100 {3:F6} | plus 100 {4:F6} | no new debt {5:F6} | hold {6:F6}' -f $id,$corrected.Value,($corrected.Value-$plain.Value),$correctedMinus.Value,$correctedPlus.Value,$correctedNoDebt.Value,$correctedHold.Value
    'Corrected DCF {0} | P11 NOPAT {1:F6} | P11 invest {2:F6} | P11 borrow {3:F6} | P11 cash {4:F6} | terminal {5:F6} | PV1-10 {6:F6} | PVTV {7:F6}' -f $id,$corrected.P11NOPAT,$corrected.P11Reinvest,$corrected.P11Borrow,$corrected.P11Cash,$corrected.Terminal,$corrected.PV,$corrected.PVTerminal
    'Period | Revenue | EBIT | Expense | Credit | Finance interest | Tax | Common income | D&A | Capex | WC investment | Other investment | Net investment | Net borrowing | Owner cash | Assets | Funding'
    foreach ($row in $revised) {
        '{0} | {1:F6} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6} | {8:F6} | {9:F6} | {10:F6} | {11:F6} | {12:F6} | {13:F6} | {14:F6} | {15:F6} | {16:F6}' -f $row.Period,$row.Rev,$row.EBIT,$row.Expense,$row.Credit,$row.Interest,$row.Tax,$row.Earnings,$row.Da,$row.Capex,$row.WcSpend,$row.Other,$row.Investment,$row.Borrow,$row.Cash,$row.Assets,$row.Funding
    }
}
Check-Equal ([decimal]::Round($weighted,2)) $publishedWeighted 'Reported weighted model value'
'F recovery {0:F2} | weighted original {1:F8} | weighted corrected {2:F8} | signed weighted effect {3:F8}' -f ($recovery/$shares),$weighted,$correctedWeighted,($correctedWeighted-$weighted)
foreach ($id in 'B','C','D','E') {
    $differenceInSales = $outcomes[$id][9].Rev - $outcomes.A[9].Rev
    $differenceInProfit = $outcomes[$id][9].EBIT - $outcomes.A[9].EBIT
    'P10 contrast {0} vs A | sales {1:F4} | operating profit {2:F4} | incremental EBIT margin {3:P4}' -f $id,$differenceInSales,$differenceInProfit,($differenceInProfit/$differenceInSales)
}

