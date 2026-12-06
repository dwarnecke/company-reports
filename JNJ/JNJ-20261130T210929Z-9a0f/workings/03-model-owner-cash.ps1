param([switch]$Compact)

# Date-stamped primary inputs. USD billions except shares in billions and rates.
$valuationDate = [datetime]'2026-11-30'
$balanceDate = [datetime]'2026-09-27'
$spinDate = [datetime]'2027-06-30'
$treasury = [decimal]'0.0493'
$equityPremium = [decimal]'0.0441'
$shares = [decimal]'2.446310266'
$weights = [ordered]@{ A = [decimal]'0.50'; B = [decimal]'0.20'; C = [decimal]'0.20'; D = [decimal]'0.08'; E = [decimal]'0.02' }
$parentRecovery = [decimal]0
$q3 = @{
    Cash = [decimal]'16.910'; Marketable = [decimal]'.318'; Equity = [decimal]'81.529'
    Debt = [decimal]'44.651'; CurrentDebt = [decimal]'8.852'; CurrentLiabilities = [decimal]'55.457'
    Receivables = [decimal]'18.987'; Inventory = [decimal]'15.377'; Prepaid = [decimal]'4.759'
    PPE = [decimal]'24.104'; Intangibles = [decimal]'46.652'; Goodwill = [decimal]'48.474'
    TotalAssets = [decimal]'197.425'; DeferredTaxAssets = [decimal]'6.748'; OtherAssets = [decimal]'15.096'
    Talc = [decimal]'9.0'; Opioid = [decimal]'.9'
}
$currentLegacy = [decimal]'4.9'
$minCashAtBalance = [decimal]'5.0'
$trappedCash = [decimal]0
$buybacksToValuation = [decimal]'1.10'
$dividendPerShare = [decimal]'1.34'
$dividendBasicShares = [decimal]'2.407310266'
$cashRatio = [decimal]'.05'
$otherCurrentAssetRatio = [decimal]'.39'
$sbcRatio = [decimal]'.014'
$interestQ4 = [decimal]'.024'
$q4WorkingCapital = [decimal]'.20'
$q4Capex = [decimal]'1.90'
$q4Depreciation = [decimal]'.87'
$q4Amortization = [decimal]'1.27'
$q4OtherInvestment = [decimal]'.80'
$q4Tax = [decimal]'.175'
$q4DrugCosts = [decimal[]]@(.740,.190,.185)
$q4DeviceCosts = [decimal[]]@(.572,.336,.084)
$q4CorporateRate = [decimal]'.011'
$q4SeparationCost = [decimal]'.25'
$fy26ReportedSales = [decimal]'101.2'
$q4DrugSales = [decimal]'17.34'
$nineMonthDrug = [decimal]'48.567'
$nineMonthDevice = [decimal]'26.204'
$nineMonth = @{ Dar = [decimal]'12.410'; Trem = [decimal]'6.050'; Stel = [decimal]'2.112'
    New = [decimal]'7.636'; EP = [decimal]'4.509'; Orth = [decimal]'7.146' }
$q4Sales = @{ Dar = [decimal]'4.45'; Trem = [decimal]'2.50'; Stel = [decimal]'.60'
    New = [decimal]'2.90'; EP = [decimal]'1.57'; Orth = [decimal]'2.45' }
$ollinCash = [decimal]'2.20'
$sailCash = [decimal]'2.60'
$fireflyAndOtherCash = [decimal]'.70'
$separationExpense = [decimal[]]@(.65,.20,0,0,0,0,0,0,0,0)
$legacy = [decimal[]]@(4.4,2.5,2.1,1.0,.7,.4,0,0,0,0)
$taxRate = [decimal[]]@(.178,.180,.183,.185,.185,.185,.185,.185,.185,.185)
$corpRate = [decimal[]]@(.012,.012,.0115,.011,.0107,.0105,.0103,.0102,.0101,.010)
$preFadePeriod = 3

# All growth curves start at 2027 and the annual revenue inputs use 52-week
# equivalents. Cost tuples are gross margin, SG&A/revenue, R&D/revenue.
$drugRenewal = @{
    Dar = [decimal[]]@(.12,.085,.045,-.05,-.12,-.09,-.055,-.03,-.02,-.01)
    Trem = [decimal[]]@(.25,.18,.13,.085,.03,-.045,-.045,-.02,-.005,.01)
    New = [decimal[]]@(.17,.145,.125,.105,.085,.072,.06,.05,.042,.035)
    Other = [decimal[]]@(.05,.062,.069,.068,.062,.053,.046,.04,.035,.031)
    Gross = [decimal[]]@(.741,.744,.747,.744,.738,.737,.738,.740,.741,.742)
    SGA = [decimal[]]@(.188,.186,.184,.183,.183,.182,.182,.182,.181,.181)
    RD = [decimal[]]@(.185,.183,.182,.185,.185,.185,.184,.183,.182,.182)
}
$drugDisplacement = @{
    Dar = [decimal[]]@(.10,.05,-.025,-.25,-.28,-.19,-.10,-.055,-.025,-.01)
    Trem = [decimal[]]@(.21,.145,.105,.06,.01,-.09,-.075,-.035,-.015,.005)
    New = [decimal[]]@(.11,.09,.065,.05,.035,.035,.035,.03,.0275,.025)
    Other = [decimal[]]@(.04,.044,.044,.039,.04,.039,.036,.033,.030,.028)
    Gross = [decimal[]]@(.728,.725,.716,.694,.682,.680,.681,.684,.688,.690)
    SGA = [decimal[]]@(.190,.190,.192,.195,.200,.200,.197,.195,.193,.192)
    RD = [decimal[]]@(.188,.190,.193,.198,.200,.200,.197,.193,.190,.188)
}
$stelGrowth = [decimal[]]@(-.40,-.31,-.22,-.14,-.08,-.04,-.03,-.02,-.015,-.01)
$deviceRetention = @{
    EP = [decimal[]]@(.065,.070,.065,.057,.050,.045,.040,.035,.031,.028)
    Gross = [decimal[]]@(.572,.577,.581,.586,.588,.589,.590,.591,.591,.591)
    SGA = [decimal[]]@(.337,.337,.335,.331,.327,.324,.322,.321,.320,.320)
    RD = [decimal[]]@(.088,.090,.092,.093,.094,.095,.095,.095,.095,.095)
}
$deviceDisplacement = @{
    EP = [decimal[]]@(.025,-.025,-.055,-.04,-.017,.002,.012,.018,.020,.021)
    Gross = [decimal[]]@(.565,.555,.547,.540,.539,.539,.541,.543,.545,.548)
    SGA = [decimal[]]@(.342,.349,.351,.351,.349,.346,.343,.340,.339,.337)
    RD = [decimal[]]@(.091,.094,.097,.097,.094,.092,.090,.089,.089,.089)
}
$otherDevicesGrowth = [decimal[]]@(.045,.051,.052,.050,.048,.044,.040,.037,.034,.030)
$orthoGrowth = [decimal[]]@(.036,.035,.034,.032,.030,.029,.028,.027,.026,.025)
$depuy = @{
    Gross = [decimal]'.59'; SGA = [decimal]'.367'; RD = [decimal]'.073'
    Tax = [decimal]'.19'; CostOfDebt = [decimal]'.050'; G = [decimal]'.0225'
    Capex = [decimal]'.050'; DA = [decimal]'.052'; Other = [decimal]'.023'; WC = [decimal]'.030'
    BookPPE = [decimal]'2.20'; BookIntangibles = [decimal]'5.0'; BookOther = [decimal]'.50'
    BookWC = [decimal]'.35'; DebtTransfer = [decimal]'2.70'
}
# Explicit reinvestment ratios at P1, P3 and P10, with P2/P4-P9 interpolated.
$cases = [ordered]@{
    A = @{ Drug=$drugRenewal; Device=$deviceRetention; G=[decimal]'.025'; R=[decimal]'.1075'; DebtRate=[decimal]'.041'; OpeningRate=[decimal]'.027';
        Capex=[decimal[]]@(.055,.056,.055); DA=[decimal[]]@(.081,.076,.064);
        WC=[decimal[]]@(.025,.027,.030); Other=[decimal[]]@(.033,.043,.0675) }
    B = @{ Drug=$drugRenewal; Device=$deviceDisplacement; G=[decimal]'.024'; R=[decimal]0; DebtRate=[decimal]'.042'; OpeningRate=[decimal]'.028';
        Capex=[decimal[]]@(.055,.054,.051); DA=[decimal[]]@(.081,.075,.063);
        WC=[decimal[]]@(.026,.029,.033); Other=[decimal[]]@(.033,.044,.0735) }
    C = @{ Drug=$drugDisplacement; Device=$deviceRetention; G=[decimal]'.0225'; R=[decimal]'.1025'; DebtRate=[decimal]'.043'; OpeningRate=[decimal]'.029';
        Capex=[decimal[]]@(.055,.055,.052); DA=[decimal[]]@(.081,.074,.062);
        WC=[decimal[]]@(.026,.031,.036); Other=[decimal[]]@(.033,.038,.054) }
    D = @{ Drug=$drugDisplacement; Device=$deviceDisplacement; G=[decimal]'.020'; R=[decimal]0; DebtRate=[decimal]'.045'; OpeningRate=[decimal]'.030';
        Capex=[decimal[]]@(.055,.052,.048); DA=[decimal[]]@(.081,.073,.061);
        WC=[decimal[]]@(.027,.033,.039); Other=[decimal[]]@(.033,.036,.053) }
}
$ppeDepRate = [decimal[]]@(.033,.033,.033)
# FY23-FY25: equity, funded debt, cash and current investments, estimated
# needed cash, and recurring EBIT (before the mixed other line).
$historical = @(
    [decimal[]]@(68.774,29.332,22.927,4.25,21.207),
    [decimal[]]@(71.490,36.634,24.522,4.45,20.804),
    [decimal[]]@(81.544,47.933,20.102,4.70,25.287)
)
$intuitiveEBIT = [decimal]'2.9455'
$intuitiveEquity = [decimal]'17.9417'
$intuitiveCashAndInvestments = [decimal]'9.03'
$intuitiveMinCash = [decimal]'.50'
$intuitiveTax = [decimal]'.21'
$historicalCashTax = [decimal[]]@(6.714, 6.539)
$transitionTaxPaid = [decimal[]]@(2.0, 2.5)
$pretaxExTalc = [decimal[]]@(21.787, 25.581)

$ErrorActionPreference = 'Stop'
$known = [decimal]100 / ([decimal]'1.1' * [decimal]'1.1')
if ([decimal]::Round($known,4) -ne [decimal]'82.6446') { throw 'Decimal check failed' }
$r = $treasury + $equityPremium

function Get-FiscalEnd([int]$year) {
    $day = [datetime]::new($year, 12, 31)
    $weekday = [int]$day.DayOfWeek
    if ($weekday -gt 3) { return $day.AddDays(7 - $weekday) }
    return $day.AddDays(-$weekday)
}

function Get-Days([datetime]$from, [datetime]$to, [datetime]$start, [datetime]$end) {
    if ($from -lt $start) { $from = $start }
    if ($to -gt $end) { $to = $end }
    if ($to -le $from) { return [decimal]0 }
    return [decimal]($to - $from).Days
}

function Get-Ratio([decimal[]]$anchors, [int]$period) {
    if ($period -le 3) { return $anchors[0] + ($anchors[1] - $anchors[0]) * ($period - 1) / [decimal]2 }
    return $anchors[1] + ($anchors[2] - $anchors[1]) * ($period - 3) / [decimal]7
}

function Assert-Balance([decimal]$balance, [string]$name) {
    if ($balance -gt [decimal]'.00000001' -or $balance -lt [decimal]'-.00000001') {
        throw "$name does not balance: $balance"
    }
}

$latestGrossExcess = $q3.Cash + $q3.Marketable - $minCashAtBalance - $trappedCash
$legacyReserve = $q3.Talc + $q3.Opioid
$latestIC = $q3.Equity + $q3.Debt - $latestGrossExcess + $legacyReserve
$leverage = $q3.Debt / $latestIC
$latestOWC = $minCashAtBalance + $q3.Receivables + $q3.Inventory + $q3.Prepaid -
    ($q3.CurrentLiabilities - $q3.CurrentDebt - $currentLegacy)
$latestIntangibles = $q3.Intangibles + $q3.Goodwill
$latestOtherOperating = $latestIC - $latestOWC - $q3.PPE - $latestIntangibles
$noncurrentOperatingLiabilities = $q3.TotalAssets - $q3.Equity - $q3.CurrentLiabilities -
    ($q3.Debt - $q3.CurrentDebt) - ($legacyReserve - $currentLegacy)
Assert-Balance ($latestOtherOperating - ($q3.DeferredTaxAssets + $q3.OtherAssets - $noncurrentOperatingLiabilities)) 'Q3 operating recast'
$f2026end = Get-FiscalEnd 2026
$q4Days = [decimal]($f2026end - $balanceDate).Days
$pastQ4Fraction = [decimal]($valuationDate - $balanceDate).Days / $q4Days
$futureQ4Fraction = 1 - $pastQ4Fraction
$q4Total = $fy26ReportedSales - $nineMonthDrug - $nineMonthDevice
$q4DeviceSales = $q4Total - $q4DrugSales
$q4EBIT = $q4DrugSales * ($q4DrugCosts[0] - $q4DrugCosts[1] - $q4DrugCosts[2]) +
    $q4DeviceSales * ($q4DeviceCosts[0] - $q4DeviceCosts[1] - $q4DeviceCosts[2]) -
    $q4CorporateRate * $q4Total - $q4SeparationCost
$q4NI = ($q4EBIT - $q3.Debt * $interestQ4 * $q4Days / [decimal]365) * (1 - $q4Tax)
$pastFCFE = ($q4NI + $q4Depreciation + $q4Amortization - $q4Capex - $q4WorkingCapital -
    $q4OtherInvestment) * $pastQ4Fraction
$dividend = $dividendPerShare * $dividendBasicShares
$excessAssets = $latestGrossExcess + $pastFCFE - $buybacksToValuation - $dividend
$openOWC = $latestOWC + $q4WorkingCapital * $pastQ4Fraction
$openPPE = $q3.PPE + ($q4Capex - $q4Depreciation) * $pastQ4Fraction
$openIntangibles = $latestIntangibles + ($q4OtherInvestment - $q4Amortization) * $pastQ4Fraction
$openIC = $openOWC + $openPPE + $openIntangibles + $latestOtherOperating
$openOperatingEquity = $openIC - $q3.Debt
$spinIC = $depuy.BookPPE + $depuy.BookIntangibles + $depuy.BookOther + $depuy.BookWC

function Get-RevenueWindows($scenario) {
    $fiscal = @{}
    $q4Sales['DrugOther'] = $q4DrugSales - $q4Sales.Dar - $q4Sales.Trem - $q4Sales.Stel - $q4Sales.New
    $q4Sales['DeviceOther'] = $q4DeviceSales - $q4Sales.EP - $q4Sales.Orth
    $nineMonth['DrugOther'] = $nineMonthDrug - $nineMonth.Dar - $nineMonth.Trem - $nineMonth.Stel - $nineMonth.New
    $nineMonth['DeviceOther'] = $nineMonthDevice - $nineMonth.EP - $nineMonth.Orth
    $keys = @('Dar','Trem','Stel','New','DrugOther','EP','DeviceOther','Orth')
    $prior = @{}
    foreach ($key in $keys) { $prior[$key] = ($q4Sales[$key] + $nineMonth[$key]) * [decimal]52 / [decimal]53 }
    for ($year = 2027; $year -le 2036; $year++) {
        $i = $year - 2027
        $growth = @{
            Dar=$scenario.Drug.Dar[$i]; Trem=$scenario.Drug.Trem[$i]; Stel=$stelGrowth[$i]
            New=$scenario.Drug.New[$i]; DrugOther=$scenario.Drug.Other[$i]; EP=$scenario.Device.EP[$i]
            DeviceOther=$otherDevicesGrowth[$i]; Orth=$orthoGrowth[$i]
        }
        $next = @{}
        foreach ($key in $keys) { $next[$key] = $prior[$key] * (1 + $growth[$key]) }
        $fiscal[$year] = $next
        $prior = $next
    }
    for ($p = 1; $p -le 10; $p++) {
        $start = $valuationDate.AddYears($p-1)
        $end = $valuationDate.AddYears($p)
        $year = 2026 + $p
        $amounts = @{}
        foreach ($key in $keys) { $amounts[$key] = [decimal]0 }
        $standalone = [decimal]0
        if ($p -eq 1) {
            foreach ($key in $keys) { $amounts[$key] = $q4Sales[$key] * $futureQ4Fraction }
        }
        foreach ($fy in @(($year-1), $year)) {
            if ($fy -lt 2027) { continue }
            $fyStart = Get-FiscalEnd ($fy-1)
            $fyEnd = Get-FiscalEnd $fy
            $factor = (Get-Days $start $end $fyStart $fyEnd) / [decimal]364
            foreach ($key in $keys) {
                if ($key -ne 'Orth') { $amounts[$key] += $fiscal[$fy][$key] * $factor }
            }
            $orthoBefore = Get-Days $start $end $fyStart $spinDate
            $daysInFiscal = Get-Days $start $end $fyStart $fyEnd
            if ($orthoBefore -gt $daysInFiscal) { $orthoBefore = $daysInFiscal }
            $amounts.Orth += $fiscal[$fy].Orth * $orthoBefore / [decimal]364
            $standalone += $fiscal[$fy].Orth * ($daysInFiscal - $orthoBefore) / [decimal]364
        }
        $amounts['SpinSales'] = $standalone
        $amounts['SpinRunRate'] = $fiscal[$year].Orth
        [pscustomobject]$amounts
    }
}

function Get-Model([string]$id, [decimal]$rate, [string]$variant) {
    $s = $cases[$id]
    $debtShare = $leverage
    if ($variant -eq 'NoBorrow') { $debtShare = [decimal]0 }
    $return = $s.R
    if ($return -eq 0) { $return = $rate }
    $revRows = @(Get-RevenueWindows $s)
    $factor = [decimal]1
    $ownDF = [decimal]0
    $legalDF = [decimal]0
    $spinDF = [decimal]0
    $owc = $openOWC
    $ppe = $openPPE
    $intangible = $openIntangibles
    $otherOp = $latestOtherOperating
    $debt = $q3.Debt
    $equity = $openOperatingEquity
    $spinDebt = $depuy.DebtTransfer
    $spinWC = $depuy.BookWC
    $priorRevenue = $fy26ReportedSales
    $rows = @(for ($p = 1; $p -le 10; $p++) {
        $i = $p-1
        $rv = $revRows[$i]
        $drug = $rv.Dar + $rv.Trem + $rv.Stel + $rv.New + $rv.DrugOther
        $devices = $rv.EP + $rv.DeviceOther + $rv.Orth
        $sales = $drug + $devices
        $drugGross = $drug * $s.Drug.Gross[$i]
        $drugSGA = $drug * $s.Drug.SGA[$i]
        $drugRD = $drug * $s.Drug.RD[$i]
        $deviceGross = $devices * $s.Device.Gross[$i]
        $deviceSGA = $devices * $s.Device.SGA[$i]
        $deviceRD = $devices * $s.Device.RD[$i]
        $corporate = $sales * $corpRate[$i] + $separationExpense[$i]
        if ($p -eq 1) {
            $stubDrug = $q4DrugSales * $futureQ4Fraction
            $stubDevices = $q4DeviceSales * $futureQ4Fraction
            $drugGross += $stubDrug * ($q4DrugCosts[0]-$s.Drug.Gross[$i])
            $drugSGA += $stubDrug * ($q4DrugCosts[1]-$s.Drug.SGA[$i])
            $drugRD += $stubDrug * ($q4DrugCosts[2]-$s.Drug.RD[$i])
            $deviceGross += $stubDevices * ($q4DeviceCosts[0]-$s.Device.Gross[$i])
            $deviceSGA += $stubDevices * ($q4DeviceCosts[1]-$s.Device.SGA[$i])
            $deviceRD += $stubDevices * ($q4DeviceCosts[2]-$s.Device.RD[$i])
            $corporate += $q4SeparationCost * $futureQ4Fraction
        }
        # SBC is an expense within the cost rates. Show the modeled portion once.
        $sbc = $sbcRatio * $sales
        $sellingExSBC = $drugSGA + $deviceSGA - $sbc
        $ebit = $drugGross + $deviceGross - $sellingExSBC - $sbc - $drugRD - $deviceRD - $corporate
        $capex = $sales * (Get-Ratio $s.Capex $p)
        $depreciation = $sales * (Get-Ratio $ppeDepRate $p)
        $da = $sales * (Get-Ratio $s.DA $p)
        $wcRatio = Get-Ratio $s.WC $p
        $other = $sales * (Get-Ratio $s.Other $p)
        $dealCash = [decimal]0
        $wcTransfer = [decimal]0
        $ppeTransfer = [decimal]0
        $intangTransfer = [decimal]0
        $otherTransfer = [decimal]0
        $debtTransfer = [decimal]0
        $tax = $taxRate[$i]
        if ($p -eq 1) {
            $stubSales = $q4Total * $futureQ4Fraction
            $capex += $q4Capex * $futureQ4Fraction - $stubSales * (Get-Ratio $s.Capex $p)
            $depreciation += $q4Depreciation * $futureQ4Fraction - $stubSales * (Get-Ratio $ppeDepRate $p)
            $da += ($q4Depreciation + $q4Amortization) * $futureQ4Fraction - $stubSales * (Get-Ratio $s.DA $p)
            $other += $q4OtherInvestment * $futureQ4Fraction - $stubSales * (Get-Ratio $s.Other $p)
            $dealCash = $ollinCash + $sailCash + $fireflyAndOtherCash
            $wcTransfer = $depuy.BookWC
            $ppeTransfer = $depuy.BookPPE
            $intangTransfer = $depuy.BookIntangibles
            $otherTransfer = $depuy.BookOther
            $debtTransfer = $depuy.DebtTransfer
        }
        if ($variant -eq 'Freeze' -and $p -gt $preFadePeriod) {
            $ebit = $sales * $frozenMargin
            $capex = $sales * $frozenCapex
            $da = $sales * $frozenDA
            $depreciation = $sales * $frozenDepreciation
            $wcRatio = $frozenWC
        }
        $stableRunRate = $sales - $rv.Orth
        $closeOWC = $stableRunRate * $wcRatio
        $wcUse = $closeOWC - $owc + $wcTransfer
        $effectiveDebtRate = $s.OpeningRate + ($s.DebtRate - $s.OpeningRate) * $i / [decimal]9
        $interest = $debt * $effectiveDebtRate
        if ($p -eq 1) {
            $stubDays = [decimal]($f2026end - $valuationDate).Days
            $daysAfterSpin = [decimal]($valuationDate.AddYears(1) - $spinDate).Days
            $interest += $debt * ($interestQ4 - $effectiveDebtRate) * $stubDays / [decimal]365
            $interest -= $debtTransfer * $effectiveDebtRate * $daysAfterSpin / [decimal]365
        }
        $taxExpense = ($ebit - $interest) * $tax
        $ni = $ebit - $interest - $taxExpense
        $netInvest = $capex - $da + $wcUse + $other + $dealCash
        $borrowing = $debtShare * $netInvest
        $fcfe = $ni - $netInvest + $borrowing
        $owc = $closeOWC
        $ppe += $capex - $depreciation - $ppeTransfer
        $intangible += $other + $dealCash - ($da - $depreciation) - $intangTransfer
        $otherOp -= $otherTransfer
        $debt += $borrowing - $debtTransfer
        $equity += $ni - $fcfe - ($wcTransfer + $ppeTransfer + $intangTransfer + $otherTransfer - $debtTransfer)
        $capital = $owc + $ppe + $intangible + $otherOp
        $minCash = $stableRunRate * $cashRatio
        $currentAssets = $stableRunRate * $otherCurrentAssetRatio
        $currentLiabilities = $minCash + $currentAssets - $owc
        Assert-Balance ($capital - $debt - $equity) "$id year $p"
        if ($p -eq $preFadePeriod) {
            $frozenMargin = $ebit / $sales
            $frozenCapex = $capex / $sales
            $frozenDA = $da / $sales
            $frozenDepreciation = $depreciation / $sales
            $frozenWC = $wcRatio
        }
        $factor *= (1 + $rate)
        $ownDF += $fcfe / $factor
        $legalDF += $legacy[$i] / $factor

        $spinSales = $rv.SpinSales
        $spinEBIT = $spinSales * ($depuy.Gross - $depuy.SGA - $depuy.RD)
        $spinInterest = $spinDebt * $depuy.CostOfDebt
        if ($p -eq 1) { $spinInterest *= [decimal]($valuationDate.AddYears(1) - $spinDate).Days / [decimal]365 }
        $spinNextWC = $rv.SpinRunRate * $depuy.WC
        $spinInvest = $spinSales * ($depuy.Capex - $depuy.DA + $depuy.Other) + $spinNextWC - $spinWC
        $spinWC = $spinNextWC
        $spinBorrow = $debtShare * $spinInvest
        $spinFCFE = ($spinEBIT - $spinInterest) * (1 - $depuy.Tax) - $spinInvest + $spinBorrow
        $spinDebt += $spinBorrow
        $spinDF += $spinFCFE / $factor
        $growth = $sales / $priorRevenue - 1
        $priorRevenue = $sales
        [pscustomobject]@{
            P=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Dar=$rv.Dar; Trem=$rv.Trem; Stel=$rv.Stel
            New=$rv.New; DrugOther=$rv.DrugOther; EP=$rv.EP; OtherDevices=$rv.DeviceOther; Orth=$rv.Orth
            Drug=$drug; Devices=$devices; Sales=$sales; Growth=$growth
            DrugGross=$drugGross; DrugSGA=$drugSGA; DrugRD=$drugRD; DeviceGross=$deviceGross
            DeviceSGA=$deviceSGA; DeviceRD=$deviceRD; Corporate=$corporate; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$taxExpense; NI=$ni; SBC=$sbc; DA=$da; Capex=$capex; WCUse=$wcUse
            Other=$other; DealCash=$dealCash; NetInvest=$netInvest; Borrow=$borrowing; FCFE=$fcfe
            Legacy=$legacy[$i]; PVAfterLegacy=($fcfe-$legacy[$i])/$factor; SpinSales=$spinSales; SpinFCFE=$spinFCFE
            OpCash=$minCash; OpCurrentAssets=$currentAssets; OpCurrentLiabilities=$currentLiabilities
            OWC=$owc; PPE=$ppe; Intangibles=$intangible; OtherOp=$otherOp; Capital=$capital; Debt=$debt; Equity=$equity
        }
    })
    $last = $rows[-1]
    $sales11 = $last.Sales * (1 + $s.G)
    $ebit11 = $sales11 * $last.Margin
    $nopat11 = $ebit11 * (1 - $taxRate[-1])
    $ni11 = ($ebit11 - $last.Debt * $s.DebtRate) * (1 - $taxRate[-1])
    $investment11 = $s.G / $return * $nopat11
    $borrow11 = $debtShare * $investment11
    $fcfe11 = $ni11 - $investment11 + $borrow11
    $terminal = $fcfe11 / ($rate - $s.G)
    $pvTerminal = $terminal / $factor
    $spinEbit11 = $last.SpinSales * (1 + $depuy.G) * ($depuy.Gross - $depuy.SGA - $depuy.RD)
    $spinNI11 = ($spinEbit11 - $spinDebt * $depuy.CostOfDebt) * (1 - $depuy.Tax)
    $spinInvest11 = $depuy.G / $rate * $spinEbit11 * (1 - $depuy.Tax)
    $spinTerminal = ($spinNI11 - $spinInvest11 + $debtShare * $spinInvest11) / ($rate - $depuy.G)
    $spinPV = $spinDF + $spinTerminal / $factor
    $equityValue = $ownDF - $legalDF + $pvTerminal + $spinPV + $excessAssets
    $raw = $equityValue / $shares
    $value = $raw
    if ($value -lt 0) { $value = [decimal]0 }
    if ($last.Growth -gt $s.G + [decimal]'.02' -or $last.Growth -lt $s.G - [decimal]'.02') {
        throw "$id terminal growth is not converged"
    }
    [pscustomobject]@{
        Rows=$rows; ID=$id; Variant=$variant; Rate=$rate; G=$s.G; R=$return; Reinvestment=$s.G/$return
        Sales11=$sales11; EBIT11=$ebit11; NOPAT11=$nopat11; NI11=$ni11; Invest11=$investment11
        Borrow11=$borrow11; FCFE11=$fcfe11; Terminal=$terminal; PVTerminal=$pvTerminal; PVFCFE=$ownDF; PVLegal=$legalDF
        SpinAnnualPV=$spinDF; SpinTV=$spinTerminal; SpinPV=$spinPV; EquityValue=$equityValue; Raw=$raw; Value=$value
    }
}

$historyIC = @($historical | ForEach-Object { $_[0] + $_[1] - $_[2] + $_[3] })
$roic24 = $historical[1][4] * (1 - $taxRate[-1]) / (($historyIC[0] + $historyIC[1]) / [decimal]2)
$roic25 = $historical[2][4] * (1 - $taxRate[-1]) / (($historyIC[1] + $historyIC[2]) / [decimal]2)
$peerROIC = $intuitiveEBIT * (1 - $intuitiveTax) / ($intuitiveEquity - $intuitiveCashAndInvestments + $intuitiveMinCash)
$constantOutput = [pscustomobject]@{
    R=$r; Shares=$shares; Leverage=$leverage; ExcessAssets=$excessAssets; LatestCapital=$latestIC
    LatestExcess=$latestGrossExcess; CutoffCashGeneration=$pastFCFE; ExDividend=$dividend
    OpeningOWC=$openOWC; OpeningPPE=$openPPE; OpeningIntangibles=$openIntangibles; OtherOperating=$latestOtherOperating
    OpeningCapital=$openIC; OpeningEquity=$openOperatingEquity; SpinBookCapital=$spinIC
    Q4Sales=$q4Total; Q4EBIT=$q4EBIT; Q4NI=$q4NI; Q4Days=$q4Days; RemainingQ4=$futureQ4Fraction
    ROIC24=$roic24; ROIC25=$roic25; IntuitiveROIC=$peerROIC
    CashTax24=($historicalCashTax[0]-$transitionTaxPaid[0])/$pretaxExTalc[0]
    CashTax25=($historicalCashTax[1]-$transitionTaxPaid[1])/$pretaxExTalc[1]
}
$constantOutput | ConvertTo-Json -Compress
$weighted = $weights.E * $parentRecovery
foreach ($id in $cases.Keys) {
    $base = Get-Model $id $r 'Base'
    $low = Get-Model $id ($r - [decimal]'.01') 'LowRate'
    $high = Get-Model $id ($r + [decimal]'.01') 'HighRate'
    $noBorrow = Get-Model $id $r 'NoBorrow'
    $freeze = Get-Model $id $r 'Freeze'
    $weighted += $weights[$id] * $base.Value
    $base | Select-Object * -ExcludeProperty Rows | ConvertTo-Json -Compress
    [pscustomobject]@{ ID=$id; Low=$low.Value; High=$high.Value; NoBorrow=$noBorrow.Value; Freeze=$freeze.Value } |
        ConvertTo-Json -Compress
    if (-not $Compact) { $base.Rows | ForEach-Object { $_ | ConvertTo-Json -Compress } }
}
[pscustomobject]@{ ID='E'; Raw=$parentRecovery; Value=$parentRecovery; WeightedValue=$weighted } | ConvertTo-Json -Compress
