param(
    [ValidateSet('Summary','Full','Ranges')] [string]$Mode = 'Summary',
    [switch]$Export
)

$ErrorActionPreference = 'Stop'

# All amounts are USD billions, and shares are billions of split-adjusted shares.
$treasury = [decimal]'0.0498'
$equityRiskPremium = [decimal]'0.0462'
$r = $treasury + $equityRiskPremium
$shares = [decimal]'1.045986'
$valuationDate = [datetime]'2026-12-19'
$gBase = [decimal]'0.0325'
$moatReturn = [decimal]'0.120'
$taxRate = [decimal]'0.25'
$newSalesCostEvidence = [decimal]'0.015'
$cashTaxAssetPool = [decimal]'0.500'
$strategicRealization = [decimal]'0.70'
$minimumCash = [decimal]'0.750'
$foreignCashReserve = [decimal]'0.100'
$q4LiquidityAdjustment = [decimal]0
$refiSpreadAdjustment = [decimal]0

# ServiceNow Sep. 2026 10-Q balance sheet. Restricted cash of .012 is within Other.
$sep = @{
    CashAndSecurities = [decimal]'6.961'; Strategic = [decimal]'2.050'
    Debt = [decimal]'7.524'; ReportedEquity = [decimal]'13.096'
    Receivables = [decimal]'2.222'; Commissions = [decimal]'1.764'; Prepaid = [decimal]'1.042'
    OtherAssets = [decimal]'0.457'; Equipment = [decimal]'2.145'; LeaseAssets = [decimal]'0.779'
    Intangibles = [decimal]'3.594'; Goodwill = [decimal]'10.012'; TaxAssets = [decimal]'0.804'
    Payables = [decimal]'0.231'; Accruals = [decimal]'1.760'; Deferred = [decimal]'7.733'
    LeaseLiabilities = [decimal]'0.891'; OtherLiabilities = [decimal]'0.595'
}
$fy24Capital = [decimal]'9.609'+[decimal]'1.489'-[decimal]'9.873'-[decimal]'0.472'+$minimumCash+$foreignCashReserve
$fy25Capital = [decimal]'12.964'+[decimal]'1.491'-[decimal]'10.055'-[decimal]'1.542'+$minimumCash+$foreignCashReserve
$latestCapital = $sep.Debt+$sep.ReportedEquity-$sep.CashAndSecurities-$sep.Strategic+$minimumCash+$foreignCashReserve
$L = $sep.Debt / $latestCapital

# Q3 2026 release Q4 guidance and Note 6; model assumptions where guidance is unavailable.
$q4Subscription = [decimal]'4.250'
$q4Services = [decimal]'0.119'
$q4NonGaapMargin = [decimal]'0.32'
$q4SbcRatio = [decimal]'0.147'
$q4IntangibleAmort = [decimal]'0.197'
$q4OperatingAdjustments = [decimal]'0.070'
$q4Interest = [decimal]'0.081'
$q4BookTax = [decimal]'0.26'
$q4CashTaxBenefit = [decimal]'0.075'
$q4Capex = [decimal]'0.185'
$q4Dep = [decimal]'0.160'
$q4SbcWithholding = [decimal]'0.230'
$q4AcqCash = [decimal]0
$q4DayCount = [decimal]92
$preDateFraction = [decimal]80/$q4DayCount
$postDateFraction = 1-$preDateFraction
$baseFY26Subscription = [decimal]'11.536' + $q4Subscription
$baseFY26Services = [decimal]'0.327' + $q4Services
$baseFY26 = $baseFY26Subscription+$baseFY26Services
$fy26Close = @{
    Receivables=[decimal]'3.000'; Commissions=[decimal]'1.840'; Prepaid=[decimal]'1.090'
    OtherAssets=[decimal]'0.460'; Equipment=($sep.Equipment+$q4Capex-$q4Dep)
    LeaseAssets=[decimal]'0.789'; Intangibles=($sep.Intangibles-$q4IntangibleAmort)
    Goodwill=$sep.Goodwill; TaxAssets=($sep.TaxAssets-$q4CashTaxBenefit)
    Payables=[decimal]'0.257'; Accruals=[decimal]'1.925'; Deferred=[decimal]'9.960'
    LeaseLiabilities=[decimal]'0.905'; OtherLiabilities=[decimal]'0.590'
}
$fixedPurchaseAmort = [decimal[]]@(.783,.730,.702,.649,.320,.150,.063)
$debtPeriod1Rates = [decimal[]]@(.043,.046,.048,.049,.050)
$debtMatureRates = @{A=[decimal]'0.052'; B=[decimal]'0.051'; C=[decimal]'0.055'; D=[decimal]'0.062'; E=[decimal]'0.057'; F=[decimal]'0.056'}

# Explicit acquisition opening run rate maps purchased products only.
$openingCore = [decimal]'14.70'
$openingAI = [decimal]'1.15'
$openingAcquired = [decimal]'0.65'
$openingCustomers = 9600
$openingMajorCustomers = 700
$majorRevenueWeight = [decimal]'0.67'
$startingMajorACV = [decimal]'0.0030'
$startingOtherACV = [decimal]'0.00068'
$newMajorMix = [decimal]'0.05'
$sep25Capital = [decimal]'11.301'+[decimal]'1.491'-[decimal]'9.677'-[decimal]'1.508'+$minimumCash+$foreignCashReserve
$crmFY25Capital = [decimal]'61.173'+[decimal]'8.433'-[decimal]'14.032'-[decimal]'4.852'
$crmFY26Capital = [decimal]'59.142'+[decimal]'14.439'-[decimal]'9.565'-[decimal]'7.591'
$initialHostRatio = [decimal]'0.030'
$acquisitionSalesMultiple = [decimal]5
$acquisitionLife = 5

# Four anchor values generally refer to years 1, 5, 10 and 20.
# Retention and contraction apply to opening core ACV; expansion is on retained ACV after downsell.
# Paid AI growth is net recurring tier/usage volume growth, multiplied by realized blended price change.
$cases = @(
    @{ID='A';Name='Embedded Expansion';Probability=[decimal]'0.45';Years=20;R5=32;R10=53;Moat=$true
      Churn=@(.020,.020,.021,.023); Downs=@(.015,.016,.016,.015); Major=@(.211,.157,.068,.061); Other=@(.119,.099,.062,.049)
      Logos=@(680,790,900,1250); AIVol=@(.40,.205,.082,.053); AIPrice=@(.010,.002,-.015,-.012); AcqGrow=@(.24,.16,.07,.04)
      SBC=@(.148,.104,.088,.083); Hosting=@(.165,.155,.153,.152); Sales=@(.266,.224,.207,.202); RD=@(.155,.146,.141,.137); GA=@(.052,.046,.043,.042)
      Services=@(.029,.028,.026,.025); ServiceCost=@(1.18,1.08,1.03,1.02); Capex=@(.047,.046,.045,.044); Dep=@(.039,.039,.040,.040)
      Def=@(.600,.572,.510,.449); AR=@(.182,.178,.170,.166); Acq=@(.008,.009,.007,.006)}
    @{ID='B';Name='Governance Standard';Probability=[decimal]'0.25';Years=20;R5=40;R10=78;Moat=$true
      Churn=@(.020,.018,.018,.020); Downs=@(.014,.014,.014,.015); Major=@(.228,.178,.089,.064); Other=@(.135,.120,.074,.050)
      Logos=@(725,940,1190,1580); AIVol=@(.64,.335,.125,.060); AIPrice=@(.020,.010,-.013,-.020); AcqGrow=@(.35,.24,.10,.046)
      SBC=@(.150,.111,.090,.084); Hosting=@(.182,.174,.157,.154); Sales=@(.265,.220,.197,.190); RD=@(.164,.160,.153,.143); GA=@(.052,.046,.041,.040)
      Services=@(.035,.033,.027,.024); ServiceCost=@(1.22,1.14,1.05,1.02); Capex=@(.057,.056,.052,.048); Dep=@(.041,.044,.045,.044)
      Def=@(.599,.560,.490,.430); AR=@(.190,.184,.173,.167); Acq=@(.010,.012,.009,.007)}
    @{ID='C';Name='Interface Capture';Probability=[decimal]'0.15';Years=10;R5=25;R10=36;Moat=$true
      Churn=@(.021,.026,.026,.026); Downs=@(.023,.031,.027,.023); Major=@(.184,.153,.090,.064); Other=@(.100,.085,.065,.044)
      Logos=@(550,610,700,950); AIVol=@(.27,.125,.075,.055); AIPrice=@(-.045,-.040,-.026,-.018); AcqGrow=@(.19,.09,.055,.035)
      SBC=@(.148,.111,.096,.091); Hosting=@(.162,.156,.153,.153); Sales=@(.272,.249,.244,.241); RD=@(.157,.146,.139,.137); GA=@(.055,.052,.047,.045)
      Services=@(.027,.025,.024,.023); ServiceCost=@(1.15,1.10,1.07,1.06); Capex=@(.045,.042,.040,.041); Dep=@(.037,.037,.037,.037)
      Def=@(.586,.524,.468,.423); AR=@(.187,.184,.177,.173); Acq=@(.005,.005,.005,.004)}
    @{ID='D';Name='Workflow Migration';Probability=[decimal]'0.10';Years=10;R5=20;R10=23;Moat=$false
      Churn=@(.024,.072,.056,.056); Downs=@(.040,.034,.030,.030); Major=@(.151,.111,.092,.092); Other=@(.081,.074,.074,.074)
      Logos=@(490,450,610,610); AIVol=@(.22,.13,.08,.08); AIPrice=@(-.065,-.055,-.043,-.043); AcqGrow=@(.16,.07,.045,.045)
      SBC=@(.148,.127,.106,.106); Hosting=@(.166,.174,.174,.174); Sales=@(.279,.287,.267,.267); RD=@(.158,.152,.145,.145); GA=@(.058,.057,.049,.049)
      Services=@(.028,.028,.025,.025); ServiceCost=@(1.20,1.16,1.11,1.11); Capex=@(.045,.038,.040,.040); Dep=@(.039,.037,.036,.036)
      Def=@(.576,.443,.372,.372); AR=@(.193,.205,.191,.191); Acq=@(.002,.002,.003,.003)}
    @{ID='E';Name='Acquisition Unwind';Probability=[decimal]'0.02';Years=10;R5=28;R10=45;Moat=$true
      Churn=@(.021,.025,.024,.024); Downs=@(.017,.022,.019,.017); Major=@(.195,.147,.071,.057); Other=@(.108,.096,.060,.047)
      Logos=@(620,720,810,1130); AIVol=@(.39,.21,.085,.054); AIPrice=@(.000,-.005,-.015,-.012); AcqGrow=@(.08,-.13,.036,.028)
      SBC=@(.150,.115,.094,.086); Hosting=@(.171,.161,.155,.153); Sales=@(.274,.240,.222,.211); RD=@(.162,.155,.144,.140); GA=@(.058,.053,.046,.043)
      Services=@(.030,.029,.026,.025); ServiceCost=@(1.24,1.15,1.06,1.03); Capex=@(.049,.044,.043,.044); Dep=@(.041,.040,.039,.040)
      Def=@(.588,.528,.486,.443); AR=@(.185,.180,.171,.168); Acq=@(.000,.003,.006,.005)}
    @{ID='F';Name='Procurement Restriction';Probability=[decimal]'0.02';Years=20;R5=30;R10=50;Moat=$true
      Churn=@(.027,.031,.022,.023); Downs=@(.021,.021,.017,.015); Major=@(.204,.165,.074,.060); Other=@(.114,.105,.070,.048)
      Logos=@(610,740,870,1200); AIVol=@(.40,.205,.084,.053); AIPrice=@(.007,.000,-.015,-.012); AcqGrow=@(.22,.135,.065,.037)
      SBC=@(.149,.109,.090,.083); Hosting=@(.170,.160,.154,.152); Sales=@(.270,.231,.211,.204); RD=@(.157,.148,.142,.138); GA=@(.060,.050,.045,.042)
      Services=@(.027,.026,.025,.024); ServiceCost=@(1.22,1.11,1.04,1.02); Capex=@(.047,.044,.045,.044); Dep=@(.040,.039,.040,.040)
      Def=@(.570,.544,.502,.446); AR=@(.210,.191,.173,.168); Acq=@(.005,.006,.007,.006)}
    @{ID='G';Name='Creditor Restructuring';Probability=[decimal]'0.01';Years=0;Moat=$false}
)

# Signed simultaneous shifts inside a shared operating assumption are tested once.
# Ranges reflect actionable differences in economics, in the units documented in the accompanying report.
$ranges = @(
    @{Key='LateCoreExpansion';Low=[decimal]-.025;High=[decimal]'0.032'}
    @{Key='EarlyCoreExpansion';Low=[decimal]-.026;High=[decimal]'0.024'}
    @{Key='AIMonetization';Low=[decimal]-.105;High=[decimal]'0.170'}
    @{Key='SalesEfficiency';Low=[decimal]-.025;High=[decimal]'0.035'}
    @{Key='Compensation';Low=[decimal]-.020;High=[decimal]'0.037'}
    @{Key='FutureHosting';Low=[decimal]-.031;High=[decimal]'0.040'}
    @{Key='RDEconomics';Low=[decimal]-.018;High=[decimal]'0.029'}
    @{Key='Administration';Low=[decimal]-.008;High=[decimal]'0.013'}
    @{Key='LogoAcquisition';Low=[decimal]'0.72';High=[decimal]1.32}
    @{Key='Retention';Low=[decimal]-.019;High=[decimal]'0.009'}
    @{Key='Capex';Low=[decimal]-.010;High=[decimal]'0.015'}
    @{Key='Prepay';Low=[decimal]-.095;High=[decimal]'0.080'}
    @{Key='TaxRate';Low=[decimal]'0.222';High=[decimal]'0.289'}
    @{Key='TerminalGrowth';Low=[decimal]'0.025';High=[decimal]'0.040'}
    @{Key='MoatReturn';Low=[decimal]'0.105';High=[decimal]'0.170'}
    @{Key='Refinance';Low=[decimal]-.008;High=[decimal]'0.018'}
    @{Key='Liquidity';Low=[decimal]-.850;High=[decimal]'0.550'}
    @{Key='TaxAssets';Low=[decimal]'0.200';High=[decimal]'0.735'}
    @{Key='Strategic';Low=[decimal]'0.35';High=[decimal]1}
    @{Key='FutureDeals';Low=[decimal]'0.45';High=[decimal]1.65}
    @{Key='DealSynergy';Low=[decimal]-.09;High=[decimal]'0.11'}
    @{Key='ServiceCost';Low=[decimal]-.13;High=[decimal]'0.18'}
    @{Key='GovernanceWeight';Low=[decimal]'0.15';High=[decimal]'0.35'}
    @{Key='WorkflowMigrationWeight';Low=[decimal]'0.05';High=[decimal]'0.20'}
    @{Key='InterfaceWeight';Low=[decimal]'0.10';High=[decimal]'0.25'}
    @{Key='DefaultWeight';Low=[decimal]'0.00';High=[decimal]'0.03'}
    @{Key='Depreciation';Low=[decimal]-.006;High=[decimal]'0.009'}
)

function Get-Option($options, [string]$key, [decimal]$fallback) {
    if ($options.ContainsKey($key)) { return [decimal]$options[$key] }
    return $fallback
}

function Get-Anchor($values, [int]$year) {
    $a = [decimal[]]$values
    if ($year -le 5) { return ($a[0]+($a[1]-$a[0])*($year-1)/4) }
    if ($year -le 10) { return ($a[1]+($a[2]-$a[1])*($year-5)/5) }
    return ($a[2]+($a[3]-$a[2])*($year-10)/10)
}

function Get-OperatingCapital($balance) {
    $assets = $balance.Receivables+$balance.Commissions+$balance.Prepaid+$balance.OtherAssets+
        $balance.Equipment+$balance.LeaseAssets+$balance.Intangibles+$balance.Goodwill+$balance.TaxAssets+$balance.OperatingCash
    $liabilities = $balance.Payables+$balance.Accruals+$balance.Deferred+$balance.LeaseLiabilities+$balance.OtherLiabilities
    return ($assets-$liabilities)
}

function Get-Opening($options) {
    $opCash = $minimumCash+$foreignCashReserve
    $sepOp = $sep.Clone()
    $sepOp.OperatingCash = $opCash
    $v = @{}
    foreach ($k in $fy26Close.Keys) { $v[$k] = $sep[$k]+($fy26Close[$k]-$sep[$k])*$preDateFraction }
    $v.OperatingCash = $opCash
    $v.Debt = $sep.Debt
    $deltaOp = (Get-OperatingCapital $v)-(Get-OperatingCapital $sepOp)
    $q4Rev = $q4Subscription+$q4Services
    $q4SBC = $q4Rev*$q4SbcRatio
    $q4Ebit = $q4Rev*$q4NonGaapMargin-$q4SBC-$q4IntangibleAmort-$q4OperatingAdjustments
    $q4NI = ($q4Ebit-$q4Interest)*(1-$q4BookTax)
    # Change in operating capital already includes D&A, capex, cash tax timing and noncash working capital.
    $stubCash = ($q4NI+$q4SBC-$q4SbcWithholding-$q4AcqCash)*$preDateFraction-$deltaOp
    $excess = $sep.CashAndSecurities-$opCash+$stubCash+
        $sep.Strategic*(Get-Option $options 'Strategic' $strategicRealization)+(Get-Option $options 'Liquidity' $q4LiquidityAdjustment)
    return @{Balance=$v; Excess=$excess; PreDateCash=$stubCash; Q4OperatingIncome=$q4Ebit; Q4NetIncome=$q4NI
        OpeningOperatingCapital=(Get-OperatingCapital $v); OpeningEquity=((Get-OperatingCapital $v)-$v.Debt)}
}

function Invoke-Case($case, $opening, [decimal]$discount, $options, [bool]$noBorrow, [bool]$holdRatios) {
    if ($case.Years -eq 0) {
        # Severely stressed business sale: selling price net of assumed future fulfillment burden,
        # plus surviving cash/financial assets, less senior priority, funded debt and transaction costs.
        $recovery = [decimal]5+[decimal]2-[decimal]'7.524'-[decimal]'1.3'
        return [pscustomobject]@{ID=$case.ID;Name=$case.Name;Probability=$case.Probability;Value=[decimal]0;Unfloored=$recovery/$shares;Recovery=$recovery;Years=0}
    }
    $g = Get-Option $options 'TerminalGrowth' $gBase
    $Rend = $discount
    if ($case.Moat) { $Rend=Get-Option $options 'MoatReturn' $moatReturn }
    if (($g -ge $discount) -or ($Rend -le $g)) { throw 'Terminal economics are invalid.' }
    $loanShare = $L
    if ($noBorrow) { $loanShare=[decimal]0 }
    $balance = $opening.Balance.Clone()
    $debt = $balance.Debt
    $bookEquity = $opening.OpeningEquity
    $openingCap = $opening.OpeningOperatingCapital
    $taxPool = Get-Option $options 'TaxAssets' $cashTaxAssetPool
    $taxPool = [Math]::Min($taxPool,$balance.TaxAssets)
    $tax = Get-Option $options 'TaxRate' $taxRate
    $discountFactor = [decimal]1
    $priorRevenue = $baseFY26
    $priorQ4Sub = $q4Subscription
    $priorQ4Svc = $q4Services
    $core = $openingCore
    $ai = $openingAI
    $acquired = $openingAcquired
    $customers = [decimal]$openingCustomers
    $majorCustomers = [decimal]$openingMajorCustomers
    $newAcqVintages = [System.Collections.Generic.List[decimal]]::new()
    $records = [System.Collections.Generic.List[object]]::new()
    $pv = [decimal]0
    $priorFiscalAmort = $q4IntangibleAmort
    $preFade = $null
    $fadeYear = 10
    if ($case.Years -eq 10) { $fadeYear = 5 }

    for ($t=1; $t -le $case.Years; $t++) {
        $churn = (Get-Anchor $case.Churn $t)-(Get-Option $options 'Retention' 0)*[Math]::Min([decimal]1,[decimal]$t/4)
        $downs = Get-Anchor $case.Downs $t
        $earlyAdj = (Get-Option $options 'EarlyCoreExpansion' 0)*[Math]::Max([decimal]0,(8-[decimal]$t)/7)
        $lateAdj = (Get-Option $options 'LateCoreExpansion' 0)*[Math]::Min(1,[Math]::Max([decimal]0,([decimal]$t-4)/6))
        $expansion = $majorRevenueWeight*(Get-Anchor $case.Major $t)+(1-$majorRevenueWeight)*(Get-Anchor $case.Other $t)+$earlyAdj+$lateAdj
        $logos = (Get-Anchor $case.Logos $t)*(Get-Option $options 'LogoAcquisition' 1)
        $newACV = $logos*($newMajorMix*$startingMajorACV+(1-$newMajorMix)*$startingOtherACV)
        $aiVolume = (Get-Anchor $case.AIVol $t)+(Get-Option $options 'AIMonetization' 0)*[Math]::Max([decimal]'0.20',(19-[decimal]$t)/18)
        $aiPrice = Get-Anchor $case.AIPrice $t
        $acqGrowth = (Get-Anchor $case.AcqGrow $t)+(Get-Option $options 'DealSynergy' 0)*[Math]::Max([decimal]'0.15',(13-[decimal]$t)/12)
        $nativeCore = $core*(1-$churn)*(1-$downs)*(1+$expansion)+$newACV
        $nextAI = $ai*(1+$aiVolume)*(1+$aiPrice)
        $nextAcquired = $acquired*(1+$acqGrowth)
        $capexRatio = (Get-Anchor $case.Capex $t)+(Get-Option $options 'Capex' 0)*[Math]::Min([decimal]1,[decimal]$t/5)
        $depRatio = (Get-Anchor $case.Dep $t)+(Get-Option $options 'Depreciation' 0)*[Math]::Min([decimal]1,[decimal]$t/5)
        $preliminaryBook = ($core+$ai+$acquired+$nativeCore+$nextAI+$nextAcquired)/2
        $dealSpend = $preliminaryBook*(Get-Anchor $case.Acq $t)*(Get-Option $options 'FutureDeals' 1)
        $nextAcquired += $dealSpend/$acquisitionSalesMultiple
        $serviceRatio = Get-Anchor $case.Services $t
        $hostLicenseRatio = $initialHostRatio - [Math]::Min([decimal]$t/1800,[decimal]'0.010')
        $fiscalSub = ($core+$ai+$acquired+$nativeCore+$nextAI+$nextAcquired)/2*(1+$hostLicenseRatio)
        $fiscalService = $fiscalSub*$serviceRatio/(1-$serviceRatio)
        $q4Sub = ($nativeCore+$nextAI+$nextAcquired)*(1+$hostLicenseRatio)/4
        $q4Svc = $fiscalService/4
        $sub = $fiscalSub+$postDateFraction*($priorQ4Sub-$q4Sub)
        $service = $fiscalService+$postDateFraction*($priorQ4Svc-$q4Svc)
        $revenue = $sub+$service
        $growth = $revenue/$priorRevenue-1
        $customers = $customers*(1-$churn)+$logos
        $majorCustomers = $majorCustomers*(1-$churn)+$logos*$newMajorMix+
            ($customers-$majorCustomers)*$expansion*[decimal]'0.038'
        $oldAmort = [decimal]0
        if ($t -le $fixedPurchaseAmort.Count) { $oldAmort=$fixedPurchaseAmort[$t-1] }
        $oldAmortForPeriod = $oldAmort+$postDateFraction*($priorFiscalAmort-$oldAmort/4)
        $newAmort = [decimal]0
        for ($v=[Math]::Max(0,$newAcqVintages.Count-$acquisitionLife); $v -lt $newAcqVintages.Count; $v++) {
            $newAmort += $newAcqVintages[$v]*[decimal]'0.60'/$acquisitionLife
        }
        $newAcqVintages.Add($dealSpend)
        $intangibleAmort = [Math]::Min($oldAmortForPeriod+$newAmort,$balance.Intangibles)
        $marginPhase = [Math]::Min([decimal]1,[decimal]$t/9)
        $sbcRatio = (Get-Anchor $case.SBC $t)+(Get-Option $options 'Compensation' 0)*$marginPhase
        $hostingRatio = (Get-Anchor $case.Hosting $t)+(Get-Option $options 'FutureHosting' 0)*$marginPhase
        $salesRatio = (Get-Anchor $case.Sales $t)+(Get-Option $options 'SalesEfficiency' $newSalesCostEvidence)*$marginPhase
        $rdRatio = (Get-Anchor $case.RD $t)+(Get-Option $options 'RDEconomics' 0)*$marginPhase
        $gaRatio = (Get-Anchor $case.GA $t)+(Get-Option $options 'Administration' 0)*$marginPhase
        $serviceCostRatio = (Get-Anchor $case.ServiceCost $t)+(Get-Option $options 'ServiceCost' 0)*$marginPhase
        $arRatio = Get-Anchor $case.AR $t
        $deferRatio = (Get-Anchor $case.Def $t)+(Get-Option $options 'Prepay' 0)*[Math]::Min([decimal]1,[decimal]$t/8)
        $commRatio = [decimal]'0.111' - [Math]::Min([decimal]$t/1250,[decimal]'0.014')
        $prepaidRatio = [decimal]'0.064' - [Math]::Min([decimal]$t/1650,[decimal]'0.010')
        $apRatio = [decimal]'0.017'
        $accrualRatio = [decimal]'0.117' - [Math]::Min([decimal]$t/2700,[decimal]'0.006')
        $ratios = @{Sbc=$sbcRatio;Host=$hostingRatio;Sales=$salesRatio;Rd=$rdRatio;Ga=$gaRatio
            SvcCost=$serviceCostRatio; Capex=$capexRatio;Dep=$depRatio;AR=$arRatio;DR=$deferRatio
            Comm=$commRatio;Prepaid=$prepaidRatio;AP=$apRatio;Accrual=$accrualRatio}
        if ($t -eq $fadeYear) { $preFade=$ratios.Clone() }
        if ($holdRatios -and ($t -gt $fadeYear)) { $ratios=$preFade }
        $eventCost = [decimal]0
        if ($case.ID -eq 'E' -and $t -le 3) { $eventCost=[decimal[]]@(.12,.29,.14) | Select-Object -Skip ($t-1) -First 1 }
        if ($case.ID -eq 'F' -and $t -le 3) { $eventCost=[decimal[]]@(.15,.14,.06) | Select-Object -Skip ($t-1) -First 1 }
        $supportHosting = $sub*$ratios.Host
        $servicesCost = $service*$ratios.SvcCost
        $sales = $revenue*$ratios.Sales
        $rdSpend = $revenue*$ratios.Rd
        $ga = $revenue*$ratios.Ga+$eventCost
        $sbc = $revenue*$ratios.Sbc
        $depreciation = [Math]::Min($revenue*$ratios.Dep,$balance.Equipment+$revenue*$ratios.Capex)
        $capex = $revenue*$ratios.Capex
        $ebit = $revenue-$supportHosting-$servicesCost-$sales-$rdSpend-$ga-$sbc-$depreciation-$intangibleAmort
        if ($holdRatios -and ($t -gt $fadeYear)) {
            # Freeze the total GAAP-style margin and total D&A ratio; normalize G&A to reconcile cost rows.
            $fixedDandA = $preFade.TotalDA*$revenue
            $depreciation = [Math]::Min([Math]::Max([decimal]0,$fixedDandA-$intangibleAmort),$balance.Equipment+$capex)
            $ebit = $preFade.EbitMargin*$revenue
            $ga = $revenue-$supportHosting-$servicesCost-$sales-$rdSpend-$sbc-$depreciation-$intangibleAmort-$ebit
        }
        if ($t -eq $fadeYear) {
            $preFade.EbitMargin=$ebit/$revenue
            $preFade.TotalDA=($depreciation+$intangibleAmort)/$revenue
        }
        $interestRate = $debtMatureRates[$case.ID]+(Get-Option $options 'Refinance' $refiSpreadAdjustment)
        if ($t -le $debtPeriod1Rates.Count) {
            $interestRate = $debtPeriod1Rates[$t-1]+($debtMatureRates[$case.ID]-[decimal]'0.052')*($t-1)/4+
                (Get-Option $options 'Refinance' $refiSpreadAdjustment)*($t-1)/4
        }
        $interest = $debt*$interestRate
        $periodTaxRate = $tax+[Math]::Max([decimal]0,[decimal]'0.025'-(([decimal]$t-1)*[decimal]'0.008'))
        $pretax = $ebit-$interest
        $bookTax = [Math]::Max([decimal]0,$pretax*$periodTaxRate)
        $taxUse = [Math]::Max([decimal]0,[Math]::Min([Math]::Min($taxPool,$bookTax*[decimal]'0.38'),[decimal]'0.15'))
        $taxPool -= $taxUse
        $ni = $pretax-$bookTax

        $beginWorking = $balance.OperatingCash+$balance.Receivables+$balance.Commissions+$balance.Prepaid+$balance.OtherAssets+
            $balance.LeaseAssets-$balance.Payables-$balance.Accruals-$balance.Deferred-$balance.LeaseLiabilities-$balance.OtherLiabilities
        $balance.OperatingCash = ($minimumCash+$foreignCashReserve)*$revenue/$baseFY26
        $balance.Receivables = $revenue*$ratios.AR
        $balance.Commissions = $revenue*$ratios.Comm
        $balance.Prepaid = $revenue*$ratios.Prepaid
        $balance.OtherAssets = [decimal]'0.460'*$revenue/$baseFY26
        $balance.LeaseAssets = [decimal]'0.789'*$revenue/$baseFY26
        $balance.Payables = $revenue*$ratios.AP
        $balance.Accruals = $revenue*$ratios.Accrual
        $balance.Deferred = $revenue*$ratios.DR
        $balance.LeaseLiabilities = [decimal]'0.905'*$revenue/$baseFY26
        $balance.OtherLiabilities = [decimal]'0.590'*$revenue/$baseFY26
        $balance.Equipment += $capex-$depreciation
        $balance.Intangibles += $dealSpend*[decimal]'0.60'-$intangibleAmort
        $balance.Goodwill += $dealSpend*[decimal]'0.40'
        $balance.TaxAssets -= $taxUse
        $endWorking = $balance.OperatingCash+$balance.Receivables+$balance.Commissions+$balance.Prepaid+$balance.OtherAssets+
            $balance.LeaseAssets-$balance.Payables-$balance.Accruals-$balance.Deferred-$balance.LeaseLiabilities-$balance.OtherLiabilities
        $workInvestment = $endWorking-$beginWorking
        $otherInvestment = $dealSpend-$taxUse
        $da = $depreciation+$intangibleAmort
        $netInvestment = $capex-$da+$workInvestment+$otherInvestment
        $netBorrow = [Math]::Max(-$debt,$loanShare*$netInvestment)
        $endDebt = $debt+$netBorrow
        $ocf = $ni-$netInvestment+$netBorrow
        $endEquity = $bookEquity+$ni-$ocf
        $endCapital = Get-OperatingCapital $balance
        $opLiab = $balance.Payables+$balance.Accruals+$balance.Deferred+$balance.LeaseLiabilities+$balance.OtherLiabilities
        $opAssets = $endCapital+$opLiab
        $bsCheck = $opAssets-($opLiab+$endDebt+$endEquity)
        if ([Math]::Abs($bsCheck) -gt [decimal]'0.00000001' -or
            [Math]::Abs(($endCapital-$openingCap)-$netInvestment) -gt [decimal]'0.00000001') {
            throw "Balance sheet or investment walk failed for $($case.ID) period $t. BS $bsCheck; IC $endCapital opening $openingCap; investment $netInvestment; WC $workInvestment; other $otherInvestment; DA $da. Deal $dealSpend. Taxuse $taxUse. Intangibles $($balance.Intangibles). Goodwill $($balance.Goodwill). Pretax $pretax."
        }
        $discountFactor *= 1+$discount
        $presentCF = $ocf/$discountFactor
        $pv += $presentCF
        $records.Add([pscustomobject]@{
            ID=$case.ID; T=$t; Date=$valuationDate.AddYears($t).ToString('yyyy-MM-dd')
            Revenue=$revenue; Sub=$sub; Services=$service; Growth=$growth; FiscalRevenue=$fiscalSub+$fiscalService
            CoreACV=$nativeCore; AIACV=$nextAI; AcquiredACV=$nextAcquired; Customers=$customers; MajorCustomers=$majorCustomers
            CoreChurn=$churn; CoreDownsell=$downs; Expansion=$expansion; NewLogos=$logos; NewACV=$newACV
            AIVolumeIncrease=$aiVolume; AIPriceChange=$aiPrice; AcquiredOrganicGrowth=$acqGrowth
            SupportHosting=$supportHosting; ServicesCost=$servicesCost; Sales=$sales; RD=$rdSpend; GA=$ga; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; BookTax=$bookTax; CashTax=$bookTax-$taxUse; NI=$ni
            Depreciation=$depreciation; IntangibleAmort=$intangibleAmort; DA=$da; Capex=$capex; WCI=$workInvestment
            DealSpend=$dealSpend; TaxAssetUse=$taxUse; Other=$otherInvestment; Investment=$netInvestment; Borrow=$netBorrow
            OwnerCF=$ocf; PV=$presentCF; DiscountFactor=$discountFactor
            OperatingCash=$balance.OperatingCash; AR=$balance.Receivables; Commissions=$balance.Commissions; Prepaid=$balance.Prepaid
            OtherAssets=$balance.OtherAssets; PPE=$balance.Equipment; LeaseAssets=$balance.LeaseAssets
            Intangibles=$balance.Intangibles; Goodwill=$balance.Goodwill; TaxAssets=$balance.TaxAssets
            Payables=$balance.Payables; Accruals=$balance.Accruals; Deferred=$balance.Deferred; LeaseLiab=$balance.LeaseLiabilities
            OtherLiab=$balance.OtherLiabilities; Assets=$opAssets; OpLiab=$opLiab; Debt=$endDebt; Equity=$endEquity; BalanceCheck=$bsCheck
        })
        $priorRevenue = $revenue
        $priorQ4Sub = $q4Sub
        $priorQ4Svc = $q4Svc
        $priorFiscalAmort = $oldAmort/4
        $core = $nativeCore
        $ai = $nextAI
        $acquired = $nextAcquired
        $openingCap = $endCapital
        $bookEquity = $endEquity
        $debt = $endDebt
    }
    $last = $records[$records.Count-1]
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalInterest = $debt*($debtMatureRates[$case.ID]+(Get-Option $options 'Refinance' $refiSpreadAdjustment))
    $terminalNOPAT = $terminalEBIT*(1-$tax)
    $terminalNI = ($terminalEBIT-$terminalInterest)*(1-$tax)
    $terminalInvestment = ($g/$Rend)*$terminalNOPAT
    $terminalBorrow = $loanShare*$terminalInvestment
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($discount-$g)
    $pvTerminal = $terminalValue/$discountFactor
    $unfloored = ($pv+$pvTerminal+$opening.Excess)/$shares
    return [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Years=$case.Years; Value=[Math]::Max([decimal]0,$unfloored)
        Unfloored=$unfloored; PVExplicit=$pv; PVTerminal=$pvTerminal; Excess=$opening.Excess
        LastRevenue=$last.Revenue; LastGrowth=$last.Growth; LastMargin=$last.Margin; R=$Rend; G=$g; ReinvestPct=$g/$Rend
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalOwnerCF=$terminalOwner; TerminalValue=$terminalValue
        P5Revenue=$records[4].Revenue; P10Revenue=$records[9].Revenue; ResearchP5=$case.R5;ResearchP10=$case.R10
        Records=$records; PreFadeYear=$fadeYear
    }
}

function Invoke-Valuation($options, [decimal]$discount, [bool]$noBorrow=$false, [bool]$holdRatios=$false) {
    $opening = Get-Opening $options
    $values = @()
    $total = [decimal]0
    $weights = @{}
    foreach ($case in $cases) { $weights[$case.ID]=$case.Probability }
    $weights.B = Get-Option $options 'GovernanceWeight' $weights.B
    $weights.C = Get-Option $options 'InterfaceWeight' $weights.C
    $weights.D = Get-Option $options 'WorkflowMigrationWeight' $weights.D
    $weights.G = Get-Option $options 'DefaultWeight' $weights.G
    $weights.A = 1-$weights.B-$weights.C-$weights.D-$weights.E-$weights.F-$weights.G
    foreach ($case in $cases) {
        $result = Invoke-Case $case $opening $discount $options $noBorrow $holdRatios
        $result.Probability = $weights[$case.ID]
        $values += $result
        $total += $result.Value*$result.Probability
    }
    return [pscustomobject]@{Values=$values;Weighted=$total;Opening=$opening}
}

if (([decimal]'1.1'*[decimal]'1.1') -ne [decimal]'1.21') { throw 'Known compounding check failed.' }
$probability = [decimal]0
foreach ($case in $cases) { $probability += $case.Probability }
if ($probability -ne 1) { throw "Probabilities do not sum to one: $probability" }
$baseOptions = @{}
$base = Invoke-Valuation $baseOptions $r

if ($Mode -eq 'Ranges') {
    $rangeRows = foreach ($range in $ranges) {
        $lower = Invoke-Valuation @{$range.Key=$range.Low} $r
        $upper = Invoke-Valuation @{$range.Key=$range.High} $r
        [pscustomobject]@{Key=$range.Key; InputLow=$range.Low; InputHigh=$range.High
            ValueLow=$lower.Weighted; ValueHigh=$upper.Weighted; Swing=[Math]::Abs($lower.Weighted-$upper.Weighted)}
    }
    $rangeRows | Sort-Object Swing -Descending | Format-Table -AutoSize
    if ($Export) { $rangeRows | Sort-Object Swing -Descending | Export-Csv -LiteralPath '02-model-assumption-ranges.csv' -NoTypeInformation }
    return
}

$minus = Invoke-Valuation $baseOptions ($r-[decimal]'0.01')
$plus = Invoke-Valuation $baseOptions ($r+[decimal]'0.01')
$noBorrow = Invoke-Valuation $baseOptions $r $true
$hold = Invoke-Valuation $baseOptions $r $false $true
Write-Output ('r={0}; g={1}; L={2}; shares={3}; excess={4}; opening debt={5}; latest capital={6}; predate cash={7}; Q4 EBIT={8}; opening capital={9}' -f
    $r,$gBase,$L,$shares,$base.Opening.Excess,$sep.Debt,$latestCapital,$base.Opening.PreDateCash,
    $base.Opening.Q4OperatingIncome,$base.Opening.OpeningOperatingCapital)
Write-Output ('FY24 invested capital={0}; FY25 capital={1}; FY25 average-capital ROIC={2:P2}; interim end-capital TTM ROIC={3:P2}' -f
    $fy24Capital,$fy25Capital,([decimal]1.824*[decimal]'0.77'/(($fy24Capital+$fy25Capital)/2)),
    ([decimal]1.493*[decimal]'0.75'/$latestCapital))
Write-Output ('Matched TTM ROIC={0:P2}; Salesforce FY26 ROIC benchmark={1:P2}' -f ([decimal]1.493*[decimal]'0.75'/(($sep25Capital+$latestCapital)/2)),
    ([decimal]8.331*[decimal]'0.75'/(($crmFY25Capital+$crmFY26Capital)/2)))
$summary = for ($i=0; $i -lt $base.Values.Count; $i++) {
    $v = $base.Values[$i]
    [pscustomobject]@{
        ID=$v.ID; Probability=$v.Probability; Years=$v.Years; Value=$v.Value; Unfloored=$v.Unfloored;
        P5=$v.P5Revenue; P10=$v.P10Revenue; LastRevenue=$v.LastRevenue; LastGrowth=$v.LastGrowth; LastMargin=$v.LastMargin
        R=$v.R; ReinvestPct=$v.ReinvestPct; PVExplicit=$v.PVExplicit; PVTerminal=$v.PVTerminal
        Minus100=$minus.Values[$i].Value; Plus100=$plus.Values[$i].Value; NoNewBorrowing=$noBorrow.Values[$i].Value
        HoldRatios=$hold.Values[$i].Value
    }
}
$summary | Format-Table -AutoSize
Write-Output ('Weighted base={0}; minus100={1}; plus100={2}; no new borrow={3}; held ratios={4}' -f
    $base.Weighted,$minus.Weighted,$plus.Weighted,$noBorrow.Weighted,$hold.Weighted)
if ($Mode -eq 'Full') {
    $base.Values | Select-Object ID,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalOwnerCF,TerminalValue | Format-Table -AutoSize
    foreach ($v in $base.Values) {
        if ($v.Years -eq 0) { continue }
        Write-Output ("Outcome "+$v.ID)
        $v.Records | Select-Object T,Revenue,Sub,Services,Margin,EBIT,Interest,BookTax,NI,DA,Capex,WCI,Other,Borrow,OwnerCF,PV,Assets,OpLiab,Debt,Equity | Format-Table -AutoSize
    }
}
if ($Export) {
    $summary | Export-Csv -LiteralPath '02-model-values.csv' -NoTypeInformation
    $base.Values | Select-Object ID,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalOwnerCF,TerminalValue,PVTerminal | Export-Csv -LiteralPath '02-model-terminal.csv' -NoTypeInformation
    $base.Values | Where-Object Years -GT 0 | ForEach-Object { $_.Records } | Export-Csv -LiteralPath '02-model-annual.csv' -NoTypeInformation
}













