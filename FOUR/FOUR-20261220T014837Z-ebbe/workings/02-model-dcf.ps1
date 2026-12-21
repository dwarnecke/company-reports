param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
# Shift4 model inputs. Money is USD millions; company payment volume and eligible
# tax-free purchases are USD billions; POS count is thousands; spreads are bp.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$r = $treasury + $erp
$g = 0.035
$taxRate = 0.26
$shares = 89.122044
$usdPerEur = 1.0704
$book = @{
    Cash=1242; SettlementAssets=720; Receivables=740; Prepaids=127; Tangible=307; ROU=55
    Goodwill=2739; CustomerAssets=109; Intangibles=2764; DTA=589; OtherAssets=78
    SettlementLiabilities=710; AccountsPayable=648; Accruals=270; Leases=57; DTL=458
    OtherLiabilities=37; TRA=227; Earnouts=15; GrossDebt=5539; SepEuroDebt=1266
    PrivateInvestments=8; Software=178; BoughtResiduals=39; NCI=127; TotalAssets=9470
}
$cashBridge = @{
    OperatingCashToDate=125; ParamountCash=143; InterimCommonBuybacks=100
    PreferredPaid=15.38; RequiredPrincipal=5; RequiredCash=325; TrappedCash=100
    ConvertibleReserve=633; InvestmentRecovery=4; ParamountEarnout=60
    InterimTRA=5; DeferredTaxShield=100; ParamountGoodwill=128; ParamountFiniteAssets=75
}
$preferredAnnual = 61.519776
$preferredPeriod2 = 0.50
$oldNoteCoupon = 0.005
$oldNoteDays = 225
# FY26 Q4 ends Dec 31. 12 days remain after the valuation date, and the
# same twelve days of FY27 are excluded. The Q4 share of FY27 is line specific.
$q4 = @{
    Volume=67; NetRevenue=634; TFS=127; Subscription=112; Network=697
    AdjustedEBITDA=293; CashEBITDA=245; TangibleSpend=42; SoftwareSpend=31
    CustomerSpend=18; AcquisitionSpend=0; AcquisitionDA=68
}
$stubDays = 12
$q4Days = 92
$q4FY27 = @{Volume=.27; NetPayment=.27; TFS=.255; Subscription=.26; Cost=.25; Spend=.25}
# Year 3 is the common pandemic-type shock. Multiply unaffected annual payment
# volume by 1 - 23.6% / 4 and retained fee revenue by 1 - 10.5% / 4.
$volumeShock = @(1,1,.941, .981,1,1,1,1,1,1)
$retainedShock = @(1,1,.974,.990,1,1,1,1,1,1)
$tfsShock = @(1,1,.11,.58,.89,1,1,1,1,1)
$tfsInventoryShock = @(1,1,2.3,1.25,1,1,1,1,1,1)
$capexShock = @(1,1,.76,.93,1,1,1,1,1,1)
$tfsFixedShock = @(1,1,.74,.91,1,1,1,1,1,1)
$transitionalCost = @(0,0,45,18,0,0,0,0,0,0)
$normalizationShare = @(0,0,0,0,0,0,0,0,.5,1)
$cycle = @{
    Volume=($volumeShock | Measure-Object -Average).Average
    Retained=($retainedShock | Measure-Object -Average).Average
    TFS=($tfsShock | Measure-Object -Average).Average
    Capex=($capexShock | Measure-Object -Average).Average
    TFSFixed=($tfsFixedShock | Measure-Object -Average).Average
    TransitionCost=($transitionalCost | Measure-Object -Average).Average
}
$cycle.Aging = ((0..9 | ForEach-Object { $tfsShock[$_] * $tfsInventoryShock[$_] }) | Measure-Object -Average).Average / $cycle.TFS
$legacyDA = @(240,224,215,208,202,196,191,185,180,175)
$minorityTfsRate = .013
$taxCreditDirect = @(5,5,5,4,4,3,3,2,1,0)
$taxDomesticShare = .65
$taxLossCap = .80
$taxAnnualLossUseMax = 40.0
$taxLossRate = .21
# Recurring corporate allocation uses the growth of the fee base. Hardware
# depreciation is 1/3.3 of opening plus half a year on additions; software
# and customer-acquisition pools use 3 years. ROU is netted against lease liabilities.
$cost = @{
    MerchantCashFixed=425; MerchantFixedInflation=.026; MerchantFixedVolumeElasticity=.56
    RefFixed=150; RefFixedInflation=.025; RefFixedVolumeElasticity=.35
    SoftwareCashCost=.29; SBC=.04; CorporateVariable=.055; EquipmentYears=3.3
    SoftwareYears=3; CustomerYears=3; AcquiredNewYears=10; AcquiredIntangibleShare=.30
    BaseRetained=2455; BasePayments=1507; BaseTFS=485; BaseSubscription=463
    PayReceivables=.17; TFSReceivables=.55; SubscriptionReceivables=.22
    CoreIncrementalNWC=.035; TFSNetAdvances=.13; SettlementNetRate=.004
}
$paths = [ordered]@{
 A=@{
    Name='Selective Conversion'; Probability=.45; Size5=8000; Size10=12000
    Volume=@(280,322,366,408,446,490,533,573,607,640)
    NetCard=@(53,53,53,52,52,52,51,51,50,50)
    Network=@(104,104,103,103,102,102,102,102,102,102)
    Alt=@(2,2.5,3,3.5,4,4.3,4.6,5,5.2,5.4)
    Eligible=@(33,36,39,43,46,49,52,54,56,58); TFSYield=@(155,155,154,154,153,153,153,153,153,153)
    Locations=@(410,440,470,500,533,565,600,635,670,706); Price=@(1145,1160,1170,1180,1190,1200,1210,1220,1230,1240)
    PayCost=@(.318,.314,.312,.310,.308,.307,.306,.306,.305,.305)
    CostScale=1; TFSVariable=.224; Integration=@(48,48,47,45,44,43,42,42,42,42)
    Equipment=.060; Software=.050; Customer=.034
    Deals=@(50,60,0,35,55,55,55,55,55,55)
    DebtRate=@(.0626,.0626,.064,.064,.064,.068,.068,.068,.068,.068)
 }
 B=@{
    Name='Global Merchants'; Probability=.20; Size5=10000; Size10=17500
    Volume=@(292,353,429,500,568,654,747,825,886,932)
    NetCard=@(53,54,54,54,54,54,54,53,53,53)
    Network=@(104,104,103,103,103,103,103,103,103,103)
    Alt=@(2.3,3,4,5,5.5,6,6.4,6.8,7,7.2)
    Eligible=@(34,39,45,52,59,67,74,81,86,90); TFSYield=@(155,156,157,157,157,157,157,157,157,157)
    Locations=@(425,478,538,605,675,754,839,915,972,1015); Price=@(1150,1170,1200,1240,1280,1310,1340,1370,1400,1420)
    PayCost=@(.320,.316,.309,.303,.297,.292,.288,.285,.284,.284)
    CostScale=1.075; TFSVariable=.220; Integration=@(58,65,65,64,61,59,57,55,54,54)
    Equipment=.063; Software=.054; Customer=.037
    Deals=@(110,155,0,100,160,185,195,195,185,165)
    DebtRate=@(.0626,.0626,.064,.064,.063,.062,.062,.062,.062,.062)
 }
 C=@{
    Name='Open Checkout'; Probability=.15; Size5=6300; Size10=8200
    Volume=@(271,300,324,348,370,393,414,434,452,475)
    NetCard=@(52,50,48,47,46,45,44,44,44,44)
    Network=@(104,104,103,102,102,102,102,102,102,102)
    Alt=@(2,2.2,2.5,2.8,3,3.2,3.4,3.5,3.6,3.8)
    Eligible=@(33,36,39,42,45,47,49,51,53,55); TFSYield=@(155,155,153,153,151,151,151,151,151,151)
    Locations=@(405,426,446,458,472,482,492,502,512,523); Price=@(1125,1110,1090,1070,1060,1060,1060,1070,1080,1090)
    PayCost=@(.326,.339,.347,.351,.351,.350,.346,.343,.341,.339)
    CostScale=.995; TFSVariable=.224; Integration=@(52,58,62,62,52,44,39,37,37,37)
    Equipment=.051; Software=.048; Customer=.031
    Deals=@(30,20,0,15,20,20,20,20,20,20)
    DebtRate=@(.0626,.063,.067,.068,.070,.075,.075,.074,.073,.073)
 }
 D=@{
    Name='Direct Refunds'; Probability=.10; Size5=7200; Size10=10600
    Volume=@(277,314,352,386,418,454,492,530,560,588)
    NetCard=@(53,53,52,52,51,51,51,50,50,50)
    Network=@(104,104,103,103,102,102,102,102,102,102)
    Alt=@(2,2.5,3,3.5,4,4.2,4.5,4.7,4.9,5.1)
    Eligible=@(33,35,38,41,44,46,48,50,52,54); TFSYield=@(153,146,129,105,88,75,69,65,62,60)
    Locations=@(407,432,457,482,510,540,570,602,635,670); Price=@(1140,1150,1160,1165,1170,1175,1180,1185,1190,1195)
    PayCost=@(.321,.319,.317,.315,.313,.311,.310,.310,.310,.310)
    CostScale=.99; TFSVariable=.238; Integration=@(49,54,65,69,63,49,43,42,40,40)
    Equipment=.055; Software=.048; Customer=.032
    Deals=@(35,35,0,20,35,40,40,40,40,40)
    DebtRate=@(.0626,.0628,.066,.068,.068,.071,.071,.071,.071,.071)
 }
 E=@{
    Name='Cheap Rails'; Probability=.07; Size5=6700; Size10=8900
    Volume=@(279,321,363,407,446,491,534,570,600,631)
    NetCard=@(52,51,49,47,45,43,41,40,39,38)
    Network=@(103,100,96,91,87,83,80,77,75,74)
    Alt=@(2.4,3.2,4.2,5.3,6.2,7.1,8,8.7,9.4,10)
    Eligible=@(33,36,39,42,45,47,49,51,53,55); TFSYield=@(155,155,154,154,153,153,153,153,153,153)
    Locations=@(410,440,468,495,522,550,576,600,624,650); Price=@(1135,1140,1150,1155,1160,1170,1180,1185,1190,1195)
    PayCost=@(.321,.325,.332,.338,.345,.350,.354,.356,.356,.355)
    CostScale=1.03; TFSVariable=.225; Integration=@(53,59,65,67,60,54,46,43,42,42)
    Equipment=.053; Software=.059; Customer=.031
    Deals=@(55,65,0,40,60,60,55,55,50,50)
    DebtRate=@(.0626,.0628,.066,.067,.068,.073,.073,.073,.073,.073)
 }
}
$default = @{
    Name='Creditor Restructuring'; Probability=.03; RecoveryPeriod=6
    DistressedEBITDA=690; SaleMultiple=6.25; RealizableCash=190; SaleCosts=170
    NewDistressDebt=250; RemainingTRA=105; OtherClaims=55; SubsidiaryMinority=110
    PreConversionPreference=0
}

# Opening balance-sheet classification and bridge.
$workingCash = $cashBridge.RequiredCash + $cashBridge.TrappedCash
$reportedOA = $book.TotalAssets - ($book.Cash - $workingCash) - $book.DTA - $book.PrivateInvestments
$reportedOL = $book.SettlementLiabilities + $book.AccountsPayable + $book.Accruals + $book.Leases + $book.OtherLiabilities + $book.DTL - $book.Earnouts
# Book deferred assets and liabilities are both kept outside the operating balance.
$investedCapital = $reportedOA - ($reportedOL - $book.DTL)
$L = $book.GrossDebt / $investedCapital
$cash = $book.Cash + $cashBridge.OperatingCashToDate - $cashBridge.ParamountCash - $cashBridge.InterimCommonBuybacks - $cashBridge.PreferredPaid - $cashBridge.RequiredPrincipal - $cashBridge.InterimTRA
$cashBeyondOperatingAndNote = $cash - $workingCash - $cashBridge.ConvertibleReserve
$grossExcess = [Math]::Max(0.0,$cashBeyondOperatingAndNote) + $cashBridge.InvestmentRecovery
$cashTopUp = [Math]::Max(0.0,-$cashBeyondOperatingAndNote)
$otherClaims = ($book.TRA - $cashBridge.InterimTRA) + $book.Earnouts + $cashBridge.ParamountEarnout
$assetBridge = $grossExcess - $cashTopUp - $otherClaims
$spotDebt = $book.GrossDebt - $book.SepEuroDebt + 1115 * $usdPerEur
$activeDebt = $spotDebt - $cashBridge.RequiredPrincipal - $cashBridge.ConvertibleReserve
$opening = @{
    Cash=$workingCash; Rec=$book.Receivables+$book.Prepaids
    AP=$book.AccountsPayable+$book.Accruals-$book.Earnouts
    SettleGross=$book.SettlementAssets
    SettleLiab=$book.SettlementLiabilities
    Tangible=$book.Tangible; Software=$book.Software; Customer=$book.CustomerAssets
    Goodwill=$book.Goodwill+$cashBridge.ParamountGoodwill
    DealAssets=$book.Intangibles-$book.Software
    NewDealAssets=$cashBridge.ParamountFiniteAssets
    OtherNet=$book.ROU-$book.Leases+$book.OtherAssets-$book.PrivateInvestments-$book.OtherLiabilities
}

function Get-PresentValue {
    param([double]$Amount,[double]$Rate,[int]$Year)
    $Amount / [Math]::Pow((1+$Rate),$Year)
}

function Get-OperatingPath {
    param($Path)
    $lines = @()
    for ($i=0; $i -lt 10; $i++) {
        $normalize = $normalizationShare[$i]
        $volume = $Path.Volume[$i] * ($volumeShock[$i]+$normalize*($cycle.Volume-1))
        $tfs = $Path.Eligible[$i] * ($tfsShock[$i]+$normalize*($cycle.TFS-1)) * $Path.TFSYield[$i] * .1
        if ($i -eq 2) {
            $tfs = $Path.Eligible[$i-1] * $Path.TFSYield[$i-1] * .1 * $tfsShock[$i]
        }
        $subscription = $Path.Locations[$i] * $Path.Price[$i] / 1000
        $network = $volume * $Path.Network[$i] * .1
        $retainedFactor = $retainedShock[$i]+$normalize*($cycle.Retained-1)
        $card = $Path.Volume[$i] * $Path.NetCard[$i] * .1 * $retainedFactor
        $gateway = $Path.Volume[$i] * 10 * .1 * $retainedFactor
        $alternatives = $volume * $Path.Alt[$i] * .1
        $dcc = .09 * $tfs
        $calendarNet = $card+$gateway+$alternatives+$dcc+$tfs+$subscription
        if ($i -eq 0) {
            $stub = $stubDays / $q4Days
            $quarterlyPaymentFees = $q4.NetRevenue - $q4.TFS - $q4.Subscription
            $unweightedPayment = $card + $gateway + $alternatives + $dcc
            $feeFactor = 1 + $stub * ($quarterlyPaymentFees / $unweightedPayment - $q4FY27.NetPayment)
            $volume += $stub * ($q4.Volume - $q4FY27.Volume * $volume)
            $network += $stub * ($q4.Network - $q4FY27.Volume * $network)
            $tfs += $stub * ($q4.TFS - $q4FY27.TFS * $tfs)
            $subscription += $stub * ($q4.Subscription - $q4FY27.Subscription * $subscription)
            $card *= $feeFactor
            $gateway *= $feeFactor
            $alternatives *= $feeFactor
            $dcc *= $feeFactor
        }
        $payments = $card + $gateway + $alternatives + $dcc
        $net = $payments + $tfs + $subscription
        $gross = $net + $network
        $relativeFeeBase = $net / 2800
        $fixedShared = $cost.MerchantCashFixed * $Path.CostScale * [Math]::Pow(1+$cost.MerchantFixedInflation,$i) * [Math]::Pow($relativeFeeBase,$cost.MerchantFixedVolumeElasticity)
        $refundFixed = $cost.RefFixed * [Math]::Pow(1+$cost.RefFixedInflation,$i) * [Math]::Pow($Path.Eligible[$i]/33,$cost.RefFixedVolumeElasticity) * ($tfsFixedShock[$i]+$normalize*($cycle.TFSFixed-1))
        if ($Path.Name -eq 'Direct Refunds') {
            $refundFixed *= [Math]::Max(.54,[Math]::Pow($Path.TFSYield[$i]/153,.72))
        }
        $refundCash = $Path.TFSVariable * $tfs + $refundFixed
        $merchantCash = $Path.PayCost[$i] * $payments
        $softwareCash = $cost.SoftwareCashCost * $subscription
        $sbc = $cost.SBC * $net
        $shared = $fixedShared + $cost.CorporateVariable * $net
        $integ = $Path.Integration[$i] + $transitionalCost[$i] + $normalize*$cycle.TransitionCost
        $cashCosts = $merchantCash+$refundCash+$softwareCash+$shared+$sbc+$integ
        $spendFactor = $capexShock[$i]+$normalize*($cycle.Capex-1)
        $tangible = $Path.Equipment * $net * $spendFactor
        $software = $Path.Software * $net * $spendFactor
        $customer = $Path.Customer * $net * $spendFactor
        $dealSpend = $Path.Deals[$i]
        if ($i -eq 0) {
            $calendarCosts = $cashCosts*$calendarNet/$net
            $quarterlyCosts = $q4.NetRevenue-$q4.CashEBITDA
            $costFactor = ($calendarCosts + $stub*($quarterlyCosts-$q4FY27.Cost*$calendarCosts))/$cashCosts
            $merchantCash *= $costFactor
            $refundCash *= $costFactor
            $softwareCash *= $costFactor
            $shared *= $costFactor
            $sbc *= $costFactor
            $integ *= $costFactor
            $tangible = $Path.Equipment*$calendarNet*(1-$stub*$q4FY27.Spend)+$stub*$q4.TangibleSpend
            $software = $Path.Software*$calendarNet*(1-$stub*$q4FY27.Spend)+$stub*$q4.SoftwareSpend
            $customer = $Path.Customer*$calendarNet*(1-$stub*$q4FY27.Spend)+$stub*$q4.CustomerSpend
            $dealSpend = $dealSpend*(1-$stub*$q4FY27.Spend)+$stub*$q4.AcquisitionSpend
        }
        $cashEBITDA = $net - $merchantCash - $refundCash - $softwareCash - $shared - $sbc - $integ
        $lines += [pscustomobject]@{
            Year=$i+1; Volume=$volume; Gross=$gross; Net=$net; Payments=$payments
            TFS=$tfs; Subscription=$subscription; Network=$network; Card=$card; Gateway=$gateway
            Alternatives=$alternatives; DCC=$dcc; MerchantCash=$merchantCash; RefundCash=$refundCash
            SoftwareCash=$softwareCash; Shared=$shared; SBC=$sbc; Integration=$integ
            CashEBITDA=$cashEBITDA; TangibleSpend=$tangible; SoftwareSpend=$software; CustomerSpend=$customer
            DealSpend=$dealSpend
        }
    }
    $lines
}

function Invoke-Forecast {
    param($Path,$Operating,[double]$Rate,[bool]$NoBorrow=$false,$Peak=$null,$BaseSchedule=$null)
    $rows = @()
    $debt = $activeDebt
    $tangible = $opening.Tangible
    $soft = $opening.Software
    $cust = $opening.Customer
    $goodwill = $opening.Goodwill
    $legacyIntang = $opening.DealAssets
    $newDealAssets = $opening.NewDealAssets
    $otherRights = 0.0
    $openNWC = $opening.Cash + $opening.Rec - $opening.AP + $opening.SettleGross - $opening.SettleLiab
    $capital0 = $openNWC+$tangible+$soft+$cust+$goodwill+$legacyIntang+$newDealAssets+$opening.OtherNet
    $equity = $capital0 - $debt
    $lossPool = $cashBridge.DeferredTaxShield
    foreach ($item in $Operating) {
        $i = $item.Year-1
        $equipmentSpend = $item.TangibleSpend
        $softwareSpend = $item.SoftwareSpend
        $customerSpend = $item.CustomerSpend
        $dealSpend = $item.DealSpend
        $growthRights = 0.0
        $rec = $opening.Rec + $cost.PayReceivables*($item.Payments-$cost.BasePayments) + $cost.TFSReceivables*($item.TFS-$cost.BaseTFS) + $cost.SubscriptionReceivables*($item.Subscription-$cost.BaseSubscription)
        $agingFactor = $tfsInventoryShock[$i]+$normalizationShare[$i]*($cycle.Aging-1)
        $coreNwc = $opening.Rec-$opening.AP + $cost.CoreIncrementalNWC*($item.Net-$cost.BaseRetained) + $cost.TFSNetAdvances*($item.TFS*$agingFactor-$cost.BaseTFS)
        $ap = $rec-$coreNwc
        $opCash = $cashBridge.TrappedCash + $cashBridge.RequiredCash * $item.Net / $cost.BaseRetained
        $settleLiab = $opening.SettleLiab * $item.Volume / 245
        $settleGross = $settleLiab + $cost.SettlementNetRate * $item.Net
        $tangDA = [Math]::Min(($tangible+$equipmentSpend),($tangible+.5*$equipmentSpend)/$cost.EquipmentYears)
        $softDA = ($soft+.5*$softwareSpend)/$cost.SoftwareYears
        $custDA = ($cust+.5*$customerSpend)/$cost.CustomerYears
        $oldDA = [Math]::Min($legacyIntang,$legacyDA[$i])
        if ($i -eq 0) {
            $oldDA += ($q4.AcquisitionDA - $oldDA * $q4FY27.Cost) * $stubDays / $q4Days
        }
        $newDA = ($newDealAssets + .5*$dealSpend*$cost.AcquiredIntangibleShare) / $cost.AcquiredNewYears
        $rightsDA = $otherRights / 10
        $da = $tangDA + $softDA + $custDA + $oldDA + $newDA + $rightsDA
        $ebit = $item.CashEBITDA - $da
        if ($null -ne $Peak) {
            $equipmentSpend = $item.Gross * $Peak.CapEx / $Peak.Gross
            $softwareSpend = $BaseSchedule[$i].SoftwareSpend
            $customerSpend = $BaseSchedule[$i].CustomerSpend
            $dealSpend = $BaseSchedule[$i].Deals
            $growthRights = $BaseSchedule[$i].OtherRightsSpend
            $datasetDA = @($Peak.TangDA,$Peak.SoftDA,$Peak.CustDA,$Peak.OldDA,$Peak.NewDA)
            $tangDA = $datasetDA[0]*$item.Gross/$Peak.Gross
            $softDA = $datasetDA[1]*$item.Gross/$Peak.Gross
            $custDA = $datasetDA[2]*$item.Gross/$Peak.Gross
            $oldDA = [Math]::Min($legacyIntang,$datasetDA[3]*$item.Gross/$Peak.Gross)
            $newDA = $datasetDA[4]*$item.Gross/$Peak.Gross
            $da = $item.Gross * $Peak.DA / $Peak.Gross
            $unallocatedDA = $da-$tangDA-$softDA-$custDA-$oldDA-$newDA-$rightsDA
            $oldAvailable = [Math]::Max(0.0,($newDealAssets+$dealSpend*$cost.AcquiredIntangibleShare)-$newDA)
            $addedDealDA = [Math]::Min($oldAvailable,[Math]::Max(0.0,$unallocatedDA))
            $newDA += $addedDealDA
            $softDA += $unallocatedDA-$addedDealDA
            $ebit = $item.Gross * $Peak.EBIT / $Peak.Gross
            $opCash = $Peak.OperatingCash * $item.Gross/$Peak.Gross
            $rec = $Peak.Rec * $item.Gross/$Peak.Gross
            $ap = $Peak.AP * $item.Gross/$Peak.Gross
            $settleGross = $Peak.SettleGross * $item.Gross/$Peak.Gross
            $settleLiab = $Peak.SettleLiab * $item.Gross/$Peak.Gross
        }
        $nwc = $opCash+$rec-$ap+$settleGross-$settleLiab
        $deltaNWC = $nwc-$openNWC
        $other = $softwareSpend+$customerSpend+$dealSpend+$growthRights
        $investment = $equipmentSpend-$da+$deltaNWC+$other
        $nopat = $ebit*(1-$taxRate)
        if ($null -eq $Peak -and $item.Year -ge 9) {
            # Progressively commit to the terminal capital budget. The incremental
            # amount is rights, distribution and merchant-relationship investment.
            $matureInvestment = $g/$r * $nopat
            $matureShare = if ($item.Year -eq 9) {.5} else {1.0}
            $growthRights = [Math]::Max(0.0,($matureInvestment-$investment)*$matureShare)
            $other += $growthRights
            $investment += $growthRights
        }
        $interest = $debt*$Path.DebtRate[$i]
        if ($item.Year -eq 1) {
            $interest += $cashBridge.ConvertibleReserve*$oldNoteCoupon*$oldNoteDays/365
        }
        $ebt = $ebit-$interest
        $lossPool += [Math]::Max(0.0,-$ebt*$taxDomesticShare)
        $lossUse = [Math]::Min($lossPool,[Math]::Min($taxAnnualLossUseMax,[Math]::Max(0.0,$ebt*$taxDomesticShare*$taxLossCap)))
        $lossPool -= $lossUse
        $tax = [Math]::Max(0.0,$taxRate*$ebt-$taxLossRate*$lossUse-$taxCreditDirect[$i])
        $minority = $minorityTfsRate*$item.TFS
        $pref = if ($item.Year -eq 1) {$preferredAnnual} elseif ($item.Year -eq 2) {$preferredAnnual*$preferredPeriod2} else {0}
        $ni = $ebt-$tax-$minority-$pref
        $netBorrow = if ($NoBorrow) {0.0} else {$L*$investment}
        $ocf = $ni-$investment+$netBorrow
        $tangible += $equipmentSpend-$tangDA
        $soft += $softwareSpend-$softDA
        $cust += $customerSpend-$custDA
        $legacyIntang -= $oldDA
        $newDealAssets += $dealSpend*$cost.AcquiredIntangibleShare-$newDA
        $goodwill += $dealSpend*(1-$cost.AcquiredIntangibleShare)
        $otherRights += $growthRights-$rightsDA
        $debt += $netBorrow
        $equity += $ni-$ocf
        $opAssets = $opCash+$rec+$settleGross+$tangible+$soft+$cust+$legacyIntang+$newDealAssets+$goodwill+$otherRights+$opening.OtherNet
        $opLiabilities = $ap+$settleLiab
        $capital = $opAssets-$opLiabilities
        if ([Math]::Abs($opAssets-$opLiabilities-$debt-$equity) -gt .00001) {
            throw "Operating balance sheet failed for $($Path.Name) year $($item.Year)"
        }
        $rows += [pscustomobject]@{
            Year=$item.Year; Gross=$item.Gross; Net=$item.Net; Payments=$item.Payments; Network=$item.Network
            PaymentsGross=$item.Payments+$item.Network
            TFS=$item.TFS; Subscription=$item.Subscription; Vol=$item.Volume; DCC=$item.DCC
            Gateway=$item.Gateway; Alternatives=$item.Alternatives; MerchantCash=$item.MerchantCash
            RefundCash=$item.RefundCash; SoftwareCash=$item.SoftwareCash; Shared=$item.Shared; SBC=$item.SBC
            Integration=$item.Integration; EBITDA=$ebit+$da; EBIT=$ebit; Margin=$ebit/$item.Gross
            DA=$da; TangDA=$tangDA; SoftDA=$softDA; CustDA=$custDA; OldDA=$oldDA; NewDA=$newDA
            Interest=$interest; EBT=$ebt; Tax=$tax; TaxLossUse=$lossUse; Minority=$minority; Pref=$pref; NI=$ni
            CapEx=$equipmentSpend; SoftwareSpend=$softwareSpend; CustomerSpend=$customerSpend; Deals=$dealSpend
            OtherRightsSpend=$growthRights; Other=$other; DeltaWC=$deltaNWC; Investment=$investment
            AddDebt=$netBorrow; OCF=$ocf; PV=(Get-PresentValue $ocf $Rate $item.Year); NWC=$nwc
            OperatingCash=$opCash; Rec=$rec; AP=$ap; SettleGross=$settleGross; SettleLiab=$settleLiab
            Tangible=$tangible; Software=$soft; CustAssets=$cust; DealAssets=$legacyIntang+$newDealAssets
            Goodwill=$goodwill; Rights=$otherRights; OpsAssets=$opAssets; OpsLiab=$opLiabilities
            Capital=$capital; Debt=$debt; Equity=$equity
        }
        $openNWC = $nwc
    }
    $last = $rows[-1]
    $terminalGross = $last.Gross*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $terminalNOPAT = $terminalEBIT*(1-$taxRate)
    $terminalInterest = $last.Debt*$Path.DebtRate[-1]
    $terminalTax = [Math]::Max(0.0,($terminalEBIT-$terminalInterest)*$taxRate)
    $terminalMI = $last.Minority*(1+$g)
    $terminalNI = $terminalEBIT-$terminalInterest-$terminalTax-$terminalMI
    $terminalNA = $g/$Rate*$terminalNOPAT
    $terminalDebt = if ($NoBorrow) {0.0} else {$L*$terminalNA}
    $terminalOCF = $terminalNI-$terminalNA+$terminalDebt
    $terminalValue = $terminalOCF/($Rate-$g)
    $pvTerm = Get-PresentValue $terminalValue $Rate 10
    $pvCF = ($rows | Measure-Object PV -Sum).Sum
    $termDA = $last.DA*(1+$g)
    $termCapex = $last.CapEx*(1+$g)
    $termWC = $last.NWC*$g
    $terminal = [pscustomobject]@{
        Gross=$terminalGross; EBIT=$terminalEBIT; NOPAT=$terminalNOPAT; R=$Rate; Growth=$g
        ReinvestmentRate=$g/$Rate; Interest=$terminalInterest; Tax=$terminalTax; Minority=$terminalMI
        NI=$terminalNI; DA=$termDA; CapEx=$termCapex; DeltaWC=$termWC
        Other=$terminalNA-$termCapex+$termDA-$termWC; Investment=$terminalNA
        Borrow=$terminalDebt; OCF=$terminalOCF; TV=$terminalValue; PVTV=$pvTerm; PVExplicit=$pvCF
    }
    $v = ($pvCF+$pvTerm+$assetBridge)/$shares
    [pscustomobject]@{Schedule=$rows; Terminal=$terminal; Value=$v; Floored=[Math]::Max(0.0,$v)}
}

function Get-DefaultRecovery {
    param([double]$Rate,[bool]$NoBorrow=$false)
    $draw = if ($NoBorrow) {0} else {$default.NewDistressDebt}
    $ev = $default.DistressedEBITDA*$default.SaleMultiple
    $grossProceeds = $ev+$default.RealizableCash
    $netProceeds = $grossProceeds-$default.SaleCosts
    $claims = $activeDebt+$draw+$default.RemainingTRA+$default.OtherClaims+$default.SubsidiaryMinority+$default.PreConversionPreference
    $residual = $netProceeds-$claims
    $pv = Get-PresentValue $residual $Rate $default.RecoveryPeriod
    [pscustomobject]@{
        EV=$ev; GrossProceeds=$grossProceeds; NetProceeds=$netProceeds; Debt=$activeDebt+$draw
        Claims=$claims; Residual=$residual; PV=$pv; UnflooredPerShare=$pv/$shares; PerShare=[Math]::Max(0.0,$pv/$shares)
    }
}

$results = [ordered]@{}
foreach ($id in $paths.Keys) {
    $path = $paths[$id]
    $op = Get-OperatingPath $path
    $model = Invoke-Forecast $path $op $r
    $peak = $model.Schedule | Sort-Object -Property @{Expression='Margin';Descending=$true},@{Expression='Year';Descending=$false} | Select-Object -First 1
    $lower = Invoke-Forecast $path $op ($r-.01)
    $upper = Invoke-Forecast $path $op ($r+.01)
    $noDebt = Invoke-Forecast $path $op $r $true
    $peakModel = Invoke-Forecast $path $op $r $false $peak $model.Schedule
    $results[$id]=[pscustomobject]@{
        ID=$id; Name=$path.Name; Probability=$path.Probability; Base=$model
        Minus100=$lower.Floored; Plus100=$upper.Floored; NoDebt=$noDebt.Floored; PeakValue=$peakModel.Floored; PeakYear=$peak.Year
        Size5=$path.Size5; Size10=$path.Size10
    }
}
$recovery = Get-DefaultRecovery $r
$valueSummary = foreach ($result in $results.Values) {
    [pscustomobject]@{
        ID=$result.ID; Probability=$result.Probability; Value=$result.Base.Floored; M100=$result.Minus100
        P100=$result.Plus100; NoDebt=$result.NoDebt; Peak=$result.PeakValue
    }
}
$valueSummary = @($valueSummary) + [pscustomobject]@{
    ID='F'; Probability=$default.Probability; Value=$recovery.PerShare
    M100=(Get-DefaultRecovery ($r-.01)).PerShare; P100=(Get-DefaultRecovery ($r+.01)).PerShare
    NoDebt=(Get-DefaultRecovery $r $true).PerShare; Peak=$recovery.PerShare
}
$weight = 0.0
$probs = [decimal]0
foreach ($line in $valueSummary) {
    $weight += $line.Probability*$line.Value
    $probs += [decimal]$line.Probability
}
if ($probs -ne 1) {throw 'Outcome probabilities must sum to one.'}
[pscustomobject]@{
    R=$r; G=$g; L=$L; InvestedCapital=$investedCapital; Cash=$cash; ActiveDebt=$activeDebt
    GrossExcess=$grossExcess; Claims=$otherClaims; NetExcess=$assetBridge
    ShareCount=$shares; WeightedValue=$weight
} | Format-List
foreach ($result in $results.Values) {
    Write-Output "$($result.ID) $($result.Name) peak year $($result.PeakYear)"
    $result.Base.Schedule | Format-Table Year,Gross,Net,Payments,TFS,Subscription,EBIT,DA,NI,Investment,OCF,Capital,Debt -AutoSize
    $result.Base.Terminal | Format-List
}
$recovery | Format-List
$valueSummary | Format-Table -AutoSize
# Optional artifact containing the full model, with margins and links in the report.
if ($WriteTables) {
    $format = [Globalization.CultureInfo]::InvariantCulture
    function ConvertTo-ModelTable {
        param($Data,[System.Collections.IDictionary]$Columns)
        '| ' + ($Columns.Keys -join ' | ') + ' |'
        '| ' + ((@('---:') * $Columns.Count) -join ' | ') + ' |'
        foreach ($datum in $Data) {
            $cells = foreach ($key in $Columns.Keys) {
                $property = $Columns[$key]
                $cell = $datum.$property
                if ($property -in @('Margin','Probability')) { $cell.ToString('P2',$format) }
                elseif ($property -in @('Value','M100','P100','NoDebt','Peak')) { $cell.ToString('F2',$format) }
                elseif ($cell -is [ValueType]) { $cell.ToString('F0',$format) }
                else { [string]$cell }
            }
            '| ' + ($cells -join ' | ') + ' |'
        }
    }
    $schedule = @(
        '# Shift4 model schedules'
        ''
        'USD millions except share values and settled volume, which is USD billions. Years end December 19, 2027 to 2036.'
        ''
    )
    foreach ($entry in $results.Values) {
        $detail = $entry.Base.Schedule
        if ([Math]::Abs($detail[4].Gross/$entry.Size5-1) -gt .25 -or [Math]::Abs($detail[-1].Gross/$entry.Size10-1) -gt .25) {
            throw "Outcome $($entry.ID) requires a sizing reconciliation."
        }
        $growth = $detail[-1].Gross/$detail[-2].Gross-1
        if ($growth -gt $g+.02) { throw "Terminal growth transition is too large in outcome $($entry.ID)." }
        $schedule += "## $($entry.ID) $($entry.Name)"
        $schedule += ''
        $schedule += (ConvertTo-ModelTable $detail ([ordered]@{
            'Year'='Year'; 'Volume'='Vol'; 'Payments gross'='PaymentsGross'; 'Payments net'='Payments'
            'TFS'='TFS'; 'Subscription'='Subscription'; 'Gross'='Gross'; 'Network'='Network'
            'Retained'='Net'; 'Merchant cash costs'='MerchantCash'; 'TFS cash costs'='RefundCash'
            'Subscription cash costs'='SoftwareCash'; 'Shared cash costs'='Shared'; 'SBC'='SBC'
            'Integration'='Integration'; 'D&A'='DA'; 'EBIT'='EBIT'; 'EBIT margin'='Margin'
        }))
        $schedule += ''
        $schedule += (ConvertTo-ModelTable $detail ([ordered]@{
            'Year'='Year'; 'EBIT'='EBIT'; 'Interest'='Interest'; 'Pretax'='EBT'; 'Cash tax'='Tax'
            'Taxable loss used'='TaxLossUse'; 'Minorities'='Minority'; 'Preferred cash dividend'='Pref'
            'Common NI'='NI'; 'Tangible capex'='CapEx'; 'D&A'='DA'; 'WC investment'='DeltaWC'
            'Software'='SoftwareSpend'; 'Customer investment'='CustomerSpend'; 'Acquisitions'='Deals'; 'Additional distribution capital'='OtherRightsSpend'
            'Other investment'='Other'; 'Net investment'='Investment'; 'Net borrowing'='AddDebt'
            'Owner cash flow'='OCF'; 'Present value'='PV'
        }))
        $schedule += ''
        $schedule += (ConvertTo-ModelTable $detail ([ordered]@{
            'Year'='Year'; 'Operating cash'='OperatingCash'; 'Receivables and prepaids'='Rec'
            'Payables and accruals'='AP'; 'Settlement assets'='SettleGross'; 'Settlement obligations'='SettleLiab'
            'Tangible net'='Tangible'; 'Capitalized software'='Software'; 'Customer assets'='CustAssets'
            'Deal intangibles'='DealAssets'; 'Goodwill'='Goodwill'; 'Additional distribution capital'='Rights'
            'Operating assets, net of other obligations'='OpsAssets'; 'Operating current liabilities'='OpsLiab'
            'Operating capital'='Capital'; 'Debt'='Debt'; 'Other invested capital'='Equity'
        }))
        $schedule += ''
    }
    $schedule += '## Terminal and explicit cash flow'
    $schedule += ''
    $termRows = foreach ($item in $results.Values) {
        $item.Base.Terminal | Add-Member -NotePropertyName ID -NotePropertyValue $item.ID -PassThru
    }
    $schedule += (ConvertTo-ModelTable $termRows ([ordered]@{
        'ID'='ID'; 'Terminal gross'='Gross'; 'EBIT'='EBIT'; 'NOPAT'='NOPAT'; 'Interest'='Interest'
        'Tax'='Tax'; 'Minority'='Minority'; 'Common NI'='NI'; 'D&A'='DA'; 'Tangible capex'='CapEx'
        'WC investment'='DeltaWC'; 'Other reinvestment'='Other'; 'Net investment'='Investment'
        'Net borrowing'='Borrow'; 'OCF'='OCF'; 'Terminal value'='TV'; 'PV terminal'='PVTV'; 'PV explicit'='PVExplicit'
    }))
    $schedule += ''
    $schedule += '## Sensitivities and outcome table'
    $schedule += ''
    $schedule += (ConvertTo-ModelTable $valueSummary ([ordered]@{
        'ID'='ID'; 'Probability'='Probability'; 'Base'='Value'; 'Minus 100 bp'='M100'; 'Plus 100 bp'='P100'
        'No new borrowing'='NoDebt'; 'Peak margin and ratios'='Peak'
    }))
    $schedule += ''
    $schedule += ('Probability-weighted value $' + $weight.ToString('F2',$format))
    $schedule += ('F residual ' + $recovery.Residual.ToString('F2',$format) + ' million. Unfloored PV $' + $recovery.UnflooredPerShare.ToString('F2',$format) + ' per share.')
    $schedule | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
}
