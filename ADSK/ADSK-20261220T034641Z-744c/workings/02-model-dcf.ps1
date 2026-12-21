$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Market inputs and research outcomes. Monetary inputs are USD millions.
$valuationDate = [datetime]'2026-12-19'
$treasury10 = [decimal]0.0498
$impliedEquityPremium = [decimal]0.0462
$rate = $treasury10 + $impliedEquityPremium
$longGrowth = 0.030
$moatReturn = 0.160
$shares = 209.0
$taxRate = 0.24
$taxAssetUse = @(55, 45, 35, 25, 15, 5, 0, 0, 0, 0)

# FY27 Q3 guidance and October 31 published inputs. AEC, AutoCAD, MFG, Media/other, MaintainX.
$fy27Revenue9M = @(3104, 1533, 1163, 311, 29)
$fy26Q4Revenue = 1957.0
$q4Revenue = 2227.5
$q4FamilyMix = @(0.512, 0.230, 0.196, 0.045, 0.017)
$fy28Q4SalesWeight = 0.265
$fy27Ebit9M = 1691.0
$fy27EbitMarginGuide = 0.27
$fy27FcfGuide = 2737.5
$fy27OperatingCash9M = 1986.0
$fy27Capex9M = 44.0
$fy27CapexGuide = 70.0
$openingCashGenerationShareOfQ4 = 0.45
$repurchases9M = 1251.0
$repurchases6M = 901.0
$preValuationOtherInvestmentAndSettlements = 20.0
$strategicSaleProceeds = 286.0
$q4NetStrategicGainPerShare = 0.12
$strategicInvestmentRecovery = 0.70
$cashAndSecurities = 1901.0
$cashReserve = 550.0
$unavailableCash = 100.0
$strategicCarrying = 392.0
$reportedAssets = 14539.0
$reportedEquity = 3819.0
$debtCarrying = 4469.0
$bookAssets = @{ AR=939.0; Commission=794.0; Cloud=185.0; OtherWC=0.0; PPE=127.0; Intangibles=957.0; Goodwill=7445.0; LeaseROU=152.0; TaxAsset=789.0 }
$bookLiabilities = @{ Deferred=4231.0; PayComp=928.0; Lease=234.0 }
$otherPairedOperatingBalances = 795.0
$announcedNonCashTaxReserveRelease = 163.0
$preValuationOperatingChanges = @{ AR=145.0; Commission=0.0; Cloud=0.0; OtherWC=0.0; PPE=2.0; Intangibles=-15.0; Goodwill=0.0; LeaseROU=0.0; TaxAsset=-8.0; Deferred=225.0; PayComp=0.0; Lease=0.0 }
$openingNotes = @(
    @{ Amount=1000.0; Coupon=0.0430; Maturity=1 },
    @{ Amount=500.0; Coupon=0.0350; Maturity=1 },
    @{ Amount=500.0; Coupon=0.0505; Maturity=3 },
    @{ Amount=500.0; Coupon=0.0285; Maturity=4 },
    @{ Amount=1000.0; Coupon=0.0240; Maturity=5 },
    @{ Amount=500.0; Coupon=0.0565; Maturity=7 },
    @{ Amount=500.0; Coupon=0.0530; Maturity=9 }
)

# Industry levels versus uninterrupted trend by year. Cycle transmission is the exposed fraction.
$constructionIndex = @(1.00, .84, .675, .79, .90, .97, 1.00, 1.00, 1.00, 1.00)
$industrialIndex = @(1.00, .90, .798, .91, .98, 1.00, 1.00, 1.00, 1.00, 1.00)
$constructionSensitivity = @(.33, .15, .00, .00, .09)
$industrialSensitivity = @(.00, .11, .48, .20, .13)
$directCostBeforePurchasedAmort = @(.078, .047, .095, .115, .20)
$q4VariableGrossMarginCosts = .081
$q4SalesExpenseRate = .319
$q4ResearchExpenseRate = .226
$q4IntangibleAmortRate = .022
$q4OtherExit = 10.0
$expenseAnchorYears = @(1, 3, 5, 8, 10)
$volumeAnchorYears = @(1, 2, 5, 8, 10)
$commonCompensationRate = .115
$otherWCRate = .0
$ppeDepOpeningRate = .29
$ppeDepNewRate = .12
$intangibleAmortOpeningRate = .20
$intangibleAmortNewRate = .10
$leaseBalanceChangeRate = .0

# Scenario vectors are in year order of the indicated anchor vectors above.
$cases = [ordered]@{
 A = @{
    Name='Design-led expansion'; Weight=.55; Prior5=12000; Prior10=16500; HasMoat=$true; Refi=.056
    Volume=@(@(.100,.078,.071,.047,.025),@(.058,.035,.031,.023,.011),@(.095,.073,.058,.043,.025),@(.040,.038,.034,.027,.017),@(.46,.27,.18,.12,.075))
    Yield=@(@(.025,.023,.022,.017,.013),@(.037,.027,.025,.022,.017),@(.022,.021,.020,.016,.013),@(.019,.017,.016,.014,.013),@(.025,.022,.020,.015,.012))
    Sales=@(.309,.303,.293,.279,.286); RD=@(.222,.218,.211,.198,.201); GA=@(.090,.086,.081,.074,.075); CloudCost=@(.001,.005,.005,.005,.006)
    Exit=@(.003,.007,.002,.001,.001); SBC=@(.084,.083,.080,.076,.076); Capex=@(.0085,.009,.0095,.0095,.0095); BoughtIntangibles=@(.009,.009,.009,.009,.009)
    AR=@(.130,.139,.131,.128,.128); Deferred=@(.520,.484,.492,.484,.475); Commission=@(.089,.089,.083,.077,.076); CloudAsset=@(.021,.023,.024,.024,.024)
 }
 B = @{
    Name='Lifecycle platform adoption'; Weight=.20; Prior5=14500; Prior10=23000; HasMoat=$true; Refi=.055
    Volume=@(@(.115,.125,.116,.085,.031),@(.062,.048,.037,.025,.012),@(.110,.126,.109,.073,.028),@(.050,.050,.055,.038,.019),@(.55,.56,.36,.225,.065))
    Yield=@(@(.029,.032,.030,.024,.014),@(.038,.032,.025,.022,.018),@(.025,.033,.030,.024,.014),@(.020,.020,.018,.015,.013),@(.030,.035,.028,.019,.015))
    Sales=@(.313,.310,.289,.248,.258); RD=@(.229,.232,.215,.200,.205); GA=@(.090,.086,.081,.071,.073); CloudCost=@(.003,.010,.013,.012,.014)
    Exit=@(.003,.007,.002,.001,.001); SBC=@(.085,.085,.081,.076,.076); Capex=@(.009,.011,.012,.0115,.0115); BoughtIntangibles=@(.010,.012,.012,.010,.010)
    AR=@(.130,.140,.135,.132,.130); Deferred=@(.519,.470,.473,.450,.438); Commission=@(.090,.093,.085,.078,.075); CloudAsset=@(.022,.026,.029,.029,.028)
 }
 C = @{
    Name='Open workflow displacement'; Weight=.15; Prior5=9400; Prior10=10700; HasMoat=$false; Refi=.065
    Volume=@(@(.082,.031,.030,.024,.021),@(.042,-.018,-.032,-.019,-.008),@(.072,.026,.024,.024,.020),@(.035,.025,.025,.021,.019),@(.39,.22,.15,.10,.064))
    Yield=@(@(.022,-.002,-.003,.000,.009),@(.032,-.010,-.012,.001,.009),@(.018,.004,.003,.007,.010),@(.015,.013,.013,.012,.012),@(.020,.016,.015,.014,.013))
    Sales=@(.312,.339,.330,.319,.317); RD=@(.224,.234,.229,.223,.222); GA=@(.092,.096,.092,.087,.086); CloudCost=@(.002,.008,.008,.007,.008)
    Exit=@(.004,.017,.006,.002,.002); SBC=@(.085,.087,.084,.082,.081); Capex=@(.0085,.009,.009,.008,.008); BoughtIntangibles=@(.007,.007,.006,.006,.006)
    AR=@(.132,.153,.144,.135,.134); Deferred=@(.515,.455,.457,.445,.438); Commission=@(.089,.093,.087,.079,.077); CloudAsset=@(.021,.024,.024,.023,.023)
 }
 D = @{
    Name='Automation seat compression'; Weight=.09; Prior5=10700; Prior10=12800; HasMoat=$true; Refi=.061
    Volume=@(@(.092,.043,.034,.026,.022),@(.046,.009,-.007,-.004,.002),@(.083,.045,.044,.033,.023),@(.040,.036,.029,.024,.020),@(.43,.26,.19,.13,.075))
    Yield=@(@(.023,.020,.017,.015,.014),@(.034,.020,.019,.017,.016),@(.022,.023,.020,.018,.015),@(.017,.018,.015,.014,.012),@(.020,.020,.019,.016,.014))
    Sales=@(.312,.320,.308,.300,.300); RD=@(.228,.237,.231,.220,.223); GA=@(.090,.090,.086,.082,.083); CloudCost=@(.004,.015,.019,.017,.019)
    Exit=@(.003,.012,.005,.002,.002); SBC=@(.086,.086,.082,.080,.080); Capex=@(.009,.011,.011,.010,.010); BoughtIntangibles=@(.009,.009,.008,.008,.008)
    AR=@(.132,.144,.137,.133,.131); Deferred=@(.517,.472,.468,.455,.446); Commission=@(.089,.088,.082,.075,.072); CloudAsset=@(.022,.027,.030,.029,.029)
 }
}

# Distress recovery. Amounts in USD millions, as of the resolution at the end of year three.
$distressWeight = .01
$distressYear = 3
$distressRevenue = 6000.0
$distressEbitMargin = .08
$distressCashConversion = .90
$distressRecoveryGrowth = .01
$distressLiquidationGross = @(450, 570, 125, 1250, 100)
$distressClaims = @(4500, 350, 275)
$bentleyEBIT = 362.621
$bentleyEquity = @(1041.120, 1189.492)
$bentleyDebt = @(1388.088, 1248.912)
$bentleyCash = @(64.009, 123.278)
$adskBenchmarkDebt = @(2300, 2500)
$adskBenchmarkEquity = @(1855, 3045)
$adskBenchmarkEBIT = @(1128, 1578)

function Get-Sum($values) {
    ($values | Measure-Object -Sum).Sum
}

function Get-AnchoredValue($years, $values, $year) {
    for ($index = 1; $index -lt $years.Count; $index++) {
        if ($year -le $years[$index]) {
            $fraction = ($year - $years[$index - 1]) / ($years[$index] - $years[$index - 1])
            return $values[$index - 1] + $fraction * ($values[$index] - $values[$index - 1])
        }
    }
    $values[-1]
}

function Assert-Close($actual, $expected, $label) {
    if ([math]::Abs($actual - $expected) -gt 0.000001) {
        throw "$label did not reconcile: $actual vs $expected"
    }
}

$openingDebt = Get-Sum ($openingNotes | ForEach-Object { $_.Amount })
$latestInvestedCapital = $reportedEquity + $debtCarrying - ($cashAndSecurities - $cashReserve) - $strategicCarrying
$debtShare = $openingDebt / $latestInvestedCapital
$fy27Revenue = (Get-Sum $fy27Revenue9M) + $q4Revenue
$q4Ebit = $fy27Revenue * $fy27EbitMarginGuide - $fy27Ebit9M
$elapsedDays = ($valuationDate - [datetime]'2026-10-31').Days
$q4Days = ([datetime]'2027-01-31' - [datetime]'2026-10-31').Days
$elapsedQ4 = $elapsedDays / $q4Days
$remainingQ4 = 1 - $elapsedQ4
$priorAnniversaryRevenue = $fy26Q4Revenue * $remainingQ4 + (Get-Sum $fy27Revenue9M) + $q4Revenue * $elapsedQ4
$q4Fcf = $fy27FcfGuide - ($fy27OperatingCash9M - $fy27Capex9M)
$preValuationFcf = $openingCashGenerationShareOfQ4 * $q4Fcf
$preValuationRepurchases = ($repurchases9M - $repurchases6M) * $elapsedQ4
$strategicSaleGainProxy = $q4NetStrategicGainPerShare * $shares
$saleTaxReserve = $strategicSaleGainProxy * $taxRate
$strategicSoldCarryingProxy = $strategicSaleProceeds - $strategicSaleGainProxy
$remainingInvestmentsValue = ($strategicCarrying - $strategicSoldCarryingProxy) * $strategicInvestmentRecovery
$valuationCash = $cashAndSecurities + $strategicSaleProceeds - $saleTaxReserve + $preValuationFcf - $preValuationRepurchases - $preValuationOtherInvestmentAndSettlements
$excessAssets = $valuationCash - $cashReserve - $unavailableCash + $remainingInvestmentsValue
$bookOpAssets = $cashReserve + (Get-Sum $bookAssets.Values) + $otherPairedOperatingBalances
$bookOpLiabilities = (Get-Sum $bookLiabilities.Values) + $otherPairedOperatingBalances
Assert-Close $bookOpAssets ($reportedAssets - ($cashAndSecurities - $cashReserve) - $strategicCarrying - 63) 'October operating assets, net of paired deferred tax liability'
Assert-Close ($bookOpAssets - $bookOpLiabilities) $latestInvestedCapital 'October invested capital'

$startAssets = $bookAssets.Clone()
$startLiabilities = $bookLiabilities.Clone()
foreach ($name in @($startAssets.Keys)) { $startAssets[$name] += $preValuationOperatingChanges[$name] }
foreach ($name in @($startLiabilities.Keys)) { $startLiabilities[$name] += $preValuationOperatingChanges[$name] }
$startCapital = $cashReserve + (Get-Sum $startAssets.Values) - (Get-Sum $startLiabilities.Values) + $announcedNonCashTaxReserveRelease
$startEquity = $startCapital - $openingDebt

function Get-Forecast($case) {
    $fy27 = for ($i=0; $i -lt 5; $i++) { $fy27Revenue9M[$i] + $q4Revenue * $q4FamilyMix[$i] }
    $lastUnstressed = @($fy27)
    $lastRevenue = $priorAnniversaryRevenue
    for ($year=1; $year -le 10; $year++) {
        $families = [double[]]::new(5)
        $volume = [double[]]::new(5)
        $yieldGrowth = [double[]]::new(5)
        $macroFactors = [double[]]::new(5)
        for ($i=0; $i -lt 5; $i++) {
            $volume[$i] = Get-AnchoredValue $volumeAnchorYears $case.Volume[$i] $year
            $yieldGrowth[$i] = Get-AnchoredValue $volumeAnchorYears $case.Yield[$i] $year
            $lastUnstressed[$i] *= (1 + $volume[$i]) * (1 + $yieldGrowth[$i])
            $macroFactors[$i] = 1 + $constructionSensitivity[$i] * ($constructionIndex[$year - 1] - 1) + $industrialSensitivity[$i] * ($industrialIndex[$year - 1] - 1)
            $families[$i] = $lastUnstressed[$i] * $macroFactors[$i]
        }
        if ($year -eq 1) {
            $fy28Included = 1 - $fy28Q4SalesWeight * $remainingQ4
            $currentFiscalWeight = (Get-Sum $families) * $fy28Included
            $q4Stub = $q4Revenue * $remainingQ4
            for ($i=0; $i -lt 5; $i++) { $families[$i] = $families[$i] * $fy28Included + $q4Stub * $q4FamilyMix[$i] }
        } else {
            $q4Stub = 0.0
            # Keep the anniversary-year mix comparable with the FY28 stub construction.
            $fy28Included = 1 - $fy28Q4SalesWeight * $remainingQ4
            for ($i=0; $i -lt 5; $i++) { $families[$i] = $families[$i] * $fy28Included + $priorFYTail[$i] }
            $currentFiscalWeight = Get-Sum $families
        }
        $priorFYTail = for ($i=0; $i -lt 5; $i++) { $lastUnstressed[$i] * $macroFactors[$i] * $fy28Q4SalesWeight * $remainingQ4 }
        $revenue = Get-Sum $families
        $grossCost = 0.0
        $additionalCloudCost = Get-AnchoredValue $expenseAnchorYears $case.CloudCost $year
        $troughPressure = (1 - $constructionIndex[$year - 1]) * .023 + (1 - $industrialIndex[$year - 1]) * .015
        $grossFamily = for ($i=0; $i -lt 5; $i++) {
            $stubFamily = $q4Stub * $q4FamilyMix[$i]
            ($families[$i] - $stubFamily) * ($directCostBeforePurchasedAmort[$i] + $additionalCloudCost) + $stubFamily * $q4VariableGrossMarginCosts
        }
        $grossCost = Get-Sum $grossFamily
        $sales = $currentFiscalWeight * ((Get-AnchoredValue $expenseAnchorYears $case.Sales $year) + $troughPressure * .55) + $q4Stub * $q4SalesExpenseRate
        $rd = $currentFiscalWeight * ((Get-AnchoredValue $expenseAnchorYears $case.RD $year) + $troughPressure * .35) + $q4Stub * $q4ResearchExpenseRate
        $ga = $currentFiscalWeight * ((Get-AnchoredValue $expenseAnchorYears $case.GA $year) + $troughPressure * .10)
        if ($year -eq 1) { $ga += $remainingQ4 * ($q4Revenue - $q4Ebit - $q4Revenue * ($q4VariableGrossMarginCosts + $q4SalesExpenseRate + $q4ResearchExpenseRate + $q4IntangibleAmortRate) - $q4OtherExit) }
        $exit = $currentFiscalWeight * (Get-AnchoredValue $expenseAnchorYears $case.Exit $year) + $q4OtherExit * $remainingQ4 * [int]($year -eq 1)
        $cash = $cashReserve * $revenue / $fy27Revenue
        $ar = $revenue * (Get-AnchoredValue $expenseAnchorYears $case.AR $year)
        $deferred = $revenue * (Get-AnchoredValue $expenseAnchorYears $case.Deferred $year)
        $commission = $revenue * (Get-AnchoredValue $expenseAnchorYears $case.Commission $year)
        $cloudAsset = $revenue * (Get-AnchoredValue $expenseAnchorYears $case.CloudAsset $year)
        $payComp = $revenue * $commonCompensationRate
        [pscustomobject]@{
            Year=$year; Revenue=$revenue; Growth=$revenue/$lastRevenue-1; AEC=$families[0]; AutoCAD=$families[1]; MFG=$families[2]; MediaOther=$families[3]; MaintainX=$families[4]; TotalFamilies=$families; UnitGrowth=$volume; PriceMix=$yieldGrowth
            IndustryConstruction=$constructionIndex[$year - 1]; IndustryManufacturing=$industrialIndex[$year - 1]; GrossFamily=$grossFamily; DirectCost=$grossCost; SM=$sales; RD=$rd; GA=$ga; Exit=$exit; SBC=$revenue * (Get-AnchoredValue $expenseAnchorYears $case.SBC $year)
            Capex=$currentFiscalWeight * (Get-AnchoredValue $expenseAnchorYears $case.Capex $year) + ($fy27CapexGuide - $fy27Capex9M) * $remainingQ4 * [int]($year -eq 1)
            Purchased=$revenue * (Get-AnchoredValue $expenseAnchorYears $case.BoughtIntangibles $year); Cash=$cash; AR=$ar; Commission=$commission; Cloud=$cloudAsset; PayComp=$payComp; Deferred=$deferred; OtherWC=$otherWCRate * $revenue
            FY27Stub=$q4Stub; BalanceOfAnniversaryRevenue=$currentFiscalWeight
        }
        $lastRevenue = $revenue
    }
}

function Get-Valuation($case, $forecast, $discountRate, [bool]$disableNewBorrowing, $peak) {
    $debt = $openingDebt
    $refinancedDebt = 0.0
    $priorCapital = $startCapital
    $equity = $startEquity
    $ppe = $startAssets.PPE
    $intangible = $startAssets.Intangibles
    $netTaxAsset = $startAssets.TaxAsset
    $previousWC = $cashReserve + $startAssets.AR + $startAssets.Commission + $startAssets.Cloud + $startAssets.OtherWC - $startLiabilities.Deferred - $startLiabilities.PayComp
    $pvExplicit = 0.0
    $rows = foreach ($draft in $forecast) {
        $year = $draft.Year
        $revenue = $draft.Revenue
        $capex = $draft.Capex
        $cash = $draft.Cash
        $ar = $draft.AR
        $commission = $draft.Commission
        $cloud = $draft.Cloud
        $deferred = $draft.Deferred
        $payComp = $draft.PayComp
        $otherWC = $draft.OtherWC
        $forcePeak = $null -ne $peak -and $year -ge $peak.Year
        if ($forcePeak) {
            $scale = $revenue / $peak.Revenue
            $capex = $peak.Capex * $scale
            $cash = $peak.Cash * $scale
            $ar = $peak.AR * $scale
            $commission = $peak.Commission * $scale
            $cloud = $peak.Cloud * $scale
            $deferred = $peak.Deferred * $scale
            $payComp = $peak.PayComp * $scale
            $otherWC = $peak.OtherWC * $scale
        }
        $ppeDep = $ppe * $ppeDepOpeningRate + $capex * $ppeDepNewRate
        $intangibleAmort = $intangible * $intangibleAmortOpeningRate + $draft.Purchased * $intangibleAmortNewRate
        if ($forcePeak) {
            $ppeDep = $peak.PPEDep * $scale
            $intangibleAmort = $peak.IntangibleAmort * $scale
        }
        $da = $ppeDep + $intangibleAmort
        $ppe += $capex - $ppeDep
        $intangible += $draft.Purchased - $intangibleAmort
        $taxDraw = [math]::Min($netTaxAsset, $taxAssetUse[$year - 1])
        $netTaxAsset -= $taxDraw
        $wc = $cash + $ar + $commission + $cloud + $otherWC - $deferred - $payComp
        $wcInvestment = $wc - $previousWC
        $otherInvestment = $draft.Purchased - $taxDraw
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $ebit = $revenue - $draft.DirectCost - $draft.SM - $draft.RD - $draft.GA - $draft.Exit - $intangibleAmort
        if ($forcePeak) { $ebit = $revenue * $peak.Margin }
        $openingBonds = @($openingNotes | Where-Object { $_.Maturity -ge $year })
        $interest = $refinancedDebt * $case.Refi + (Get-Sum ($openingBonds | ForEach-Object { $_.Amount * $_.Coupon }))
        $pretax = $ebit - $interest
        $tax = $pretax * $taxRate
        $commonIncome = $pretax - $tax
        $netBorrowing = 0.0
        if (-not $disableNewBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        $cashFlow = $commonIncome - $netInvestment + $netBorrowing
        $pv = $cashFlow / [math]::Pow(1 + $discountRate, $year)
        $pvExplicit += $pv
        $debt += $netBorrowing
        $refinancedDebt = $debt - (Get-Sum ($openingNotes | Where-Object { $_.Maturity -gt $year } | ForEach-Object { $_.Amount }))
        $leaseAsset = $startAssets.LeaseROU * (1 + $leaseBalanceChangeRate * $year)
        $leaseLiability = $startLiabilities.Lease * (1 + $leaseBalanceChangeRate * $year)
        $opAssets = $cash + $ar + $commission + $cloud + $otherWC + $ppe + $intangible + $startAssets.Goodwill + $leaseAsset + $netTaxAsset + $otherPairedOperatingBalances
        $opLiabilities = $payComp + $deferred + $leaseLiability + $otherPairedOperatingBalances - $announcedNonCashTaxReserveRelease
        $capital = $opAssets - $opLiabilities
        $equity += $commonIncome - $cashFlow
        Assert-Close ($capital - $priorCapital) $netInvestment "Capital roll-forward P$year"
        Assert-Close $opAssets ($opLiabilities + $debt + $equity) "Balance sheet P$year"
        if ($ppe -lt 0 -or $intangible -lt 0 -or $debt -lt 0) { throw "Negative productive assets or debt in P$year" }
        $priorCapital = $capital
        $previousWC = $wc
        [pscustomobject]@{
            Year=$year; Revenue=$revenue; Growth=$draft.Growth; EBIT=$ebit; Margin=$ebit / $revenue; SBC=$draft.SBC; Interest=$interest; Tax=$tax; CommonNI=$commonIncome; CashTax=$tax-$taxDraw
            Capex=$capex; DA=$da; PPEDep=$ppeDep; IntangibleAmort=$intangibleAmort; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; Purchased=$draft.Purchased; TaxDraw=$taxDraw; NetInvestment=$netInvestment; Borrowing=$netBorrowing; OwnerCF=$cashFlow; PV=$pv
            Cash=$cash; AR=$ar; Commission=$commission; Cloud=$cloud; OtherWC=$otherWC; PayComp=$payComp; Deferred=$deferred; NetWC=$wc; PPE=$ppe; Intangibles=$intangible; Goodwill=$startAssets.Goodwill; LeaseAsset=$leaseAsset; LeaseLiability=$leaseLiability; NetTaxAsset=$netTaxAsset; Assets=$opAssets; Liabilities=$opLiabilities; Debt=$debt; Equity=$equity; Capital=$capital
        }
    }
    $last = $rows[-1]
    $terminalRateOfReturn = $discountRate
    if ($case.HasMoat) { $terminalRateOfReturn = $moatReturn }
    $terminalRevenue = $last.Revenue * (1 + $longGrowth)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalInterest = $last.Debt * $case.Refi
    $terminalNI = ($terminalEbit - $terminalInterest) * (1 - $taxRate)
    $terminalNopat = $terminalEbit * (1 - $taxRate)
    $terminalReinvestmentRate = $longGrowth / $terminalRateOfReturn
    $terminalInvestment = $terminalReinvestmentRate * $terminalNopat
    $terminalCapex = $last.Capex * (1 + $longGrowth)
    $terminalDA = $last.DA * (1 + $longGrowth)
    $terminalWcInvestment = $last.NetWC * $longGrowth
    $terminalExtraInvestment = $terminalInvestment - ($terminalCapex - $terminalDA + $terminalWcInvestment + $last.Purchased * (1 + $longGrowth))
    $terminalBorrowing = 0.0
    if (-not $disableNewBorrowing) { $terminalBorrowing = $debtShare * $terminalInvestment }
    $terminalOwnerCF = $terminalNI - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCF / ($discountRate - $longGrowth)
    $pvTerminal = $terminalValue / [math]::Pow(1 + $discountRate, $rows.Count)
    $value = ($pvExplicit + $pvTerminal + $excessAssets) / $shares
    [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; TerminalValue=$terminalValue; Value=$value; R=$terminalRateOfReturn; ReinvestmentRate=$terminalReinvestmentRate
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalOwnerCF=$terminalOwnerCF
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWCInvestment=$terminalWcInvestment; TerminalExtraInvestment=$terminalExtraInvestment
    }
}

function Get-Distress($discountRate) {
    $afterTaxCash = $distressRevenue * $distressEbitMargin * (1 - $taxRate) * $distressCashConversion
    $saleValue = $afterTaxCash * (1 + $distressRecoveryGrowth) / ($discountRate - $distressRecoveryGrowth)
    $liquidation = Get-Sum $distressLiquidationGross
    $claims = Get-Sum $distressClaims
    $unfloored = ([math]::Max($saleValue, $liquidation) - $claims) / [math]::Pow(1 + $discountRate, $distressYear) / $shares
    [pscustomobject]@{ AfterTaxCash=$afterTaxCash; SaleValue=$saleValue; Liquidation=$liquidation; Claims=$claims; Unfloored=$unfloored; Value=[math]::Max(0.0, $unfloored) }
}

$summary = foreach ($entry in $cases.GetEnumerator()) {
    $case = $entry.Value
    $forecast = @(Get-Forecast $case)
    $base = Get-Valuation $case $forecast $rate $false $null
    $peak = $base.Rows | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $low = Get-Valuation $case $forecast ($rate - .01) $false $null
    $high = Get-Valuation $case $forecast ($rate + .01) $false $null
    $debtFreeGrowth = Get-Valuation $case $forecast $rate $true $null
    $peakHold = Get-Valuation $case $forecast $rate $false $peak
    $familyNames = @('AEC','AutoCAD/LT','Manufacturing','Media/other','MaintainX')
    $detail = foreach ($draft in $forecast) {
        for ($i=0; $i -lt 5; $i++) {
            [pscustomobject]@{ Year=$draft.Year; Family=$familyNames[$i]; ActivityGrowth=$draft.UnitGrowth[$i]; PriceAndMixGrowth=$draft.PriceMix[$i]; Revenue=$draft.TotalFamilies[$i]; DirectCostBeforePurchasedAmort=$draft.GrossFamily[$i] }
        }
    }
    $detail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$($entry.Key)-families.csv") -NoTypeInformation
    $forecast | Select-Object -ExcludeProperty TotalFamilies,UnitGrowth,PriceMix,GrossFamily | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$($entry.Key)-forecast.csv") -NoTypeInformation
    $base.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$($entry.Key)-cashflow.csv") -NoTypeInformation
    [pscustomobject]@{
        ID=$entry.Key; Name=$case.Name; Probability=$case.Weight; Value=$base.Value; LowRate=$low.Value; HighRate=$high.Value; WithoutNewBorrowing=$debtFreeGrowth.Value; PeakHeld=$peakHold.Value; PeakYear=$peak.Year; PeakMargin=$peak.Margin; PeakPPE=$peakHold.Rows[-1].PPE; PeakIntangibles=$peakHold.Rows[-1].Intangibles
        LastMargin=$base.Rows[-1].Margin; LastGrowth=$base.Rows[-1].Growth; R=$base.R; ReinvestmentRate=$base.ReinvestmentRate; PVExplicit=$base.PVExplicit; PVTerminal=$base.PVTerminal; TerminalValue=$base.TerminalValue; P5=$base.Rows[4].Revenue; P10=$base.Rows[9].Revenue; Prior5Diff=$base.Rows[4].Revenue/$case.Prior5-1; Prior10Diff=$base.Rows[9].Revenue/$case.Prior10-1
        TerminalRevenue=$base.TerminalRevenue; TerminalEbit=$base.TerminalEbit; TerminalNopat=$base.TerminalNopat; TerminalInterest=$base.TerminalInterest; TerminalNI=$base.TerminalNI; TerminalInvestment=$base.TerminalInvestment; TerminalBorrowing=$base.TerminalBorrowing; TerminalOwnerCF=$base.TerminalOwnerCF
        TerminalCapex=$base.TerminalCapex; TerminalDA=$base.TerminalDA; TerminalWCInvestment=$base.TerminalWCInvestment; TerminalExtraInvestment=$base.TerminalExtraInvestment
    }
}
$distress = Get-Distress $rate
$distressLow = Get-Distress ($rate - .01)
$distressHigh = Get-Distress ($rate + .01)
$summary += [pscustomobject]@{ ID='E'; Name='Credit restructuring'; Probability=$distressWeight; Value=$distress.Value; LowRate=$distressLow.Value; HighRate=$distressHigh.Value; WithoutNewBorrowing=$distress.Value; PeakHeld=$distress.Value }
Assert-Close (Get-Sum $summary.Probability) 1 'Sum of probabilities'
$summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv') -NoTypeInformation

'Date {0:yyyy-MM-dd}; rates {1:P2} + {2:P2} = {3:P2}; g {4:P2}; shares {5:N0}; L {6:P6}' -f $valuationDate,$treasury10,$impliedEquityPremium,$rate,$longGrowth,$shares,$debtShare
'Opening: invested capital Oct 31 {0:N1}; Dec 19 {1:N1}; equity Dec 19 {2:N1}; excess assets {3:N1}; marketable cash {4:N1}; remaining investments {5:N1}' -f $latestInvestedCapital,$startCapital,$startEquity,$excessAssets,$valuationCash,$remainingInvestmentsValue
'Stub: elapsed Q4 {0:P2}; revenue {1:N1}; pre-valuation operating FCF {2:N1}; repurchases {3:N1}; Q4 EBIT {4:N1}; sale-tax reserve {5:N1}' -f $elapsedQ4,($q4Revenue*$remainingQ4),$preValuationFcf,$preValuationRepurchases,$q4Ebit,$saleTaxReserve
$bentleyCapital = ((Get-Sum $bentleyEquity) + (Get-Sum $bentleyDebt) - (Get-Sum $bentleyCash)) / 2
$adskIncrementalCapital = ($adskBenchmarkDebt[1] + $adskBenchmarkEquity[1]) - ($adskBenchmarkDebt[0] + $adskBenchmarkEquity[0])
'Benchmark returns: Bentley FY25 {0:P1}; ADSK FY24-26 incremental gross-capital proxy {1:P1}; prior anniversary revenue {2:N1}' -f ($bentleyEBIT*(1-$taxRate)/$bentleyCapital),(($adskBenchmarkEBIT[1]-$adskBenchmarkEBIT[0])*(1-$taxRate)/$adskIncrementalCapital),$priorAnniversaryRevenue
$summary | Format-Table ID,Probability,Value,LowRate,HighRate,WithoutNewBorrowing,PeakHeld,PeakYear,LastMargin,P5,P10
$distress | Format-List
'Weighted value: {0:N2}' -f (Get-Sum ($summary | ForEach-Object { $_.Probability * $_.Value }))
