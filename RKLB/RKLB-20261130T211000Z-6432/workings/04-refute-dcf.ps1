
# Disclosed Model scenario inputs. The ledger and valuation below are independently reconstructed.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
[decimal]$treasury = '0.0493'
[decimal]$premium = '0.0441'
[decimal]$rate = $treasury + $premium
[decimal]$existingShares = '691.848784'
[decimal]$federalTax = '0.21'
[decimal]$rkOtherTax = '0.04'
[decimal]$irOtherTax = '0.03'
[decimal]$rkMinRate = '0.08'
[decimal]$irMinRate = '0.06'
[decimal]$irWcRate = '0.095'
[decimal]$rkCoupon = '0.065'
[decimal]$irCoupon = '0.0675'
[decimal]$rkCashTaxFloor = '0.002'
[decimal]$irCashTaxFloor = '0.005'
[decimal]$rkContractLoansRate = '0.10'
[decimal]$rkEarnout = '11.230'
[decimal]$moatReturn = '0.1075'
[decimal]$decFraction = [decimal]1 / 3
[decimal]$fyFraction = [decimal]11 / 12
[decimal]$preCloseFraction = [decimal]7 / 12
[decimal]$afterCloseFraction = [decimal]5 / 12
[decimal]$irCashAtClose = '97.853'
[decimal]$irOtherInvestmentAtClose = '1.215'
[decimal]$irDebtAtClose = '2159.5'
[decimal]$irTargetShares = '106.158479'
[decimal]$irTargetAwards = '4.396164'
[decimal]$exchangeRatio = '0.32'
[decimal]$cashPerTargetShare = '27'
[decimal]$postDateClosingCosts = '45'
[decimal]$dealCash = $cashPerTargetShare * $irTargetShares
[decimal]$newShares = $irTargetShares * $exchangeRatio + $irTargetAwards * (2 * $exchangeRatio)
[decimal]$legacyClaim = $existingShares / ($existingShares + $newShares)
[decimal]$dealCashUse = $dealCash + $postDateClosingCosts
[decimal]$nominalPurchaseEquity = 2 * $dealCash
[decimal]$irResearchRate = '0.025'
[decimal]$irOverheadRate = '0.18'
[decimal]$targetLegacyNol = '240'
[decimal]$targetNolAnnualMax = '55'
[decimal]$targetCredits = '5'
[decimal]$federalOffsetMax = '0.8'
[decimal]$rkFiniteNol = '57.135'
[decimal]$rkIndefiniteNol = '783.781'
[decimal]$postDateTaxLossRecognition = '0.75'

# September 2026 Rocket Lab balance sheet, finance-lease current estimate from FY25 Note 16.
$rkOpening = @{
    Liquid = [decimal]'4447.665' + [decimal]'160.290' + [decimal]'95.894'
    MinCash = 280 * 4 * $rkMinRate
    Working = [decimal]'118.311' + [decimal]'124.361' + [decimal]'280.885' + [decimal]'121.413' - [decimal]'614.118' + [decimal]'0.317'
    Ppe = [decimal]'410.083' + [decimal]'12.155'
    Intangible = [decimal]'307.849'
    Goodwill = [decimal]'301.420'
    Other = [decimal]'112.449' + [decimal]'2.009' + [decimal]'65.509' - [decimal]'102.905' - [decimal]'10.399' - [decimal]'21.336'
    Debt = [decimal]'1.716' + [decimal]'14.374' + [decimal]'0.317'
    ProjectLoans = [decimal]'29.400'
}
$irOpening = @{
    Working = [decimal]'118.830' + [decimal]'62.514' + [decimal]'27.526' - [decimal]'8.830' - [decimal]'83.129' - [decimal]'31.037'
    Ppe = [decimal]'2061.704'
    Intangible = [decimal]'361.853'
    Goodwill = [decimal]'266.113'
    Other = [decimal]'84.431' - [decimal]'170.472' - [decimal]'31.868' - [decimal]'40.416'
}
# Q4 guidance midpoint and judgment allocations.
$q4 = @{
    Electron = [decimal]'40'
    Haste = [decimal]'16'
    Systems = [decimal]'224'
    Gross = [decimal]'98'
    Research = [decimal]'94'
    Overhead = [decimal]'71'
    DA = [decimal]'24'
    Amort = [decimal]'11.787'
    Capex = [decimal]'35'
    WorkingUse = [decimal]'18'
    QuarterlySBC = [decimal]'20'
    NetInterest = [decimal]'45'
}
$neutronPrices = [decimal[]]@('62','62','63','64','65','66','67','68','69','70')
$electronPrice = [decimal]'8.30'
$hastePrice = [decimal]'11.50'
$smallPriceRate = [decimal]'0.02'
$rkAmort = [decimal[]]@('39.670','36.772','34.186','30.458','26','23','20','17','14','11')
$irDAratios = [decimal[]]@('0.24','0.235','0.23','0.224','0.22','0.215','0.216','0.22','0.225','0.23')
$irAmort = [decimal[]]@('36','36','35','34','32','30','28','26','24','22')
$rkSbc = [decimal[]]@('0.082','0.076','0.070','0.064','0.059','0.055','0.050','0.046','0.043','0.041')
[decimal]$irSbc = '0.047'
[decimal]$preFadePeriod = 6

# Forecast arrays use periods 1-10. E/H/N are Electron/HASTE/Neutron flights; s is Systems growth.
# lg/ng/sg are product gross margins; rd is R&D dollars; ga/cap/dep/wc are revenue ratios.
# ip/ig/im/ic are Iridium opening revenue run-rate, growth, gross margins and capital spend.
# Historical book capital and distress inputs are printed for audit.
$rk25 = @{ Equity=[decimal]'1721.854'; Debt=[decimal]'169.081'; Liquid=[decimal]'1098.824'; Restricted=[decimal]'4.885'; Sales=[decimal]'601.799' }
$rk24 = @{ Equity=[decimal]'382.453'; Debt=[decimal]'416.724'; Liquid=[decimal]'479.676'; Restricted=[decimal]'4.260'; Sales=[decimal]'436.214' }
$ir25 = @{ Equity=[decimal]'462.600'; Debt=[decimal]'1760.526'; Liquid=[decimal]'96.501'; Investment=[decimal]'39.773'; Sales=[decimal]'871.659' }
$ir24 = @{ Equity=[decimal]'576.637'; Debt=[decimal]'1790.885'; Liquid=[decimal]'93.526'; Investment=[decimal]'42.516'; Sales=[decimal]'830.682' }
$distress = @{
    Prob=[decimal]'0.01'; Period=5; Cash=[decimal]'150'
    RocketPpeRate=[decimal]'0.35'; IridiumPpeRate=[decimal]'0.55'
    RocketReceivableRate=[decimal]'0.50'; IridiumReceivableRate=[decimal]'0.65'; InventoryRate=[decimal]'0.35'
    RocketIpRate=[decimal]'0.15'; IridiumIpRate=[decimal]'0.25'
    PriorityClaims=[decimal]'350'
}
$scenarios = [ordered]@{
    A = @{
        name = 'Integrated Platform'
        prob = [decimal]'.30'
        close = $true
        g = [decimal]'.0275'
        rPlus = $true
        seed = [decimal]'970'
        e = [decimal[]]@('22','24','26','28','30','31','32','33','34','34')
        h = [decimal[]]@('8','10','12','13','14','15','15','15','15','15')
        n = [decimal[]]@('0','3','7','12','18','23','27','30','32','33')
        s = [decimal[]]@('0','0.2','0.19','0.17','0.15','0.12','0.1','0.08','0.055','0.04')
        lg = [decimal[]]@('0.39','0.4','0.41','0.42','0.42','0.42','0.41','0.405','0.4','0.4')
        ng = [decimal[]]@('0','0.05','0.15','0.24','0.3','0.33','0.35','0.35','0.34','0.34')
        sg = [decimal[]]@('0.335','0.34','0.35','0.355','0.36','0.36','0.36','0.355','0.35','0.35')
        rd = [decimal[]]@('370','388','415','447','477','503','524','542','558','574')
        ga = [decimal[]]@('0.23','0.211','0.19','0.171','0.154','0.142','0.135','0.132','0.13','0.13')
        cap = [decimal[]]@('0.145','0.162','0.167','0.156','0.145','0.13','0.118','0.111','0.108','0.104')
        dep = [decimal[]]@('0.044','0.049','0.054','0.06','0.066','0.07','0.073','0.074','0.075','0.075')
        wc = [decimal[]]@('0.054','0.06','0.073','0.084','0.09','0.096','0.101','0.104','0.105','0.105')
        ip = [decimal]'930'
        ig = [decimal[]]@('0','0.07','0.065','0.055','0.05','0.045','0.04','0.035','0.03','0.0275')
        im = [decimal[]]@('0.438','0.447','0.45','0.452','0.453','0.455','0.455','0.455','0.453','0.45')
        ic = [decimal[]]@('126','148','168','188','290','465','690','730','580','344')
    }
    B = @{
        name = 'Network Anchor'
        prob = [decimal]'.35'
        close = $true
        g = [decimal]'.025'
        rPlus = $true
        seed = [decimal]'960'
        e = [decimal[]]@('22','24','26','27','28','29','30','31','31','31')
        h = [decimal[]]@('8','10','12','13','14','14','15','15','15','15')
        n = [decimal[]]@('0','0','1','2','2','1','0','0','0','0')
        s = [decimal[]]@('0','0.16','0.14','0.12','0.1','0.08','0.065','0.05','0.04','0.03')
        lg = [decimal[]]@('0.39','0.4','0.41','0.41','0.41','0.405','0.4','0.39','0.39','0.39')
        ng = [decimal[]]@('0','0','-0.08','0.08','0.14','0.11','0','0','0','0')
        sg = [decimal[]]@('0.333','0.34','0.345','0.35','0.35','0.348','0.345','0.34','0.338','0.337')
        rd = [decimal[]]@('365','371','352','319','287','270','260','255','256','262')
        ga = [decimal[]]@('0.23','0.218','0.202','0.188','0.177','0.168','0.162','0.157','0.154','0.153')
        cap = [decimal[]]@('0.128','0.134','0.135','0.115','0.096','0.086','0.08','0.077','0.077','0.077')
        dep = [decimal[]]@('0.044','0.048','0.052','0.055','0.056','0.057','0.057','0.057','0.057','0.057')
        wc = [decimal[]]@('0.054','0.063','0.071','0.079','0.089','0.093','0.097','0.1','0.1','0.1')
        ip = [decimal]'920'
        ig = [decimal[]]@('0','0.055','0.05','0.045','0.04','0.036','0.033','0.028','0.026','0.025')
        im = [decimal[]]@('0.438','0.439','0.44','0.441','0.442','0.44','0.438','0.437','0.436','0.436')
        ic = [decimal[]]@('126','150','170','205','320','525','765','815','650','352')
    }
    C = @{
        name = 'Network Buffer'
        prob = [decimal]'.10'
        close = $true
        g = [decimal]'.02'
        rPlus = $true
        seed = [decimal]'950'
        e = [decimal[]]@('22','23','23','22','21','20','19','19','19','19')
        h = [decimal[]]@('8','9','10','10','10','9','9','9','9','9')
        n = [decimal[]]@('0','0','1','1','0','0','0','0','0','0')
        s = [decimal[]]@('0','0.11','0.065','0.015','-0.035','-0.05','-0.02','0.01','0.02','0.02')
        lg = [decimal[]]@('0.378','0.38','0.365','0.34','0.31','0.29','0.28','0.28','0.28','0.28')
        ng = [decimal[]]@('0','0','-0.15','-0.08','0','0','0','0','0','0')
        sg = [decimal[]]@('0.33','0.325','0.313','0.298','0.279','0.259','0.25','0.25','0.25','0.25')
        rd = [decimal[]]@('365','371','351','303','245','195','149','118','113','114')
        ga = [decimal[]]@('0.229','0.22','0.212','0.201','0.188','0.172','0.153','0.142','0.136','0.136')
        cap = [decimal[]]@('0.125','0.115','0.1','0.08','0.062','0.053','0.052','0.054','0.055','0.055')
        dep = [decimal[]]@('0.044','0.047','0.049','0.05','0.049','0.048','0.047','0.046','0.045','0.045')
        wc = [decimal[]]@('0.057','0.071','0.092','0.108','0.113','0.12','0.12','0.12','0.12','0.12')
        ip = [decimal]'910'
        ig = [decimal[]]@('0','0.045','0.035','0.032','0.027','0.022','0.02','0.02','0.02','0.02')
        im = [decimal[]]@('0.433','0.432','0.432','0.43','0.43','0.427','0.425','0.426','0.426','0.426')
        ic = [decimal[]]@('128','151','172','208','320','535','780','830','665','350')
    }
    D = @{
        name = 'Independent Scale'
        prob = [decimal]'.10'
        close = $false
        g = [decimal]'.0275'
        rPlus = $false
        seed = [decimal]'965'
        e = [decimal[]]@('22','24','26','28','29','30','31','32','33','33')
        h = [decimal[]]@('8','10','12','13','14','14','15','15','15','15')
        n = [decimal[]]@('0','2','5','9','13','17','20','22','23','24')
        s = [decimal[]]@('0','0.18','0.17','0.15','0.12','0.1','0.08','0.06','0.045','0.035')
        lg = [decimal[]]@('0.39','0.4','0.41','0.42','0.42','0.415','0.408','0.402','0.4','0.4')
        ng = [decimal[]]@('0','-0.02','0.09','0.18','0.24','0.29','0.31','0.32','0.32','0.32')
        sg = [decimal[]]@('0.334','0.34','0.345','0.35','0.353','0.354','0.353','0.35','0.347','0.345')
        rd = [decimal[]]@('370','385','402','423','443','461','472','480','486','494')
        ga = [decimal[]]@('0.23','0.213','0.192','0.176','0.162','0.151','0.142','0.137','0.134','0.132')
        cap = [decimal[]]@('0.145','0.157','0.158','0.145','0.135','0.122','0.111','0.106','0.103','0.101')
        dep = [decimal[]]@('0.044','0.048','0.053','0.059','0.064','0.068','0.07','0.071','0.072','0.072')
        wc = [decimal[]]@('0.054','0.062','0.075','0.086','0.094','0.101','0.106','0.109','0.109','0.109')
        ip = [decimal]'0'
        ig = [decimal[]]@()
        im = [decimal[]]@()
        ic = [decimal[]]@()
    }
    E = @{
        name = 'Specialist Incumbent'
        prob = [decimal]'.10'
        close = $false
        g = [decimal]'.025'
        rPlus = $false
        seed = [decimal]'950'
        e = [decimal[]]@('22','24','25','26','27','28','29','30','30','30')
        h = [decimal[]]@('8','10','11','12','13','13','14','14','14','14')
        n = [decimal[]]@('0','0','1','1','1','0','0','0','0','0')
        s = [decimal[]]@('0','0.14','0.125','0.105','0.087','0.072','0.059','0.047','0.037','0.03')
        lg = [decimal[]]@('0.385','0.395','0.4','0.405','0.405','0.4','0.394','0.389','0.385','0.385')
        ng = [decimal[]]@('0','0','-0.12','0','0.06','0','0','0','0','0')
        sg = [decimal[]]@('0.332','0.338','0.34','0.345','0.345','0.342','0.34','0.336','0.334','0.333')
        rd = [decimal[]]@('362','362','333','290','252','234','224','218','220','225')
        ga = [decimal[]]@('0.231','0.22','0.205','0.194','0.182','0.173','0.166','0.162','0.16','0.158')
        cap = [decimal[]]@('0.122','0.124','0.119','0.101','0.088','0.079','0.074','0.073','0.073','0.073')
        dep = [decimal[]]@('0.044','0.047','0.05','0.053','0.054','0.054','0.054','0.054','0.054','0.054')
        wc = [decimal[]]@('0.054','0.064','0.075','0.085','0.092','0.098','0.103','0.104','0.104','0.104')
        ip = [decimal]'0'
        ig = [decimal[]]@()
        im = [decimal[]]@()
        ic = [decimal[]]@()
    }
    F = @{
        name = 'Supplier Retreat'
        prob = [decimal]'.04'
        close = $false
        g = [decimal]'.015'
        rPlus = $false
        seed = [decimal]'940'
        e = [decimal[]]@('21','22','22','21','20','18','17','17','17','17')
        h = [decimal[]]@('8','9','9','9','9','8','8','8','8','8')
        n = [decimal[]]@('0','0','0','0','0','0','0','0','0','0')
        s = [decimal[]]@('0','0.1','0.045','-0.015','-0.05','-0.055','-0.025','0.01','0.018','0.018')
        lg = [decimal[]]@('0.375','0.372','0.35','0.328','0.295','0.28','0.27','0.27','0.27','0.27')
        ng = [decimal[]]@('0','0','0','0','0','0','0','0','0','0')
        sg = [decimal[]]@('0.327','0.319','0.3','0.281','0.26','0.245','0.237','0.237','0.237','0.237')
        rd = [decimal[]]@('360','355','325','264','210','163','128','103','99','99')
        ga = [decimal[]]@('0.232','0.223','0.214','0.202','0.183','0.162','0.145','0.135','0.132','0.132')
        cap = [decimal[]]@('0.11','0.104','0.092','0.073','0.058','0.047','0.047','0.05','0.05','0.05')
        dep = [decimal[]]@('0.044','0.046','0.047','0.047','0.046','0.045','0.044','0.043','0.042','0.042')
        wc = [decimal[]]@('0.057','0.071','0.097','0.111','0.122','0.125','0.125','0.125','0.125','0.125')
        ip = [decimal]'0'
        ig = [decimal[]]@()
        im = [decimal[]]@()
        ic = [decimal[]]@()
    }
}




# Refute audit controls, amounts in USD millions and shares in millions.

[decimal]$reportedSeptemberAwards = '4.282'
# Rocket Lab 3Q26 Form 10-Q, Note 3. Income includes both maturities.
[decimal]$quarterCustomerFinanceIncome = '0.630'
[decimal]$customerFinanceCurrent = '11.550'
[decimal]$customerFinanceYield = $quarterCustomerFinanceIncome * 4 / ($rkOpening.ProjectLoans + $customerFinanceCurrent)
[decimal]$currentToNonCurrent = $customerFinanceCurrent / $rkOpening.ProjectLoans

[decimal]$fleetCapitalCost = '3000'
[decimal]$fleetUsefulLife = '17.5'
[decimal]$benchmarkEbit = '235.980'
[decimal]$benchmarkDA = '210.207'
# Rebuild average capital from the two FY25 filing balance sheets.
[decimal]$irStartIC = $ir24.Equity + $ir24.Debt - $ir24.Liquid - $ir24.Investment + $ir24.Sales * $irMinRate
[decimal]$irEndIC = $ir25.Equity + $ir25.Debt - $ir25.Liquid - $ir25.Investment + $ir25.Sales * $irMinRate
[decimal]$benchmarkCapital = ($irStartIC + $irEndIC) / 2
[decimal]$benchmarkReportedCapex = '100.280'

# Iridium/Aireon management forecast in Rocket Lab 424B3, pp. 84-85.
[decimal]$preFleetBurden = 748 - 529
[decimal[]]$fleetEbitda = @(814,880,928,977,1024)
[decimal[]]$fleetUfcf = @(-21,28,66,103,135)
[decimal[]]$fleetTiming = [decimal[]]::new(5)
[decimal]$fleetTimingTotal = 0
for ($i = 0; $i -lt $fleetTiming.Length; $i++) {
    $fleetTiming[$i] = $fleetEbitda[$i] - $fleetUfcf[$i] - $preFleetBurden
    $fleetTimingTotal += $fleetTiming[$i]
}

$reportedValue = @{ A=[decimal]'5.3452'; B=[decimal]'3.1832'; C=[decimal]'1.3656'; D=[decimal]'7.1333'; E=[decimal]'6.8541'; F=[decimal]'5.5588'; G=[decimal]'0' }

# Known result: 121 due in two periods at 10% has a present value of 100.
[decimal]$testDiscount = 1
1..2 | ForEach-Object { $testDiscount *= [decimal]'1.10' }
if (121 / $testDiscount -ne 100) { throw 'Known discounting check failed.' }

[decimal]$sepIc = $rkOpening.MinCash + $rkOpening.Working + $rkOpening.Ppe + $rkOpening.Intangible + $rkOpening.Goodwill + $rkOpening.Other
[decimal]$financeRatio = $rkOpening.Debt / $sepIc
[decimal]$qSales = $q4.Electron + $q4.Haste + $q4.Systems
[decimal]$qEbit = $q4.Gross - $q4.Research - $q4.Overhead
[decimal]$cashAfterSeptember = (2 * ($qEbit + $q4.DA - $q4.Capex - $q4.WorkingUse + $q4.QuarterlySBC + $q4.NetInterest - $qSales * $rkCashTaxFloor)) / 3
[decimal]$excess = $rkOpening.Liquid - $rkOpening.MinCash + $cashAfterSeptember
[decimal]$atValOperatingCashAndWc = $rkOpening.MinCash + $rkOpening.Working + $q4.WorkingUse * 2 / 3
[decimal]$atValPpe = $rkOpening.Ppe + ($q4.Capex - $q4.DA + $q4.Amort) * 2 / 3
[decimal]$atValIntangibles = $rkOpening.Intangible - $q4.Amort * 2 / 3
[decimal]$atValAssets = $atValOperatingCashAndWc + $atValPpe + $atValIntangibles + $rkOpening.Goodwill + $rkOpening.Other

function Get-AuditTax($sales, $income, $isTarget, $length, $year, $state) {
    [decimal]$positiveIncome = [math]::Max([decimal]0, $income)
    if ($isTarget) {
        [decimal]$deduction = [math]::Min($state.Carry, [math]::Min($positiveIncome * $federalOffsetMax, $targetNolAnnualMax * $length))
        [decimal]$federal = ($positiveIncome - $deduction) * $federalTax
        [decimal]$credit = [math]::Min($state.Credit, [math]::Min($length, $federal))
        $state.Carry -= $deduction
        $state.Credit -= $credit
        return [math]::Max($federal - $credit + $positiveIncome * $irOtherTax, $sales * $irCashTaxFloor)
    }
    if ($year -eq 8) { $state.Finite = [decimal]0 }
    $state.Carry += ($positiveIncome - $income) * $postDateTaxLossRecognition
    [decimal]$finite = [math]::Min($positiveIncome, $state.Finite)
    [decimal]$indefinite = [math]::Min(($positiveIncome - $finite) * $federalOffsetMax, $state.Carry)
    $state.Finite -= $finite
    $state.Carry -= $indefinite
    return [math]::Max(($positiveIncome - $finite - $indefinite) * $federalTax + $positiveIncome * $rkOtherTax, $sales * $rkCashTaxFloor)
}

function Invoke-Audit($s, [decimal]$discountRate, [bool]$noDebt, [bool]$hold, [int]$correction) {
    [decimal]$targetAwards = $irTargetAwards
    if ($correction -ge 1) { $targetAwards = $reportedSeptemberAwards }
    [decimal]$claim = 1
    if ($s.close) {
        $claim = 1 / (1 + ($irTargetShares * $exchangeRatio + $targetAwards * $exchangeRatio * 2) / $existingShares)
    }
    [decimal]$termReturn = $discountRate
    [decimal]$baseReturn = $rate
    if ($s.rPlus -and $correction -lt 2) { $termReturn = $moatReturn; $baseReturn = $moatReturn }
    $rkState = @{ Carry=$rkIndefiniteNol; Finite=$rkFiniteNol }
    $irState = @{ Carry=$targetLegacyNol; Credit=$targetCredits }
    [decimal]$cashAndWc = $atValOperatingCashAndWc
    [decimal]$property = $atValPpe
    [decimal]$intangibles = $atValIntangibles
    [decimal]$goodwill = $rkOpening.Goodwill
    [decimal]$other = $rkOpening.Other
    [decimal]$project = $rkOpening.ProjectLoans
    [decimal]$equity = $atValAssets - $rkOpening.Debt
    [decimal]$rkDebt = $rkOpening.Debt
    [decimal]$targetDebt = 0
    [decimal]$systems = $s.seed
    [decimal]$irRunRate = $s.ip
    [decimal]$annualDivisor = 1
    [decimal]$priceEscalator = 1
    [decimal]$discountedCash = 0
    [decimal]$maxBalanceGap = 0
    [decimal]$maxUseGap = 0
    $resultRows = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        [int]$year = $i + 1
        [decimal]$beginAssets = $cashAndWc + $property + $intangibles + $goodwill + $other
        [decimal]$rkYearPart = 1
        [decimal]$irYearPart = 1
        [decimal]$decShare = 0
        if ($i -eq 0) { $rkYearPart = [decimal]11 / 12; $irYearPart = [decimal]5 / 12; $decShare = [decimal]1 / 3 }
        $systems *= (1 + $s.s[$i])
        [decimal]$small = ($electronPrice * $s.e[$i] + $hastePrice * $s.h[$i]) * $priceEscalator
        [decimal]$medium = $neutronPrices[$i] * $s.n[$i]
        [decimal]$rkRunRate = $small + $medium + $systems
        [decimal]$rkSales = $rkYearPart * $rkRunRate + $decShare * $qSales
        [decimal]$rkGross = $rkYearPart * ($small * $s.lg[$i] + $medium * $s.ng[$i] + $systems * $s.sg[$i]) + $decShare * $q4.Gross
        [decimal]$research = $rkYearPart * $s.rd[$i] + $decShare * $q4.Research
        [decimal]$overhead = $rkYearPart * $rkRunRate * $s.ga[$i] + $decShare * $q4.Overhead
        [decimal]$rkEbit = $rkGross - $research - $overhead
        [decimal]$rkDep = ($rkRunRate * $s.dep[$i] + $rkAmort[$i]) * $rkYearPart + $decShare * $q4.DA
        [decimal]$amortization = $rkAmort[$i] * $rkYearPart + $decShare * $q4.Amort
        [decimal]$rkCapex = $rkRunRate * $s.cap[$i] * $rkYearPart + $decShare * $q4.Capex
        [decimal]$closeCashAndWc = $rkRunRate * ($rkMinRate + $s.wc[$i])
        [decimal]$newProject = ($small + $medium) * $rkContractLoansRate
        [decimal]$irSales = 0
        [decimal]$irEbit = 0
        [decimal]$irDep = 0
        [decimal]$irCapex = 0
        [decimal]$targetDeltaCashAndWc = 0
        [decimal]$acqAssets = 0
        [decimal]$mergerFlow = 0
        if ($s.close) {
            $irRunRate *= (1 + $s.ig[$i])
            $irSales = $irYearPart * $irRunRate
            $irEbit = $irSales * ($s.im[$i] - $irResearchRate - $irOverheadRate)
            $irDep = $irSales * $irDAratios[$i]

            $irCapex = $irYearPart * $s.ic[$i]
            if ($correction -ge 4 -and $year -ge 5 -and $year -le 9) {
                [decimal]$preProgramCapex = $s.ic[3]
                [decimal]$fleetBudget = 0
                for ($j = 4; $j -le 8; $j++) { $fleetBudget += $s.ic[$j] - $preProgramCapex }
                $irCapex = $preProgramCapex + $fleetBudget * $fleetTiming[$i - 4] / $fleetTimingTotal
            }
            $amortization += $irYearPart * $irAmort[$i]
            $closeCashAndWc += $irRunRate * ($irMinRate + $irWcRate)
            if ($i -eq 0) {
                $targetDebt = $irDebtAtClose
                [decimal]$targetExcess = $irCashAtClose + $irOtherInvestmentAtClose - $irRunRate * $irMinRate
                [decimal]$targetOperatingEquity = $nominalPurchaseEquity - $targetExcess
                $acqAssets = $targetOperatingEquity + $targetDebt
                $targetDeltaCashAndWc = $irWcRate * $irRunRate - $irOpening.Working
                $cashAndWc += $irOpening.Working + $irRunRate * $irMinRate
                $property += $irOpening.Ppe
                $intangibles += $irOpening.Intangible
                $other += $irOpening.Other
                $goodwill += $acqAssets - ($irOpening.Working + $irRunRate * $irMinRate + $irOpening.Ppe + $irOpening.Intangible + $irOpening.Other)
                $equity += $targetOperatingEquity
                $mergerFlow = $claim * ($excess - $dealCashUse + $targetExcess) - $excess
            }
        }
        [decimal]$revenue = $rkSales + $irSales
        [decimal]$da = $rkDep + $irDep
        [decimal]$capex = $rkCapex + $irCapex
        if ($hold -and $year -gt $preFadePeriod) {
            $anchor = $resultRows[[int]$preFadePeriod - 1]
            [decimal]$multiple = $revenue / $anchor.Sales
            $rkEbit = $anchor.Ebit * $multiple - $irEbit
            $da = $anchor.DA * $multiple
            $capex = $anchor.Capex * $multiple
            $closeCashAndWc = $anchor.CashAndWc * $multiple
        }

        [decimal]$projectYield = 0
        if ($correction -ge 5) { $projectYield = $customerFinanceYield * (1 + $currentToNonCurrent) }
        [decimal]$projectInterestIncome = $project * $projectYield
        [decimal]$rkProjectProfit = $rkEbit + $projectInterestIncome
        [decimal]$rkStat = $federalTax + $rkOtherTax
        [decimal]$irStat = $federalTax + $irOtherTax
        [decimal]$unleveredIncome = $rkProjectProfit + $irEbit - [math]::Max([decimal]0, $rkProjectProfit) * $rkStat - [math]::Max([decimal]0, $irEbit) * $irStat
        if ($i -eq 9 -and -not $hold) {
            # Derive P10 capex backwards from the P11 reinvestment identity.
            [decimal]$steadyRocketProfit = $rkEbit * (1 + $s.g) + $newProject * $projectYield
            [decimal]$steadyTargetProfit = $irEbit * (1 + $s.g)
            [decimal]$steadyNopat = $steadyRocketProfit + $steadyTargetProfit -
                [math]::Max([decimal]0,$steadyRocketProfit) * $rkStat - [math]::Max([decimal]0,$steadyTargetProfit) * $irStat
            $capex = $da + ($steadyNopat * $s.g / $baseReturn - ($closeCashAndWc + $newProject) * $s.g) / (1 + $s.g)
        }
        [decimal]$rkInterest = $rkDebt * $rkCoupon
        [decimal]$irInterest = $targetDebt * $irCoupon * $irYearPart
        [decimal]$rkNi = $rkProjectProfit - $rkInterest - (Get-AuditTax $rkSales ($rkProjectProfit - $rkInterest) $false $rkYearPart $year $rkState)
        [decimal]$irNi = $irEbit - $irInterest - (Get-AuditTax $irSales ($irEbit - $irInterest) $true $irYearPart $year $irState)
        [decimal]$deltaWc = $closeCashAndWc - $cashAndWc
        [decimal]$purchase = 0
        if ($i -eq 1) { $purchase = $rkEarnout }
        [decimal]$otherUse = $newProject - $project + $purchase
        [decimal]$investment = $capex - $da + $deltaWc + $otherUse
        [decimal]$raise = 0
        if (-not $noDebt) { $raise = [math]::Max(-($rkDebt + $targetDebt), ($investment - $purchase) * $financeRatio) }
        $rkDebt += $raise
        [decimal]$ownerFlow = $rkNi + $irNi - $investment + $raise
        [decimal]$flowToCurrentOwners = $ownerFlow * $claim + $mergerFlow
        [decimal]$preClose = 0
        if ($s.close -and $i -eq 0) {
            [decimal]$rkInvestment = $investment - ($irCapex - $irDep + $targetDeltaCashAndWc)
            [decimal]$rkSeparateRaise = 0
            if (-not $noDebt) { $rkSeparateRaise = $rkInvestment * $financeRatio }
            [decimal]$rkFlow = $rkNi - $rkInvestment + $rkSeparateRaise
            $preClose = $rkFlow * 7 / 12
            if ($correction -ge 3) {
                [decimal]$decInvestment = ($q4.Capex - $q4.DA + $q4.WorkingUse) / 3
                [decimal]$decRaise = 0
                if (-not $noDebt) { $decRaise = $decInvestment * $financeRatio }
                [decimal]$decFlow = ($qEbit - $qSales * $rkCashTaxFloor) / 3 + ($projectInterestIncome - $rkInterest) / 12 - $decInvestment + $decRaise
                $preClose = $decFlow + ($rkFlow - $decFlow) * 6 / 11
            }
            $flowToCurrentOwners += (1 - $claim) * $preClose
        }
        $annualDivisor *= 1 + $discountRate
        $discountedCash += $flowToCurrentOwners / $annualDivisor

        # Roll the operating asset accounts and a separately accumulated equity ledger.
        $cashAndWc = $closeCashAndWc
        $property += $capex - ($da - $amortization)
        $intangibles -= $amortization
        $other += $otherUse
        $project = $newProject
        $equity += $rkNi + $irNi - $ownerFlow
        [decimal]$assets = $cashAndWc + $property + $intangibles + $goodwill + $other
        [decimal]$balanceGap = [math]::Abs($assets - $equity - $rkDebt - $targetDebt)
        [decimal]$useGap = [math]::Abs($assets - $beginAssets - $acqAssets - $investment)
        $maxBalanceGap = [math]::Max($maxBalanceGap, $balanceGap)
        $maxUseGap = [math]::Max($maxUseGap, $useGap)
        if ($balanceGap -gt [decimal]'0.00000001' -or $useGap -gt [decimal]'0.00000001' -or $property -lt 0 -or $intangibles -lt 0) { throw "Ledger failed for $($s.name) period $year." }
        $resultRows.Add([pscustomobject]@{
            Period=$year; Sales=$revenue; RkSales=$rkSales; IrSales=$irSales; Ebit=$rkEbit+$irEbit; RkEbit=$rkEbit; IrEbit=$irEbit
            Nopat=$unleveredIncome; FinanceRevenue=$projectInterestIncome; Interest=$rkInterest+$irInterest; NI=$rkNi+$irNi; DA=$da; Capex=$capex; WC=$deltaWc; OtherUse=$otherUse
            Borrow=$raise; CashAndWc=$cashAndWc; Property=$property; Intangibles=$intangibles; Goodwill=$goodwill; Other=$other
            Assets=$assets; Debt=$rkDebt+$targetDebt; Equity=$equity; OCF=$ownerFlow; LegacyFlow=$flowToCurrentOwners; PreClose=$preClose
            PV=$flowToCurrentOwners/$annualDivisor
        })
        $priceEscalator *= 1 + $smallPriceRate
    }

    $end = $resultRows[9]
    [decimal]$growthFactor = 1 + $s.g

    [decimal]$projectYield = 0
    if ($correction -ge 5) { $projectYield = $customerFinanceYield * (1 + $currentToNonCurrent) }
    [decimal]$termIrProfit = $end.IrEbit * $growthFactor
    [decimal]$termRkProfit = $end.RkEbit * $growthFactor + $project * $projectYield
    [decimal]$rkTermTaxable = $termRkProfit - $rkDebt * $rkCoupon
    [decimal]$irTermTaxable = $end.IrEbit * $growthFactor - $targetDebt * $irCoupon
    [decimal]$termNi = $rkTermTaxable + $irTermTaxable - [math]::Max([decimal]0,$rkTermTaxable) * $rkStat - [math]::Max([decimal]0,$irTermTaxable) * $irStat

    [decimal]$termNopat = $termRkProfit + $termIrProfit -
        [math]::Max([decimal]0,$termRkProfit) * $rkStat - [math]::Max([decimal]0,$termIrProfit) * $irStat
    [decimal]$termUse = $termNopat * $s.g / $termReturn
    [decimal]$termRaise = $termUse * $financeRatio
    if ($noDebt) { $termRaise = 0 }
    [decimal]$termFlow = $termNi - $termUse + $termRaise
    [decimal]$termValue = $termFlow / ($discountRate - $s.g)
    [decimal]$pvTerminal = $claim * $termValue / $annualDivisor
    [decimal]$unfloored = $excess + $discountedCash + $pvTerminal
    [decimal]$termGap = ($end.Capex - $end.DA) * $growthFactor + ($end.CashAndWc + $project) * $s.g - $termUse
    if (-not $hold -and $discountRate -eq $rate -and [math]::Abs($termGap) -gt [decimal]'0.00000001') { throw "Terminal reinvestment check failed for $($s.name)." }
    [pscustomobject]@{
        Value=[math]::Max([decimal]0,$unfloored) / $existingShares; Unfloored=$unfloored / $existingShares; Claim=$claim
        Shell=$resultRows; ExplicitPV=$discountedCash; TerminalPV=$pvTerminal; Terminal=$termValue; TermFlow=$termFlow
        TermNopat=$termNopat; TermUse=$termUse; TermNI=$termNi; R=$termReturn; Reinvest=$s.g/$termReturn
        TermGap=$termGap; MaxBalanceGap=$maxBalanceGap; MaxUseGap=$maxUseGap; DiscountDivisor=$annualDivisor
    }
}


[decimal]$grossRecovery = $distress.Cash + $rkOpening.Ppe * $distress.RocketPpeRate + $irOpening.Ppe * $distress.IridiumPpeRate +
    ([decimal]'118.311' + [decimal]'124.361') * $distress.RocketReceivableRate + [decimal]'118.830' * $distress.IridiumReceivableRate +
    ([decimal]'280.885' + [decimal]'62.514') * $distress.InventoryRate +
    $rkOpening.Intangible * $distress.RocketIpRate + $irOpening.Intangible * $distress.IridiumIpRate
[decimal]$priorityClaims = $rkOpening.Debt + $irDebtAtClose + $distress.PriorityClaims
[decimal]$distressDivisor = 1
for ($i = 0; $i -lt $distress.Period; $i++) { $distressDivisor *= 1 + $rate }
[decimal]$distressRaw = ($grossRecovery - $priorityClaims) / $distressDivisor
[decimal]$distressShare = [math]::Max([decimal]0,$distressRaw) / $existingShares
[decimal]$benchmarkNopat = $benchmarkEbit * (1 - $federalTax - $irOtherTax)
[decimal]$fleetAnnualCapex = $fleetCapitalCost / $fleetUsefulLife
[decimal]$modelReturnCapex = $benchmarkNopat + $benchmarkDA - $moatReturn * $benchmarkCapital
[decimal]$hurdleCapex = $benchmarkNopat + $benchmarkDA - $rate * $benchmarkCapital
[decimal]$pTotal = $distress.Prob
$weights = [decimal[]]::new(6)
$maxGaps = [decimal[]]::new(3)

'Anchor r={0:F6} L={1:F12} SepIC={2:F6} NovIC={3:F6} Excess={4:F6} Shares={5:F6} OctNovCash={6:F6}' -f $rate,$financeRatio,$sepIc,$atValAssets,$excess,$existingShares,$cashAfterSeptember
'Benchmark accounting={0:P4} cash25={1:P4} simpleCycle={2:P4} annualFleet={3:F6} capAtModelR={4:F6} capAtHurdle={5:F6}' -f
    ($benchmarkNopat/$benchmarkCapital),(($benchmarkNopat+$benchmarkDA-$benchmarkReportedCapex)/$benchmarkCapital),
    (($benchmarkNopat+$benchmarkDA-$fleetAnnualCapex)/$benchmarkCapital),$fleetAnnualCapex,$modelReturnCapex,$hurdleCapex
'Distress assets={0:F6} priority={1:F6} rawPV={2:F6} rawPerShare={3:F6} floored={4:F6}' -f $grossRecovery,$priorityClaims,$distressRaw,($distressRaw/$existingShares),$distressShare

foreach ($id in $scenarios.Keys) {
    $s = $scenarios[$id]
    $pTotal += $s.prob
    $stages = @(0..5 | ForEach-Object { Invoke-Audit $s $rate $false $false $_ })
    if ([math]::Abs($stages[0].Value - $reportedValue[$id]) -gt [decimal]'0.000051') { throw "Replication differs for $id." }
    $before = $stages[0]
    $base = $stages[5]
    if ([math]::Abs($base.Shell[9].Sales / $base.Shell[8].Sales - 1 - $s.g) -gt [decimal]'0.02') { throw "Growth fade for $id exceeds tolerance." }
    for ($step=0; $step -lt $stages.Length; $step++) { $weights[$step] += $stages[$step].Value * $s.prob }
    $altLow = Invoke-Audit $s ($rate - [decimal]'0.01') $false $false 5
    $altHigh = Invoke-Audit $s ($rate + [decimal]'0.01') $false $false 5
    $altDebt = Invoke-Audit $s $rate $true $false 5
    $altHold = Invoke-Audit $s $rate $false $true 5
    foreach ($checkedCase in @($stages + @($altLow,$altHigh,$altDebt,$altHold))) {
        $maxGaps[0] = [math]::Max($maxGaps[0],$checkedCase.MaxBalanceGap)
        $maxGaps[1] = [math]::Max($maxGaps[1],$checkedCase.MaxUseGap)
    }
    $maxGaps[2] = [math]::Max($maxGaps[2],[math]::Abs($base.TermGap))
    $base.Shell | ForEach-Object {
        if ([math]::Abs($_.NI + $_.DA - $_.Capex - $_.WC - $_.OtherUse + $_.Borrow - $_.OCF) -gt [decimal]'0.00000001') { throw "Cash bridge failed for $id." }
    }
    'Values {0} weight={1:F2} base={2:F8} R1={3:F8} R2={4:F8} R3={5:F8} R4={6:F8} R5={7:F8} low={8:F8} high={9:F8} noDebt={10:F8} hold={11:F8}' -f
        $id,$s.prob,$before.Value,$stages[1].Value,$stages[2].Value,$stages[3].Value,$stages[4].Value,$base.Value,$altLow.Value,$altHigh.Value,$altDebt.Value,$altHold.Value
    'PV {0} explicit={1:F6} term={2:F6} oldExplicit={3:F6} oldTerm={4:F6} claim={5:F10} TV={6:F6} dfDivisor={7:F10}' -f
        $id,$base.ExplicitPV,$base.TerminalPV,$before.ExplicitPV,$before.TerminalPV,$base.Claim,$base.Terminal,$base.DiscountDivisor
    'Terminal {0} R={1:P4} g={2:P4} reinvest={3:P4} NOPAT={4:F6} use={5:F6} NI={6:F6} flow={7:F6} oldUse={8:F6}' -f
        $id,$base.R,$s.g,$base.Reinvest,$base.TermNopat,$base.TermUse,$base.TermNI,$base.TermFlow,$before.TermUse
    $p1 = $base.Shell[0]
    $p10 = $base.Shell[9]
    $p6 = $base.Shell[5]
    $p9 = $base.Shell[8]
    'Path {0} P1rkSales={1:F6} P1irSales={2:F6} P1NI={3:F6} P1OCF={4:F6} P1Legacy={5:F6} P1preClose={6:F6} oldPreClose={7:F6} P10Sales={8:F6} P10Ebit={9:F6} P10margin={10:P4} incremental={11:P4} lastGrowth={12:P4} P6margin={13:P4} P6DA={14:P4} P6Capex={15:P4} P6CashWc={16:P4} P10Capex={17:F6} P10Capital={18:F6} P10Debt={19:F6} P1RK EBIT={20:F6} P10NI={21:F6}' -f
        $id,$p1.RkSales,$p1.IrSales,$p1.NI,$p1.OCF,$p1.LegacyFlow,$p1.PreClose,$before.Shell[0].PreClose,
        $p10.Sales,$p10.Ebit,($p10.Ebit/$p10.Sales),(($p10.Ebit-$p1.Ebit)/($p10.Sales-$p1.Sales)),($p10.Sales/$p9.Sales-1),
        ($p6.Ebit/$p6.Sales),($p6.DA/$p6.Sales),($p6.Capex/$p6.Sales),($p6.CashAndWc/$p6.Sales),$p10.Capex,$p10.Assets,$p10.Debt,$p1.RkEbit,$p10.NI

    [decimal]$liquidity = $excess
    if ($s.close) { $liquidity += $irCashAtClose + $irOtherInvestmentAtClose - $s.ip*$irMinRate - $dealCashUse }
    [decimal]$minimumAfterClosing = $liquidity
    foreach ($operatingPeriod in $base.Shell) {
        $liquidity += $operatingPeriod.OCF
        $minimumAfterClosing = [math]::Min($minimumAfterClosing,$liquidity)
    }
    'Runway {0}: minimum above cash floor={1:F6} operating equity P10={2:F6} client finance P1={3:F6} P10={4:F6}' -f $id,$minimumAfterClosing,$p10.Equity,$p1.FinanceRevenue,$p10.FinanceRevenue
    if ($s.close) {
        $fleetProfile = [decimal[]]::new(5)
        [decimal]$originalFleetUse = 0
        [decimal]$revisedFleetUse = 0
        for ($j = 0; $j -lt 5; $j++) {
            $originalFleetUse += $s.ic[$j+4]
            $fleetProfile[$j] = $base.Shell[$j+4].Capex - $base.Shell[$j+4].RkSales * $s.cap[$j+4]
            $revisedFleetUse += $fleetProfile[$j]
        }
        if ([math]::Abs($originalFleetUse - $revisedFleetUse) -gt [decimal]'0.00000001') { throw "Capex rephasing changes total dollars for $id." }
        'Fleet timing {0}: {1}; old total {2:F2} and new total {3:F2}.' -f $id,(($fleetProfile | ForEach-Object {'{0:F2}' -f $_}) -join ', '),$originalFleetUse,$revisedFleetUse
    }
    'Audit {0} P1–P10 OCF: {1}' -f $id,(($base.Shell | ForEach-Object { '{0:F2}' -f $_.OCF }) -join ', ')
    'Audit {0} P1–P10 initial-owner flows: {1}' -f $id,(($base.Shell | ForEach-Object { '{0:F2}' -f $_.LegacyFlow }) -join ', ')
    'Audit {0} P1–P10 operating capital: {1}' -f $id,(($base.Shell | ForEach-Object { '{0:F2}' -f $_.Assets }) -join ', ')
}

if ($pTotal -ne 1) { throw 'Scenario probabilities do not total one.' }
'Prob={0:F2} Original={1:F9} R1Total={2:F9} R2Total={3:F9} R3Total={4:F9} R4Total={5:F9} R5Total={6:F9}' -f $pTotal,$weights[0],$weights[1],$weights[2],$weights[3],$weights[4],$weights[5]
'Impacts R1={0:F9} R2={1:F9} R3={2:F9} R4={3:F9} R5={4:F9}' -f ($weights[1]-$weights[0]),($weights[2]-$weights[1]),($weights[3]-$weights[2]),($weights[4]-$weights[3]),($weights[5]-$weights[4])
'Maximum audit gaps (USDm) balance={0:E3} net use={1:E3} terminal={2:E3}' -f $maxGaps[0],$maxGaps[1],$maxGaps[2]


