
param([switch]$Wide)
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


function Get-Capital($balance) {
    $balance.MinCash + $balance.Working + $balance.Ppe + $balance.Intangible + $balance.Goodwill + $balance.Other
}

[decimal]$septCapital = Get-Capital $rkOpening
[decimal]$debtShare = $rkOpening.Debt / $septCapital
[decimal]$allQ4Sales = $q4.Electron + $q4.Haste + $q4.Systems
[decimal]$stubFraction = 2 * $decFraction
[decimal]$stubTax = $allQ4Sales * $rkCashTaxFloor * $stubFraction
[decimal]$stubOperatingCash = ($q4.Gross - $q4.Research - $q4.Overhead + $q4.DA - $q4.Capex - $q4.WorkingUse + $q4.QuarterlySBC) * $stubFraction - $stubTax
[decimal]$stubNetInterest = $q4.NetInterest * $stubFraction
[decimal]$openingExcess = $rkOpening.Liquid + $stubOperatingCash + $stubNetInterest - $rkOpening.MinCash
$rkAtVal = $rkOpening.Clone()
$rkAtVal.Working += $q4.WorkingUse * $stubFraction
$rkAtVal.Ppe += ($q4.Capex - $q4.DA + $q4.Amort) * $stubFraction
$rkAtVal.Intangible -= $q4.Amort * $stubFraction
[decimal]$rkAtValCapital = Get-Capital $rkAtVal
[decimal]$rkAtValEquity = $rkAtValCapital - $rkAtVal.Debt

function Get-RocketTax([decimal]$sales, [decimal]$pretax, [int]$period, $taxPools) {
    if ($period -eq 8) { $taxPools.Finite = [decimal]0 }
    if ($pretax -le 0) {
        $taxPools.Unlimited += -$pretax * $postDateTaxLossRecognition
        return $sales * $rkCashTaxFloor
    }
    [decimal]$oldUse = [math]::Min($pretax, $taxPools.Finite)
    $taxPools.Finite -= $oldUse
    [decimal]$newUse = [math]::Min(($pretax - $oldUse) * $federalOffsetMax, $taxPools.Unlimited)
    $taxPools.Unlimited -= $newUse
    [decimal]$tax = ($pretax - $oldUse - $newUse) * $federalTax + $pretax * $rkOtherTax
    [math]::Max($tax, $sales * $rkCashTaxFloor)
}

function Get-IridiumTax([decimal]$sales, [decimal]$pretax, [decimal]$fraction, $taxPools) {
    [decimal]$income = [math]::Max([decimal]0, $pretax)
    [decimal]$use = [math]::Min($taxPools.Loss, [math]::Min($income * $federalOffsetMax, $targetNolAnnualMax * $fraction))
    $taxPools.Loss -= $use
    [decimal]$credit = [math]::Min($taxPools.Credit, [math]::Min($fraction, ($income - $use) * $federalTax))
    $taxPools.Credit -= $credit
    [decimal]$tax = ($income - $use) * $federalTax + $income * $irOtherTax - $credit
    [math]::Max($tax, $sales * $irCashTaxFloor)
}

function Invoke-Case($scenario, [decimal]$r, [bool]$noNewBorrowing, [bool]$holdRatios) {
    $rocket = $rkAtVal.Clone()
    $iridium = @{ MinCash=[decimal]0; Working=[decimal]0; Ppe=[decimal]0; Intangible=[decimal]0; Goodwill=[decimal]0; Other=[decimal]0; Debt=[decimal]0 }
    $rkTaxPools = @{ Finite=$rkFiniteNol; Unlimited=$rkIndefiniteNol }
    $irTaxPools = @{ Loss=$targetLegacyNol; Credit=$targetCredits }
    [decimal]$priorEquity = $rkAtValEquity
    [decimal]$priorCapital = $rkAtValCapital
    [decimal]$debt = $rkAtVal.Debt
    [decimal]$irDebt = 0
    [decimal]$systemsSales = $scenario.seed
    [decimal]$irAnnual = $scenario.ip
    [decimal]$pElectron = $electronPrice
    [decimal]$pHaste = $hastePrice
    [decimal]$discountFactor = 1
    [decimal]$discountedFlows = 0
    [decimal]$capitalAdded = 0
    [decimal]$equityAdded = 0
    [decimal]$targetExcess = 0
    [decimal]$dealAdjustment = 0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        [decimal]$rocketOpeningDebt = $debt - $irDebt
        [decimal]$openingIrDebt = $irDebt
        [decimal]$electron = $pElectron * $scenario.e[$i]
        [decimal]$haste = $pHaste * $scenario.h[$i]
        [decimal]$neutron = $neutronPrices[$i] * $scenario.n[$i]
        [decimal]$systemsSales = $systemsSales * (1 + $scenario.s[$i])
        [decimal]$systems = $systemsSales
        [decimal]$rkAnnual = $electron + $haste + $neutron + $systems
        [decimal]$rkGross = ($electron + $haste) * $scenario.lg[$i] + $neutron * $scenario.ng[$i] + $systems * $scenario.sg[$i]
        [decimal]$rkResearch = $scenario.rd[$i]
        [decimal]$rkOverhead = $rkAnnual * $scenario.ga[$i]
        [decimal]$rkAmortization = $rkAmort[$i]
        [decimal]$rkDA = $rkAnnual * $scenario.dep[$i] + $rkAmortization
        [decimal]$rkCapex = $rkAnnual * $scenario.cap[$i]
        [decimal]$endLoans = ($electron + $haste + $neutron) * $rkContractLoansRate
        [decimal]$rkMin = $rkAnnual * $rkMinRate
        [decimal]$rkWorking = $rkAnnual * $scenario.wc[$i]
        [decimal]$earnoutCash = 0
        if ($period -eq 2) { $earnoutCash = $rkEarnout }

        if ($period -eq 1) {
            $electron = $electron * $fyFraction + $q4.Electron * $decFraction
            $haste = $haste * $fyFraction + $q4.Haste * $decFraction
            $neutron *= $fyFraction
            $systems = $systems * $fyFraction + $q4.Systems * $decFraction
            $rkGross = $rkGross * $fyFraction + $q4.Gross * $decFraction
            $rkResearch = $rkResearch * $fyFraction + $q4.Research * $decFraction
            $rkOverhead = $rkOverhead * $fyFraction + $q4.Overhead * $decFraction
            $rkAmortization = $rkAmortization * $fyFraction + $q4.Amort * $decFraction
            $rkDA = $rkDA * $fyFraction + $q4.DA * $decFraction
            $rkCapex = $rkCapex * $fyFraction + $q4.Capex * $decFraction
        }
        [decimal]$rkSales = $electron + $haste + $neutron + $systems
        [decimal]$irSales = 0
        [decimal]$irGross = 0
        [decimal]$irResearch = 0
        [decimal]$irOverhead = 0
        [decimal]$irDA = 0
        [decimal]$irCapex = 0
        [decimal]$irAmortization = 0
        [decimal]$irMin = 0
        [decimal]$irWorking = 0
        [decimal]$irInterest = 0
        [decimal]$irFraction = 1
        [decimal]$acquiredCapital = 0
        [decimal]$acquiredEquity = 0

        if ($scenario.close) {
            $irAnnual *= (1 + $scenario.ig[$i])
            $irMin = $irAnnual * $irMinRate
            $irWorking = $irAnnual * $irWcRate
            if ($period -eq 1) {
                $irFraction = $afterCloseFraction
                $iridium = $irOpening.Clone()
                $iridium.MinCash = $irMin
                $iridium.Debt = $irDebtAtClose
                $irDebt = $irDebtAtClose
                $debt += $irDebtAtClose
                $openingIrDebt = $irDebtAtClose
                $targetExcess = $irCashAtClose - $irMin + $irOtherInvestmentAtClose
                [decimal]$targetBookEquity = (Get-Capital $iridium) - $irDebtAtClose + $targetExcess
                $iridium.Goodwill += $nominalPurchaseEquity - $targetBookEquity
                $acquiredCapital = Get-Capital $iridium
                $acquiredEquity = $acquiredCapital - $irDebtAtClose
                $capitalAdded = $acquiredCapital
                $equityAdded = $acquiredEquity
                $dealAdjustment = -$dealCashUse + $legacyClaim * $targetExcess - (1 - $legacyClaim) * ($openingExcess - $dealCashUse)
            }
            $irSales = $irAnnual * $irFraction
            $irGross = $irSales * $scenario.im[$i]
            $irResearch = $irSales * $irResearchRate
            $irOverhead = $irSales * $irOverheadRate
            $irDA = $irSales * $irDAratios[$i]
            $irCapex = $scenario.ic[$i] * $irFraction
            $irAmortization = $irAmort[$i] * $irFraction
            $irInterest = $openingIrDebt * $irCoupon * $irFraction
        }

        [decimal]$sales = $rkSales + $irSales
        if ($holdRatios -and $period -gt $preFadePeriod) {
            $reference = $rows[$preFadePeriod - 1]
            if ($scenario.close) {
                $irDA = $irSales * $reference.IrDA / $reference.Ir
                $irCapex = $irSales * $reference.IrCapex / $reference.Ir
            }
            $rkDA = $sales * $reference.DA / $reference.Sales - $irDA
            $rkCapex = $sales * $reference.Capex / $reference.Sales - $irCapex
            $rkWorking = $sales * ($reference.MinCash + $reference.Working) / $reference.Sales - $rkMin - $irMin - $irWorking
            $rkOverhead = ($rkGross - $rkResearch) + ($irGross - $irResearch - $irOverhead) - $sales * $reference.Margin
        }

        [decimal]$rkEbit = $rkGross - $rkResearch - $rkOverhead
        [decimal]$irEbit = $irGross - $irResearch - $irOverhead
        if ($period -eq 10 -and -not $holdRatios) {
            # Match sustainable capex to the terminal investment identity at the base discount rate.
            [decimal]$normalReturn = $rate
            if ($scenario.rPlus) { $normalReturn = $moatReturn }
            [decimal]$steadyNopat = $rkEbit - [math]::Max([decimal]0, $rkEbit) * ($federalTax + $rkOtherTax) +
                $irEbit - [math]::Max([decimal]0, $irEbit) * ($federalTax + $irOtherTax)
            [decimal]$cashAndWorking = $rkMin + $irMin + $rkWorking + $irWorking + $endLoans
            [decimal]$steadyCapex = $rkDA + $irDA + $scenario.g / $normalReturn * $steadyNopat -
                $scenario.g / (1 + $scenario.g) * $cashAndWorking
            if ($scenario.close) { $irCapex = $steadyCapex - $rkCapex } else { $rkCapex = $steadyCapex }
            if ($rkCapex -lt 0 -or $irCapex -lt 0) { throw "Negative sustaining capex in $($scenario.name)." }
        }
        [decimal]$rkInterest = $rocketOpeningDebt * $rkCoupon
        [decimal]$rkTax = Get-RocketTax $rkSales ($rkEbit - $rkInterest) $period $rkTaxPools
        [decimal]$irTax = 0
        if ($scenario.close) { $irTax = Get-IridiumTax $irSales ($irEbit - $irInterest) $irFraction $irTaxPools }
        [decimal]$rkNI = $rkEbit - $rkInterest - $rkTax
        [decimal]$irNI = $irEbit - $irInterest - $irTax
        [decimal]$rkDeltaWc = $rkMin + $rkWorking - $rocket.MinCash - $rocket.Working
        [decimal]$irDeltaWc = $irMin + $irWorking - $iridium.MinCash - $iridium.Working
        [decimal]$otherInvestment = $endLoans - $rocket.ProjectLoans + $earnoutCash
        [decimal]$rkNetInv = $rkCapex - $rkDA + $rkDeltaWc + $otherInvestment
        [decimal]$irNetInv = $irCapex - $irDA + $irDeltaWc
        [decimal]$netInvestment = $rkNetInv + $irNetInv
        [decimal]$borrow = 0
        if (-not $noNewBorrowing) { $borrow = [math]::Max(-$debt, $debtShare * ($netInvestment - $earnoutCash)) }
        $debt += $borrow
        [decimal]$operatingFlow = $rkNI + $irNI - $netInvestment + $borrow
        [decimal]$legacyFlow = $operatingFlow
        [decimal]$transactionFlow = 0
        if ($scenario.close) {
            $legacyFlow = $operatingFlow * $legacyClaim
            if ($period -eq 1) {
                [decimal]$rkBorrow = 0
                if (-not $noNewBorrowing) { $rkBorrow = $debtShare * ($rkNetInv - $earnoutCash) }
                [decimal]$preCloseFlow = ($rkNI - $rkNetInv + $rkBorrow) * $preCloseFraction
                $transactionFlow = $dealAdjustment
                $legacyFlow += (1 - $legacyClaim) * $preCloseFlow + $transactionFlow
            }
        }

        $rocket.MinCash = $rkMin
        $rocket.Working = $rkWorking
        $rocket.Ppe += $rkCapex - $rkDA + $rkAmortization
        $rocket.Intangible -= $rkAmortization
        $rocket.Other += $otherInvestment
        $rocket.ProjectLoans = $endLoans
        $iridium.MinCash = $irMin
        $iridium.Working = $irWorking
        $iridium.Ppe += $irCapex - $irDA + $irAmortization
        $iridium.Intangible -= $irAmortization
        [decimal]$capital = (Get-Capital $rocket) + (Get-Capital $iridium)
        [decimal]$equity = $priorEquity + $acquiredEquity + $rkNI + $irNI - $operatingFlow
        if ([math]::Abs($capital - $priorCapital - $acquiredCapital - $netInvestment) -gt [decimal]'0.00000001' -or
            [math]::Abs($capital - $debt - $equity) -gt [decimal]'0.00000001') { throw "Balance sheet does not balance in $($scenario.name) year $period." }
        if ($rocket.Ppe -lt 0 -or $rocket.Intangible -lt 0 -or $iridium.Ppe -lt 0 -or $iridium.Intangible -lt 0) {
            throw "A long-lived asset balance is negative in $($scenario.name) year $period."
        }
        $discountFactor *= (1 + $r)
        [decimal]$pv = $legacyFlow / $discountFactor
        $discountedFlows += $pv
        $rows.Add([pscustomobject]@{
            P=$period; Electron=$electron; Haste=$haste; Neutron=$neutron; Systems=$systems; Ir=$irSales; Sales=$sales
            Gross=$rkGross + $irGross; RD=$rkResearch + $irResearch; SGA=$rkOverhead + $irOverhead
            EBIT=$rkEbit + $irEbit; Margin=($rkEbit + $irEbit) / $sales; IrEbit=$irEbit; RkEbit=$rkEbit
            SBC=$rkSales * $rkSbc[$i] + $irSales * $irSbc; Interest=$rkInterest + $irInterest; Tax=$rkTax + $irTax; NI=$rkNI + $irNI
            DA=$rkDA + $irDA; Capex=$rkCapex + $irCapex; DeltaWC=$rkDeltaWc + $irDeltaWc; OtherInv=$otherInvestment; Borrow=$borrow
            OCF=$operatingFlow; Tx=$transactionFlow; Legacy=$legacyFlow; PV=$pv; IrDA=$irDA; IrCapex=$irCapex
            MinCash=$rkMin + $irMin; Working=$rkWorking + $irWorking; Ppe=$rocket.Ppe + $iridium.Ppe
            Intangible=$rocket.Intangible + $iridium.Intangible; Goodwill=$rocket.Goodwill + $iridium.Goodwill
            Other=$rocket.Other + $iridium.Other; Capital=$capital; Debt=$debt; Equity=$equity
            RkNol=$rkTaxPools.Unlimited + $rkTaxPools.Finite; IrNol=$irTaxPools.Loss
        })
        $priorCapital = $capital
        $priorEquity = $equity
        $pElectron *= (1 + $smallPriceRate)
        $pHaste *= (1 + $smallPriceRate)
    }

    $last = $rows[9]
    [decimal]$Rnew = $r
    if ($scenario.rPlus) { $Rnew = $moatReturn }
    [decimal]$g = $scenario.g
    [decimal]$gScale = 1 + $g
    [decimal]$tRkEbit = $last.RkEbit * $gScale
    [decimal]$tIrEbit = $last.IrEbit * $gScale
    [decimal]$tRkInt = ($debt - $irDebt) * $rkCoupon
    [decimal]$tIrInt = $irDebt * $irCoupon
    [decimal]$rkStat = $federalTax + $rkOtherTax
    [decimal]$irStat = $federalTax + $irOtherTax
    [decimal]$nopat = $tRkEbit - [math]::Max([decimal]0, $tRkEbit) * $rkStat + $tIrEbit - [math]::Max([decimal]0, $tIrEbit) * $irStat
    [decimal]$terminalNI = $tRkEbit - $tRkInt - [math]::Max([decimal]0, ($tRkEbit - $tRkInt)) * $rkStat +
        $tIrEbit - $tIrInt - [math]::Max([decimal]0, ($tIrEbit - $tIrInt)) * $irStat
    [decimal]$reinvestmentRate = $g / $Rnew
    [decimal]$terminalInvestment = $nopat * $reinvestmentRate
    if (-not $holdRatios -and $r -eq $rate) {
        [decimal]$impliedInvestment = ($last.Capex - $last.DA) * $gScale +
            ($last.MinCash + $last.Working + $rocket.ProjectLoans) * $g
        if ([math]::Abs($impliedInvestment - $terminalInvestment) -gt [decimal]'0.00000001') {
            throw "Terminal investment does not reconcile to sustainable operating ratios in $($scenario.name)."
        }
    }
    [decimal]$terminalBorrow = 0
    if (-not $noNewBorrowing) { $terminalBorrow = $debtShare * $terminalInvestment }
    [decimal]$terminalFlow = $terminalNI - $terminalInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalFlow / ($r - $g)
    [decimal]$legacyTerminalValue = $terminalValue
    if ($scenario.close) { $legacyTerminalValue *= $legacyClaim }
    [decimal]$terminalPV = $legacyTerminalValue / $discountFactor
    [decimal]$unflooredEquity = $openingExcess + $discountedFlows + $terminalPV
    [decimal]$flooredShare = [math]::Max([decimal]0, $unflooredEquity) / $existingShares
    [decimal]$endingGrowth = $last.Sales / $rows[8].Sales - 1
    if (-not $holdRatios -and [math]::Abs($endingGrowth - $g) -gt [decimal]'0.02') { throw "P10 growth exceeds two-point terminal tolerance in $($scenario.name)." }
    [pscustomobject]@{
        Rows=$rows; TerminalPV=$terminalPV; ExplicitPV=$discountedFlows; Terminal=$terminalValue
        g=$g; R=$Rnew; ReinvestmentRate=$reinvestmentRate; NOPAT=$nopat; TNI=$terminalNI; TNetInv=$terminalInvestment
        TBorrow=$terminalBorrow; TFlow=$terminalFlow; Growth10=$endingGrowth; PerShare=$flooredShare; Equity=$unflooredEquity
        TargetCapital=$capitalAdded; TargetEquity=$equityAdded; TargetExcess=$targetExcess; DealAdjustment=$dealAdjustment
    }
}


function Get-DiscountDivisor([decimal]$r, [int]$periods) {
    [decimal]$divisor = 1
    for ($p = 0; $p -lt $periods; $p++) { $divisor *= (1 + $r) }
    $divisor
}

function Get-HistoricalCapital($historical, [decimal]$cashFloor, [decimal]$otherAssets) {
    $historical.Equity + $historical.Debt - $historical.Liquid + $historical.Sales * $cashFloor - $otherAssets
}

function Get-DistressEquity {
    $distress.Cash + $rkOpening.Ppe * $distress.RocketPpeRate + $irOpening.Ppe * $distress.IridiumPpeRate +
        ([decimal]'118.311' + [decimal]'124.361') * $distress.RocketReceivableRate +
        [decimal]'118.830' * $distress.IridiumReceivableRate +
        ([decimal]'280.885' + [decimal]'62.514') * $distress.InventoryRate +
        $rkOpening.Intangible * $distress.RocketIpRate + $irOpening.Intangible * $distress.IridiumIpRate -
        $rkOpening.Debt - $irDebtAtClose - $distress.PriorityClaims
}

function Get-FloorDistress([decimal]$r) {
    [decimal]$present = (Get-DistressEquity) / (Get-DiscountDivisor $r $distress.Period)
    [math]::Max([decimal]0, $present) / ($existingShares + $newShares)
}

function Format-Values($values, [string]$format) {
    ($values | ForEach-Object { ([decimal]$_).ToString($format, [Globalization.CultureInfo]::InvariantCulture) }) -join ' | '
}

if (([decimal]121 / (Get-DiscountDivisor ([decimal]'0.10') 2)) -ne [decimal]100) { throw 'Decimal discount check failed.' }

$rk25Capital = Get-HistoricalCapital $rk25 $rkMinRate $rk25.Restricted
$rk24Capital = Get-HistoricalCapital $rk24 $rkMinRate $rk24.Restricted
$rkAvgCapital = ($rk25Capital + $rk24Capital) / 2
$rkRoi = -[decimal]'228.838' / $rkAvgCapital
$ir25Capital = Get-HistoricalCapital $ir25 $irMinRate $ir25.Investment
$ir24Capital = Get-HistoricalCapital $ir24 $irMinRate $ir24.Investment
$irAvgCapital = ($ir25Capital + $ir24Capital) / 2
$irNopat = [decimal]'235.980' * (1 - $federalTax - $irOtherTax)
$irRoi = $irNopat / $irAvgCapital
$irCashReturn = ($irNopat + [decimal]'210.207' - [decimal]'100.280') / $irAvgCapital

'CONSTANTS r/shares/Sept cash and securities/stub operating cash/stub interest/min cash/excess/Sept capital/Nov capital/debt/L'
Format-Values @($rate,$existingShares,$rkOpening.Liquid,$stubOperatingCash,$stubNetInterest,$rkOpening.MinCash,$openingExcess,$septCapital,$rkAtValCapital,$rkOpening.Debt,$debtShare) '0.000000'
'ACQUISITION cash price/cash costs/new shares/legacy fraction/debt'
Format-Values @($dealCash,$postDateClosingCosts,$newShares,$legacyClaim,$irDebtAtClose) '0.000000'
'HISTORY RK24 IC/RK25 IC/RK ROIC/IR24 IC/IR25 IC/IR NOPAT/IR ROIC/IR cash return'
Format-Values @($rk24Capital,$rk25Capital,$rkRoi,$ir24Capital,$ir25Capital,$irNopat,$irRoi,$irCashReturn) '0.000000'

[decimal]$probabilitySum = $distress.Prob
[decimal]$weighted = 0
foreach ($entry in $scenarios.GetEnumerator()) {
    $cfg = $entry.Value
    $id = $entry.Key
    $probabilitySum += $cfg.prob
    $base = Invoke-Case $cfg $rate $false $false
    $lower = Invoke-Case $cfg ($rate - [decimal]'0.01') $false $false
    $higher = Invoke-Case $cfg ($rate + [decimal]'0.01') $false $false
    $noDebt = Invoke-Case $cfg $rate $true $false
    $frozen = Invoke-Case $cfg $rate $false $true
    $weighted += $cfg.prob * $base.PerShare
    "OUTCOME $id - $($cfg.name)"
    'P | E | H | N | Systems | Ir | Total | GP | RD | SG&A | EBIT | EBIT margin % | interest | tax | NI'
    foreach ($row in $base.Rows) {
        Format-Values @($row.P,$row.Electron,$row.Haste,$row.Neutron,$row.Systems,$row.Ir,$row.Sales,$row.Gross,
            $row.RD,$row.SGA,$row.EBIT,(100*$row.Margin),$row.Interest,$row.Tax,$row.NI) '0.0'
    }
    'P | DA | Capex | Change WC | Other | Borrow | Op owner CF | Existing owners CF | PV | Cash min | Noncash WC | PPE | Net other incl intangibles | Debt | Eq'
    foreach ($row in $base.Rows) {
        Format-Values @($row.P,$row.DA,$row.Capex,$row.DeltaWC,$row.OtherInv,$row.Borrow,$row.OCF,$row.Legacy,
            $row.PV,$row.MinCash,$row.Working,$row.Ppe,($row.Intangible+$row.Goodwill+$row.Other),$row.Debt,$row.Equity) '0.0'
    }
    if ($Wide) {
        'P | Intangibles | Goodwill | Other | Invested capital | SBC in cost | Rocket NOL | Iridium NOL | Iridium EBIT | Deal flow'
        foreach ($row in $base.Rows) {
            Format-Values @($row.P,$row.Intangible,$row.Goodwill,$row.Other,$row.Capital,$row.SBC,$row.RkNol,$row.IrNol,$row.IrEbit,$row.Tx) '0.000'
        }
    }
    'BRIDGE PV explicit/PV terminal/unfloored equity/unfloored share/floored share'
    Format-Values @($base.ExplicitPV,$base.TerminalPV,$base.Equity,($base.Equity/$existingShares),$base.PerShare) '0.0000'
    'TERMINAL g/P10 growth/P10 margin/R/reinvestment percentage/NOPAT/net income/net investment/borrow/OCF/TV'
    Format-Values @($base.g,$base.Growth10,$base.Rows[9].Margin,$base.R,$base.ReinvestmentRate,$base.NOPAT,$base.TNI,
        $base.TNetInv,$base.TBorrow,$base.TFlow,$base.Terminal) '0.0000'
    'EXTRAS target added capital/target added book equity/target excess/legacy deal adjustment/final Iridium EBIT share'
    Format-Values @($base.TargetCapital,$base.TargetEquity,$base.TargetExcess,$base.DealAdjustment,
        ($base.Rows[9].IrEbit/$base.Rows[9].EBIT)) '0.0000'
    'SENS r-100/r+100/no incremental borrowing/freeze after period 6'
    Format-Values @($lower.PerShare,$higher.PerShare,$noDebt.PerShare,$frozen.PerShare) '0.0000'
}
$distressEquity = Get-DistressEquity
$distressPv = $distressEquity / (Get-DiscountDivisor $rate $distress.Period)
$distressValue = Get-FloorDistress $rate
$weighted += $distress.Prob * $distressValue
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to one.' }
'DISTRESS gross recoveries/financing claims/priority claims/shortfall/PV shortfall/unfloored per existing share/floor/lower rate/higher rate'
Format-Values @(($distressEquity + $irDebtAtClose + $rkOpening.Debt + $distress.PriorityClaims),
    ($irDebtAtClose + $rkOpening.Debt),$distress.PriorityClaims,$distressEquity,$distressPv,
    ($distressPv/($existingShares+$newShares)),$distressValue,(Get-FloorDistress ($rate-[decimal]'0.01')),
    (Get-FloorDistress ($rate+[decimal]'0.01'))) '0.0000'
'PROBABILITY SUM / WEIGHTED PER SHARE'
Format-Values @($probabilitySum,$weighted) '0.0000'





