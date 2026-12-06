param([ValidateSet('All','A','B','C','D','E')] [string]$Outcome = 'All')
$ErrorActionPreference = 'Stop'

# USD billions, billions of shares, and decimal rates.
# Treasury 2026-11-30 ten-year nominal par yield and Damodaran 2026-11-01 ERP.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$discountRate = $treasury + $erp
$shares = [decimal]2.660009509
$excess = [decimal]0
$prefade = 4
$failureRecovery = [decimal]0
$probabilities = [ordered]@{ A=[decimal]0.60; B=[decimal]0.09; C=[decimal]0.15; D=[decimal]0.10; E=[decimal]0.05; F=[decimal]0.01 }

# JPM 3Q26 10-Q pp. 47, 55-57, 94 and Note 16.
$openingAssets = [decimal]5091.545
$openingLoans = [decimal]1558.369
$openingTrading = [decimal]1093.352 + [decimal]461.851 + [decimal]329.862
$openingLiquidity = [decimal]21.259 + [decimal]305.012 + [decimal]821.755
$openingOtherAssets = [decimal]164.997 + [decimal]231.540 - [decimal]21.6
$openingFixed = [decimal]38.678 + [decimal]64.870 + [decimal]21.6
$openingDeposits = [decimal]2780.793
$openingDebt = [decimal]208.522 + [decimal]24.925 + [decimal]13.232
$openingLinked = [decimal]703.392 + [decimal]71.339 + [decimal]297.911 + [decimal]28.228 + [decimal]460.160 - $openingDebt
$openingOtherLiabilities = [decimal]377.354
$preferred = [decimal]21.040
$septemberCommon = [decimal]351.328
$septemberCet1 = [decimal]304.146
$septemberRwa = [decimal]2177.516
$bookToCet1 = $septemberCommon - $septemberCet1
$investedCapital = $openingDebt + $septemberCommon + $preferred - $excess
$debtShare = $openingDebt / $investedCapital
$debtCost = [decimal]0.049
$preferredDividend = [decimal]1.220
$participatingShare = [decimal]0.0045
$octoberCommonDividend = [decimal]2.655609509 * [decimal]1.65
$otherBridgeReturns = [decimal]0
$bridgeRwaIncrease = [decimal]30
$cashTaxBenefit = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)

# Driver columns are CCB deposits NII, lending NII and fees; CIB ex-Markets NII,
# ex-Markets fees and Markets total; AWM NII and fees; Corporate NII excluding
# financing interest and Corporate fees. The two income anchors use management's
# 4Q26 / FY27 NII outlook. Noninterest expense and provision use CCB/CIB/AWM/Corp order.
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

function Add-Amounts([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Assert-Close([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt [decimal]0.000000001) {
        throw "$Label failed: $Actual versus $Expected."
    }
}

function Get-Adjustment([hashtable]$Group,[string]$Key,[int]$Index) {
    if ($Group.ContainsKey($Key)) { return $Group[$Key][$Index] }
    return [decimal]0
}

function New-Income([decimal[]]$Drivers,[decimal]$Fte,[decimal[]]$Expense,[decimal[]]$Credit) {
    $ccb = $Drivers[0] + $Drivers[1] + $Drivers[2]
    $cib = $Drivers[3] + $Drivers[4] + $Drivers[5]
    $awm = $Drivers[6] + $Drivers[7]
    $corp = $Drivers[8] + $Drivers[9]
    [ordered]@{
        Ccb=$ccb; Cib=$cib; Awm=$awm; Corp=$corp; Fte=$Fte
        Revenue=$ccb + $cib + $awm + $corp - $Fte
        Expense=Add-Amounts $Expense
        Provision=Add-Amounts $Credit
    }
}

function Get-FiscalIncome($Case) {
    $drivers = $fiscal27.Clone()
    $drivers[8] += $openingDebt * $debtCost
    New-Income $drivers $fy27Fte $fy27Expense $fy27Credit
    $corporateExpense = $fy27Expense[3]
    for ($i = 0; $i -lt 9; $i++) {
        for ($j = 0; $j -lt $driverNames.Count; $j++) {
            $key = $driverNames[$j]
            $rate = $driverGrowth[$key][$i] + (Get-Adjustment $Case.Growth $key $i)
            $drivers[$j] *= [decimal]1 + $rate
        }
        $corporateExpense *= [decimal]1 + $corporateExpenseGrowth
        $totals = New-Income $drivers 0 @(0) @(0)
        $expense = [decimal[]]@(
            ($totals.Ccb * ($overheads.Ccb[$i] + (Get-Adjustment $Case.Costs 'Ccb' $i))),
            ($totals.Cib * ($overheads.Cib[$i] + (Get-Adjustment $Case.Costs 'Cib' $i))),
            ($totals.Awm * ($overheads.Awm[$i] + (Get-Adjustment $Case.Costs 'Awm' $i))),
            $corporateExpense
        )
        $provision = [decimal[]]@(
            ($drivers[1] * $creditToNii.Ccb[$i]), ($drivers[3] * $creditToNii.Cib[$i]), ($drivers[6] * $creditToNii.Awm[$i])
        )
        New-Income $drivers ($totals.Revenue * $fteRatio) $expense $provision
    }
}

function Get-Valuation([string]$Id,[decimal]$Rate,[string]$Mode) {
    $case = $cases[$Id]
    $fiscal = @(Get-FiscalIncome $case)
    $rows = [System.Collections.Generic.List[object]]::new()
    $wc = $novemberWc
    $fixedAssets = $openingFixed
    $common = $novemberCommon
    $debt = $openingDebt
    $rwa = $novemberRwa
    $loans = $openingLoans
    $deposits = $openingDeposits
    $trading = $openingTrading
    $linked = $openingLinked
    $otherAssets = $openingOtherAssets
    $otherLiabilities = $novemberOtherLiabilities
    $previousRevenue = $q4Income.Revenue * [decimal]4
    $pv = [decimal]0
    $factor = [decimal]1
    $minimumCushion = [decimal]1
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $p = $i - 1
        $income = [ordered]@{}
        foreach ($key in $q4Income.Keys) {
            if ($i -eq 0) {
                $income[$key] = $q4Income[$key] / [decimal]3 + $fiscal[$i][$key] * [decimal]11 / [decimal]12
            } else {
                $income[$key] = ($fiscal[$i - 1][$key] + $fiscal[$i][$key] * [decimal]11) / [decimal]12
            }
        }
        $revenue = $income.Revenue
        $revenueGrowth = $revenue / $previousRevenue - [decimal]1
        $ebit = $revenue - $income.Expense - $income.Provision
        $taxRate = $operating.Tax[$i]
        $capexRatio = $operating.Capex[$i]
        $daRatio = $operating.Da[$i]
        $rwaGrowth = $operating.RwaGrowth[$i]
        $cet1Target = $operating.Cet1[$i]
        $loanGrowth = $operating.LoanGrowth[$i]
        $depositGrowth = $operating.DepositGrowth[$i]
        $tradingGrowth = $operating.FirstTradingGrowth
        if ($i -gt 0) {
            $capexRatio += Get-Adjustment $case.Balance 'Capex' $p
            $rwaGrowth += Get-Adjustment $case.Balance 'RwaGrowth' $p
            $cet1Target += Get-Adjustment $case.Balance 'Cet1' $p
            $loanGrowth += Get-Adjustment $case.Balance 'LoanGrowth' $p
            $depositGrowth += Get-Adjustment $case.Balance 'DepositGrowth' $p
            $tradingGrowth = $driverGrowth.Markets[$p] + (Get-Adjustment $case.Growth 'Markets' $p)
        }
        if ($Mode -eq 'Hold' -and $period -gt $prefade) {
            $anchor = $rows[$prefade - 1]
            $ebit = $revenue * $anchor.Margin
            $capexRatio = $anchor.CapexRatio
            $daRatio = $anchor.DaRatio
        }
        $interest = $debt * $debtCost
        $pretax = $ebit - $interest
        $tax = $pretax * $taxRate - $cashTaxBenefit[$i]
        $netCommon = ($pretax - $tax - $preferredDividend) * ([decimal]1 - $participatingShare)
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $otherInvestment = $revenue * $operating.OtherInvestment
        $rwa *= [decimal]1 + $rwaGrowth
        $targetCommon = $rwa * $cet1Target + $bookToCet1
        # The common share of net investment is the required increase in book
        # equity. The balance-sheet change after fixed investment is operating WC.
        $netInvestment = ($targetCommon - $common) / ([decimal]1 - $debtShare)
        if ($Mode -eq 'NoBorrow') {
            # Equity replaces borrowing while base productive investment is held.
            $netInvestment = $baseRows[$Id][$i].NetInvestment
        } elseif ($Mode -eq 'Hold' -and $period -gt $prefade) {
            $netInvestment = $capex - $da + $revenue * $anchor.WcRatio - $wc + $otherInvestment
        }
        $wcInvestment = $netInvestment - $capex + $da - $otherInvestment
        $newDebt = $debtShare * $netInvestment
        if ($Mode -eq 'NoBorrow') { $newDebt = [decimal]0 }
        $cash = $netCommon + $da - $capex - $wcInvestment - $otherInvestment + $newDebt
        $common += $netCommon - $cash
        $debt += $newDebt
        $fixedAssets += $capex - $da + $otherInvestment
        $wc += $wcInvestment
        $loans *= [decimal]1 + $loanGrowth
        $deposits *= [decimal]1 + $depositGrowth
        $trading *= [decimal]1 + $tradingGrowth
        $linked *= [decimal]1 + $tradingGrowth
        $otherAssets *= [decimal]1 + $revenueGrowth
        $otherLiabilities *= [decimal]1 + $revenueGrowth
        $liquidity = $wc + $deposits + $linked + $otherLiabilities - $loans - $trading - $otherAssets
        $assets = $liquidity + $loans + $trading + $otherAssets + $fixedAssets
        $liabilitiesAndEquity = $deposits + $linked + $otherLiabilities + $debt + $preferred + $common
        Assert-Close $assets $liabilitiesAndEquity "$Id $Mode balance P$period"
        if ($liquidity -lt 0) { throw "$Id $Mode negative liquidity in P$period." }
        if ($Mode -eq 'Base') { Assert-Close $common $targetCommon "$Id common capital P$period" }
        $cet1 = ($common - $bookToCet1) / $rwa
        $minimumCushion = [math]::Min($minimumCushion, $cet1 - $cet1Target)
        $factor *= [decimal]1 + $Rate
        $pv += $cash / $factor
        $rows.Add([pscustomobject][ordered]@{
            Year=2026 + $period; Ccb=$income.Ccb; Cib=$income.Cib; Awm=$income.Awm; Corp=$income.Corp
            Fte=$income.Fte; Revenue=$revenue; Growth=$revenueGrowth; Expense=$income.Expense; Provision=$income.Provision
            Ebit=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; TaxRate=$taxRate; CommonIncome=$netCommon
            Da=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; NewDebt=$newDebt; Cash=$cash; DiscountedCash=$cash/$factor
            Loans=$loans; Trading=$trading; OtherAssets=$otherAssets; Liquid=$liquidity; Fixed=$fixedAssets
            TotalAssets=$assets; Deposits=$deposits; Linked=$linked; OtherLiabilities=$otherLiabilities
            Debt=$debt; Common=$common; Rwa=$rwa; Cet1=$cet1; CapexRatio=$capexRatio; DaRatio=$daRatio; Wc=$wc
            WcRatio=$wc/$revenue
        })
        $previousRevenue = $revenue
    }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $case.G)
    $terminalEbit = $last.Ebit * ([decimal]1 + $case.G)
    $terminalNopat = $terminalEbit * ([decimal]1 - $last.TaxRate)
    $terminalInterest = $last.Debt * $debtCost
    $terminalCommon = ($terminalNopat - $terminalInterest * ([decimal]1 - $last.TaxRate) - $preferredDividend) *
        ([decimal]1 - $participatingShare)
    $reinvestmentRate = $case.G / $case.R
    $terminalInvestment = $terminalNopat * $reinvestmentRate
    $terminalDa = $terminalRevenue * $last.DaRatio
    $terminalCapex = $terminalRevenue * $last.CapexRatio
    $terminalOther = $terminalRevenue * $operating.OtherInvestment
    $terminalWcInvestment = $terminalInvestment - $terminalCapex + $terminalDa - $terminalOther
    $terminalDebt = $debtShare * $terminalInvestment
    if ($Mode -eq 'NoBorrow') { $terminalDebt = [decimal]0 }
    $terminalCash = $terminalCommon - $terminalInvestment + $terminalDebt
    $terminalValue = $terminalCash / ($Rate - $case.G)
    $pvTerminal = $terminalValue / $factor
    $raw = ($pv + $pvTerminal + $excess) / $shares
    $terminalCet1 = ($last.Common + $terminalInvestment - $terminalDebt - $bookToCet1) /
        ($last.Rwa * ([decimal]1 + $case.G))
    [pscustomobject]@{
        Rows=$rows; Raw=$raw; Value=[math]::Max($raw,[decimal]0); G=$case.G; R=$case.R
        Pv=$pv; PvTerminal=$pvTerminal; ReinvestmentRate=$reinvestmentRate; TerminalEbit=$terminalEbit
        TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalCommon=$terminalCommon
        TerminalInvestment=$terminalInvestment; TerminalDebt=$terminalDebt; TerminalCash=$terminalCash
        TerminalRevenue=$terminalRevenue; TerminalDa=$terminalDa; TerminalCapex=$terminalCapex
        TerminalOther=$terminalOther; TerminalWcInvestment=$terminalWcInvestment
        TerminalValue=$terminalValue; TerminalCet1=$terminalCet1; MinimumCushion=$minimumCushion
    }
}

function Write-Table($Rows,[string[]]$Columns) {
    $Columns -join ' | '
    foreach ($row in $Rows) {
        $values = foreach ($column in $Columns) {
            if ($column -eq 'Year') { [string]$row.$column }
            elseif ($column -in @('Margin','Growth','Cet1','CapexRatio','DaRatio')) { '{0:F2}' -f ($row.$column * [decimal]100) }
            else { '{0:F2}' -f $row.$column }
        }
        $values -join ' | '
    }
}

$knownFactor = [decimal]1
for ($i=0; $i -lt 2; $i++) { $knownFactor *= [decimal]1.10 }
Assert-Close ([decimal]121/$knownFactor) 100 'Discount check'
Assert-Close (Add-Amounts $probabilities.Values) 1 'Probability sum'
Assert-Close ($openingLoans + $openingTrading + $openingLiquidity + $openingOtherAssets + $openingFixed) $openingAssets 'September assets'
Assert-Close ($openingDeposits + $openingLinked + $openingOtherLiabilities + $investedCapital + $excess) $openingAssets 'September liabilities and equity'
$q4Drivers = $quarter4.Clone()
$q4NiiExMarkets = $quarter4[0] + $quarter4[1] + $quarter4[3] + $quarter4[6] + $quarter4[8]
$fy27NiiExMarkets = $fiscal27[0] + $fiscal27[1] + $fiscal27[3] + $fiscal27[6] + $fiscal27[8]
$q4Drivers[8] += $openingDebt * $debtCost / [decimal]4
$q4Income = New-Income $q4Drivers $q4Fte $q4Expense $q4Credit
$q4GaapRevenue = $q4Income.Revenue - $openingDebt * $debtCost / [decimal]4
$q4Pretax = $q4GaapRevenue - $q4Income.Expense - $q4Income.Provision
$q4Common = ($q4Pretax * ([decimal]1 - $q4Tax) - $preferredDividend/[decimal]4) * ([decimal]1 - $participatingShare)
$bridgeProfit = $q4Common * [decimal]2/[decimal]3
$bridgeRetained = $bridgeProfit - $otherBridgeReturns
$novemberCommon = $septemberCommon + $bridgeRetained
# The October dividend was declared in September and is already charged to
# September common equity. Its payment reduces cash and the dividend payable.
$novemberLiquidity = $openingLiquidity + $bridgeRetained - $octoberCommonDividend
$novemberOtherLiabilities = $openingOtherLiabilities - $octoberCommonDividend
$novemberRwa = $septemberRwa + $bridgeRwaIncrease
$novemberWc = $investedCapital - $openingFixed + $bridgeRetained
Assert-Close ($novemberLiquidity + $openingLoans + $openingTrading + $openingOtherAssets + $openingFixed) ($openingDeposits + $openingLinked + $novemberOtherLiabilities + $openingDebt + $preferred + $novemberCommon) 'November assets'

'Discount rate {0:F4} | Treasury {1:F4} | ERP {2:F4} | Shares {3:F9} | Excess {4:F3} | Debt share {5:F9} | Debt {6:F3} | Invested capital {7:F3}' -f $discountRate,$treasury,$erp,$shares,$excess,$debtShare,$openingDebt,$investedCapital
'Managed NII: Q4 2026 {0:F3} ex Markets and {1:F3} including Markets | FY2027 {2:F3} ex Markets and {3:F3} including Markets' -f $q4NiiExMarkets,($q4NiiExMarkets+$q4MarketsNii),$fy27NiiExMarkets,($fy27NiiExMarkets+$fy27MarketsNii)
'Bridge Q4 net revenue {0:F3} | Q4 pretax {1:F3} | Q4 common {2:F3} | Oct-Nov common {3:F3} | October dividend {4:F3} | Retained {5:F3} | November common {6:F3} | November liquidity {7:F3} | November RWA {8:F3} | November WC {9:F3} | November other operating liabilities {10:F3}' -f $q4GaapRevenue,$q4Pretax,$q4Common,$bridgeProfit,$octoberCommonDividend,$bridgeRetained,$novemberCommon,$novemberLiquidity,$novemberRwa,$novemberWc,$novemberOtherLiabilities

$baseRows = @{}
$weighted = $failureRecovery * $probabilities.F / $shares
$selected = $cases.Keys
if ($Outcome -ne 'All') { $selected = @($Outcome) }
foreach ($id in $selected) {
    $base = Get-Valuation $id $discountRate 'Base'
    $baseRows[$id] = $base.Rows
    $minus = Get-Valuation $id ($discountRate - [decimal]0.01) 'Base'
    $plus = Get-Valuation $id ($discountRate + [decimal]0.01) 'Base'
    $noBorrow = Get-Valuation $id $discountRate 'NoBorrow'
    $hold = Get-Valuation $id $discountRate 'Hold'
    $weighted += $base.Value * $probabilities[$id]
    "=== $id $($cases[$id].Name) ==="
    Write-Table $base.Rows @('Year','Ccb','Cib','Awm','Corp','Fte','Revenue','Growth','Expense','Provision','Ebit','Margin','Interest','Tax','CommonIncome')
    Write-Table $base.Rows @('Year','Da','Capex','WcInvestment','OtherInvestment','NetInvestment','NewDebt','Cash','DiscountedCash')
    Write-Table $base.Rows @('Year','Loans','Trading','OtherAssets','Liquid','Fixed','TotalAssets','Deposits','Linked','OtherLiabilities','Debt','Common','Rwa','Cet1','Wc')
    'PV cash {0:F3} | terminal PV {1:F3} | unfloored {2:F2} | floored {3:F2} | low rate {4:F2} | high rate {5:F2} | no borrowing {6:F2} | held {7:F2}' -f $base.Pv,$base.PvTerminal,$base.Raw,$base.Value,$minus.Value,$plus.Value,$noBorrow.Value,$hold.Value
    'P11 g {0:F4} | R {1:F4} | reinvestment share {2:F6} | EBIT {3:F3} | NOPAT {4:F3} | interest {5:F3} | common {6:F3} | investment {7:F3} | borrowing {8:F3} | cash {9:F3} | TV {10:F3} | CET1 {11:P2} | hold minimum cushion {12:P2}' -f $base.G,$base.R,$base.ReinvestmentRate,$base.TerminalEbit,$base.TerminalNopat,$base.TerminalInterest,$base.TerminalCommon,$base.TerminalInvestment,$base.TerminalDebt,$base.TerminalCash,$base.TerminalValue,$base.TerminalCet1,$hold.MinimumCushion
    'P11 detail: revenue {0:F3} | D&A {1:F3} | capex {2:F3} | other investment {3:F3} | working-capital investment {4:F3}' -f $base.TerminalRevenue,$base.TerminalDa,$base.TerminalCapex,$base.TerminalOther,$base.TerminalWcInvestment
}
if ($Outcome -eq 'All') {
    'F parent common recovery {0:F3} | per share {1:F2} | Probability-weighted value per share {2:F2}' -f $failureRecovery,($failureRecovery/$shares),$weighted
}
