param([switch]$Markdown)
$ErrorActionPreference = 'Stop'

# USD billions, billions of PANW shares, and decimal rates.
$valuationDate = [datetime]'2026-12-01'
$treasury = [decimal]'0.0506'
$equityPremium = [decimal]'0.0462'
$discountRate = $treasury + $equityPremium
$terminalGrowth = [decimal]'0.035'
$shares = [decimal]'0.838'
$trailingRevenue = [decimal]'12.451'
$minimumCash = [decimal]'1.000'
$cashAndInvestments = [decimal]'9.135'
$capHedge = [decimal]'0.169'
$openingDebt = [decimal]'1.930' # fair value includes conversion obligation
$openingBookEquity = [decimal]'28.665'
$excessAssets = $cashAndInvestments - $minimumCash + $capHedge
$filedCapital = $openingBookEquity + $openingDebt - $excessAssets
$leverage = $openingDebt / $filedCapital
$taxRate = [decimal]'0.24'
$appliedCost = [decimal]'4.500'
$appliedIntangible = [decimal]'0.900'
$appliedLife = 6
$openingWC = [decimal]'2.045' + [decimal]'1.397' + [decimal]'1.161' + [decimal]'1.031' -
    [decimal]'0.306' - [decimal]'0.590' - [decimal]'0.637' - [decimal]'14.589'
$openingPPE = [decimal]'0.868' # includes July internal-use software proxy
$openingGoodwill = [decimal]'22.559'
$openingIntangible = [decimal]'6.869'
$openingDTA = [decimal]'2.509'
$otherOperatingNet = [decimal]'0.726' - [decimal]'1.300' + [decimal]'0.052' +
    [decimal]'0.153' - [decimal]'0.266' + [decimal]'0.688' - [decimal]'0.782'
$openingClaims = [decimal]'0.297' # QRadar 0.144 plus Centripetal 0.153
$claimsPay = [decimal[]]@('0.100','0.044','0.153')
$taxAssetUse = [decimal[]]@('0.120','0.100','0.080','0.060','0.040')
$amortFiscal = [decimal[]]@('0.817','1.009','0.928','0.902','0.676','0.600','0.560','0.470','0.400','0.300','0.207')
$q1fy27 = [decimal[]]@('2.282','0.647','0.353','0.163')
$q2fy27 = [decimal[]]@('2.290','0.710','0.360','0.180')
$equityRecoveryYear = 4
$recoveryAssets = [decimal[]]@('2.100','1.230','0.980','0.300','2.500')
$recoveryClaims = [decimal[]]@('1.100','1.650','2.500','0.500','4.000','0.500','0.400')

# Rates are percent. Revenue arrays are annual segment growth from P2 to P10.
# Operating ratios are [period, network GM, Cortex GM, Idira GM, other GM,
# compute GM, core S&M, core R&D, core G&A, core SBC, core capex, core D&A,
# incremental core working capital, net routine growth investment].
$paths = @(
    @{
        Id='A'; Name='Suite consolidation'; P=[decimal]'0.40'; Years=20; PreFade=10; R=[decimal]'0.15'; Rate=[decimal]'0.060'
        FY27=[decimal[]]@('9.880','2.490','1.500','0.675'); StubGrowth=[decimal[]]@(14,24,20,10)
        RevenueGrowth=@(
            ,([decimal[]]@(14,12,10,9,8.5,8,7.5,7,6.5))
            ,([decimal[]]@(23,21,19,17,15,14,13,12,11))
            ,([decimal[]]@(21,19,17,15,14,13,12,11,10))
            ,([decimal[]]@(10,8,7,6,6,5.5,5,5,4.5))
        )
        Fade=[decimal[]]@(3.6,4.4,4.2,3.0)
        Compute=[decimal[]]@('0.16','0.24','0.29','0.34','0.40','0.45','0.47','0.49','0.50','0.51')
        ComputeCapex1=[decimal]'0.10'
        Knots=@(
            ,([decimal[]]@(1,79.5,67.8,88,8,32,26.0,16.9,4.5,15.7,3.9,1.8,-19,1.5))
            ,([decimal[]]@(5,81.2,72.2,88.2,16,36,23.4,15.2,4.1,13.6,4.4,2.4,-22,1.5))
            ,([decimal[]]@(10,81.8,74.5,88.2,21,37,21.7,14.7,3.9,12.0,4.3,2.6,-18,1.5))
            ,([decimal[]]@(20,81.2,74,87,22,36,21.4,14.4,4.0,11.7,4.5,2.7,-16,1.5))
        )
    }
    @{
        Id='B'; Name='Core retention'; P=[decimal]'0.35'; Years=10; PreFade=5; R=[decimal]'0.12'; Rate=[decimal]'0.062'
        FY27=[decimal[]]@('9.880','2.490','1.500','0.675'); StubGrowth=[decimal[]]@(10,17,15,8)
        RevenueGrowth=@(
            ,([decimal[]]@(8.5,7.5,6.2,5.7,5.5,5.2,4.8,4.5,4.2))
            ,([decimal[]]@(15,11,9,8,8,7.5,7,6.5,6))
            ,([decimal[]]@(14,11,9,8.5,8,7.5,7,6.5,6))
            ,([decimal[]]@(7,6,5,5,5,5,4.5,4,4))
        )
        Compute=[decimal[]]@('0.14','0.20','0.24','0.27','0.29','0.30','0.31','0.32','0.33','0.34')
        ComputeCapex1=[decimal]'0.10'
        Knots=@(
            ,([decimal[]]@(1,79.5,67.8,88,8,32,26.2,17.0,4.5,15.7,3.9,1.8,-16,1.2))
            ,([decimal[]]@(5,80,69,86,13,32,24.6,16.0,4.3,14.1,4.2,2.4,-16,1.2))
            ,([decimal[]]@(10,79.4,68.5,85,15,32,24.1,15.3,4.2,13.0,4.1,2.7,-13,1.2))
        )
    }
    @{
        Id='C'; Name='Rival migration'; P=[decimal]'0.15'; Years=10; PreFade=5; R=[decimal]0; Rate=[decimal]'0.075'
        FY27=[decimal[]]@('9.760','2.440','1.470','0.670'); StubGrowth=[decimal[]]@(3.5,8,10,4)
        RevenueGrowth=@(
            ,([decimal[]]@(1,-6,-4,-1,1.5,2,2,2.5,2.75))
            ,([decimal[]]@(5,-1,0,2.5,4,4,4.5,4.5,4.25))
            ,([decimal[]]@(9,4,1,2,4,4,4,4,4))
            ,([decimal[]]@(4,3,2,2,2,2,2,2.5,2.5))
        )
        Compute=[decimal[]]@('0.12','0.12','0.13','0.14','0.15','0.16','0.17','0.18','0.18','0.18')
        ComputeCapex1=[decimal]'0.08'
        Knots=@(
            ,([decimal[]]@(1,78.8,66.8,87,7,28,26.8,17.1,4.7,15.8,3.8,1.8,-9,1.0))
            ,([decimal[]]@(5,74,62,81,7,25,26.7,16.0,5.1,14.2,3.8,2.4,-4,0.9))
            ,([decimal[]]@(10,73,62,80,9,25,25.5,15.4,5.0,13.2,3.6,2.6,-2,0.9))
        )
    }
    @{
        Id='D'; Name='Secure compute'; P=[decimal]'0.09'; Years=20; PreFade=10; R=[decimal]'0.13'; Rate=[decimal]'0.070'
        FY27=[decimal[]]@('9.880','2.490','1.500','0.675'); StubGrowth=[decimal[]]@(13,22,18,8)
        RevenueGrowth=@(
            ,([decimal[]]@(12.5,11,9,8,7,6.8,6.5,6.2,6))
            ,([decimal[]]@(21,19,17,15,14,13,12,11,10))
            ,([decimal[]]@(19,17,15,13,12.5,12,11,10,9))
            ,([decimal[]]@(8,7,6,5,5,5,4.5,4.5,4))
        )
        Fade=[decimal[]]@(3.5,4.1,4,3)
        Compute=[decimal[]]@('0.23','0.70','1.45','2.45','3.85','5.15','7.00','9.20','11.80','14.80')
        ComputeFade=[decimal[]]@(17,15,13.5,12,10,8.5,7,6,5,4.4)
        ComputeCapex1=[decimal]'0.45'
        Knots=@(
            ,([decimal[]]@(1,79.5,67.8,88,8,30,26.1,17.0,4.5,15.7,4.0,1.8,-17,1.5))
            ,([decimal[]]@(5,80.5,71,87,15,41,24.1,15.8,4.3,14.2,4.1,2.4,-18,1.5))
            ,([decimal[]]@(10,81,72.6,86.5,18,45,22.8,15.2,4.1,12.8,4.0,2.6,-15,1.5))
            ,([decimal[]]@(20,80,71.5,86,18,44,22.4,14.8,4.1,12.1,4.3,2.7,-13,1.5))
        )
    }
)
$computeCapexRates = [decimal[]]@(0,60,50,42,36,30,28,26,24,22,22,21,21,20,20,19,19,18,18,18)
$computeSmallCapexRate = [decimal]'0.08'
$computeDepOpeningRate = [decimal]'0.25'
$computeDepCurrentRate = [decimal]'0.125'
$leakageC = [decimal[]]@(0,'0.20','0.30','0.30','0.20')
$dealOpCosts = [decimal[]]@('0.10','0.05')
$grossAmortShare = [decimal]'0.65'
$sbcAlloc = [decimal[]]@('0.10','0.27','0.43','0.20')
$cashRatio = [decimal]'0.03'
$computeWC = [decimal]'0.08'
$lastFadeYears = 3
$historicalEbit = [decimal[]]@('1.243','0.695')
$historicalGrossFinancingCapital = [decimal[]]@('6.133','7.824','29.266') # FY24–FY26, equity plus debt
$priorExcessAssets = [decimal]'7.459'
$fy26ExcessAssets = [decimal]'7.059'
$weighSizes = @{ A=[decimal[]]@(25,39); B=[decimal[]]@(20,27); C=[decimal[]]@(15,17); D=[decimal[]]@(27,50) }
$peerEbit = [decimal]'2.0847'
$peerAssets = [decimal[]]@('9.7631','10.3892')

function Sum-Decimal([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Nonnegative([decimal]$Value) {
    if ($Value -lt 0) { return [decimal]0 }
    return $Value
}

function Smaller([decimal]$First, [decimal]$Second) {
    if ($First -lt $Second) { return $First }
    return $Second
}

function Magnitude([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Read-Ratios($Path, [int]$Period) {
    $lower = $Path.Knots[0]
    foreach ($upper in $Path.Knots) {
        if ($upper[0] -eq $Period) { return $upper }
        if ($upper[0] -gt $Period) {
            $weight = ($Period - $lower[0]) / ($upper[0] - $lower[0])
            return @(for ($column = 0; $column -lt $lower.Count; $column++) {
                $lower[$column] + ($upper[$column] - $lower[$column]) * $weight
            })
        }
        $lower = $upper
    }
    throw 'Period beyond ratio knots'
}

function Fiscal-Amort([int]$FiscalIndex) {
    if ($FiscalIndex -ge $amortFiscal.Count) { return [decimal]0 }
    return $amortFiscal[$FiscalIndex]
}

function New-OperatingRows($Path) {
    $priorSegments = [decimal[]]@(0,0,0,0,0)
    $priorTotal = $trailingRevenue
    $priorComputeAsset = [decimal]0
    for ($period = 1; $period -le $Path.Years; $period++) {
        $segments = [decimal[]]@(0,0,0,0,0)
        $knots = Read-Ratios $Path $period
        for ($segment = 0; $segment -lt 4; $segment++) {
            if ($period -eq 1) {
                $growthFactor = 1 + $Path.StubGrowth[$segment] / [decimal]100
                $elapsed = $q1fy27[$segment] + $q2fy27[$segment] / [decimal]3
                $segments[$segment] = $Path.FY27[$segment] - $elapsed + $elapsed * $growthFactor
            } elseif ($period -le 10) {
                $segments[$segment] = $priorSegments[$segment] * (1 + $Path.RevenueGrowth[$segment][$period - 2] / [decimal]100)
            } else {
                $fadeWeight = ([decimal]$period - 10) / [decimal]10
                $baseGrowth = $Path.RevenueGrowth[$segment][8]
                $growthRate = $baseGrowth + ($Path.Fade[$segment] - $baseGrowth) * $fadeWeight
                $segments[$segment] = $priorSegments[$segment] * (1 + $growthRate / [decimal]100)
            }
        }
        if ($period -le 10) {
            $segments[4] = $Path.Compute[$period - 1]
        } elseif ($Path.Id -eq 'D') {
            $segments[4] = $priorSegments[4] * (1 + $Path.ComputeFade[$period - 11] / [decimal]100)
        } else {
            $segments[4] = $priorSegments[4] * (1 + $terminalGrowth)
        }
        $revenue = Sum-Decimal $segments
        $coreRevenue = $revenue - $segments[4]
        $growth = $revenue / $priorTotal - 1
        $deltaRevenue = $revenue - $priorTotal
        $deltaCompute = $segments[4] - $priorSegments[4]
        $deltaCore = $deltaRevenue - $deltaCompute
        $grossBeforeCharges = [decimal]0
        for ($segment = 0; $segment -lt 5; $segment++) {
            $grossBeforeCharges += $segments[$segment] * $knots[$segment + 1] / [decimal]100
        }

        $amort = if ($period -eq 1) { (Fiscal-Amort 0) * [decimal]8 / 9 + (Fiscal-Amort 1) / [decimal]3 }
            else { (Fiscal-Amort ($period - 1)) * [decimal]2 / 3 + (Fiscal-Amort $period) / [decimal]3 }
        $appliedAnnualAmort = $appliedIntangible / $appliedLife
        $amort += if ($period -eq 1 -or $period -eq ($appliedLife + 1)) { $appliedAnnualAmort / [decimal]2 }
            elseif ($period -le $appliedLife) { $appliedAnnualAmort } else { [decimal]0 }

        $sbc = ($coreRevenue * $knots[9] + $segments[4] * 7) / [decimal]100
        $sales = ($coreRevenue * $knots[6] + $segments[4] * 9) / [decimal]100 + $sbc * $sbcAlloc[1] + $amort * (1 - $grossAmortShare)
        $rd = ($coreRevenue * $knots[7] + $segments[4] * 9) / [decimal]100 + $sbc * $sbcAlloc[2]
        $ga = ($coreRevenue * $knots[8] + $segments[4] * 4) / [decimal]100 + $sbc * $sbcAlloc[3]
        if ($period -le $dealOpCosts.Count) { $ga += $dealOpCosts[$period - 1] }
        $gross = $grossBeforeCharges - $amort * $grossAmortShare - $sbc * $sbcAlloc[0]

        $coreCapex = $coreRevenue * $knots[10] / [decimal]100
        $coreDep = $coreRevenue * $knots[11] / [decimal]100
        $computeCapex = if ($period -eq 1) { $Path.ComputeCapex1 }
            elseif ($Path.Id -eq 'D') { $segments[4] * $computeCapexRates[$period - 1] / [decimal]100 }
            else { $segments[4] * $computeSmallCapexRate }
        $computeDep = $priorComputeAsset * $computeDepOpeningRate + $computeCapex * $computeDepCurrentRate
        $priorComputeAsset += $computeCapex - $computeDep
        $wcInvestment = $deltaCore * $knots[12] / [decimal]100 + $deltaCompute * $computeWC
        if ($Path.Id -eq 'C' -and $period -le $leakageC.Count) { $wcInvestment += $leakageC[$period - 1] }

        [pscustomobject]@{
            Year=$period; Segments=$segments; Revenue=$revenue; Growth=$growth
            Gross=$gross; Sales=$sales; RD=$rd; GA=$ga; SBC=$sbc; EBIT=$gross-$sales-$rd-$ga
            CoreDep=$coreDep; ComputeDep=$computeDep; Amort=$amort
            Capex=$coreCapex+$computeCapex; ComputeCapex=$computeCapex
            WC=$wcInvestment; CashInv=$deltaRevenue*$cashRatio
            WCRate=$knots[12]/[decimal]100; ComputeMix=$segments[4]/$revenue
            OtherRoutine=$revenue*$knots[13]/[decimal]100
        }
        $priorTotal = $revenue
        $priorSegments = $segments
    }
}

function Measure-Path($Path, $Operating, [decimal]$Rate, [bool]$NoBorrow, [bool]$Freeze) {
    $returnOnCapital = if ($Path.R -eq 0) { $Rate } else { $Path.R }
    $fundingRatio = if ($NoBorrow) { [decimal]0 } else { $leverage }
    $bookCash = $minimumCash
    $bookWC = $openingWC
    $bookPPE = $openingPPE
    $bookIntangible = $openingIntangible - $amortFiscal[0] / [decimal]9
    $bookGoodwill = $openingGoodwill
    $bookOther = $otherOperatingNet + $openingDTA - $openingClaims
    $bookGrowth = [decimal]0
    $debt = $openingDebt
    $equity = $openingBookEquity - $excessAssets - $amortFiscal[0] / [decimal]9
    $prevCapital = $bookCash + $bookWC + $bookPPE + $bookIntangible + $bookGoodwill + $bookOther
    if ((Magnitude ($prevCapital - $equity - $debt)) -gt [decimal]'0.0000001') { throw 'Opening balance sheet does not balance' }
    $fixed = $Operating[$Path.PreFade - 1]
    $last = $Operating[-1]
    $discountFactor = [decimal]1
    $pv = [decimal]0

    # Allocate the Gordon investment residual to net growth assets.
    # Keep the base operating plan fixed for discount-rate sensitivities.
    $operatingReturn = if ($Path.R -eq 0) { $discountRate } else { $Path.R }
    $steady = if ($Freeze) { $fixed } else { $last }
    $steadyNopatRate = $steady.EBIT / $steady.Revenue * (1 - $taxRate)
    $steadyWCRate = (1 - $steady.ComputeMix) * $steady.WCRate + $steady.ComputeMix * $computeWC + $cashRatio
    $steadyWCShare = $steadyWCRate * $terminalGrowth / (1 + $terminalGrowth)
    $steadyNetCapex = ($steady.Capex - $steady.CoreDep - $steady.ComputeDep - $steady.Amort) / $steady.Revenue
    $steadyOtherRate = $terminalGrowth / $operatingReturn * $steadyNopatRate - $steadyNetCapex - $steadyWCShare
    if ($steadyOtherRate -lt 0 -and !$Freeze) {
        throw "Negative terminal growth capital for $($Path.Id): $steadyOtherRate, NOPAT ratio $steadyNopatRate, net capex $steadyNetCapex, WC share $steadyWCShare, EBIT $($steady.EBIT), sales $($steady.Revenue)"
    }

    $rows = foreach ($row in $Operating) {
        $period = $row.Year
        $frozen = $Freeze -and $period -gt $Path.PreFade
        $gross=$row.Gross; $sales=$row.Sales; $rd=$row.RD; $ga=$row.GA; $sbc=$row.SBC
        $capex=$row.Capex; $productiveDep=$row.CoreDep+$row.ComputeDep; $amort=$row.Amort
        $wc=$row.WC; $opCashChange=$row.CashInv
        if ($frozen) {
            $scale = $row.Revenue / $fixed.Revenue
            $gross=$fixed.Gross*$scale; $sales=$fixed.Sales*$scale; $rd=$fixed.RD*$scale; $ga=$fixed.GA*$scale; $sbc=$fixed.SBC*$scale
            $capex=$fixed.Capex*$scale
            $frozenDA=($fixed.CoreDep+$fixed.ComputeDep+$fixed.Amort)*$scale
            $amort=Smaller $amort $frozenDA
            $productiveDep=$frozenDA-$amort
            $deltaRevenue=$row.Revenue-$Operating[$period-2].Revenue
            $wc=$deltaRevenue*((1-$fixed.ComputeMix)*$fixed.WCRate+$fixed.ComputeMix*$computeWC)
        }
        $ebit=$gross-$sales-$rd-$ga
        $interest=if ($period -eq 1) { [decimal]0 } else { $debt*$Path.Rate }
        $pretax=$ebit-$interest
        $tax=(Nonnegative $pretax)*$taxRate
        $taxBenefit=if ($period -le $taxAssetUse.Count) { Smaller $tax $taxAssetUse[$period-1] } else { [decimal]0 }
        $income=$pretax-$tax
        $da=$productiveDep+$amort
        $claims=if ($period -le $claimsPay.Count) { $claimsPay[$period-1] } else { [decimal]0 }
        $weight=Nonnegative (([decimal]$period-($Path.Years-$lastFadeYears))/$lastFadeYears)
        $routine=$row.OtherRoutine*(1-$weight)+$steadyOtherRate*$row.Revenue*$weight
        $deal=if ($period -eq 1) { $appliedCost } else { [decimal]0 }
        $otherInvestment=$routine+$claims-$taxBenefit+$deal
        $netInvestment=$capex-$da+$wc+$opCashChange+$otherInvestment
        # The stock deal is funded by the economic owner contribution.
        # Negative reinvestment repays debt within the outstanding balance.
        $netBorrow=$fundingRatio*($netInvestment-$deal)
        if ($debt+$netBorrow -lt 0) { $netBorrow=-$debt }
        $ownerCF=$income-$netInvestment+$netBorrow

        $bookCash+=$opCashChange
        $bookWC+=$wc
        $bookPPE+=$capex-$productiveDep
        $bookIntangible-=$amort
        if ($period -eq 1) { $bookIntangible+=$appliedIntangible; $bookGoodwill+=$deal-$appliedIntangible }
        $bookOther+=$claims-$taxBenefit
        $bookGrowth+=$routine
        $capital=$bookCash+$bookWC+$bookPPE+$bookIntangible+$bookGoodwill+$bookOther+$bookGrowth
        $debt+=$netBorrow
        $equity+=$income-$ownerCF
        $balanceError=$capital-$debt-$equity
        if ((Magnitude $balanceError) -gt [decimal]'0.0000001' -or
            (Magnitude ($capital-$prevCapital-$netInvestment)) -gt [decimal]'0.0000001') {
            throw "Balance or investment reconciliation failed for $($Path.Id) P$period"
        }
        if (!$Freeze -and ($bookPPE -lt 0 -or $bookIntangible -lt [decimal]'-0.00001')) { throw 'Operating asset became negative' }
        $prevCapital=$capital
        $discountFactor/=(1+$Rate)
        $pvCF=$ownerCF*$discountFactor
        $pv+=$pvCF
        [pscustomobject]@{
            Year=$period; Segments=$row.Segments; Revenue=$row.Revenue; Growth=$row.Growth
            Gross=$gross; Sales=$sales; RD=$rd; GA=$ga; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$row.Revenue; Interest=$interest; Tax=$tax; CashTax=$tax-$taxBenefit; NI=$income
            DA=$da; Capex=$capex; ComputeCapex=$row.ComputeCapex; WC=$wc+$opCashChange; OtherInv=$otherInvestment
            NetInv=$netInvestment; Borrow=$netBorrow; OwnerCF=$ownerCF; PV=$pvCF
            Cash=$bookCash; NWC=$bookWC; PPE=$bookPPE; GoodInt=$bookGoodwill+$bookIntangible
            OtherNet=$bookOther+$bookGrowth; IC=$capital; Debt=$debt; Equity=$equity; Error=$balanceError
        }
    }

    $ending=$rows[-1]
    $terminalRevenue=$ending.Revenue*(1+$terminalGrowth)
    $terminalEBIT=$terminalRevenue*$ending.Margin
    $terminalNopat=$terminalEBIT*(1-$taxRate)
    $terminalInterest=$ending.Debt*$Path.Rate
    $terminalNI=($terminalEBIT-$terminalInterest)*(1-$taxRate)
    $terminalInvestment=$terminalGrowth/$returnOnCapital*$terminalNopat
    if (!$Freeze -and $Rate -eq $discountRate) {
        $terminalRatioInvestment = $terminalRevenue * ($steadyNetCapex + $steadyWCShare + $steadyOtherRate)
        if ((Magnitude ($terminalRatioInvestment - $terminalInvestment)) -gt [decimal]'0.0000001') {
            throw "Terminal ratios do not reconcile for $($Path.Id)"
        }
    }
    $terminalBorrow=$fundingRatio*$terminalInvestment
    $terminalCF=$terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue=$terminalCF/($Rate-$terminalGrowth)
    $pvTerminal=$terminalValue*$discountFactor
    $unfloored=($pv+$pvTerminal+$excessAssets)/$shares
    [pscustomobject]@{
        Rows=$rows; R=$returnOnCapital; Reinvest=$terminalGrowth/$returnOnCapital; TRevenue=$terminalRevenue; TEBIT=$terminalEBIT
        TNOPAT=$terminalNopat; TInterest=$terminalInterest; TNI=$terminalNI; TInv=$terminalInvestment
        TBorrow=$terminalBorrow; TCF=$terminalCF; TV=$terminalValue; PVTV=$pvTerminal; PV=$pv
        Unfloored=$unfloored; Value=(Nonnegative $unfloored); SteadyOtherRate=$steadyOtherRate
    }
}

function Print-Values($Values, [string]$Format) {
    return ($Values | ForEach-Object { $_.ToString($Format,[cultureinfo]::InvariantCulture) }) -join ' | '
}

$knownFactor = [decimal]1
for ($year=0; $year -lt 2; $year++) { $knownFactor *= [decimal]'1.10' }
if (([decimal]121 / $knownFactor) -ne [decimal]100) { throw 'Known decimal DCF check failed' }
Write-Output 'Decimal check passed: 121 / (1.10 x 1.10) = 100.'
Write-Output ('Value date {0:yyyy-MM-dd}, r={1:P2}, L={2:P6}, excess={3:F3}, opening IC={4:F3}, operating WC={5:F3}, other net op ex tax/claims={6:F3}' -f
    $valuationDate,$discountRate,$leverage,$excessAssets,$filedCapital,$openingWC,$otherOperatingNet)
$grossRoic25 = $historicalEbit[0]*(1-$taxRate)*2/($historicalGrossFinancingCapital[0]+$historicalGrossFinancingCapital[1])
$grossRoic26 = $historicalEbit[1]*(1-$taxRate)*2/($historicalGrossFinancingCapital[1]+$historicalGrossFinancingCapital[2])
$adjRoic26 = $historicalEbit[1]*(1-$taxRate)*2/($historicalGrossFinancingCapital[1]+$historicalGrossFinancingCapital[2]-$priorExcessAssets-$fy26ExcessAssets)
Write-Output ('Historical gross-capital returns FY25/FY26: {0:P2} / {1:P2}, FY26 cash-adjusted ROIC {2:P2}' -f $grossRoic25,$grossRoic26,$adjRoic26)
$peerGrossAssetsReturn = $peerEbit*(1-$taxRate)*2/(Sum-Decimal $peerAssets)
Write-Output ('Fortinet FY25 normalized NOPAT / average total assets: {0:P2}' -f $peerGrossAssetsReturn)

$recoveryAssetsTotal=Sum-Decimal $recoveryAssets
$recoveryClaimsTotal=Sum-Decimal $recoveryClaims
$recoveryNet=$recoveryAssetsTotal-$recoveryClaimsTotal
$estateFactor=[decimal]1
for ($year=0; $year -lt $equityRecoveryYear; $year++) { $estateFactor/=(1+$discountRate) }
$recoveryUnfloored=$recoveryNet*$estateFactor/$shares
$weighted=(Nonnegative $recoveryUnfloored)*[decimal]'0.01'
$probability=[decimal]'0.01'

foreach ($path in $paths) {
    $operating=@(New-OperatingRows $path)
    $base=Measure-Path $path $operating $discountRate $false $false
    $down=Measure-Path $path $operating ($discountRate-[decimal]'0.01') $false $false
    $up=Measure-Path $path $operating ($discountRate+[decimal]'0.01') $false $false
    $noDebt=Measure-Path $path $operating $discountRate $true $false
    $frozen=Measure-Path $path $operating $discountRate $false $true
    $probability+=$path.P
    $weighted+=$path.P*$base.Value
    $gap5=$base.Rows[4].Revenue/$weighSizes[$path.Id][0]-1
    $gap10=$base.Rows[9].Revenue/$weighSizes[$path.Id][1]-1
    Write-Output ('OUTCOME {0} {1}: {2:F4} unfloored {3:F4}, P5 {4:F3} ({5:P2}), P10 {6:F3} ({7:P2}), margin {8:P2}, growth {9:P2}' -f
        $path.Id,$path.Name,$base.Value,$base.Unfloored,$base.Rows[4].Revenue,$gap5,$base.Rows[9].Revenue,$gap10,$base.Rows[-1].Margin,$base.Rows[-1].Growth)
    Write-Output ('TERMINAL R={0:P2} reinvest={1:P4} steady other={2:P4}; revenue EBIT NOPAT interest NI netinv borrowing FCF TV PVTV PVperiods' -f
        $base.R,$base.Reinvest,$base.SteadyOtherRate)
    Write-Output (Print-Values @($base.TRevenue,$base.TEBIT,$base.TNOPAT,$base.TInterest,$base.TNI,$base.TInv,$base.TBorrow,$base.TCF,$base.TV,$base.PVTV,$base.PV) 'F3')
    Write-Output ('SENS {0:F4} | {1:F4} | {2:F4} | {3:F4}; pre-fade P{4}' -f $down.Value,$up.Value,$noDebt.Value,$frozen.Value,$path.PreFade)
    if (!$Markdown) { continue }
    Write-Output '| P | Net | Cortex | Idira | Corp | Compute | Sales | Growth % | GP | S&M | R&D | G&A | SBC incl. | EBIT | EBIT % | Int. | Tax | NI |'
    Write-Output '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($p in $base.Rows) {
        $line=Print-Values @($p.Segments+@($p.Revenue,($p.Growth*100),$p.Gross,$p.Sales,$p.RD,$p.GA,$p.SBC,$p.EBIT,($p.Margin*100),$p.Interest,$p.Tax,$p.NI)) 'F2'
        Write-Output "| $($p.Year) | $line |"
    }
    Write-Output '| P | D&A | Capex | WC inv. | Other inv. | Net debt | Owner CF | PV CF | Op cash | Op WC | PPE | Good/int. | Other net | IC | Debt | Equity |'
    Write-Output '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($p in $base.Rows) {
        $line=Print-Values @($p.DA,$p.Capex,$p.WC,$p.OtherInv,$p.Borrow,$p.OwnerCF,$p.PV,$p.Cash,$p.NWC,$p.PPE,$p.GoodInt,$p.OtherNet,$p.IC,$p.Debt,$p.Equity) 'F2'
        Write-Output "| $($p.Year) | $line |"
    }
}
if ($probability -ne 1) { throw 'Probabilities do not sum to one.' }
Write-Output ('E estate: assets {0:F3}, claims {1:F3}, residual {2:F3}, unfloored/share {3:F4}, value/share {4:F4}' -f
    $recoveryAssetsTotal,$recoveryClaimsTotal,$recoveryNet,$recoveryUnfloored,(Nonnegative $recoveryUnfloored))
Write-Output ('Probability-weighted value/share {0:F4}' -f $weighted)
