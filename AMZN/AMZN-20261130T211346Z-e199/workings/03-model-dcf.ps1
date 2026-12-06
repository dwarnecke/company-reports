$ErrorActionPreference = 'Stop'

# Inputs in USD billions, billions of shares, or percentage points as labeled.
$valuationDate = [datetime]'2026-11-30'
[decimal]$treasury = 0.0493d
[decimal]$equityRiskPremium = 0.0441d
[decimal]$shares = 10.945138306d
[decimal]$federalTax = 0.21d
[decimal]$disposalTax = 0.24d
[decimal]$minimumCashRatio = 0.04d
[decimal]$foreignCashReserve = 4d
[decimal]$historyReceivables = 98.242d
[decimal]$historyInventory = 42.632d
[decimal]$historyPPE = 508.862d
[decimal]$historyROU = 96.910d
[decimal]$historyGoodwill = 23.743d
[decimal]$historyOtherAssets = 358.775d
[decimal]$historyCurrentLiability = 257.982d
[decimal]$historyOtherLongLiability = 99.858d
[decimal]$historyOperatingLease = 100.288d
[decimal]$historyCurrentOperatingLease = 14.093d
[decimal]$historyDebtCurrent = 6.827d
[decimal]$historyDebtLong = 173.125d
[decimal]$historyShortDebt = 0.380d
[decimal]$historyFinanceLease = 14.495d
[decimal]$historyCurrentFinanceLease = 1.866d
[decimal]$historyFacilityCurrent = 0.426d
[decimal]$historyFacilityLong = 9.300d
[decimal]$historyBookEquity = 613.601d
[decimal]$historyLiquidAssets = 114.226d
[decimal]$historyListedOverlap = 4.073d
[decimal]$historyInvestments = 298.8d
[decimal]$historyAnthropic = 238.7d
[decimal]$anthropicBasis = 18d
[decimal]$openAIBasis = 50d
[decimal]$historyEquipmentPayable = 27.0d + 21.473d
[decimal]$ttmRevenue = 797.455d
[decimal]$ttmEbit = 104.366d

# Amazon Q3 2026 10-Q, annual report and earnings release. Category order:
# online, physical, seller services, ads, subscriptions, other.
$fy25Category = [decimal[]]@(269.287d,22.561d,172.162d,68.635d,49.619d,5.935d)
$nine25Category = [decimal[]]@(186.299d,16.706d,119.346d,47.318d,36.497d,4.226d)
$nine26Category = [decimal[]]@(203.156d,17.289d,134.850d,56.689d,41.163d,5.119d)
$q4CategoryGrowth = [decimal[]]@(0.095d,0.04d,0.12d,0.15d,0.12d,0.20d)
[decimal]$q425NorthAmerica = 127.083d
[decimal]$q425AWS = 35.579d
[decimal]$q425Revenue = 213.386d
[decimal]$q425OperatingCash = 54.459d
[decimal]$nine26NorthAmerica = 333.172d
[decimal]$nine26International = 125.094d
[decimal]$nine26AWS = 125.803d
[decimal]$q426GuideLow = 240d
[decimal]$q426GuideHigh = 247d
[decimal]$q426EbitLow = 28.5d
[decimal]$q426EbitHigh = 33.5d
[decimal]$fy26CashCapexGuide = 220d
[decimal]$nine26CashCapex = 172.188d
[decimal]$q326StoreDA = 5.912d
[decimal]$q326AWSDA = 9.230d
[decimal]$q326SBC = 5.406d
[decimal]$q426NAGrowth = 0.08d
[decimal]$q426AWSGrowth = 0.39d
[decimal]$q426AWSMargin = 0.38d
[decimal]$q426IntlMargin = 0.042d
[decimal]$decemberStores = 0.38d
[decimal]$decemberAWS = 0.34d
[decimal]$octNovOperatingCashShare = 0.55d
[decimal]$octNovOtherInvestment = 1.50d
[decimal]$octNovInventoryBuild = 4d
[decimal]$octNovTax = 0.175d
[decimal]$q4DAIncrease = 0.10d
[decimal]$fy26AIMix = 0.30d
[decimal]$northAmericaTTM = 460.255d
[decimal]$internationalTTM = 175.818d

# Anthropic 424B4, Risk Factors and Outstanding Notes, and November closing 8-K.
[decimal]$anthropicIPOPrice = 83d
[decimal]$anthropicClassN = 1.936452353d
[decimal]$anthropicRemaining = 1.547676309d
[decimal]$anthropicClassNRealization = 0.75d
[decimal]$anthropicRolloverRealization = 0.50d
[decimal]$openAIRealization = 0.80d
[decimal]$otherInvestmentsRealization = 0.75d

# Year knots are 1, 2, 3, 5, 7 and 10. Values are percent unless labeled.
$years = @(1,2,3,5,7,10)
$common = @{
    StoreUnits = @(8,7,6,5,4,2.7d)
    IntlPremium = @(2,1.7d,1.4d,1,0.6d,0.3d)
    StorePrice = @(1.4d,1.3d,1.2d,1,0.8d,0.7d)
    SellerAttach = @(0.8d,0.7d,0.6d,0.4d,0.2d,0)
    SellerYield = @(1.6d,1.4d,1.3d,1,0.7d,0.5d)
    AdsLoad = @(4,3.6d,3.1d,2,1.2d,0.5d)
    AdsYield = @(3,2.8d,2.4d,1.6d,1,0.4d)
    MemberGrowth = @(7,6,5,4,3,2)
    MemberYield = @(3,2.5d,2.2d,1.8d,1.4d,1)
    MerchandiseDirect = @(84,83.9d,83.8d,83.6d,83.5d,83.5d)
    StoreCashFulfillment = @(15.6d,15.5d,15.4d,15.3d,15.2d,15.1d)
    StoreDA = @(3.6d,3.65d,3.65d,3.6d,3.5d,3.4d)
    StoreTech = @(9.6d,9.55d,9.45d,9.30d,9.2d,9.1d)
    StoreSalesCost = @(5.95d,5.9d,5.85d,5.7d,5.65d,5.6d)
    StoreOverhead = @(3.05d,3,2.95d,2.9d,2.85d,2.8d)
    StoreRemedyCosts = @(0,0,0,0,0,0)
    StoreCapex = @(7.5d,7.4d,7.1d,6.1d,5.2d,4.3d)
    IntlFulfillGap = @(2.8d,2.7d,2.6d,2.4d,2.25d,2.1d)
    IntlTechGap = @(0.55d,0.52d,0.5d,0.45d,0.40d,0.4d)
    IntlSalesGap = @(1.1d,1,0.95d,0.9d,0.85d,0.8d)
    IntlOverheadGap = @(0.5d,0.48d,0.42d,0.38d,0.35d,0.3d)
    AWSCoreUnits = @(28,24,19,13,7,4.5d)
    AWSCorePrice = @(-2,-2,-2,-1.5d,-1,-0.5d)
    AWSAIUnits = @(90,82,60,35,16,8)
    AWSAIPrice = @(-9,-12,-14,-11,-8,-4)
    AWSDirectCash = @(25,25.4d,26,26.7d,27,27.5d)
    AWSDA = @(22,23.2d,23.9d,22.5d,21,20)
    AWSTech = @(9.8d,9.8d,9.7d,9.6d,9.5d,9.5d)
    AWSSalesCost = @(4.6d,4.6d,4.65d,4.8d,4.8d,4.8d)
    AWSOverhead = @(1.8d,1.8d,1.75d,1.7d,1.7d,1.7d)
    AWSCapex = @(99,89,75,55,38,25)
    ARCloud = @(21,22,21.5d,20.5d,18.5d,18)
    StoreTradeCredit = @(26.5d,26.5d,26.5d,26.5d,26.5d,26.5d)
    InventoryRatio = @(13.5d,13.3d,13.1d,12.9d,12.7d,12.5d)
    SupplierCapexCredit = @(18,18,18,17,16,15)
    BorrowRate = @(4.9d,5.05d,5.2d,5.35d,5.35d,5.35d)
    TaxRate = @(21,21,21.5d,22,22,22)
    TaxTiming = @(4.3d,3.5d,2.6d,0.8d,-1.2d,0)
}
$scenarios = [ordered]@{
    W1 = @{ Name='Integrated Core'; Probability=0.50d; Growth=0.030d; Return=0.14d; Anthropic=1d; OpenAI=1d; Drivers=@{} }
    W2 = @{ Name='AI Platform Capture'; Probability=0.20d; Growth=0.0325d; Return=0.17d; Anthropic=1.06d; OpenAI=1.10d; Drivers=@{
        AWSCoreUnits=@(29,26,22,15,9,5)
        AWSCorePrice=@(-1.5d,-1.7d,-1.6d,-1.3d,-0.8d,-0.5d)
        AWSAIUnits=@(107,99,72,47,25,11)
        AWSAIPrice=@(-10.5d,-13,-13,-11,-9,-5)
        AWSDirectCash=@(24.8d,24.5d,24,23.5d,23.5d,24)
        AWSDA=@(22,22.8d,23,21,19.3d,18.2d)
        AWSTech=@(10,10.2d,10.3d,10.3d,10.2d,10.1d)
        AWSSalesCost=@(4.7d,4.8d,4.9d,5,5,5)
        AWSCapex=@(108,103,88,60,42,25)
        ARCloud=@(21,21.5d,21,20,18.5d,18)
    } }
    W3 = @{ Name='Cloud Portability'; Probability=0.10d; Growth=0.0275d; Return=0.11d; Anthropic=0.90d; OpenAI=0.90d; Drivers=@{
        AWSCoreUnits=@(26,20,13,8,5,4.5d)
        AWSCorePrice=@(-3,-5,-7,-5,-3,-1.5d)
        AWSAIUnits=@(85,75,55,35,17,9)
        AWSAIPrice=@(-12,-18,-22,-18,-12,-5.5d)
        AWSDirectCash=@(25.5d,27,29,31,31.5d,31.5d)
        AWSDA=@(22.4d,24,25.5d,25,23,22)
        AWSTech=@(10,10.2d,10.6d,11,11,10.5d)
        AWSSalesCost=@(4.8d,5.1d,5.4d,5.6d,5.5d,5.3d)
        AWSCapex=@(95,83,68,47,33,25)
        BorrowRate=@(4.9d,5.15d,5.4d,5.55d,5.55d,5.55d)
    } }
    W4 = @{ Name='Commerce Unbundling'; Probability=0.15d; Growth=0.0275d; Return=0.145d; Anthropic=1d; OpenAI=1d; Drivers=@{
        StoreUnits=@(8,6,3.5d,3,2.8d,2.5d)
        SellerAttach=@(0.8d,-1.5d,-2,-0.5d,0,0)
        SellerYield=@(1.6d,-3,-4,-1,0.25d,0.5d)
        AdsLoad=@(4,-2,-2,0,0,0.3d)
        AdsYield=@(3,-7,-12,-3,0,0.5d)
        MemberGrowth=@(7,4.5d,2,2,2,2)
        StoreRemedyCosts=@(0,0.8d,1.8d,1.8d,1.4d,1.1d)
        StoreTradeCredit=@(26.5d,26,25.3d,25,24.8d,24.5d)
        StoreCapex=@(7.5d,7.4d,6.8d,5.7d,4.9d,4.1d)
        BorrowRate=@(4.9d,5.1d,5.35d,5.5d,5.5d,5.5d)
    } }
    W5 = @{ Name='Anchor Contract Failure'; Probability=0.04d; Growth=0.0275d; Return=0.12d; Anthropic=0.40d; OpenAI=0.50d; Drivers=@{
        AWSCoreUnits=@(28,21,17,12,6,4.5d)
        AWSCorePrice=@(-2,-2.5d,-3,-2.5d,-1.5d,-0.5d)
        AWSAIUnits=@(90,10,12,33,17,8)
        AWSAIPrice=@(-9,-20,-18,-13,-8,-4)
        AWSDirectCash=@(25,29,32,30,28.5d,28)
        AWSDA=@(22,28,30,26,23,21)
        AWSTech=@(9.8d,10.2d,10.5d,10.5d,10,9.6d)
        AWSSalesCost=@(4.6d,5,5.6d,5.4d,5.2d,5)
        AWSCapex=@(99,66,58,44,28,20)
        ARCloud=@(21,26,31,25,21,19)
        SupplierCapexCredit=@(18,16,14,13,14,15)
        BorrowRate=@(4.9d,6,6.7d,6.1d,5.8d,5.75d)
    } }
}
[decimal]$w6Probability = 0.01d
[decimal]$commerceCashCharge = 8d
[decimal]$globalstarConsideration = 10.9d
$anthropicFacility = @{
    W1=@(5d,4d); W2=@(10d,9.5d); W3=@(5d,3.5d); W4=@(5d,4d); W5=@(0d,0d)
}
[decimal]$fullOtherAssetRatio = 0.080d
[decimal]$storeReceivablesRatio = 0.105d
[decimal]$cloudTradeCreditRatio = 0.105d
[decimal]$cloudOtherAccruedPayable = 0.010d
[decimal]$retailOtherAccruedPayable = 0.042d
[decimal]$storeSBC = 0.020d
[decimal]$cloudSBC = 0.040d
[decimal]$holdBeforeFade = 3
[decimal]$discountBump = 0.01d

# Retail direct costs: online, physical, seller services, ads, subscriptions, other.
$storeServiceDirect = [decimal[]]@(0d,0d,0.28d,0.13d,0.39d,0.40d)

# W6 asset realization fractions and qualifying allowed lease claims at P3.
[decimal]$distressedPPE = 0.35d
[decimal]$distressedReceivablesInventory = 0.65d
[decimal]$distressedOther = 0.20d
[decimal]$distressedStrategic = 0.35d
[decimal]$leaseClaimFraction = 0.25d
[decimal]$winddownCost = 12d

function Sum-Decimal {
    param([decimal[]]$Values)
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Get-Rate {
    param([hashtable]$Case, [string]$Key, [int]$Year)
    $values = $common[$Key]
    if ($Case.Drivers.ContainsKey($Key)) { $values = $Case.Drivers[$Key] }
    for ($i = 1; $i -lt $years.Count; $i++) {
        if ($Year -le $years[$i]) {
            [decimal]$fraction = [decimal]($Year - $years[$i-1]) / ($years[$i] - $years[$i-1])
            return ([decimal]$values[$i-1] + $fraction * ([decimal]$values[$i] - [decimal]$values[$i-1])) / 100d
        }
    }
    throw "No rate for $Key in year $Year."
}

function Get-RetailRevenue {
    param([decimal[]]$Prior, [hashtable]$Case, [int]$Year, [bool]$International)
    [decimal]$units = Get-Rate $Case StoreUnits $Year
    if ($International) { $units += Get-Rate $Case IntlPremium $Year }
    [decimal]$price = Get-Rate $Case StorePrice $Year
    $Prior[0] * (1d+$units) * (1d+$price)
    $Prior[1] * (1d+0.60d*$units) * (1d+$price)
    $Prior[2] * (1d+$units) * (1d+(Get-Rate $Case SellerAttach $Year)) * (1d+(Get-Rate $Case SellerYield $Year))
    $Prior[3] * (1d+$units) * (1d+(Get-Rate $Case AdsLoad $Year)) * (1d+(Get-Rate $Case AdsYield $Year))
    $Prior[4] * (1d+(Get-Rate $Case MemberGrowth $Year)) * (1d+(Get-Rate $Case MemberYield $Year))
    $Prior[5] * (1d+$units+0.015d)
}

function Get-RetailCosts {
    param([decimal[]]$Categories, [hashtable]$Case, [int]$Year, [bool]$International)
    $revenue = Sum-Decimal $Categories
    $directRate = Get-Rate $Case MerchandiseDirect $Year
    $direct = ($Categories[0]+$Categories[1])*$directRate
    for ($i = 2; $i -lt $Categories.Count; $i++) { $direct += $Categories[$i]*$storeServiceDirect[$i] }
    $fulfillment = Get-Rate $Case StoreCashFulfillment $Year
    $technology = Get-Rate $Case StoreTech $Year
    $sales = Get-Rate $Case StoreSalesCost $Year
    $overhead = Get-Rate $Case StoreOverhead $Year
    $remedy = Get-Rate $Case StoreRemedyCosts $Year
    if ($International) {
        $fulfillment += Get-Rate $Case IntlFulfillGap $Year
        $technology += Get-Rate $Case IntlTechGap $Year
        $sales += Get-Rate $Case IntlSalesGap $Year
        $overhead += Get-Rate $Case IntlOverheadGap $Year
        $remedy *= 0.65d
    }
    @{
        Direct=$direct; Fulfillment=$revenue*$fulfillment; DA=$revenue*(Get-Rate $Case StoreDA $Year)
        Tech=$revenue*$technology; Sales=$revenue*$sales; Overhead=$revenue*($overhead+$remedy)
    }
}

function Get-CloudCosts {
    param([decimal]$Revenue, [hashtable]$Case, [int]$Year)
    @{
        Direct=$Revenue*(Get-Rate $Case AWSDirectCash $Year)
        Fulfillment=0d
        DA=$Revenue*(Get-Rate $Case AWSDA $Year)
        Tech=$Revenue*(Get-Rate $Case AWSTech $Year)
        Sales=$Revenue*(Get-Rate $Case AWSSalesCost $Year)
        Overhead=$Revenue*(Get-Rate $Case AWSOverhead $Year)
    }
}

function Get-EBIT {
    param([decimal]$Revenue, [hashtable]$Costs)
    $Revenue - (Sum-Decimal @($Costs.Direct,$Costs.Fulfillment,$Costs.DA,$Costs.Tech,$Costs.Sales,$Costs.Overhead))
}

function Get-DecemberCosts {
    param([hashtable]$ProForma, [hashtable]$Quarter, [decimal]$Keep, [decimal]$December, [decimal]$DecemberDA)
    $costs = @{}
    foreach ($line in $ProForma.Keys) {
        $costs[$line] = [decimal]$ProForma[$line]*$Keep + [decimal]$Quarter[$line]*$December
    }
    $costs.DA = [decimal]$ProForma.DA*$Keep + $DecemberDA
    $costs
}

[decimal]$r = $treasury + $equityRiskPremium
[decimal]$knownDiscount = 1
for ($i=0; $i -lt 2; $i++) { $knownDiscount /= 1.10d }
if ([decimal]::Round(121d*$knownDiscount,12) -ne 100d) { throw 'Known discount check failed.' }

$historyCashMin = $ttmRevenue*$minimumCashRatio
$historyLongInvestments = $historyInvestments-$historyListedOverlap
$historyFinancialDTL = ($historyAnthropic-$anthropicBasis)*$disposalTax
$historyDebt = $historyDebtCurrent+$historyDebtLong+$historyShortDebt+$historyFinanceLease+$historyFacilityCurrent+$historyFacilityLong
$historyTrade = $historyCurrentLiability-$historyCurrentOperatingLease-$historyDebtCurrent-$historyShortDebt-$historyCurrentFinanceLease-$historyFacilityCurrent-$historyEquipmentPayable
$historyOtherOperatingAssets = $historyOtherAssets-$historyLongInvestments
$historyOtherOperatingLiab = $historyOtherLongLiability-$historyFacilityLong-$historyFinancialDTL
$historyWC = $historyCashMin+$historyReceivables+$historyInventory-$historyTrade-$historyEquipmentPayable
$historyOtherNet = $historyOtherOperatingAssets+$historyGoodwill+$historyROU-$historyOperatingLease-$historyOtherOperatingLiab
$investedCapital = $historyWC+$historyPPE+$historyOtherNet
$financingCheck = $historyBookEquity+$historyDebt-($historyLiquidAssets-$historyCashMin+$historyLongInvestments-$historyFinancialDTL)
if ([math]::Abs([decimal]($investedCapital-$financingCheck)) -gt 0.000001d) { throw 'September operating capital reconciliation failed.' }
$L = $historyDebt / $investedCapital

$q4Revenue = ($q426GuideLow+$q426GuideHigh)/2d
$q4Ebit = ($q426EbitLow+$q426EbitHigh)/2d
$q4CashCapex = $fy26CashCapexGuide-$nine26CashCapex
$q4AWS = $q425AWS*(1d+$q426AWSGrowth)
$q4NA = $q425NorthAmerica*(1d+$q426NAGrowth)
$q4Intl = $q4Revenue-$q4AWS-$q4NA
$q4AWSEbit = $q4AWS*$q426AWSMargin
$q4IntlEbit = $q4Intl*$q426IntlMargin
$q4NAEbit = $q4Ebit-$q4AWSEbit-$q4IntlEbit
$fy26NA = $nine26NorthAmerica+$q4NA
$fy26Intl = $nine26International+$q4Intl
$fy26AWS = $nine26AWS+$q4AWS

[decimal[]]$q4Categories = for ($i=0; $i -lt $fy25Category.Count; $i++) {
    ($fy25Category[$i]-$nine25Category[$i])*(1d+$q4CategoryGrowth[$i])
}
$categoryScale = ($q4NA+$q4Intl)/(Sum-Decimal $q4Categories)
[decimal[]]$q4NAcategories = $q4Categories | ForEach-Object { $_*$categoryScale*$q4NA/($q4NA+$q4Intl) }
[decimal[]]$q4IntlCategories = $q4Categories | ForEach-Object { $_*$categoryScale*$q4Intl/($q4NA+$q4Intl) }
[decimal[]]$fy26NAcategories = for ($i=0; $i -lt $fy25Category.Count; $i++) {
    $nine26Category[$i]*$nine26NorthAmerica/($nine26NorthAmerica+$nine26International)+$q4NAcategories[$i]
}
[decimal[]]$fy26IntlCategories = for ($i=0; $i -lt $fy25Category.Count; $i++) {
    $nine26Category[$i]*$nine26International/($nine26NorthAmerica+$nine26International)+$q4IntlCategories[$i]
}

$octNovRevenue = ($q4NA+$q4Intl)*(1d-$decemberStores)+$q4AWS*(1d-$decemberAWS)
$octNovEBIT = ($q4NAEbit+$q4IntlEbit)*(1d-$decemberStores)+$q4AWSEbit*(1d-$decemberAWS)
$octNovCapex = $q4CashCapex*2d/3d
$octNovGAAPOCF = $q425OperatingCash*$q4Revenue/$q425Revenue*$octNovOperatingCashShare
$octNovSBC = $q326SBC*2d/3d
$octNovDA = ($q326StoreDA+$q326AWSDA)*(1d+$q4DAIncrease)*2d/3d
$octNovNI = ($octNovEBIT-$historyDebt*0.049d*2d/12d)*(1d-$octNovTax)
$octNovWC = $octNovNI+$octNovDA-$octNovOtherInvestment-($octNovGAAPOCF-$octNovSBC)
$octNovCashMove = $octNovGAAPOCF-$octNovCapex
$cashExcess = $historyLiquidAssets-$historyListedOverlap+$octNovCashMove-$historyCashMin-$foreignCashReserve
$opening = @{
    Cash=$historyCashMin; AR=$historyReceivables; Inventory=$historyInventory+$octNovInventoryBuild
    Trade=$historyTrade+$octNovInventoryBuild-$octNovWC; Equipment=$historyEquipmentPayable
    PPE=$historyPPE+$octNovCapex-$octNovDA
    ROU=$historyROU; Lease=$historyOperatingLease
    OtherAsset=$historyOtherOperatingAssets+$historyGoodwill+$octNovOtherInvestment
    OtherLiab=$historyOtherOperatingLiab; DTL=0d; Debt=$historyDebt
    WC=$historyWC+$octNovWC; OtherNet=$historyOtherNet+$octNovOtherInvestment
}
$opening.Equity = $opening.WC+$opening.PPE+$opening.OtherNet-$opening.Debt
$antClassGross = $anthropicClassN*$anthropicIPOPrice
$antRollGross = $anthropicRemaining*$anthropicIPOPrice
$antBase = $antClassGross*$anthropicClassNRealization + $antRollGross*$anthropicRolloverRealization
$openAIBase = $openAIBasis*$openAIRealization
$otherInvestments = ($historyInvestments-$historyAnthropic-$openAIBasis)*$otherInvestmentsRealization

function Get-DCF {
    param([string]$ID, [hashtable]$Case, [decimal]$Discount, [bool]$NoNewDebt, [bool]$Freeze)
    if ($Discount -le $Case.Growth) { throw 'Invalid terminal growth versus discount rate.' }
    $past = $opening.Clone()
    $priorNA = $fy26NAcategories
    $priorIntl = $fy26IntlCategories
    [decimal]$priorCore = $fy26AWS*(1d-$fy26AIMix)
    [decimal]$priorAI = $fy26AWS*$fy26AIMix
    $octNov25Revenue=($q425Revenue-$q425AWS)*(1d-$decemberStores)+$q425AWS*(1d-$decemberAWS)
    [decimal]$priorSales = $ttmRevenue+$octNovRevenue-$octNov25Revenue
    [decimal]$df = 1
    [decimal]$pv = 0

    $rows = for ($year=1; $year -le 10; $year++) {
        [decimal[]]$na = Get-RetailRevenue $priorNA $Case $year $false
        [decimal[]]$intl = Get-RetailRevenue $priorIntl $Case $year $true
        $core = $priorCore*(1d+(Get-Rate $Case AWSCoreUnits $year))*(1d+(Get-Rate $Case AWSCorePrice $year))
        $ai = $priorAI*(1d+(Get-Rate $Case AWSAIUnits $year))*(1d+(Get-Rate $Case AWSAIPrice $year))
        $naRevenue = Sum-Decimal $na
        $intlRevenue = Sum-Decimal $intl
        $awsRevenue = $core+$ai
        $naCost = Get-RetailCosts $na $Case $year $false
        $intlCost = Get-RetailCosts $intl $Case $year $true
        $awsCost = Get-CloudCosts $awsRevenue $Case $year
        $storeCapex = ($naRevenue+$intlRevenue)*(Get-Rate $Case StoreCapex $year)
        $cloudCapex = $awsRevenue*(Get-Rate $Case AWSCapex $year)
        [decimal]$guideAdjustment = 0
        [decimal]$fullFY27AWS = 0

        if ($year -eq 1) {
            $fullFY27AWS = $awsRevenue
            $decemberCashCapex = $q4CashCapex/3d
            $storeCapex = $storeCapex*11d/12d+$decemberCashCapex*0.23d
            $cloudCapex = $cloudCapex*11d/12d+$decemberCashCapex*0.77d
            $keepNA = 1d-$q4NA/$fy26NA*(1d-$decemberStores)
            $keepIntl = 1d-$q4Intl/$fy26Intl*(1d-$decemberStores)
            $keepAWS = 1d-$q4AWS/$fy26AWS*(1d-$decemberAWS)
            for ($i=0; $i -lt $na.Count; $i++) {
                $na[$i]=$na[$i]*$keepNA+$q4NAcategories[$i]*$decemberStores
                $intl[$i]=$intl[$i]*$keepIntl+$q4IntlCategories[$i]*$decemberStores
            }
            $core=$core*$keepAWS+$q4AWS*(1d-$fy26AIMix)*$decemberAWS
            $ai=$ai*$keepAWS+$q4AWS*$fy26AIMix*$decemberAWS
            $naRevenue=Sum-Decimal $na
            $intlRevenue=Sum-Decimal $intl
            $awsRevenue=$core+$ai
            $naQuarter=Get-RetailCosts $q4NAcategories $scenarios.W1 1 $false
            $intlQuarter=Get-RetailCosts $q4IntlCategories $scenarios.W1 1 $true
            $awsQuarter=Get-CloudCosts $q4AWS $scenarios.W1 1
            $decStoreDA=$q326StoreDA*(1d+$q4DAIncrease)*$decemberStores
            $decAwsDA=$q326AWSDA*(1d+$q4DAIncrease)*$decemberAWS
            $naCost=Get-DecemberCosts $naCost $naQuarter $keepNA $decemberStores ($decStoreDA*$q4NA/($q4NA+$q4Intl))
            $intlCost=Get-DecemberCosts $intlCost $intlQuarter $keepIntl $decemberStores ($decStoreDA*$q4Intl/($q4NA+$q4Intl))
            $awsCost=Get-DecemberCosts $awsCost $awsQuarter $keepAWS $decemberAWS $decAwsDA

            $naAdjustment = (Get-EBIT ($q4NA*$decemberStores) (Get-DecemberCosts $naQuarter $naQuarter 0d $decemberStores ($decStoreDA*$q4NA/($q4NA+$q4Intl))))-$q4NAEbit*$decemberStores
            $intlAdjustment = (Get-EBIT ($q4Intl*$decemberStores) (Get-DecemberCosts $intlQuarter $intlQuarter 0d $decemberStores ($decStoreDA*$q4Intl/($q4NA+$q4Intl))))-$q4IntlEbit*$decemberStores
            $awsAdjustment = (Get-EBIT ($q4AWS*$decemberAWS) (Get-DecemberCosts $awsQuarter $awsQuarter 0d $decemberAWS $decAwsDA))-$q4AWSEbit*$decemberAWS
            $naCost.Overhead += $naAdjustment
            $intlCost.Overhead += $intlAdjustment
            $awsCost.Overhead += $awsAdjustment
            $guideAdjustment=$naAdjustment+$intlAdjustment+$awsAdjustment
        }

        $storeRevenue=$naRevenue+$intlRevenue
        $sales=$storeRevenue+$awsRevenue
        $naEbit=Get-EBIT $naRevenue $naCost
        $intlEbit=Get-EBIT $intlRevenue $intlCost
        $awsEbit=Get-EBIT $awsRevenue $awsCost
        $ebit=$naEbit+$intlEbit+$awsEbit
        $da=$naCost.DA+$intlCost.DA+$awsCost.DA
        $cashCogs=$naCost.Direct+$intlCost.Direct+$awsCost.Direct
        $fulfillment=$naCost.Fulfillment+$intlCost.Fulfillment
        $tech=$naCost.Tech+$intlCost.Tech+$awsCost.Tech
        $selling=$naCost.Sales+$intlCost.Sales+$awsCost.Sales
        $overhead=$naCost.Overhead+$intlCost.Overhead+$awsCost.Overhead
        $capex=$storeCapex+$cloudCapex
        $cash=$sales*$minimumCashRatio
        $receivables=$storeRevenue*$storeReceivablesRatio+$awsRevenue*(Get-Rate $Case ARCloud $year)
        $inventory=($na[0]+$na[1]+$intl[0]+$intl[1])*(Get-Rate $Case InventoryRatio $year)
        $trade=$storeRevenue*(Get-Rate $Case StoreTradeCredit $year)+$awsRevenue*$cloudTradeCreditRatio
        $equipmentRate=Get-Rate $Case SupplierCapexCredit $year
        $rou=$sales*$historyROU/$ttmRevenue
        $opLease=$sales*$historyOperatingLease/$ttmRevenue
        $otherAssets=$historyGoodwill+$sales*$fullOtherAssetRatio
        if ($year -ge 2) { $otherAssets += $globalstarConsideration }
        $otherOpLiab=$storeRevenue*$retailOtherAccruedPayable+$awsRevenue*$cloudOtherAccruedPayable+9.26d
        $interestRate=Get-Rate $Case BorrowRate $year
        $taxRate=Get-Rate $Case TaxRate $year
        $interest=$past.Debt*$interestRate

        if ($Freeze -and $year -gt $holdBeforeFade) {
            $ebit=$sales*$freezeMargin
            $da=$sales*$freezeDA
            $capex=$sales*$freezeCapex
            $cash=$sales*$freezeCash
            $receivables=$sales*$freezeAR
            $inventory=$sales*$freezeInventory
            $trade=$sales*$freezeTrade
            $equipmentRate=$sales*$freezeEquipment/$capex
        }

        $pbt=$ebit-$interest
        $tax=$pbt*$taxRate
        $taxTiming=$pbt*(Get-Rate $Case TaxTiming $year)
        if ($past.DTL+$taxTiming -lt 0d) { $taxTiming=-$past.DTL }
        $dtl=$past.DTL+$taxTiming
        $ni=$pbt-$tax
        $wcBeforeEquipment=$cash+$receivables+$inventory-$trade
        $otherNet=$otherAssets+$rou-$opLease-$otherOpLiab-$dtl
        $otherInvestment=$otherNet-$past.OtherNet
        $nopat=$ebit*(1d-$taxRate)
        [decimal]$charge=0
        if ($ID -eq 'W4' -and $year -eq 3) { $charge=$commerceCashCharge }

        if ($year -gt 5 -and -not $Freeze) {
            $progress=[decimal]($year-5)/5d
            $steadyNet=$Case.Growth/$Case.Return*$nopat
            $steadyCapex=($steadyNet+$da-($wcBeforeEquipment-$past.WC)-$otherInvestment)/(1d-$equipmentRate)
            $capex=$capex*(1d-$progress)+$steadyCapex*$progress
        }

        $equipment=$equipmentRate*$capex
        $wc=$wcBeforeEquipment-$equipment
        $wcInvestment=$wc-$past.WC
        $investment=$capex-$da+$wcInvestment+$otherInvestment
        $buying=$L*$investment
        if ($NoNewDebt -or ($ID -eq 'W5' -and $year -ge 2 -and $year -le 4)) { $buying=0d }
        $debt=$past.Debt+$buying
        $ppe=$past.PPE+$capex-$da
        $owner=$ni-$investment-$charge+$buying
        $bookEquity=$past.Equity+$ni-$charge-$owner
        $operatingAssets=$cash+$receivables+$inventory+$ppe+$rou+$otherAssets
        $operatingLiabilities=$trade+$equipment+$opLease+$otherOpLiab+$dtl
        $ic=$operatingAssets-$operatingLiabilities
        if ([math]::Abs([decimal]($operatingAssets-($operatingLiabilities+$debt+$bookEquity))) -gt 0.000001d) {
            throw "Balance sheet failed for $ID year $year."
        }
        if ($capex -lt 0d -or $ppe -lt 0d) { throw "Negative property capital for $ID year $year." }
        $df /= 1d+$Discount
        $pv += $owner*$df

        if ($year -eq $holdBeforeFade) {
            $freezeMargin=$ebit/$sales
            $freezeDA=$da/$sales
            $freezeCapex=$capex/$sales
            $freezeCash=$cash/$sales
            $freezeAR=$receivables/$sales
            $freezeInventory=$inventory/$sales
            $freezeTrade=$trade/$sales
            $freezeEquipment=$equipment/$sales
        }

        [pscustomobject][ordered]@{
            ID=$ID; Year=$year; Ends=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Revenue=$sales; NorthAmerica=$naRevenue; International=$intlRevenue; AWS=$awsRevenue
            Growth=$sales/$priorSales-1d; AWSCore=$core; AWSAI=$ai; AWSFY27PreStub=$fullFY27AWS
            Online=$na[0]+$intl[0]; Physical=$na[1]+$intl[1]; Seller=$na[2]+$intl[2]
            Ads=$na[3]+$intl[3]; Subscriptions=$na[4]+$intl[4]; OtherSales=$na[5]+$intl[5]
            CashDirect=$cashCogs; Fulfillment=$fulfillment; Technology=$tech; SalesCost=$selling; Overhead=$overhead
            NorthAmericaEBIT=$naEbit; InternationalEBIT=$intlEbit; AWSEBIT=$awsEbit
            EBIT=$ebit; Margin=$ebit/$sales; NOPAT=$nopat; GuidanceAdjustment=$guideAdjustment
            SBCIncluded=$storeRevenue*$storeSBC+$awsRevenue*$cloudSBC
            Interest=$interest; Tax=$tax; CashTax=$tax-$taxTiming; NI=$ni; NetIncomeToCommon=$ni-$charge
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            NonrecurringPayment=$charge; NetInvestment=$investment; NetBorrowing=$buying
            OwnerCF=$owner; DiscountFactor=$df; DiscountedOwnerCF=$owner*$df
            OperatingCash=$cash; AR=$receivables; Inventory=$inventory; TradePayables=$trade
            EquipmentPayables=$equipment; WorkingCapital=$wc; PPE=$ppe; OperatingROU=$rou
            OperatingLeases=$opLease; OtherOperatingAssets=$otherAssets; OtherOperatingLiab=$otherOpLiab
            AdditionalOperatingDTL=$dtl; OtherOperatingNet=$otherNet
            OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities
            InvestedCapital=$ic; Debt=$debt; OperatingEquity=$bookEquity
        }
        $past=@{
            Cash=$cash; AR=$receivables; Inventory=$inventory; Trade=$trade; Equipment=$equipment; WC=$wc
            PPE=$ppe; ROU=$rou; Lease=$opLease; OtherAsset=$otherAssets; OtherLiab=$otherOpLiab; DTL=$dtl
            OtherNet=$otherNet; Debt=$debt; Equity=$bookEquity
        }
        $priorNA=$na; $priorIntl=$intl; $priorCore=$core; $priorAI=$ai; $priorSales=$sales
    }

    $last=$rows[-1]
    $period11Revenue=$last.Revenue*(1d+$Case.Growth)
    $period11EBIT=$period11Revenue*$last.Margin
    $terminalTax=Get-Rate $Case TaxRate 10
    $period11NOPAT=$period11EBIT*(1d-$terminalTax)
    $period11Interest=$last.Debt*(Get-Rate $Case BorrowRate 10)
    $period11NI=($period11EBIT-$period11Interest)*(1d-$terminalTax)
    $period11Net=$Case.Growth/$Case.Return*$period11NOPAT
    $period11Borrowing=$L*$period11Net
    if ($NoNewDebt) { $period11Borrowing=0d }
    $period11CF=$period11NI-$period11Net+$period11Borrowing
    $terminal=$period11CF/($Discount-$Case.Growth)
    $terminalPV=$terminal*$df
    $ant=$antBase*$Case.Anthropic
    $oi=$openAIBase*$Case.OpenAI
    $disposalGain=$ant-$anthropicBasis
    if ($disposalGain -lt 0d) { $disposalGain=0d }
    $openAIGain=$oi-$openAIBasis
    if ($openAIGain -lt 0d) { $openAIGain=0d }
    $investmentTax=($disposalGain+$openAIGain)*$disposalTax
    $excess=$cashExcess+$ant+$oi+$otherInvestments-$investmentTax
    $facilityPV=-$anthropicFacility[$ID][0]*$rows[1].DiscountFactor+$anthropicFacility[$ID][1]*$rows[3].DiscountFactor
    $unfloored=$pv+$terminalPV+$excess+$facilityPV
    $value=$unfloored
    if ($value -lt 0d) { $value=0d }

    if (-not $Freeze -and [math]::Abs([decimal]($last.Growth-$Case.Growth)) -gt 0.02d) {
        throw "Growth convergence failed for $ID."
    }
    if (-not $Freeze -and [math]::Abs([decimal]($last.NetInvestment-$Case.Growth/$Case.Return*$last.NOPAT)) -gt 0.000001d) {
        throw "Reinvestment convergence failed for $ID."
    }

    @{
        Rows=$rows; PV=$pv; Terminal=$terminal; TerminalPV=$terminalPV; Excess=$excess; Unfloored=$unfloored
        Value=$value/$shares; Period11Revenue=$period11Revenue; Period11EBIT=$period11EBIT
        Period11NOPAT=$period11NOPAT; Period11Interest=$period11Interest; Period11NI=$period11NI
        Period11Net=$period11Net; Period11Borrowing=$period11Borrowing; Period11CF=$period11CF
        Anthropic=$ant; OpenAI=$oi; InvestmentTax=$investmentTax; FacilityPV=$facilityPV
    }
}

$present=[ordered]@{}
$results=foreach ($id in $scenarios.Keys) {
    $case=$scenarios[$id]
    $base=Get-DCF $id $case $r $false $false
    $present[$id]=$base
    $lowR=Get-DCF $id $case ($r-$discountBump) $false $false
    $highR=Get-DCF $id $case ($r+$discountBump) $false $false
    $unleveredGrowth=Get-DCF $id $case $r $true $false
    $preFade=Get-DCF $id $case $r $false $true
    [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Growth=$case.Growth; Return=$case.Return
        ReinvestmentRate=$case.Growth/$case.Return; TerminalMargin=$base.Rows[-1].Margin
        PV2027to2036=$base.PV; P11Sales=$base.Period11Revenue; P11EBIT=$base.Period11EBIT
        P11NOPAT=$base.Period11NOPAT; P11Interest=$base.Period11Interest; P11NI=$base.Period11NI
        P11Investment=$base.Period11Net; P11Borrowing=$base.Period11Borrowing; P11OwnerCF=$base.Period11CF
        Terminal=$base.Terminal; PVTerminal=$base.TerminalPV; Excess=$base.Excess; FacilityPV=$base.FacilityPV
        Anthropic=$base.Anthropic; OpenAI=$base.OpenAI; DisposalTax=$base.InvestmentTax
        Unfloored=$base.Unfloored; UnflooredPerShare=$base.Unfloored/$shares; Value=$base.Value
        DiscountMinus100=$lowR.Value; DiscountPlus100=$highR.Value
        NoNewBorrowing=$unleveredGrowth.Value; FrozenP3=$preFade.Value
    }
}

$distress=$present.W5.Rows[2]
$liquidPPE=$distress.PPE*$distressedPPE
$liquidCurrent=($distress.AR+$distress.Inventory)*$distressedReceivablesInventory
$liquidOther=($distress.OtherOperatingAssets-$historyGoodwill)*$distressedOther
$liquidStrategic=($present.W5.Anthropic+$present.W5.OpenAI+$otherInvestments-$present.W5.InvestmentTax)*$distressedStrategic
$estate=$distress.OperatingCash+$liquidPPE+$liquidCurrent+$liquidOther+$liquidStrategic
$leaseClaims=$distress.OperatingLeases*$leaseClaimFraction
$otherClaims=$distress.OtherOperatingLiab+$distress.AdditionalOperatingDTL
$claims=$distress.Debt+$distress.TradePayables+$distress.EquipmentPayables+$leaseClaims+$otherClaims+$winddownCost
$w6Unfloored=($estate-$claims)*$distress.DiscountFactor
$w6Value=0d
if ($w6Unfloored -gt 0d) { $w6Value=$w6Unfloored/$shares }

# Historical benchmarks use the same financing-side operating capital definition.
$amznCapital24=285.970d+(52.623d+5.017d+0.151d+10.602d+7.412d)-(101.202d-637.959d*$minimumCashRatio+22.1d-3.825d-(22.1d-7d)*$disposalTax)
$amznCapital25=411.065d+(65.648d+2.748d+0.455d+12.286d+8.158d)-(123.029d-716.924d*$minimumCashRatio+69.1d-3.687d-(60.6d-8d)*$disposalTax)
$amznROIC25=79.975d*(1d-0.22d)/(($amznCapital24+$amznCapital25)/2d)
$amznROICTTM=$ttmEbit*(1d-0.22d)/(($amznCapital25+$investedCapital)/2d)
$msCapital25=343.479d+40.152d+2.999d+46.172d-94.565d-15.405d
$msCapital26=442.387d+31.067d+9.227d+66.594d-76.751d-36.348d
$msROIC26=155.237d*(1d-$federalTax)/(($msCapital25+$msCapital26)/2d)

[decimal]$probabilityTotal=$w6Probability
[decimal]$weighted=$w6Probability*$w6Value
foreach ($result in $results) {
    $probabilityTotal+=$result.Probability
    $weighted+=$result.Probability*$result.Value
}
if ($probabilityTotal -ne 1d) { throw 'Probabilities do not equal one.' }

[pscustomobject][ordered]@{
    Discount=$r; Shares=$shares; L=$L; SepDebt=$historyDebt; SepInvestedCapital=$investedCapital
    SepFinancialDTLEstimate=$historyFinancialDTL; SepWC=$historyWC; SepOtherNet=$historyOtherNet
    OpeningInvestedCapital=$opening.WC+$opening.PPE+$opening.OtherNet; OpeningDebt=$opening.Debt
    OpeningEquity=$opening.Equity; OpeningPPE=$opening.PPE; OpeningWC=$opening.WC
    OpeningAR=$opening.AR; OpeningInventory=$opening.Inventory; OpeningTrade=$opening.Trade
    OpeningPayable=$opening.Equipment; OpeningCash=$opening.Cash; OpeningOtherNet=$opening.OtherNet
    FY26Sales=$fy26NA+$fy26Intl+$fy26AWS; FY26NA=$fy26NA; FY26Intl=$fy26Intl; FY26AWS=$fy26AWS
    Q4Sales=$q4Revenue; Q4OperatingIncome=$q4Ebit; Q4CashCapex=$q4CashCapex
    Q4NA=$q4NA; Q4Intl=$q4Intl; Q4AWS=$q4AWS; Q4NAEBIT=$q4NAEbit; Q4IntlEBIT=$q4IntlEbit; Q4AWSEBIT=$q4AWSEbit
    OctNovRevenue=$octNovRevenue; OctNovEBIT=$octNovEBIT; OctNovNI=$octNovNI
    OctNovOCF=$octNovGAAPOCF; OctNovCapex=$octNovCapex; OctNovSBC=$octNovSBC
    OctNovDA=$octNovDA; OctNovWCInvestment=$octNovWC; OctNovCashMove=$octNovCashMove
    ExcessCash=$cashExcess; AntClassGross=$antClassGross; AntRolloverGross=$antRollGross
    AntRolloverShareEquivalent=$anthropicRemaining; OtherInvestments=$otherInvestments
    AMZNCapital24=$amznCapital24; AMZNCapital25=$amznCapital25; AMZNROIC25=$amznROIC25; AMZNROICTTM=$amznROICTTM
    MicrosoftCapital25=$msCapital25; MicrosoftCapital26=$msCapital26; MicrosoftROIC26=$msROIC26
    ProbabilityWeightedValue=$weighted
} | Format-List

$results | ConvertTo-Csv -NoTypeInformation
foreach ($id in $present.Keys) {
    $present[$id].Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-model-$id-schedule.csv")
}

[pscustomobject][ordered]@{
    ID='W6'; Probability=$w6Probability; EventPeriod=$distress.Year
    OperatingCash=$distress.OperatingCash; PPERecovery=$liquidPPE; CurrentRecovery=$liquidCurrent
    OtherAssetRecovery=$liquidOther; StrategicRecovery=$liquidStrategic; Estate=$estate
    Debt=$distress.Debt; TradePayables=$distress.TradePayables; EquipmentPayables=$distress.EquipmentPayables
    LeaseClaims=$leaseClaims; OtherClaims=$otherClaims; Winddown=$winddownCost; TotalClaims=$claims
    UnflooredPV=$w6Unfloored; UnflooredPerShare=$w6Unfloored/$shares; Value=$w6Value
} | Format-List
