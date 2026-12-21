[CmdletBinding()]
param(
    [ValidateSet('Base','Sensitivities','Evidence','All')][string]$Report='All',
    [ValidateSet('Initial','Final')][string]$Version='Final',
    [switch]$Export
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD billions and billions of shares unless stated. All rates are fractions.
$Inputs = [ordered]@{
    Treasury=[decimal]0.0484; ERP=[decimal]0.0462; G=[decimal]0.035
    Shares=[decimal]0.050696914; StubFraction=[decimal]77/92
    EffectiveCashInventory=[decimal]8.126; SPE=[decimal]0.226
    MinimumOperatingCash=[decimal]1.7; LocalCashBuffer=[decimal]0.7
    ValuationDate=[datetime]'2026-12-16'
    EndingFinanceRate=[decimal]0.060; OpeningFinanceRate=[decimal]0.056
    MidcycleCashTax=[decimal]0.30; MonetizationShift=[decimal]0
    PlatformCostShift=[decimal]0; ParcelShift=[decimal]0; AdsMultiplier=[decimal]1
    CreditEconomicsShift=[decimal]0; DurableR=[decimal]0.12
    DedicatedFundingShift=[decimal]0; CapexGrowthCoefficient=[decimal]0.100
    GrowthMultiplier=[decimal]1; PreFadeYear=5
    PastWithholdingCashExposure=[decimal]0.12
}
if ($Version -eq 'Initial') {
    $Inputs.MonetizationShift = [decimal]0.003
    $Inputs.PlatformCostShift = [decimal]-0.003
}
$RecoveryInputs = [ordered]@{
    CashAndInvestments=[decimal]23.390; CardAndTradeReceivables=[decimal]9.639
    NetLoans=[decimal]13.040; Inventory=[decimal]1.028
    FixedAndOtherAssets=[decimal]4.823; OtherAssetsRealization=[decimal]0.25
    CashRealization=[decimal]0.95; ReceivableRealization=[decimal]0.86
    LoanRealization=[decimal]0.65; InventoryRealization=[decimal]0.60
    ContinuingFranchiseProceeds=[decimal]3.50; AdministrativeCosts=[decimal]1.50
    Liabilities=[decimal]49.054; OperatingLeaseClaimsAtFace=[decimal]2.964
    ReplacementLeaseRejectionClaim=[decimal]0.90
}
$Geographies=@('BR','MX','AR','Other')
# Q3 2026 actual country revenue breakdown, then judgmental allocation of reported operating volumes.
$Q3=@(
    @{CommerceService=2.618; Retail=1.041; FService=0.953; Credit=1.381; Terminal=0.008; GMVShare=0.54; PayShare=0.52; GrossLoanShare=0.56; AcquireMix=0.74; Q4GMV=1.16; Q4Pay=1.13; TicketGrowth=0.026; CountryGrowth=1.01},
    @{CommerceService=1.150; Retail=0.303; FService=0.384; Credit=0.586; Terminal=0.006; GMVShare=0.225; PayShare=0.205; GrossLoanShare=0.23; AcquireMix=0.78; Q4GMV=1.22; Q4Pay=1.16; TicketGrowth=0.028; CountryGrowth=1.09},
    @{CommerceService=0.571; Retail=0.107; FService=0.701; Credit=0.438; Terminal=0.001; GMVShare=0.175; PayShare=0.225; GrossLoanShare=0.20; AcquireMix=0.55; Q4GMV=1.10; Q4Pay=1.11; TicketGrowth=0.018; CountryGrowth=0.78},
    @{CommerceService=0.274; Retail=0.077; FService=0.134; Credit=0.015; Terminal=0.002; GMVShare=0.06; PayShare=0.05; GrossLoanShare=0.01; AcquireMix=0.80; Q4GMV=1.16; Q4Pay=1.14; TicketGrowth=0.026; CountryGrowth=1.17}
)
# Rows are Brazil, Mexico, Argentina, and Other in the same order as Q3.
$NineMonth=@(
    @{Commerce=9.815; Financial=2.664; Total=16.305; GMV=34.395; Acq=97.943},
    @{Commerce=4.098; Financial=1.041; Total=6.742; GMV=14.331; Acq=38.612},
    @{Commerce=1.908; Financial=2.156; Total=5.355; GMV=11.146; Acq=42.379},
    @{Commerce=0.950; Financial=0.371; Total=1.362; GMV=3.822; Acq=9.417}
)
$Scenarios=[ordered]@{
    A=@{Name='Marketplace compounds'; Prob=.50; Target5=75; Target10=125;
        Buyer=@(.112,.096,.081,.072,.070,.067,.058,.047,.033,.020);
        Frequency=@(.087,.068,.062,.057,.047,.047,.042,.030,.018,.010);
        Acquire=@(.253,.217,.183,.163,.143,.128,.110,.088,.063,.047);
        Wallet=@(.270,.227,.198,.173,.148,.135,.111,.091,.067,.048);
        Loan=@(.245,.200,.165,.145,.140,.134,.120,.098,.068,.050);
        FeeFade=.022; ShipPaidFade=.12; AdGain=.009; Retail10=.060; Yield10=.39; Loss10=.219;
        Funded10=.60; FundRate10=.093; Allowance10=.262; ParcelEfficiency=.16; OtherCostFade=.014;
        Tech10=.058; Marketing10=.111; Admin10=.031; DA10=.024; TechCapex10=.004; RMoat=$true}
    B=@{Name='Deposit-funded scale'; Prob=.20; Target5=89; Target10=158;
        Buyer=@(.118,.101,.088,.082,.077,.073,.064,.052,.035,.019);
        Frequency=@(.096,.080,.070,.064,.056,.053,.044,.032,.021,.010);
        Acquire=@(.260,.239,.211,.193,.173,.158,.132,.103,.073,.047);
        Wallet=@(.280,.261,.236,.216,.198,.178,.151,.121,.088,.049);
        Loan=@(.265,.250,.235,.218,.200,.184,.160,.129,.089,.052);
        FeeFade=.019; ShipPaidFade=.12; AdGain=.011; Retail10=.066; Yield10=.365; Loss10=.200;
        Funded10=.72; FundRate10=.072; Allowance10=.239; ParcelEfficiency=.19; OtherCostFade=.011;
        Tech10=.059; Marketing10=.109; Admin10=.034; DA10=.024; TechCapex10=.0045; RMoat=$true}
    C=@{Name='Marketplace fragments'; Prob=.15; Target5=63; Target10=87;
        Buyer=@(.105,.080,.052,.041,.038,.035,.029,.025,.020,.017);
        Frequency=@(.065,.049,.044,.024,.027,.025,.017,.015,.010,.008);
        Acquire=@(.236,.191,.155,.127,.112,.100,.085,.072,.058,.044);
        Wallet=@(.239,.202,.172,.146,.125,.111,.092,.078,.061,.046);
        Loan=@(.202,.149,.135,.109,.087,.077,.068,.061,.052,.044);
        FeeFade=.038; ShipPaidFade=.18; AdGain=.003; Retail10=.052; Yield10=.38; Loss10=.235;
        Funded10=.57; FundRate10=.100; Allowance10=.275; ParcelEfficiency=.09; OtherCostFade=.008;
        Tech10=.063; Marketing10=.113; Admin10=.036; DA10=.024; TechCapex10=.0035; RMoat=$false}
    D=@{Name='Credit retrenches'; Prob=.10; Target5=68; Target10=108;
        Buyer=@(.111,.090,.078,.069,.066,.064,.055,.045,.030,.020);
        Frequency=@(.081,.066,.061,.052,.044,.043,.040,.029,.018,.009);
        Acquire=@(.250,.218,.176,.157,.138,.124,.106,.087,.063,.047);
        Wallet=@(.250,.216,.176,.153,.133,.118,.105,.086,.064,.046);
        Loan=@(.125,-.070,-.175,.010,.100,.128,.128,.100,.072,.048);
        FeeFade=.024; ShipPaidFade=.13; AdGain=.008; Retail10=.060; Yield10=.325; Loss10=.168;
        Funded10=.48; FundRate10=.098; Allowance10=.205; ParcelEfficiency=.145; OtherCostFade=.013;
        Tech10=.060; Marketing10=.118; Admin10=.035; DA10=.024; TechCapex10=.004; RMoat=$false}
}
# Mexico's volume path versus a P2 peak of 1.0. The counterfactual is an industry path, not MELI revenue.
$CycleMarket=@(1,1,.92,.8355,.93,1.06,1.20,1.35,1.50,1.61)
$CycleCounterfactual=@(1,1,1.10,1.21,1.319,1.425,1.525,1.617,1.698,1.775)
$LossCycle=@(0,0,.024,.035,.012,0,0,0,0,0)
$FreightCycle=@(0,0,.035,.050,.022,0,0,0,0,0)
$TaxShield=@(.030,.030,.026,.020,.014,0,0,0,0,0)
$DExtraLoss=@(.016,.043,.055,.038,.023,.012,.006,0,0,0)
$Rate = $Inputs.Treasury + $Inputs.ERP
function Mix([decimal]$from,[decimal]$to,[decimal]$weight) { $from + ($to-$from)*$weight }
function Sum-Decimal($rows,[string]$property) {
    $sum=[decimal]0
    foreach ($row in $rows) { $sum += [decimal]$row.$property }
    $sum
}
function Check-Near([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([Math]::Abs($actual-$expected) -gt [decimal]0.00000001) {
        throw "$label is $actual, expected $expected"
    }
}
Check-Near (([decimal]1.10*[decimal]1.10)*100) 121 'Decimal compounding'
Check-Near (([decimal]100/[decimal]1.10)/[decimal]1.10) ([decimal]100/[decimal]1.21) 'Decimal discounting'

$Stock0=[ordered]@{
    Excess=$Inputs.EffectiveCashInventory-$Inputs.SPE-$Inputs.MinimumOperatingCash-$Inputs.LocalCashBuffer
    OpCash=$Inputs.MinimumOperatingCash+$Inputs.LocalCashBuffer
    SettlementAssets=[decimal]24.690; SettlementLiabs=[decimal]23.029
    TradeAssets=[decimal]3.109; TradeLiabs=[decimal]9.486-$Inputs.PastWithholdingCashExposure; LegacyLiabs=$Inputs.PastWithholdingCashExposure
    CreditAssets=[decimal]13.040; DedicatedDebt=[decimal]7.283
    FixedAssets=[decimal]3.181; LeaseAssets=[decimal]2.932; LeaseLiabs=[decimal]2.964
    DTA=[decimal]2.402; DTL=[decimal]0.385; Debt=[decimal]5.907; Equity=[decimal]8.200
}
function Get-Balance($s) {
    $assets=$s.Excess+$s.OpCash+$s.SettlementAssets+$s.TradeAssets+$s.CreditAssets+$s.FixedAssets+$s.LeaseAssets+$s.DTA
    $liabs=$s.SettlementLiabs+$s.TradeLiabs+$s.LegacyLiabs+$s.DedicatedDebt+$s.LeaseLiabs+$s.DTL+$s.Debt
    Check-Near $assets ($liabs+$s.Equity) 'Balance sheet'
    [pscustomobject]@{ Assets=$assets; Liabs=$liabs; Equity=$s.Equity
        IC=$assets-$s.Excess-($liabs-$s.Debt)
        WC=$s.OpCash+$s.SettlementAssets-$s.SettlementLiabs+$s.TradeAssets-$s.TradeLiabs
        Credit=$s.CreditAssets-$s.DedicatedDebt; Other=$s.LeaseAssets-$s.LeaseLiabs+$s.DTA-$s.DTL-$s.LegacyLiabs }
}
$Opening=Get-Balance $Stock0
Check-Near $Opening.Assets 57.254 'September assets'
Check-Near $Opening.Liabs 49.054 'September liabilities'
$Leverage = $Stock0.Debt/$Opening.IC
$LoanSept=[decimal]17.884
$LoanDec26=[decimal]20.0
$LoanJune26=[decimal]16.375
$ThirdQGMV=[decimal]22.818
$ThirdQAcquire=[decimal]68.279
$ThirdQFinanceMAU=[decimal]0.093
$ThirdQItems=[decimal]0.867
$ThirdQBuyer=[decimal]0.094
$ThirdQReportedRevenue=[decimal]10.75
$ThirdQStockDA=[decimal]0.306
$ThirdQReportedOperating=[decimal]0.676
$ThirdQGrossOtherCosts=[decimal]6.366
$ThirdQTech=[decimal]0.745
$ThirdQMarketing=[decimal]1.243
$ThirdQAdmin=[decimal]0.378
$ThirdQLoss=[decimal]1.342
# Form 10-Q Note 5. These anchors allocate consolidated cost drivers to reportable segments.
$ThirdQDirectCosts=[decimal[]]@(5.522,2.083,1.205,0.457)
$ThirdQUnallocated=[decimal]0.807
$CostPerShipmentQ3=[decimal]2.23
$ItemsPerShipmentQ3=[decimal]1.13
$GoodsCostRatioQ3=[decimal]0.86
$NetworkRateQ3=[decimal]0.0093
$CreditFundingRateQ3=[decimal]0.132
$OperatingCreditShareStart=[decimal]7.283/13.040
$AllowanceStart=1-([decimal]13.040/$LoanSept)
$CreditYieldQ3=[decimal]2.420/(($LoanJune26+$LoanSept)/2)*4
$CreditCostQ3=(($LoanJune26+$LoanSept)/2)*(1-$AllowanceStart)*$OperatingCreditShareStart*$CreditFundingRateQ3/4
$BaseOtherCost=($ThirdQGrossOtherCosts-[decimal]1.528*$GoodsCostRatioQ3-
    $ThirdQItems/$ItemsPerShipmentQ3*$CostPerShipmentQ3-$ThirdQAcquire*$NetworkRateQ3-$CreditCostQ3)/$ThirdQReportedRevenue
$UnallocatedShare=$ThirdQUnallocated/($BaseOtherCost*$ThirdQReportedRevenue+$ThirdQTech+$ThirdQMarketing+$ThirdQAdmin)
Check-Near ($ThirdQReportedRevenue-$ThirdQGrossOtherCosts-$ThirdQTech-$ThirdQMarketing-$ThirdQAdmin-$ThirdQLoss) $ThirdQReportedOperating 'Q3 EBIT'

function Get-Commerce($geo,[decimal]$gmv,[decimal]$ticket,[decimal]$perShipment,[decimal]$retailRatio,[decimal]$fee,[decimal]$shipping,[decimal]$ad,[decimal]$membership) {
    $items=$gmv/$ticket
    $parcels=$items/$perShipment
    $retail=$gmv*$retailRatio
    $commission=($gmv-$retail)*$fee
    $shippingRevenue=$parcels*$shipping
    $advertising=$gmv*$ad
    $membershipRevenue=$gmv*$membership
    [pscustomobject]@{ Geo=$geo; GMV=$gmv; Items=$items; Parcels=$parcels; Retail=$retail; FeeRevenue=$commission
        ShippingRevenue=$shippingRevenue; Ads=$advertising; Membership=$membershipRevenue
        Revenue=$retail+$commission+$shippingRevenue+$advertising+$membershipRevenue }
}
$Q4rows=@()
for ($i=0;$i -lt $Q3.Count;$i++) {
    $base=$Q3[$i]
    $gmv=$ThirdQGMV*[decimal]$base.GMVShare
    $acq=$ThirdQAcquire*[decimal]$base.PayShare
    $ticket=$ThirdQGMV/$ThirdQItems
    $retailRatio=[decimal]$base.Retail/$gmv
    $ad=[decimal]0.018
    $member=[decimal]0.004
    $shipping=[decimal]1.14
    $fee=([decimal]$base.CommerceService-$gmv*($ad+$member)-($gmv/$ticket/$ItemsPerShipmentQ3)*$shipping)/($gmv-[decimal]$base.Retail)
    $recreated=Get-Commerce $Geographies[$i] $gmv $ticket $ItemsPerShipmentQ3 $retailRatio $fee $shipping $ad $member
    Check-Near $recreated.Revenue ([decimal]$base.Retail+[decimal]$base.CommerceService) 'Q3 commerce revenue'
    $commerce=Get-Commerce $Geographies[$i] ($gmv*[decimal]$base.Q4GMV) ($ticket*[decimal]0.995) ([decimal]1.12) $retailRatio $fee $shipping ($ad+[decimal]0.0015) $member
    $Q4Acq=$acq*[decimal]$base.Q4Pay
    $Q4Wallet=$ThirdQFinanceMAU*[decimal]$base.PayShare*[decimal]1.08
    $acqYield=[decimal]$base.FService*[decimal]$base.AcquireMix/$acq
    $walletYield=[decimal]$base.FService*(1-[decimal]$base.AcquireMix)/($ThirdQFinanceMAU*[decimal]$base.PayShare)
    $creditYield=[decimal]$base.Credit/(($LoanJune26+$LoanSept)/2*[decimal]$base.GrossLoanShare)*4
    $Q4Credit=(($LoanDec26+$LoanSept)/2)*[decimal]$base.GrossLoanShare*$creditYield/4
    $Q4FService=$Q4Acq*$acqYield+$Q4Wallet*$walletYield
    $Q4Terminal=[decimal]$base.Terminal*[decimal]1.07
    $q3SegmentSales=$recreated.Revenue+[decimal]$base.FService+[decimal]$base.Credit+[decimal]$base.Terminal
    $q3TracedCosts=[decimal]$base.Retail*$GoodsCostRatioQ3+$recreated.Parcels*$CostPerShipmentQ3+
        $acq*$NetworkRateQ3+($CreditCostQ3+$ThirdQLoss)*[decimal]$base.GrossLoanShare
    $Q4rows += [pscustomobject]@{
        Geo=$Geographies[$i]; Commerce=$commerce; Acquire=$Q4Acq; Wallet=$Q4Wallet; Fee=$fee; ShipRate=$shipping
        AcqYield=$acqYield; WalletYield=$walletYield*4; CreditYield=$creditYield
        FService=$Q4FService; Credit=$Q4Credit; Terminal=$Q4Terminal
        Revenue=$commerce.Revenue+$Q4FService+$Q4Credit+$Q4Terminal
        AnnualGMV=[decimal]$NineMonth[$i].GMV+$commerce.GMV
        AnnualAcq=[decimal]$NineMonth[$i].Acq+$Q4Acq
        LocalCostWeight=($ThirdQDirectCosts[$i]-$q3TracedCosts)/$q3SegmentSales
    }
}
$Q4Revenue=Sum-Decimal $Q4rows Revenue
$Q4Commerce=Sum-Decimal ($Q4rows.Commerce) Revenue
$Q4Shipments=Sum-Decimal ($Q4rows.Commerce) Parcels
$Q4Goods=Sum-Decimal ($Q4rows.Commerce) Retail
$Q4FinancialService=Sum-Decimal $Q4rows FService
$Q4Acquire=Sum-Decimal $Q4rows Acquire
$Q4Operating=[decimal]0.072*$Q4Revenue
$Q4DA=[decimal]0.0275*$Q4Revenue
$Q4Capex=[decimal]0.047*$Q4Revenue
$FY26ProForma=[decimal]29.764+$Q4Revenue
$FY26MixedCommerce=[decimal]16.771+$Q4Commerce
$FY26Acq=[decimal]188.351+$Q4Acquire
$FY26Ship=[decimal]2.384/$ItemsPerShipmentQ3+$Q4Shipments
$FY26Goods=[decimal]4.10+$Q4Goods
$FY26NetLoans=$LoanDec26*(1-$AllowanceStart)
$OldQ4Seasonality=[decimal]8.759/[decimal]28.893

function Get-StockTargets($s,[decimal]$rev,[decimal]$commerce,[decimal]$acq,[decimal]$goods,[decimal]$wallet,[decimal]$loan,[decimal]$allowance,[decimal]$funded,[decimal]$creditScale) {
    $acqScale=$acq/$FY26Acq
    $goodsScale=$goods/$FY26Goods
    $operatingSalesScale=($commerce*[decimal]0.68+$rev*[decimal]0.32)/($FY26MixedCommerce*[decimal]0.68+$FY26ProForma*[decimal]0.32)
    $walletScale=$wallet/(Sum-Decimal $Q4rows Wallet)
    $s.OpCash=$Stock0.OpCash*$rev/$FY26ProForma
    $s.SettlementAssets=[decimal]9.2*$acqScale+([decimal]14.559+[decimal]0.705+[decimal]0.226)*$walletScale
    $s.SettlementLiabs=[decimal]5.629*$acqScale+[decimal]17.4*$walletScale
    $s.TradeAssets=[decimal]1.028*$goodsScale+[decimal]2.081*$operatingSalesScale
    $s.TradeLiabs=$Stock0.TradeLiabs*$operatingSalesScale
    $s.CreditAssets=$loan*(1-$allowance)
    $s.DedicatedDebt=$s.CreditAssets*$funded
    $s.LeaseAssets=$Stock0.LeaseAssets*$creditScale
    $s.LeaseLiabs=$Stock0.LeaseLiabs*$creditScale
}
function Copy-Stock($stock) {
    $copy=[ordered]@{}
    foreach ($key in $stock.Keys) { $copy[$key]=$stock[$key] }
    $copy
}
# Back out the Q3 run rate from year-end seasonality for cash/lease/trade changes in the short stub.
$DecemberStock=Copy-Stock $Stock0
Get-StockTargets $DecemberStock $FY26ProForma $FY26MixedCommerce $FY26Acq $FY26Goods (Sum-Decimal $Q4rows Wallet) $LoanDec26 $AllowanceStart $OperatingCreditShareStart ([decimal]1.095)
$DecemberStock.TradeLiabs += [decimal]0.12
$DecemberStock.TradeAssets += [decimal]0.15
$DecemberStock.FixedAssets += $Q4Capex-$Q4DA
$ValStock=Copy-Stock $Stock0
foreach ($key in @('OpCash','SettlementAssets','SettlementLiabs','TradeAssets','TradeLiabs','CreditAssets','DedicatedDebt','LeaseAssets','LeaseLiabs','FixedAssets')) {
    $ValStock[$key]=Mix $Stock0[$key] $DecemberStock[$key] $Inputs.StubFraction
}
$StubInvestment=($ValStock.OpCash-$Stock0.OpCash)+($ValStock.SettlementAssets-$Stock0.SettlementAssets)-($ValStock.SettlementLiabs-$Stock0.SettlementLiabs)+
    ($ValStock.TradeAssets-$Stock0.TradeAssets)-($ValStock.TradeLiabs-$Stock0.TradeLiabs)+($ValStock.CreditAssets-$Stock0.CreditAssets)-($ValStock.DedicatedDebt-$Stock0.DedicatedDebt)+
    ($ValStock.FixedAssets-$Stock0.FixedAssets)+($ValStock.LeaseAssets-$Stock0.LeaseAssets)-($ValStock.LeaseLiabs-$Stock0.LeaseLiabs)
$StubNI=($Q4Operating-$Stock0.Debt*$Inputs.OpeningFinanceRate/4-[decimal]0.002*$Q4Revenue)*(1-[decimal]0.29)*$Inputs.StubFraction
$StubBorrow=$StubInvestment*$Leverage
$StubCash=$StubNI-$StubInvestment+$StubBorrow
$ValStock.Debt+=$StubBorrow
$ValStock.Excess+=$StubCash
$ValStock.Equity+=$StubNI
$ValBalance=Get-Balance $ValStock

function Get-Forecast([string]$id,[decimal]$rate,[string]$mode,$config) {
    $c=$Scenarios[$id]
    $initial=Copy-Stock $ValStock
    $excess=$initial.Excess
    $initial.Excess=[decimal]0
    $initial.Equity-=$excess
    $openingOperating=$initial
    $openingBalance=Get-Balance $openingOperating
    $incomeSchedule=@()
    $weights=@(.06,.13,.25,.38,.52,.64,.76,.86,.94,1)
    $calendarGMV=[decimal[]]@($Q4rows[0].AnnualGMV,$Q4rows[1].AnnualGMV,$Q4rows[2].AnnualGMV,$Q4rows[3].AnnualGMV)
    $calendarAcquire=[decimal[]]@($Q4rows[0].AnnualAcq,$Q4rows[1].AnnualAcq,$Q4rows[2].AnnualAcq,$Q4rows[3].AnnualAcq)
    $calendarWallet=[decimal[]]@($Q4rows[0].Wallet,$Q4rows[1].Wallet,$Q4rows[2].Wallet,$Q4rows[3].Wallet)
    $buyers=[decimal[]]@()
    $baseTickets=[decimal[]]@()
    $perBuyer=[decimal[]]@()
    for ($i=0;$i -lt 4;$i++) {
        $buyers+=([decimal]0.150*[decimal]$Q3[$i].GMVShare)
        $baseTickets+=($ThirdQGMV/$ThirdQItems)
        $perBuyer+=($calendarGMV[$i]/$baseTickets[$i]/$buyers[$i])
    }
    $openingGross=Mix $LoanSept $LoanDec26 $Inputs.StubFraction
    $prevCalendarGross=$LoanDec26
    $prevCommerce=$FY26MixedCommerce
    $lastFeeRatios=$null
    $discount=[decimal]1
    $present=[decimal]0
    $prevRevenue=$FY26ProForma
    
    for ($y=0;$y -lt 10;$y++) {
        $period=$y+1
        $w=[decimal]$weights[$y]
        $earlyRemaining=1-$Inputs.StubFraction
        $actualCycle=[decimal]$CycleMarket[$y]/[decimal]$CycleCounterfactual[$y]
        $prevCycle=if ($y -eq 0) {[decimal]1} else {[decimal]$CycleMarket[$y-1]/[decimal]$CycleCounterfactual[$y-1]}
        $growthForTest=Mix $config.GrowthMultiplier 1 $w
        $volumeFactor=(1+([decimal]$c.Loan[$y]*$growthForTest))
        $calendarGross=$prevCalendarGross*$volumeFactor
        $closingGross=$calendarGross-($calendarGross-$prevCalendarGross)*$earlyRemaining/4
        $averageGross=($openingGross+$closingGross)/2
        $geoRows=@()
        $goods=[decimal]0; $commerce=[decimal]0; $feeRevenue=[decimal]0; $shippingRevenue=[decimal]0
        $ads=[decimal]0; $membership=[decimal]0; $walletRevenue=[decimal]0; $acqRevenue=[decimal]0
        $deviceRevenue=[decimal]0; $grossFundingCost=[decimal]0; $creditRevenue=[decimal]0
        $gmvTotal=[decimal]0; $acqTotal=[decimal]0; $walletTotal=[decimal]0; $parcels=[decimal]0
        $trialBalanceAllowance=Mix $AllowanceStart $c.Allowance10 $w
        $fundingRatio=Mix $OperatingCreditShareStart ([decimal]$c.Funded10+$config.DedicatedFundingShift) $w
        $fundRate=Mix $CreditFundingRateQ3 $c.FundRate10 $w
        for ($i=0;$i -lt 4;$i++) {
            $b=$Q3[$i]
            $q4=$Q4rows[$i]
            $geoScale=Mix $b.CountryGrowth 1 $w
            $buyers[$i]*=(1+[decimal]$c.Buyer[$y]*$geoScale*$growthForTest)
            $perBuyer[$i]*=(1+[decimal]$c.Frequency[$y]*$geoScale*$growthForTest)
            $baseTickets[$i]*=(1+[decimal]$b.TicketGrowth)
            $newGMV=$buyers[$i]*$perBuyer[$i]*$baseTickets[$i]
            $newAcquire=$calendarAcquire[$i]*(1+[decimal]$c.Acquire[$y]*$geoScale*$growthForTest)
            $newWallet=$calendarWallet[$i]*(1+[decimal]$c.Wallet[$y]*$geoScale*$growthForTest)
            if ($i -eq 1) {
                $newGMV*=$actualCycle
                $newAcquire*=Mix 1 ($actualCycle/$prevCycle) ([decimal]0.45)
                $newWallet*=Mix 1 ($actualCycle/$prevCycle) ([decimal]0.15)
            }
            $season=($q4.Revenue/([decimal]$NineMonth[$i].Total+$q4.Revenue)+$OldQ4Seasonality)/2
            $bridge=$earlyRemaining*$season
            $periodGMV=Mix $newGMV $calendarGMV[$i] $bridge
            $periodAcquire=Mix $newAcquire $calendarAcquire[$i] $bridge
            if ($period -eq 1) {
                $periodGMV = $newGMV*(1-$bridge)+$q4.Commerce.GMV*$earlyRemaining
                $periodAcquire = $newAcquire*(1-$bridge)+$q4.Acquire*$earlyRemaining
            }
            $periodWallet=Mix $newWallet $calendarWallet[$i] ([decimal]0.15)
            $feeRate=$q4.Fee-([decimal]$c.FeeFade-$config.MonetizationShift)*$w
            $shippingRate=$q4.ShipRate*(1-[decimal]$c.ShipPaidFade*$w)
            $adRate=([decimal]0.0195+[decimal]$c.AdGain*$w)*(Mix 1 $config.AdsMultiplier $w)
            $mixRetail=Mix ([decimal]$b.Retail/($ThirdQGMV*[decimal]$b.GMVShare)) $c.Retail10 $w
            $shipmentPack=Mix ([decimal]1.12) ([decimal]1.20) $w
            $orders=Get-Commerce $q4.Geo $periodGMV $baseTickets[$i] $shipmentPack $mixRetail $feeRate $shippingRate $adRate ([decimal]0.004)
            $yieldMX=if ($i -eq 1) {1-[decimal]0.072*$w} else {[decimal]1}
            $payYield=$q4.AcqYield*(1-[decimal]0.115*$w)*$yieldMX
            $walletYield=$q4.WalletYield*(Mix 1 ($(if($id -eq 'B'){[decimal]1.05}else{[decimal]0.91})) $w)
            $lendYield=Mix $q4.CreditYield ([decimal]$c.Yield10*$q4.CreditYield/$CreditYieldQ3) $w
            $lending=$averageGross*[decimal]$b.GrossLoanShare*$lendYield
            $terminal=[decimal]$b.Terminal*4*($periodAcquire/($ThirdQAcquire*[decimal]$b.PayShare*4))
            $mRevenue=$periodAcquire*$payYield
            $wRevenue=$periodWallet*$walletYield
            $nonCredit=$mRevenue+$wRevenue+$terminal
            $geoRows += [pscustomobject]@{ Geo=$q4.Geo; Commerce=$orders.Revenue; Fintech=$nonCredit+$lending
                Revenue=$orders.Revenue+$nonCredit+$lending; GMV=$periodGMV; Acquire=$periodAcquire; Wallet=$periodWallet
                Retail=$orders.Retail; Credit=$lending; Parcels=$orders.Parcels
                GrossLoanShare=[decimal]$b.GrossLoanShare; LocalCostBase=($orders.Revenue+$nonCredit+$lending)*$q4.LocalCostWeight
                DirectCosts=[decimal]0; Contribution=[decimal]0 }
            $commerce+=$orders.Revenue; $goods+=$orders.Retail; $feeRevenue+=$orders.FeeRevenue
            $shippingRevenue+=$orders.ShippingRevenue; $ads+=$orders.Ads; $membership+=$orders.Membership
            $walletRevenue+=$wRevenue; $acqRevenue+=$mRevenue; $deviceRevenue+=$terminal; $creditRevenue+=$lending
            $gmvTotal+=$periodGMV; $acqTotal+=$periodAcquire; $walletTotal+=$periodWallet; $parcels+=$orders.Parcels
            $calendarGMV[$i]=$newGMV; $calendarAcquire[$i]=$newAcquire; $calendarWallet[$i]=$newWallet
        }
        $fintech=$acqRevenue+$walletRevenue+$deviceRevenue+$creditRevenue
        $rev=$commerce+$fintech
        $shrinkLearning=([decimal]1-[decimal]$c.ParcelEfficiency*$w+$config.ParcelShift*$w+[decimal]$FreightCycle[$y])
        $shippingCosts=$parcels*$CostPerShipmentQ3*$shrinkLearning
        $cogs=$goods*(Mix $GoodsCostRatioQ3 ([decimal]0.855) $w)
        $processingTarget=if($id -eq 'D'){[decimal]0.0086}else{[decimal]0.0079}
        $processing=$acqTotal*(Mix $NetworkRateQ3 $processingTarget $w)
        $otherCosts=$rev*($BaseOtherCost-([decimal]$c.OtherCostFade-$config.PlatformCostShift)*$w)
        $tech=$rev*(Mix ($ThirdQTech/$ThirdQReportedRevenue) $c.Tech10 $w)
        $marketing=$rev*(Mix ($ThirdQMarketing/$ThirdQReportedRevenue) $c.Marketing10 $w)
        $admin=$rev*(Mix ($ThirdQAdmin/$ThirdQReportedRevenue) $c.Admin10 $w)
        $fundingCost=$averageGross*(1-$trialBalanceAllowance)*$fundingRatio*$fundRate
        $lossRate=Mix ([decimal]0.323) $c.Loss10 $w
        $lossRate+=[decimal]$LossCycle[$y]+$config.CreditEconomicsShift*$w
        if ($id -eq 'D') { $lossRate+=[decimal]$DExtraLoss[$y] }
        $creditLoss=$averageGross*$lossRate
        $ebit=$rev-$shippingCosts-$cogs-$processing-$otherCosts-$fundingCost-$creditLoss-$tech-$marketing-$admin
        $da=$rev*(Mix ([decimal]0.0275) $c.DA10 $w)
        $capex=$da+$rev*[decimal]$c.TechCapex10+[Math]::Max([decimal]0,($commerce-$prevCommerce))*$config.CapexGrowthCoefficient
        $s=Copy-Stock $openingOperating
        Get-StockTargets $s $rev $commerce $acqTotal $goods $walletTotal $closingGross $trialBalanceAllowance $fundingRatio ($parcels/$FY26Ship)
        $s.FixedAssets+=$capex-$da
        $s.DTA-=[decimal]$TaxShield[$y]
        $s.Excess=0
        $beforeWC=$openingBalance.WC
        $currentWC=$s.OpCash+$s.SettlementAssets-$s.SettlementLiabs+$s.TradeAssets-$s.TradeLiabs
        if ($period -eq $Inputs.PreFadeYear) {
            $lastFeeRatios=@{Margin=$ebit/$rev; DA=$da/$rev; Capex=$capex/$rev;
                OpCash=$s.OpCash/$rev; SettlementAssets=$s.SettlementAssets/$rev; SettlementLiabs=$s.SettlementLiabs/$rev
                TradeAssets=$s.TradeAssets/$rev; TradeLiabs=$s.TradeLiabs/$rev}
        }
        if ($mode -eq 'Frozen' -and $period -gt $Inputs.PreFadeYear) {
            $ebit=$rev*$lastFeeRatios.Margin
            $da=$rev*$lastFeeRatios.DA
            $capex=$rev*$lastFeeRatios.Capex
            $s.FixedAssets=$openingOperating.FixedAssets+$capex-$da
            foreach ($key in @('OpCash','SettlementAssets','SettlementLiabs','TradeAssets','TradeLiabs')) {
                $s[$key]=$lastFeeRatios[$key]*$rev
            }
            $currentWC=$s.OpCash+$s.SettlementAssets-$s.SettlementLiabs+$s.TradeAssets-$s.TradeLiabs
        }
        $remainingCostPool=$rev-$ebit-$shippingCosts-$cogs-$processing-$fundingCost-$creditLoss
        $unallocatedCost=$remainingCostPool*$UnallocatedShare
        $localCostBase=Sum-Decimal $geoRows LocalCostBase
        foreach ($geo in $geoRows) {
            $geo.DirectCosts=$shippingCosts*($geo.Parcels/$parcels)+$cogs*($geo.Retail/$goods)+
                $processing*($geo.Acquire/$acqTotal)+($fundingCost+$creditLoss)*$geo.GrossLoanShare+
                ($remainingCostPool-$unallocatedCost)*($geo.LocalCostBase/$localCostBase)
            $geo.Contribution=$geo.Revenue-$geo.DirectCosts
        }
        Check-Near ((Sum-Decimal $geoRows Contribution)-$unallocatedCost) $ebit 'Segment contribution'
        $workingInvestment=$currentWC-$beforeWC
        $creditInvestment=$s.CreditAssets-$s.DedicatedDebt-$openingBalance.Credit
        $otherInvestment=$s.LeaseAssets-$s.LeaseLiabs+$s.DTA-$s.DTL-$s.LegacyLiabs-$openingBalance.Other
        $netInvestment=$capex-$da+$workingInvestment+$creditInvestment+$otherInvestment
        $borrow=[decimal]0
        if ($mode -ne 'NoBorrowing') { $borrow=[Math]::Max(-$openingOperating.Debt,$Leverage*$netInvestment) }
        $s.Debt+=$borrow
        $financeRate=Mix $config.OpeningFinanceRate $config.EndingFinanceRate $w
        $interest=$openingOperating.Debt*$financeRate
        $fx=$rev*(Mix ([decimal]0.0040) ([decimal]0.0025) $w)
        $cashTax=Mix ([decimal]0.305) $config.MidcycleCashTax $w
        $ebt=$ebit-$interest-$fx
        $tax=[Math]::Max([decimal]0,$ebt*$cashTax)
        $netIncome=$ebt-$tax
        $contingency=if($period -eq 2){$config.PastWithholdingCashExposure}else{[decimal]0}
        $owner=$netIncome-$netInvestment+$borrow-$contingency
        # Existing provisions offset the cash tax-claim payment. No second charge to normalized income.
        $s.LegacyLiabs-=$contingency
        $s.Equity+=$netIncome-$owner
        $balance=Get-Balance $s
        Check-Near ($balance.IC-$openingBalance.IC) ($netInvestment+$contingency) 'Operating capital change'
        $discount/=(1+$rate)
        $present+=$owner*$discount
        $incomeSchedule += [pscustomobject]@{
            Period=$period; End=$Inputs.ValuationDate.AddYears($period).ToString('yyyy-MM-dd'); Revenue=$rev; Geo=$geoRows
            Growth=$rev/$prevRevenue-1; Commerce=$commerce; Fintech=$fintech; GMV=$gmvTotal; Acquire=$acqTotal; Parcels=$parcels
            GrossLoan=$closingGross; AvgGrossLoan=$averageGross; Credit=$creditRevenue
            MerchantFees=$feeRevenue; ShippingRevenue=$shippingRevenue; Retail=$goods; Ads=$ads; Membership=$membership
            AcquiringRevenue=$acqRevenue; WalletRevenue=$walletRevenue; DeviceRevenue=$deviceRevenue
            GoodsCost=$cogs; ShippingCost=$shippingCosts; Processing=$processing; OtherCOGS=$otherCosts; Funding=$fundingCost
            CreditLoss=$creditLoss; Tech=$tech; Marketing=$marketing; Admin=$admin; EBIT=$ebit; Margin=$ebit/$rev
            UnallocatedCost=$unallocatedCost
            DandA=$da; Capex=$capex; WorkingInvestment=$workingInvestment; CreditInvestment=$creditInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; NetBorrowing=$borrow; Interest=$interest; FX=$fx; Tax=$tax
            TaxRate=$cashTax; NI=$netIncome; Claims=$contingency; OwnerCF=$owner; PV=$owner*$discount
            Stock=$s; Balance=$balance; FinanceRate=$financeRate; NIMAL=($creditRevenue-$fundingCost-$creditLoss)/$averageGross
        }
        $openingOperating=$s; $openingBalance=$balance; $openingGross=$closingGross; $prevCalendarGross=$calendarGross
        $prevCommerce=$commerce; $prevRevenue=$rev
    }
    $final=$incomeSchedule[-1]
    $return=if($c.RMoat){[Math]::Max($rate,$config.DurableR)}else{$rate}
    $nextRevenue=$final.Revenue*(1+$config.G)
    $nextEBIT=$nextRevenue*$final.Margin
    $nopat=$nextEBIT*(1-$final.TaxRate)
    $nextNI=($nextEBIT-$openingOperating.Debt*$final.FinanceRate-$final.FX*(1+$config.G))*(1-$final.TaxRate)
    $terminalInvestment=$nopat*$config.G/$return
    $terminalBorrow=if($mode -eq 'NoBorrowing'){[decimal]0}else{$Leverage*$terminalInvestment}
    $terminalOwner=$nextNI-$terminalInvestment+$terminalBorrow
    $terminalValue=$terminalOwner/($rate-$config.G)
    $raw=($present+$terminalValue*$discount+$excess)/$Inputs.Shares
    [pscustomobject]@{
        ID=$id; Name=$c.Name; Probability=[decimal]$c.Prob; Rows=$incomeSchedule; Excess=$excess; ExplicitPV=$present
        TerminalPV=$terminalValue*$discount; TerminalValue=$terminalValue; TerminalNI=$nextNI; TerminalRevenue=$nextRevenue
        TerminalEBIT=$nextEBIT; TerminalNOPAT=$nopat; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalOwner=$terminalOwner; R=$return; Reinvestment=$config.G/$return; Raw=$raw; Value=[Math]::Max([decimal]0,$raw)
        Target5=$c.Target5; Target10=$c.Target10
    }
}
function Get-Recovery([decimal]$rate) {
    $receipts=$RecoveryInputs.CashAndInvestments*$RecoveryInputs.CashRealization+
        $RecoveryInputs.CardAndTradeReceivables*$RecoveryInputs.ReceivableRealization+
        $RecoveryInputs.NetLoans*$RecoveryInputs.LoanRealization+$RecoveryInputs.Inventory*$RecoveryInputs.InventoryRealization+
        $RecoveryInputs.FixedAndOtherAssets*$RecoveryInputs.OtherAssetsRealization+$RecoveryInputs.ContinuingFranchiseProceeds
    $claims=$RecoveryInputs.Liabilities-$RecoveryInputs.OperatingLeaseClaimsAtFace+
        $RecoveryInputs.ReplacementLeaseRejectionClaim+$RecoveryInputs.AdministrativeCosts
    $discount=[decimal]1
    for ($period=1;$period -le 3;$period++) { $discount/=(1+$rate) }
    [pscustomobject]@{ID='E'; Name='Funding crisis'; Probability=[decimal]0.05; Receipts=$receipts; Claims=$claims;
        Raw=($receipts-$claims)*$discount/$Inputs.Shares; Value=[Math]::Max([decimal]0,($receipts-$claims)*$discount/$Inputs.Shares)}
}
function Get-Results([decimal]$rate,[string]$mode,$config) {
    $items=@(foreach($id in $Scenarios.Keys) { Get-Forecast $id $rate $mode $config })
    $items+=Get-Recovery $rate
    $weighted=[decimal]0; $prob=[decimal]0
    foreach($item in $items) { $weighted+=$item.Probability*$item.Value; $prob+=$item.Probability }
    Check-Near $prob 1 'Total probability'
    [pscustomobject]@{Cases=$items; Weighted=$weighted}
}

$Ranges=[ordered]@{
    MonetizationShift=@(-.018,.020)
    ParcelShift=@(-.15,.16)
    PlatformCostShift=@(-.023,.020)
    CreditEconomicsShift=@(-.035,.042)
    G=@(.0275,.040)
    DurableR=@(.0946,.15)
    DedicatedFundingShift=@(-.09,.10)
    CapexGrowthCoefficient=@(.065,.175)
    GrowthMultiplier=@(.86,1.10)
    MidcycleCashTax=@(.27,.34)
    EndingFinanceRate=@(.049,.078)
    AdsMultiplier=@(.77,1.24)
}
$Base=Get-Results $Rate 'Base' $Inputs
$historical=@(
    @{Year=2024; Debt=5.715; Pool=3.190; Equity=4.351; Excess=2.303; EBIT=2.631; Tax=.214},
    @{Year=2025; Debt=9.193; Pool=5.134; Equity=6.748; Excess=4.410; EBIT=3.201; Tax=.297},
    @{Year=2026; Debt=13.190; Pool=7.283; Equity=8.200; Excess=5.500; EBIT=2.859; Tax=.285}
)
foreach($record in $historical) {
    $record.IC=[decimal]$record.Debt-[decimal]$record.Pool+[decimal]$record.Equity-[decimal]$record.Excess
}
$histROIC25=[decimal]$historical[1].EBIT*(1-[decimal]$historical[1].Tax)/(([decimal]$historical[0].IC+[decimal]$historical[1].IC)/2)
$histRunReturn=[decimal]$historical[2].EBIT*(1-[decimal]$historical[2].Tax)/[decimal]$historical[2].IC
# Compact verified report tables and full-precision CSV schedules on demand.
function Show-Table($headers,$records) {
    '| '+($headers -join ' | ')+' |'
    '| '+(($headers | ForEach-Object {'---'}) -join ' | ')+' |'
    foreach($row in $records) { '| '+(($row | ForEach-Object {if($_ -is [decimal]){ $_.ToString('0.00')}else{$_}}) -join ' | ')+' |' }
}
function Get-ScheduleCSV($item) {
    foreach($t in $item.Rows) {
        $flat=[ordered]@{ID=$item.ID}
        foreach($p in $t.PSObject.Properties) {
            if($p.Name -notin @('Geo','Stock','Balance')){ $flat[$p.Name]=$p.Value }
        }
        foreach($geo in $t.Geo) {
            foreach($p in $geo.PSObject.Properties) { if($p.Name -ne 'Geo'){ $flat[$geo.Geo+$p.Name]=$p.Value } }
        }
        foreach($key in $t.Stock.Keys){$flat['Close'+$key]=$t.Stock[$key]}
        foreach($p in $t.Balance.PSObject.Properties){$flat['Balance'+$p.Name]=$p.Value}
        [pscustomobject]$flat
    }
}
if($Report -in @('Base','All')) {
    "r=$Rate L=$Leverage SeptExcess=$($Stock0.Excess) StubInvestment=$StubInvestment StubNI=$StubNI StubBorrow=$StubBorrow StubCash=$StubCash ValExcess=$($ValStock.Excess) ValDebt=$($ValStock.Debt) ValIC=$($ValBalance.IC)"
    "Q4Rev=$Q4Revenue Q4Commerce=$Q4Commerce Q4EBIT=$Q4Operating Q4DA=$Q4DA Q4Capex=$Q4Capex FY26=$FY26ProForma Q3OtherCOGS=$BaseOtherCost FY25ROIC=$histROIC25 TTMonEndIC=$histRunReturn"
    foreach($item in $Base.Cases) {
        if($item.ID -eq 'E'){
            "E Receipts=$($item.Receipts) Claims=$($item.Claims) Raw=$($item.Raw) Value=$($item.Value)"
            continue
        }
        "$($item.ID): PV=$($item.ExplicitPV) PVTV=$($item.TerminalPV) TV=$($item.TerminalValue) RevenueT=$($item.TerminalRevenue) EBITT=$($item.TerminalEBIT) NOPATT=$($item.TerminalNOPAT) NIT=$($item.TerminalNI) NetInvestmentT=$($item.TerminalInvestment) BorrowT=$($item.TerminalBorrow) OwnerT=$($item.TerminalOwner) R=$($item.R) Reinvest=$($item.Reinvestment) Raw=$($item.Raw) Value=$($item.Value)"
        $rows=@(foreach($t in $item.Rows) {
            ,@($t.Period,$t.Geo[0].Revenue,$t.Geo[1].Revenue,$t.Geo[2].Revenue,$t.Geo[3].Revenue,$t.Commerce,$t.Fintech,$t.Revenue,(100*$t.Growth),$t.EBIT,(100*$t.Margin),$t.NI)
        })
        Show-Table @('P','BR','MX','AR','Other','Commerce','Fintech','Sales','Growth %','EBIT','Margin %','NI') $rows
        $rows=@(foreach($t in $item.Rows) {
            ,@($t.Period,$t.DandA,$t.Capex,$t.WorkingInvestment,$t.CreditInvestment,$t.OtherInvestment,$t.NetBorrowing,$t.OwnerCF,$t.Balance.Assets,$t.Balance.Liabs,$t.Stock.Equity,$t.Stock.Debt,$t.Balance.IC)
        })
        Show-Table @('P','D&A','Capex','WC inv','Credit inv','Other inv','Borrow','Owner CF','Assets','Liabs','Equity','Fin debt','IC') $rows
        $rows=@(foreach($t in $item.Rows | Where-Object {$_.Period -in 1,3,5,10}) {
            ,@($t.Period,$t.GMV,$t.Acquire,$t.GrossLoan,$t.MerchantFees,$t.Ads,$t.ShippingRevenue,$t.ShippingCost,$t.GoodsCost,$t.Processing,$t.Funding,$t.CreditLoss,$t.OtherCOGS,$t.Tech,$t.Marketing,$t.Admin,$t.Interest,$t.Tax)
        })
        Show-Table @('P','GMV','TPV-A','Loans','Commissions','Ads','Ship revenue','Ship costs','Goods cost','Processing','Loan funding','Loss','Other COS','Tech','Mktg','G&A','Interest','Tax') $rows
        $rows=@(foreach($t in $item.Rows | Where-Object {$_.Period -in 1,5,10}) {
            ,@($t.Period,$t.Geo[0].Contribution,$t.Geo[1].Contribution,$t.Geo[2].Contribution,$t.Geo[3].Contribution,$t.UnallocatedCost,$t.EBIT)
        })
        Show-Table @('P','BR contribution','MX contribution','AR contribution','Other contribution','Unallocated cost','EBIT') $rows
        if($Export){ Get-ScheduleCSV $item | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-$($item.ID)-schedule.csv") }
    }
    "Weighted=$($Base.Weighted)"
}
if($Report -in @('Sensitivities','All')){
    $minus=Get-Results ($Rate - [decimal]0.01) 'Base' $Inputs
    $plus=Get-Results ($Rate + [decimal]0.01) 'Base' $Inputs
    $noBorrow=Get-Results $Rate 'NoBorrowing' $Inputs
    $frozen=Get-Results $Rate 'Frozen' $Inputs
    $rows=@(for($i=0;$i -lt $Base.Cases.Count;$i++){
        ,@($Base.Cases[$i].ID,$Base.Cases[$i].Value,$minus.Cases[$i].Value,$plus.Cases[$i].Value,$noBorrow.Cases[$i].Value,$frozen.Cases[$i].Value)
    })
    $rows+=,@('Weighted',$Base.Weighted,$minus.Weighted,$plus.Weighted,$noBorrow.Weighted,$frozen.Weighted)
    Show-Table @('ID','Base','Minus 100bp','Plus 100bp','No borrowing','Frozen ratios') $rows
}
if($Report -in @('Evidence','All')) {
    $evidence=foreach($driver in $Ranges.Keys) {
        $low=Copy-Stock $Inputs
        $high=Copy-Stock $Inputs
        $low[$driver]=[decimal]$Ranges[$driver][0]
        $high[$driver]=[decimal]$Ranges[$driver][1]
        $lowResult=Get-Results $Rate 'Base' $low
        $highResult=Get-Results $Rate 'Base' $high
        [pscustomobject]@{Driver=$driver; Base=$Inputs[$driver]; Lower=$low[$driver]; Upper=$high[$driver];
            ValueLow=$lowResult.Weighted; ValueHigh=$highResult.Weighted; Span=[Math]::Abs($highResult.Weighted-$lowResult.Weighted)}
    }
    $ranked=@( $evidence | Sort-Object Span -Descending )
    $ranked | Format-Table -AutoSize
    if($Export){ $ranked | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-rank.csv') }
}



