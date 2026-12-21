param([switch]$Compact)
$ErrorActionPreference = 'Stop'
# USD billions, millions of customers/shares, except rates and per-unit dollars.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$r = $treasury + $erp
$g = [decimal]0.02
$shares = [decimal]164.814320
$minCash = [decimal]0.573
$excessAssets = [decimal]0
# Q3 10-Q pp. 1, 10-15 and August pro forma Cox interim financials Note 6.
$balanceSeptember = @{
    Cash=[decimal]0.573; Receivables=[decimal]4.396; Prepaid=[decimal]1.249
    Plant=[decimal]62.786; FiniteIntangible=[decimal]6.091; Franchises=[decimal]67.915
    Goodwill=[decimal]29.748; OtherAssets=[decimal]5.707; CurrentLiabs=[decimal]14.644
    LongDebt=[decimal]107.052; Eip=[decimal]1.696; DeferredTax=[decimal]18.819
    OtherLongLiabs=[decimal]6.434; Equity=[decimal]29.820; VendorDebt=[decimal]1.180
    FinanceLease=[decimal]0.717; LeaseCurrent=[decimal]0.038; InterestAccrual=[decimal]1.455
    SterlingHedge=[decimal]0.387; LibertyPreferred=[decimal]0.159; CoxPreferredBook=[decimal]5.852
}
$fundedBook = $balanceSeptember.LongDebt + $balanceSeptember.VendorDebt + $balanceSeptember.FinanceLease
$investedCapital = $fundedBook + $balanceSeptember.LibertyPreferred + $balanceSeptember.Equity - $excessAssets
$L = $fundedBook / $investedCapital
$stockPreferred = [decimal]6
$stockCoupon = [decimal]0.06875
$libertyPreference = [decimal]0.180
$libertyCoupon = [decimal]0.07
$libertyRedemptionYear = 13
$debtSeptemberFace = [decimal]108.574 + $balanceSeptember.VendorDebt + $balanceSeptember.FinanceLease
$tenderFace = [decimal]2.719
$tenderCashAndCosts = [decimal]1.525
$preValuationQ4CashAvailable = [decimal]0.95
$otherPreValuationDebtMovement = [decimal]0
$stubDays = 12
$q4days = 92
$nextYearDays = 365
# December Q4 daily estimate, FY26 combined 9M and Q3 product trend plus seasonal advertising/devices.
$q4 = @{
    Internet=[decimal]7.00; Mobile=[decimal]1.20; Video=[decimal]3.54; Voice=[decimal]0.36
    SMB=[decimal]1.08; Enterprise=[decimal]1.62; Ads=[decimal]0.57
    Device=[decimal]0.86; Other=[decimal]0.28; CashCost=[decimal]10.20
    PlantDA=[decimal]2.69; IntangibleDA=[decimal]0.29; Capex=[decimal]3.15
    Special=[decimal]0.23; Nwc=[decimal]0.12; Reinvest=[decimal]0.07
}
$knots = @(1,3,5,7,10)
# Each array contains values at periods 1, 3, 5, 7 and 10. Period 1 anchor is FY2027.
# Revenue: average subscriptions (millions) and realized monthly dollars per subscription.
# Customers and price are interpolated separately. Commercial is accounts or service-equivalents times yield.
# Capital lists upgrade/rebuild, subsidized extension, and other residential extension spend.
$cases = @{
 A=@{ Name='Convergence Holds'; P=[decimal]0.35
      I=@(31.90,32.60,34.0,35.30,37.0); IA=@(72,75,78,82,87)
      M=@(14.80,18.10,22,24.40,28); MA=@(30,30.5,31,31.25,32)
      V=@(13.15,12.25,11,10,8.5); VA=@(90,94,100,102,104)
      S=@(2.48,2.54,2.61,2.68,2.78); SA=@(155,165,173,181,190)
      E=@(0.42,0.44,0.475,0.51,0.56); EA=@(1260,1310,1400,1430,1490)
      Voice=@(1.34,1.09,0.88,0.68,0.45); Ads=@(1.63,1.64,1.68,1.72,1.77)
      Device=@(3.45,3.72,4.03,4.19,4.49); Other=@(0.85,0.73,0.54,0.47,0.39)
      Save=@(0.72,1.50,1.75,1.85,1.95); Pressure=@(0.02,0.03,0.04,0.04,0.04)
      Up=@(2.75,2.20,1.66,1.49,1.58); Rural=@(1.10,0.65,0.35,0.30,0.30)
      Ext=@(1.68,1.52,1.33,1.28,1.30)
      DebtRate=@(0.0555,0.0570,0.0580,0.0580,0.0580); DebtLimit=[decimal]3.5; CashSweep=[decimal]0.76
    }
 B=@{ Name='Fiber Displaces Cable'; P=[decimal]0.45
      I=@(31.50,30.05,28.8,27.45,26.5); IA=@(70.8,71,73,75,78)
      M=@(14.65,17.45,20,21.35,23); MA=@(29.7,29.8,30,30.4,31)
      V=@(13.0,11.67,10.2,9.15,7.8); VA=@(89,93,99,100,103)
      S=@(2.47,2.43,2.41,2.41,2.45); SA=@(154,161,168,174,182)
      E=@(0.421,0.447,0.482,0.507,0.530); EA=@(1260,1300,1380,1440,1480)
      Voice=@(1.32,1.07,0.84,0.66,0.43); Ads=@(1.62,1.61,1.66,1.68,1.70)
      Device=@(3.43,3.70,4.05,4.30,4.47); Other=@(0.85,0.68,0.55,0.47,0.40)
      Save=@(0.60,1.20,1.37,1.47,1.55); Pressure=@(0.04,0.10,0.15,0.18,0.18)
      Up=@(2.79,2.44,2.01,1.72,1.54); Rural=@(1.08,0.60,0.27,0.22,0.23)
      Ext=@(1.55,1.35,1.05,0.81,0.72)
      DebtRate=@(0.0560,0.059,0.0610,0.0620,0.0620); DebtLimit=[decimal]3.85; CashSweep=[decimal]0.76
    }
 C=@{ Name='Wireless Breaks Through'; P=[decimal]0.15
      I=@(31.00,28.10,26.0,22.70,21.0); IA=@(70.5,69,69,67,73)
      M=@(14.4,16.35,18,18.6,20); MA=@(29.0,28.5,28,28,28)
      V=@(12.90,11.55,10,8.75,7.6); VA=@(89,92,97,98,100)
      S=@(2.44,2.38,2.32,2.28,2.26); SA=@(153,159,166,172,180)
      E=@(0.42,0.445,0.475,0.497,0.530); EA=@(1260,1300,1375,1440,1470)
      Voice=@(1.30,1.04,0.80,0.60,0.38); Ads=@(1.61,1.59,1.61,1.62,1.65)
      Device=@(3.40,3.74,4.04,4.28,4.55); Other=@(0.85,0.69,0.55,0.48,0.42)
      Save=@(0.47,0.96,1.12,1.32,1.48); Pressure=@(0.075,0.16,0.23,0.29,0.29)
      Up=@(2.70,2.15,1.64,1.40,1.29); Rural=@(1.05,0.51,0.19,0.15,0.15)
      Ext=@(1.50,1.22,0.86,0.64,0.55)
      DebtRate=@(0.0565,0.0610,0.0640,0.0665,0.0665); DebtLimit=[decimal]4.25; CashSweep=[decimal]0.93
    }
}
$defaultProbability = [decimal]0.05
$restructuring = @{ Ebitda=[decimal]17.5; Multiple=[decimal]5; Debt=[decimal]104; Costs=[decimal]2; ResolutionPeriod=4 }
$researchSize = @{ A=@([decimal]72.708,[decimal]82.088); B=@([decimal]63.992,[decimal]64.037); C=@([decimal]58.016,[decimal]53.984) }
$baseInputs = @{
 Growth=$g; InternetPrice=[decimal]0; InternetVolume=[decimal]0; Savings=[decimal]1
 Retention=[decimal]7; MobileCost=[decimal]13; Content=[decimal]57
 Capex=[decimal]1; Dep=[decimal]0.158; DebtRate=[decimal]0; Tax=[decimal]0.235
 Working=[decimal]0.035; Commercial=[decimal]0; MobileVolume=[decimal]1
    ReturnSpread=[decimal]0.024; Inflation=[decimal]0.0225; OtherSpend=[decimal]0.29
}
$testRanges = [ordered]@{
 Growth=@(0.010,0.0275); InternetPrice=@(-8,4); InternetVolume=@(-3.8,2.8)
 Savings=@(0.45,1.30); Retention=@(6.20,9.00); MobileCost=@(9,18)
 Content=@(52,64); Capex=@(0.85,1.15); Dep=@(0.14,0.18)
 DebtRate=@(-0.006,0.0115); Tax=@(0.215,0.265); Working=@(-0.03,0.09)
 Commercial=@(-0.008,0.008); MobileVolume=@(0.83,1.15)
 ReturnSpread=@(0.008,0.045); Inflation=@(0.015,0.030); OtherSpend=@(0.15,0.50)
}
$amortization = @([decimal]1.09,[decimal]1.02,[decimal]0.91,[decimal]0.76,[decimal]0.64,[decimal]0.53,[decimal]0.42,[decimal]0.32,[decimal]0.23,[decimal]0.16)
$bonusTaxDiscount = @([decimal]0.045,[decimal]0.037,[decimal]0.029,[decimal]0.023,[decimal]0.018,[decimal]0.015,[decimal]0.013,[decimal]0.012,[decimal]0.011,[decimal]0.010)
$carryTaxBenefit = @([decimal]0.105,[decimal]0.070,[decimal]0.040,[decimal]0.025,[decimal]0.015,[decimal]0.005,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

function Get-Factor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($i=0; $i -lt $Periods; $i++) { $factor *= 1 + $Rate }
    return $factor
}
function Get-Anchor($Values, [int]$Year) {
    for ($i=1; $i -lt $knots.Count; $i++) {
        if ($Year -le $knots[$i]) {
            $position = [decimal]($Year-$knots[$i-1])/($knots[$i]-$knots[$i-1])
            $start = [decimal]$Values[$i-1]
            return $start + $position * ([decimal]$Values[$i] - $start)
        }
    }
    throw "Year outside ten-period series."
}
function Get-Revenue($case, $inputs, [int]$year) {
    $w = [decimal]$year / 10
    $i = (Get-Anchor $case.I $year) + $inputs.InternetVolume*$w
    $m = (Get-Anchor $case.M $year) * (1+($inputs.MobileVolume-1)*$w)
    $v = Get-Anchor $case.V $year
    $s = Get-Anchor $case.S $year
    $e = Get-Anchor $case.E $year
    $commFactor = Get-Factor $inputs.Commercial ($year-1)
    return @{
        IUnits=$i; MUnits=$m; VUnits=$v; SUnits=$s; EUnits=$e
        Internet=$i*((Get-Anchor $case.IA $year)+$inputs.InternetPrice*$w)*[decimal]0.012
        Mobile=$m*(Get-Anchor $case.MA $year)*[decimal]0.012
        Video=$v*(Get-Anchor $case.VA $year)*[decimal]0.012
        SMB=$s*(Get-Anchor $case.SA $year)*[decimal]0.012*$commFactor
        Enterprise=$e*(Get-Anchor $case.EA $year)*[decimal]0.012*$commFactor
        Voice=(Get-Anchor $case.Voice $year); Ads=(Get-Anchor $case.Ads $year)
        Device=(Get-Anchor $case.Device $year); Other=(Get-Anchor $case.Other $year)
    }
}
function Get-RevenueSum($row) {
    return $row.Internet + $row.Mobile + $row.Video + $row.SMB + $row.Enterprise +
           $row.Voice + $row.Ads + $row.Device + $row.Other
}
function Get-Costs($case, $inputs, $product, [int]$year) {
    $inflation = Get-Factor $inputs.Inflation ($year-1)
    $relations = $product.IUnits+$product.SUnits+[decimal]1.45
    $commercial = $product.SMB + $product.Enterprise
    $pressure = Get-Anchor $case.Pressure $year
    $programming = $product.VUnits * $inputs.Content * [decimal]0.012 * (Get-Factor ([decimal]0.013) ($year-1))
    $direct = [decimal]0.012*($product.IUnits*4.20+$product.MUnits*$inputs.MobileCost*(1+$pressure*0.34))*$inflation +
              $product.Device*[decimal]0.91 + $commercial*[decimal]0.113 + $product.Ads*[decimal]0.20 +
              $product.Video*[decimal]0.032 + $product.Voice*[decimal]0.07 +
              [decimal]1.696*[decimal]0.0486*$product.MUnits/[decimal]13.5
    $footprintResponse = [math]::Max([decimal]0,[decimal]($year-2)/8) * ($product.IUnits/[decimal]31.9-1)
    $fieldFixed = (4.72 + (Get-Anchor $case.Ext $year)*[decimal]0.10)*$inflation*(1+$footprintResponse*[decimal]0.62)
    $field = $fieldFixed + $relations*[decimal]0.012*3.70*$inflation
    $care = (1.15 + $relations*[decimal]0.012*5.40)*$inflation
    $sales = (1.35 + $relations*[decimal]0.012*$inputs.Retention*(1+$pressure))*$inflation
    $overhead = (5.25*(1+$footprintResponse*[decimal]0.66) + $commercial*[decimal]0.075)*$inflation
    $sbc = [decimal]0.66*$inflation
    $save = (Get-Anchor $case.Save $year)*$inputs.Savings
    $special = if ($year -eq 1) { [decimal]0.42 } elseif ($year -eq 2) { [decimal]0.25 } else { [decimal]0.13*$inflation }
    return @{
        Program=$programming; Direct=$direct; Field=$field; Care=$care; Sales=$sales
        Overhead=$overhead; SBC=$sbc; Save=$save; Special=$special
        AnchorCashCosts=$programming+$direct+$field+$care+$sales+$overhead+$sbc-$save
        Commercial=$commercial; Relations=$relations; Inflation=$inflation
    }
}
function Get-Capex($case, $inputs, $product, $cost, [int]$year) {
    $cpe = ($product.IUnits*[decimal]0.064+$product.VUnits*[decimal]0.014) * $cost.Inflation
    $scalable = ([decimal]0.78+$product.IUnits*[decimal]0.020+$product.MUnits*[decimal]0.010)*$cost.Inflation
    $upgrade = Get-Anchor $case.Up $year
    $replacementStep = [math]::Max([decimal]0,[decimal]($year-7))*[decimal]0.40
    $support = ([decimal]1.50+$cost.Relations*[decimal]0.021)*$cost.Inflation + $replacementStep
    $rural = Get-Anchor $case.Rural $year
    $extension = Get-Anchor $case.Ext $year
    $commercial = $cost.Commercial*[decimal]0.107
    $grant = if ($year -le 4) { [decimal]0.24-[decimal]0.045*($year-1) } else { [decimal]0.035 }
    $capexFactor = 1+($inputs.Capex-1)*[math]::Min([decimal]1,[decimal]0.35+[decimal]0.15*($year-1))
    return @{
        Cpe=$cpe; Scale=$scalable; Upgrade=$upgrade; Support=$support
        Rural=$rural; Extension=$extension; Commercial=$commercial; Grant=$grant
        Total=($cpe+$scalable+$upgrade+$support+$rural+$extension+$commercial-$grant)*$capexFactor
    }
}
function Get-OpeningBalance {
    $stubElapsed = 1 - [decimal]$stubDays/$q4days
    $leaseNoncurrent = $balanceSeptember.FinanceLease - $balanceSeptember.LeaseCurrent
    $tradeGross = $balanceSeptember.Receivables+$balanceSeptember.Prepaid
    $tradeLiabs = $balanceSeptember.CurrentLiabs-$balanceSeptember.VendorDebt-
                  $balanceSeptember.InterestAccrual-$balanceSeptember.LeaseCurrent
    $otherLiabs = $balanceSeptember.OtherLongLiabs-$balanceSeptember.LibertyPreferred-
                  $balanceSeptember.SterlingHedge-$leaseNoncurrent
    $debtDraw = $tenderCashAndCosts-$preValuationQ4CashAvailable
    $bookDebt = $fundedBook-$tenderFace+$debtDraw+$otherPreValuationDebtMovement
    $faceDebt = $debtSeptemberFace-$tenderFace+$debtDraw+$otherPreValuationDebtMovement
    $plant = $balanceSeptember.Plant + ($q4.Capex-$q4.PlantDA)*$stubElapsed
    $intangible = $balanceSeptember.FiniteIntangible-$q4.IntangibleDA*$stubElapsed
    $tradeNet = $tradeGross-$tradeLiabs+$q4.Nwc*$stubElapsed
    $otherAssets = $balanceSeptember.OtherAssets-$balanceSeptember.Eip+$q4.Reinvest*$stubElapsed
    $fixedAssets = $balanceSeptember.Franchises+$balanceSeptember.Goodwill
    $otherFinance = $balanceSeptember.InterestAccrual+$balanceSeptember.SterlingHedge+$balanceSeptember.LibertyPreferred
    $totalAssets = $minCash+$tradeNet+$tradeLiabs+$plant+$intangible+$fixedAssets+$otherAssets
    $otherOp = $otherLiabs
    $bookEq = $totalAssets-$tradeLiabs-$otherOp-$otherFinance-$bookDebt-$balanceSeptember.DeferredTax-$balanceSeptember.CoxPreferredBook
    return @{
        Cash=$minCash; TradeNet=$tradeNet; TradeLiabs=$tradeLiabs; Plant=$plant; Intangible=$intangible
        FixedAssets=$fixedAssets; OtherAssets=$otherAssets; OtherOp=$otherOp; OtherFinance=$otherFinance
        Debt=$bookDebt; Face=$faceDebt; Dtl=$balanceSeptember.DeferredTax
        Equity=$bookEq; Assets=$totalAssets; Draw=$debtDraw
    }
}
function Get-Model($id, $inputs, [decimal]$discount, [string]$mode) {
    $case = $cases[$id]
    $b = Get-OpeningBalance
    $debt = $b.Debt
    $face = $b.Face
    $plant = $b.Plant
    $intangible = $b.Intangible
    $tradeNet = $b.TradeNet
    $cash = $b.Cash
    $otherAssets = $b.OtherAssets
    $dtl = $b.Dtl
    $equity = $b.Equity
    $rows = @()
    $pv = [decimal]0
    $previousRev = [decimal]49.720 + (Get-RevenueSum $q4)
    $factor = [decimal]1
    $stubWeight = [decimal]$stubDays/$q4days
    $newWeight = [decimal]($nextYearDays-$stubDays)/$nextYearDays
    $productNames = @('Internet','Mobile','Video','Voice','SMB','Enterprise','Ads','Device','Other')
    for ($year=1; $year -le 10; $year++) {
        $prod = Get-Revenue $case $inputs $year
        $cost = Get-Costs $case $inputs $prod $year
        $cap = Get-Capex $case $inputs $prod $cost $year
        $currentRev = Get-RevenueSum $prod
        $costTotal = $cost.AnchorCashCosts
        $capex = $cap.Total
        $tangibleDA = $plant*$inputs.Dep
        $finiteDA = $amortization[$year-1]
        $special = $cost.Special
        $cashNew = $minCash * ($currentRev / [decimal]66.2)
        # Trade response and incremental net handset receivables after pledged operating funding.
        $baseTrade = ($currentRev-$previousRev)*$inputs.Working
        $previousMobile = if ($year -eq 1) { [decimal]13.22 } else { $rows[-1].MUnits }
        $deviceWC = ($prod.MUnits-$previousMobile)*[decimal]0.044
        $wc = $baseTrade+$deviceWC+$cashNew-$cash
        $other = $inputs.OtherSpend*(Get-Factor ([decimal]-0.10) ($year-1))
        if ($year -eq 1) {
            foreach ($name in $productNames) { $prod[$name] = $prod[$name]*$newWeight + $q4[$name]*$stubWeight }
            $currentRev = Get-RevenueSum $prod
            $costTotal = $costTotal*$newWeight + $q4.CashCost*$stubWeight
            $tangibleDA = $tangibleDA*$newWeight + $q4.PlantDA*$stubWeight
            $finiteDA = $finiteDA*$newWeight + $q4.IntangibleDA*$stubWeight
            $special = $special*$newWeight + $q4.Special*$stubWeight
            $capex = $capex*$newWeight + $q4.Capex*$stubWeight
            $wc = $wc*$newWeight + $q4.Nwc*$stubWeight
            $other = $other*$newWeight + $q4.Reinvest*$stubWeight
        }
        $finiteDA = [math]::Min($intangible,$finiteDA)
        $da = $tangibleDA+$finiteDA
        $ebit = $currentRev-$costTotal-$special-$da
        if ($mode -eq 'Hold' -and $year -gt 3) {
            $pre = $rows[2]
            $ebit = $currentRev * $pre.Margin
            $tangibleDA = $currentRev * $pre.TangibleDA/$pre.Rev
            $finiteDA = [math]::Min($intangible, $currentRev * $pre.FiniteDA/$pre.Rev)
            $tangibleDA = $currentRev*$pre.DA/$pre.Rev - $finiteDA
            $da = $tangibleDA + $finiteDA
            $capex = $currentRev * $pre.Capex/$pre.Rev
            $wc = $currentRev * $pre.WC/$pre.Rev
        }
        $debtRate = (Get-Anchor $case.DebtRate $year) + $inputs.DebtRate
        $libertyDividend = $libertyPreference*$libertyCoupon
        $interest = $face*$debtRate + $libertyDividend
        $pretax = $ebit-$interest
        $taxBook = [math]::Max([decimal]0,$pretax*$inputs.Tax)
        $taxCash = [math]::Max([decimal]0,$taxBook-[math]::Max([decimal]0,$pretax)*$bonusTaxDiscount[$year-1]-$carryTaxBenefit[$year-1])
        $pref = $stockPreferred*$stockCoupon
        $ni = $pretax-$taxBook-$pref
        $cashNi = $pretax-$taxCash-$pref
        $netInv = $capex-$da+$wc+$other
        $noFinancing = $cashNi-$netInv
        $normalizedEbitda = $ebit+$da+$cost.SBC+$special
        $targetGlide = [decimal]0.18 * [math]::Max(0,3-$year)
        # Once the wireless-loss case stabilizes, model ordinary refinance below the
        # disclosed 5x operating test, with first-lien debt a subset of total debt.
        $stabilizedHeadroom = if ($id -eq 'C') { [decimal]0.55 * [math]::Max(0,$year-7)/3 } else { [decimal]0 }
        $debtHeadroom = $normalizedEbitda*($case.DebtLimit+$targetGlide+$stabilizedHeadroom)+$cash-$face
        if ($year -le 3) {
            $earlySweep = if ($id -eq 'A') { [decimal]0.40 } elseif ($id -eq 'B') { [decimal]0.62 } else { [decimal]0.92 }
            $netBorrow = -[math]::Min([math]::Max([decimal]0,$noFinancing),
                                     [math]::Max($noFinancing*$earlySweep,-$debtHeadroom))
        } elseif ($debtHeadroom -lt 0) {
            $netBorrow = -[math]::Min(-$debtHeadroom,[math]::Max([decimal]0,$noFinancing)*$case.CashSweep)
        } else {
            $netBorrow = [math]::Min($L*$netInv,$debtHeadroom)
        }
        if ($mode -eq 'NoBorrow') { $netBorrow = [math]::Min([decimal]0,$netBorrow) }
        $owner = $noFinancing+$netBorrow
        $factor *= 1+$discount
        $pv += $owner/$factor
        $face += $netBorrow
        $debt += $netBorrow
        $plant += $capex-$tangibleDA
        $intangible -= $finiteDA
        $tradeNet += $wc-($cashNew-$cash)
        $otherAssets += $other
        $dtl += $taxBook-$taxCash
        $equity += $ni-$owner
        $cash = $cashNew
        $tradeLiabs = $b.TradeLiabs*($currentRev/[decimal]66.2)
        $tradeAssetsNetEip = $tradeNet+$tradeLiabs
        $totalAssets = $cash+$plant+$intangible+$b.FixedAssets+$tradeAssetsNetEip+$otherAssets
        $fullLiabsEquity = $tradeLiabs+$b.OtherOp+$b.OtherFinance+$debt+$dtl+$balanceSeptember.CoxPreferredBook+$equity
        if ([math]::Abs($totalAssets-$fullLiabsEquity) -gt [decimal]0.0000001) { throw "Unbalanced case $id year $year" }
        $rows += [pscustomobject]@{
            P=$year; Rev=$currentRev; Growth=$currentRev/$previousRev-1; Margin=$ebit/$currentRev
            IUnits=$prod.IUnits; MUnits=$prod.MUnits; VUnits=$prod.VUnits; SUnits=$prod.SUnits; EUnits=$prod.EUnits
            Internet=$prod.Internet; Mobile=$prod.Mobile; Video=$prod.Video; Voice=$prod.Voice
            SMB=$prod.SMB; Enterprise=$prod.Enterprise; Ads=$prod.Ads; Device=$prod.Device; Other=$prod.Other
            Program=$cost.Program; Direct=$cost.Direct; Field=$cost.Field; Care=$cost.Care
            Sales=$cost.Sales; Shared=$cost.Overhead; SBC=$cost.SBC; Savings=$cost.Save; Special=$special
            Cost=$costTotal; Capex=$capex; PlantDA=$tangibleDA; TangibleDA=$tangibleDA; FiniteDA=$finiteDA
            DA=$da; EBIT=$ebit; Interest=$interest; TaxBook=$taxBook; TaxCash=$taxCash; NI=$ni; CashNI=$cashNi
            WC=$wc; Reinvest=$other; NetInv=$netInv; AdjEBITDA=$normalizedEbitda; Payout=$owner
            Borrow=$netBorrow; Debt=$debt; Face=$face; EndCash=$cash; TradeAssets=$tradeAssetsNetEip
            TradeLiabs=$tradeLiabs; PPandE=$plant; Intangible=$intangible; OtherAssets=$otherAssets
            DTL=$dtl; Equity=$equity; Assets=$totalAssets; LiabsEquity=$fullLiabsEquity
            CapComponents=$cap; DebtRate=$debtRate
        }
        $previousRev = $currentRev
    }
    $last = $rows[-1]
    $lastG = $inputs.Growth
    $return = if ($id -eq 'A') { $r+$inputs.ReturnSpread } else { $discount }
    $termRev = $last.Rev*(1+$lastG)
    $termEbit = $last.Margin*$termRev
    $termNopat = $termEbit*(1-$inputs.Tax)
    $termPretax = $termEbit-$face*$last.DebtRate-$libertyDividend
    $termCashTax = [math]::Max([decimal]0,$termPretax*($inputs.Tax-[decimal]0.01))
    $termNi = $termPretax-$termCashTax-$pref
    $termInv = $termNopat*$lastG/$return
    $termBorrow = if ($mode -eq 'NoBorrow') { [decimal]0 } else { $L * $termInv }
    $termFlow = $termNi-$termInv+$termBorrow
    $termVal = $termFlow/($discount-$lastG)
    # Adjust the Gordon calculation for the two fixed-dollar preference streams.
    $taxAdjustedLibertyCoupon = $libertyDividend*(1-$inputs.Tax+[decimal]0.01)
    $remainingLibertyPeriods = $libertyRedemptionYear-$last.P
    $libertyActual = [decimal]0
    for ($i=1; $i -le $remainingLibertyPeriods; $i++) {
        $libertyActual += $taxAdjustedLibertyCoupon/(Get-Factor $discount $i)
    }
    $libertyActual += $libertyPreference/(Get-Factor $discount $remainingLibertyPeriods)
    $preferenceAdjustment = ($pref+$taxAdjustedLibertyCoupon)/($discount-$lastG) - $pref/$discount - $libertyActual
    $unfloored = ($pv+($termVal+$preferenceAdjustment)/$factor+$excessAssets)*1000/$shares
    return [pscustomobject]@{
        Id=$id; Rows=$rows; Open=$b; Value=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored
        PV=$pv; PVTerminal=$termVal/$factor; PVAdj=$preferenceAdjustment/$factor; R=$return
        TermRev=$termRev; TermEBIT=$termEbit; TermNOPAT=$termNopat; TermNI=$termNi
        TermInv=$termInv; TermBorrow=$termBorrow; TermFlow=$termFlow; TermVal=$termVal
    }
}
function Get-Weighted($inputs, [decimal]$discount, [string]$mode) {
    $weighted = [decimal]0
    foreach ($id in @('A','B','C')) {
        $model = Get-Model $id $inputs $discount $mode
        $weighted += $cases[$id].P * $model.Value
    }
    return $weighted
}
function Print-Table($RowData, $Fields) {
    '| ' + ($Fields -join ' | ') + ' |'
    '|---' + ('|---:'*($Fields.Count-1)) + '|'
    foreach ($item in $RowData) {
        $values = foreach ($field in $Fields) {
            switch ($field) {
                'P' { '{0:F0}' -f $item.$field }
                { $_ -in @('Growth','Margin') } { '{0:P2}' -f $item.$field }
                default { '{0:F2}' -f $item.$field }
            }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}
$known = [decimal]121/(Get-Factor ([decimal]0.10) 2)
if ($known -ne [decimal]100) { throw 'Decimal discount test failed.' }
$sum = $defaultProbability + $cases.A.P + $cases.B.P + $cases.C.P
if ($sum -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
$bt = Get-OpeningBalance
'Constants: r={0:P4}, g={1:P4}, shares={2:F6}m, L={3:P6} = {4:F3}/{5:F3}, excess={6:F3}' -f $r,$g,$shares,$L,$fundedBook,$investedCapital,$excessAssets
'Opening: debt carrying proxy {0:F3}, principal {1:F3}, cash {2:F3}, implied tender draw {3:F3}, assets {4:F3}, common book equity {5:F3}' -f $bt.Debt,$bt.Face,$bt.Cash,$bt.Draw,$bt.Assets,$bt.Equity
foreach ($id in @('A','B','C')) {
    $m = Get-Model $id $baseInputs $r 'Base'
    ''
    '{0} {1} P={2:F2}; value {3:F2} / unfloored {4:F2}; PV explicit {5:F3}, PV Gordon {6:F3}, PV preference adjustment {7:F3}, R {8:P2}' -f $id,$cases[$id].Name,$cases[$id].P,$m.Value,$m.Unfloored,$m.PV,$m.PVTerminal,$m.PVAdj,$m.R
    'Terminal: Rev {0:F3}; EBIT {1:F3}; NOPAT {2:F3}; Cash NI {3:F3}; net investment {4:F3}; borrowing {5:F3}; owner cash {6:F3}; undiscounted TV {7:F3}' -f $m.TermRev,$m.TermEBIT,$m.TermNOPAT,$m.TermNI,$m.TermInv,$m.TermBorrow,$m.TermFlow,$m.TermVal
    'Forecast versus research P5 {0:P2}; P10 {1:P2}; terminal reinvested NOPAT {2:P2}' -f ($m.Rows[4].Rev/$researchSize[$id][0]-1),($m.Rows[9].Rev/$researchSize[$id][1]-1),($m.TermInv/$m.TermNOPAT)
    if (-not $Compact) {
        Print-Table $m.Rows @('P','IUnits','MUnits','VUnits','SUnits','EUnits','Internet','Mobile','Video','Voice','SMB','Enterprise','Ads','Device','Other','Rev','Growth')
        ''
        Print-Table $m.Rows @('P','Program','Direct','Field','Care','Sales','Shared','SBC','Savings','Special','Cost','DA','EBIT','Margin','Interest','TaxBook','NI','TaxCash','CashNI')
        ''
        Print-Table $m.Rows @('P','Capex','DA','WC','Reinvest','NetInv','Borrow','Payout','AdjEBITDA','Face')
        ''
        Print-Table $m.Rows @('P','EndCash','TradeAssets','TradeLiabs','PPandE','Intangible','OtherAssets','Debt','DTL','Equity','Assets','LiabsEquity')
        ''
        $capRows = foreach ($y in $m.Rows) { [pscustomobject]@{P=$y.P; CPE=$y.CapComponents.Cpe; Scale=$y.CapComponents.Scale; Upgrade=$y.CapComponents.Upgrade; Support=$y.CapComponents.Support; Rural=$y.CapComponents.Rural; Extension=$y.CapComponents.Extension; Commercial=$y.CapComponents.Commercial; Grant=$y.CapComponents.Grant; Capex=$y.Capex} }
        Print-Table $capRows @('P','CPE','Scale','Upgrade','Support','Rural','Extension','Commercial','Grant','Capex')
    }
    $less = Get-Model $id $baseInputs ($r-[decimal]0.01) 'Base'
    $more = Get-Model $id $baseInputs ($r+[decimal]0.01) 'Base'
    $noBorrow = Get-Model $id $baseInputs $r 'NoBorrow'
    $hold = Get-Model $id $baseInputs $r 'Hold'
    'Sens {0}: {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $id,$less.Value,$more.Value,$noBorrow.Value,$hold.Value
}
$defaultGap = $restructuring.Ebitda*$restructuring.Multiple-$restructuring.Debt-$stockPreferred-$libertyPreference-$restructuring.Costs
'D: residual USD {0:F3}bn, unfloored recovery equivalent {1:F2}, floored 0.00' -f $defaultGap,($defaultGap*1000/$shares)
'D: present value of illustrative unfloored shortfall {0:F2} per share at year {1} resolution' -f ($defaultGap*1000/$shares/(Get-Factor $r $restructuring.ResolutionPeriod)),$restructuring.ResolutionPeriod
'Weighted value {0:F2}' -f (Get-Weighted $baseInputs $r 'Base')
''
$results = foreach ($key in $testRanges.Keys) {
    $lo = $baseInputs.Clone()
    $hi = $baseInputs.Clone()
    $lo[$key] = [decimal]$testRanges[$key][0]
    $hi[$key] = [decimal]$testRanges[$key][1]
    $lv = Get-Weighted $lo $r 'Base'
    $hv = Get-Weighted $hi $r 'Base'
    [pscustomobject]@{ Name=$key; Low=$lo[$key]; High=$hi[$key]; VLow=$lv; VHigh=$hv; Spread=[math]::Abs($hv-$lv) }
}
$results | Sort-Object Spread -Descending | ForEach-Object {
    '{0,-16} {1,9:F4} .. {2,9:F4} => {3,8:F2} .. {4,8:F2} spread {5,8:F2}' -f $_.Name,$_.Low,$_.High,$_.VLow,$_.VHigh,$_.Spread
}
