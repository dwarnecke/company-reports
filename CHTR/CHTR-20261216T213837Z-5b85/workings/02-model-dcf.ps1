param(
    [ValidateSet('Base','Inputs','Ranges','Full')] [string]$Mode = 'Base',
    [ValidateSet('Initial','Final')] [string]$Version = 'Final',
    [string]$OutputDirectory
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions, millions of subscribers and shares, dollars per month. DECIMAL model.
# Treasury December 2026 curve and Damodaran December 1, 2026 (adjusted payout).
$treasury = [decimal]'0.0484'
$erp = [decimal]'0.0462'
$r = $treasury + $erp
$g = [decimal]'0.0225'
$valuationDate = [datetime]'2026-12-16'
$shares = [decimal]'164.769090'
$bookEquity = [decimal]'29.820'
$bookDebt = [decimal]'107.052'
$faceDebt = [decimal]'108.574'
$vendorDebt = [decimal]'1.180'
$financeLease = [decimal]'0.737'
$parentPreferredBook = [decimal]'0.159'
$parentPreferredIncome = [decimal]'0.011'
$coxPreferred = [decimal]'6.000'
$coxCoupon = [decimal]'0.4125'
$cashFloor = [decimal]'0.573'
$excessCash = [decimal]0
$excessInvestments = [decimal]0
$investedBook = $bookDebt+$vendorDebt+$bookEquity+$parentPreferredBook
# Finance leases are separately reclassified out of GAAP operating liabilities.
$investedBook += $financeLease
$debtShare = ($bookDebt+$vendorDebt+$financeLease)/$investedBook
$startCoupon = ($faceDebt*[decimal]'0.053' + $vendorDebt*[decimal]'0.058' + $financeLease*[decimal]'0.061') / ($faceDebt+$vendorDebt+$financeLease)
$bookTax = [decimal]'0.245'
$legacyROIC = [decimal]'0.0849'
$taxTimingShield = @('0.53','0.46','0.34','0.24','0.13','0.07','0.03','0','0','0')
$taxCarryUse = @('0.12','0.085','0.05','0.025','0','0','0','0','0','0')
$annualMaturity = @('2.305','6.516','7.183','16.588','5.5','5.0','6.0','5.0','5.0','5.0')
$adInventoryIndex = [decimal]100
$probabilities = [ordered]@{ A=[decimal]'0.20'; B=[decimal]'0.50'; C=[decimal]'0.25'; D=[decimal]'0.05' }
$pastRevenue = [decimal]'66.464'
$recovery = @{ Year=4; EBITDA=[decimal]'15.5'; Multiple=[decimal]'5.5'; Cash=[decimal]'0.573'; Costs=[decimal]'1.5'; Secured=[decimal]'81.840'; AssetBacked=[decimal]'3.613'; Unsecured=[decimal]'26.734'; Preferred=[decimal]'6.159' }

# Q3 Q form and earnings exhibit, balance expressed as net operating capital.
# EIP facility is dedicated nonrecourse asset financing and paired with handsets.
# Accrued interest is excluded from WC and retained as a financing accrual.
$opening = @{
    Cash=[decimal]'0.573'; Plant=[decimal]'62.786'; Relationships=[decimal]'6.091'
    FranchisesAndGoodwill=[decimal]'97.663'; EIP=[decimal]'2.700'; EIPFacility=[decimal]'1.696'
    NonEIPCurrentAssets=[decimal]'4.245'; NonEIPOtherAssets=[decimal]'4.407'
    NonFinCurrentLiab=[decimal]'12.009'; InterestAccrued=[decimal]'1.455'
    OtherOpLiab=[decimal]'6.275'; DTL=[decimal]'18.819'
}
# The estimate of finance leases is carved out of OtherOpLiab. The current
# finance portion is immaterial for the condensed presentation. Q3 cash includes
# no distributed surplus. Opening debt uses contractual face for cash flows.
$opening['OtherOpLiab'] = $opening['OtherOpLiab'] - $financeLease

# Q4 estimate, comparable consolidated categories, separate from the latest quarter.
# 9M26 combined capex $9.924bn and full-year guide $13bn excl. transition.
$q4 = @{
    Internet='7.08'; Mobile='1.24'; Video='3.49'; Voice='0.355'; SMB='1.10'
    Enterprise='1.607'; Ads='0.545'; Devices='0.74'; OtherFees='0.38'
    Programming='2.30'; MobileNetwork='0.77'; DeviceCost='0.705'; OtherDirect='0.82'
    Field='1.69'; Care='0.88'; Sales='1.14'; Overhead='1.57'; SBC='0.182'
    Transition='0.20'; Savings='0'; PlantDA='2.64'; RelationshipDA='0.21'
    CPE='0.72'; Scalable='0.34'; Upgrade='0.71'; Support='0.59'; Rural='0.31'; Extension='0.48'
    Grants='0.045'; VendorAccrualChange='0.05'; DeferredShield='0.16'; CarryUse='0.03'
    WorkingInvestment='0.12'; ContractInvestment='0.02'; OtherExpense='0.02'
}

# Anchors are annual billable equivalents for Dec-to-Dec periods 1, 3, 5, 8, 10.
# Dollar endpoints are judged separately from the research revenue anchors.
$paths = @{
 A = @{
    Fixed=@('31.90','32.80','35','36.9','38'); FixedYield=@('73.70','75.70','79','83.70','88')
    Mobile=@('15.05','19.4','23','27.3','30'); MobileYield=@('30.10','30.15','31','32.8','34')
    Video=@('12.85','10.7','8.65','6.8','5.85'); VideoYield=@('88.3','87','88.5','87.5','87.5')
    Voice=@('4.55','3.8','3.2','2.65','2.25'); VoiceYield=@('24.8','24.5','24','25','28.5')
    SMB=@('2.22','2.27','2.34','2.43','2.50'); SMBYield=@('164','169','176','183','185')
    Enterprise=@('0.505','0.535','0.565','0.622','0.655'); EnterpriseYield=@('1090','1115','1115','1160','1200')
    Ads=@('1.61','1.67','1.78','1.97','2.1'); Devices=@('6.8','8.1','9.1','10.2','11.0')
    DeviceYield=@('490','505','530','550','552'); OtherFees=@('1.42','1.55','1.69','1.81','1.85')
    Passings=@('71.6','73.6','75.4','78.0','79.6'); Retention=@('0.11','0.15','0.15','0.15','0.15')
    CostSavingsRaw=@('0.55','1.65','2.35','2.45','2.50')
    Wholesale=@('17.5','17.0','16.8','16.5','16.5')
    CPE=@('2.84','2.82','2.94','3.28','3.50'); Scalable=@('1.59','1.56','1.75','1.94','2.10')
    Upgrade=@('2.82','2.32','2.10','2.20','2.24'); Support=@('2.43','2.23','2.20','2.30','2.35')
    Rural=@('1.17','0.55','0.30','0.18','0.15'); Extension=@('2.07','1.85','1.80','1.64','1.67')
    PlantDA=@('10.05','10.2','10.15','9.7','9.60'); RelationshipDA=@('0.91','0.81','0.67','0','0')
    CreditCoupon='0.064'; WCCharge=@('0.18','0.18','0.19','0.18','0.16')
    Repay=@('2.2','3.1','3.45','2.0','1.15','0.75','0.5','0','0','0')
    MoatReturn='0.112'
 }
 B = @{
    Fixed=@('31.36','30.83','31','29.9','30'); FixedYield=@('72.9','73.3','76','80.0','83')
    Mobile=@('14.85','17.7','20','22.6','24'); MobileYield=@('29.8','29.7','30','31.3','32')
    Video=@('12.62','10.45','8.75','6.49','5.57'); VideoYield=@('88','87.5','87.8','87.8','86')
    Voice=@('4.42','3.7','3.04','2.4','2.05'); VoiceYield=@('24.5','24','22.5','25','28')
    SMB=@('2.18','2.17','2.18','2.19','2.21'); SMBYield=@('163','166','172','175','178')
    Enterprise=@('0.502','0.52','0.54','0.567','0.585'); EnterpriseYield=@('1070','1085','1105','1108','1099')
    Ads=@('1.59','1.61','1.67','1.77','1.81'); Devices=@('6.68','7.35','8.20','8.5','8.9')
    DeviceYield=@('485','493','520','540','551'); OtherFees=@('1.40','1.48','1.56','1.60','1.70')
    Passings=@('71.5','73.1','74.5','76.2','77.4'); Retention=@('0.30','0.55','0.55','0.57','0.58')
    CostSavingsRaw=@('0.46','1.25','1.55','1.65','1.68')
    Wholesale=@('17.9','17.9','17.65','17.45','17.35')
    CPE=@('2.80','2.72','2.65','2.69','2.75'); Scalable=@('1.56','1.48','1.45','1.51','1.55')
    Upgrade=@('2.78','2.25','1.75','1.77','1.80'); Support=@('2.38','2.17','2.05','2.04','2.05')
    Rural=@('1.17','0.53','0.28','0.15','0.12'); Extension=@('1.98','1.53','1.45','1.37','1.40')
    PlantDA=@('10.0','9.85','9.3','8.2','7.95'); RelationshipDA=@('0.91','0.81','0.67','0','0')
    CreditCoupon='0.069'; WCCharge=@('0.16','0.15','0.15','0.13','0.11')
    Repay=@('1.65','2.35','2.5','1.1','0.6','0.35','0','0','0','0')
    MoatReturn='0.104'
 }
 C = @{
    Fixed=@('31.10','28.8','26.5','22.0','22.5'); FixedYield=@('71.80','69.0','69','70','72')
    Mobile=@('14.6','16.05','17','15.9','16'); MobileYield=@('29.0','28.1','28','28.10','29')
    Video=@('12.4','9.7','8.06','5.8','4.95'); VideoYield=@('87','86','86','85','84')
    Voice=@('4.36','3.51','2.87','2.05','1.81'); VoiceYield=@('24.3','23.9','22','22.4','23.5')
    SMB=@('2.16','2.08','1.98','1.85','1.78'); SMBYield=@('162','163','166','172','176')
    Enterprise=@('0.500','0.511','0.518','0.527','0.535'); EnterpriseYield=@('1065','1060','1050','1040','1050')
    Ads=@('1.56','1.56','1.58','1.57','1.59'); Devices=@('6.6','6.8','7.2','6.5','6.35')
    DeviceYield=@('480','484','498','510','519'); OtherFees=@('1.37','1.39','1.39','1.38','1.37')
    Passings=@('71.5','72.7','73.5','73.8','74.1'); Retention=@('0.51','0.83','1.04','1.18','1.20')
    CostSavingsRaw=@('0.38','0.82','1.10','1.15','1.20')
    Wholesale=@('18.4','18.8','19.0','19.7','19.8')
    CPE=@('2.75','2.55','2.30','2.04','1.95'); Scalable=@('1.49','1.25','1.16','1.10','1.05')
    Upgrade=@('2.94','2.40','1.65','1.45','1.45'); Support=@('2.32','1.92','1.70','1.55','1.50')
    Rural=@('1.10','0.50','0.25','0.15','0.12'); Extension=@('1.88','1.29','1.0','0.87','0.85')
    PlantDA=@('9.95','9.53','8.60','6.55','5.95'); RelationshipDA=@('0.91','0.81','0.67','0','0')
    CreditCoupon='0.084'; WCCharge=@('0.13','0.08','0.03','0.02','0.04')
    Repay=@('2.2','2.9','3.3','3.65','3.65','3.5','3.3','3.0','2.8','2.8')
    ActiveSupport=@('0.985','0.865','0.81','0.725','0.720'); Sweep='0.88'
    MoatReturn='0'
 }
}

# One-at-a-time ranges. Anchors were prepared from research before the follow-up
# investigation. Multipliers apply to the stated base, not to valuation outputs.
# Passings/penetration are implemented via the fixed billing equivalents.
$assumptions = [ordered]@{
    FixedYield = [ordered]@{ Base='1'; Low='0.86'; High='1.065'; Scope='ABC'; Metric='P10 home internet realized-price multiplier' }
    FixedAccounts = [ordered]@{ Base='1'; Low='0.90'; High='1.055'; Scope='ABC'; Metric='P10 fixed account retention multiplier' }
    CostSavings = [ordered]@{ Base='1'; Low='0.35'; High='1.22'; Scope='ABC'; Metric='Net recurring cost savings multiplier' }
    Maintenance = [ordered]@{ Base='1'; Low='0.91'; High='1.20'; Scope='ABC'; Metric='Late CPE, infrastructure, upgrade and support capex multiplier' }
    Refinancing = [ordered]@{ Base='0'; Low='-0.012'; High='0.021'; Scope='ABC'; Metric='New debt coupon point shift' }
    MobileWholesale = [ordered]@{ Base='1'; Low='0.78'; High='1.30'; Scope='ABC'; Metric='Mobile wholesale, service direct cost multiplier' }
    DAEfficiency = [ordered]@{ Base='1'; Low='0.94'; High='1.08'; Scope='ABC'; Metric='Long-term plant D&A multiplier' }
    MobileAccounts = [ordered]@{ Base='1'; Low='0.80'; High='1.16'; Scope='ABC'; Metric='P10 mobile line multiplier' }
    OtherCosts = [ordered]@{ Base='1'; Low='0.97'; High='1.055'; Scope='ABC'; Metric='Long-run wage, field, care, sales and overhead unit-cost multiplier' }
    TaxRate = [ordered]@{ Base='0.245'; Low='0.225'; High='0.265'; Scope='ABC'; Metric='Full-equivalent cash tax after temporary shields' }
    Working = [ordered]@{ Base='1'; Low='0.50'; High='1.85'; Scope='ABC'; Metric='Incremental service WC investment multiplier' }
    Growth = [ordered]@{ Base='0.0225'; Low='0.015'; High='0.028'; Scope='ABC'; Metric='Perpetuity growth rate' }
    MoatSpread = [ordered]@{ Base='0'; Low='-0.008'; High='0.012'; Scope='AB'; Metric='Incremental capital-return shift at terminal' }
    Commercial = [ordered]@{ Base='1'; Low='0.90'; High='1.12'; Scope='ABC'; Metric='P10 SMB and enterprise yield and mix multiplier' }
    VideoExpense = [ordered]@{ Base='1'; Low='0.88'; High='1.15'; Scope='ABC'; Metric='Mature programming cost per account multiplier' }
    RecoveryMultiple = [ordered]@{ Base='5.5'; Low='4.5'; High='6.5'; Scope='D'; Metric='Distressed enterprise value / EBITDA' }
    RecoveryEBITDA = [ordered]@{ Base='15.5'; Low='13.6'; High='18.7'; Scope='D'; Metric='Distressed EBITDA in USD billions' }
}
$finalOverrides = @{ FixedYield='0.970'; Commercial='0.980'; OtherCosts='1.012' }

function Get-Anchor([object[]]$Values,[int]$Year) {
    $years = @(1,3,5,8,10)
    for ($i=1; $i -lt $years.Count; $i++) {
        if ($Year -le $years[$i]) {
            $part = [decimal]($Year-$years[$i-1])/($years[$i]-$years[$i-1])
            return [decimal]$Values[$i-1]+$part*([decimal]$Values[$i]-[decimal]$Values[$i-1])
        }
    }
    throw 'Year outside the model.'
}

function Get-AssumptionValues([hashtable]$Overrides) {
    $values = @{}
    foreach ($key in $assumptions.Keys) { $values[$key] = [decimal]$assumptions[$key].Base }
    if ($Version -eq 'Final') {
        foreach ($key in $finalOverrides.Keys) { $values[$key] = [decimal]$finalOverrides[$key] }
    }
    foreach ($key in $Overrides.Keys) { $values[$key] = [decimal]$Overrides[$key] }
    return $values
}

$revenueKeys = @('Internet','Mobile','Video','Voice','SMB','Enterprise','Ads','Devices','OtherFees')
$expenseKeys = @('Programming','MobileNetwork','DeviceCost','OtherDirect','Field','Care','Sales','Overhead','SBC','Transition')
$capexKeys = @('CPE','Scalable','Upgrade','Support','Rural','Extension')

function Get-Sum([hashtable]$Values,[string[]]$Keys) {
    $total = [decimal]0
    foreach ($key in $Keys) { $total += [decimal]$Values[$key] }
    return $total
}

function Get-FiscalProjection([hashtable]$Path,[hashtable]$Inputs,[int]$Year) {
    $a = @{}
    foreach ($key in $Path.Keys) {
        if (@($Path[$key]).Count -eq 5) { $a[$key] = Get-Anchor $Path[$key] $Year }
    }
    $tail = [decimal]$Year/10
    $unitCostFade = [decimal]($Year-1)/9
    $a.Fixed *= 1+($Inputs.FixedAccounts-1)*$tail
    $a.FixedYield *= 1+($Inputs.FixedYield-1)*$tail
    $a.Mobile *= 1+($Inputs.MobileAccounts-1)*$tail
    $a.EnterpriseYield *= 1+($Inputs.Commercial-1)*$tail
    $a.SMBYield *= 1+($Inputs.Commercial-1)*$tail
    $a.Devices *= 1+($Inputs.MobileAccounts-1)*$tail*[decimal]'0.5'
    $a.Internet = $a.Fixed*$a.FixedYield*12/1000
    $a.Mobile = $a.Mobile*$a.MobileYield*12/1000
    $a.Video = $a.Video*$a.VideoYield*12/1000
    $a.Voice = $a.Voice*$a.VoiceYield*12/1000
    $a.SMB = $a.SMB*$a.SMBYield*12/1000
    $a.Enterprise = $a.Enterprise*$a.EnterpriseYield*12/1000
    # Physical impressions are undisclosed. Keep sold mixed inventory at a
    # normalized index of 100 and vary realized yield and the election calendar.
    $adYieldPerIndexPoint = $a.Ads/100
    $a.Ads = $adInventoryIndex*$adYieldPerIndexPoint+[decimal](@('-0.12','0.15','-0.12','0.30','-0.12','0.14','-0.12','0.29','0','0')[$Year-1])
    $a.Devices = $a.Devices*$a.DeviceYield/1000
    $a.SalesTotal = Get-Sum $a $revenueKeys
    $fixedIndex = $a.Internet/([decimal]'73.01'*12/1000*[decimal]'32.289')/( $a.FixedYield/[decimal]'73.01')
    $passingsIndex = $a.Passings/[decimal]'70.706'
    $inflation = [decimal]1
    for ($i=0; $i -lt $Year; $i++) { $inflation *= [decimal]'1.024' }
    $unitCost = 1+($Inputs.OtherCosts-1)*$unitCostFade
    $programPerMonth = [decimal]56+[decimal]$Year*[decimal]'0.8'
    $videoEquivalent = $a.Video/($a.VideoYield*12/1000)+[decimal]'0.49'*$fixedIndex
    $a.Programming = $videoEquivalent*$programPerMonth*12/1000*(1+($Inputs.VideoExpense-1)*$unitCostFade)
    $a.MobileNetwork = $a.Mobile/$a.MobileYield*$a.Wholesale*$Inputs.MobileWholesale+[decimal]'0.085'
    $a.DeviceCost = $a.Devices*[decimal]'0.96'
    $a.OtherDirect = ($a.Internet+$a.SMB+$a.Enterprise+$a.Voice+$a.Ads)*[decimal]'0.076'+[decimal]'0.86'*$inflation
    $a.Field = [decimal]'6.72'*([decimal]'0.64'*$passingsIndex+[decimal]'0.36'*$fixedIndex)*$inflation*$unitCost
    $a.Care = [decimal]'3.528'*([decimal]'0.38'+[decimal]'0.62'*$fixedIndex)*$inflation*$unitCost
    $a.Sales = [decimal]'4.512'*([decimal]'0.45'+[decimal]'0.43'*$fixedIndex+[decimal]'0.12'*$a.Mobile/[decimal]'4.632')*$inflation*$unitCost+$a.Retention
    $a.Overhead = [decimal]'6.152'*([decimal]'0.50'*$passingsIndex+[decimal]'0.30'*$fixedIndex+[decimal]'0.20'*($a.SMB+$a.Enterprise)/[decimal]'10.764')*$inflation*$unitCost
    if ($Path.ContainsKey('ActiveSupport')) {
        foreach ($key in @('Field','Care','Overhead')) { $a[$key] *= $a.ActiveSupport }
        $a.Sales = ($a.Sales-$a.Retention)*$a.ActiveSupport+$a.Retention
    }
    $a.SBC = [decimal]'0.72'*$inflation
    $a.Transition = [decimal](@('0.35','0.20','0.05','0','0','0','0','0','0','0')[$Year-1])
    $a.Savings = $a.CostSavingsRaw*$Inputs.CostSavings
    $a.PlantDA *= 1+($Inputs.DAEfficiency-1)*$unitCostFade
    foreach ($key in @('CPE','Scalable','Upgrade','Support')) {
        $a[$key] *= 1+($Inputs.Maintenance-1)*$unitCostFade
    }
    $a.Grants = $a.Rural*[decimal]'0.16'
    $a.VendorAccrualChange = [decimal](@('-0.15','-0.08','-0.04','0','0','0','0','0','0','0')[$Year-1])
    $a.WorkingInvestment = $a.WCCharge*$Inputs.Working
    $a.ContractInvestment = [decimal]'0.045'+[decimal]'0.002'*($a.SMB+$a.Enterprise)
    $a.DeferredShield = [decimal]$taxTimingShield[$Year-1]
    $a.CarryUse = [decimal]$taxCarryUse[$Year-1]
    $a.OtherExpense = [decimal]'0.06'
    return $a
}

function Get-OperatingStatement([hashtable]$Annual,[decimal]$Interest,[decimal]$Tax) {
    $sales = Get-Sum $Annual $revenueKeys
    $opex = (Get-Sum $Annual $expenseKeys)-[decimal]$Annual.Savings
    $da = [decimal]$Annual.PlantDA+[decimal]$Annual.RelationshipDA
    $ebit = $sales-$opex-$da
    $pbt = $ebit-$Interest-[decimal]$Annual.OtherExpense
    $taxCharge = [math]::Max([decimal]0,$pbt*$Tax)
    $taxShield = [math]::Min($taxCharge,[decimal]$Annual.DeferredShield+[decimal]$Annual.CarryUse)
    return @{
        Revenue=$sales; Opex=$opex; EBITDA=$sales-$opex; EBIT=$ebit; DA=$da
        PBT=$pbt; Tax=$taxCharge; CashTax=$taxCharge-$taxShield; TaxShield=$taxShield
        NI=$pbt-$taxCharge-$coxCoupon; Interest=$Interest
    }
}

function Get-OpeningState([decimal]$Tax) {
    $days = ([datetime]'2026-12-31'-[datetime]'2026-09-30').Days
    $elapsed = [decimal]($valuationDate-[datetime]'2026-09-30').Days/$days
    $debt = $faceDebt+$vendorDebt+$financeLease
    $q4Operating = Get-OperatingStatement $q4 (($debt*$startCoupon+$parentPreferredIncome)/4) $Tax
    # Get-OperatingStatement subtracts a full-year preferred distribution.
    $quarterNI = $q4Operating.NI+$coxCoupon*[decimal]'0.75'
    $q4Capex = Get-Sum $q4 $capexKeys
    $q4Other = [decimal]$q4.ContractInvestment-[decimal]$q4.Grants-[decimal]$q4.VendorAccrualChange-$q4Operating.TaxShield
    $elapsedCash = ($quarterNI+$q4Operating.DA-$q4Capex-[decimal]$q4.WorkingInvestment-$q4Other)*$elapsed
    $openDebt = $debt-$elapsedCash
    return @{
        Debt=$openDebt; Cash=$opening.Cash; ElapsedCash=$elapsedCash; Elapsed=$elapsed
        Plant=$opening.Plant+($q4Capex-[decimal]$q4.Grants-[decimal]$q4.PlantDA)*$elapsed
        Relationships=$opening.Relationships-[decimal]$q4.RelationshipDA*$elapsed
        GoodwillRights=$opening.FranchisesAndGoodwill
        ServiceWC=$opening.NonEIPCurrentAssets-$opening.NonFinCurrentLiab+([decimal]$q4.WorkingInvestment-[decimal]$q4.VendorAccrualChange)*$elapsed
        EIPNet=$opening.EIP-$opening.EIPFacility
        OtherNet=$opening.NonEIPOtherAssets-$opening.OtherOpLiab-$opening.InterestAccrued+[decimal]$q4.ContractInvestment*$elapsed
        DTL=$opening.DTL+$q4Operating.TaxShield*$elapsed
        CashFromSep=$elapsedCash; BeforeOpenQuarterSales=$q4Operating.Revenue
    }
}

function Get-NetCapital([hashtable]$State) {
    return $State.Cash+$State.Plant+$State.Relationships+$State.GoodwillRights+$State.ServiceWC+$State.EIPNet+$State.OtherNet-$State.DTL
}

function Get-Projection([string]$ID,[decimal]$Rate,[hashtable]$Inputs,[switch]$NoNewDebt,[switch]$FreezeRatios) {
    $path = $paths[$ID]
    $state = Get-OpeningState $Inputs.TaxRate
    $start = $state.Clone()
    $equity = (Get-NetCapital $state)-$state.Debt-$coxPreferred-$parentPreferredBook
    $start.CommonBook = $equity
    $coupon = $startCoupon
    $rows = @()
    $discountStep = [decimal]1/(1+$Rate)
    $factor = [decimal]1
    $forecastPV = [decimal]0
    $prevRevenue = $pastRevenue
    for ($year=1; $year -le 10; $year++) {
        $annual = Get-FiscalProjection $path $Inputs $year
        if ($year -eq 1) {
            $q4Remainder = 1-$state.Elapsed
            $nextFY = 1-([decimal]15/365)
            foreach ($key in $q4.Keys) {
                $annual[$key] = [decimal]$q4[$key]*$q4Remainder+$annual[$key]*$nextFY
            }
        }
        # Allocate part of aggregate forecast D&A to the remaining finite-lived
        # customer book through year 7. Total D&A is independent of this split.
        if ($year -ge 4 -and $year -le 7) {
            $remainingAfterScheduled = $state.Relationships-$annual.RelationshipDA
            $extraAmortization = [math]::Min([decimal]'0.30',$remainingAfterScheduled)
            if ($year -eq 7) { $extraAmortization = $remainingAfterScheduled }
            $totalDA = $annual.PlantDA+$annual.RelationshipDA
            $annual.RelationshipDA += $extraAmortization
            $annual.PlantDA = $totalDA-$annual.RelationshipDA
        }
        $debtStart = $state.Debt
        $income = Get-OperatingStatement $annual ($debtStart*$coupon+$parentPreferredIncome) $Inputs.TaxRate
        $capex = Get-Sum $annual $capexKeys
        $netEIP = ($opening.EIP-$opening.EIPFacility)*($annual.Devices/[decimal]'3.20')
        $eipInvestment = $netEIP-$state.EIPNet
        $serviceWCInvestment = $annual.WorkingInvestment-$annual.VendorAccrualChange
        if ($FreezeRatios -and $year -gt 5) {
            $anchor = $rows[4]
            $capex = $income.Revenue*$anchor.Capex/$anchor.Revenue
            $income.DA = $income.Revenue*$anchor.DA/$anchor.Revenue
            $annual.PlantDA = $income.DA-$annual.RelationshipDA
            $income.EBIT = $income.Revenue*$anchor.Margin
            $income.EBITDA = $income.EBIT+$income.DA
            $income.Opex = $income.Revenue-$income.EBITDA
            $income.PBT = $income.EBIT-$income.Interest-$annual.OtherExpense
            $income.Tax = [math]::Max([decimal]0,$income.PBT*$Inputs.TaxRate)
            $income.TaxShield = [math]::Min($income.Tax,$annual.CarryUse+$annual.DeferredShield)
            $income.CashTax = $income.Tax-$income.TaxShield
            $income.NI = $income.PBT-$income.Tax-$coxCoupon
            $serviceWCInvestment = $anchor.CloseServiceWC*$income.Revenue/$anchor.Revenue-$state.ServiceWC
            $netEIP = $anchor.CloseEIP*$income.Revenue/$anchor.Revenue
            $eipInvestment = $netEIP-$state.EIPNet
        }
        $working = $serviceWCInvestment+$eipInvestment
        $otherInvest = $annual.ContractInvestment-$annual.Grants-$income.TaxShield
        $netInvest = $capex-$income.DA+$working+$otherInvest
        $ownerBeforeDebt = $income.NI-$netInvest
        # Additional voluntary deleveraging is bounded by current cash generation.
        # The 3.5x target supports reducing debt; contractual maturities are rolled.
        $repayPct = [decimal]'0.65'
        if ($path.ContainsKey('Sweep')) { $repayPct = [decimal]$path.Sweep }
        $extraRepay = [math]::Min([decimal]$path.Repay[$year-1],[math]::Max([decimal]0,$ownerBeforeDebt*$repayPct))
        $borrowing = $debtShare*$netInvest-$extraRepay
        if ($NoNewDebt) { $borrowing = [math]::Min([decimal]0,$borrowing) }
        $ownerCash = $ownerBeforeDebt+$borrowing
        $state.Debt += $borrowing
        $state.Plant += $capex-$annual.PlantDA-$annual.Grants
        $state.Relationships -= $annual.RelationshipDA
        $state.ServiceWC += $serviceWCInvestment
        $state.EIPNet = $netEIP
        $state.OtherNet += $annual.ContractInvestment
        $state.DTL += $income.TaxShield
        $equity += $income.NI-$ownerCash
        $netCapital = Get-NetCapital $state
        $difference = $netCapital-$state.Debt-$coxPreferred-$parentPreferredBook-$equity
        if ([math]::Abs($difference) -gt [decimal]'0.00000001') { throw "$ID period $year unbalanced by $difference" }
        $factor *= $discountStep
        $pv = $factor*$ownerCash
        $forecastPV += $pv
        $maturity = [decimal]$annualMaturity[$year-1]
        $couponsRefinanced = [math]::Min($maturity,$debtStart)
        $marketCoupon = [decimal]$path.CreditCoupon+$Inputs.Refinancing
        $endDebt = $state.Debt
        $couponPool = ($debtStart-$couponsRefinanced)*$coupon
        $rolled = [math]::Min($couponsRefinanced,[math]::Max([decimal]0,$couponsRefinanced+$borrowing))
        $added = [math]::Max([decimal]0,$borrowing)
        $retiredBeyondMaturity = [math]::Max([decimal]0,-$borrowing-$couponsRefinanced)
        $couponPool += ($rolled+$added)*$marketCoupon-$retiredBeyondMaturity*$coupon
        $row = [pscustomobject]@{
            Year=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$income.Revenue; Growth=$income.Revenue/$prevRevenue-1
            Internet=$annual.Internet; Mobile=$annual.Mobile; Video=$annual.Video; Voice=$annual.Voice
            SMB=$annual.SMB; Enterprise=$annual.Enterprise; Ads=$annual.Ads; Devices=$annual.Devices; OtherFees=$annual.OtherFees
            Programming=$annual.Programming; MobileNetwork=$annual.MobileNetwork; DevicesCost=$annual.DeviceCost
            OtherDirect=$annual.OtherDirect; Field=$annual.Field; Care=$annual.Care; Sales=$annual.Sales
            Overhead=$annual.Overhead; SBC=$annual.SBC; Transition=$annual.Transition; Savings=$annual.Savings
            TotalOpex=$income.Opex; EBITDA=$income.EBITDA; EBIT=$income.EBIT; Margin=$income.EBIT/$income.Revenue
            DA=$income.DA; PlantDA=$annual.PlantDA; RelationshipDA=$annual.RelationshipDA
            Interest=$income.Interest; OpeningCoupon=$coupon; OtherExpense=$annual.OtherExpense; Tax=$income.Tax
            CashTax=$income.CashTax; Preferred=$coxCoupon; NI=$income.NI; Capex=$capex
            CPE=$annual.CPE; Scalable=$annual.Scalable; Upgrade=$annual.Upgrade; Support=$annual.Support; Rural=$annual.Rural; Extension=$annual.Extension
            Working=$working; OtherInvest=$otherInvest; Grants=$annual.Grants; TaxShield=$income.TaxShield
            Borrowing=$borrowing; VoluntaryRepay=$extraRepay; OwnerCash=$ownerCash; PV=$pv
            CloseCash=$state.Cash; ClosePlant=$state.Plant; CloseRelationships=$state.Relationships
            CloseGoodwillRights=$state.GoodwillRights; CloseServiceWC=$state.ServiceWC; CloseEIP=$state.EIPNet
            CloseOther=$state.OtherNet; CloseDTL=$state.DTL; CloseIC=$netCapital; CloseDebt=$state.Debt
            CloseCommonBook=$equity; Check=$difference
        }
        $rows += $row
        $coupon = $couponPool/$endDebt
        $prevRevenue = $income.Revenue
    }
    $last = $rows[-1]
    if ([math]::Abs($last.CloseRelationships) -gt [decimal]'0.00000001') {
        throw "$ID has an unamortized balance after the customer relationships' run-off."
    }
    $terminalGrowth = $Inputs.Growth
    $terminalReturn = $Rate
    if ([decimal]$path.MoatReturn -gt 0) {
        $terminalReturn = [math]::Max($Rate,[decimal]$path.MoatReturn+$Inputs.MoatSpread)
    }
    $terminalRevenue = $last.Revenue*(1+$terminalGrowth)
    $terminalEBIT = $terminalRevenue*$last.Margin
    $terminalNOPAT = $terminalEBIT*(1-$Inputs.TaxRate)
    $terminalInterest = $state.Debt*$coupon+$parentPreferredIncome
    $terminalPretax = $terminalEBIT-$terminalInterest-$last.OtherExpense*(1+$terminalGrowth)
    $terminalNI = $terminalPretax-[math]::Max([decimal]0,$terminalPretax*$Inputs.TaxRate)-$coxCoupon
    $terminalInvest = $terminalGrowth/$terminalReturn*$terminalNOPAT
    if ($FreezeRatios) {
        $terminalInvest = ($last.Capex-$last.DA+$last.OtherInvest)*(1+$terminalGrowth)+($last.CloseServiceWC+$last.CloseEIP)*$terminalGrowth
    }
    $terminalBorrow = $debtShare*$terminalInvest
    if ($NoNewDebt) { $terminalBorrow = [math]::Min([decimal]0,$terminalBorrow) }
    $terminalFlow = $terminalNI-$terminalInvest+$terminalBorrow
    $terminalPV = $terminalFlow/($Rate-$terminalGrowth)*$factor
    $value = $forecastPV+$terminalPV+$excessCash+$excessInvestments
    return [pscustomobject]@{
        ID=$ID; Rows=$rows; Open=$start; ExplicitPV=$forecastPV; TerminalPV=$terminalPV
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvest=$terminalInvest
        TerminalReinvestRate=$terminalInvest/$terminalNOPAT; TerminalBorrow=$terminalBorrow; TerminalFlow=$terminalFlow
        TerminalValue=$terminalFlow/($Rate-$terminalGrowth); TerminalReturn=$terminalReturn
        RawEquity=$value; RawPerShare=$value*1000/$shares; PerShare=[math]::Max([decimal]0,$value)*1000/$shares
    }
}

function Get-Portfolio([hashtable]$Inputs,[decimal]$Rate,[switch]$NoNewDebt,[switch]$FreezeRatios) {
    $cases = @{}
    $weighted = [decimal]0
    foreach ($id in @('A','B','C')) {
        $case = Get-Projection $id $Rate $Inputs -NoNewDebt:$NoNewDebt -FreezeRatios:$FreezeRatios
        $cases[$id] = $case
        $weighted += $case.PerShare*$probabilities[$id]
    }
    $discountStep = [decimal]1/(1+$Rate)
    $factor = [decimal]1
    for ($i=0; $i -lt $recovery.Year; $i++) { $factor *= $discountStep }
    $gross = $Inputs.RecoveryEBITDA*$Inputs.RecoveryMultiple+$recovery.Cash-$recovery.Costs
    $common = $gross-$recovery.Secured-$recovery.AssetBacked-$recovery.Unsecured-$recovery.Preferred
    $cases['D'] = [pscustomobject]@{
        ID='D'; RecoveryEV=$gross; ClaimResidual=$common; RawEquity=$common*$factor
        RawPerShare=$common*$factor*1000/$shares
        PerShare=[math]::Max([decimal]0,$common)*$factor*1000/$shares
    }
    $weighted += $cases.D.PerShare*$probabilities.D
    return @{ Cases=$cases; Weighted=$weighted }
}

if ([decimal]121/([decimal]'1.1'*[decimal]'1.1') -ne [decimal]100) { throw 'Decimal discount check failed.' }
$probabilityTotal = [decimal]0
foreach ($value in $probabilities.Values) { $probabilityTotal += $value }
if ($probabilityTotal -ne 1) { throw 'Probabilities do not sum to 1.' }
if ($valuationDate.AddYears(10) -ne [datetime]'2036-12-16') { throw 'Unexpected horizon.' }

$baseInputs = Get-AssumptionValues @{}
$base = Get-Portfolio $baseInputs $r
if ($Mode -eq 'Inputs') {
    $assumptions.GetEnumerator() | ForEach-Object {
        [pscustomobject]@{Assumption=$_.Key; Base=$baseInputs[$_.Key]; Lower=$_.Value.Low; Upper=$_.Value.High; Outcomes=$_.Value.Scope; Driver=$_.Value.Metric}
    }
    return
}

if ($Mode -eq 'Base' -or $Mode -eq 'Full') {
    'r={0:P4} Treasury={1:P4} ERP={2:P4} g={3:P4} L={4:P6} shares={5:N6} weighted={6:N4}' -f $r,$treasury,$erp,$baseInputs.Growth,$debtShare,$shares,$base.Weighted
    $base.Cases.A.Open.GetEnumerator() | Sort-Object Name | Format-Table Name,Value
    foreach ($id in @('A','B','C','D')) {
        $one = $base.Cases[$id]
        if ($id -eq 'D') {
            $one | Format-List ID,RecoveryEV,ClaimResidual,RawEquity,RawPerShare,PerShare
        } else {
            $one | Format-List ID,ExplicitPV,TerminalPV,TerminalRevenue,TerminalEBIT,TerminalNOPAT,TerminalInterest,TerminalNI,TerminalInvest,TerminalReinvestRate,TerminalBorrow,TerminalFlow,TerminalValue,TerminalReturn,RawEquity,RawPerShare,PerShare
            $one.Rows | Select-Object Year,Revenue,Growth,EBIT,Margin,DA,Capex,Working,OtherInvest,Interest,NI,Borrowing,OwnerCash,CloseDebt,Check | Format-Table
        }
    }
    $low = Get-Portfolio $baseInputs ($r-[decimal]'0.01')
    $high = Get-Portfolio $baseInputs ($r+[decimal]'0.01')
    $unfunded = Get-Portfolio $baseInputs $r -NoNewDebt
    $freeze = Get-Portfolio $baseInputs $r -FreezeRatios
    $sensitivity = foreach ($id in @('A','B','C','D')) {
        [pscustomobject]@{ID=$id; LowRate=$low.Cases[$id].PerShare; HighRate=$high.Cases[$id].PerShare; NoNewDebt=$unfunded.Cases[$id].PerShare; Freeze=$freeze.Cases[$id].PerShare}
    }
    $sensitivity | Format-Table
    if ($OutputDirectory) {
        foreach ($id in @('A','B','C')) {
            $base.Cases[$id].Rows | Export-Csv (Join-Path $OutputDirectory "02-model-$id-schedule.csv") -NoTypeInformation -Encoding UTF8
        }
        $sensitivity | Export-Csv (Join-Path $OutputDirectory '02-model-sensitivities.csv') -NoTypeInformation -Encoding UTF8
        foreach ($id in @('A','B','C','D')) {
            $base.Cases[$id] | Select-Object ID,ExplicitPV,TerminalPV,TerminalValue,RawEquity,RawPerShare,PerShare
        }
    }
}

if ($Mode -eq 'Ranges' -or $Mode -eq 'Full') {
    $rank = foreach ($key in $assumptions.Keys) {
        $source = $assumptions[$key]
        $lowInputs = Get-AssumptionValues @{$key=$source.Low}
        $highInputs = Get-AssumptionValues @{$key=$source.High}
        $lo = (Get-Portfolio $lowInputs $r).Weighted
        $hi = (Get-Portfolio $highInputs $r).Weighted
        [pscustomobject]@{Key=$key; Base=$baseInputs[$key]; Lower=$source.Low; Upper=$source.High; WeightedLow=$lo; WeightedHigh=$hi; Spread=[math]::Abs($hi-$lo)}
    }
    $rank = $rank | Sort-Object Spread -Descending
    $rank | Format-Table
    if ($OutputDirectory) { $rank | Export-Csv (Join-Path $OutputDirectory "02-model-$Version-ranges.csv") -NoTypeInformation -Encoding UTF8 }
}








