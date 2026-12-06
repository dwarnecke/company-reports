$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions unless a rate or share count. All numeric calculations are decimal.
$valuationDate = [datetime]'2026-11-30'
$treasury = 0.0493d  # Treasury November 30, 2026 nominal 10-year par.
$erp = 0.0441d       # Damodaran November 1, 2026 trailing 12 months, adjusted payout.
$discountRate = $treasury + $erp
$shares = 71.7d

# September 30 Form 10-Q balance sheet and Notes 5, 7 and 8.
$opening = @{
    Cash = 261d; Restricted = 3.6d; MinimumOperatingCash = 250d
    Ar = 860.1d; Prepaid = 87d; Ap = 5.9d; Payroll = 217.7d
    OtherCurrentLiabilities = 256.7d; DeferredRevenue = 1036.7d
    PrepaidTax = 90.8d; CurrentTaxLiability = 57.9d
    CurrentLease = 24.4d; LongLease = 149.2d; LeaseAsset = 151.4d
    Ppe = 99.1d; Intangibles = 899.1d; Goodwill = 3047.8d
    DeferredTaxAsset = 45.6d; DeferredTaxLiability = 29.7d
    OtherAssets = 53.4d; OtherLongLiabilities = 141d
    CurrentSeller = 18.8d; LongSeller = 19.9d
    PrincipalDebt = 6760d; BookDebt = 6716.9d; BookEquity = -3016.4d
    RevolverDrawn = 810d; RevolverLimit = 1600d; RevolverYield = 0.053d
    Covenant = 4.25d; AnnualDebtFee = 7.5d
}
$notes = @(
    @{ Principal=1000d; Coupon=0.04000d; Maturity=[datetime]'2029-11-15' },
    @{ Principal=900d;  Coupon=0.03625d; Maturity=[datetime]'2030-09-01' },
    @{ Principal=1000d; Coupon=0.03875d; Maturity=[datetime]'2031-02-15' },
    @{ Principal=600d;  Coupon=0.03625d; Maturity=[datetime]'2031-11-01' },
    @{ Principal=700d;  Coupon=0.03250d; Maturity=[datetime]'2033-08-15' },
    @{ Principal=1250d; Coupon=0.05250d; Maturity=[datetime]'2035-09-01' },
    @{ Principal=500d;  Coupon=0.05150d; Maturity=[datetime]'2036-03-15' }
)

# Revenue streams: Index subscription, Index asset-based fees, Index nonrecurring,
# Analytics, Sustainability and Climate, Private Assets. Annual and interim filings first.
$fy25 = [decimal[]]@(957.897, 770.670, 58.241, 714.397, 353.915, 279.339)
$ytd25 = [decimal[]]@(711.5, 559.0, 37.2, 532.1, 263.6, 208.5)
$ytd26 = [decimal[]]@(786.7, 704.2, 49.0, 570.4, 277.5, 222.0)
$q3Revenue = [decimal[]]@(269.5, 246.6, 16.5, 191.0, 93.7, 74.7)
$q4Revenue = [decimal[]]@(276, 244, 21, 197, 95, 77) # Judgment.
$q3FunctionalCosts = [decimal[]]@(152.2, 90.2, 47.6, 47.2) # G&A excludes $1 acquisition adjustment.
$sbcAllocation = [decimal[]]@(0.34, 0.30, 0.19, 0.17) # COGS, S&M, R&D, G&A judgment.
$directCostWeights = [decimal[]]@(0.09, 0.22, 0.25, 0.30)
$q4Sbc = 35d
$fy26Opex = 1555d; $ytd26Opex = 1163.3d
$fy26Da = 200d; $ytd26Da = 149.5d
$fy26Interest = 289.5d; $ytd26Interest = 214.9d
$fy26Capex = 165d; $ytd26Capex = 123.9d
$fy26Cfo = 1680d; $ytd26Cfo = 1113.7d
$q4Tax = 0.1875d
$octoberRepurchases = 627.2d - 552.3d
$novemberDividendPerShare = 2.05d
$dividendShareProxy = 71.5d
$nonforecastQ4Share = 2d/3d
$q4AcquisitionCash = 0d; $q4SellerPayments = 0d; $q4NetBorrowing = 0d
$prefade = 4
$economicReinvestmentFadeStart = 7
$historicalOperatingTax = 0.1699d
$moatReturn = 0.24d
$creditUsePeriods = 5

# Judgment knots, expressed in percentage points unless specified.
# Interpolate linearly between P1, P4 and P10. P1 drivers first build calendar 2027.
# Index subscription and non-Index segment rates are net revenue growth through wins,
# existing client expansion, pricing and churn. Asset-fee revenue compounds volume and yield.
$cases = [ordered]@{
    W1 = @{
        Name='Benchmark Continuity'; Weight=0.60d; G=0.03d; Moat=$true; DebtYield=0.058d; Credit=5d
        Sub=@(10.5,7.5,3.8); Vol=@(9.5,7.5,4.3); Yield=@(-3.4,-1.8,-0.9); One=@(1,2.5,3)
        Analytics=@(7.3,6.5,3.5); Climate=@(4.5,4.5,3); Private=@(8,7.3,4)
        Direct=@(1,0.99,0.98); Sales=@(8.9,8.7,8.3); Research=@(4.7,4.6,4.4); Ga=@(4.6,4.5,4.3); Sbc=@(3.9,3.9,3.7)
        Capex=@(4.7,4.65,4.35); Da=@(5.55,5.1,4.3); Nwc=@(-16.6,-17,-17); Other=@(1,1.2,0.9); Tax=@(19.5,20,20.5)
    }
    W2 = @{
        Name='Total Portfolio Adoption'; Weight=0.20d; G=0.035d; Moat=$true; DebtYield=0.0565d; Credit=5d
        Sub=@(11.3,9.5,4.5); Vol=@(10,8.5,5); Yield=@(-3,-1.4,-0.6); One=@(4.5,5.5,3.5)
        Analytics=@(9,11.5,5.2); Climate=@(5.5,7.9,4.3); Private=@(11,15.5,6)
        Direct=@(1.015,1.035,0.99); Sales=@(9.1,9.3,8.5); Research=@(5.1,5.6,4.7); Ga=@(4.6,4.5,4.1); Sbc=@(3.9,4,3.8)
        Capex=@(5.05,5.4,5); Da=@(5.6,5.2,4.7); Nwc=@(-16.8,-18,-18.5); Other=@(2.1,2.7,1.8); Tax=@(19.5,20,20.5)
    }
    W3 = @{
        Name='Benchmark Mandate Migration'; Weight=0.10d; G=0.02d; Moat=$false; DebtYield=0.0675d; Credit=3d
        Sub=@(8.3,3.4,2.4); Vol=@(7.5,2.5,3.2); Yield=@(-4.2,-4.8,-1.2); One=@(0,-2,2)
        Analytics=@(6.4,5.2,3.1); Climate=@(3.5,2.9,1.9); Private=@(7,6,3.5)
        Direct=@(1.025,1.16,1.20); Sales=@(9.2,10.1,10.6); Research=@(4.8,5.2,4.9); Ga=@(4.8,5.4,5.4); Sbc=@(4,4.2,4.3)
        Capex=@(4.8,5,4.6); Da=@(5.6,5.5,4.7); Nwc=@(-16,-13.5,-12.5); Other=@(0.9,0.8,0.6); Tax=@(20,20.5,21)
        MigrationPeriod=9; MigrationSub=-4d; MigrationVol=-10d
    }
    W4 = @{
        Name='Workflow Displacement'; Weight=0.08d; G=0.0275d; Moat=$true; DebtYield=0.063d; Credit=3d
        Sub=@(10.5,7.5,3.8); Vol=@(9.5,7.5,4.3); Yield=@(-3.4,-1.8,-0.9); One=@(1,2.5,3)
        Analytics=@(3.8,-2.5,1.8); Climate=@(1.8,-1.8,2); Private=@(5.7,-1.2,2.9)
        Direct=@(1.025,1.1,1.08); Sales=@(9.1,9.6,9.1); Research=@(4.8,5.3,4.5); Ga=@(4.7,4.9,4.7); Sbc=@(3.9,4.1,4)
        Capex=@(4.8,5.1,4.5); Da=@(5.6,5.4,4.4); Nwc=@(-16.2,-14.4,-14); Other=@(1,1,0.7); Tax=@(20,20.5,21)
    }
}
$distress = @{
    Weight = 0.02d; EventPeriod = 4; IndexRetained = 0.60d; OtherRetained = 0.75d
    Margin = 0.26d; Tax = 0.21d; Costs = 175d
}

function Sum-Decimal([decimal[]]$values) {
    $sum = 0d
    foreach ($value in $values) { $sum += $value }
    return $sum
}
function Get-Discount([decimal]$rate, [int]$period) {
    $factor = 1d
    for ($count = 0; $count -lt $period; $count++) { $factor *= 1d + $rate }
    return 1d / $factor
}
function Get-Knot([decimal[]]$knots, [int]$period) {
    if ($period -le 4) {
        return $knots[0] + ($knots[1] - $knots[0]) * ($period - 1) / 3d
    }
    return $knots[1] + ($knots[2] - $knots[1]) * ($period - 4) / 6d
}
function Get-IndexRevenue([decimal[]]$values) {
    return $values[0] + $values[1] + $values[2]
}
function Get-DirectCost([decimal[]]$values) {
    return (Get-IndexRevenue $values) * $directCostWeights[0] + $values[3] * $directCostWeights[1] +
        $values[4] * $directCostWeights[2] + $values[5] * $directCostWeights[3]
}
function Get-GrowthDrivers([hashtable]$case, [int]$period) {
    $subscription = Get-Knot $case.Sub $period
    $volume = Get-Knot $case.Vol $period
    if ($case.ContainsKey('MigrationPeriod') -and $case.MigrationPeriod -eq $period) {
        $subscription = $case.MigrationSub
        $volume = $case.MigrationVol
    }
    return [decimal[]]@(
        ($subscription/100d),
        ((1d + $volume/100d) * (1d + (Get-Knot $case.Yield $period)/100d) - 1d),
        ((Get-Knot $case.One $period)/100d),
        ((Get-Knot $case.Analytics $period)/100d),
        ((Get-Knot $case.Climate $period)/100d),
        ((Get-Knot $case.Private $period)/100d)
    )
}
function Get-OpeningInterest([decimal]$bank, [decimal]$resetYield, [datetime]$date) {
    $liveFixed = 0d
    $interest = 0d
    foreach ($note in $notes) {
        if ($note.Maturity -gt $date) {
            $liveFixed += $note.Principal
            $interest += $note.Principal * $note.Coupon
        }
    }
    if ($bank -lt $liveFixed) {
        throw "Debt balance below unredeemed note balances at $date."
    }
    return $interest + ($bank - $liveFixed) * $resetYield + $opening.AnnualDebtFee
}

if ((Get-Discount 0.10d 2) * 121d -ne 100d -or $discountRate -ne 0.0934d) {
    throw 'Known-result discount-factor or rate check failed.'
}

$q4Total = Sum-Decimal $q4Revenue
$q4Opex = $fy26Opex - $ytd26Opex
$q4Da = $fy26Da - $ytd26Da
$q4Interest = $fy26Interest - $ytd26Interest
$q4Capex = $fy26Capex - $ytd26Capex
$q4Cfo = $fy26Cfo - $ytd26Cfo
$q4NI = ($q4Total - $q4Opex - $q4Interest) * (1d - $q4Tax)
$q4NwcDelta = $q4NI + $q4Da + $q4Sbc - $q4Cfo
$q4CashFunctions = [decimal[]]::new(4)
for ($i = 0; $i -lt 4; $i++) {
    $q4CashFunctions[$i] = ($q4Opex - $q4Da) * $q3FunctionalCosts[$i] / (Sum-Decimal $q3FunctionalCosts) -
        $q4Sbc * $sbcAllocation[$i]
}
$directCalibration = $q4CashFunctions[0] / (Get-DirectCost $q4Revenue)
$q4Fcf = $q4Cfo - $q4Capex
$cashNov = $opening.Cash + $nonforecastQ4Share * ($q4Fcf - $q4AcquisitionCash - $q4SellerPayments + $q4NetBorrowing) -
    $octoberRepurchases - $novemberDividendPerShare * $dividendShareProxy
$cashOperating = $opening.MinimumOperatingCash + $opening.Restricted
$excess = [math]::Max(0d, $cashNov - $cashOperating)
$openCash = $cashNov - $excess
$septWcAssets = $opening.Ar + $opening.Prepaid
$septWcLiabilities = $opening.Ap + $opening.Payroll + $opening.OtherCurrentLiabilities +
    $opening.DeferredRevenue - $opening.CurrentLease - $opening.CurrentSeller
$septNwc = $septWcAssets - $septWcLiabilities
$septProductive = $opening.Ppe + $opening.Intangibles + $opening.Goodwill
$septOtherAssets = $opening.PrepaidTax + $opening.LeaseAsset + $opening.DeferredTaxAsset + $opening.OtherAssets
$opOtherLiabilities = $opening.CurrentTaxLiability + $opening.CurrentLease + $opening.LongLease +
    $opening.DeferredTaxLiability + $opening.OtherLongLiabilities - $opening.LongSeller
$septIc = $cashOperating + $septNwc + $septProductive + $septOtherAssets - $opOtherLiabilities
$seller0 = $opening.CurrentSeller + $opening.LongSeller
$balanceCapital = $opening.BookDebt + $opening.BookEquity + $seller0 + $cashOperating - $opening.Cash
if ([math]::Abs($septIc - $balanceCapital) -gt 0.15d) {
    throw "September invested capital does not reconcile to the filing."
}
$L = $opening.BookDebt / $septIc
$initialBank = $opening.PrincipalDebt + $nonforecastQ4Share * $q4NetBorrowing
$openWc = $septNwc + $nonforecastQ4Share * $q4NwcDelta
$openProductive = $septProductive + $nonforecastQ4Share * ($q4Capex + $q4AcquisitionCash - $q4Da)
$openCapital = $openCash + $openWc + $openProductive + $septOtherAssets - $opOtherLiabilities
$openEquity = $openCapital - $initialBank - $seller0
$fundingHeadroom = $opening.RevolverLimit - $opening.RevolverDrawn
$ttmRevenue = (Sum-Decimal $fy25) + (Sum-Decimal $ytd26) - (Sum-Decimal $ytd25)
$workingAssetsRate = $septWcAssets / $ttmRevenue

# FY2025 NOPAT / average operating invested capital with the same lease/seller/operating cash treatment.
$ic24 = 5445.439d - 6385.436d + 4510.816d + 28.647d - (409.351d - 250d - 3.497d)
$ic25 = 5702.459d - 8356.999d + 6202.286d + 14.6d - (515.332d - 250d - 3.667d)
$historicalRoc = (1713.567d * (1d - $historicalOperatingTax)) / (($ic24 + $ic25) / 2d)

function Invoke-Projection([string]$id, [decimal]$rate, [string]$mode) {
    $case = $cases[$id]
    $returnOnCapital = if ($case.Moat) { $moatReturn } else { $rate }
    $yearRows = [System.Collections.Generic.List[object]]::new()
    $revenue = [decimal[]]::new(6)
    $priorRevenue = 0d
    $priorNwc = $openWc
    $productive = $openProductive
    $bank = $initialBank
    $seller = $seller0
    $equity = $openEquity
    $otherAssets = $septOtherAssets
    $pvYears = 0d
    $calendar27 = [decimal[]]::new(6)
    for ($p = 1; $p -le 10; $p++) {
        $growth = Get-GrowthDrivers $case $p
        $salesRatio = (Get-Knot $case.Sales $p) / 100d
        $researchRatio = (Get-Knot $case.Research $p) / 100d
        $gaRatio = (Get-Knot $case.Ga $p) / 100d
        $sbcRatio = (Get-Knot $case.Sbc $p) / 100d
        $capexRatio = (Get-Knot $case.Capex $p) / 100d
        $daRatio = (Get-Knot $case.Da $p) / 100d
        $nwcRatio = (Get-Knot $case.Nwc $p) / 100d
        $otherRatio = (Get-Knot $case.Other $p) / 100d
        $taxRate = (Get-Knot $case.Tax $p) / 100d
        for ($i = 0; $i -lt 6; $i++) {
            if ($p -eq 1) {
                $calendar27[$i] = ($ytd26[$i] + $q4Revenue[$i]) * (1d + $growth[$i])
                $decShare = ($fy25[$i] - $ytd25[$i]) / $fy25[$i] / 3d
                $revenue[$i] = $q4Revenue[$i] / 3d + $calendar27[$i] * (1d - $decShare)
            } else {
                $revenue[$i] *= 1d + $growth[$i]
            }
        }
        $total = Sum-Decimal $revenue
        $cost = (Get-DirectCost $revenue) * $directCalibration * (Get-Knot $case.Direct $p)
        $sell = $total * $salesRatio
        $rd = $total * $researchRatio
        $ga = $total * $gaRatio
        $sbc = $total * $sbcRatio
        $da = $total * $daRatio
        $capex = $total * $capexRatio
        $newOther = $total * $otherRatio
        if ($p -eq 1) {
            $janNov = $total - $q4Total / 3d
            $cal27Total = Sum-Decimal $calendar27
            $cost = $q4CashFunctions[0] / 3d + (Get-DirectCost $calendar27) *
                $directCalibration * (Get-Knot $case.Direct $p) * $janNov / $cal27Total
            $sell = $q4CashFunctions[1] / 3d + $janNov * $salesRatio
            $rd = $q4CashFunctions[2] / 3d + $janNov * $researchRatio
            $ga = $q4CashFunctions[3] / 3d + $janNov * $gaRatio
            $sbc = $q4Sbc / 3d + $janNov * $sbcRatio
            $da = $q4Da / 3d + $janNov * $daRatio
            $capex = $q4Capex / 3d + $janNov * $capexRatio
            $newOther = $q4AcquisitionCash / 3d + $janNov * $otherRatio
            $taxRate = ($q4Total / 3d * $q4Tax + $janNov * $taxRate) / $total
        }
        if ($p -gt $economicReinvestmentFadeStart) {
            # Preserve the operating ratios as the normalized acquisition/data-rights budget
            # rises to the amount required by the steady-state return on capital.
            $economicReturn = if ($case.Moat) { $moatReturn } else { $discountRate }
            $normalEbit = $total - $cost - $sell - $rd - $ga - $sbc - $da
            $steadyWcInvestment = $nwcRatio * $total * $case.G / (1d + $case.G)
            $economicInvestment = $case.G / $economicReturn * $normalEbit * (1d - $taxRate)
            $steadyOther = $economicInvestment - $capex + $da - $steadyWcInvestment
            $fade = ($p - $economicReinvestmentFadeStart) / (10d - $economicReinvestmentFadeStart)
            $newOther += $fade * ($steadyOther - $newOther)
        }
        if ($mode -eq 'Freeze' -and $p -gt $prefade) {
            $anchor = $yearRows[$prefade - 1]
            $scale = $total / $anchor.Revenue
            $cost = $anchor.Cost * $scale
            $sell = $anchor.Sales * $scale
            $rd = $anchor.Rd * $scale
            $ga = $anchor.Ga * $scale
            $sbc = $anchor.Sbc * $scale
            $da = $anchor.Da * $scale
            $capex = $anchor.Capex * $scale
            $nwcRatio = $anchor.Nwc / $anchor.Revenue
        }
        $ebit = $total - $cost - $sell - $rd - $ga - $sbc - $da
        $openingInterestRate = if ($p -eq 1) { $opening.RevolverYield } else { $case.DebtYield }
        $interest = Get-OpeningInterest $bank $openingInterestRate ($valuationDate.AddYears($p - 1))
        $pretax = $ebit - $interest
        $credit = if ($p -le $creditUsePeriods) { $case.Credit } else { 0d }
        $tax = $pretax * $taxRate - $credit
        $netIncome = $pretax - $tax
        $nwc = $total * $nwcRatio
        $workingInvestment = $nwc - $priorNwc
        $netInvestment = $capex - $da + $workingInvestment + $newOther
        $sellerPaid = if ($p -eq 1) { $opening.CurrentSeller } elseif ($p -eq 2) { $opening.LongSeller } else { 0d }
        $capacity = [math]::Min($initialBank + $fundingHeadroom, $opening.Covenant * ($ebit + $da))
        $bankFlow = if ($mode -eq 'NoDebt') {
            0d
        } else {
            [math]::Min($L * $netInvestment, $capacity - $bank)
        }
        $netBorrowing = $bankFlow - $sellerPaid
        $ownerCash = $netIncome - $netInvestment + $netBorrowing
        $bank += $bankFlow
        $seller -= $sellerPaid
        $productive += $capex + $newOther - $da
        $otherAssets -= $credit
        $equity += $netIncome - $credit - $ownerCash
        $currentAssets = $workingAssetsRate * $total
        $currentLiabilities = $currentAssets - $nwc
        $assets = $openCash + $currentAssets + $productive + $otherAssets
        $liabilitiesAndEquity = $currentLiabilities + $opOtherLiabilities + $bank + $seller + $equity
        if ([math]::Abs($assets - $liabilitiesAndEquity) -gt 0.0000001d) {
            throw "Balance sheet error in $id period $p ($mode)."
        }
        $pv = $ownerCash * (Get-Discount $rate $p)
        $pvYears += $pv
        $observedGrowth = if ($p -eq 1) { 0d } else { $total / $priorRevenue - 1d }
        $yearRows.Add([pscustomobject]@{
            P=$p; IndexSub=$revenue[0]; IndexFee=$revenue[1]; IndexOne=$revenue[2]
            Analytics=$revenue[3]; Climate=$revenue[4]; Private=$revenue[5]
            Revenue=$total; Growth=$observedGrowth; Cost=$cost; Sales=$sell; Rd=$rd; Ga=$ga; Sbc=$sbc
            Da=$da; Ebit=$ebit; Margin=$ebit/$total; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; Nwc=$nwc; DeltaNwc=$workingInvestment; Other=$newOther; NetInvestment=$netInvestment
            DebtFlow=$netBorrowing; Owner=$ownerCash; Pv=$pv; Bank=$bank; Seller=$seller; Equity=$equity
            Productive=$productive; WcAssets=$currentAssets; WcLiabilities=$currentLiabilities; Assets=$assets
            OtherOpAssets=$otherAssets; Ic=$assets-$currentLiabilities-$opOtherLiabilities
        })
        $priorRevenue = $total
        $priorNwc = $nwc
    }
    $last = $yearRows[9]
    if ([math]::Abs($last.Growth - $case.G) -gt 0.02d) {
        throw "Period-10 growth is too far from terminal g for $id."
    }
    $nextRevenue = $last.Revenue * (1d + $case.G)
    $nextEbit = $last.Margin * $nextRevenue
    $terminalTax = $case.Tax[2] / 100d
    $nextNopat = $nextEbit * (1d - $terminalTax)
    $nextInterest = Get-OpeningInterest $bank $case.DebtYield ($valuationDate.AddYears(10))
    $nextNi = ($nextEbit - $nextInterest) * (1d - $terminalTax)
    $reinvestFraction = $case.G / $returnOnCapital
    $nextInvestment = $reinvestFraction * $nextNopat
    $nextCapex = $last.Capex * (1d + $case.G)
    $nextDa = $last.Da * (1d + $case.G)
    $nextWcInvestment = $last.Nwc * $case.G
    $nextOther = $nextInvestment - $nextCapex + $nextDa - $nextWcInvestment
    $mechanicalTerminalDebt = $L * $nextInvestment
    # Retaining P10 leverage with P10 EBITDA margin makes sustainable annual debt growth g times P10 debt.
    # The revolver is committed only through 2030. Excess perpetual draws have no comparable commitment.
    $terminalBorrow = if ($mode -eq 'NoDebt') { 0d } else {
        [math]::Min($mechanicalTerminalDebt, $case.G * [math]::Min($bank, $opening.Covenant * ($last.Ebit + $last.Da)))
    }
    $nextOwner = $nextNi - $nextInvestment + $terminalBorrow
    $terminal = $nextOwner / ($rate - $case.G)
    $pvTerminal = $terminal * (Get-Discount $rate 10)
    $equityValue = $pvYears + $pvTerminal + $excess
    $mechanicalValue = $equityValue + ($mechanicalTerminalDebt - $terminalBorrow) /
        ($rate - $case.G) * (Get-Discount $rate 10)
    return [pscustomobject]@{
        Rows=$yearRows; G=$case.G; R=$returnOnCapital; Reinvest=$reinvestFraction
        NextRevenue=$nextRevenue; NextEbit=$nextEbit; NextNopat=$nextNopat; NextInterest=$nextInterest
        NextNi=$nextNi; NextInvestment=$nextInvestment; NextDebt=$terminalBorrow; RawNextDebt=$mechanicalTerminalDebt
        NextCapex=$nextCapex; NextDa=$nextDa; NextWcInvestment=$nextWcInvestment; NextOther=$nextOther
        NextOwner=$nextOwner; Terminal=$terminal; PvYears=$pvYears; PvTerminal=$pvTerminal
        Raw=$equityValue/$shares; Floored=[math]::Max(0d,$equityValue/$shares)
        RawLValue=$mechanicalValue/$shares; Calendar27=(Sum-Decimal $calendar27)
    }
}

function Invoke-Recovery([decimal]$rate) {
    $indexTtm = (Get-IndexRevenue $fy25) + (Get-IndexRevenue $ytd26) - (Get-IndexRevenue $ytd25)
    $stressedSales = $distress.IndexRetained * $indexTtm + $distress.OtherRetained * ($ttmRevenue - $indexTtm)
    $stressedCash = $stressedSales * $distress.Margin * (1d - $distress.Tax)
    $recoveryEV = $stressedCash / $rate
    $claims = $initialBank + $seller0
    $residual = $recoveryEV - $distress.Costs - $claims
    $raw = $residual * (Get-Discount $rate $distress.EventPeriod) / $shares
    return [pscustomobject]@{
        Sales=$stressedSales; Cash=$stressedCash; EV=$recoveryEV; Claims=$claims
        Residual=$residual; Raw=$raw; Floored=[math]::Max(0d,$raw)
    }
}

'r={0:P4}; shares={1:F1}; L={2:P4}; excess={3:F3}; latest IC={4:F3}; historical ICs={5:F3}/{6:F3}; ROIC={7:P3}' -f
    $discountRate, $shares, $L, $excess, $septIc, $ic24, $ic25, $historicalRoc
'Q426 revenue={0:F3}, Opex={1:F3}, DA={2:F3}, capex={3:F3}, interest={4:F3}, NI={5:F3}, CFO={6:F3}, NWC move={7:F3}' -f
    $q4Total, $q4Opex, $q4Da, $q4Capex, $q4Interest, $q4NI, $q4Cfo, $q4NwcDelta
'Nov30 cash={0:F3}, op cash={1:F3}, NCWC={2:F3}, operating fixed+intangible+goodwill={3:F3}, other assets={4:F3}, other liabilities={5:F3}, equity={6:F3}' -f
    $cashNov, $openCash, $openWc, $openProductive, $septOtherAssets, $opOtherLiabilities, $openEquity

$weighted = 0d
$summary = foreach ($id in $cases.Keys) {
    $v = Invoke-Projection $id $discountRate 'Base'
    $lo = Invoke-Projection $id ($discountRate - 0.01d) 'Base'
    $hi = Invoke-Projection $id ($discountRate + 0.01d) 'Base'
    $zero = Invoke-Projection $id $discountRate 'NoDebt'
    $freeze = Invoke-Projection $id $discountRate 'Freeze'
    $weighted += $cases[$id].Weight * $v.Floored
    Write-Host ("{0}: FY27 revenues {1:F2}; P10 growth {2:P2}; P10 margin {3:P2}; g {4:P2}; R {5:P2}; g/R {6:P2}" -f
        $id, $v.Calendar27, $v.Rows[9].Growth, $v.Rows[9].Margin, $v.G, $v.R, $v.Reinvest)
    Write-Host ("P11 revenue {0:F2}; EBIT {1:F2}; NOPAT {2:F2}; interest {3:F2}; NI {4:F2}; reinvest {5:F2}; borrow {6:F2} (raw {7:F2}); OCF {8:F2}; TV {9:F2}; PV op {10:F2}; PV TV {11:F2}" -f
        $v.NextRevenue,$v.NextEbit,$v.NextNopat,$v.NextInterest,$v.NextNi,$v.NextInvestment,$v.NextDebt,
        $v.RawNextDebt,$v.NextOwner,$v.Terminal,$v.PvYears,$v.PvTerminal)
    Write-Host ("P11 DA {0:F2}; capex {1:F2}; WC investment {2:F2}; other {3:F2}; effective L {4:P2}; raw L terminal sensitivity {5:F2}" -f
        $v.NextDa,$v.NextCapex,$v.NextWcInvestment,$v.NextOther,($v.NextDebt/$v.NextInvestment),$v.RawLValue)
    $columnSets = @(
        'P,IndexSub,IndexFee,IndexOne,Analytics,Climate,Private,Revenue,Ebit,Margin,Sbc,Interest,Tax,NetIncome',
        'P,Da,Capex,DeltaNwc,Other,DebtFlow,Owner,Pv,Nwc,Productive,Assets,Bank,Seller,Equity',
        'P,Cost,Sales,Rd,Ga,WcAssets,WcLiabilities,OtherOpAssets,Ic'
    )
    foreach ($columnSet in $columnSets) {
        $names = $columnSet.Split(',')
        Write-Host ($names -join '|')
        foreach ($row in $v.Rows) {
            $values = foreach ($name in $names) {
                if ($name -eq 'Margin') { '{0:P1}' -f $row.$name } else { '{0:F1}' -f $row.$name }
            }
            Write-Host ($values -join '|')
        }
    }
    [pscustomobject]@{
        Id=$id; Probability=$cases[$id].Weight; Raw=$v.Raw; Value=$v.Floored; LowerRate=$lo.Floored
        HigherRate=$hi.Floored; NoDebt=$zero.Floored; Prefade=$freeze.Floored; RawTerminalL=$v.RawLValue
    }
}
$recovery = Invoke-Recovery $discountRate
$recoveryLower = Invoke-Recovery ($discountRate - 0.01d)
$recoveryHigher = Invoke-Recovery ($discountRate + 0.01d)
$weighted += $distress.Weight * $recovery.Floored
$summary += [pscustomobject]@{
    Id='W5'; Probability=$distress.Weight; Raw=$recovery.Raw; Value=$recovery.Floored
    LowerRate=$recoveryLower.Floored; HigherRate=$recoveryHigher.Floored; NoDebt=$recovery.Floored
    Prefade=$recovery.Floored; RawTerminalL=$recovery.Raw
}
'W5 sales={0:F3}; cash={1:F3}; EV={2:F3}; claims={3:F3}; residual={4:F3}; raw/share={5:F3}' -f
    $recovery.Sales, $recovery.Cash, $recovery.EV, $recovery.Claims, $recovery.Residual, $recovery.Raw
'ID|Probability|Unfloored|Value|Less100bp|Plus100bp|NoNewBorrowing|Prefade|UncappedTerminalL'
foreach ($entry in $summary) {
    '{0}|{1:F2}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}|{8:F4}' -f
        $entry.Id,$entry.Probability,$entry.Raw,$entry.Value,$entry.LowerRate,$entry.HigherRate,
        $entry.NoDebt,$entry.Prefade,$entry.RawTerminalL
}
'Probability-weighted value per share {0:F4}' -f $weighted
