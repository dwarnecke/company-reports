$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent inputs checked against Autodesk Q3 FY27 statements, guidance, and September issuance.
$discount = .096
$g = .03
$tax = .24
$shares = 209
$octCash = 1677 + 36 + 188
$octEquity = 3819
$octDebtBook = 993 + 499 + 2977
$privateInvestments = 392
$operatingCashStart = 550
$restrictedProxy = 100
$privateRecovery = .70
$saleProceeds = 286
$gainProxy = .12 * $shares
$quarterAfterValuation = 43.0 / 92
$quarterBeforeValuation = 49.0 / 92
$fyQ4Weight = .265
$guidanceQ4 = (2220 + 2235) / 2
$fy27Accounts = @(3104,1533,1163,311,29)
$q4Mix = @(.512,.230,.196,.045,.017)
$maintainXQ3Reported = 33.0  # Management said almost $33m.
$maintainXFY27Guided = 60.0
$repurchasesFY27Guided = 1500.0
$guideYear = (8360 + 8375) / 2
$q4EBIT = .27 * $guideYear - 1691
$guideFCF = (2725 + 2750) / 2
$priorCashTiming = .45
$eightOtherCash = 20
$netTaxBegin = 852 - 63 - 8
$carriedOpWC = 550 + (939+145) + 794 + 185 - (4231+225) - (512+416)
$netPPE = 127 + 2
$netBought = 957 - 15
$operatingLeaseAsset = 152
$operatingLeaseLiability = 53 + 181
$otherOpAssets = 899 + 1267 - 392 - 794 - 185
$otherOpLiabilities = 87 + 188 + 196 + 324 - 163
$goodwill = 7445
$creditIssuanceCost = @(@{Par=500; Net=496; Term=3},@{Par=500; Net=495; Term=7})
$referenceDate = [datetime]'2026-12-19'
$facilityEnd = [datetime]'2030-05-08'
$facilityCommitment = 2000.0
$facilityFeeRate = .00075
$oldDebt = @(
 @{Par=1000; Rate=.043; Y=1},
 @{Par=500; Rate=.035; Y=1},
 @{Par=500; Rate=.0505; Y=3},
 @{Par=500; Rate=.0285; Y=4},
 @{Par=1000; Rate=.024; Y=5},
 @{Par=500; Rate=.0565; Y=7},
 @{Par=500; Rate=.053; Y=9}
)
$wcTaxReleases = @(55,45,35,25,15,5,0,0,0,0)
$constructionGap = @(0,-.16,-.325,-.21,-.10,-.03,0,0,0,0)
$factoryGap = @(0,-.10,-.202,-.09,-.02,0,0,0,0,0)
$conWeight = @(.33,.15,0,0,.09)
$factoryWeight = @(0,.11,.48,.20,.13)
$costRates = @(.078,.047,.095,.115,.20)
$activityYears = @(1,2,5,8,10)
$expenseYears = @(1,3,5,8,10)
$q4GrossPreAmort = .081
$q4Sales = .319
$q4RD = .226
$q4Amort = .022
$q4Exit = 10.0
$distress = @{ Sales=6000; Margin=.08; CashConversion=.90; G=.01; Year=3; Liq=2495; Claims=5125; Probability=.01 }
$terminalProtectedReturn = .16
$reportedResearchOutlays = @(932,1115,1219,1373,1485,1643)
$researchLife = 5.0
$historicalOperatingProfit = 1578.0
$historicalAverageGrossCapital = (2621.0+3045+2300+2500)/2

# Activity, effective price and cost hypotheses retained from Research/Model for a like-for-like test.
# No forecast rows or per-scenario valuations are inputs.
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


function Total($values) { ($values | Measure-Object -Sum).Sum }

function Interpolate($grid, $anchors, $period) {
    $segment = 0
    while ($segment -lt ($grid.Count-2) -and $period -gt $grid[$segment+1]) { $segment++ }
    $slope = ($anchors[$segment+1]-$anchors[$segment])/($grid[$segment+1]-$grid[$segment])
    return $anchors[$segment]+($period-$grid[$segment])*$slope
}

$grossDebtStart = Total ($oldDebt | ForEach-Object { $_.Par })
$bookInvested = $octEquity + $octDebtBook - ($octCash-$operatingCashStart) - $privateInvestments
$debtFraction = $grossDebtStart/$bookInvested
$priorBuybacks = (1251-901)*$quarterBeforeValuation
$currentRepurchaseCash = ($repurchasesFY27Guided-1251)*$quarterBeforeValuation
$buybackCorrection = $priorBuybacks-$currentRepurchaseCash
$earlierFCF = ($guideFCF-(1986-44))*$priorCashTiming
$remainingPrivate = ($privateInvestments-($saleProceeds-$gainProxy))*$privateRecovery
$excess = $octCash+$saleProceeds-$gainProxy*$tax+$earlierFCF-$priorBuybacks-$eightOtherCash - $operatingCashStart-$restrictedProxy+$remainingPrivate
$feeRate = (Total ($creditIssuanceCost | ForEach-Object { ($_.Par-$_.Net)/$_.Term }))/(Total ($creditIssuanceCost | ForEach-Object {$_.Par}))
$nearSum = Total $fy27Accounts
if ([math]::Abs(($nearSum+$guidanceQ4)-$guideYear) -gt .001) { throw 'FY27 guide does not reconcile' }

function Build-Operations($c, [bool]$updateMaintainX) {
    $calendar = @()
    $beforeCycle = [double[]]::new(5)
    $salesNineMonths = @($fy27Accounts)
    $mix = @($q4Mix)
    if($updateMaintainX) {
        $salesNineMonths[3] += $salesNineMonths[4]-$maintainXQ3Reported
        $salesNineMonths[4] = $maintainXQ3Reported
        $expectedQ4 = $maintainXFY27Guided-$maintainXQ3Reported
        $replacementWeight = $expectedQ4/$guidanceQ4
        $mix[3] += $mix[4]-$replacementWeight
        $mix[4] = $replacementWeight
    }
    for($f=0;$f -lt 5;$f++) { $beforeCycle[$f] = $salesNineMonths[$f]+$guidanceQ4*$mix[$f] }
    for($period=1;$period -le 10;$period++) {
        $fiscalSales = [double[]]::new(5)
        for($f=0;$f -lt 5;$f++) {
            $units = Interpolate $activityYears $c.Volume[$f] $period
            $price = Interpolate $activityYears $c.Yield[$f] $period
            $beforeCycle[$f] *= 1+$units+$price+$units*$price
            $cyclicalLoss = $constructionGap[$period-1]*$conWeight[$f]+$factoryGap[$period-1]*$factoryWeight[$f]
            $fiscalSales[$f] = $beforeCycle[$f]*(1+$cyclicalLoss)
        }
        $calendar += ,$fiscalSales
    }
    $rolledQuarter = $fyQ4Weight*$quarterAfterValuation
    $stubRevenue = $guidanceQ4*$quarterAfterValuation
    for($period=1;$period -le 10;$period++) {
        $families = [double[]]::new(5)
        $activeCost = Interpolate $expenseYears $c.CloudCost $period
        $grossCost = 0.0
        for($f=0;$f -lt 5;$f++) {
            $newFiscal = (1-$rolledQuarter)*$calendar[$period-1][$f]
            if($period -eq 1) {
                $firstStubFamily = $stubRevenue*$mix[$f]
                $families[$f] = $firstStubFamily+$newFiscal
                $grossCost += $firstStubFamily*$q4GrossPreAmort+$newFiscal*($costRates[$f]+$activeCost)
            } else {
                $families[$f] = $newFiscal+$rolledQuarter*$calendar[$period-2][$f]
                $grossCost += $families[$f]*($costRates[$f]+$activeCost)
            }
        }
        $revenue = Total $families
        $pressure = -(.023*$constructionGap[$period-1]+.015*$factoryGap[$period-1])
        $otherFYRevenue = $revenue
        if($period -eq 1) { $otherFYRevenue -= $stubRevenue }
        $costByLine = @{}
        foreach($key in @('Sales','RD','GA','Exit')) {
            $pressureWeight = @{Sales=.55;RD=.35;GA=.10;Exit=0}
            $costByLine[$key] = $otherFYRevenue*((Interpolate $expenseYears $c[$key] $period)+$pressure*$pressureWeight[$key])
        }
        $capex = $otherFYRevenue * (Interpolate $expenseYears $c.Capex $period)
        if($period -eq 1) {
            $costByLine.Sales += $stubRevenue*$q4Sales
            $costByLine.RD += $stubRevenue*$q4RD
            $costByLine.Exit += $q4Exit*$quarterAfterValuation
            $costByLine.GA += ($guidanceQ4*(1-$q4GrossPreAmort-$q4Sales-$q4RD-$q4Amort)-$q4EBIT-$q4Exit)*$quarterAfterValuation
            $capex += (70-44)*$quarterAfterValuation
        }
        $ar = $revenue*(Interpolate $expenseYears $c.AR $period)
        $commission = $revenue*(Interpolate $expenseYears $c.Commission $period)
        $cloudAsset = $revenue*(Interpolate $expenseYears $c.CloudAsset $period)
        $deferred = $revenue*(Interpolate $expenseYears $c.Deferred $period)
        $reserve = $operatingCashStart*$revenue/$guideYear
        $opPayable = $revenue*.115
        [pscustomobject]@{
            Year=$period; Revenue=$revenue; Families=$families; Stub=if($period -eq 1){$stubRevenue}else{0}; Direct=$grossCost; Sales=$costByLine.Sales; RD=$costByLine.RD; GA=$costByLine.GA; Exit=$costByLine.Exit
            Capex=$capex; Bought=$revenue*(Interpolate $expenseYears $c.BoughtIntangibles $period)
            AR=$ar; Commission=$commission; Cloud=$cloudAsset; Deferred=$deferred; Reserve=$reserve; Payable=$opPayable
        }
    }
}

function Price-Operations($c, $build, [double]$rate, [double]$prospectiveFee, [bool]$retainPrincipal, $peak, [double]$cashCorrection = 0) {
    $debt = $grossDebtStart
    $ppeBook = $netPPE
    $intBook = $netBought
    $taxBook = $netTaxBegin
    $priorWC = $carriedOpWC
    $previousCapital = $priorWC+$ppeBook+$intBook+$taxBook+$goodwill+$operatingLeaseAsset-$operatingLeaseLiability+$otherOpAssets-$otherOpLiabilities
    $equity = $previousCapital-$debt
    $rows = foreach($b in $build) {
        $year = $b.Year
        $sales = $b.Revenue
        $annualCapex = $b.Capex
        $operatingPayables = $b.Deferred+$b.Payable
        $netWC = $b.Reserve+$b.AR+$b.Commission+$b.Cloud-$operatingPayables
        $holdingPeak = $null -ne $peak -and $year -ge $peak.Year
        if($holdingPeak) {
            $scale = $sales/$peak.Sales
            $annualCapex = $peak.Capex*$scale
            $netWC = $peak.WC*$scale
            $operatingPayables = $peak.OperatingPayables*$scale
        }
        $ppeCharge = .29*$ppeBook + .12*$annualCapex
        $intCharge = .20*$intBook + .10*$b.Bought
        if($holdingPeak) {
            $ppeCharge = $peak.PPEDep*$scale
            $intCharge = $peak.IntAmort*$scale
        }
        $da = $ppeCharge+$intCharge
        $ebit = $sales-($b.Direct+$b.Sales+$b.RD+$b.GA+$b.Exit+$intCharge)
        if($holdingPeak) { $ebit = $sales*$peak.Margin }
        $ppeBook += $annualCapex-$ppeCharge
        $intBook += $b.Bought-$intCharge
        $taxRelease = [math]::Min($taxBook,$wcTaxReleases[$year-1])
        $taxBook -= $taxRelease
        $invest = $annualCapex-$da+($netWC-$priorWC)+$b.Bought-$taxRelease
        $parOutstanding = 0.0
        $scheduledCoupon = 0.0
        foreach($bond in $oldDebt) {
            if($bond.Y -ge $year) {
                $parOutstanding += $bond.Par
                $scheduledCoupon += $bond.Par*$bond.Rate
            }
        }
        $openingReplacementPrincipal = $debt-$parOutstanding
        $facilityFee = 0.0
        if($prospectiveFee -gt 0) {
            $start = $referenceDate.AddYears($year-1)
            $end = $referenceDate.AddYears($year)
            if($end -gt $facilityEnd) { $end = $facilityEnd }
            $facilityFee = $facilityCommitment*$facilityFeeRate*[math]::Max(0,($end-$start).Days)/360
        }
        $interestCost = $scheduledCoupon+$openingReplacementPrincipal*($c.Refi+$prospectiveFee)+$facilityFee
        $pretax = $ebit-$interestCost
        $taxCost = $pretax*$tax
        $netProfit = $pretax-$taxCost
        $borrowing = $debtFraction*$invest
        if($retainPrincipal) { $borrowing = 0.0 }
        $debt += $borrowing
        $owner = $netProfit-$invest+$borrowing
        $equity += $netProfit-$owner
        $capital = $netWC+$ppeBook+$intBook+$taxBook+$goodwill+$operatingLeaseAsset-$operatingLeaseLiability+$otherOpAssets-$otherOpLiabilities
        $operatingLiabilities = $operatingPayables+$operatingLeaseLiability+$otherOpLiabilities
        $operatingAssets = $capital+$operatingLiabilities
        if([math]::Abs(($capital-$previousCapital)-$invest) -gt .00001 -or [math]::Abs($capital-$debt-$equity) -gt .00001) { throw "Operating balance error, P$year" }
        $previousCapital = $capital
        $wcDelta = $netWC-$priorWC
        $priorWC = $netWC
        [pscustomobject]@{
            Year=$year; Sales=$sales; EBIT=$ebit; Margin=$ebit/$sales; Capex=$annualCapex; DA=$da; IntAmort=$intCharge; PPEDep=$ppeCharge; WC=$netWC; WCInvestment=$wcDelta; OtherInvestment=$b.Bought-$taxRelease; NetInvestment=$invest; Borrowing=$borrowing
            RefiPrincipal=$openingReplacementPrincipal; FacilityFee=$facilityFee; Interest=$interestCost; Tax=$taxCost; NetIncome=$netProfit; OwnerCF=$owner; Debt=$debt; OperatingEquity=$equity; OperatingPayables=$operatingPayables; OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities; InvestedCapital=$capital; PV=$owner/[math]::Pow(1+$rate,$year)
        }
    }
    $last = $rows[-1]
    $R = $rate
    if($c.HasMoat) { $R=$terminalProtectedReturn }
    $year11PreInterest = $last.EBIT*(1+$g)
    $labelNopat = $year11PreInterest*(1-$tax)
    $requiredInvest = $g/$R*$labelNopat
    $termLoans = $requiredInvest*$debtFraction
    if($retainPrincipal) { $termLoans = 0 }
    $afterTaxDebtCost = ($c.Refi+$prospectiveFee)*(1-$tax)
    $terminalInterest = $last.Debt*($c.Refi+$prospectiveFee)
    $netIncome = $labelNopat-$terminalInterest*(1-$tax)
    $termOwner = $netIncome-$requiredInvest+$termLoans
    $gordonVal = $termOwner/($rate-$g)
    $explicitPV = Total $rows.PV
    $termPV = $gordonVal/[math]::Pow(1+$rate,$rows.Count)
    $value = ($explicitPV+$termPV+$excess+$cashCorrection)/$shares
    $debtSteadyBase = $termLoans/$g
    $debtDriftPV = -$afterTaxDebtCost*($debtSteadyBase-$last.Debt)*(1/($rate-$g)-1/$rate)
    $driftPerShare = $debtDriftPV/[math]::Pow(1+$rate,$rows.Count)/$shares
    [pscustomobject]@{
        Value=$value; Rows=$rows; R=$R; ExplicitPV=$explicitPV; TerminalPV=$termPV; TerminalValue=$gordonVal
        TerminalDebt=$last.Debt; TerminalEBIT=$year11PreInterest; TerminalNopat=$labelNopat; TerminalInterest=$terminalInterest; TerminalNI=$netIncome
        TerminalInvest=$requiredInvest; TerminalLoans=$termLoans; TerminalOwner=$termOwner
        TerminalFirstDebtGrowth=$termLoans/$last.Debt; SteadyDebtEquivalent=$debtSteadyBase; DebtDriftDiagnostic=$driftPerShare
    }
}

$distressAt = {
    param([double]$r)
    $a = $distress.Sales*$distress.Margin*(1-$tax)*$distress.CashConversion
    $sale = $a*(1+$distress.G)/($r-$distress.G)
    $lessSenior = [math]::Max($sale,$distress.Liq)-$distress.Claims
    $pv = $lessSenior/[math]::Pow(1+$r,$distress.Year)/$shares
    [pscustomobject]@{ Sale=$sale; Raw=$pv; Equity=[math]::Max(0,$pv) }
}

$summary = foreach($item in $cases.GetEnumerator()) {
    $case = $item.Value
    $originalOperations = @(Build-Operations $case $false)
    $rebuild = Price-Operations $case $originalOperations $discount 0 $false $null
    $feesOnly = Price-Operations $case $originalOperations $discount $feeRate $false $null
    $ops = @(Build-Operations $case $true)
    $revenueUpdate = Price-Operations $case $ops $discount $feeRate $false $null
    $updated = Price-Operations $case $ops $discount $feeRate $false $null $buybackCorrection
    $peak = $updated.Rows | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $rateLow = Price-Operations $case $ops ($discount-.01) $feeRate $false $null $buybackCorrection
    $rateHigh = Price-Operations $case $ops ($discount+.01) $feeRate $false $null $buybackCorrection
    $noBorrow = Price-Operations $case $ops $discount $feeRate $true $null $buybackCorrection
    $heldPeak = Price-Operations $case $ops $discount $feeRate $false $peak $buybackCorrection
    $ops | Select-Object Year,Revenue,@{n='AEC';e={$_.Families[0]}},@{n='AutoCAD';e={$_.Families[1]}},@{n='Manufacturing';e={$_.Families[2]}},@{n='MediaOther';e={$_.Families[3]}},@{n='MaintainX';e={$_.Families[4]}},Direct,Sales,RD,GA,Exit | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$($item.Key)-operations.csv")
    $updated.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-$($item.Key)-schedule.csv")
    [pscustomobject]@{
        ID=$item.Key; Name=$case.Name; Weight=$case.Weight; Rebuilt=$rebuild.Value; FeesOnly=$feesOnly.Value; RevenueUpdate=$revenueUpdate.Value; Corrected=$updated.Value
        Low=$rateLow.Value; High=$rateHigh.Value; NoBorrow=$noBorrow.Value; Peak=$heldPeak.Value; PeakYear=$peak.Year
        P1Sales=$ops[0].Revenue; P1NI=$updated.Rows[0].NetIncome; P2Sales=$ops[1].Revenue; P2NI=$updated.Rows[1].NetIncome
        P5=$ops[4].Revenue; P10=$ops[9].Revenue; SizeGap5=$ops[4].Revenue/$case.Prior5-1; SizeGap10=$ops[9].Revenue/$case.Prior10-1
        TerminalInterest=$updated.TerminalInterest; TerminalNI=$updated.TerminalNI; TerminalOwner=$updated.TerminalOwner; PVExplicit=$updated.ExplicitPV; PVTerminal=$updated.TerminalPV; TV=$updated.TerminalValue
        TerminalDebtGrowth=$rebuild.TerminalFirstDebtGrowth; BaseSteadyDebt=$rebuild.SteadyDebtEquivalent; DriftDiagnostic=$rebuild.DebtDriftDiagnostic
        CovenantLikeTerminal=$rebuild.SteadyDebtEquivalent/($rebuild.TerminalEBIT+($rebuild.Rows[-1].DA+$case.SBC[-1]*$ops[-1].Revenue)*(1+$g)+$ops[-1].Deferred*$g)
    }
}
$e = & $distressAt $discount
$summary += [pscustomobject]@{
    ID='E'; Name='Credit restructuring'; Weight=$distress.Probability; Rebuilt=$e.Equity; FeesOnly=$e.Equity; RevenueUpdate=$e.Equity; Corrected=$e.Equity
    Low=(& $distressAt ($discount-.01)).Equity; High=(& $distressAt ($discount+.01)).Equity; NoBorrow=$e.Equity; Peak=$e.Equity
}
$summary | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-summary.csv')
if([math]::Abs((Total $summary.Weight)-1) -gt .0000001) { throw 'Probabilities fail' }

# Check original Model cents only after independent forecasts and valuation.
$oldValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv')
foreach($row in $summary) {
    $modeled = $oldValues | Where-Object {$_.ID -eq $row.ID}
    if([math]::Round($row.Rebuilt,2)-ne [math]::Round([double]$modeled.Value,2)) { throw "Independent model did not reproduce base for $($row.ID): $($row.Rebuilt)" }
}
$printed = $summary | ForEach-Object {
    [pscustomobject]@{ Name=$_.Name; Probability=[decimal]$_.Weight; FairValue=[math]::Round([decimal]$_.Corrected,2) }
}
$centsTotal = [decimal]0
$oldCentsTotal = [decimal]0
foreach($row in $summary) {
    $centsTotal += [decimal]$row.Weight*[math]::Round([decimal]$row.Corrected,2)
    $oldCentsTotal += [decimal]$row.Weight*[math]::Round([decimal]$row.Rebuilt,2)
}
$marketTotal = [math]::Round($centsTotal,2)
$rawTotal = Total ($summary | ForEach-Object {$_.Weight*$_.Corrected})
$json = @('[')
for($i=0;$i -lt $printed.Count;$i++) {
    $row = $printed[$i]
    $comma = if($i -lt $printed.Count-1){','}else{''}
    $json += ('  {0}"name": "{1}", "probability": {2:0.00}, "fair_value": {3:0.00}{4}{5}' -f '{',$row.Name,$row.Probability,$row.FairValue,'}',$comma)
}
$json += ']'
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$roundTrip = ($json -join [environment]::NewLine) | ConvertFrom-Json
if((Total $roundTrip.probability)-ne 1 -or $marketTotal -ne [math]::Round((Total ($roundTrip | ForEach-Object { $_.probability*$_.fair_value })),2)) { throw 'JSON does not tie' }

"Excess {0:N2}; debt share {1:P6}; prospective all-in issuance spread {2:N2} bp; original printed weighted {3:N4}; corrected published weighted {4:N2}; unrounded weighted from published rows {5:N6}; weighted from full-precision rows {6:N6}" -f $excess,$debtFraction,($feeRate*10000),$oldCentsTotal,$marketTotal,$centsTotal,$rawTotal
'Updated interim buybacks {0:N2}; excess assets {1:N2}; cash bridge change {2:N2}' -f $currentRepurchaseCash,($excess+$buybackCorrection),$buybackCorrection
foreach($column in @('FeesOnly','RevenueUpdate','Corrected')) {
    '{0} weighted from printed rows: {1:N5}' -f $column,(Total ($summary | ForEach-Object { $_.Weight*[math]::Round([double]$_.$column,2) }))
}
$capitalizedResearch = @(for($end=4;$end -le 5;$end++) {
    Total (0..4 | ForEach-Object { $reportedResearchOutlays[$end-$_]*(1-$_/$researchLife) })
})
$researchCharge = (Total $reportedResearchOutlays[0..4])/$researchLife
$normalizedResearchReturn = ($historicalOperatingProfit+$reportedResearchOutlays[-1]-$researchCharge)*(1-$tax)/($historicalAverageGrossCapital+(Total $capitalizedResearch)/2)
'FY26 economic R&D illustration: modeled assets {0:N1} and {1:N1}, annual amortization {2:N1}, normalized return {3:P2}' -f $capitalizedResearch[0],$capitalizedResearch[1],$researchCharge,$normalizedResearchReturn
$summary | Format-Table ID,@{n='Model';e={'{0:N2}' -f $_.Rebuilt}},@{n='Corrected';e={'{0:N2}' -f $_.Corrected}},@{n='Low';e={'{0:N2}' -f $_.Low}},@{n='High';e={'{0:N2}' -f $_.High}},@{n='NoBorrow';e={'{0:N2}' -f $_.NoBorrow}},@{n='Peak';e={'{0:N2}' -f $_.Peak}}
$e | Format-List
$json
