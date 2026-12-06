# Veeva owner cash flow valuation as of 2026-11-30. USD millions and millions of shares.
# Re-run with: powershell -NoProfile -File .\03-model-dcf.ps1
# Inputs are raw filings and explicit scenario judgments. Forecast rates use percentages
# in the input arrays. All calculations use System.Decimal.
param([switch] $Compact)
$ErrorActionPreference = 'Stop'

$valuationDate = [datetime]'2026-11-30'
$treasury10Y = [decimal]0.0493
$impliedErp = [decimal]0.0441
$shares = [decimal]164.621850
$fundedDebt = [decimal]0
$debtCoupon = [decimal]0
$longRunMoatReturn = [decimal]0.18
$preFadeYear = 5
$cashMonths = [decimal]1
$taxRatesPct = @(24.0, 24.0, 24.25, 24.5, 24.5, 24.5, 24.5, 24.5, 24.5, 24.5)
$taxCreditUse = @(12, 10, 8, 6, 4, 0, 0, 0, 0, 0)
$openingCreditAsset = [decimal]40
$foreignCashReserve = [decimal]102
$separateNewClaimsRecovery = [decimal]0

# Filed FY26 10-K, FY27 Q2 10-Q and prior-year FY26 Q3 10-Q. Dollar inputs are USDm.
$fy26Revenue = [decimal]3195.311
$ttmRevenue = [decimal]3458.098
$ttmEbit = [decimal]1034.859
$ttmSbc = [decimal]494.589
$ttmDa = [decimal]40.482
$ttmCashOpex = $ttmRevenue - $ttmEbit - $ttmSbc - $ttmDa
$fy26TaxRate = [decimal]0.2391
$fy26EbitBeforeSettlement = [decimal]946.996
$fy26Cfo = [decimal]1415.225
$fy26Capex = [decimal]29.131
$fy26Da = [decimal]37.972
$fy26H1Capex = [decimal]12.213
$fy26Q3Revenue = [decimal]811.236
$fy26Q3Cfo = [decimal]192.787
$fy26NineMonthCfo = [decimal]1308.378
$fy26NineMonthCapex = [decimal]22.102
$fy27HalfCashRepurchase = [decimal]472.673
$fy27HalfOptionExercise = [decimal]17.143
$fy27HalfEquityWithholding = [decimal]66.304
$unverifiedStubAcquisitionCash = [decimal]0
$unverifiedStubMarketValueMovement = [decimal]0
$julCash = [decimal]1812.012
$julInvestments = [decimal]5430.935
$julEquity = [decimal]7431.449
$jan26Liquidity = [decimal]6560.814
$jan25Liquidity = [decimal]5150.227
$jan26Equity = [decimal]7214.752
$jan25Equity = [decimal]5832.373
$jan26CashOpex = $fy26Revenue - [decimal]916.369 - [decimal]472.703 - $fy26Da
$jan25CashOpex = [decimal]2746.619 - [decimal]691.435 - [decimal]437.350 - [decimal]39.383
$julPpe = [decimal]79.483
$julGoodwill = [decimal]492.991
$julIntangibles = [decimal]55.647
$julOtherLongAssets = [decimal]60.470
$julCommissions = [decimal]27.835
$julRestrictedCash = [decimal]2.309
$julLeaseAsset = [decimal]129.320
$julLeaseLiability = [decimal]151.695
$julDeferredTaxAsset = [decimal]268.250
$julDeferredTaxLiability = [decimal]2.056
$julTaxPayable = [decimal]3.018
$julOtherLongLiabilities = [decimal]33.708
$priorOctOpCurrentAssets = [decimal]314.227 + [decimal]57.549 + [decimal]102.777
$priorOctTradeLiabilities = [decimal]32.671 + [decimal]41.485 + [decimal]31.707
$priorOctDeferredRevenue = [decimal]822.466
$priorJanOpCurrentAssets = [decimal]1259.737 + [decimal]50.609 + [decimal]126.470
$priorJanTradeLiabilities = [decimal]37.644 + [decimal]45.857 + [decimal]45.885
$priorJanDeferredRevenue = [decimal]1488.819

# FY27 guidance bridge. Q3 upper end of guidance; Q4 subscription is a judgment.
# Product line order: Commercial subscription; Development & Quality subscription;
# Commercial services; Development & Quality services.
$fy27GuideLow = [decimal]3682
$fy27GuideHigh = [decimal]3687
$fy27Q3Revenue = [decimal]935
$fy27Q3Subscription = [decimal]782
$fy27Q4Subscription = [decimal]795
$fy27HalfProduct = [decimal[]]@(685.255, 811.684, 117.315, 196.657)
$q2CommercialSubscriptionShare = [decimal]347.389 / [decimal]766.764
$q2CommercialServiceShare = [decimal]59.742 / [decimal]161.199
$fy27ManagementAdjustedEbit = [decimal]1640
$fy27HalfSbc = [decimal]256.062
$fy27Q2Sbc = [decimal]136.803
$fy27HalfPurchasedAmort = [decimal]7.067
$fy27Q2PurchasedAmort = [decimal]4.062

# Core growth paths (total rates, percent). P1 figures are FY28 versus reconstructed FY27.
# Net commercial growth can reflect retained seat/volume, price, product attach and churn.
# Changes in services reflect project activity, consulting, support and automation substitution.
$growthA = @{
    CS = @(11, 10, 9, 8, 7, 6, 5.25, 4.75, 4.25, 3.75)
    DS = @(17, 16, 14, 12.5, 11, 9, 7.5, 6, 5, 4.25)
    CV = @(8, 6, 3, 1, 0, 2, 3, 3.5, 3.5, 3.5)
    DV = @(13, 11, 9, 8, 7, 6, 5, 4.5, 4, 3.5)
}
$growthB = @{
    CS = @(11, 10, 9, 8, 7, 6, 5.25, 4.75, 4.25, 3.75)
    DS = @(17, 16, 14, 12.5, 11, 9, 7.5, 6, 5, 4.25)
    CV = @(7, 4, 1, -1, -1, 1, 2.5, 3, 3.25, 3.5)
    DV = @(12, 9, 7, 5, 4, 4, 4, 4, 3.75, 3.5)
}
$growthC = @{
    CS = @(8, 4, 0, -4, -2, 2, 3, 3.5, 3.5, 3.5)
    DS = $growthA.DS
    CV = @(7, 3, -2, -5, -3, 1, 2, 3, 3, 3)
    DV = $growthA.DV
}
$growthD = @{
    CS = @(8, 4, 1, -4, -5, -3, 0, 1, 2, 2)
    DS = @(15, 11, 6, 0, -5, -4, -1, 1, 2, 2.5)
    CV = @(7, 2, -1, -5, -6, -3, -1, 1, 1.5, 2)
    DV = @(11, 7, 2, -3, -6, -4, -1, 1, 2, 2)
}

# P1, P3, P5, P7 and P10 cost and balance-sheet anchors. Linear interpolation.
# SG/VG/NG are gross margins on core subscriptions, core services and new line.
# RD/SM/GA are total-revenue ratios after SBC. SBC is embedded across the lines.
# CA and CL scale core working capital including new business, excluding minimum cash.
# CL is allocated between trade accruals and deferred revenue.
# CX/DA/OR are capex, D&A and other cash reinvestment as shares of total revenue.
$years = @(1, 3, 5, 7, 10)
$cases = [ordered]@{
    A = @{Name='Suite Expansion'; P=[decimal]0.45; G=[decimal]0.0325; Moat=$true; Growth=$growthA
        SG=@(86.3,87.3,88,87.6,87); VG=@(18.5,20,22,21,20); NG=@(0,0,0,0,0)
        RD=@(23.7,22.2,20.8,20.8,21); SM=@(13.1,12.3,11.4,11.7,12); GA=@(8,7.3,6.6,6.8,7)
        CA=@(24.5,24,23.5,23.5,23.5); CL=@(36,36,36,35.5,35)
        CX=@(0.85,0.9,0.95,1,1.05); DA=@(1.2,1.15,1.1,1.08,1.05); OR=@(0.7,0.65,0.6,0.6,0.6)
    }
    B = @{Name='Labor Automation'; P=[decimal]0.15; G=[decimal]0.0325; Moat=$true; Growth=$growthB
        SG=@(86.2,87,87.8,87.6,87); VG=@(18.3,19,20.5,20.5,20); NG=@(50,60,69,73,73)
        RD=@(24.4,24.2,22.9,22.4,22); SM=@(13.3,13.2,12.4,12.3,12.3); GA=@(8.1,7.5,6.9,6.8,7)
        CA=@(24.5,24.8,24.8,24,24); CL=@(35.8,35.5,35.5,35.5,35)
        CX=@(1,1.15,1.25,1.25,1.2); DA=@(1.22,1.25,1.3,1.3,1.2); OR=@(1.2,1.4,1.2,1,0.9)
        Units=@(20,65,150,290,450,600,740,850,930,990); UnitFee=[decimal]0.8
    }
    C = @{Name='Commercial Fragmentation'; P=[decimal]0.25; G=[decimal]0.03; Moat=$true; Growth=$growthC
        SG=@(85.8,85.7,85.2,85.8,86); VG=@(17.8,18,17,18.5,19.5); NG=@(0,0,0,0,0)
        RD=@(23.9,23.1,22.2,21.6,21.4); SM=@(13.6,13.9,14,13.2,12.8); GA=@(8,7.6,7.5,7.1,7)
        CA=@(24.7,25.2,25.5,25,24.8); CL=@(35.5,34.5,33.5,33.3,33)
        CX=@(0.9,1,1.05,1.05,1.05); DA=@(1.2,1.15,1.13,1.08,1.05); OR=@(0.7,0.7,0.65,0.6,0.5)
    }
    D = @{Name='Workflow Displacement'; P=[decimal]0.09; G=[decimal]0.02; Moat=$false; Growth=$growthD
        SG=@(85.8,83.8,80,78.5,78); VG=@(17.5,16,13,13,14.5); NG=@(0,0,0,0,0)
        RD=@(24.2,25,25,24.2,23); SM=@(13.6,14.5,15.2,14.2,13.5); GA=@(8.1,8,8.5,8,7.8)
        CA=@(24.8,25.5,26.5,27,27); CL=@(35.5,33,30,28.5,28)
        CX=@(0.95,1.15,1.2,1.05,0.9); DA=@(1.22,1.25,1.25,1.1,0.9); OR=@(0.45,0.4,0.35,0.35,0.35)
    }
    E = @{Name='Horizontal CRM'; P=[decimal]0.05; G=[decimal]0.0325; Moat=$true; Growth=$growthA
        SG=@(86.3,87.2,87.9,87.5,87); VG=@(18.3,19.5,21.5,21,20); NG=@(35,50,62,68,73)
        RD=@(24.2,24.4,23.2,22.2,21.8); SM=@(13.4,14.1,14.3,13.9,13.4); GA=@(8.1,7.7,7.1,7,7.1)
        CA=@(24.6,25,25.5,25.5,25.3); CL=@(35.8,35.6,35.5,35,34.5)
        CX=@(0.95,1.1,1.2,1.2,1.15); DA=@(1.2,1.22,1.25,1.2,1.15); OR=@(0.9,1,1.05,0.95,0.85)
        Units=@(0,12,45,110,215,360,520,685,830,950); UnitFee=[decimal]0.75
    }
}

function Sum-Decimal([decimal[]] $Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Get-Rate([object[]] $Anchors, [int] $Period) {
    for ($index = 1; $index -lt $years.Count; $index++) {
        if ($Period -le $years[$index]) {
            $start = [decimal]$Anchors[$index - 1]
            $end = [decimal]$Anchors[$index]
            $fraction = [decimal]($Period - $years[$index - 1]) / [decimal]($years[$index] - $years[$index - 1])
            return ($start + ($end - $start) * $fraction) / [decimal]100
        }
    }
    throw 'Period outside anchor years.'
}

function Get-ProductSplit([decimal] $Revenue, [decimal] $Subscription) {
    $services = $Revenue - $Subscription
    return @(
        $Subscription * $q2CommercialSubscriptionShare
        $Subscription * (1 - $q2CommercialSubscriptionShare)
        $services * $q2CommercialServiceShare
        $services * (1 - $q2CommercialServiceShare)
    )
}

$knownDiscount = [decimal]1.10 * [decimal]1.10
if ($knownDiscount -ne [decimal]1.21 -or ([decimal]1 / [decimal]8) -ne [decimal]0.125) {
    throw 'Known input discount and division check failed.'
}
$r = $treasury10Y + $impliedErp
$fy27Revenue = ($fy27GuideLow + $fy27GuideHigh) / [decimal]2
$fy27Q4Revenue = $fy27Revenue - (Sum-Decimal $fy27HalfProduct) - $fy27Q3Revenue
$fy26Q4Revenue = $fy26Revenue - [decimal]2359.360
$q3Product = Get-ProductSplit $fy27Q3Revenue $fy27Q3Subscription
$q4Product = Get-ProductSplit $fy27Q4Revenue $fy27Q4Subscription
$fullProduct = @(for ($i = 0; $i -lt 4; $i++) { $fy27HalfProduct[$i] + $q3Product[$i] + $q4Product[$i] })
if ([math]::Abs([decimal]((Sum-Decimal $fullProduct) - $fy27Revenue)) -gt [decimal]0.000001) {
    throw 'Historic revenue split did not reconcile.'
}

$oneThird = [decimal]1 / [decimal]3
$twoThirds = [decimal]2 / [decimal]3
$fiveSixths = [decimal]5 / [decimal]6
$stubQ3Scale = $fy27Q3Revenue / $fy26Q3Revenue
$stubQ4Scale = $fy27Q4Revenue / $fy26Q4Revenue
$preDateCfo = $fy26Q3Cfo * $stubQ3Scale + ($fy26Cfo - $fy26NineMonthCfo) * $stubQ4Scale * $oneThird
$preDateCapex = ($fy26NineMonthCapex - $fy26H1Capex) * $stubQ3Scale +
    ($fy26Capex - $fy26NineMonthCapex) * $stubQ4Scale * $oneThird
$preDateEquityFlows = ($fy27HalfOptionExercise - $fy27HalfCashRepurchase - $fy27HalfEquityWithholding) * $twoThirds
$preDateCashChange = $preDateCfo - $preDateCapex + $preDateEquityFlows - $unverifiedStubAcquisitionCash + $unverifiedStubMarketValueMovement
$operatingCash = $ttmCashOpex / [decimal]12 * $cashMonths
$julLiquidity = $julCash + $julInvestments
$excess = $julLiquidity + $preDateCashChange - $operatingCash - $foreignCashReserve
$investedCapitalJuly = $julEquity + $fundedDebt - $julLiquidity + $operatingCash
$l = $fundedDebt / $investedCapitalJuly
$jan26Ic = $jan26Equity - $jan26Liquidity + $jan26CashOpex / [decimal]12 * $cashMonths
$jan25Ic = $jan25Equity - $jan25Liquidity + $jan25CashOpex / [decimal]12 * $cashMonths
$historicalRoic = $fy26EbitBeforeSettlement * (1 - $fy26TaxRate) / (($jan26Ic + $jan25Ic) / [decimal]2)

# Opening November balance is an operating-only pro forma. Historical November is
# interpolated from October and January before scaling to FY27 sales.
$stubScale = $fy27Revenue / $fy26Revenue
$openingCurrent = ($priorOctOpCurrentAssets * $twoThirds + $priorJanOpCurrentAssets * $oneThird) * $stubScale
$openingTrade = ($priorOctTradeLiabilities * $twoThirds + $priorJanTradeLiabilities * $oneThird) * $stubScale
$openingDeferred = ($priorOctDeferredRevenue * $twoThirds + $priorJanDeferredRevenue * $oneThird) * $stubScale
$openingTradeShare = $openingTrade / ($openingTrade + $openingDeferred)
$openingWorking = $operatingCash + $openingCurrent - $openingTrade - $openingDeferred
$stubDa = $ttmDa * $oneThird
$openingLongAssets = $julPpe + $julGoodwill + $julIntangibles + $julOtherLongAssets - $julRestrictedCash +
    $julCommissions + $preDateCapex - $stubDa + $unverifiedStubAcquisitionCash
$otherFixedTaxAsset = $julDeferredTaxAsset - $openingCreditAsset
$fixedLiabilities = $julLeaseLiability + $julDeferredTaxLiability + $julTaxPayable + $julOtherLongLiabilities
$openingAssets = $operatingCash + $openingCurrent + $openingLongAssets + $julLeaseAsset + $julDeferredTaxAsset
$openingLiabilities = $openingTrade + $openingDeferred + $fixedLiabilities
$openingEquity = $openingAssets - $openingLiabilities - $fundedDebt
$minCashRatio = $operatingCash / $fy27Revenue

function Invoke-Case([hashtable] $Case, [decimal] $Rate, [decimal] $DebtShare, [object[]] $FrozenAgainst) {
    $holdRatios = $null -ne $FrozenAgainst -and $FrozenAgainst.Count -gt 0
    $path = [System.Collections.Generic.List[object]]::new()
    $product = $fullProduct.Clone()
    $priorTotal = $fy27Revenue
    $priorWork = $openingWorking
    $longAssets = $openingLongAssets
    $equity = $openingEquity
    $creditBalance = $openingCreditAsset
    $debt = $fundedDebt
    $discount = [decimal]1
    $pv = [decimal]0
    $g = $Case.G
    $terminalReturn = if ($Case.Moat) { $longRunMoatReturn } else { $Rate }
    # Hold the explicit forecast fixed in the discount-rate runs. D only earns
    # the selected discount rate on new terminal capital when no moat remains.
    $explicitMatureReturn = if ($Case.Moat) { $longRunMoatReturn } else { $r }
    $productGrowthKeys = @('CS','DS','CV','DV')
    $p5Margin = [decimal]0

    for ($period = 1; $period -le 10; $period++) {
        for ($i = 0; $i -lt 4; $i++) {
            $lineGrowth = [decimal]$Case.Growth[$productGrowthKeys[$i]][$period - 1] / [decimal]100
            $product[$i] *= 1 + $lineGrowth
            if ($period -eq 1) {
                $product[$i] = $q4Product[$i] * $twoThirds + $product[$i] * $fiveSixths
            }
        }
        $newRevenue = [decimal]0
        if ($Case.ContainsKey('Units')) { $newRevenue = [decimal]$Case.Units[$period - 1] * $Case.UnitFee }
        $coreSub = $product[0] + $product[1]
        $coreServices = $product[2] + $product[3]
        $revenue = $coreSub + $coreServices + $newRevenue
        $actualGrowth = $revenue / $priorTotal - 1
        $ratioYear = $period
        $freeze = $holdRatios -and $period -gt $preFadeYear
        if ($freeze) { $ratioYear = $preFadeYear }

        $subCost = $coreSub * (1 - (Get-Rate $Case.SG $period))
        $serviceCost = $coreServices * (1 - (Get-Rate $Case.VG $period))
        $newCost = $newRevenue * (1 - (Get-Rate $Case.NG $period))
        $gross = $revenue - $subCost - $serviceCost - $newCost
        $research = $revenue * (Get-Rate $Case.RD $period)
        $sales = $revenue * (Get-Rate $Case.SM $period)
        $admin = $revenue * (Get-Rate $Case.GA $period)
        if ($freeze) {
            # Attribute the aggregate margin freeze to operating expenses.
            $admin = $gross - $research - $sales - $revenue * $p5Margin
        }
        $ebit = $gross - $research - $sales - $admin
        $margin = $ebit / $revenue
        if ($period -eq $preFadeYear) { $p5Margin = $margin }
        $interest = $debt * $debtCoupon
        $pretax = $ebit - $interest
        $taxRate = [decimal]$taxRatesPct[$period - 1] / [decimal]100
        $bookTax = $pretax * $taxRate
        $credit = [decimal]$taxCreditUse[$period - 1]
        if ($credit -gt $creditBalance -or $credit -gt $bookTax) {
            throw 'Credit usage exceeds available asset or current tax.'
        }
        $creditBalance -= $credit
        $cashTax = $bookTax - $credit
        $ni = $pretax - $cashTax
        $nopat = $ebit * (1 - $taxRate)

        $endCash = $revenue * $minCashRatio
        $endCurrent = $revenue * (Get-Rate $Case.CA $ratioYear)
        $endTrade = $revenue * (Get-Rate $Case.CL $ratioYear) * $openingTradeShare
        $endDeferred = $revenue * (Get-Rate $Case.CL $ratioYear) - $endTrade
        $endWork = $endCash + $endCurrent - $endTrade - $endDeferred
        $wc = $endWork - $priorWork
        $capex = $revenue * (Get-Rate $Case.CX $ratioYear)
        $da = $revenue * (Get-Rate $Case.DA $ratioYear)
        $baseOther = $revenue * (Get-Rate $Case.OR $period)
        # Progressively fund the late-stage cash required for new products/assets
        # or acquired capabilities after the ordinary expense base. At P10 the
        # base case reaches the economic retention rate used at P11.
        $replacementCash = [decimal]0
        if ($freeze) {
            $replacementCash = $FrozenAgainst[$period - 1].GrowthOther
        } elseif ($period -gt $preFadeYear) {
            $phase = [decimal]($period - $preFadeYear) / [decimal](10 - $preFadeYear)
            $baseWorkingLevel = $endCash + $revenue * ((Get-Rate $Case.CA $period) - (Get-Rate $Case.CL $period))
            $growthWorking = $baseWorkingLevel * $g / (1 + $g)
            $baseCapexNet = $revenue * ((Get-Rate $Case.CX $period) - (Get-Rate $Case.DA $period))
            $extraNeeded = ($g / $explicitMatureReturn) * $nopat - $baseOther - $baseCapexNet - $growthWorking
            if ($period -eq 10) {
                $extraNeeded = ($g / $explicitMatureReturn) * $nopat - $baseOther - ($capex - $da + $wc)
            }
            if ($extraNeeded -gt 0) { $replacementCash = $extraNeeded * $phase }
        }
        $other = $baseOther + $replacementCash
        $investment = $capex - $da + $wc + $other
        $borrowing = $DebtShare * $investment
        $debt += $borrowing
        $owner = $ni - $investment + $borrowing
        $discount *= 1 + $Rate
        $periodPv = $owner / $discount
        $pv += $periodPv

        $longAssets += $capex - $da + $other
        $endTaxAssets = $otherFixedTaxAsset + $creditBalance
        $assets = $endCash + $endCurrent + $longAssets + $julLeaseAsset + $endTaxAssets
        $liabilities = $endTrade + $endDeferred + $fixedLiabilities + $debt
        $equity += ($pretax - $bookTax) - $owner
        if ([math]::Abs([decimal]($assets - $liabilities - $equity)) -gt [decimal]0.000001 -or $longAssets -lt 0) {
            throw "Operating balance sheet failed for $($Case.Name), period $period."
        }
        $path.Add([pscustomobject]@{
            P=$period; Date=$valuationDate.AddYears($period)
            CS=$product[0]; DS=$product[1]; CV=$product[2]; DV=$product[3]; New=$newRevenue
            Rev=$revenue; Growth=$actualGrowth; SubCost=$subCost; ServiceCost=$serviceCost; NewCost=$newCost
            Gross=$gross; RD=$research; SM=$sales; GA=$admin; EBIT=$ebit; Margin=$margin
            Interest=$interest; Pretax=$pretax; BookTax=$bookTax; Credit=$credit; CashTax=$cashTax
            NI=$ni; NOPAT=$nopat; DA=$da; Capex=$capex; WC=$wc; BaseOther=$baseOther
            GrowthOther=$replacementCash; Other=$other; NetInv=$investment; Borrow=$borrowing; Owner=$owner
            Discount=$discount; PV=$periodPv; OpCash=$endCash; Current=$endCurrent; Trade=$endTrade
            Deferred=$endDeferred; NetLong=$longAssets; LeaseAsset=$julLeaseAsset; TaxAsset=$endTaxAssets
            OpAssets=$assets; OpLiabilities=$liabilities - $debt; Debt=$debt; OpEquity=$equity
        })
        $priorTotal = $revenue
        $priorWork = $endWork
    }
    $last = $path[9]
    if ([math]::Abs([decimal]($last.Growth - $g)) -gt [decimal]0.02) { throw 'Period 10 growth exceeds the fade tolerance.' }
    $p11Ebit = $last.Rev * (1 + $g) * $last.Margin
    $matureTax = [decimal]$taxRatesPct[9] / [decimal]100
    $p11Nopat = $p11Ebit * (1 - $matureTax)
    $p11Ni = ($p11Ebit - $debt * $debtCoupon) * (1 - $matureTax)
    $retention = $g / $terminalReturn
    $terminalInvestment = $p11Nopat * $retention
    $terminalBorrowing = $DebtShare * $terminalInvestment
    $terminalOwner = $p11Ni - $terminalInvestment + $terminalBorrowing
    $terminal = $terminalOwner / ($Rate - $g)
    $pvTerminal = $terminal / $discount
    $equityValue = $pv + $pvTerminal + $excess
    $unfloored = $equityValue / $shares
    $value = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
    return [pscustomobject]@{
        Rows=$path; R=$terminalReturn; G=$g; Retention=$retention
        TerminalRevenue=$last.Rev * (1 + $g); TerminalEBIT=$p11Ebit; TerminalNI=$p11Ni
        TerminalNopat=$p11Nopat; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrowing
        TerminalOwner=$terminalOwner; Terminal=$terminal; PVterminal=$pvTerminal; PVexplicit=$pv
        Unfloored=$unfloored; Value=$value; EquityValue=$equityValue
    }
}

function Write-Schedule([string] $Title, [object[]] $Rows, [string[]] $Fields) {
    Write-Output $Title
    Write-Output ($Fields -join '|')
    foreach ($row in $Rows) {
        $items = foreach ($field in $Fields) {
            $value = $row.$field
            if ($value -is [decimal]) { '{0:0.000000}' -f $value }
            elseif ($value -is [datetime]) { $value.ToString('yyyy-MM-dd') }
            else { $value }
        }
        Write-Output ($items -join '|')
    }
}

$fy27ImpliedGaap = $fy27ManagementAdjustedEbit - $fy27HalfSbc - 2 * $fy27Q2Sbc -
    $fy27HalfPurchasedAmort - 2 * $fy27Q2PurchasedAmort
Write-Schedule 'Inputs and opening bridge' @([pscustomobject]@{
    r=$r; Shares=$shares; L=$l; JulyIC=$investedCapitalJuly; Jan25IC=$jan25Ic; Jan26IC=$jan26Ic
    HistoricalROIC=$historicalRoic; FY27=$fy27Revenue; Q3=$fy27Q3Revenue; Q4=$fy27Q4Revenue
    FY27ImpliedOperatingIncome=$fy27ImpliedGaap; Cfo=$preDateCfo; Capex=$preDateCapex
    NetEquityFlows=$preDateEquityFlows; NetCashBridge=$preDateCashChange
    OpCash=$operatingCash; ForeignReserve=$foreignCashReserve; Excess=$excess
    Current=$openingCurrent; Trade=$openingTrade; Deferred=$openingDeferred; NetLong=$openingLongAssets
    OpAssets=$openingAssets; OpLiabilities=$openingLiabilities; OpEquity=$openingEquity
}) @('r','Shares','L','JulyIC','Jan25IC','Jan26IC','HistoricalROIC','FY27','Q3','Q4','FY27ImpliedOperatingIncome',
    'Cfo','Capex','NetEquityFlows','NetCashBridge','OpCash','ForeignReserve','Excess','Current','Trade',
    'Deferred','NetLong','OpAssets','OpLiabilities','OpEquity')
Write-Output ('FY27 product | ' + (($fullProduct | ForEach-Object { '{0:0.000}' -f $_ }) -join '|'))
Write-Output ('Q4 product | ' + (($q4Product | ForEach-Object { '{0:0.000}' -f $_ }) -join '|'))

$summary = [System.Collections.Generic.List[object]]::new()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Invoke-Case $case $r $l $null
    $minus = Invoke-Case $case ($r - [decimal]0.01) $l $null
    $plus = Invoke-Case $case ($r + [decimal]0.01) $l $null
    $noBorrow = Invoke-Case $case $r ([decimal]0) $null
    $held = Invoke-Case $case $r $l $base.Rows

    if (-not $Compact) {
        Write-Schedule "$id $($case.Name): product revenue and income" $base.Rows @(
            'P','Date','CS','DS','CV','DV','New','Rev','SubCost','ServiceCost','NewCost','RD','SM','GA',
            'EBIT','Margin','CashTax','NI')
        Write-Schedule "$id owner cash flow" $base.Rows @(
            'P','NI','DA','Capex','WC','BaseOther','GrowthOther','Other','NetInv','Borrow','Owner','PV')
        Write-Schedule "$id operating balance sheet" $base.Rows @(
            'P','OpCash','Current','Trade','Deferred','NetLong','LeaseAsset','TaxAsset','OpAssets',
            'OpLiabilities','Debt','OpEquity')
    }
    $summary.Add([pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.P; P10Growth=$base.Rows[9].Growth; P10Margin=$base.Rows[9].Margin
        G=$base.G; R=$base.R; Retention=$base.Retention; P11Sales=$base.TerminalRevenue; P11EBIT=$base.TerminalEBIT
        P11NI=$base.TerminalNI; P11Invest=$base.TerminalInvestment; P11Owner=$base.TerminalOwner
        TV=$base.Terminal; PV1to10=$base.PVexplicit; PVTV=$base.PVterminal; Equity=$base.EquityValue
        Unfloored=$base.Unfloored; Value=$base.Value; Minus100=$minus.Value; Plus100=$plus.Value
        NoBorrow=$noBorrow.Value; Held=$held.Value
    })
}
$fProbability = [decimal]0.01
# F is the conditional insufficiency of realizable assets after higher-priority
# claims, including cash. No negative shareholder liability is assumed.
$fUnfloored = $separateNewClaimsRecovery / $shares
$fValue = if ($fUnfloored -gt 0) { $fUnfloored } else { [decimal]0 }
$summary.Add([pscustomobject]@{
    ID='F'; Name='Liquidity Failure'; Probability=$fProbability
    Equity=$separateNewClaimsRecovery; Unfloored=$fUnfloored; Value=$fValue
    Minus100=$fValue; Plus100=$fValue; NoBorrow=$fValue; Held=$fValue
})
$weight = [decimal]0
$weighted = [decimal]0
foreach ($result in $summary) {
    $weight += $result.Probability
    $weighted += $result.Probability * $result.Value
}
if ($weight -ne [decimal]1) { throw 'Probabilities must sum to one.' }
Write-Schedule 'Outcome summary' $summary @(
    'ID','Name','Probability','P10Growth','P10Margin','G','R','Retention','P11Sales','P11EBIT','P11NI',
    'P11Invest','P11Owner','TV','PV1to10','PVTV','Equity','Unfloored','Value','Minus100','Plus100','NoBorrow','Held')
Write-Output ('Probability-weighted value | {0:0.000}' -f $weighted)
