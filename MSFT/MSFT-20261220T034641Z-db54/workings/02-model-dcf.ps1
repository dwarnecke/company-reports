param([switch]$WriteTables, [switch]$FlatComputeCost)
$ErrorActionPreference = 'Stop'

# USD billions, December 19 2026 Central. Sources are keyed in 02-model-assumptions.md.
$treasury = 0.0498d
$premium = 0.0462d
$g = 0.0325
$shares = 7.446194552
$valuationDate = [datetime]'2026-12-19'
$sept = @{ Equity=470.509; Bond=35.481; FinanceLease=70.973; Liquid=64.509; EquityInvestments=37.808; RestrictedShort=4.000; RestrictedLong=8.600; OtherEquityMethod=12.400; PPandE=346.844; Intangible=17.751; Goodwill=119.646; OtherLongAsset=41.039; OperatingLeaseAsset=30.178; OperatingLeaseDebt=27.477; Liabilities=308.894; AR=62.084; Inventory=1.835; Prepaids=57.709; SupplierReceivables=35.700; Payables=42.625; CapitalPayables=26.500; Unearned=69.563; TaxAccrual=29.235 }
$cashBridge = @{ DaysElapsed=80; DecemberDays=92; BondProceeds=24.912; BondCarryingAdd=24.877; QuarterlyCFO=44.0; QuarterlyCashCapex=43.0; QuarterlyFinanceAdd=9.0; QuarterlyFinancePrincipal=1.2; QuarterlyBuybacksCash=4.0; DividendPaid=7.277; QuarterlyPPandEDepreciation=13.0; QuarterlyIntangibleAmort=1.0; OpeningCashMinimum=15.0; ComputeFraction=0.49; OpeningTangibleOther=14.0; QuarterlySupplierDeployment=4.0; DecemberAR=70.0; DecemberInventory=1.9; DecemberOtherCurrent=23.0; DecemberTradeAP=17.5; DecemberCapitalAP=28.0; DecemberDeferredRevenue=74.0 }
$assets = @{ OpenAIPostMoney=852.0; OpenAIRoundCommitment=122.0; OldOwnership=0.27; SaleAndTaxFactor=0.65; UnfundedCommitment=1.0; OtherRealization=0.80 }
$commercialTerms = @{ FeeFraction=.12; FeeSunsetPeriod=5; LicenseTransitionPeriod=7; CompetingModelTransition=.02 }
$peer = @{ AdobeEquity=@(12.161,11.623); AdobeDebt=@(6.092,6.210); AdobeLiquid=@(5.947,6.595); AdobeEBIT=9.428; AdobePretax=9.393; AdobeTax=2.100; AWSSales=46.0; AWSEBIT=17.8 }
$assumedQuarterKeys = @('Core','AI','Lab','Suite','Agents','License','Industry','Support','Search','Content','Console','OEM','Device')
# The five quarters straddling the valuation period. Financial disclosures report the two segments and eight product groupings.
$quarterly = @(
    [pscustomobject]@{ Label='Dec 2026'; Days=12; Denominator=92; Products=@(15.50,9.10,11.60,24.20,4.40,8.20,5.25,2.15,6.85,5.40,0.80,2.65,0.45); Capex=52.0 },
    [pscustomobject]@{ Label='Mar 2027'; Days=90; Denominator=90; Products=@(16.35,10.10,12.10,25.00,5.00,7.85,5.55,2.05,6.75,4.85,0.60,2.55,0.45); Capex=55.0 },
    [pscustomobject]@{ Label='Jun 2027'; Days=91; Denominator=91; Products=@(18.00,11.55,13.40,28.10,6.20,8.30,6.10,2.45,7.15,4.80,0.55,2.63,0.47); Capex=60.0 },
    [pscustomobject]@{ Label='Sep 2027'; Days=92; Denominator=92; Products=@(18.85,12.45,14.20,28.70,6.10,8.90,6.45,2.35,7.25,4.53,0.47,2.55,0.47); Capex=61.0 },
    [pscustomobject]@{ Label='Dec 2027'; Days=80; Denominator=92; Products=@(21.20,14.00,14.80,29.10,7.40,9.00,7.75,2.55,7.70,5.25,0.65,2.95,0.50); Capex=63.0 }
)
$decemberCostGuide = @{ Cogs=32.8; Opex=18.55; DA=14.0; DepreciationInCogs=0.84; EnterpriseShare=0.77 }
# Variable delivery expense per dollar of revenue, excluding D&A. Includes allocated operating rent.
$deliveryBase = @(0.205,0.320,0.305,0.120,0.280,0.086,0.230,0.420,0.335,0.345,0.895,0.115,0.775)
# Replacement capacity can be bought at lower real cost as new silicon and scheduling improve.
# The mature dollar factors retain a sizable allowance for memory, power and newer model requirements.
$matureReplacement = @{ A=.65; B=.60; C=.58; D=.66; E=.65; F=.66; G=.71 }
$matureNewCapacity = @{ A=.70; B=.65; C=.60; D=.72; E=.68; F=.75; G=.72 }
# Growth rates for years 2–5 and 6–10, in percent. Each product's revenue uses a volume/seat index
# times its yield. The independent yield splits below do not imply observability of absolute units.
$yield12 = @(0,-11,-4,2.1,-5,-1,2,2,1.5,1.3,-1,0.75,0.7)
$yieldMature = @(0,-4,-1,1.65,-2,0,1.40,1.35,1.0,1.2,0,1,1)
$basicIncomeTax = @{ BookFirst=0.20; BookLong=0.21; Statutory=0.21; CashRates=@(0.170,0.183,0.199,0.222,0.222,0.219,0.216,0.213); NOLBenefit=@(0.25,0.20,0.10,0.05); IRSYear=5; IRSPayment=12.0 }
$tradeRatios = @{ ARCoreStart=0.173; ARCoreLong=0.164; ARLabStart=0.20; ARLabLong=0.19; InventoryConsumer=0.031; PrepayStart=0.054; PrepayLong=0.045; TradeAPStart=0.044; TradeAPLong=0.047; CapAPStart=0.070; CapAPLong=0.036; UnearnedStart=0.174; UnearnedLong=0.169; OtherLiabStart=0.064; OtherLiabLong=0.060; SupplierStart=0.27; CashRatio=0.035 }
$recurring = @{ AResearchStart=0.088; AResearchLong=0.073; CResearchStart=0.060; CResearchLong=0.052; ASalesStart=0.067; ASalesLong=0.055; CSalesStart=0.086; CSalesLong=0.075; AAdminStart=0.020; AAdminLong=0.016; CAdminStart=0.027; CAdminLong=0.025; SbcStart=0.034; SbcLong=0.032; ADACogs=0.84; CDACogs=0.83; DeviceCapex=0.044; DeviceIntangible=0.019; EnterpriseIntangible=0.0022; ExistingComputeLife=5.0; ExistingSiteLife=12.5; ExistingDeviceLife=4.5; ExistingIntangibleLife=6.3; NewSiteLife=15.0; NewDeviceLife=6.0; NewIntangibleLife=7.0 }
$scenarios = @(
    @{ Id='A'; Name='Enterprise Cloud Migration'; Probability=.35d; Years=20; R=.135; P5=625; P10=955; Rate1=@(15,25,9,5,17,-3,9,5,7,4,-2,7,2); Rate2=@(10,12,1,4,12,-4,8,4,5,3,0,3,2); YieldAI=0; YieldSuite=0; First=@(1,1,1,1,1,1,1,1,1,1,1,1,1); CapFloor=@(207,191,179,169); ComputeLife=5.1; Turns=@(1.45,2.75,2.15,1.55); OpShift=@(-.012,-.020,-.012,-.004,-.027); ExtraRD=.000; SalesShift=.000; SupplierLong=.115; DebtCoupon=.045; OpenAIFactor=1.0; AssetEvent=0; ExitCost=@(0,0,0,0); Impair=@(0,0,0); LongMarginGrowth=0.043 },
    @{ Id='B'; Name='Paid Agent Workflows'; Probability=.20d; Years=20; R=.155; P5=790; P10=1360; Rate1=@(19,35,13,6,42,-2,16,10,10,5,0,7,3); Rate2=@(11,16,3,4.5,21,-3,12,7,6,4,1,4,2); YieldAI=1; YieldSuite=1; First=@(1.005,1.03,1,1,1.07,1,1.015,1,1.005,1,1,1,1); CapFloor=@(263,274,280,278); ComputeLife=4.8; Turns=@(1.47,3.12,2.19,1.70); OpShift=@(-.020,-.039,-.019,-.007,-.060); ExtraRD=.008; SalesShift=.003; SupplierLong=.120; DebtCoupon=.047; OpenAIFactor=1.0; AssetEvent=0; ExitCost=@(0,0,0,0); Impair=@(0,0,0); LongMarginGrowth=0.044 },
    @{ Id='C'; Name='AI Capacity Glut'; Probability=.15d; Years=10; R=.120; P5=495; P10=665; Rate1=@(9,8,-3,3,9,-2,5,2,4,2,-8,6,1); Rate2=@(7,10,2,3,9,-3,6,3,5,3,-1,3,2); YieldAI=-6; YieldSuite=-0.4; First=@(1,.975,1,1,.99,1,1,1,1,1,1,1,1); CapFloor=@(191,140,113,105); ComputeLife=4.3; Turns=@(1.16,1.80,1.50,1.18); OpShift=@(.015,.037,.025,.000,.002); ExtraRD=-.005; SalesShift=.000; SupplierLong=.071; DebtCoupon=.052; OpenAIFactor=.64; AssetEvent=0; ExitCost=@(0,7,4,1); Impair=@(0,24,9); LongMarginGrowth=0.048 },
    @{ Id='D'; Name='Forced Licensing Parity'; Probability=.10d; Years=10; R=.115; P5=580; P10=790; Rate1=@(13,19,8,4.3,12,-9,7,4,6,3,-3,5,1); Rate2=@(8,11,2,3.5,9,-6,6,3,4,3,-2,3,1); YieldAI=-1; YieldSuite=-1.5; First=@(1,1,1,1,1,1,1,1,1,1,1,1,1); CapFloor=@(202,181,158,149); ComputeLife=5; Turns=@(1.35,2.35,2.09,1.45); OpShift=@(.019,-.008,-.006,.016,-.002); ExtraRD=.003; SalesShift=.008; SupplierLong=.103; DebtCoupon=.047; OpenAIFactor=.92; AssetEvent=0; ExitCost=@(0,2,3,1); Impair=@(0,0,0); LongMarginGrowth=0.048 },
    @{ Id='E'; Name='Lab Credit Break'; Probability=.07d; Years=20; R=.132; P5=540; P10=805; Rate1=@(13,22,7,5,14,-3,8,4,6,3,-3,6,2); Rate2=@(10,11,4,4,10,-4,7,4,5,3,0,3,2); YieldAI=-2; YieldSuite=0; First=@(1,.991,1,1,1,1,1,1,1,1,1,1,1); CapFloor=@(193,154,148,143); ComputeLife=4.9; Turns=@(1.38,2.35,1.80,1.45); OpShift=@(-.005,.008,.050,-.004,-.019); ExtraRD=.002; SalesShift=.001; SupplierLong=.096; DebtCoupon=.050; OpenAIFactor=.06; AssetEvent=2; ExitCost=@(0,6.5,3,0); Impair=@(0,19,4); LongMarginGrowth=0.043 },
    @{ Id='F'; Name='Agent Platform Bypass'; Probability=.07d; Years=10; R=0; P5=530; P10=680; Rate1=@(12,16,3,1,2,-6,5,3,3,2,-4,4,2); Rate2=@(8,9,1,1.5,4,-4,5,3,3,2,-2,1,1); YieldAI=-2; YieldSuite=-2.9; First=@(1,1,1,1,.99,1,1,1,1,1,1,1,1); CapFloor=@(199,173,151,139); ComputeLife=5; Turns=@(1.30,2.20,1.90,1.10); OpShift=@(.009,.012,.014,.024,.061); ExtraRD=.003; SalesShift=.010; SupplierLong=.095; DebtCoupon=.049; OpenAIFactor=.84; AssetEvent=0; ExitCost=@(0,2,4,2); Impair=@(0,0,4); LongMarginGrowth=0.047 },
    @{ Id='G'; Name='Power Connection Delays'; Probability=.05d; Years=20; R=.127; P5=565; P10=865; Rate1=@(12,17,4,5,18,-3,8,4,6,3,-2,6,2); Rate2=@(10,14,4,4,12,-3,8,4,5,3,0,3,2); YieldAI=3; YieldSuite=0; First=@(.95,.90,.94,1,.98,1,1,1,1,1,1,1,1); CapFloor=@(192,181,190,185); ComputeLife=5.1; Turns=@(1.60,2.95,2.25,1.55); OpShift=@(.001,.002,.004,-.004,-.025); ExtraRD=.002; SalesShift=.001; SupplierLong=.127; DebtCoupon=.049; OpenAIFactor=.89; AssetEvent=0; ExitCost=@(0,4,4,2); Impair=@(0,0,0); LongMarginGrowth=0.045 }
)
$distress = @{ Id='H'; Name='Corporate Debt Restructuring'; Probability=.01d; Year=4; Gross=@(22.0,32.0,85.0,69.0,19.0,10.0); Claims=@(132.0,92.0,28.0,17.0,13.0) }

$r = $treasury + $premium
$latestDebt = $sept.Bond + $sept.FinanceLease
$latestExcessCash = $sept.Liquid - $sept.RestrictedShort - $cashBridge.OpeningCashMinimum
$latestNonoperatingInvestment = $sept.EquityInvestments - $sept.RestrictedLong
$latestIC = $sept.Equity + $latestDebt - $latestExcessCash - $latestNonoperatingInvestment
$L = $latestDebt / $latestIC
$elapsed = $cashBridge.DaysElapsed / $cashBridge.DecemberDays
$openingDebt = $latestDebt + $cashBridge.BondCarryingAdd + $elapsed * ($cashBridge.QuarterlyFinanceAdd - $cashBridge.QuarterlyFinancePrincipal)
$unrestrictedDec = $sept.Liquid - $sept.RestrictedShort + $cashBridge.BondProceeds - $cashBridge.DividendPaid + $elapsed * ($cashBridge.QuarterlyCFO-$cashBridge.QuarterlyCashCapex-$cashBridge.QuarterlyBuybacksCash-$cashBridge.QuarterlyFinancePrincipal-$cashBridge.QuarterlySupplierDeployment)
$commonExcess = $unrestrictedDec - $cashBridge.OpeningCashMinimum + ($latestNonoperatingInvestment-$sept.OtherEquityMethod)*$assets.OtherRealization
$openAIExcess = ($assets.OpenAIPostMoney-$assets.OpenAIRoundCommitment)*$assets.OldOwnership*$assets.SaleAndTaxFactor-$assets.UnfundedCommitment
$openingSupplier = $sept.SupplierReceivables + $sept.RestrictedShort + $sept.RestrictedLong + $elapsed*$cashBridge.QuarterlySupplierDeployment
$openingPPE = $sept.PPandE + $elapsed*($cashBridge.QuarterlyCashCapex+$cashBridge.QuarterlyFinanceAdd-$cashBridge.QuarterlyPPandEDepreciation) + $cashBridge.DecemberCapitalAP - $sept.CapitalPayables
$openingIntangibles = $sept.Intangible - $elapsed*$cashBridge.QuarterlyIntangibleAmort
$septResidualOpLiabs = $sept.Liabilities-$latestDebt-$sept.OperatingLeaseDebt-$sept.Payables-$sept.Unearned-$sept.TaxAccrual
$currentOpLiab = 24.0
$openingFixedLiab = $septResidualOpLiabs - $currentOpLiab
$openingFixedAssets = $sept.Goodwill + $sept.OtherLongAsset
$openingWC = $cashBridge.DecemberAR+$cashBridge.DecemberInventory+$cashBridge.DecemberOtherCurrent-$cashBridge.DecemberTradeAP-$cashBridge.DecemberCapitalAP-$cashBridge.DecemberDeferredRevenue-$currentOpLiab
$openingOpAssets = $cashBridge.OpeningCashMinimum+$cashBridge.DecemberAR+$cashBridge.DecemberInventory+$cashBridge.DecemberOtherCurrent+$openingSupplier+$openingPPE+$openingIntangibles+$openingFixedAssets+$sept.OperatingLeaseAsset
$openingOpLiabs = $cashBridge.DecemberTradeAP+$cashBridge.DecemberCapitalAP+$cashBridge.DecemberDeferredRevenue+$currentOpLiab+$openingFixedLiab+$sept.TaxAccrual+$sept.OperatingLeaseDebt
$openingBookEquity = $openingOpAssets-$openingOpLiabs-$openingDebt

function Sum-Numbers($items) { ($items | Measure-Object -Sum).Sum }

function Get-Between($start, $end, $fraction) { $start + ($end-$start)*[math]::Min(1.0,[math]::Max(0.0,$fraction)) }

function New-Cohort($kind, $segment, $balance, $life) {
    @{ Kind=$kind; Segment=$segment; Balance=[double]$balance; Annual=[double]$balance/$life }
}

function Get-CohortDA($cohorts, $segment, $kind) {
    $d = 0.0
    foreach ($c in $cohorts) {
        if ($c.Segment -eq $segment -and ($kind -eq 'Any' -or $c.Kind -eq $kind)) {
            $d += [math]::Min($c.Balance,$c.Annual)
        }
    }
    $d
}

function Add-Cohort($cohorts, $kind, $segment, $amount, $life) {
    if ($amount -le 0) { return 0.0 }
    $c = New-Cohort $kind $segment $amount $life
    $d = 0.5 * $c.Annual
    $c.Balance -= $d
    $cohorts.Add($c)
    $d
}

function Get-StartProducts($s) {
    $products = [double[]]::new($assumedQuarterKeys.Count)
    for ($q=0; $q -lt $quarterly.Count; $q++) {
        $quarter = $quarterly[$q]
        for ($j=0; $j -lt $products.Count; $j++) {
            $modifier = if ($q -eq 0) { 1.0 } else { $s.First[$j] }
            $products[$j] += $quarter.Products[$j]*$modifier*$quarter.Days/$quarter.Denominator
        }
    }
    return ,$products
}

function Get-ProductYear($s,$prior,$year) {
    if ($year -eq 1) { return ,(Get-StartProducts $s) }
    $products = [double[]]::new($assumedQuarterKeys.Count)
    for ($j=0; $j -lt $products.Count; $j++) {
        $rate = if ($year -le 5) { $s.Rate1[$j]/100 } else { $s.Rate2[$j]/100 }
        $terminalDriver = if ($j -eq 5) { -0.010 } elseif ($j -eq 2) { 0.023 } else { $s.LongMarginGrowth }
        if ($s.Years -eq 10 -and $year -ge 9) { $rate = Get-Between $rate $terminalDriver (($year-8)/2) }
        if ($s.Years -eq 20 -and $year -gt 10) { $rate = Get-Between $rate $terminalDriver (($year-10)/10) }
        $yield = Get-Between ($yield12[$j]/100) ($yieldMature[$j]/100) (($year-2)/[math]::Max(6,$s.Years-2))
        if ($j -eq 1) { $yield += ($s.YieldAI/100)*[math]::Max(0.18,1.0-($year-2)/12) }
        if ($j -eq 3) { $yield += ($s.YieldSuite/100)*[math]::Max(0.25,1.0-($year-2)/12) }
        # The rate includes the base-case yield. The shock to price combines with the planned volume/seat index.
        $baseYield = Get-Between ($yield12[$j]/100) ($yieldMature[$j]/100) (($year-2)/[math]::Max(6,$s.Years-2))
        $volumeGrowth = (1+$rate)/(1+$baseYield)-1
        if ($j -eq 1 -and $s.Id -eq 'C' -and $year -eq 2) { $volumeGrowth -= .10 }
        if ($j -eq 2 -and $s.Id -eq 'E' -and $year -eq 2) { $volumeGrowth = -.68 }
        if ($j -eq 3 -and $s.Id -eq 'D' -and $year -eq 3) { $volumeGrowth -= .035 }
        if ($j -eq 1 -and $s.Id -eq 'G' -and $year -eq 3) { $volumeGrowth -= .075 }
        if ($j -eq 10 -and $year -eq 4) { $volumeGrowth -= .095 }
        if ($j -eq 10 -and $year -eq 5) { $volumeGrowth += .100 }
        $products[$j] = $prior[$j]*(1+$volumeGrowth)*(1+$yield)
        if ($j -eq 2 -and $year -eq $commercialTerms.FeeSunsetPeriod) { $products[$j] *= 1-$commercialTerms.FeeFraction }
        if ($j -eq 1 -and $year -eq $commercialTerms.LicenseTransitionPeriod -and $s.Id -ne 'E') { $products[$j] *= 1-$commercialTerms.CompetingModelTransition }
    }
    return ,$products
}

function Get-Years($s,[bool]$noNewBorrowing=$false,$peakOf=$null) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $cohorts = [System.Collections.Generic.List[hashtable]]::new()
    $openingCompute = $openingPPE*$cashBridge.ComputeFraction
    $cohorts.Add((New-Cohort 'Compute' 'A' $openingCompute $recurring.ExistingComputeLife))
    $cohorts.Add((New-Cohort 'Site' 'A' ($openingPPE-$openingCompute-$cashBridge.OpeningTangibleOther) $recurring.ExistingSiteLife))
    $cohorts.Add((New-Cohort 'Device' 'C' $cashBridge.OpeningTangibleOther $recurring.ExistingDeviceLife))
    $cohorts.Add((New-Cohort 'Intangible' 'C' ($openingIntangibles*.79) $recurring.ExistingIntangibleLife))
    $cohorts.Add((New-Cohort 'Intangible' 'A' ($openingIntangibles*.21) $recurring.ExistingIntangibleLife))
    $debt = $openingDebt
    $equity = $openingBookEquity
    $wc = $openingWC
    $supplier = $openingSupplier
    $cash = $cashBridge.OpeningCashMinimum
    $opLeaseAsset = $sept.OperatingLeaseAsset
    $opLeaseDebt = $sept.OperatingLeaseDebt
    $taxAccrual = $sept.TaxAccrual
    $temporaryTax = 0.0
    $priorProducts = [double[]]::new($assumedQuarterKeys.Count)
    $priorSales = 0.0
    $normalR = if ($s.R -gt 0) { $s.R } else { [double]$r }
    $peakNow = $false

    for ($i=1; $i -le $s.Years; $i++) {
        $products = Get-ProductYear $s $priorProducts $i
        $a = Sum-Numbers ($products[0..7]); $c = Sum-Numbers ($products[8..12]); $sales=$a+$c
        $maturity = ($i-1)/($s.Years-1)
        $mixFraction = [math]::Min(1.0,($i-1)/[math]::Min(10,$s.Years-1))
        $directA=0.0; $directC=0.0
        for ($j=0; $j -lt $products.Count; $j++) {
            $unitCost = $deliveryBase[$j]
            if ($j -lt 5) { $unitCost += $s.OpShift[$j]*$mixFraction }
            if ($j -eq 9) { $unitCost += .020*(1-$mixFraction) }
            if ($j -le 7) { $directA += $products[$j]*$unitCost } else { $directC += $products[$j]*$unitCost }
        }
        $special = if ($i -le $s.ExitCost.Count) { $s.ExitCost[$i-1] } else { 0 }
        $directA += $special
        $researchA = $a*((Get-Between $recurring.AResearchStart $recurring.AResearchLong $maturity)+$s.ExtraRD*(1-.25*$maturity))
        $researchC = $c*(Get-Between $recurring.CResearchStart $recurring.CResearchLong $maturity)
        $salesA = $a*((Get-Between $recurring.ASalesStart $recurring.ASalesLong $maturity)+$s.SalesShift)
        $salesC = $c*(Get-Between $recurring.CSalesStart $recurring.CSalesLong $maturity)
        $adminA = $a*(Get-Between $recurring.AAdminStart $recurring.AAdminLong $maturity)
        $adminC = $c*(Get-Between $recurring.CAdminStart $recurring.CAdminLong $maturity)
        if($i -eq 1){
            # Align the 12-day fiscal-Q2 stub, using the guided accounting COGS and operating expense.
            $dec=$quarterly[0]; $weight=$dec.Days/$dec.Denominator
            $decCashDelivery=0.0
            for($j=0;$j -lt $dec.Products.Count;$j++){
                $amount=$deliveryBase[$j]+$(if($j -eq 9){.020}else{0})
                $decCashDelivery+=$dec.Products[$j]*$amount
            }
            $decA=Sum-Numbers ($dec.Products[0..7]); $decC=Sum-Numbers ($dec.Products[8..12])
            $decGuideDirect=$decemberCostGuide.Cogs-$decemberCostGuide.DA*$decemberCostGuide.DepreciationInCogs
            $directDelta=($decGuideDirect-$decCashDelivery)*$weight
            $directA+=$directDelta*$decemberCostGuide.EnterpriseShare
            $directC+=$directDelta*(1-$decemberCostGuide.EnterpriseShare)
            $decModelOpex=($researchA+$salesA+$adminA)*$decA/$a+($researchC+$salesC+$adminC)*$decC/$c
            $opexDelta=($decemberCostGuide.Opex-$decemberCostGuide.DA*(1-$decemberCostGuide.DepreciationInCogs)-$decModelOpex)*$weight
            $adminA+=$opexDelta*$decemberCostGuide.EnterpriseShare
            $adminC+=$opexDelta*(1-$decemberCostGuide.EnterpriseShare)
        }
        $sbc = $sales*(Get-Between $recurring.SbcStart $recurring.SbcLong $maturity)
        $preDAA = $a-$directA-$researchA-$salesA-$adminA
        $preDAC = $c-$directC-$researchC-$salesC-$adminC

        $wcNewAR = ($sales-$products[2])*(Get-Between $tradeRatios.ARCoreStart $tradeRatios.ARCoreLong $mixFraction) + $products[2]*(Get-Between $tradeRatios.ARLabStart $tradeRatios.ARLabLong $mixFraction)
        $wcNewInv = $c*$tradeRatios.InventoryConsumer
        $wcNewPrepaids = $sales*(Get-Between $tradeRatios.PrepayStart $tradeRatios.PrepayLong $mixFraction)
        $wcNewTradeAP = $sales*(Get-Between $tradeRatios.TradeAPStart $tradeRatios.TradeAPLong $mixFraction)
        $wcNewCapitalAP = $sales*(Get-Between $tradeRatios.CapAPStart $tradeRatios.CapAPLong $mixFraction)
        $wcNewUnearned = $sales*(Get-Between $tradeRatios.UnearnedStart $tradeRatios.UnearnedLong $mixFraction)
        $wcNewOther = $sales*(Get-Between $tradeRatios.OtherLiabStart $tradeRatios.OtherLiabLong $mixFraction)
        $wcNew = $wcNewAR+$wcNewInv+$wcNewPrepaids-$wcNewTradeAP-$wcNewCapitalAP-$wcNewUnearned-$wcNewOther
        if ($peakOf -and $i -ge $peakOf.Period) {
            $peakNow = $true
            $delta = $peakOf.WCRatio*$sales-$wcNew
            $wcNewPrepaids += $delta
            $wcNew += $delta
        }
        $wcInvestment = $wcNew-$wc
        $supplierNew = ($products[0]+$products[1]+$products[2])*(Get-Between $tradeRatios.SupplierStart $s.SupplierLong ([math]::Min(1.0,($i-1)/8)))
        $cashNew = $sales*$tradeRatios.CashRatio
        $assetReinvest = $cashNew-$cash+$supplierNew-$supplier
        $contentAdd=$c*$recurring.DeviceIntangible
        $enterpriseAdd=$a*$recurring.EnterpriseIntangible
        $intangAdd=$contentAdd+$enterpriseAdd
        $priorDACompute = Get-CohortDA $cohorts 'A' 'Compute'
        $priorDASite = Get-CohortDA $cohorts 'A' 'Site'
        $existingDAA = Get-CohortDA $cohorts 'A' 'Any'
        $existingDAC = Get-CohortDA $cohorts 'C' 'Any'
        $consumerCap = $c*$recurring.DeviceCapex

        if ($i -eq 1) {
            $totalCap = 0.0
            foreach($quarter in $quarterly) { $totalCap += $quarter.Capex*$quarter.Days/$quarter.Denominator }
            if ($s.Id -eq 'B') { $totalCap += 7.0 }
            if ($s.Id -eq 'C') { $totalCap -= 5.0 }
            if ($s.Id -eq 'G') { $totalCap -= 15.0 }
            $computeCap=($totalCap-$consumerCap)*.72
            $siteCap=$totalCap-$consumerCap-$computeCap
        } else {
            $newDemandCap = 0.0
            for($j=0;$j -lt 4;$j++) {
                $k=if($j -eq 3){4}else{$j}
                $newDemandCap += [math]::Max(0.0,$products[$k]-$priorProducts[$k])*$s.Turns[$j]
            }
            $replacementFactor=Get-Between .90 $matureReplacement[$s.Id] (($i-2)/8)
            $incrementFactor=Get-Between 1.0 $matureNewCapacity[$s.Id] (($i-2)/8)
            if ($s.Id -in @('C','E') -and $i -in @(3,4)) { $incrementFactor*=.80 }
            if($FlatComputeCost){$replacementFactor=.92;$incrementFactor=1.0}
            $computeCap=$replacementFactor*$priorDACompute+.76*$newDemandCap*$incrementFactor
            $siteCap=.91*$priorDASite+.24*$newDemandCap*$incrementFactor
            $floor=if($i-2 -lt $s.CapFloor.Count){$s.CapFloor[$i-2]}else{0.0}
            $enterpriseExtra=[math]::Max(0.0,$floor-$computeCap-$siteCap-$consumerCap)
            $computeCap+=.69*$enterpriseExtra
            $siteCap+=.31*$enterpriseExtra
            $totalCap=$computeCap+$siteCap+$consumerCap
        }

        # Converge the late explicit forecast to sustainable reinvestment. This solves for additions
        # after the associated depreciation and keeps the forecast balance sheets on the same basis.
        if ($i -gt $s.Years-4 -and !$peakNow) {
            $mixCompute=$computeCap/$totalCap; $mixSite=$siteCap/$totalCap; $mixDevice=$consumerCap/$totalCap
            $marginalDA=.5*($mixCompute/$s.ComputeLife+$mixSite/$recurring.NewSiteLife+$mixDevice/$recurring.NewDeviceLife)
            $knownDA=$existingDAA+$existingDAC+.5*$intangAdd/$recurring.NewIntangibleLife
            $reinvestmentRatio=$g/$normalR
            $taxFactor=1-$basicIncomeTax.BookLong
            $steadyNumerator=$reinvestmentRatio*$taxFactor*($preDAA+$preDAC-$knownDA)+$knownDA-$wcInvestment-$intangAdd-$assetReinvest
            $steadyCap=[math]::Max(0.0,$steadyNumerator/(1-$marginalDA+$reinvestmentRatio*$taxFactor*$marginalDA))
            $totalCap=Get-Between $totalCap $steadyCap (($i-$s.Years+4)/4)
            $computeCap=$mixCompute*$totalCap; $siteCap=$mixSite*$totalCap; $consumerCap=$mixDevice*$totalCap
        }
        if ($peakNow) {
            $totalCap=$peakOf.CapexRatio*$sales
            $computeCap=$totalCap*$peakOf.ComputeShare
            $siteCap=$totalCap*$peakOf.SiteShare
            $consumerCap=$totalCap-$computeCap-$siteCap
        }

        foreach ($cohort in $cohorts) { $cohort.Balance-=[math]::Min($cohort.Balance,$cohort.Annual) }
        $daA=$existingDAA+(Add-Cohort $cohorts 'Compute' 'A' $computeCap $s.ComputeLife)+(Add-Cohort $cohorts 'Site' 'A' $siteCap $recurring.NewSiteLife)+(Add-Cohort $cohorts 'Intangible' 'A' $enterpriseAdd $recurring.NewIntangibleLife)
        $daC=$existingDAC+(Add-Cohort $cohorts 'Device' 'C' $consumerCap $recurring.NewDeviceLife)+(Add-Cohort $cohorts 'Intangible' 'C' $contentAdd $recurring.NewIntangibleLife)
        $impair=if($i -le $s.Impair.Count){$s.Impair[$i-1]}else{0.0}
        if ($impair -gt 0) {
            $remaining=$impair
            foreach($cohort in $cohorts) {
                if($cohort.Kind -eq 'Compute' -and $cohort.Balance -gt 0 -and $remaining -gt 0) {
                    $charge=[math]::Min($cohort.Balance,$remaining)
                    $cohort.Annual*=1-$charge/$cohort.Balance
                    $cohort.Balance-=$charge; $remaining-=$charge
                }
            }
            if($remaining -gt 1e-7){throw 'Excess impairment'}
        }
        $aEBIT=$preDAA-$daA; $cEBIT=$preDAC-$daC
        if ($peakNow) {
            $modeledDA=$daA+$daC
            $targetDA=$sales*$peakOf.DARatio
            $adjust=$targetDA-$modeledDA
            $eligible=Sum-Numbers @($cohorts | Where-Object {$_.Kind -ne 'Intangible'} | ForEach-Object {$_.Balance})
            if ($eligible -le $adjust) {throw 'Peak depreciation exhausts PP&E'}
            foreach($cohort in $cohorts) {
                if($cohort.Kind -ne 'Intangible') { $cohort.Balance -= $adjust*$cohort.Balance/$eligible }
            }
            $daA=$targetDA*$peakOf.DAShareA; $daC=$targetDA-$daA
            $aEBIT=$a*$peakOf.AEBITRate; $cEBIT=$sales*$peakOf.Margin-$aEBIT
        }
        $da=$daA+$daC; $ebit=$aEBIT+$cEBIT
        $cogsA=$directA+$recurring.ADACogs*$daA
        $cogsC=$directC+$recurring.CDACogs*$daC
        if($peakNow){$cogsA=$a*$peakOf.CogsARate;$cogsC=$c*$peakOf.CogsCRate}
        $opexA=$a-$cogsA-$aEBIT
        $opexC=$c-$cogsC-$cEBIT
        $interest=$debt*$s.DebtCoupon
        $taxable=$ebit-$interest
        $bookRate=Get-Between $basicIncomeTax.BookFirst $basicIncomeTax.BookLong (($i-1)/3)
        $cashRate=if($i -le $basicIncomeTax.CashRates.Count){$basicIncomeTax.CashRates[$i-1]}else{$basicIncomeTax.BookLong}
        $taxBook=$taxable*$bookRate
        $creditBenefit=if($i -le $basicIncomeTax.NOLBenefit.Count){$basicIncomeTax.NOLBenefit[$i-1]}else{0.0}
        $taxCash=$taxable*$cashRate-$creditBenefit
        $cashTaxTiming=$taxBook-$taxCash
        $temporaryTax+=$cashTaxTiming
        $irsCash=if($i -eq $basicIncomeTax.IRSYear){$basicIncomeTax.IRSPayment}else{0.0}
        $taxAccrual-=$irsCash
        $netIncome=$taxable-$taxBook
        $otherInvest=$assetReinvest+$intangAdd-$cashTaxTiming+$irsCash
        $netInvest=$totalCap-$da+$wcInvestment+$otherInvest
        $newDebt=if($noNewBorrowing){0.0}else{$L*$netInvest}
        $ocf=$netIncome-$netInvest+$newDebt
        $debt+=$newDebt
        $equity+=$netIncome-$ocf-$impair
        $leaseDelta=($siteCap*.18)-($opLeaseAsset*.039)
        $opLeaseAsset+=$leaseDelta; $opLeaseDebt+=$leaseDelta
        $ppe=Sum-Numbers @($cohorts | Where-Object {$_.Kind -ne 'Intangible'} | ForEach-Object {$_.Balance})
        $intangible=Sum-Numbers @($cohorts | Where-Object {$_.Kind -eq 'Intangible'} | ForEach-Object {$_.Balance})
        $opAssets=$cashNew+$wcNewAR+$wcNewInv+$wcNewPrepaids+$supplierNew+$ppe+$intangible+$openingFixedAssets+$opLeaseAsset
        $opLiabs=$wcNewTradeAP+$wcNewCapitalAP+$wcNewUnearned+$wcNewOther+$openingFixedLiab+$opLeaseDebt+$taxAccrual+$temporaryTax
        $gap=$opAssets-$opLiabs-$debt-$equity
        if ([math]::Abs($gap) -gt 0.00001) {throw "Balance error for $($s.Id) P$i = $gap"}
        $growth=if($priorSales -gt 0){$sales/$priorSales-1}else{0.0}
        $rows.Add([pscustomobject]@{
            ID=$s.Id; Period=$i; Date=$valuationDate.AddYears($i).ToString('yyyy-MM-dd'); Products=$products; ARevenue=$a; CRevenue=$c; Revenue=$sales; Growth=$growth; CogsA=$cogsA; CogsC=$cogsC; OpexA=$opexA; OpexC=$opexC; EBITA=$aEBIT; EBITC=$cEBIT; EBIT=$ebit; Margin=$ebit/$sales; AEBITRate=$aEBIT/$a; CogsARate=$cogsA/$a; CogsCRate=$cogsC/$c; DeliveryExDAA=$directA; DeliveryExDAC=$directC; Research=$researchA+$researchC; SalesCost=$salesA+$salesC; Admin=$adminA+$adminC; SBC=$sbc; Interest=$interest; Tax=$taxBook; CashTax=$taxCash; NI=$netIncome; Capex=$totalCap; CapexA=$computeCap+$siteCap; CapexC=$consumerCap; ComputeCapex=$computeCap; SiteCapex=$siteCap; DA=$da; DAA=$daA; DAC=$daC; WC=$wcNew; WCInvest=$wcInvestment; Other=$otherInvest; NetInvest=$netInvest; Borrow=$newDebt; OCF=$ocf; Cash=$cashNew; Supplier=$supplierNew; AR=$wcNewAR; Inventory=$wcNewInv; Prepaids=$wcNewPrepaids; TradeAP=$wcNewTradeAP; CapitalAP=$wcNewCapitalAP; Unearned=$wcNewUnearned; OtherCurrentLiability=$wcNewOther; PPE=$ppe; Intangibles=$intangible; OpLeaseAsset=$opLeaseAsset; OpLeaseLiability=$opLeaseDebt; OtherOperatingAssets=$openingFixedAssets; OtherOperatingLiabilities=$openingFixedLiab; OperatingTaxLiabilities=$taxAccrual+$temporaryTax; OperatingAssets=$opAssets; OperatingLiabilities=$opLiabs; Debt=$debt; BookEquity=$equity; Gap=$gap; Impairment=$impair; CapexRatio=$totalCap/$sales; DARatio=$da/$sales; WCRatio=$wcNew/$sales; ComputeShare=$computeCap/$totalCap; SiteShare=$siteCap/$totalCap; DAShareA=$daA/$da; Rate=$bookRate
        })
        $priorProducts=$products; $priorSales=$sales; $wc=$wcNew; $supplier=$supplierNew; $cash=$cashNew
    }
    return ,$rows.ToArray()
}

function Get-Value($s,$rows,[double]$discount,[bool]$noNewBorrowing=$false) {
    $last=$rows[-1]; $return=if($s.R -gt 0){$s.R}else{$discount}
    $terminalEBIT=$last.EBIT*(1+$g)
    $terminalNOPAT=$terminalEBIT*(1-$last.Rate)
    $terminalNI=($terminalEBIT-$last.Debt*$s.DebtCoupon)*(1-$last.Rate)
    $terminalNetInvest=$g/$return*$terminalNOPAT
    $terminalBorrow=if($noNewBorrowing){0.0}else{$L*$terminalNetInvest}
    $terminalOCF=$terminalNI-$terminalNetInvest+$terminalBorrow
    $terminal=$terminalOCF/($discount-$g)
    $pvLast=$terminal/[math]::Pow(1+$discount,$last.Period)
    $pvYears=0.0
    foreach($row in $rows){$pvYears+=$row.OCF/[math]::Pow(1+$discount,$row.Period)}
    $liquid=$commonExcess+$openAIExcess*$s.OpenAIFactor
    [pscustomobject]@{PVs=$pvYears; PVTerminal=$pvLast; Excess=$liquid; Equity=$pvYears+$pvLast+$liquid; PerShare=($pvYears+$pvLast+$liquid)/$shares; EBIT=$terminalEBIT; NOPAT=$terminalNOPAT; NI=$terminalNI; TerminalInvest=$terminalNetInvest; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOCF; Terminal=$terminal; R=$return; ReinvestRatio=$g/$return }
}

$allRows=[System.Collections.Generic.List[object]]::new()
$values=[System.Collections.Generic.List[object]]::new()
$valuesDetail=[System.Collections.Generic.List[object]]::new()
$peakRows=[System.Collections.Generic.List[object]]::new()
foreach($scenario in $scenarios){
    $rows=Get-Years $scenario
    $peak=$rows | Sort-Object @{Expression='Margin'; Descending=$true},Period | Select-Object -First 1
    $peakRows.Add($peak)
    $base=Get-Value $scenario $rows $r
    $minus=Get-Value $scenario $rows ($r-.01d)
    $plus=Get-Value $scenario $rows ($r+.01d)
    $unleveredRows=Get-Years $scenario $true
    $noNew=Get-Value $scenario $unleveredRows $r $true
    $peakForecast=Get-Years $scenario $false $peak
    $held=Get-Value $scenario $peakForecast $r
    foreach($row in $rows){$allRows.Add($row)}
    $last=$rows[-1]
    $value=[pscustomobject]@{ ID=$scenario.Id; Name=$scenario.Name; Probability=$scenario.Probability; Years=$scenario.Years; P5=$rows[4].Revenue; P5Deviation=$rows[4].Revenue/$scenario.P5-1; P10=$rows[9].Revenue; P10Deviation=$rows[9].Revenue/$scenario.P10-1; LastMargin=$last.Margin; LastGrowth=$last.Growth; LastCapex=$last.CapexRatio; LastDA=$last.DARatio; LastResearch=$last.Research/$last.Revenue; R=$base.R; Reinvest=$base.ReinvestRatio; PVYears=$base.PVs; PVTerminal=$base.PVTerminal; Excess=$base.Excess; Equity=$base.Equity; PerShare=$base.PerShare; Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoNewDebt=$noNew.PerShare; Peak=$held.PerShare; PeakPeriod=$peak.Period; PeakMargin=$peak.Margin }
    $values.Add($value)
    $valuesDetail.Add([pscustomobject]@{ID=$scenario.Id; TerminalEBIT=$base.EBIT; TerminalNOPAT=$base.NOPAT; TerminalNI=$base.NI; TerminalInvest=$base.TerminalInvest; TerminalBorrow=$base.TerminalBorrow; TerminalOCF=$base.TerminalOCF; Terminal=$base.Terminal; PVTerminal=$base.PVTerminal})
}
$grossRecovery=Sum-Numbers $distress.Gross
$priorityClaims=Sum-Numbers $distress.Claims
$distressRaw=$grossRecovery-$priorityClaims
$distressPV=$distressRaw/[math]::Pow(1+[double]$r,$distress.Year)
$values.Add([pscustomobject]@{ ID='H'; Name=$distress.Name; Probability=$distress.Probability; Years=$distress.Year; P5=$null; P5Deviation=$null; P10=$null; P10Deviation=$null; LastMargin=$null; LastGrowth=$null; LastCapex=$null; LastDA=$null; LastResearch=$null; R=$null; Reinvest=$null; PVYears=0; PVTerminal=0; Excess=$null; Equity=[math]::Max(0,$distressPV); PerShare=[math]::Max(0,$distressPV)/$shares; Minus100=0; Plus100=0; NoNewDebt=0; Peak=0; PeakPeriod=$null; PeakMargin=$null })
[decimal]$probSum=0; $weighted=0.0
foreach($value in $values){$probSum+=$value.Probability;$weighted+=$value.Probability*$value.PerShare}
if($probSum -ne 1d){throw 'Bad probability total'}

"r=$r; Treasury=$treasury; ERP=$premium; g=$g; shares=$shares; L=$L; latest invested capital=$latestIC"
"Cash predate=$unrestrictedDec; common excess=$commonExcess; standard OpenAI asset=$openAIExcess; opening debt=$openingDebt; PPE=$openingPPE; WC=$openingWC; supplier=$openingSupplier; operating assets=$openingOpAssets; operating liabilities=$openingOpLiabs; opening book equity=$openingBookEquity"
"H gross=$grossRecovery; H claims=$priorityClaims; unfloored H=$distressRaw; H PV=$distressPV; H unfloored per share=$($distressPV/$shares)"
$adobeCapital=((Sum-Numbers $peer.AdobeEquity)+(Sum-Numbers $peer.AdobeDebt)-(Sum-Numbers $peer.AdobeLiquid))/2
"Adobe FY26 average capital $adobeCapital, FY26 implied operating return $($peer.AdobeEBIT*(1-$peer.AdobeTax/$peer.AdobePretax)/$adobeCapital); AWS Q3 GAAP operating margin $($peer.AWSEBIT/$peer.AWSSales)"
"Weighted indicated fair value per share $([math]::Round($weighted,4))"
$values | Select-Object ID,Years,P5,P10,LastMargin,LastGrowth,PerShare,Minus100,Plus100,NoNewDebt,Peak | Format-Table -AutoSize

if($WriteTables){
    $values | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -Encoding UTF8 -NoTypeInformation
    $valuesDetail | Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -Encoding UTF8 -NoTypeInformation
    $csvRows = foreach($row in $allRows){
        $out=[ordered]@{}
        foreach($p in $row.PSObject.Properties){if($p.Name -ne 'Products'){$out[$p.Name]=$p.Value}}
        for($j=0;$j -lt $assumedQuarterKeys.Count;$j++){$out[$assumedQuarterKeys[$j]]=$row.Products[$j]}
        [pscustomobject]$out
    }
    $csvRows | Export-Csv (Join-Path $PSScriptRoot '02-model-forecast.csv') -Encoding UTF8 -NoTypeInformation
    $lines=[System.Collections.Generic.List[string]]::new()
    $lines.Add('# Annual schedules in USD billions')
    foreach($scenario in $scenarios){
        $lines.Add('')
        $lines.Add(('## {0} {1}' -f $scenario.Id,$scenario.Name))
        $lines.Add('')
        $lines.Add('| P | Sales A/D | COGS A/D | OpEx A/D | EBIT % | Interest/tax/SBC/NI | Capex A/D/total D&A | WC/other investment | New debt/owner CF | Op assets/op liabilities/debt/equity |')
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach($row in $allRows){
            if($row.ID -ne $scenario.Id){continue}
            $lines.Add(('| {0} | {1:F1}/{2:F1} | {3:F1}/{4:F1} | {5:F1}/{6:F1} | {7:P1} | {8:F1}/{9:F1}/{10:F1}/{11:F1} | {12:F1}/{13:F1}/{14:F1} | {15:F1}/{16:F1} | {17:F1}/{18:F1} | {19:F1}/{20:F1}/{21:F1}/{22:F1} |' -f $row.Period,$row.ARevenue,$row.CRevenue,$row.CogsA,$row.CogsC,$row.OpexA,$row.OpexC,$row.Margin,$row.Interest,$row.Tax,$row.SBC,$row.NI,$row.CapexA,$row.CapexC,$row.DA,$row.WCInvest,$row.Other,$row.Borrow,$row.OCF,$row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.BookEquity))
        }
    }
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.md') -Encoding UTF8
}
