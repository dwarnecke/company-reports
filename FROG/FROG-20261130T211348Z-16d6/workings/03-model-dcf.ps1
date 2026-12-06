$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# All amounts are USD millions and shares are in millions.
$valuationDate = [datetime]'2026-11-30'
[decimal]$treasury = '0.0493'          # Treasury nominal 10-year par yield, 2026-11-30.
[decimal]$erp = '0.0441'               # Damodaran adjusted-payout ERP, 2026-11-01.
[decimal]$shares = '133.685892'         # Research-stage gross diluted ordinary shares.
[decimal]$optionShares = '0.761775'
[decimal]$optionStrike = '12.07'
[decimal]$cashAndInvestments = '880.888'
[decimal]$cashUnavailable = '25.9'    # Proxy based on indefinitely reinvested FY25 foreign earnings.
[decimal]$cashRatio = '0.07'
[decimal]$reportedEquity = '1010.048'
[decimal]$debt = 0
[decimal]$debtCoupon = 0
[decimal]$ttmRevenue = '642.225'
[decimal]$priorSeptemberEquity = '859.418'
[decimal]$priorSeptemberFunds = '651.058'
[decimal]$priorSeptemberRevenue = '502.612'
[decimal]$ttmOperatingIncome = '-49.351'
[decimal]$ttmRefunds = '6.3'

# Q3 Form 10-Q, condensed balance sheet. Restricted cash is in other assets.
$sep = @{
    AR = [decimal]'136.951'; OtherA = [decimal]'41.803'; Contract = [decimal]'80.823'
    AP = [decimal]'15.478'; OtherL = [decimal]'98.590'; Deferred = [decimal]'422.626'
    PPE = [decimal]'9.947'; LeaseAsset = [decimal]'109.291'; LeaseLiab = [decimal]'112.014'
    Intangible = [decimal]'27.541'; Goodwill = [decimal]'371.512'; GrowthAsset = [decimal]0
}
$sep.Cash = $ttmRevenue * $cashRatio

# Actual quarters and Q4 midpoint. Quarter-end targets ordered AR, other assets,
# contract costs, AP, accrued/other liabilities and deferred revenue.
[decimal]$fyNineMonthRevenue = '496.919'
[decimal]$q4Revenue = 184
[decimal]$priorQ4Revenue = '145.306'
[decimal]$q4Cloud = 109
[decimal]$fyNineMonthCloud = [decimal]'78.9' + [decimal]'87.5' + [decimal]'101.5'
[decimal]$q4AdjustedOp = '37.2'
[decimal]$q4SBC = '41.8'
[decimal]$q4CoreGrossMargin = '0.806'
[decimal]$q4GrossRnD = '0.343'
[decimal]$q4Selling = '0.352'
[decimal]$q4RegularCredit = '1.2'
[decimal]$q4InterestIncome = '8.4'
[decimal]$q4CashTax = '1.5'
[decimal]$q4Capex = '2.6'
[decimal]$q4Dep = '0.85'
[decimal]$qwakFinalCashInstallment = '5.654'
[decimal]$qwakAccruedMonths = 5
[decimal]$q4LeaseRunoff = '1.5'
[decimal]$dec27SeasonalShare = '0.09'
[decimal]$pastFraction = [decimal]2 / 3
[decimal[]]$q4WorkingRatios = @(0.220,0.060,0.128,0.025,0.150,0.670)
# September 2026 Form 10-Q, Note 8. Indexed by remaining fiscal year.
[decimal[]]$filedAmort = @(2.607,10.117,9.733,5.084)
[decimal]$intangibleCogsShare = '0.94'
[decimal]$purchaseIntangibleShare = '0.30'
[decimal]$newIntangibleYears = 5
[decimal]$forecastLeaseLiabilityRatio = '0.14'
[decimal]$forecastNetLeaseRatio = '-0.004'

# Note 14, FY25 Form 10-K, and Note 13, Q3 Form 10-Q.
[decimal]$openingIsraelNol = '239.7'
[decimal]$openingStateNol = '76.5'
[decimal]$foreignFederal = '0.21'
[decimal]$stateRate = '0.03'
[decimal]$israelRate = '0.23'
[decimal]$foreignProfitShare = '0.70'
[decimal]$stateEligibleShare = '0.25'
[decimal[]]$rdRefund = @(0.003,0.003,0.003,0.002,0.0015,0.001,0.0005,0,0,0)

# Scenario vectors run P1 through P10. Existing account growth and new
# business contributions are percentages of the opening deployment revenue.
# P1 growth and expense rates refer to fiscal
# 2027 and are blended with the December 2026 stub. Expense rates include SBC
# and physical depreciation, and exclude acquired amortization and R&D credits.
# Working-capital inputs are balance/revenue ratios. Legal reporting has one segment.
$outcomes = [ordered]@{
    A = @{
        Name = 'Repository Anchor'; P = [decimal]'0.50'; G = [decimal]'0.03'; MoatReturn = [decimal]'0.125'; ForeignFloor = [decimal]'0.06'
        CloudExisting = [decimal[]]@(0.260,0.200,0.155,0.120,0.095,0.080,0.063,0.050,0.037,0.030)
        CloudNew = [decimal[]]@(0.04,0.04,0.035,0.03,0.025,0.02,0.017,0.015,0.013,0.012)
        SelfExisting = [decimal[]]@(0.040,0.025,0.020,0.017,0.017,0.016,0.013,0.014,0.013,0.012)
        SelfNew = [decimal[]]@(0.02,0.015,0.015,0.013,0.013,0.012,0.012,0.011,0.01,0.01)
        Gross = [decimal[]]@(0.805,0.801,0.798,0.796,0.795,0.795,0.794,0.789,0.785,0.782)
        RD = [decimal[]]@(0.313,0.297,0.277,0.260,0.248,0.239,0.231,0.230,0.231,0.231)
        SM = [decimal[]]@(0.323,0.305,0.293,0.281,0.270,0.262,0.254,0.258,0.261,0.263)
        GA = [decimal[]]@(0.123,0.116,0.109,0.103,0.098,0.094,0.092,0.096,0.097,0.098)
        SBC = [decimal[]]@(0.197,0.175,0.155,0.135,0.120,0.105,0.095,0.090,0.085,0.080)
        Capex = [decimal[]]@(0.014,0.015,0.016,0.017,0.018,0.018,0.018,0.0175,0.017,0.017)
        Dep = [decimal[]]@(0.0075,0.009,0.010,0.011,0.012,0.013,0.014,0.0145,0.015,0.015)
        Acq = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        AR = [decimal[]]@(0.218,0.215,0.213,0.211,0.21,0.208,0.206,0.204,0.202,0.20)
        OtherA = [decimal]0.060; Contract = [decimal]0.125; AP = [decimal]0.025; OtherL = [decimal]0.145
        Deferred = [decimal[]]@(0.650,0.645,0.640,0.635,0.630,0.628,0.625,0.620,0.615,0.610)
    }
    B = @{
        Name = 'Policy Standard'; P = [decimal]'0.25'; G = [decimal]'0.035'; MoatReturn = [decimal]'0.16'; ForeignFloor = [decimal]'0.06'
        CloudExisting = [decimal[]]@(0.335,0.305,0.255,0.210,0.165,0.130,0.095,0.068,0.047,0.035)
        CloudNew = [decimal[]]@(0.045,0.045,0.045,0.04,0.035,0.03,0.025,0.022,0.018,0.015)
        SelfExisting = [decimal[]]@(0.055,0.068,0.067,0.063,0.055,0.048,0.040,0.032,0.029,0.025)
        SelfNew = [decimal[]]@(0.025,0.027,0.028,0.027,0.025,0.022,0.02,0.018,0.016,0.015)
        Gross = [decimal[]]@(0.810,0.813,0.818,0.823,0.828,0.832,0.835,0.833,0.829,0.826)
        RD = [decimal[]]@(0.323,0.304,0.283,0.267,0.250,0.233,0.222,0.223,0.223,0.223)
        SM = [decimal[]]@(0.323,0.309,0.293,0.281,0.263,0.250,0.242,0.242,0.244,0.246)
        GA = [decimal[]]@(0.122,0.111,0.105,0.099,0.094,0.088,0.084,0.085,0.085,0.087)
        SBC = [decimal[]]@(0.200,0.180,0.160,0.140,0.125,0.110,0.100,0.095,0.090,0.085)
        Capex = [decimal[]]@(0.017,0.019,0.021,0.022,0.023,0.023,0.023,0.0225,0.022,0.021)
        Dep = [decimal[]]@(0.008,0.010,0.012,0.014,0.015,0.016,0.017,0.0175,0.018,0.018)
        Acq = [decimal[]]@(0.010,0.0125,0.015,0.0175,0.020,0.020,0.020,0.020,0.020,0.020)
        AR = [decimal[]]@(0.219,0.219,0.218,0.218,0.217,0.216,0.216,0.214,0.212,0.21)
        OtherA = [decimal]0.063; Contract = [decimal]0.130; AP = [decimal]0.025; OtherL = [decimal]0.150
        Deferred = [decimal[]]@(0.662,0.670,0.677,0.683,0.687,0.690,0.690,0.685,0.680,0.675)
    }
    C = @{
        Name = 'Repository Displacement'; P = [decimal]'0.20'; G = [decimal]'0.02'; MoatReturn = [decimal]0; ForeignFloor = [decimal]'0.05'
        CloudExisting = [decimal[]]@(0.140,0.075,0.023,-0.020,-0.046,-0.044,-0.032,-0.012,-0.002,0.008)
        CloudNew = [decimal[]]@(0.03,0.025,0.022,0.02,0.016,0.014,0.012,0.012,0.012,0.012)
        SelfExisting = [decimal[]]@(-0.040,-0.058,-0.076,-0.070,-0.054,-0.044,-0.034,-0.024,-0.005,0.004)
        SelfNew = [decimal[]]@(0.01,0.008,0.006,0.005,0.004,0.004,0.004,0.004,0.005,0.006)
        Gross = [decimal[]]@(0.788,0.769,0.745,0.725,0.715,0.718,0.722,0.724,0.725,0.725)
        RD = [decimal[]]@(0.340,0.342,0.326,0.300,0.285,0.273,0.266,0.266,0.264,0.263)
        SM = [decimal[]]@(0.350,0.350,0.338,0.317,0.303,0.294,0.287,0.285,0.285,0.283)
        GA = [decimal[]]@(0.130,0.139,0.137,0.129,0.122,0.115,0.109,0.109,0.108,0.109)
        SBC = [decimal[]]@(0.220,0.210,0.200,0.180,0.160,0.150,0.140,0.125,0.115,0.100)
        Capex = [decimal[]]@(0.013,0.013,0.013,0.012,0.012,0.012,0.012,0.013,0.013,0.013)
        Dep = [decimal[]]@(0.0075,0.009,0.010,0.010,0.010,0.010,0.011,0.0115,0.012,0.012)
        Acq = [decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        AR = [decimal[]]@(0.223,0.225,0.229,0.231,0.231,0.230,0.228,0.226,0.225,0.225)
        OtherA = [decimal]0.060; Contract = [decimal]0.100; AP = [decimal]0.025; OtherL = [decimal]0.135
        Deferred = [decimal[]]@(0.620,0.590,0.555,0.525,0.500,0.482,0.468,0.462,0.460,0.460)
    }
}
$transaction = @{
    P = [decimal]'0.04'; CloseYear = 5; SellingSavings = [decimal]'0.15'; GnaSavings = [decimal]'0.20'
    IntegrationYears = [decimal]1; SellerShare = [decimal]'0.50'
}
$distress = @{
    P = [decimal]'0.01'; ResolutionYear = 5; Proceeds = [decimal]75
    SeniorClaims = $sep.AP + [decimal]'88.780' + [decimal]40
}
$preFadeYear = 7
# Historical filed equity, cash/investments, revenue and operating income.
$history = @(
    @{ Label='FY23'; Equity=[decimal]'679.123'; Funds=[decimal]'545.010'; Revenue=[decimal]'349.886'; EBIT=[decimal]'-75.548'; Taxes=[decimal]'4.998' }
    @{ Label='FY24'; Equity=[decimal]'773.526'; Funds=[decimal]'522.007'; Revenue=[decimal]'428.488'; EBIT=[decimal]'-91.098'; Taxes=[decimal]'4.240' }
    @{ Label='FY25'; Equity=[decimal]'887.447'; Funds=[decimal]'704.414'; Revenue=[decimal]'531.840'; EBIT=[decimal]'-91.853'; Taxes=[decimal]'7.944' }
)

function Get-Factor([decimal]$Rate, [int]$Year) {
    [decimal]$factor = 1
    for ($n = 0; $n -lt $Year; $n++) { $factor *= (1 + $Rate) }
    $factor
}
if ((Get-Factor ([decimal]'0.10') 2) -ne [decimal]'1.21' -or
    [decimal]121 / (Get-Factor ([decimal]'0.10') 2) -ne [decimal]100) { throw 'Known discount check failed.' }
$r = $treasury + $erp

function Get-WorkingCapital($B) {
    $B.Cash + $B.AR + $B.OtherA + $B.Contract - $B.AP - $B.OtherL - $B.Deferred
}
function Get-NetCapital($B) {
    (Get-WorkingCapital $B) + $B.PPE + $B.LeaseAsset - $B.LeaseLiab + $B.Intangible + $B.Goodwill + $B.GrowthAsset
}
function Get-Tax([decimal]$Ebt, [decimal]$Sales, [decimal]$Floor,
                 [decimal]$StateStock, [decimal]$IsraelStock) {
    $foreign = [math]::Max($Sales * $Floor, $Ebt * $foreignProfitShare)
    $israel = [math]::Max([decimal]0, $Ebt - $foreign)
    $stateUse = [math]::Min($StateStock, $foreign * $stateEligibleShare)
    $israelUse = [math]::Min($IsraelStock, $israel)
    @{
        CashTax = $foreignFederal * $foreign + $stateRate * ($foreign - $stateUse) + $israelRate * ($israel - $israelUse)
        StateUsed = $stateUse; IsraelUsed = $israelUse
    }
}

$icSep = Get-NetCapital $sep
if ($icSep -ne ($reportedEquity + $debt - $cashAndInvestments + $sep.Cash)) { throw 'September balance sheet fails.' }
$L = $debt / $icSep
$fyRevenue = $fyNineMonthRevenue + $q4Revenue
$fyCloud = $fyNineMonthCloud + $q4Cloud
$fySelf = $fyRevenue - $fyCloud
$nov26Revenue = $ttmRevenue + $pastFraction * ($q4Revenue - $priorQ4Revenue)
$q4IntAm = $filedAmort[0]
$q4Ebit = $q4AdjustedOp - $q4SBC - $q4IntAm
$q4Gross = $q4CoreGrossMargin * $q4Revenue
$q4RDnet = $q4GrossRnD * $q4Revenue - $q4RegularCredit
$q4SMcore = $q4Selling * $q4Revenue
$q4GA = $q4Gross - $q4RDnet - $q4SMcore - ($q4AdjustedOp - $q4SBC)

$dec = $sep.Clone()
$wcLines = @('AR','OtherA','Contract','AP','OtherL','Deferred')
for ($j=0; $j -lt $wcLines.Count; $j++) { $dec[$wcLines[$j]] = $q4WorkingRatios[$j] * $fyRevenue }
$dec.Cash = $fyRevenue * $cashRatio
$dec.PPE += ($q4Capex - $q4Dep)
$dec.Intangible -= $q4IntAm
$dec.LeaseAsset -= $q4LeaseRunoff
$dec.LeaseLiab -= $q4LeaseRunoff
$start = $sep.Clone()
foreach ($line in $sep.Keys) { $start[$line] += $pastFraction * ($dec[$line] - $sep[$line]) }

# Historical cash bridge uses actual-cash economics before valuation; SBC is
# noncash there. The model owner flow from December onward keeps SBC as cost.
$q4WCExOperatingCash = (Get-WorkingCapital $dec) - $dec.Cash - (Get-WorkingCapital $sep) + $sep.Cash
$q4CashFlow = $q4Ebit + $q4SBC + $q4InterestIncome - $q4CashTax + $q4IntAm + $q4Dep -
              $q4Capex - $q4WCExOperatingCash
$preValCash = $q4CashFlow * $pastFraction
$valuationCash = $cashAndInvestments + $preValCash
$exerciseProceeds = $optionShares * $optionStrike
$excess = $valuationCash - $start.Cash - $cashUnavailable + $exerciseProceeds
$qwakOpeningAccrual = $qwakFinalCashInstallment * $qwakAccruedMonths / 12
$qwakFutureExpense = $qwakFinalCashInstallment - $qwakOpeningAccrual

function Get-Forecast($S, [decimal]$Rate, [decimal]$Leverage, [bool]$FreezeRatios) {
    $active = $start.Clone()
    $ownerEquity = (Get-NetCapital $active) - $debt
    [decimal]$stateNol = $openingStateNol
    [decimal]$israelNol = $openingIsraelNol
    [decimal]$openingDebt = $debt
    $purchaseAmort = [System.Collections.Generic.List[decimal]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$baseR = $r
    [decimal]$terminalR = $Rate
    if ($S.MoatReturn -gt 0) { $baseR = $S.MoatReturn; $terminalR = $S.MoatReturn }
    [decimal]$cloud = $fyCloud
    [decimal]$self = $fySelf
    for ($i=0; $i -lt 10; $i++) {
        $y = $i + 1
        $next = $active.Clone()
        $priorRevenue = $cloud + $self
        if ($i -eq 0) { $priorRevenue = $nov26Revenue }
        $cloud *= (1 + $S.CloudExisting[$i] + $S.CloudNew[$i])
        $self *= (1 + $S.SelfExisting[$i] + $S.SelfNew[$i])
        $revenue = $cloud + $self
        $calendarRevenue = $revenue
        $grossCore = $S.Gross[$i] * $revenue
        $rd = $S.RD[$i] * $revenue - $rdRefund[$i] * $revenue
        $smCore = $S.SM[$i] * $revenue
        $ga = $S.GA[$i] * $revenue
        $sbc = $S.SBC[$i] * $revenue
        $capex = $S.Capex[$i] * $revenue
        $dep = $S.Dep[$i] * $revenue
        if ($i -eq 0) {
            $future = 1 - $dec27SeasonalShare
            $cloud = $future * $cloud + $q4Cloud / 3
            $self = $future * $self + ($q4Revenue - $q4Cloud) / 3
            $revenue = $cloud + $self
            $grossCore = $future * $grossCore + $q4Gross / 3
            # Opening accrued liabilities are assumed to include the accrued
            # portion of this annual installment. Closing targets omit it.
            $rd = $future * $rd + $q4RDnet / 3 + $qwakFutureExpense
            $smCore = $future * $smCore + $q4SMcore / 3
            $ga = $future * $ga + $q4GA / 3
            $sbc = $future * $sbc + $q4SBC / 3
            $capex = $future * $capex + $q4Capex / 3
            $dep = $future * $dep + $q4Dep / 3
        }

        $acq = $revenue * $S.Acq[$i]
        [decimal]$intAm = 0
        if ($i -lt ($filedAmort.Length - 1)) {
            $intAm = $filedAmort[$i] / $(if ($i -eq 0) { 3 } else { 12 }) + $filedAmort[$i+1] * ([decimal]11 / 12)
        } elseif ($i -eq ($filedAmort.Length - 1)) {
            $intAm = $filedAmort[$i] / 12
        }
        for ($k=[math]::Max(0,$i - [int]$newIntangibleYears); $k -lt $i; $k++) {
            $intAm += $purchaseAmort[$k]
        }
        $purchaseAmort.Add($acq * $purchaseIntangibleShare / $newIntangibleYears)
        $intAm = [math]::Min($active.Intangible, $intAm)

        $next.Cash = $revenue * $cashRatio
        $next.AR = $revenue * $S.AR[$i]
        $next.OtherA = $revenue * $S.OtherA
        $next.Contract = $revenue * $S.Contract
        $next.AP = $revenue * $S.AP
        $next.OtherL = $revenue * $S.OtherL
        $next.Deferred = $revenue * $S.Deferred[$i]
        $next.LeaseLiab = $revenue * $forecastLeaseLiabilityRatio
        $next.LeaseAsset = $next.LeaseLiab + $revenue * $forecastNetLeaseRatio
        if ($FreezeRatios -and $y -gt $preFadeYear) {
            $ref = $rows[$preFadeYear - 1]
            $capex = $revenue * $ref.Capex / $ref.Revenue
            $dep = $revenue * $ref.DA / $ref.Revenue - $intAm
            foreach ($line in (@('Cash') + $wcLines)) { $next[$line] = $revenue * $ref.Balance[$line] / $ref.Revenue }
            $grossCore = $intAm * $intangibleCogsShare + $revenue * $ref.Gross / $ref.Revenue
            $rd = $revenue * $ref.RD / $ref.Revenue
            $smCore = $revenue * $ref.SM / $ref.Revenue - $intAm * (1 - $intangibleCogsShare)
            $ga = $revenue * $ref.GA / $ref.Revenue
        }
        $gross = $grossCore - $intAm * $intangibleCogsShare
        $sm = $smCore + $intAm * (1 - $intangibleCogsShare)
        $ebit = $gross - $rd - $sm - $ga
        $interest = $openingDebt * $debtCoupon
        $ebt = $ebit - $interest
        $tax = Get-Tax $ebt $revenue $S.ForeignFloor $stateNol $israelNol
        $stateNol -= $tax.StateUsed
        $israelNol -= $tax.IsraelUsed
        $ni = $ebt - $tax.CashTax
        $wc = (Get-WorkingCapital $next) - (Get-WorkingCapital $active)
        $leaseInvestment = ($next.LeaseAsset - $next.LeaseLiab) - ($active.LeaseAsset - $active.LeaseLiab)

        # Paid additions to long-lived technology and deployment assets. This
        # transitions explicit cash reinvestment to the required stable ratio.
        $baseInvestment = $capex - $dep - $intAm + $wc + $acq + $leaseInvestment
        [decimal]$additionalGrowthSpend = 0
        if ($y -gt $preFadeYear) {
            $fullTax = (Get-Tax $ebit $revenue $S.ForeignFloor 0 0).CashTax
            $stableInvestment = $S.G / $baseR * ($ebit - $fullTax)
            [decimal]$fadeWeight = [decimal]($y - $preFadeYear) / (10 - $preFadeYear)
            $additionalGrowthSpend = $fadeWeight * [math]::Max([decimal]0, $stableInvestment - $baseInvestment)
        }
        $otherInvestment = $acq + $leaseInvestment + $additionalGrowthSpend
        $netInvest = $capex - $dep - $intAm + $wc + $otherInvestment
        $borrowing = $Leverage * $netInvest
        $closingDebt = $openingDebt + $borrowing
        $ownerFlow = $ni - $netInvest + $borrowing
        $next.PPE += $capex - $dep
        $next.Intangible += $acq * $purchaseIntangibleShare - $intAm
        $next.Goodwill += $acq * (1 - $purchaseIntangibleShare)
        $next.GrowthAsset += $additionalGrowthSpend
        $closingIC = Get-NetCapital $next
        $ownerEquity += $ni - $ownerFlow
        $balanceError = $closingIC - $closingDebt - $ownerEquity
        if ([math]::Abs($balanceError) -gt [decimal]'0.00000001' -or $next.PPE -lt 0 -or $next.Intangible -lt 0) {
            throw "Operating balance failed for $($S.Name), year ${y}: $balanceError"
        }
        $rows.Add([pscustomobject]@{
            Y=$y; End=$valuationDate.AddYears($y).ToString('yyyy-MM-dd'); Revenue=$revenue; Cloud=$cloud; Self=$self
            Growth=($revenue/$priorRevenue-1); Gross=$gross; RD=$rd; SM=$sm; GA=$ga; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Taxes=$tax.CashTax; NI=$ni; SBC=$sbc; DA=($dep+$intAm); Amort=$intAm
            Capex=$capex; WC=$wc; Acq=$acq; GrowthSpend=$additionalGrowthSpend; Other=$otherInvestment
            NIvest=$netInvest; Borrow=$borrowing; OCF=$ownerFlow; Debt=$closingDebt; BookEquity=$ownerEquity
            Balance=$next; Capital=$closingIC; Check=$balanceError; IsraelNol=$israelNol; StateNol=$stateNol
            PV=($ownerFlow/(Get-Factor $Rate $y)); CalendarRevenue=$calendarRevenue
        })
        $active = $next
        $openingDebt = $closingDebt
    }

    $last = $rows[9]
    $futureEbit = $last.EBIT * (1 + $S.G)
    $futureRevenue = $last.Revenue * (1 + $S.G)
    $terminalNopat = $futureEbit - (Get-Tax $futureEbit $futureRevenue $S.ForeignFloor 0 0).CashTax
    $terminalInterest = $last.Debt * $debtCoupon
    $terminalEbt = $futureEbit - $terminalInterest
    $terminalNi = $terminalEbt - (Get-Tax $terminalEbt $futureRevenue $S.ForeignFloor 0 0).CashTax
    $terminalShare = $S.G / $terminalR
    $terminalNetInvest = $terminalShare * $terminalNopat
    $terminalFlow = $terminalNi - $terminalNetInvest + $Leverage * $terminalNetInvest
    $terminalValue = $terminalFlow / ($Rate - $S.G)
    $terminalPv = $terminalValue / (Get-Factor $Rate 10)
    # Finite remaining losses are discounted as temporary tax shields, outside
    # the fully taxed perpetuity. The state stock expires no later than FY2044.
    [decimal]$residualTaxAt10 = 0
    $future = 10
    $taxableRevenue = $last.Revenue
    $taxableEbit = $last.EBIT
    while ($future -lt 60 -and ($stateNol -gt 0 -or $israelNol -gt 0)) {
        $future++
        $taxableRevenue *= (1 + $S.G)
        $taxableEbit *= (1 + $S.G)
        if ($valuationDate.Year + $future -gt 2044) { $stateNol = 0 }
        $paid = Get-Tax $taxableEbit $taxableRevenue $S.ForeignFloor $stateNol $israelNol
        $stateNol -= $paid.StateUsed
        $israelNol -= $paid.IsraelUsed
        $full = Get-Tax $taxableEbit $taxableRevenue $S.ForeignFloor 0 0
        $residualTaxAt10 += ($full.CashTax - $paid.CashTax) / (Get-Factor $Rate ($future - 10))
        if ($paid.StateUsed -eq 0 -and $paid.IsraelUsed -eq 0) { break }
    }
    $residualTaxPv = $residualTaxAt10 / (Get-Factor $Rate 10)
    [decimal]$explicitPv = 0
    foreach ($row in $rows) { $explicitPv += $row.PV }
    $unfloored = ($explicitPv + $terminalPv + $excess + $residualTaxPv) / $shares
    @{
        Rows=$rows; NOPAT11=$terminalNopat; NI11=$terminalNi; Reinvest11=$terminalNetInvest
        Flow11=$terminalFlow; TV=$terminalValue; PVTV=$terminalPv; PVExplicit=$explicitPv
        ResidualTaxAt10=$residualTaxAt10; PVResidualTax=$residualTaxPv
        Raw=$unfloored; Price=[math]::Max($unfloored,[decimal]0); R=$terminalR; ReinvestShare=$terminalShare
    }
}

function Get-Transaction($Operating, [decimal]$Rate) {
    $close = $transaction.CloseYear
    [decimal]$before = 0
    [decimal]$after = ($Operating.TV + $Operating.ResidualTaxAt10) / (Get-Factor $Rate (10-$close))
    [decimal]$synergyPV = 0
    [decimal]$integration = 0
    $synergyRows = [System.Collections.Generic.List[object]]::new()
    foreach ($row in $Operating.Rows) {
        if ($row.Y -le $close) { $before += $row.PV; continue }
        $factor = Get-Factor $Rate ($row.Y - $close)
        $after += $row.OCF / $factor
        $saving = $row.SM * $transaction.SellingSavings + $row.GA * $transaction.GnaSavings
        $tax0 = (Get-Tax $row.EBIT $row.Revenue $outcomes.A.ForeignFloor 0 0).CashTax
        $tax1 = (Get-Tax ($row.EBIT + $saving) $row.Revenue $outcomes.A.ForeignFloor 0 0).CashTax
        $netSaving = $saving - ($tax1 - $tax0)
        [decimal]$netIntegration = 0
        if ($row.Y -eq ($close + 1)) {
            $integration = $saving * $transaction.IntegrationYears
            $netIntegration = $integration - ($tax1 - (Get-Tax ($row.EBIT + $saving - $integration) $row.Revenue $outcomes.A.ForeignFloor 0 0).CashTax)
        }
        $synergyPV += ($netSaving - $netIntegration) / $factor
        $synergyRows.Add([pscustomobject]@{Y=$row.Y; Saving=$saving; NetSaving=$netSaving; Integration=$netIntegration})
    }
    $lastS = $synergyRows[$synergyRows.Count-1]
    $g = $outcomes.A.G
    $termSynergy = $lastS.NetSaving * (1 + $g) / ($Rate - $g)
    $synergyPV += $termSynergy / (Get-Factor $Rate (10-$close))
    $saleConsideration = $after + $transaction.SellerShare * $synergyPV
    $pvConsideration = $saleConsideration / (Get-Factor $Rate $close)
    $raw = ($before + $pvConsideration + $excess) / $shares
    @{
        PVExplicit=$before; StandaloneAtClose=$after; SynergyAtClose=$synergyPV; GrossIntegration=$integration
        SaleConsideration=$saleConsideration; PVSale=$pvConsideration; Raw=$raw; Price=[math]::Max([decimal]0,$raw)
        Synergies=$synergyRows
    }
}
function Get-Distress([decimal]$Rate) {
    $raw = ($distress.Proceeds - $distress.SeniorClaims) / (Get-Factor $Rate $distress.ResolutionYear) / $shares
    @{ Raw=$raw; Price=[math]::Max([decimal]0,$raw) }
}

function Write-Table($Data, [string[]]$Columns, [string[]]$Pct = @()) {
    ($Columns -join ' | ')
    foreach ($row in $Data) {
        $formatted = foreach ($col in $Columns) {
            $val = $row.$col
            if ($Pct -contains $col) { '{0:F2}' -f (100 * $val) }
            elseif ($val -is [decimal]) { '{0:F3}' -f $val }
            else { [string]$val }
        }
        ($formatted -join ' | ')
    }
}

[pscustomobject]@{
    r=$r; L=$L; SepIC=$icSep; OctNovCashMove=$preValCash; Q4EstimatedCashFlow=$q4CashFlow; Q4WCExOperatingCash=$q4WCExOperatingCash
    ValuationCash=$valuationCash; OperatingCash=$start.Cash; CashUnavailable=$cashUnavailable
    OptionProceeds=$exerciseProceeds; Excess=$excess; Outstanding=$shares
    FY26=$fyRevenue; FY26Cloud=$fyCloud; FY26Self=$fySelf; Nov26Revenue=$nov26Revenue
    Q4AdjustedOp=$q4AdjustedOp; Q4Op=$q4Ebit; Q4DA=($q4IntAm+$q4Dep)
    QwakP1Cash=$qwakFinalCashInstallment; QwakOpeningAccrual=$qwakOpeningAccrual; QwakFutureExpense=$qwakFutureExpense
    OpenCapital=(Get-NetCapital $start); OpenNWC=(Get-WorkingCapital $start)
} | Format-List | Out-String -Width 160
'Historical simple ROIC, reported operating income less actual taxes paid over average operating capital'
$lastIC = $null
foreach ($h in $history) {
    $ic = $h.Equity - $h.Funds + $h.Revenue * $cashRatio
    $denom = $ic
    if ($null -ne $lastIC) { $denom = ($ic + $lastIC)/2 }
    '{0}: ending capital {1:F3}; denominator {2:F3}; ROIC {3:P2}' -f $h.Label,$ic,$denom,(($h.EBIT-$h.Taxes)/$denom)
    $lastIC = $ic
}
$ttmDenom = ($icSep + $priorSeptemberEquity - $priorSeptemberFunds + $priorSeptemberRevenue * $cashRatio) / 2
'TTM: average capital {0:F3}; book EBIT ROIC pre tax {1:P2}; ex-refund EBIT ROIC pre tax {2:P2}' -f $ttmDenom, ($ttmOperatingIncome / $ttmDenom), (($ttmOperatingIncome - $ttmRefunds) / $ttmDenom)
'September and November balance components'
foreach ($line in @('Cash','AR','OtherA','Contract','AP','OtherL','Deferred','PPE','LeaseAsset','LeaseLiab','Intangible','Goodwill')) {
    '{0} | {1:F3} | {2:F3}' -f $line,$sep[$line],$start[$line]
}

$shocks = [ordered]@{ Base=$r; Lower=($r - [decimal]'0.01'); Higher=($r + [decimal]'0.01'); ZeroDebt=$r; Freeze=$r }
$results = [ordered]@{}
foreach ($variant in $shocks.Keys) {
    $result = [ordered]@{}
    $leverage = $L
    if ($variant -eq 'ZeroDebt') { $leverage = [decimal]0 }
    foreach ($id in $outcomes.Keys) {
        $result[$id] = Get-Forecast $outcomes[$id] $shocks[$variant] $leverage ($variant -eq 'Freeze')
    }
    $result.D = Get-Transaction $result.A $shocks[$variant]
    $result.E = Get-Distress $shocks[$variant]
    $results[$variant] = $result
}
$base = $results.Base
foreach ($id in $outcomes.Keys) {
    "OUTCOME $id"
    Write-Table $base[$id].Rows @('Y','Cloud','Self','Revenue','Growth','Gross','RD','SM','GA','EBIT','Margin','Taxes','NI','SBC') @('Growth','Margin')
    $s = $outcomes[$id]
    $fy27AdjMargin = $s.Gross[0] - $s.RD[0] - $s.SM[0] - $s.GA[0] + $rdRefund[0] + $s.SBC[0]
    'Fiscal 2027 revenue: {0:F3}; approximate adjusted margin {1:P2}' -f $base[$id].Rows[0].CalendarRevenue,$fy27AdjMargin
    Write-Table $base[$id].Rows @('Y','DA','Capex','WC','Acq','GrowthSpend','Other','NIvest','OCF','PV','IsraelNol','StateNol')
    $bal = foreach ($row in $base[$id].Rows) {
        $o = $row.Balance
        [pscustomobject]@{
            Y=$row.Y; Cash=$o.Cash; AR=$o.AR; OtherA=$o.OtherA; Contract=$o.Contract; AP=$o.AP; OtherL=$o.OtherL
            Deferred=$o.Deferred; LeaseAsset=$o.LeaseAsset; LeaseLiab=$o.LeaseLiab
            PPE=$o.PPE; Intangible=$o.Intangible; Goodwill=$o.Goodwill; GrowthAsset=$o.GrowthAsset
            NetWC=(Get-WorkingCapital $o); IC=$row.Capital; Debt=$row.Debt; Equity=$row.BookEquity; Check=$row.Check
        }
    }
    Write-Table $bal @('Y','Cash','AR','OtherA','Contract','AP','OtherL','Deferred','LeaseAsset','LeaseLiab','PPE','Intangible','Goodwill','GrowthAsset','NetWC','IC','Debt','Equity','Check')
    $freezeRow = $base[$id].Rows[$preFadeYear-1]
    'Pre-fade: gross {0:P2}; EBIT {1:P2}; capex {2:P2}; D&A {3:P2}; NWC {4:P2}' -f
        ($freezeRow.Gross/$freezeRow.Revenue),$freezeRow.Margin,($freezeRow.Capex/$freezeRow.Revenue),
        ($freezeRow.DA/$freezeRow.Revenue),((Get-WorkingCapital $freezeRow.Balance)/$freezeRow.Revenue)
    $base[$id].GetEnumerator() | Where-Object { $_.Key -ne 'Rows' } | Sort-Object Key | Format-Table -AutoSize | Out-String -Width 150
}
'OUTCOME D'
Write-Table $base.D.Synergies @('Y','Saving','NetSaving','Integration')
$base.D.GetEnumerator() | Where-Object { $_.Key -ne 'Synergies' } | Sort-Object Key | Format-Table -AutoSize | Out-String -Width 150
'OUTCOME E'
'Proceeds {0:F3}; senior claims {1:F3}' -f $distress.Proceeds,$distress.SeniorClaims
$base.E.GetEnumerator() | Sort-Object Key | Format-Table -AutoSize | Out-String -Width 150
'ID | Probability | Base | Lower | Higher | ZeroDebt | Freeze'
[decimal]$weighted = 0
[decimal]$sum = 0
foreach ($id in @('A','B','C','D','E')) {
    $p = switch ($id) { D { $transaction.P }; E { $distress.P }; default { $outcomes[$id].P } }
    $weighted += $p * $base[$id].Price
    $sum += $p
    '{0} | {1:F2} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4}' -f $id,$p,$base[$id].Price,
        $results.Lower[$id].Price,$results.Higher[$id].Price,$results.ZeroDebt[$id].Price,$results.Freeze[$id].Price
}
if ($sum -ne [decimal]1) { throw 'Probability check failed.' }
'Probability-weighted value: {0:F6}' -f $weighted
