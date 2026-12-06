$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# BBWI, 2026-11-30, USD millions. Treasury and Damodaran rates.
$valuationDate=[datetime]'2026-11-30'
$treasury=[decimal]0.0493
$premium=[decimal]0.0441
$r=$treasury+$premium
$shares=[decimal]198.824759
$tax=[decimal]0.255
$stubTax=[decimal]0.257
$minCash=[decimal]250
$cashRate=[decimal]0.035
$foreignCash=[decimal]141
$eastonBook=[decimal]81
$eastonNet=[decimal]65
$leaseDebt=[decimal]20
$leaseCurrent=[decimal]12
$leaseCoupon=[decimal]0.07
$leaseRefi=[datetime]'2028-11-30'
$dividend=[decimal]0.20*[decimal]197.824759
$novBuybacks=[decimal]20
$sbcRate=[decimal]0.004
$novShare=[decimal]0.34
$novDays=[decimal]30/[decimal]91
$novMoves=@(6,-150,0,-115,12)
$creditMultiple=[decimal]2.8
$preFade=5
$oct=@{
    Cash=318; AR=177; Inventory=1281; OtherCurrent=139; AP=916; Accrued=601
    PPE=1103; ROU=996; Intangibles=793; DTA=108; OtherLong=93
    OpLease=1112; DTL=118; OtherLongLiability=84; NCI=2
    BookDebt=3367; Equity=-1109
}
$bonds=@(
    @{Amount=444; Coupon=0.05250; Due=[datetime]'2028-02-01'}
    @{Amount=232; Coupon=0.07500; Due=[datetime]'2029-06-01'}
    @{Amount=844; Coupon=0.06625; Due=[datetime]'2030-10-01'}
    @{Amount=284; Coupon=0.06950; Due=[datetime]'2033-03-01'}
    @{Amount=802; Coupon=0.06875; Due=[datetime]'2035-11-01'}
    @{Amount=575; Coupon=0.06750; Due=[datetime]'2036-07-01'}
    @{Amount=201; Coupon=0.07600; Due=[datetime]'2037-07-01'}
)
$history=@(
    @{Name='FY2023'; EBIT=1285; Pretax=1021; Provision=143; CashTax=231; Cash=1084; Debt=4388; Equity=-1626; Easton=0}
    @{Name='FY2024'; EBIT=1266; Pretax=1028; Provision=230; CashTax=351; Cash=674; Debt=3884; Equity=-1383; Easton=96}
    @{Name='FY2025'; EBIT=1156; Pretax=882; Provision=233; CashTax=223; Cash=953; Debt=3892; Equity=-1279; Easton=81}
)
$q4Prior=@(2053,580,91)
$q4Growth=[decimal]-0.0375
$q4DirectGrowth=[decimal]0.02
$q4PartnerGrowth=[decimal]0.15
$q4Costs=@(0.426,0.150,0.157,0.040,0.053)
$q4Capex=[decimal]60
$q4DA=[decimal]61
$ytdChannels=@(3363,827,279)
# Tariff refund removed from filed adjusted merchandise costs. Other adjustments as filed.
$ytdCosts=@(1769,857,832,206,388)
$ytdSales=[decimal]4469
$historicalStores=[decimal]5416
$ownedAR=[decimal]0.014
$partnerAR=[decimal]0.18
$otherCurrentRate=[decimal]0.0193
$leaseResponse=[decimal]0.60
$discountStep=[decimal]0.01

# Channel growth arrays contain the FY2027 portion of P1 and P2 through P10.
# Costs: merchandise, buying/occupancy, selling, marketing, G&A.
# P1 stub: COGS ratio, occupancy multiplier, selling variable weight, selling fixed multiplier,
# marketing ratio, G&A multiplier. Working capital: inventory/sales, AP/inventory, accruals/sales.
$cases=[ordered]@{
    A=@{
        Name='Owned Retail Renewal'; P=0.35; G=0.020; R=0.18; Refi=0.0675
        Store=@(0.005,0.025,0.035,0.035,0.030,0.0275,0.025,0.0235,0.0215,0.020)
        Direct=@(0.040,0.045,0.048,0.045,0.040,0.035,0.030,0.0275,0.023,0.020)
        Partner=@(0.14,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.0275)
        Stub=@(0.394,1.020,0.60,1.010,0.0465,0.980); NovPenalty=0
        Cost2=@(0.397,0.163,0.170,0.045,0.073)
        Cost5=@(0.392,0.158,0.169,0.044,0.071)
        Cost10=@(0.396,0.160,0.169,0.044,0.072)
        WC1=@(0.160,0.708,0.085); WC5=@(0.155,0.700,0.083); WC10=@(0.152,0.690,0.083)
        Cap1=0.0330; Cap2=0.0345; Cap5=0.0370
        DA1=0.0340; DA2=0.0335; DA5=0.0320; DA10=0.0310
    }
    B=@{
        Name='Partner Channel Pivot'; P=0.15; G=0.0225; R=0.18; Refi=0.0700
        Store=@(-0.030,-0.020,-0.010,0,0.005,0.010,0.0125,0.015,0.0175,0.0175)
        Direct=@(0.020,0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.0225,0.0225)
        Partner=@(0.28,0.25,0.22,0.19,0.16,0.13,0.10,0.08,0.07,0.05)
        Stub=@(0.399,1.010,0.60,1.005,0.046,0.990); NovPenalty=0
        Cost2=@(0.4035,0.164,0.173,0.0445,0.0745)
        Cost5=@(0.408,0.157,0.163,0.046,0.0745)
        Cost10=@(0.416,0.154,0.160,0.045,0.075)
        WC1=@(0.172,0.695,0.084); WC5=@(0.171,0.680,0.082); WC10=@(0.166,0.675,0.081)
        Cap1=0.0320; Cap2=0.0330; Cap5=0.0335
        DA1=0.0340; DA2=0.0330; DA5=0.0295; DA10=0.0270
    }
    C=@{
        Name='Store Demand Erosion'; P=0.45; G=0.010; R=0.18; Refi=0.0775
        Store=@(-0.055,-0.050,-0.045,-0.035,-0.025,-0.015,-0.0075,0,0.005,0.0075)
        Direct=@(0,0,0.0025,0.005,0.0075,0.010,0.010,0.010,0.010,0.010)
        Partner=@(0.12,0.09,0.08,0.06,0.05,0.04,0.03,0.025,0.020,0.015)
        Stub=@(0.405,1.005,0.60,1.005,0.046,0.985); NovPenalty=0
        Cost2=@(0.406,0.173,0.180,0.045,0.076)
        Cost5=@(0.410,0.177,0.176,0.0435,0.0765)
        Cost10=@(0.409,0.175,0.174,0.043,0.076)
        WC1=@(0.166,0.704,0.085); WC5=@(0.159,0.695,0.083); WC10=@(0.155,0.690,0.082)
        Cap1=0.0310; Cap2=0.0295; Cap5=0.0315
        DA1=0.0340; DA2=0.0340; DA5=0.0335; DA10=0.0325
    }
    D=@{
        Name='Supply Moat Loss'; P=0.04; G=0.0075; R=$null; Refi=0.0850
        Store=@(-0.040,-0.055,-0.040,-0.0275,-0.015,-0.0075,0,0.0025,0.005,0.005)
        Direct=@(-0.030,-0.020,-0.010,0,0.0025,0.005,0.0075,0.010,0.010,0.010)
        Partner=@(0.10,0.05,0.04,0.04,0.03,0.02,0.02,0.015,0.015,0.015)
        Stub=@(0.422,1.010,0.60,1.010,0.045,1.010); NovPenalty=0.020
        Cost2=@(0.425,0.173,0.178,0.044,0.077)
        Cost5=@(0.4265,0.176,0.176,0.043,0.0765)
        Cost10=@(0.424,0.175,0.176,0.043,0.076)
        WC1=@(0.187,0.650,0.083); WC5=@(0.178,0.660,0.082); WC10=@(0.171,0.670,0.082)
        Cap1=0.0425; Cap2=0.0425; Cap5=0.0365
        DA1=0.0340; DA2=0.0355; DA5=0.0350; DA10=0.0325
    }
}
$probE=[decimal]0.01
$recovery=@(1,0.90,0.60,0.20,0.45,0.80,0.20,500)
$distressCosts=[decimal]100
$distressPeriod=2

function Sum-Decimal([array]$Values) {
    $sum=[decimal]0
    foreach ($value in $Values) { $sum += [decimal]$value }
    $sum
}
function Blend-Vector([array]$From,[array]$To,[decimal]$Weight) {
    for ($i=0; $i -lt $From.Count; $i++) {
        [decimal]$From[$i]+([decimal]$To[$i]-[decimal]$From[$i])*$Weight
    }
}
function Assert-Close([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt [decimal]0.000001) {
        throw "$Label does not reconcile. Actual $Actual expected $Expected"
    }
}
$known=[decimal]1
foreach ($t in 1..2) { $known *= [decimal]1.10 }
Assert-Close ([decimal]121/$known) 100 'Two-period discount check'
$noteFace=Sum-Decimal @($bonds | ForEach-Object { $_.Amount })
$noteCoupon=Sum-Decimal @($bonds | ForEach-Object { [decimal]$_.Amount*[decimal]$_.Coupon })
$startDebt=$noteFace+$leaseDebt
$latestIC=[decimal]$oct.BookDebt+$leaseDebt+[decimal]$oct.Equity-([decimal]$oct.Cash-$minCash)-$eastonBook
$bookL=([decimal]$oct.BookDebt+$leaseDebt)/$latestIC
Assert-Close $noteFace 3382 'Reported note face'

$q4Sales=(Sum-Decimal $q4Prior)*(1+$q4Growth)
$q4Direct=[decimal]$q4Prior[1]*(1+$q4DirectGrowth)
$q4Partner=[decimal]$q4Prior[2]*(1+$q4PartnerGrowth)
$q4Channels=@(($q4Sales-$q4Direct-$q4Partner),$q4Direct,$q4Partner)
$q4EBIT=$q4Sales*(1-(Sum-Decimal $q4Costs))
$novEBIT=$q4EBIT*$novShare
$novInterest=($noteCoupon+$leaseDebt*$leaseCoupon)*$novDays/4
$novNI=($novEBIT-$novInterest)*(1-$stubTax)
$novCapex=$q4Capex*$novDays
$novDA=$q4DA*$novDays
$novWC=[decimal]$novMoves[0]+[decimal]$novMoves[1]+[decimal]$novMoves[2]-[decimal]$novMoves[3]-[decimal]$novMoves[4]
$novCash=$novNI+$novDA-$novCapex-$novWC
$stubCash=[decimal]$oct.Cash+$novCash-$novBuybacks-$dividend
if ($foreignCash -gt $minCash) { throw 'Foreign cash exceeds operating reserve.' }
$excessCash=[math]::Max([decimal]0,$stubCash-$minCash)
$excess=$excessCash+$eastonNet
$startPPE=[decimal]$oct.PPE+$novCapex-$novDA
$startAR=[decimal]$oct.AR+[decimal]$novMoves[0]
$startInventory=[decimal]$oct.Inventory+[decimal]$novMoves[1]
$startOther=[decimal]$oct.OtherCurrent+[decimal]$novMoves[2]
$startAP=[decimal]$oct.AP+[decimal]$novMoves[3]
$startAccrued=[decimal]$oct.Accrued-$leaseCurrent+[decimal]$novMoves[4]
$startWC=$minCash+$startAR+$startInventory+$startOther-$startAP-$startAccrued
$longOpLiab=[decimal]$oct.DTL+[decimal]$oct.OtherLongLiability-($leaseDebt-$leaseCurrent)
$longOpAsset=[decimal]$oct.Intangibles+[decimal]$oct.DTA+[decimal]$oct.OtherLong
$startAssets=$minCash+$startAR+$startInventory+$startOther+$startPPE+[decimal]$oct.ROU+$longOpAsset
$startOpLiab=$startAP+$startAccrued+[decimal]$oct.OpLease+$longOpLiab
$startCommon=$startAssets-$startOpLiab-$startDebt-[decimal]$oct.NCI
Assert-Close ($startAssets-$startOpLiab) ($latestIC+$novCapex-$novDA+$novWC) 'Opening capital bridge'

function Get-WorkingCapital([array]$Channels,[array]$Ratios) {
    $sales=Sum-Decimal $Channels
    $cash=$sales*$cashRate
    $ar=([decimal]$Channels[0]+[decimal]$Channels[1])*$ownedAR+[decimal]$Channels[2]*$partnerAR
    $inv=$sales*[decimal]$Ratios[0]
    $other=$sales*$otherCurrentRate
    $ap=$inv*[decimal]$Ratios[1]
    $accrued=$sales*[decimal]$Ratios[2]
    [pscustomobject]@{Cash=$cash; AR=$ar; Inventory=$inv; Other=$other; AP=$ap; Accrued=$accrued
        Net=$cash+$ar+$inv+$other-$ap-$accrued}
}
function Get-Interest([decimal]$Debt,[decimal]$Refi,[datetime]$Start) {
    $legacyDebt=[decimal]0
    $interest=[decimal]0
    foreach ($bond in $bonds) {
        if ($bond.Due -gt $Start) {
            $legacyDebt+=[decimal]$bond.Amount
            $interest+=[decimal]$bond.Amount*[decimal]$bond.Coupon
        }
    }
    if ($Start -lt $leaseRefi) {
        $legacyDebt+=$leaseDebt
        $interest+=$leaseDebt*$leaseCoupon
    }
    if ($legacyDebt -gt $Debt) { return $interest*$Debt/$legacyDebt }
    $interest+($Debt-$legacyDebt)*$Refi
}
function Get-Channels([array]$Previous,$Case,[int]$Index) {
    @(
        ([decimal]$Previous[0]*(1+[decimal]$Case.Store[$Index]))
        ([decimal]$Previous[1]*(1+[decimal]$Case.Direct[$Index]))
        ([decimal]$Previous[2]*(1+[decimal]$Case.Partner[$Index]))
    )
}
function Get-Scenario($Case,[decimal]$Discount,[switch]$NoDebt,[switch]$Hold) {
    $g=[decimal]$Case.G
    $return=$Discount
    if ($null -ne $Case.R) { $return=[decimal]$Case.R }
    if ($g -ge $Discount) { throw 'Excess terminal growth.' }
    $refi=[decimal]$Case.Refi
    $first39=@(Get-Channels $ytdChannels $Case 0)
    $nextNov=@(Get-Channels $q4Channels $Case 0 | ForEach-Object { [decimal]$_*$novShare })
    $decJan=$q4Sales*(1-$novShare)
    $channels=@(for ($i=0; $i -lt 3; $i++) {
        [decimal]$q4Channels[$i]*(1-$novShare)+[decimal]$first39[$i]+[decimal]$nextNov[$i]
    })
    $lastChannels=@($channels)
    for ($i=1; $i -lt 10; $i++) { $lastChannels=@(Get-Channels $lastChannels $Case $i) }
    $terminalCost=$Case.Cost10
    $terminalWC=$Case.WC10
    $terminalDA=[decimal]$Case.DA10
    if ($Hold) {
        $terminalCost=$Case.Cost5
        $terminalWC=$Case.WC5
        $terminalDA=[decimal]$Case.DA5
    }
    $terminalMargin=1-(Sum-Decimal $terminalCost)
    $lastSales=Sum-Decimal $lastChannels
    $terminalWCRatio=(Get-WorkingCapital $lastChannels $terminalWC).Net/$lastSales
    $closingCapex=$terminalDA+($g/$return)*$terminalMargin*(1-$tax)-$terminalWCRatio*$g/(1+$g)

    $debt=$startDebt
    $ppe=$startPPE
    $priorWC=$startWC
    $common=$startCommon
    $discountFactor=[decimal]1
    $pvExplicit=[decimal]0
    $schedule=[System.Collections.Generic.List[object]]::new()
    for ($period=1; $period -le 10; $period++) {
        if ($period -gt 1) { $channels=@(Get-Channels $channels $Case ($period-1)) }
        $sales=Sum-Decimal $channels
        $sbc=$sales*$sbcRate
        $interest=Get-Interest $debt $refi ($valuationDate.AddYears($period-1))

        if ($period -eq 1) {
            $sales39=Sum-Decimal $first39
            $salesNovember=Sum-Decimal $nextNov
            $holidaySales=$q4Sales*(1-$novShare)+$salesNovember
            $stub=$Case.Stub
            $expenses39=@(
                ($sales39*[decimal]$stub[0])
                ([decimal]$ytdCosts[1]*[decimal]$stub[1])
                ([decimal]$ytdCosts[2]*([decimal]$stub[2]*$sales39/$ytdSales+(1-[decimal]$stub[2])*[decimal]$stub[3]))
                ($sales39*[decimal]$stub[4])
                ([decimal]$ytdCosts[4]*[decimal]$stub[5])
            )
            $costs=@(for ($i=0; $i -lt 5; $i++) { [decimal]$expenses39[$i]+[decimal]$q4Costs[$i]*$holidaySales })
            $costs[0]+=[decimal]$Case.NovPenalty*$salesNovember
            $wcRatios=$Case.WC1
            $capex=$q4Capex-$novCapex+[decimal]$Case.Cap1*($sales39+$salesNovember)
            $da=$q4DA-$novDA+[decimal]$Case.DA1*($sales39+$salesNovember)
        } else {
            if ($period -le $preFade) {
                $w=[decimal]($period-2)/[decimal]($preFade-2)
                $costRatio=@(Blend-Vector $Case.Cost2 $Case.Cost5 $w)
                $capRate=[decimal]$Case.Cap2+([decimal]$Case.Cap5-[decimal]$Case.Cap2)*$w
                $daRatio=[decimal]$Case.DA2+([decimal]$Case.DA5-[decimal]$Case.DA2)*$w
                $wcRatios=@(Blend-Vector $Case.WC1 $Case.WC5 ([decimal]($period-1)/[decimal]($preFade-1)))
            } else {
                $w=[decimal]($period-$preFade)/[decimal](10-$preFade)
                if ($Hold) { $w=0 }
                $costRatio=@(Blend-Vector $Case.Cost5 $Case.Cost10 $w)
                $capRate=[decimal]$Case.Cap5+($closingCapex-[decimal]$Case.Cap5)*$w
                $daRatio=[decimal]$Case.DA5+([decimal]$Case.DA10-[decimal]$Case.DA5)*$w
                $wcRatios=@(Blend-Vector $Case.WC5 $Case.WC10 $w)
            }
            $costs=@($costRatio | ForEach-Object { [decimal]$_*$sales })
            $capex=$capRate*$sales
            $da=$daRatio*$sales
        }
        $gross=$sales-[decimal]$costs[0]-[decimal]$costs[1]
        $ebit=$sales-(Sum-Decimal $costs)
        $pretax=$ebit-$interest
        $taxExpense=[math]::Max([decimal]0,$pretax*$tax)
        if ($period -eq 1) {
            $stubPretax=$q4EBIT*(1-$novShare)-$interest*(1-$novDays)/4
            $taxExpense=[math]::Max([decimal]0,$stubPretax*$stubTax)+[math]::Max([decimal]0,($pretax-$stubPretax)*$tax)
        }
        $ni=$pretax-$taxExpense
        $wc=Get-WorkingCapital $channels $wcRatios
        $wci=$wc.Net-$priorWC
        $investment=$capex-$da+$wci
        $desiredDebt=$bookL*$investment
        $capacity=[math]::Max([decimal]0,$creditMultiple*($ebit+$da)-$debt)
        $newDebt=[math]::Min($desiredDebt,$capacity)
        if ($NoDebt) { $newDebt=[math]::Min([decimal]0,$newDebt) }
        $debt+=$newDebt
        $owner=$ni-$investment+$newDebt
        $ppe+=$capex-$da
        $rou=[decimal]$oct.ROU*(1+$leaseResponse*([decimal]$channels[0]/$historicalStores-1))
        $opLease=$rou+([decimal]$oct.OpLease-[decimal]$oct.ROU)
        $assets=$wc.Cash+$wc.AR+$wc.Inventory+$wc.Other+$ppe+$rou+$longOpAsset
        $opLiab=$wc.AP+$wc.Accrued+$opLease+$longOpLiab
        $common+=$ni-$owner
        Assert-Close $assets ($opLiab+$debt+$common+[decimal]$oct.NCI) "Balance $($Case.Name) P$period"
        $discountFactor*=1+$Discount
        $pv=$owner/$discountFactor
        $pvExplicit+=$pv
        $schedule.Add([pscustomobject]@{
            T=$period; Store=$channels[0]; Direct=$channels[1]; Partner=$channels[2]; Sales=$sales
            COGS=$costs[0]; Occupancy=$costs[1]; Selling=$costs[2]; Marketing=$costs[3]; GA=$costs[4]
            Gross=$gross; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$taxExpense; NI=$ni; SBC=$sbc
            DA=$da; Capex=$capex; WCI=$wci; DebtFlow=$newDebt; Owner=$owner; PV=$pv
            Cash=$wc.Cash; AR=$wc.AR; Inventory=$wc.Inventory; Other=$wc.Other; AP=$wc.AP; Accrued=$wc.Accrued
            NWC=$wc.Net; PPE=$ppe; ROU=$rou; OpLease=$opLease; Assets=$assets; OpLiab=$opLiab; Debt=$debt; Common=$common
        })
        $priorWC=$wc.Net
    }
    $p11Sales=$schedule[9].Sales*(1+$g)
    $p11EBIT=$p11Sales*$terminalMargin
    $p11NOPAT=$p11EBIT*(1-$tax)
    $p11Interest=Get-Interest $debt $refi ($valuationDate.AddYears(10))
    $p11NI=($p11EBIT-$p11Interest)*(1-$tax)
    $reinvestRate=$g/$return
    $p11Investment=$reinvestRate*$p11NOPAT
    $p11DA=$terminalDA*$p11Sales
    $p11WCI=$schedule[9].NWC*$g
    $p11Capex=$closingCapex*$p11Sales
    if ($Hold) { $p11Capex=[decimal]$Case.Cap5*$p11Sales }
    $p11Other=$p11Investment-($p11Capex-$p11DA+$p11WCI)
    if (!$Hold) { Assert-Close $p11Other 0 "Terminal capex $($Case.Name)" }
    $p11Desired=$bookL*$p11Investment
    $p11Capacity=[math]::Max([decimal]0,$creditMultiple*($p11EBIT+$p11DA)-$debt)
    # Beyond the forecast, supporting earnings and debt grow at the same rate.
    $p11Debt=[math]::Min($p11Desired,[math]::Min($p11Capacity,$debt*$g))
    if ($NoDebt) { $p11Debt=0 }
    $p11Owner=$p11NI-$p11Investment+$p11Debt
    $tv=$p11Owner/($Discount-$g)
    $pvTV=$tv/$discountFactor
    $raw=($pvExplicit+$pvTV+$excess)/$shares
    $rawBookL=($pvExplicit+(($p11NI-$p11Investment+$p11Desired)/($Discount-$g))/$discountFactor+$excess)/$shares
    [pscustomobject]@{
        Schedule=$schedule; G=$g; R=$return; Reinvest=$reinvestRate
        Stub=@($decJan,(Sum-Decimal $first39),(Sum-Decimal $nextNov))
        P11=@($p11Sales,$p11EBIT,$p11NOPAT,$p11Interest,$p11NI,$p11DA,$p11Capex,$p11WCI,$p11Other,
            $p11Investment,$p11Debt,$p11Desired,$p11Owner,$tv,$pvTV,$pvExplicit)
        Raw=$raw; Value=[math]::Max([decimal]0,$raw); RawBookL=$rawBookL
        CapRatio=$p11Capex/$p11Sales; Other=$p11Other
    }
}
function Format-Row([array]$Values,[string]$Format='0.0') {
    $cells=foreach ($value in $Values) { ([decimal]$value).ToString($Format,[cultureinfo]::InvariantCulture) }
    '| '+($cells -join ' | ')+' |'
}
"Opening data: r=$r shares=$shares IC=$latestIC book L=$bookL face debt including leases=$startDebt coupon=$noteCoupon"
"Q4: stores/direct/other $($q4Channels -join '/') sales=$q4Sales EBIT=$q4EBIT"
"November stub: sales=$($q4Sales*$novShare) EBIT=$novEBIT interest=$novInterest NI=$novNI DA=$novDA capex=$novCapex WC=$novWC cash generated=$novCash"
"Cash net of dividend $dividend and post-Q3 estimated buybacks $novBuybacks = $stubCash. Excess cash $excessCash plus Easton $eastonNet = $excess."
"Opening balance: cash=$minCash AR=$startAR inventory=$startInventory other=$startOther PPE=$startPPE ROU=$($oct.ROU) otherLT=$longOpAsset AP=$startAP accruals=$startAccrued op lease=$($oct.OpLease) other LT liabilities=$longOpLiab assets=$startAssets op liab=$startOpLiab debt=$startDebt common=$startCommon NCI=$($oct.NCI) WC=$startWC"
$priorIC=$null
foreach ($year in $history) {
    $capital=[decimal]$year.Debt+[decimal]$year.Equity+$leaseDebt-
        [math]::Max([decimal]0,[decimal]$year.Cash-$minCash)-[decimal]$year.Easton
    "History $($year.Name) IC=$capital cash tax=$([decimal]$year.CashTax/[decimal]$year.Pretax) provision=$([decimal]$year.Provision/[decimal]$year.Pretax)"
    if ($null -ne $priorIC) { "ROIC $($year.Name) = $([decimal]$year.EBIT*(1-$tax)/(($capital+$priorIC)/2))" }
    $priorIC=$capital
}
"TTM normalized ROIC on latest invested capital = $([decimal]1031*(1-$tax)/$latestIC)"
$total=[decimal]0
$weighted=[decimal]0
foreach ($id in $cases.Keys) {
    $case=$cases[$id]
    $base=Get-Scenario $case $r
    $lower=Get-Scenario $case ($r-$discountStep)
    $upper=Get-Scenario $case ($r+$discountStep)
    $noDebt=Get-Scenario $case $r -NoDebt
    $hold=Get-Scenario $case $r -Hold
    $total+=[decimal]$case.P
    $weighted+=[decimal]$case.P*$base.Value
    "$id $($case.Name) p=$($case.P)"
    'Period 1 revenue: FY26 Dec-Jan, FY27 first 39 weeks and November 2027'
    Format-Row $base.Stub
    'Income: T Store Direct Partner Revenue Gross EBIT MarginPct Interest Tax NI SBC (included)'
    foreach ($row in $base.Schedule) {
        Format-Row @($row.T,$row.Store,$row.Direct,$row.Partner,$row.Sales,$row.Gross,$row.EBIT,
            ($row.Margin*100),$row.Interest,$row.Tax,$row.NI,$row.SBC)
    }
    'Cash and balance: T DA Capex WCI DebtFlow Owner PV WC PPE ROU Assets OpLiab Debt Common'
    foreach ($row in $base.Schedule) {
        Format-Row @($row.T,$row.DA,$row.Capex,$row.WCI,$row.DebtFlow,$row.Owner,$row.PV,$row.NWC,
            $row.PPE,$row.ROU,$row.Assets,$row.OpLiab,$row.Debt,$row.Common)
    }
    'Working capital and expense detail: T Cash AR Inv Other AP Accrued OpLease COGS Occupancy Selling Marketing GA'
    foreach ($row in $base.Schedule) {
        Format-Row @($row.T,$row.Cash,$row.AR,$row.Inventory,$row.Other,$row.AP,$row.Accrued,$row.OpLease,
            $row.COGS,$row.Occupancy,$row.Selling,$row.Marketing,$row.GA)
    }
    "Terminal: g=$($base.G) R=$($base.R) NOPAT reinvestment=$($base.Reinvest) capex ratio=$($base.CapRatio)"
    'Terminal: Sales EBIT NOPAT Interest NI DA Capex WCI Other Investment Debt DesiredDebt FCFE TV PVTV PVExplicit'
    Format-Row $base.P11
    'Values: raw, floor, r-100, r+100, no borrowing, hold, uncapped book-L terminal'
    Format-Row @($base.Raw,$base.Value,$lower.Value,$upper.Value,$noDebt.Value,$hold.Value,$base.RawBookL) '0.00'
    "Held-ratios terminal other investment = $($hold.Other)"
    "P10 sales growth = $($base.Schedule[9].Sales/$base.Schedule[8].Sales-1)"
}
$distressAssets=[decimal]$oct.Cash*[decimal]$recovery[0]+[decimal]$oct.AR*[decimal]$recovery[1]+
    [decimal]$oct.Inventory*[decimal]$recovery[2]+[decimal]$oct.OtherCurrent*[decimal]$recovery[3]+
    [decimal]$oct.PPE*[decimal]$recovery[4]+$eastonBook*[decimal]$recovery[5]+
    [decimal]$oct.OtherLong*[decimal]$recovery[6]+[decimal]$recovery[7]
$distressClaims=$startDebt+[decimal]$oct.AP+[decimal]$oct.Accrued-$leaseCurrent+$distressCosts
$distressDiscount=[decimal]1
for ($period=1; $period -le $distressPeriod; $period++) { $distressDiscount*=1+$r }
$distressRaw=($distressAssets-$distressClaims)/($shares*$distressDiscount)
$distressValue=[math]::Max([decimal]0,$distressRaw)
$total+=$probE
$weighted+=$probE*$distressValue
Assert-Close $total 1 'Outcome probabilities'
"E distress p=$probE recovered assets=$distressAssets claims=$distressClaims unfloored/share=$distressRaw value=$distressValue"
"Weighted per share=$weighted"
