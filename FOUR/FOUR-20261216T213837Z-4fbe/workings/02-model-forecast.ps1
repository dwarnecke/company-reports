[CmdletBinding()]
param(
    [switch]$Initial,
    [switch]$Export,
    [decimal]$TreasuryOverride = 0
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, except processed volume (USD billions), yields (basis points), and shares (millions).
$treasury = [decimal]0.0484
if ($TreasuryOverride -gt 0) { $treasury = $TreasuryOverride }
$erp = [decimal]0.0462
$discountRate = $treasury + $erp
$valuationDate = [datetime]'2026-12-16'
$commonShares = [decimal]77.841368
$preferredShares = [decimal]10.253296
$preferredConversion = [decimal]1.2224
$shares = $commonShares + $preferredShares * $preferredConversion
$preferredCoupon = [decimal]0.06
$preferredPar = [decimal]100
$prefDividendQuarter = $preferredShares * $preferredPar * $preferredCoupon / 4

# 30 September filing, and explicitly estimated opening cash and balances.
$debtReported = [decimal]5539
$bookDebt = [decimal]5483
$bookEquity = [decimal]1575
$redeemableMinority = [decimal]5
$cashReported = [decimal]1242
$minimumCash = [decimal]200
$paramountCash = [decimal]143
$paramountExpectedEarnout = [decimal]75
$convertiblePrefund = [decimal]633
$cashGeneratedToDate = [decimal]110
$pendingTermAmort = [decimal]0
$valuationCash = $cashReported + $cashGeneratedToDate - $paramountCash - $prefDividendQuarter - $pendingTermAmort
$excess = $valuationCash - $convertiblePrefund - $minimumCash
$investedCapitalLatest = $debtReported + $bookEquity + $redeemableMinority - $cashReported + $minimumCash
$debtShare = $debtReported / $investedCapitalLatest
$opening = @{
    Debt = $debtReported - $convertiblePrefund
    Receivables = [decimal]740
    Prepaids = [decimal]127
    NetSettlement = [decimal]10
    TradePayables = [decimal]648
    Accrued = [decimal]270
    Physical = [decimal]307
    OtherIntangible = [decimal]2764
    OriginationAsset = [decimal]109
    Goodwill = [decimal]2739
    TaxAsset = [decimal]589
    TaxLiability = [decimal]458
    OtherAssets = [decimal]78
    OtherLiabilities = [decimal]37
    RightOfUse = [decimal]55
    OperatingLeaseLiability = [decimal]57
    TRA = [decimal]227
    Earnout = $paramountExpectedEarnout + [decimal]15
    MinimumCash = $minimumCash
}

# Q4 estimates reconcile to guidance. 9M 2026: gross 3735, volume 178, net revenue 1821.
# Merchant net fees = volume (billions) times basis points / ten.
$q4 = @{
    Volume=[decimal]67; FeeBps=[decimal]103; NetPayments=[decimal]404
    Tfs=[decimal]125; Subscription=[decimal]105; AcquiredDA=[decimal]57
    AdjustedEbitda=[decimal]292.5; AdjustedFCF=[decimal]160
}
$lateQ4Days = 15
$quarterDays = 92
$nextFiscalDays = 350
$fiscalDays = 365
$fy2027Blend = [decimal]$nextFiscalDays / $fiscalDays
$q4Blend = [decimal]$lateQ4Days / $quarterDays
$cycleVolumes = @(1,1,0.93,0.98,1,1,1,1,0.9955,0.991)
$cycleGrossYields = @(1,1,([decimal]0.91 / [decimal]0.93),1,1,1,1,1,([decimal]0.9945 / [decimal]0.9955),([decimal]0.989 / [decimal]0.991))
$cycleRefundFactors = @(1,1,0.09,0.52,0.88,1,1,1,0.9245,0.849)
$cycleSoftwareFactors = @(1,1,0.97,0.99,1,1,1,1,0.998,0.996)
$cycleExtraBadDebtBps = @(0,0,1.6,0.6,0,0,0,0,0.11,0.22)
$acquiredAmort = @(223,208,197,191,176,159,142,127,115,104)
$traPayments = @(23,25,26,26,25,24,22,20,19,17)
$annualExistingInterest = @(303,306,308,304,299,0,0,0,0,0)
$openingAcquiredParamount = [decimal]95
$paramountAmort = [decimal]10
$totalDealOpeningAssets = $paramountCash + $paramountExpectedEarnout
$steadyDebtCap = [decimal]5.4

# R is the settled incremental financial return, not the reported booked return.
$assumptions = [ordered]@{
    Growth = [decimal]0.035
    Spread = [decimal]0
    Footprint = [decimal]0
    Overhead = [decimal]0
    Reinvestment = [decimal]1
    CrossSell = [decimal]1
    NewCapitalReturn = [decimal]0.125
    Tax = [decimal]0.26
    TfsYield = [decimal]1
    Refinancing = [decimal]0
    WorkingCapital = [decimal]1
    DealSpending = [decimal]1
    SbcRatio = [decimal]0.037
    CashReserve = [decimal]200
}
$ranges = [ordered]@{
    Growth=@(0.025,0.042)
    Spread=@(-8,7)
    Footprint=@(-0.018,0.020)
    Overhead=@(-0.025,0.030)
    Reinvestment=@(0.88,1.22)
    CrossSell=@(0.70,1.20)
    NewCapitalReturn=@(0.105,0.155)
    Tax=@(0.23,0.30)
    TfsYield=@(0.78,1.12)
    Refinancing=@(-0.008,0.014)
    WorkingCapital=@(0.80,1.35)
    DealSpending=@(0.55,1.45)
    SbcRatio=@(0.029,0.046)
    CashReserve=@(150,300)
}
if (-not $Initial) {
    # Revised following the documented evidence test. Ranges are the original screen ranges.
    $assumptions.Spread = [decimal]-1.5
}

# Indices after P1 are changes versus the last year absent a cycle. Capex and costs
# use activity drivers; the model does not take an operating margin as an input.
$cases = [ordered]@{
    A = @{
        Name='Embedded Core'; Probability=[decimal]0.50
        FY27Volume=277; FY27Fee=102; FY27Spread=61.5; FY27Tfs=507; FY27Sub=445
        Sites=@(0,.061,.063,.061,.056,.052,.046,.038,.030,.021)
        Attach=@(0,.065,.065,.060,.055,.045,.040,.027,.013,.004)
        Fees=@(102,100,98,95,92,89,86,83,80,79)
        NetSpread=@(61.5,61,61,60,59,58,57,57,56,56)
        RefundTrips=@(0,.033,.033,.030,.029,.027,.025,.024,.022,.020)
        RefundValidation=@(0,.030,.029,.025,.022,.020,.016,.013,.009,.003)
        RefundPolicy=@(1,1,1,1,1,1,1,1,1,1)
        SoftwareAttach=@(0,.014,.014,.012,.011,.009,.009,.008,.006,.002)
        ResidsStart=.168; ResidsP8=.163; ResidsEnd=.165
        OverheadStart=.177; OverheadP8=.147; OverheadEnd=.151
        StableInterest=.063; CreditCap=4.50; ReinvestDebtCap=.45
        DealRatio=.014; ScaleReinvestment=1; NciRatio=.021; Moat=$true
    }
    B = @{
        Name='Global Cross-Sell'; Probability=[decimal]0.25
        FY27Volume=292; FY27Fee=102; FY27Spread=62.5; FY27Tfs=521; FY27Sub=459
        Sites=@(0,.054,.055,.060,.063,.067,.059,.048,.033,.018)
        Attach=@(0,.050,.058,.056,.061,.075,.065,.047,.026,.008)
        Fees=@(102,100,98,96,94,91,88,86,84,83)
        NetSpread=@(62.5,63,62,62,61,60,60,59,58,58)
        RefundTrips=@(0,.039,.038,.035,.033,.030,.028,.026,.023,.022)
        RefundValidation=@(0,.058,.051,.044,.038,.030,.021,.017,.010,.004)
        RefundPolicy=@(1,1,1,1,1,1,1,1,1,1)
        SoftwareAttach=@(0,.032,.028,.023,.023,.019,.018,.013,.010,.003)
        ResidsStart=.170; ResidsP8=.151; ResidsEnd=.154
        OverheadStart=.180; OverheadP8=.131; OverheadEnd=.137
        StableInterest=.060; CreditCap=4.50; ReinvestDebtCap=.45
        DealRatio=.025; ScaleReinvestment=1.10; NciRatio=.021; Moat=$true
    }
    C = @{
        Name='Open Routing'; Probability=[decimal]0.15
        FY27Volume=263; FY27Fee=100; FY27Spread=59; FY27Tfs=497; FY27Sub=435
        Sites=@(0,.042,.040,.038,.036,.032,.029,.025,.021,.017)
        Attach=@(0,.026,.024,.024,.022,.018,.016,.014,.010,.006)
        Fees=@(100,97,95,92,89,86,83,80,77,75)
        NetSpread=@(59,56,54,52,50,49,48,47,47,46)
        RefundTrips=@(0,.026,.025,.023,.022,.021,.020,.020,.019,.019)
        RefundValidation=@(0,.016,.015,.014,.011,.010,.009,.006,.004,.003)
        RefundPolicy=@(1,1,1,1,1,1,1,1,1,1)
        SoftwareAttach=@(0,.000,.000,.002,.003,.003,.003,.004,.003,.001)
        ResidsStart=.175; ResidsP8=.189; ResidsEnd=.187
        OverheadStart=.184; OverheadP8=.169; OverheadEnd=.166
        StableInterest=.078; CreditCap=4.00; ReinvestDebtCap=.22
        DealRatio=.005; ScaleReinvestment=.91; NciRatio=.021; Moat=$false
    }
    D = @{
        Name='Refund Bypass'; Probability=[decimal]0.07
        FY27Volume=274; FY27Fee=102; FY27Spread=61.0; FY27Tfs=502; FY27Sub=441
        Sites=@(0,.061,.061,.060,.054,.049,.043,.037,.027,.021)
        Attach=@(0,.059,.061,.055,.049,.043,.035,.023,.010,.004)
        Fees=@(102,100,98,95,92,89,86,83,80,79)
        NetSpread=@(61,60,60,59,58,58,57,56,56,56)
        RefundTrips=@(0,.029,.028,.027,.026,.025,.023,.022,.021,.020)
        RefundValidation=@(0,.018,.016,.013,.012,.010,.008,.006,.004,.003)
        RefundPolicy=@(1,.85,.62,.42,.30,.26,.226,.214,.208,.205)
        SoftwareAttach=@(0,.006,.006,.005,.005,.005,.005,.005,.004,.002)
        ResidsStart=.172; ResidsP8=.165; ResidsEnd=.168
        OverheadStart=.182; OverheadP8=.151; OverheadEnd=.155
        StableInterest=.069; CreditCap=4.15; ReinvestDebtCap=.30
        DealRatio=.009; ScaleReinvestment=.95; NciRatio=.017; Moat=$true
    }
    E = @{ Name='Creditor Restructuring'; Probability=[decimal]0.03 }
}
$periodTargets = @{ A=@(7400,10800); B=@(9200,15400); C=@(5700,6900); D=@(6800,9600) }

function Interpolate {
    param([decimal]$First, [decimal]$YearEight, [decimal]$Last, [int]$Period)
    if ($Period -le 8) { return $First + ($YearEight - $First) * ($Period - 1) / 7 }
    return $YearEight + ($Last - $YearEight) * ($Period - 8) / 2
}

function Get-Scenarios {
    param([System.Collections.IDictionary]$Inputs, [decimal]$Rate, [string]$Mode='Base')
    $answers = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        if ($id -eq 'E') {
            # Stressed transfer value and liquid assets in a creditor-led process.
            $distressedEbitda = [decimal]550
            $saleMultiple = [decimal]5.5
            $saleAssets = [decimal]350
            $administration = [decimal]175
            $debtClaims = [decimal]4906
            $priorityOutsideDebt = [decimal]100
            $preferredPriority = $preferredShares * $preferredPar
            $shortfall = $distressedEbitda * $saleMultiple + $saleAssets - $administration - $debtClaims - $priorityOutsideDebt - $preferredPriority
            $answers[$id] = [pscustomobject]@{
                ID=$id; Name=$case.Name; Probability=$case.Probability
                Value=[decimal]0; Unfloored=$shortfall/$commonShares; Equity=[decimal]0
                PreFloorRecovery=$shortfall
            }
            continue
        }
        $a = $opening.Clone()
        $a.MinimumCash = $Inputs.CashReserve
        $a.OtherIntangible += $openingAcquiredParamount
        $a.Goodwill += $totalDealOpeningAssets - $openingAcquiredParamount
        $a.AcquiredAssets = [decimal]2586 + $openingAcquiredParamount
        $a.OtherIntangible -= $a.AcquiredAssets
        $a.TaxShieldRemaining = [decimal]58
        $openingNetWC = $a.Receivables + $a.Prepaids + $a.NetSettlement - $a.TradePayables - $a.Accrued
        $a.BookEquity = $a.MinimumCash + $openingNetWC + $a.Physical + $a.OtherIntangible + $a.OriginationAsset +
            $a.AcquiredAssets + $a.Goodwill + $a.TaxAsset + $a.OtherAssets + $a.RightOfUse -
            $a.TaxLiability - $a.OtherLiabilities - $a.OperatingLeaseLiability - $a.Debt - $a.TRA - $a.Earnout
        $openingBookEquity = $a.BookEquity
        $openInvestedCapital = $a.BookEquity + $a.Debt + $a.TRA + $a.Earnout
        $cashBridge = $valuationCash - $convertiblePrefund - $Inputs.CashReserve
        $rNew = $Rate
        if ($case.Moat) { $rNew = $Inputs.NewCapitalReturn }
        $pv = [decimal]0
        $discount = [decimal]1
        $rows = [System.Collections.Generic.List[object]]::new()
        $volume = $q4.Volume*$q4Blend + [decimal]$case.FY27Volume*$fy2027Blend
        $networkBps = ($q4.Volume*$q4.FeeBps*$q4Blend + [decimal]$case.FY27Volume*$case.FY27Fee*$fy2027Blend)/$volume
        $volumeNetBps = ($q4.NetPayments*10*$q4Blend + [decimal]$case.FY27Volume*$case.FY27Spread*$fy2027Blend)/$volume
        $baseTfs = $q4.Tfs*$q4Blend + [decimal]$case.FY27Tfs*$fy2027Blend
        $sub = $q4.Subscription*$q4Blend + [decimal]$case.FY27Sub*$fy2027Blend
        $firstTfs = $baseTfs
        $firstSub = $sub
        $preFade = $null
        $priorGross = [decimal]5059.1
        $siteIndex = [decimal]100
        $spendIndex = [decimal]100
        $attachIndex = [decimal]100
        $grossAfterShock = [decimal]0
        for ($period=1; $period -le 10; $period++) {
            $i = $period - 1
            $discount *= 1 + $Rate
            $paySiteGrowth = [decimal]$case.Sites[$i]
            $attachGrowth = [decimal]$case.Attach[$i]
            if ($period -ge 2) {
                $distanceFromMaturity = [decimal](10-$period)/9
                $paySiteGrowth += $Inputs.Footprint * ($distanceFromMaturity + [decimal]0.25)
                if ($id -eq 'B') { $attachGrowth *= $Inputs.CrossSell }
                $spendGrowth = [decimal]0.038
                if ($period -ge 9) { $spendGrowth = [decimal]0.033 }
                $siteIndex *= 1+$paySiteGrowth
                $spendIndex *= 1+$spendGrowth
                $attachIndex *= 1+$attachGrowth
                $volume *= (1+$paySiteGrowth)*(1+$spendGrowth)*(1+$attachGrowth)
                $networkBps = [decimal]$case.Fees[$i]
                $volumeNetBps = [decimal]$case.NetSpread[$i] + $Inputs.Spread * ([decimal]$period/10)
                $tfsBasketGrowth = [decimal]0.022
                $refundCommissionGrowth = [decimal]-0.005
                $baseTfs *= (1+[decimal]$case.RefundTrips[$i])*(1+$tfsBasketGrowth)*
                    (1+[decimal]$case.RefundValidation[$i])*(1+$refundCommissionGrowth)
                $sub *= (1+$paySiteGrowth)*(1+[decimal]$case.SoftwareAttach[$i])*(1+[decimal]0.008)
            }
            $observedVolume = $volume * [decimal]$cycleVolumes[$i]
            $network = $observedVolume * $networkBps * [decimal]$cycleGrossYields[$i] / 10
            $payNet = $observedVolume * $volumeNetBps * [decimal]$cycleGrossYields[$i] / 10
            $qualifiedTfs = $baseTfs * [decimal]$case.RefundPolicy[$i]
            $tfs = $qualifiedTfs * [decimal]$cycleRefundFactors[$i] *
                (1+($Inputs.TfsYield - 1)*([decimal]$period/10))
            $subscription = $sub * [decimal]$cycleSoftwareFactors[$i]
            $economicRev = $payNet + $tfs + $subscription
            $grossAfterShock = $economicRev + $network
            $merchantCommissionRatio = Interpolate $case.ResidsStart $case.ResidsP8 $case.ResidsEnd $period
            $corporateRatio = (Interpolate $case.OverheadStart $case.OverheadP8 $case.OverheadEnd $period) +
                $Inputs.Overhead * ([decimal]$period/10)
            $partnerCost = $payNet * $merchantCommissionRatio
            $riskCost = $observedVolume * ([decimal]1.75 + [decimal]$cycleExtraBadDebtBps[$i])/10
            $paymentSupport = $payNet * [decimal]0.137
            $tfsFacility = $qualifiedTfs * [decimal]0.255
            if ($id -eq 'D' -and $period -in 2,3,4,5) { $tfsFacility += $baseTfs * [decimal]0.065 }
            if ($period -in 3,4) { $tfsFacility *= [decimal]0.90 }
            $refundCost = $tfs * [decimal]0.33 + $tfsFacility
            $softwareDirect = $subscription * [decimal]0.55 + $sub*[decimal]0.085
            $payScale = $siteIndex/100
            $overhead = $economicRev * $corporateRatio
            if ($period -in 3,4) { $overhead += ($volume-$observedVolume)*$volumeNetBps/10*[decimal]0.12 }
            $integration = $economicRev * [decimal]$case.DealRatio * [decimal]0.80
            $sbc = $economicRev * $Inputs.SbcRatio
            $cashOperatingCost = $partnerCost+$riskCost+$paymentSupport+$refundCost+$softwareDirect+$overhead+$integration+$sbc
            $ebitda = $economicRev - $cashOperatingCost
            $shareTfsNormal = $qualifiedTfs / ($volume*$volumeNetBps/10+$qualifiedTfs+$sub)

            $capPhysical = ($volume*$networkBps/10*$([decimal]0.038) + $sub*[decimal]0.090) *
                ([decimal]0.60 + [decimal]0.40*[decimal]$cycleVolumes[$i])
            $capPhysical += $qualifiedTfs*[decimal]0.024*([decimal]0.60+[decimal]0.40*[decimal]$cycleRefundFactors[$i])
            $capSoftware = ($payNet*[decimal]0.060+$subscription*[decimal]0.060+$qualifiedTfs*[decimal]0.030)
            $capCAC = ($volume*$volumeNetBps/10*[decimal]0.042+$subscription*[decimal]0.020)
            $newDealSpend = $economicRev*[decimal]$case.DealRatio*$Inputs.DealSpending
            $capPhysical *= [decimal]$case.ScaleReinvestment*$Inputs.Reinvestment
            $capSoftware *= [decimal]$case.ScaleReinvestment*$Inputs.Reinvestment
            $capCAC *= [decimal]$case.ScaleReinvestment*$Inputs.Reinvestment
            $replacementAmort = $a.OtherIntangible*[decimal]0.36 + $capSoftware*[decimal]0.14
            $physicalDA = $a.Physical*[decimal]0.27 + $capPhysical*[decimal]0.09
            $cacAmort = $a.OriginationAsset*[decimal]0.28 + $capCAC*[decimal]0.045
            $acquiredDA = [decimal]$acquiredAmort[$i]+$paramountAmort + $newDealSpend*[decimal]0.16
            if ($period -eq 1) {
                $acquiredDA = $q4.AcquiredDA*$q4Blend+([decimal]$acquiredAmort[$i]+$paramountAmort)*$fy2027Blend+$newDealSpend*[decimal]0.16
            }
            if ($id -eq 'D' -and $period -ge 4) { $acquiredDA -= [decimal]30 }
            if ($acquiredDA -gt $a.AcquiredAssets+$newDealSpend*[decimal]0.55) { $acquiredDA=$a.AcquiredAssets+$newDealSpend*[decimal]0.55 }
            $da = $physicalDA+$replacementAmort+$cacAmort+$acquiredDA
            $ebit = $ebitda-$da
            if ($Mode -eq 'PreFade' -and $period -gt 8) {
                $ebit = $grossAfterShock*$preFade.OpMargin
                $da = $grossAfterShock*$preFade.DARatio
                $physicalDA = $da*$preFade.PhysDAShare
                $replacementAmort = $da*$preFade.SoftDAShare
                $cacAmort = $da*$preFade.CacDAShare
                $acquiredDA = $da-$physicalDA-$replacementAmort-$cacAmort
                $capPhysical = $grossAfterShock*$preFade.PhysRatio
                $capSoftware = $grossAfterShock*$preFade.SoftRatio
            }
            $nwcOpen = $a.Receivables+$a.Prepaids+$a.NetSettlement-$a.TradePayables-$a.Accrued
            $receivables = ($payNet*[decimal]0.155+$tfs*[decimal]0.79+$subscription*[decimal]0.13)*$Inputs.WorkingCapital
            if ($period -in 4,5) { $receivables += $tfs*[decimal]0.085*$Inputs.WorkingCapital }
            $prepaids = $economicRev*[decimal]0.052*$Inputs.WorkingCapital
            $netSettlement = $observedVolume*[decimal]0.047*$Inputs.WorkingCapital
            $tradePayable = $network*[decimal]0.246
            $accrued = $economicRev*[decimal]0.102
            $nwcClose = $receivables+$prepaids+$netSettlement-$tradePayable-$accrued
            if ($Mode -eq 'PreFade' -and $period -gt 8) {
                $requestedWC = $grossAfterShock*$preFade.WCRatio
                $receivables += $requestedWC-$nwcClose
                $nwcClose = $requestedWC
            }
            $deltaWC = $nwcClose-$nwcOpen
            $nopat = $ebit*(1-$Inputs.Tax)

            # Capitalized replacement integrations and checkout tools, driven by economic revenue.
            # The independent schedule ramps as the installed software estate ages.
            $networkRenewal = $economicRev * [decimal](@(0,0,0,0,0,0,.009,.022,.036,.052)[$i]) *
                [decimal]$case.ScaleReinvestment*$Inputs.Reinvestment
            # Capitalized replacement integrations/customs and re-onboarding, separately visible.
            $other = $capCAC+$newDealSpend+$networkRenewal
            $capex = $capPhysical+$capSoftware
            $netInvestment = $capex-$da+$deltaWC+$other

            $debtOpen = $a.Debt
            $baseInterestConditional = [decimal]$annualExistingInterest[$i]
            if ($period -le 5) { $interest = $debtOpen*$baseInterestConditional/$opening.Debt }
            else { $interest = $debtOpen*([decimal]$case.StableInterest+$Inputs.Refinancing) }
            $pretax = $ebit-$interest
            $normalBookTax = [decimal]0
            if ($pretax -gt 0) { $normalBookTax = $pretax*$Inputs.Tax }
            $cashTaxBase = $pretax+$acquiredDA*[decimal]0.70
            $cashTax = [decimal]0
            $taxShieldUse = [decimal]0
            if ($cashTaxBase -gt 0) {
                $cashTax = $cashTaxBase*$Inputs.Tax
                $taxShieldUse = [Math]::Min($a.TaxShieldRemaining, [Math]::Min([decimal]14, $cashTax*[decimal]0.26))
                $cashTax -= $taxShieldUse
            }
            $a.TaxShieldRemaining -= $taxShieldUse
            $nci = $tfs*[decimal]$case.NciRatio
            $prefDiv = [decimal]0
            if ($period -eq 1) { $prefDiv = $prefDividendQuarter*4 }
            if ($period -eq 2) { $prefDiv = $prefDividendQuarter*2 }
            $tra = [Math]::Min([decimal]$traPayments[$i], [decimal]$a.TRA)
            if ($cashTax -lt $tra -and $period -lt 10) { $tra = $cashTax }
            $earnout = [decimal]0
            if ($period -eq 1) { $earnout = [decimal]15 }
            if ($period -eq 2) { $earnout = $paramountExpectedEarnout*[decimal]0.40 }
            if ($period -eq 3) { $earnout = $paramountExpectedEarnout*[decimal]0.60 }
            $accountingCommon = $pretax-$normalBookTax-$nci-$prefDiv
            $normalizedCommon = $pretax-$cashTax-$nci-$prefDiv
            $cashClaims = $tra+$earnout
            $borrowing = $netInvestment*$debtShare
            $creditEbitda = $ebitda+$integration
            $incrementalCapacity = [Math]::Max([decimal]0, $steadyDebtCap*$creditEbitda-$debtOpen)
            if ($borrowing -gt 0) {
                $borrowing = [Math]::Min($borrowing, $incrementalCapacity)
                $borrowing = [Math]::Min($borrowing, $netInvestment*[decimal]$case.ReinvestDebtCap)
            }
            if ($Mode -eq 'NoBorrow' -and $borrowing -gt 0) { $borrowing = [decimal]0 }
            if ($period -in 6,7) {
                $refinancedDebtCapacity = $creditEbitda*[decimal]$case.CreditCap
                $borrowing = [Math]::Min($borrowing, $refinancedDebtCapacity-$debtOpen)
            }
            if ($borrowing -lt -$debtOpen) { $borrowing = -$debtOpen }
            $fcfe = $normalizedCommon-$netInvestment+$borrowing-$cashClaims
            $pv += $fcfe/$discount

            $impairment = [decimal]0
            if ($id -eq 'D' -and $period -eq 4) { $impairment = [decimal]650 }

            $capitalPhysical = $a.Physical+$capPhysical-$physicalDA
            $capitalSoftware = $a.OtherIntangible+$capSoftware+$networkRenewal-$replacementAmort
            $capitalOrigination = $a.OriginationAsset+$capCAC-$cacAmort
            $a.AcquiredAssets += $newDealSpend*[decimal]0.55-$acquiredDA
            $a.Goodwill += $newDealSpend*[decimal]0.45-$impairment
            $a.Physical = $capitalPhysical
            $a.OtherIntangible = $capitalSoftware
            $a.OriginationAsset = $capitalOrigination
            $a.Receivables = $receivables
            $a.Prepaids = $prepaids
            $a.NetSettlement = $netSettlement
            $a.TradePayables = $tradePayable
            $a.Accrued = $accrued
            $a.Debt += $borrowing
            $a.TRA -= $tra
            $a.Earnout -= $earnout
            # Cash tax book-to-cash difference adjusts the deferred-tax asset. The opening
            # balance is netted in invested capital. It is not added to shareholder value.
            $deferredTaxChange = $cashTax-$normalBookTax
            $a.TaxAsset += $deferredTaxChange
            $a.BookEquity += $pretax-$normalBookTax-$fcfe-$nci-$prefDiv-$impairment
            $operatingAssets = $a.MinimumCash+$receivables+$prepaids+$netSettlement+
                $a.Physical+$a.OtherIntangible+$a.OriginationAsset+$a.AcquiredAssets+
                $a.Goodwill+$a.TaxAsset+$a.OtherAssets+$a.RightOfUse
            $operatingLiabilities = $tradePayable+$accrued+$a.TaxLiability+$a.OtherLiabilities+$a.OperatingLeaseLiability
            $balanceError = $operatingAssets-$operatingLiabilities-$a.TRA-$a.Earnout-$a.Debt-$a.BookEquity
            if ([Math]::Abs($balanceError) -gt [decimal]0.0001) {
                throw "Balance failure $id/$period at $balanceError"
            }
            if ($period -eq 8) {
                $preFade = @{
                    OpMargin=$ebit/$grossAfterShock; DARatio=$da/$grossAfterShock
                    PhysDAShare=$physicalDA/$da; SoftDAShare=$replacementAmort/$da; CacDAShare=$cacAmort/$da
                    PhysRatio=$capPhysical/$grossAfterShock; SoftRatio=$capSoftware/$grossAfterShock
                    CacRatio=$capCAC/$grossAfterShock; DealRatio=$newDealSpend/$grossAfterShock
                    RenewalRatio=$networkRenewal/$grossAfterShock; WCRatio=$nwcClose/$grossAfterShock
                }
            }
            $rows.Add([pscustomobject][ordered]@{
                ID=$id; Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
                SiteIndex=$siteIndex; SpendIndex=$spendIndex; AttachIndex=$attachIndex; Volume=$observedVolume; NormalVolume=$volume
                NetworkBps=$networkBps; NetBps=$volumeNetBps; PaymentGross=$network+$payNet
                Tfs=$tfs; Software=$subscription; Gross=$grossAfterShock; NetRevenue=$economicRev; Network=$network
                GrossGrowth=$grossAfterShock/$priorGross-1; PartnerCosts=$partnerCost; PaymentRisk=$riskCost
                PaymentSupport=$paymentSupport; TfsCosts=$refundCost; SoftwareCosts=$softwareDirect; Overhead=$overhead
                Integration=$integration; SBC=$sbc; EBITDA=$ebit+$da; OperatingProfit=$ebit; OpMargin=$ebit/$grossAfterShock
                NetMargin=$ebit/$economicRev; Interest=$interest; BookTax=$normalBookTax; CashTax=$cashTax
                NCI=$nci; PreferredDividend=$prefDiv; AccountingCommon=$accountingCommon; NormalizedCommon=$normalizedCommon; NetCommonAfterClaims=$normalizedCommon-$cashClaims
                PhysicalDA=$physicalDA; SoftwareAmort=$replacementAmort; CACAmort=$cacAmort
                AcquiredAmort=$acquiredDA; DA=$da; PhysicalCapex=$capPhysical; SoftwareCapex=$capSoftware; Capex=$capex
                WCInvestment=$deltaWC; CAC=$capCAC; Acquisitions=$newDealSpend; ReinvestmentRenewal=$networkRenewal
                OtherReinvestment=$other; NetInvestment=$netInvestment; DebtOpen=$debtOpen; NetBorrowing=$borrowing
                TRA=$tra; Earnouts=$earnout; FCFE=$fcfe; PV=$fcfe/$discount; NOPAT=$nopat
                CashOperating=$a.MinimumCash; Receivables=$receivables; Prepaids=$prepaids; NetSettlement=$netSettlement
                TradePayables=$tradePayable; Accrued=$accrued; NetWorkingCapital=$nwcClose
                NetPhysical=$a.Physical; NetInternalTools=$a.OtherIntangible; NetCAC=$a.OriginationAsset
                NetAcquiredIntangibles=$a.AcquiredAssets; Goodwill=$a.Goodwill; Impairment=$impairment
                DeferredTaxAsset=$a.TaxAsset; OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities
                DebtClose=$a.Debt; TRAClosing=$a.TRA; EarnoutClosing=$a.Earnout; EquityClose=$a.BookEquity; BalanceError=$balanceError
            })
            $priorGross = $grossAfterShock
        }
        $last = $rows[9]
        $growthFactor = 1+$Inputs.Growth
        $termEbit = $last.OperatingProfit*$growthFactor
        $termNci = $last.NCI*$growthFactor
        $terminalInterest = $last.DebtClose*([decimal]$case.StableInterest+$Inputs.Refinancing)
        $terminalTax = ($termEbit-$terminalInterest+$last.AcquiredAmort*$growthFactor*[decimal]0.70)*$Inputs.Tax
        if ($terminalTax -lt 0) { $terminalTax=[decimal]0 }
        $termCommon = $termEbit-$terminalInterest-$terminalTax-$termNci
        $termNopat = $termEbit*(1-$Inputs.Tax)
        $termInv = $Inputs.Growth/$rNew*$termNopat
        if ($Mode -eq 'PreFade') {
            # Keep P8 level ratios, with normalized P10 growth applied to operating WC.
            $terminalGross = $last.Gross*$growthFactor
            $termInv = ($preFade.PhysRatio+$preFade.SoftRatio+($last.OtherReinvestment/$last.Gross)-
                $preFade.DARatio)*$terminalGross +
                $last.Gross*$Inputs.Growth*$preFade.WCRatio
        }
        $termDebtBorrowing = [Math]::Min($termInv*$debtShare, $termInv*[decimal]$case.ReinvestDebtCap)
        $termDebtBorrowing = [Math]::Min($termDebtBorrowing, $last.DebtClose*$Inputs.Growth)
        if ($Mode -eq 'NoBorrow') { $termDebtBorrowing = [Math]::Min([decimal]0, $termDebtBorrowing) }
        $termFcfe = $termCommon-$termInv+$termDebtBorrowing
        $termValue = $termFcfe/($Rate-$Inputs.Growth)
        $termPV = $termValue/$discount
        # For any remaining TRA cash obligations, conservatively deduct their undiscounted P10 balance at P10.
        $claimsPV = ($last.TRAClosing+$last.EarnoutClosing)/$discount
        $equity = $pv+$termPV+$cashBridge-$claimsPV
        $value = [Math]::Max([decimal]0,$equity/$shares)
        $weighted += $case.Probability*$value
        $answers[$id] = [pscustomobject][ordered]@{
            ID=$id; Name=$case.Name; Probability=$case.Probability; Value=$value
            Unfloored=$equity/$shares; Equity=$equity; P5=$rows[4].Gross; P10=$last.Gross; P10Growth=$last.GrossGrowth;
            P5Gap=$rows[4].Gross/[decimal]$periodTargets[$id][0]-1; P10Gap=$last.Gross/[decimal]$periodTargets[$id][1]-1;
            P10Margin=$last.OpMargin; ForePV=$pv; TermPV=$termPV; Excess=$cashBridge; ClaimsPV=$claimsPV
            R=$rNew; TerminalRevenue=$last.Gross*$growthFactor; TerminalEBIT=$termEbit; TerminalInterest=$terminalInterest
            TerminalTax=$terminalTax; TerminalNCI=$termNci; TerminalNI=$termCommon
            TerminalNOPAT=$termNopat; TerminalInvestment=$termInv; ReinvestmentRate=$termInv/$termNopat
            TerminalBorrowing=$termDebtBorrowing; TerminalFCFE=$termFcfe; TerminalValue=$termValue
            OpenEquity=$openingBookEquity; OpenInvestedCapital=$openInvestedCapital; Schedule=$rows.ToArray()
        }
    }
    return [pscustomobject]@{ Weighted=$weighted; Outcomes=$answers }
}

$initialCheck = [decimal]121
foreach ($checkPeriod in 1..2) { $initialCheck /= [decimal]1.10 }
if ($initialCheck -ne 100) { throw 'Decimal discount check failed.' }
$probability = [decimal]0
foreach ($case in $cases.Values) { $probability += $case.Probability }
if ($probability -ne 1) { throw 'Probabilities do not add to one.' }
$base = Get-Scenarios $assumptions $discountRate
$lowRate = Get-Scenarios $assumptions ($discountRate-[decimal]0.01)
$highRate = Get-Scenarios $assumptions ($discountRate+[decimal]0.01)
$zeroBorrow = Get-Scenarios $assumptions $discountRate 'NoBorrow'
$preFadeResult = Get-Scenarios $assumptions $discountRate 'PreFade'
$sensitivities = foreach ($id in $cases.Keys) {
    [pscustomobject]@{ ID=$id; RateMinus=$lowRate.Outcomes[$id].Value; RatePlus=$highRate.Outcomes[$id].Value;
        NoBorrow=$zeroBorrow.Outcomes[$id].Value; PreFade=$preFadeResult.Outcomes[$id].Value }
}
$screen = foreach ($item in $ranges.Keys) {
    $endpoints = $ranges[$item]
    $lo = (@{} + $assumptions)
    $hi = (@{} + $assumptions)
    $lo[$item] = [decimal]$endpoints[0]
    $hi[$item] = [decimal]$endpoints[1]
    $loValue = (Get-Scenarios $lo $discountRate).Weighted
    $hiValue = (Get-Scenarios $hi $discountRate).Weighted
    [pscustomobject]@{
        Input=$item; Base=$assumptions[$item]; Low=$lo[$item]; High=$hi[$item]
        WeightedLow=$loValue; WeightedHigh=$hiValue; Width=[Math]::Abs($hiValue-$loValue)
    }
}
$screen = $screen | Sort-Object Width -Descending
$summary = $base.Outcomes.Values | Select-Object ID,Name,Probability,Value,Unfloored,Equity,P5,P10,P5Gap,P10Gap,P10Growth,P10Margin,ForePV,TermPV,Excess,ClaimsPV,R,TerminalRevenue,TerminalEBIT,TerminalInterest,TerminalTax,TerminalNCI,TerminalNI,TerminalNOPAT,TerminalInvestment,ReinvestmentRate,TerminalBorrowing,TerminalFCFE,TerminalValue,OpenEquity,OpenInvestedCapital,PreFloorRecovery
Write-Output 'Decimal check: 121 / 1.10 / 1.10 = 100'
Write-Output "Treasury=$treasury ERP=$erp r=$discountRate Diluted=$shares L=$debtShare Excess=$excess OpeningCash=$valuationCash"
Write-Output ('Probability weighted value: {0:F4}' -f $base.Weighted)
$summary | Format-Table ID,Probability,Value,Unfloored,P5,P10,P10Growth,P10Margin,ForePV,TermPV -AutoSize
$screen | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize
if ($Export) {
    $suffix = 'final'
    if ($Initial) { $suffix='initial' }
    $summary | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-values-$suffix.csv")
    $screen | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-evidence-screen-$suffix.csv")
    $sensitivities | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-sensitivities-$suffix.csv")
    $allSchedules = foreach ($id in @('A','B','C','D')) {
        $base.Outcomes[$id].Schedule
    }
    $allSchedules | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "02-model-schedules-$suffix.csv")
}


