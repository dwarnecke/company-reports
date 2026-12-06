$ErrorActionPreference = 'Stop'

# JFrog (FROG) Stage 03 model. All monetary amounts are USD millions.
# All rates are decimals. Values are calculated with [decimal] arithmetic.

# ----- Test a known calculation before the valuation -----
$known = [decimal]1.25 + [decimal]2.50
if ($known -ne [decimal]3.75) { throw 'Decimal arithmetic test failed.' }
Write-Output ('DECIMAL_TEST 1.25 + 2.50 = {0} PASS' -f $known)

# ----- Common inputs -----
$valuationDate = '2026-11-15'
$treasury10Y = [decimal]0.0515
$impliedErp = [decimal]0.0441
$r = $treasury10Y + $impliedErp
$rMinus100 = $r - [decimal]0.0100
$rPlus100 = $r + [decimal]0.0100
$shares = [decimal]133.685092
$excessAssets = [decimal]805.888
$debt0 = [decimal]0
$fy2026RevenueMid = [decimal]681.000
$remainingQ4RevenueMid = [decimal]92.000 # $184m Q4 midpoint x 46/92 days after Nov. 15
$daysStub2026 = [decimal]46
$daysCurrentCalendar = [decimal]319
$daysYear = [decimal]365

# Period-1 comparison inputs from Q3 2026 filings and February 2026 targets.
$q3Revenue = [decimal]179.170
$q3OperatingLoss = [decimal]-1.849
$q3OneOffRdCredit = [decimal]3.612
$q3DaNineMonths = [decimal]15.142
$q2DaSixMonths = [decimal]11.104
$q3CapexNineMonths = [decimal]7.200
$q2CapexSixMonths = [decimal]4.377
$q3TaxBenefit = [decimal]-0.311
$q4RevenueLow = [decimal]183.000
$q4RevenueHigh = [decimal]185.000
$q4NonGaapOperatingIncomeLow = [decimal]36.200
$q4NonGaapOperatingIncomeHigh = [decimal]38.200
$fy2027TargetLow = [decimal]775.000
$fy2027TargetHigh = [decimal]825.000
$q3AnnualRevenueRunRate = $q3Revenue * [decimal]4
$q3AdjustedGaapOperatingMargin = ($q3OperatingLoss - $q3OneOffRdCredit) / $q3Revenue
$q3AnnualDaRunRate = ($q3DaNineMonths - $q2DaSixMonths) * [decimal]4
$q3AnnualCapexRunRate = ($q3CapexNineMonths - $q2CapexSixMonths) * [decimal]4
$q3AnnualTaxRunRate = $q3TaxBenefit * [decimal]4
$p1TargetLow = ($q4RevenueLow * $daysStub2026 / [decimal]92) + ($fy2027TargetLow * $daysCurrentCalendar / $daysYear)
$p1TargetHigh = ($q4RevenueHigh * $daysStub2026 / [decimal]92) + ($fy2027TargetHigh * $daysCurrentCalendar / $daysYear)
$q4NonGaapOperatingMarginLow = $q4NonGaapOperatingIncomeLow / $q4RevenueHigh
$q4NonGaapOperatingMarginHigh = $q4NonGaapOperatingIncomeHigh / $q4RevenueLow

# September 30, 2026 operating balance sheet, excluding excess investments.
$operatingCash0 = [decimal]75.000
$ar0 = [decimal]136.951
$deferredContractCosts0 = [decimal]30.598 + [decimal]50.225
$prepaids0 = [decimal]30.181
$otherAssets0 = [decimal]11.622
$accountsPayable0 = [decimal]15.478
$accrued0 = [decimal]88.780
$deferredRevenue0 = [decimal]387.922 + [decimal]34.704
$otherLiabilities0 = [decimal]9.810
$productiveAssets0 = [decimal]9.947 + [decimal]27.541
$goodwill0 = [decimal]371.512
$leaseNet0 = [decimal]109.291 - ([decimal]9.246 + [decimal]102.768)
$nonCashNwc0 = $ar0 + $deferredContractCosts0 + $prepaids0 + $otherAssets0 -
    $accountsPayable0 - $accrued0 - $deferredRevenue0 - $otherLiabilities0
$investedCapital0 = $operatingCash0 + $nonCashNwc0 + $productiveAssets0 + $goodwill0 + $leaseNet0
$L = $debt0 / $investedCapital0

$openingNol = [decimal]239.700
$cashTaxRate = [decimal]0.20
$foreignMinimumTaxRevenueRate = [decimal]0.005
$operatingCashFloor = [decimal]75.000

$periodEnds = @(
    '2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15',
    '2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15'
)

# ----- Outcome inputs -----
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='AI control plane'; Probability=[decimal]0.30; G=[decimal]0.040
        CalendarGrowth=@([decimal]0.20,[decimal]0.18,[decimal]0.16,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06)
        ExistingContribution=@([decimal]0.16,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.03)
        NewContribution=@([decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03)
        GrossMargin=@([decimal]0.790,[decimal]0.792,[decimal]0.794,[decimal]0.796,[decimal]0.798,[decimal]0.800,[decimal]0.801,[decimal]0.801,[decimal]0.800,[decimal]0.800)
        OperatingMargin=@([decimal]0.025,[decimal]0.060,[decimal]0.100,[decimal]0.135,[decimal]0.16875,[decimal]0.185,[decimal]0.200,[decimal]0.215,[decimal]0.225,[decimal]0.23125)
        SbcPct=@([decimal]0.200,[decimal]0.180,[decimal]0.160,[decimal]0.140,[decimal]0.120,[decimal]0.100,[decimal]0.090,[decimal]0.080,[decimal]0.070,[decimal]0.060)
        DaPct=@([decimal]0.020,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.018,[decimal]0.019,[decimal]0.020)
        CapexPct=@([decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.017,[decimal]0.019,[decimal]0.021,[decimal]0.023,[decimal]0.025)
        WcInvestmentPct=@([decimal]-0.045,[decimal]-0.042,[decimal]-0.040,[decimal]-0.038,[decimal]-0.035,[decimal]-0.030,[decimal]-0.025,[decimal]-0.015,[decimal]-0.005,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='O2'; Name='Artifact specialist'; Probability=[decimal]0.50; G=[decimal]0.030
        CalendarGrowth=@([decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.04)
        ExistingContribution=@([decimal]0.11,[decimal]0.09,[decimal]0.07,[decimal]0.05,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.01,[decimal]0.00,[decimal]0.00)
        NewContribution=@([decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04)
        GrossMargin=@([decimal]0.788,[decimal]0.788,[decimal]0.789,[decimal]0.790,[decimal]0.790,[decimal]0.790,[decimal]0.790,[decimal]0.790,[decimal]0.790,[decimal]0.790)
        OperatingMargin=@([decimal]0.005,[decimal]0.030,[decimal]0.055,[decimal]0.080,[decimal]0.10625,[decimal]0.120,[decimal]0.130,[decimal]0.140,[decimal]0.150,[decimal]0.15625)
        SbcPct=@([decimal]0.220,[decimal]0.200,[decimal]0.180,[decimal]0.160,[decimal]0.140,[decimal]0.120,[decimal]0.110,[decimal]0.100,[decimal]0.090,[decimal]0.080)
        DaPct=@([decimal]0.020,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.018,[decimal]0.019,[decimal]0.020)
        CapexPct=@([decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.017,[decimal]0.019,[decimal]0.021,[decimal]0.023,[decimal]0.025)
        WcInvestmentPct=@([decimal]-0.040,[decimal]-0.038,[decimal]-0.035,[decimal]-0.032,[decimal]-0.030,[decimal]-0.025,[decimal]-0.020,[decimal]-0.010,[decimal]0.000,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='O3'; Name='Suite displacement'; Probability=[decimal]0.20; G=[decimal]0.025
        CalendarGrowth=@([decimal]0.05,[decimal]0.02,[decimal]0.00,[decimal]-0.03,[decimal]-0.05,[decimal]-0.03,[decimal]0.00,[decimal]0.02,[decimal]0.03,[decimal]0.03)
        ExistingContribution=@([decimal]0.02,[decimal]-0.01,[decimal]-0.03,[decimal]-0.06,[decimal]-0.08,[decimal]-0.06,[decimal]-0.03,[decimal]-0.01,[decimal]0.00,[decimal]0.00)
        NewContribution=@([decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03)
        GrossMargin=@([decimal]0.780,[decimal]0.775,[decimal]0.770,[decimal]0.760,[decimal]0.750,[decimal]0.740,[decimal]0.740,[decimal]0.745,[decimal]0.750,[decimal]0.750)
        OperatingMargin=@([decimal]-0.075,[decimal]-0.095,[decimal]-0.105,[decimal]-0.110,[decimal]-0.115,[decimal]-0.090,[decimal]-0.050,[decimal]-0.010,[decimal]0.015,[decimal]0.035)
        SbcPct=@([decimal]0.240,[decimal]0.240,[decimal]0.230,[decimal]0.220,[decimal]0.200,[decimal]0.180,[decimal]0.160,[decimal]0.140,[decimal]0.120,[decimal]0.100)
        DaPct=@([decimal]0.020,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.018,[decimal]0.019,[decimal]0.020)
        CapexPct=@([decimal]0.015,[decimal]0.014,[decimal]0.013,[decimal]0.012,[decimal]0.010,[decimal]0.010,[decimal]0.012,[decimal]0.015,[decimal]0.018,[decimal]0.020)
        WcInvestmentPct=@([decimal]-0.030,[decimal]-0.020,[decimal]-0.010,[decimal]0.000,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010)
    }
)

function Get-Pv {
    param(
        [object[]]$Rows,
        [decimal]$Rate,
        [decimal]$TerminalGrowth,
        [decimal]$TerminalOwnerCash
    )
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    foreach ($row in $Rows) {
        $factor = $factor * ([decimal]1 + $Rate)
        $pvExplicit += $row.OwnerCash / $factor
    }
    $tv = $TerminalOwnerCash / ($Rate - $TerminalGrowth)
    $pvTv = $tv / $factor
    [pscustomobject]@{
        PvExplicit=$pvExplicit
        TerminalValue=$tv
        PvTerminal=$pvTv
        EquityUnfloored=$pvExplicit + $pvTv + $excessAssets - $debt0
    }
}

function Get-OutcomeModel {
    param([pscustomobject]$InputObject)

    # Calendar-year revenue first; then blend into exact valuation-date periods.
    $calendarRevenue = @()
    $calendarPrior = $fy2026RevenueMid
    foreach ($growth in $InputObject.CalendarGrowth) {
        $calendarCurrent = $calendarPrior * ([decimal]1 + $growth)
        $calendarRevenue += $calendarCurrent
        $calendarPrior = $calendarCurrent
    }

    $periodRevenue = @()
    $periodRevenue += $remainingQ4RevenueMid + ($calendarRevenue[0] * $daysCurrentCalendar / $daysYear)
    for ($i=1; $i -lt 10; $i++) {
        $periodRevenue += ($calendarRevenue[$i-1] * $daysStub2026 / $daysYear) +
            ($calendarRevenue[$i] * $daysCurrentCalendar / $daysYear)
    }

    $rows = @()
    $nol = $openingNol
    $nonCashNwc = $nonCashNwc0
    $productiveAssets = $productiveAssets0
    $operatingCash = $operatingCash0
    $debt = $debt0
    $priorRevenue = $null
    $discountFactor = [decimal]1

    for ($i=0; $i -lt 10; $i++) {
        $revenue = [decimal]$periodRevenue[$i]
        if ($null -eq $priorRevenue) { $periodGrowth = $revenue / $fy2026RevenueMid - [decimal]1 }
        else { $periodGrowth = $revenue / $priorRevenue - [decimal]1 }

        $grossProfit = $revenue * $InputObject.GrossMargin[$i]
        $ebit = $revenue * $InputObject.OperatingMargin[$i]
        $totalOpex = $grossProfit - $ebit
        $rd = $totalOpex * [decimal]0.39
        $sm = $totalOpex * [decimal]0.43
        $ga = $totalOpex * [decimal]0.18
        $interestExpense = $debt * [decimal]0 # no borrowings; explicit for income statement
        $preTax = $ebit - $interestExpense
        $positivePreTax = if ($preTax -gt 0) { $preTax } else { [decimal]0 }
        $nolUsed = if ($positivePreTax -lt $nol) { $positivePreTax } else { $nol }
        $taxableAfterNol = $positivePreTax - $nolUsed
        $tax = ($revenue * $foreignMinimumTaxRevenueRate) + ($taxableAfterNol * $cashTaxRate)
        $nol -= $nolUsed
        $netIncome = $preTax - $tax

        $sbc = $revenue * $InputObject.SbcPct[$i]
        $da = $revenue * $InputObject.DaPct[$i]
        $capex = $revenue * $InputObject.CapexPct[$i]
        $wcInvestment = $revenue * $InputObject.WcInvestmentPct[$i]
        $otherReinvestment = [decimal]0 # $75m operating-cash floor held constant
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $nonCashNwc += $wcInvestment
        $productiveAssets += $capex - $da
        $investedCapital = $operatingCash + $nonCashNwc + $productiveAssets + $goodwill0 + $leaseNet0
        $debt += $netBorrowing
        $discountFactor *= ([decimal]1 + $r)
        $pvOwnerCash = $ownerCash / $discountFactor

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; Revenue=$revenue; PeriodGrowth=$periodGrowth
            GrossMargin=$InputObject.GrossMargin[$i]; GrossProfit=$grossProfit
            RAndD=$rd; SalesMarketing=$sm; GAndA=$ga; OperatingIncome=$ebit
            InterestExpense=$interestExpense; PreTaxIncome=$preTax; Tax=$tax; NetIncome=$netIncome
            Sbc=$sbc; DAndA=$da; Capex=$capex; WcInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OperatingCash=$operatingCash; NonCashNwc=$nonCashNwc
            ProductiveAssets=$productiveAssets; Goodwill=$goodwill0; LeaseNet=$leaseNet0
            InvestedCapital=$investedCapital; Debt=$debt; NolEnding=$nol
            DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
        }
        $priorRevenue = $revenue
    }

    # Terminal year 11 uses year-10 ratios, with the named perpetual growth rate.
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $InputObject.G)
    $terminalEbit = $terminalRevenue * $InputObject.OperatingMargin[9]
    $terminalPositivePreTax = if ($terminalEbit -gt 0) { $terminalEbit } else { [decimal]0 }
    $terminalNolUsed = if ($terminalPositivePreTax -lt $nol) { $terminalPositivePreTax } else { $nol }
    $terminalTaxable = $terminalPositivePreTax - $terminalNolUsed
    $terminalTax = ($terminalRevenue * $foreignMinimumTaxRevenueRate) + ($terminalTaxable * $cashTaxRate)
    $terminalNetIncome = $terminalEbit - $terminalTax
    $terminalDa = $terminalRevenue * $InputObject.DaPct[9]
    $terminalCapex = $terminalRevenue * $InputObject.CapexPct[9]
    $terminalWc = $terminalRevenue * $InputObject.WcInvestmentPct[9]
    $terminalOther = [decimal]0
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
    $terminalReinvestmentRate = if ($terminalNetIncome -ne 0) { $terminalNetInvestment / $terminalNetIncome } else { $null }
    $terminalReturnNewCapital = if (($null -ne $terminalReinvestmentRate) -and ($terminalReinvestmentRate -ne 0)) { $InputObject.G / $terminalReinvestmentRate } else { $null }
    $averageTerminalIc = ($last.InvestedCapital + $terminalInvestedCapital) / [decimal]2
    $balanceSheetReturn = if ($averageTerminalIc -gt 0) { $terminalNetIncome / $averageTerminalIc } else { $null }

    $basePv = Get-Pv -Rows $rows -Rate $r -TerminalGrowth $InputObject.G -TerminalOwnerCash $terminalOwnerCash
    $lowRatePv = Get-Pv -Rows $rows -Rate $rMinus100 -TerminalGrowth $InputObject.G -TerminalOwnerCash $terminalOwnerCash
    $highRatePv = Get-Pv -Rows $rows -Rate $rPlus100 -TerminalGrowth $InputObject.G -TerminalOwnerCash $terminalOwnerCash

    # Pre-fade sensitivity: only terminal ratios are reset to period 5; revenue and g stay unchanged.
    $j = 4
    $pfEbit = $terminalRevenue * $InputObject.OperatingMargin[$j]
    $pfPositivePreTax = if ($pfEbit -gt 0) { $pfEbit } else { [decimal]0 }
    $pfTaxable = if ($pfPositivePreTax -gt $nol) { $pfPositivePreTax - $nol } else { [decimal]0 }
    $pfTax = ($terminalRevenue * $foreignMinimumTaxRevenueRate) + ($pfTaxable * $cashTaxRate)
    $pfNetIncome = $pfEbit - $pfTax
    $pfDa = $terminalRevenue * $InputObject.DaPct[$j]
    $pfCapex = $terminalRevenue * $InputObject.CapexPct[$j]
    $pfWc = $terminalRevenue * $InputObject.WcInvestmentPct[$j]
    $pfOwnerCash = $pfNetIncome + $pfDa - $pfCapex - $pfWc
    $pfPv = Get-Pv -Rows $rows -Rate $r -TerminalGrowth $InputObject.G -TerminalOwnerCash $pfOwnerCash

    $baseEquityFloored = [decimal]0
    $lowRateEquityFloored = [decimal]0
    $highRateEquityFloored = [decimal]0
    $preFadeEquityFloored = [decimal]0
    if ($basePv.EquityUnfloored -gt [decimal]0) { $baseEquityFloored = [decimal]$basePv.EquityUnfloored }
    if ($lowRatePv.EquityUnfloored -gt [decimal]0) { $lowRateEquityFloored = [decimal]$lowRatePv.EquityUnfloored }
    if ($highRatePv.EquityUnfloored -gt [decimal]0) { $highRateEquityFloored = [decimal]$highRatePv.EquityUnfloored }
    if ($pfPv.EquityUnfloored -gt [decimal]0) { $preFadeEquityFloored = [decimal]$pfPv.EquityUnfloored }

    [pscustomobject]@{
        Input=$InputObject; CalendarRevenue=$calendarRevenue; PeriodRevenue=$periodRevenue; Rows=$rows
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; OperatingMargin=$InputObject.OperatingMargin[9]; OperatingIncome=$terminalEbit
            Tax=$terminalTax; NetIncome=$terminalNetIncome; DAndA=$terminalDa; Capex=$terminalCapex
            WcInvestment=$terminalWc; OtherReinvestment=$terminalOther
            NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing
            OwnerCash=$terminalOwnerCash; InvestedCapital=$terminalInvestedCapital
            ReinvestmentRate=$terminalReinvestmentRate; ReturnNewCapital=$terminalReturnNewCapital
            BalanceSheetReturn=$balanceSheetReturn
        }
        BasePv=$basePv; LowRatePv=$lowRatePv; HighRatePv=$highRatePv
        PreFade=[pscustomobject]@{ OwnerCash=$pfOwnerCash; Pv=$pfPv }
        PerShare=$baseEquityFloored / $shares
        UnflooredPerShare=$basePv.EquityUnfloored / $shares
        ZeroBorrowPerShare=$baseEquityFloored / $shares
        LowRatePerShare=$lowRateEquityFloored / $shares
        HighRatePerShare=$highRateEquityFloored / $shares
        PreFadePerShare=$preFadeEquityFloored / $shares
    }
}

$models = @($outcomes | ForEach-Object { Get-OutcomeModel $_ })

Write-Output ''
Write-Output ('CONSTANTS valuation={0} treasury={1:P4} erp={2:P4} r={3:P4} shares={4} excess_assets={5} opening_IC={6} L={7:P4}' -f
    $valuationDate,$treasury10Y,$impliedErp,$r,$shares,$excessAssets,$investedCapital0,$L)
Write-Output ('OPENING_BS operating_cash={0} noncash_NWC={1} productive_assets={2} goodwill={3} lease_net={4} IC={5}' -f
    $operatingCash0,$nonCashNwc0,$productiveAssets0,$goodwill0,$leaseNet0,$investedCapital0)
Write-Output ('P1_COMPARATORS remaining_Q4_revenue={0:F3}-{1:F3} FY27_blended_target={2:F3}-{3:F3} Q3_annual_revenue={4:F3} Q3_adjusted_GAAP_op_margin={5:P2} Q4_NG_op_margin={6:P2}-{7:P2} Q3_annual_D&A={8:F3} Q3_annual_capex={9:F3} Q3_annual_tax={10:F3}' -f
    ($q4RevenueLow*$daysStub2026/[decimal]92),($q4RevenueHigh*$daysStub2026/[decimal]92),$p1TargetLow,$p1TargetHigh,
    $q3AnnualRevenueRunRate,$q3AdjustedGaapOperatingMargin,$q4NonGaapOperatingMarginLow,$q4NonGaapOperatingMarginHigh,
    $q3AnnualDaRunRate,$q3AnnualCapexRunRate,$q3AnnualTaxRunRate)

foreach ($model in $models) {
    Write-Output ''
    Write-Output ('OUTCOME {0} {1} probability={2:P2} g={3:P2}' -f $model.Input.Id,$model.Input.Name,$model.Input.Probability,$model.Input.G)
    $p1 = $model.Rows[0]
    Write-Output ('PERIOD1 revenue={0:F3} GAAP_op_margin={1:P2} capex={2:F3} D&A={3:F3} tax={4:F3}' -f
        $p1.Revenue,$model.Input.OperatingMargin[0],$p1.Capex,$p1.DAndA,$p1.Tax)
    Write-Output 'DRIVERS calendar_year,existing_customer_contribution,new_customer_contribution,total_growth,calendar_revenue'
    for ($i=0; $i -lt 10; $i++) {
        Write-Output ('{0},{1:P2},{2:P2},{3:P2},{4:F3}' -f (2027+$i),$model.Input.ExistingContribution[$i],$model.Input.NewContribution[$i],$model.Input.CalendarGrowth[$i],$model.CalendarRevenue[$i])
    }
    Write-Output 'SCHEDULE period,end,revenue,growth,gross_profit,R&D,S&M,G&A,op_income,interest,pretax,tax,net_income,SBC,D&A,capex,WC_investment,other_reinvestment,net_borrowing,owner_cash,PV_owner_cash,NOL_end'
    foreach ($row in $model.Rows) {
        Write-Output ('{0},{1},{2:F3},{3:P2},{4:F3},{5:F3},{6:F3},{7:F3},{8:F3},{9:F3},{10:F3},{11:F3},{12:F3},{13:F3},{14:F3},{15:F3},{16:F3},{17:F3},{18:F3},{19:F3},{20:F3},{21:F3}' -f
            $row.Period,$row.EndDate,$row.Revenue,$row.PeriodGrowth,$row.GrossProfit,$row.RAndD,$row.SalesMarketing,$row.GAndA,
            $row.OperatingIncome,$row.InterestExpense,$row.PreTaxIncome,$row.Tax,$row.NetIncome,$row.Sbc,$row.DAndA,$row.Capex,
            $row.WcInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.PvOwnerCash,$row.NolEnding)
    }
    Write-Output 'BALANCE_SHEET period,end,operating_cash,noncash_NWC,productive_assets,goodwill,lease_net,invested_capital,debt'
    foreach ($row in $model.Rows) {
        Write-Output ('{0},{1},{2:F3},{3:F3},{4:F3},{5:F3},{6:F3},{7:F3},{8:F3}' -f
            $row.Period,$row.EndDate,$row.OperatingCash,$row.NonCashNwc,$row.ProductiveAssets,$row.Goodwill,$row.LeaseNet,$row.InvestedCapital,$row.Debt)
    }
    Write-Output ('TERMINAL revenue={0:F3} op_margin={1:P2} NI={2:F3} D&A={3:F3} capex={4:F3} WC_investment={5:F3} other={6:F3} net_investment={7:F3} owner_cash={8:F3} IC={9:F3} reinvestment_rate={10} return_new_capital={11} balance_sheet_return={12}' -f
        $model.Terminal.Revenue,$model.Terminal.OperatingMargin,$model.Terminal.NetIncome,$model.Terminal.DAndA,$model.Terminal.Capex,
        $model.Terminal.WcInvestment,$model.Terminal.OtherReinvestment,$model.Terminal.NetInvestment,$model.Terminal.OwnerCash,
        $model.Terminal.InvestedCapital,
        $(if ($null -eq $model.Terminal.ReinvestmentRate) {'NM'} else {$model.Terminal.ReinvestmentRate.ToString('P2')}),
        $(if ($null -eq $model.Terminal.ReturnNewCapital) {'NM'} else {$model.Terminal.ReturnNewCapital.ToString('P2')}),
        $(if ($null -eq $model.Terminal.BalanceSheetReturn) {'NM'} else {$model.Terminal.BalanceSheetReturn.ToString('P2')}))
    Write-Output ('VALUATION pv_explicit={0:F3} terminal_value={1:F3} pv_terminal={2:F3} excess_assets={3:F3} debt={4:F3} unfloored_equity={5:F3} per_share={6:F4} zero_borrow_per_share={7:F4}' -f
        $model.BasePv.PvExplicit,$model.BasePv.TerminalValue,$model.BasePv.PvTerminal,$excessAssets,$debt0,$model.BasePv.EquityUnfloored,$model.PerShare,$model.ZeroBorrowPerShare)
    Write-Output ('SENSITIVITY r_minus_100bp={0:F4} base={1:F4} r_plus_100bp={2:F4} pre_fade_period5_ratios={3:F4} pre_fade_unfloored={4:F4}' -f
        $model.LowRatePerShare,$model.PerShare,$model.HighRatePerShare,$model.PreFadePerShare,($model.PreFade.Pv.EquityUnfloored / $shares))
}

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
Write-Output 'OUTCOME_TABLE id,name,probability,per_share,weighted_contribution'
foreach ($model in $models) {
    $probabilitySum += $model.Input.Probability
    $weightedContribution = $model.Input.Probability * $model.PerShare
    $weightedValue += $weightedContribution
    Write-Output ('{0},{1},{2:P2},{3:F4},{4:F4}' -f $model.Input.Id,$model.Input.Name,$model.Input.Probability,$model.PerShare,$weightedContribution)
}
Write-Output ''
Write-Output ('TOTAL probability_sum={0:F12} weighted_per_share={1:F4}' -f $probabilitySum,$weightedValue)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probabilities do not sum to one.' }
