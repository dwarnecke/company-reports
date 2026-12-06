param([switch]$Json)
$ErrorActionPreference = 'Stop'

# Money is USD billions, shares are millions. Driver vectors are percentage points at P2, P3, P5, P10.
$valuationDate = [datetime]'2026-11-30'
$treasuryYield = 0.0493d # Treasury nominal 10-year, 2026-11-30.
$equityRiskPremium = 0.0441d # Damodaran trailing 12-month adjusted payout, 2026-11-01.
$shares = 444.364d
$reportedRevenue = @(219.823d,40.561d,42.770d)
$reportedFees = 5.907d
$reportedSales = 297.247d
$taxRate = 0.26d
$sbcRatio = 0.0031d # Of core merchandise sales; embedded in SG&A.
$financeLeaseCapitalRatio = 0.0004d # Of total revenues; additional gross capital spending.
$aaSpread = 0.0070d # ICE BofA AA OAS 2026-11-27.
$baseCoupon = $treasuryYield + $aaSpread

# FY26 Form 10-K balance sheet (and Notes 4, 5 and 8).
$equityAugust = 35.803d
$notesAugust = 6.162d
$finLeaseCurrent = 0.094d
$finLeaseLong = 1.319d
$cashInvestAugust = 21.301d
$cardReceivables = 2.842d
$minimumCash = 3.000d
$blocked = 0.500d
$ppeAugust = 35.633d
$currentAssetsAugust = 46.582d
$currentLiabsAugust = 43.952d
$currentNotes = 2.248d
$currentOpLease = 0.192d
$longOpLease = 2.414d
$opRou = 2.697d
$otherAssets = 4.133d
$otherLiabs = 2.962d
$inventoryAugust = 19.324d
$payablesAugust = 22.591d
$otherBookReceivables = 3.959d
$interestAugust = 0.145d

# Short trading and balance-sheet bridge. Net sales from October FY27 and November FY26 releases.
$priorNineWeeks = 48.330d
$latestNineWeeks = 54.520d
$priorThirteenWeeks = 71.970d
$priorQuarterRevenue = 67.307d
$priorQuarterFees = 1.329d
$priorQuarterCfo = 4.688d
$priorQuarterWcCash = 1.534d
$priorQuarterDna = 0.597d
$priorQuarterCapex = 1.526d
$priorFullYearCapex = 6.435d
$planCapexFY27 = 7.500d
$estimateCapexFY28 = 8.100d
$priorQuarterDays = 84d
$preDateDays = 92d
$p1Fy28Days = 93d # August 30, 2027 through November 30, 2027.
$novemberGrowthEstimate = @(0.098d,0.065d,0.105d)
$latestNineWeekGeoComp = @(0.125d,0.057d,0.102d)
$fy27PostNineComp = @(0.061d,0.048d,0.064d)
$fy27PostNineOpening = @(0.024d,0.027d,0.026d)
$fy27FeeMembers = @(0.038d,0.039d,0.057d)
$fy27FeeYield = @(0.022d,0.020d,0.014d)
$cashSourceFraction = 0.50d
$stubAssetBuild = 3.550d
$tariffCash = 0.155d
$specialDividend = 13.300d
$quarterlyDividend = 1.47d
$lastBasicShares = 443.129349d
$knownBuybackEstimate = 0.215d # Rounded change under the old authorization through November 10.
$awardTaxCash = 0.357d # Prior seasonal proxy from FY26 Q1 cash flow.
$preFadeYear = 5
$historicCashTax = @(2.839d,2.917d,2.319d)
$historicPretax = @(12.251d,10.818d,9.740d)
$priceSmartEbit = 0.261017d
$priceSmartPretax = 0.227698d
$priceSmartTax = 0.061112d
$priceSmartCapital26 = 1.455350d + 0.001861d + 0.064591d + 0.102954d + 0.022698d
$priceSmartCapital25 = 1.247372d + 0.012286d + 0.038675d + 0.147922d
$walmartReportedROI = 0.154d

# Use contractual US note dates. Use fiscal mid-year for aggregated Japanese maturities.
$maturities = @(
    @{Date=[datetime]'2027-05-18';Principal=1.000d;PriorInterest=0.030d}
    @{Date=[datetime]'2027-06-20';Principal=1.250d;PriorInterest=0.0171875d}
    @{Date=[datetime]'2029-02-28';Principal=0.136d;PriorInterest=0.00408d}
    @{Date=[datetime]'2030-04-20';Principal=1.750d;PriorInterest=0.028d}
    @{Date=[datetime]'2031-02-28';Principal=0.161d;PriorInterest=0.00483d}
    @{Date=[datetime]'2032-04-20';Principal=1.000d;PriorInterest=0.0175d}
)

$cases = [ordered]@{
 W1 = @{
    Name='Warehouse Compounding'; Probability=0.60d; G=0.0325d; R=0.130d; Spread=0d
    USComp=@(5.5d,5.0d,4.1d,2.75d); CAComp=@(5.1d,4.7d,3.9d,2.75d); IntlComp=@(6.0d,5.5d,4.5d,3.1d)
    USNew=@(2.4d,2.3d,1.9d,0.85d); CANew=@(2.4d,2.2d,1.8d,0.85d); IntlNew=@(2.9d,2.8d,2.5d,1.25d)
    USMembers=@(3.8d,3.6d,3.2d,2.3d); CAMembers=@(3.9d,3.6d,3.2d,2.3d); IntlMembers=@(5.3d,5.0d,4.4d,3.1d)
    Yield=@(1.45d,1.40d,1.35d,1.05d); Gross=@(11.13d,11.17d,11.23d,11.20d,11.20d)
    Sga=@(8.85d,8.85d,8.84d,8.82d,8.82d); WC=@(-4.50d,-4.50d,-4.48d,-4.45d,-4.40d)
    Dna=@(0.90d,0.93d,0.95d,0.98d,1.02d); Capex=@(2.30d,2.26d,2.15d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
 W2 = @{
    Name='International Replication'; Probability=0.20d; G=0.0350d; R=0.135d; Spread=0d
    USComp=@(5.5d,5.0d,4.1d,2.8d); CAComp=@(5.1d,4.7d,4.0d,2.8d); IntlComp=@(6.4d,6.8d,6.4d,3.45d)
    USNew=@(2.4d,2.3d,1.9d,0.9d); CANew=@(2.4d,2.2d,1.8d,0.9d); IntlNew=@(4.1d,5.0d,5.3d,1.6d)
    USMembers=@(3.8d,3.6d,3.2d,2.4d); CAMembers=@(3.9d,3.6d,3.2d,2.4d); IntlMembers=@(6.2d,7.2d,7.5d,4.2d)
    Yield=@(1.45d,1.40d,1.35d,1.05d); Gross=@(11.12d,11.15d,11.18d,11.22d,11.30d)
    Sga=@(8.91d,8.94d,8.96d,8.90d,8.80d); WC=@(-4.38d,-4.23d,-4.10d,-4.20d,-4.36d)
    Dna=@(0.90d,0.94d,0.98d,1.07d,1.12d); Capex=@(2.55d,2.68d,2.72d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
 W3 = @{
    Name='Retail Media'; Probability=0.05d; G=0.0325d; R=0.130d; Spread=0d
    USComp=@(5.5d,5.0d,4.1d,2.75d); CAComp=@(5.1d,4.7d,3.9d,2.75d); IntlComp=@(6.0d,5.5d,4.5d,3.1d)
    USNew=@(2.4d,2.3d,1.9d,0.85d); CANew=@(2.4d,2.2d,1.8d,0.85d); IntlNew=@(2.9d,2.8d,2.5d,1.25d)
    USMembers=@(3.8d,3.6d,3.2d,2.3d); CAMembers=@(3.9d,3.6d,3.2d,2.3d); IntlMembers=@(5.3d,5.0d,4.4d,3.1d)
    Yield=@(1.45d,1.40d,1.35d,1.05d); Gross=@(11.13d,11.17d,11.23d,11.20d,11.20d)
    Sga=@(8.85d,8.85d,8.84d,8.82d,8.82d); WC=@(-4.50d,-4.49d,-4.47d,-4.44d,-4.39d)
    Dna=@(0.90d,0.94d,0.97d,1.02d,1.04d); Capex=@(2.36d,2.33d,2.21d)
    Med=@(0.015d,0.09d,0.21d,0.55d,0.62d); MediaMargin=@(0d,22d,34d,43d,30d)
 }
 W4 = @{
    Name='Membership Erosion'; Probability=0.10d; G=0.0275d; R=0.110d; Spread=0.004d
    USComp=@(3.9d,2.8d,2.4d,2.2d); CAComp=@(4.3d,3.6d,3.0d,2.4d); IntlComp=@(5.8d,5.3d,4.3d,3.0d)
    USNew=@(2.1d,1.65d,1.20d,0.65d); CANew=@(2.2d,1.8d,1.40d,0.65d); IntlNew=@(2.7d,2.6d,2.0d,0.9d)
    USMembers=@(2.0d,0.65d,0.65d,1.65d); CAMembers=@(2.8d,1.95d,1.7d,1.9d); IntlMembers=@(4.7d,4.3d,3.6d,2.8d)
    Yield=@(1.15d,0.75d,0.70d,0.90d); Gross=@(11.12d,11.10d,11.07d,11.04d,11.04d)
    Sga=@(8.88d,8.93d,8.98d,9.05d,9.02d); WC=@(-4.46d,-4.23d,-4.02d,-3.78d,-3.70d)
    Dna=@(0.90d,0.94d,0.98d,1.01d,1.03d); Capex=@(2.24d,2.10d,1.91d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
 W5 = @{
    Name='Cost Parity'; Probability=0.04d; G=0.0250d; R=$null; Spread=0.009d
    USComp=@(4.0d,3.3d,2.45d,1.95d); CAComp=@(4.2d,3.6d,2.65d,2.14d); IntlComp=@(5.3d,4.7d,3.6d,2.8d)
    USNew=@(2.05d,1.7d,1.1d,0.55d); CANew=@(2.1d,1.8d,1.25d,0.55d); IntlNew=@(2.6d,2.4d,1.85d,0.85d)
    USMembers=@(2.7d,2.15d,1.85d,1.6d); CAMembers=@(3.2d,2.55d,2.05d,1.8d); IntlMembers=@(4.8d,4.25d,3.45d,2.75d)
    Yield=@(1.2d,1.05d,0.90d,0.90d); Gross=@(11.11d,11.05d,10.99d,10.68d,10.55d)
    Sga=@(8.89d,8.93d,8.98d,9.08d,9.02d); WC=@(-4.40d,-4.12d,-3.82d,-3.25d,-2.90d)
    Dna=@(0.90d,0.94d,0.99d,1.05d,1.07d); Capex=@(2.36d,2.31d,2.21d)
    Med=@(0d,0d,0d,0d,0d); MediaMargin=@(0d,0d,0d,0d,0d)
 }
}

$distress = @{
    Probability=0.01d; Time=5; Inventory=0.70d; Receivables=0.90d; FixedAssets=0.57d
    OtherAssets=0.22d; OtherCurrentClaims=0.70d; OtherLongClaims=0.75d
    LeaseClaims=0.40d; AdminAndPriority=2.5d
}

if ([Math]::Abs((100d / (1d + 0.10d)) / (1d + 0.10d) - 100d / 1.21d) -gt 0.000000000001d) {
    throw 'Known discount calculation failed.'
}
$r = $treasuryYield + $equityRiskPremium

function At-Anchor([decimal[]]$Values, [int[]]$Years, [int]$Year) {
    for ($i = 1; $i -lt $Years.Count; $i++) {
        if ($Year -le $Years[$i]) {
            return $Values[$i-1] + ($Values[$i] - $Values[$i-1]) * ($Year - $Years[$i-1]) / ($Years[$i] - $Years[$i-1])
        }
    }
    return $Values[-1]
}

function Sum-Decimal($Values) {
    $result = 0d
    foreach ($value in $Values) { $result += [decimal]$value }
    return $result
}

$augDebt = $notesAugust + $finLeaseCurrent + $finLeaseLong
$augLiquid = $cashInvestAugust - $cardReceivables
$augFree = $augLiquid - $minimumCash - $blocked
$augIC = $equityAugust + $augDebt - $augFree
$leverage = $augDebt / $augIC
$augOca = $currentAssetsAugust - $cashInvestAugust + $cardReceivables
$augOcl = $currentLiabsAugust - $currentNotes - $finLeaseCurrent - $currentOpLease
$augOncl = $otherLiabs - $finLeaseLong
$augLease = $currentOpLease + $longOpLease
$augWc = $augOca - $augOcl
if ($augOca + $minimumCash + $blocked + $ppeAugust + $otherAssets + $opRou - $augOcl - $augOncl - $augLease -ne $augIC) {
    throw 'Opening filed invested capital does not reconcile.'
}

$geoNames = @('US','CA','Intl')
$priorNineGeo = @()
$nineWeekProxy = @()
for ($i = 0; $i -lt 3; $i++) {
    $priorNineGeo += $priorNineWeeks * $reportedRevenue[$i] / 303.154d
    $nineWeekProxy += $priorNineGeo[$i] * (1d + $latestNineWeekGeoComp[$i])
}
$nineWeekScale = $latestNineWeeks / (Sum-Decimal $nineWeekProxy)
$fy27Sales = @()
$fy27Fees = @()
$stubSales = @()
$stubFees = @()
$rolledSales = @()
$rolledFees = @()
for ($i = 0; $i -lt 3; $i++) {
    $mix = $reportedRevenue[$i] / 303.154d
    $oldSales = $reportedSales * $mix
    $oldFees = $reportedFees * $mix
    $observedNine = $nineWeekProxy[$i] * $nineWeekScale
    $fy27Sales += $observedNine + ($oldSales - $priorNineGeo[$i]) * (1d + $fy27PostNineComp[$i] + $fy27PostNineOpening[$i])
    $feeGrowth = (1d + $fy27FeeMembers[$i]) * (1d + $fy27FeeYield[$i])
    $fy27Fees += $oldFees * $feeGrowth
    $priorNov = ($priorThirteenWeeks - $priorNineWeeks) * $mix
    $priorExtraDay = $priorNov / 28d
    $stubSales += $observedNine + ($priorNov + $priorExtraDay) * (1d + $novemberGrowthEstimate[$i])
    $priorStubFees = $priorQuarterFees * $mix * $preDateDays / $priorQuarterDays
    $stubFees += $priorStubFees * $feeGrowth
    $rolledSales += $oldSales - $priorNineGeo[$i] - $priorNov - $priorExtraDay + $stubSales[$i]
    $rolledFees += $oldFees - $priorStubFees + $stubFees[$i]
}
$stubRev = (Sum-Decimal $stubSales) + (Sum-Decimal $stubFees)
$rolledRev = (Sum-Decimal $rolledSales) + (Sum-Decimal $rolledFees)
$stubNonWcCash = ($priorQuarterCfo - $priorQuarterWcCash) * $stubRev / $priorQuarterRevenue
$stubWcCash = $priorQuarterWcCash * $cashSourceFraction
$stubDna = $priorQuarterDna * $stubRev / $priorQuarterRevenue
$stubCapexFraction = $priorQuarterCapex / $priorFullYearCapex * $preDateDays / $priorQuarterDays
$stubCapex = $planCapexFY27 * $stubCapexFraction
$stubDividend = $quarterlyDividend * $lastBasicShares / 1000d
$estimatedLiquid = $augLiquid + $stubNonWcCash + $stubWcCash + $tariffCash - $stubCapex - $stubDividend - $specialDividend - $knownBuybackEstimate - $awardTaxCash
$excess = $estimatedLiquid - $minimumCash - $blocked
$openingPpe = $ppeAugust + $stubCapex - $stubDna
$openingOca = $augOca + $stubAssetBuild
$openingWc = $augWc - $stubWcCash
$openingOcl = $openingOca - $openingWc
$openingIC = $openingPpe + $openingWc + $minimumCash + $blocked + $otherAssets + $opRou - $augOncl - $augLease
$openingEquity = $openingIC - $augDebt
$p1Capex = $planCapexFY27 - $stubCapex + $estimateCapexFY28 * $stubCapexFraction * $p1Fy28Days / $preDateDays
$fy27Revenue = (Sum-Decimal $fy27Sales) + (Sum-Decimal $fy27Fees)
$cashTaxRates = @()
for ($i = 0; $i -lt $historicCashTax.Count; $i++) {
    $cashTaxRates += $historicCashTax[$i] / $historicPretax[$i]
}
$priceSmartROIC = $priceSmartEbit * (1d - $priceSmartTax / $priceSmartPretax) /
    (($priceSmartCapital25 + $priceSmartCapital26) / 2d)

function Get-Case($Id, $Case, [decimal]$Rate, [decimal]$BorrowShare, [switch]$HoldRatios) {
    $incomeAnchors = @(1,2,3,5,10)
    $growthAnchors = @(2,3,5,10)
    $coupon = $baseCoupon + $Case.Spread
    $normalR = $Case.R
    if ($null -eq $normalR) { $normalR = $r }
    $terminalR = $Case.R
    if ($null -eq $terminalR) { $terminalR = $Rate }
    $growth = $Case.G
    $dates = $valuationDate
    $geoSales = @()
    $geoFees = @()
    $results = @()
    $prevRev = $rolledRev
    $prevPpe = $openingPpe
    $prevWc = $openingWc + $minimumCash
    $prevOther = $otherAssets + $opRou - $augOncl - $augLease + $blocked
    $prevDebt = $augDebt
    $prevEquity = $openingEquity
    $legacyInterest = $interestAugust
    $accumulatedDiscount = 1d
    $pvYears = 0d
    $hold = $null

    for ($year = 1; $year -le 10; $year++) {
        $sales = @()
        $fees = @()
        $driverYear = [Math]::Max(2,$year)
        for ($i = 0; $i -lt 3; $i++) {
            $geo = $geoNames[$i]
            $comp = (At-Anchor $Case["$($geo)Comp"] $growthAnchors $driverYear) / 100d
            $new = (At-Anchor $Case["$($geo)New"] $growthAnchors $driverYear) / 100d
            $member = (At-Anchor $Case["$($geo)Members"] $growthAnchors $driverYear) / 100d
            $yield = (At-Anchor $Case.Yield $growthAnchors $driverYear) / 100d
            if ($year -eq 1) {
                $stubDays = $p1Fy28Days / $preDateDays
                $sales += $fy27Sales[$i] - $stubSales[$i] + $stubSales[$i] * (1d + $comp + $new) * $stubDays
                $fees += $fy27Fees[$i] - $stubFees[$i] + $stubFees[$i] * (1d + $member) * (1d + $yield) * $stubDays
            } else {
                $sales += $geoSales[$i] * (1d + $comp + $new)
                $fees += $geoFees[$i] * (1d + $member) * (1d + $yield)
            }
        }

        $merch = Sum-Decimal $sales
        $fee = Sum-Decimal $fees
        $media = $sales[0] * (At-Anchor $Case.Med $incomeAnchors $year) / 100d
        $mediaCost = $media * (1d - (At-Anchor $Case.MediaMargin $incomeAnchors $year) / 100d)
        $rev = $merch + $fee + $media
        $coreCost = $merch * (1d - (At-Anchor $Case.Gross $incomeAnchors $year) / 100d)
        $sga = $merch * (At-Anchor $Case.Sga $incomeAnchors $year) / 100d
        $sbc = $merch * $sbcRatio
        $ebit = $rev - $coreCost - $mediaCost - $sga - $sbc
        $wcRatio = (At-Anchor $Case.WC $incomeAnchors $year) / 100d
        $dnaRatio = (At-Anchor $Case.Dna $incomeAnchors $year) / 100d
        $otherRatio = ($otherAssets + $opRou - $augOncl - $augLease) / $rolledRev
        $cashRatio = $minimumCash / $rolledRev
        $endingOperatingCash = $rev * $cashRatio
        $leaseAdds = $rev * $financeLeaseCapitalRatio
        $steadyCapexRatio = $dnaRatio + ($growth / $normalR) * ($ebit / $rev) * (1d - $taxRate) -
            ($wcRatio + $cashRatio + $otherRatio) * $growth / (1d + $growth) - $financeLeaseCapitalRatio
        $capexRatio = (At-Anchor ($Case.Capex + @($steadyCapexRatio * 100d)) @(2,3,5,10) $driverYear) / 100d
        if ($year -ge 6) {
            # Use the actual P10 margin to determine P10 capex in a second pass.
            if ($null -ne $Case.SteadyCapex) {
                $capexRatio = (At-Anchor @($Case.Capex[-1],($Case.SteadyCapex * 100d)) @(5,10) $year) / 100d
            } elseif ($year -eq 10) { $capexRatio = $steadyCapexRatio }
        }
        if ($year -eq 1) { $capexRatio = $p1Capex / $rev }
        if ($HoldRatios -and $year -gt $preFadeYear) {
            $wcRatio = $hold.WCRatio
            $dnaRatio = $hold.DnaRatio
            $capexRatio = $hold.CapexRatio
            $ebit = $rev * $hold.Margin
            $sga = $rev - $coreCost - $mediaCost - $sbc - $ebit
        }
        $endingOca = $openingOca * $rev / $rolledRev
        $endingOcl = $endingOca - $rev * $wcRatio
        $endingWc = $endingOca + $endingOperatingCash - $endingOcl
        $working = $endingWc - $prevWc
        $endingOtherAssets = $otherAssets * $rev / $rolledRev
        $endingRou = $opRou * $rev / $rolledRev
        $endingOncl = $augOncl * $rev / $rolledRev
        $endingLeaseLiab = $augLease * $rev / $rolledRev
        $endingOther = $endingOtherAssets + $endingRou - $endingOncl - $endingLeaseLiab + $blocked
        $otherInvestment = $endingOther - $prevOther + $leaseAdds
        $capex = $rev * $capexRatio
        $dna = $rev * $dnaRatio
        $netInvestment = $capex - $dna + $working + $otherInvestment
        $borrowing = $BorrowShare * $netInvestment
        $endDate = $dates.AddYears(1)
        $interest = $legacyInterest + ($prevDebt - $augDebt) * $coupon
        foreach ($maturity in $maturities) {
            if ($maturity.Date -gt $dates -and $maturity.Date -le $endDate) {
                $change = $maturity.Principal * $coupon - $maturity.PriorInterest
                $interest += $change * [decimal]($endDate - $maturity.Date).Days / [decimal]($endDate - $dates).Days
                $legacyInterest += $change
            }
        }
        $pretax = $ebit - $interest
        $tax = [Math]::Max(0d,$pretax) * $taxRate
        $ni = $pretax - $tax
        $fcf = $ni - $netInvestment + $borrowing
        $endDebt = $prevDebt + $borrowing
        $endEquity = $prevEquity + $ni - $fcf
        $endPpe = $prevPpe + $capex + $leaseAdds - $dna
        $operatingAssets = $endingOca + $endingOperatingCash + $endPpe + $endingOtherAssets + $endingRou + $blocked
        $operatingLiabs = $endingOcl + $endingOncl + $endingLeaseLiab
        if ([Math]::Abs($operatingAssets - $operatingLiabs - $endDebt - $endEquity) -gt 0.000000001d) {
            throw ("Balance does not reconcile: {0} year {1}." -f $Id,$year)
        }
        $accumulatedDiscount *= 1d + $Rate
        $pv = $fcf / $accumulatedDiscount
        $pvYears += $pv
        $dates = $endDate
        $row = [pscustomobject]@{
            Year=$year; End=$dates.ToString('yyyy-MM-dd'); US=$sales[0]+$fees[0]+$media
            CA=$sales[1]+$fees[1]; Intl=$sales[2]+$fees[2]; Merch=$merch; Fees=$fee; Media=$media
            Revenue=$rev; Growth=$rev/$prevRev-1d; Cogs=$coreCost+$mediaCost; Sga=$sga; SBC=$sbc
            EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni
            Dna=$dna; Capex=$capex; WC=$working; Other=$otherInvestment; NetInvestment=$netInvestment
            Borrow=$borrowing; OCF=$fcf; PV=$pv
            OperatingCash=$endingOperatingCash; OpCA=$endingOca; OpCL=$endingOcl; NetPPE=$endPpe
            OtherAssets=$endingOtherAssets; ROU=$endingRou; OtherLiabs=$endingOncl; OpLeases=$endingLeaseLiab
            OpAssets=$operatingAssets; OpLiabs=$operatingLiabs; Capital=$operatingAssets-$operatingLiabs
            Debt=$endDebt; Equity=$endEquity; DebtToEBITDA=$endDebt/($ebit+$dna)
            WCRatio=$wcRatio; DnaRatio=$dnaRatio; CapexRatio=$capexRatio
            SteadyCapex=$steadyCapexRatio
        }
        if ($year -eq $preFadeYear) { $hold = $row }
        $results += $row
        $geoSales = $sales
        $geoFees = $fees
        $prevRev = $rev
        $prevPpe = $endPpe
        $prevWc = $endingWc
        $prevOther = $endingOther
        $prevDebt = $endDebt
        $prevEquity = $endEquity
    }

    $last = $results[-1]
    $terminalRevenue = $last.Revenue * (1d + $growth)
    $terminalEbit = $last.EBIT * (1d + $growth)
    $terminalInterest = $legacyInterest + ($last.Debt - $augDebt) * $coupon
    $terminalNI = ($terminalEbit - $terminalInterest) * (1d - $taxRate)
    $terminalNopat = $terminalEbit * (1d - $taxRate)
    $terminalInvest = $growth / $terminalR * $terminalNopat
    $terminalBorrow = $BorrowShare * $terminalInvest
    $terminalOcf = $terminalNI - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalOcf / ($Rate - $growth)
    $pvTerminal = $terminalValue / $accumulatedDiscount
    $equityValue = $pvYears + $pvTerminal + $excess
    $terminalCapex = $terminalInvest + $last.Dna * (1d + $growth) - $endingWc * $growth -
        ($endingOther - $blocked) * $growth - $terminalRevenue * $financeLeaseCapitalRatio

    return [pscustomobject]@{
        ID=$Id; Name=$Case.Name; Probability=$Case.Probability; Rate=$Rate; R=$terminalR
        FY27Remainder=$fy27Revenue-$stubRev; FY28Front=$results[0].Revenue-($fy27Revenue-$stubRev)
        RefinancingCoupon=$coupon
        G=$growth; ReinvestShare=$growth/$terminalR; Schedule=$results; PVYears=$pvYears
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalInterest=$terminalInterest
        TerminalNopat=$terminalNopat; TerminalNI=$terminalNI; TerminalInvest=$terminalInvest
        TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOcf; TerminalValue=$terminalValue
        TerminalCapex=$terminalCapex; PVTerminal=$pvTerminal; EquityValue=$equityValue
        Unfloored=$equityValue*1000d/$shares; PerShare=[Math]::Max(0d,$equityValue)*1000d/$shares
    }
}

$firstPass = @{}
foreach ($id in $cases.Keys) {
    $firstPass[$id] = Get-Case $id $cases[$id] $r $leverage
    $cases[$id].SteadyCapex = $firstPass[$id].Schedule[-1].SteadyCapex
}

$center = @()
$assumptions = @()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Get-Case $id $case $r $leverage
    $minus = Get-Case $id $case ($r - 0.01d) $leverage
    $plus = Get-Case $id $case ($r + 0.01d) $leverage
    $noBorrow = Get-Case $id $case $r 0d
    $hold = Get-Case $id $case $r $leverage -HoldRatios
    $final = $base.Schedule[-1]
    if ([Math]::Abs($final.Growth - $case.G) -gt 0.02d) { throw "Terminal growth gap in $id." }
    if ([Math]::Abs($final.CapexRatio - $base.TerminalCapex / $base.TerminalRevenue) -gt 0.000000001d) {
        throw "Terminal capex ratio does not reconcile in $id."
    }
    $base | Add-Member -NotePropertyMembers @{Minus=$minus.PerShare;Plus=$plus.PerShare;NoBorrow=$noBorrow.PerShare;Hold=$hold.PerShare}
    $center += $base
    $assumptions += [pscustomobject]@{ID=$id; Inputs=$case}
}

# W6 asset-and-claim bridge, in real starting USD. A failed network consumes the excess cash before filing.
$distInventory = $inventoryAugust * $distress.Inventory
$distReceiv = ($otherBookReceivables + $cardReceivables) * $distress.Receivables
$distPpe = $ppeAugust * $distress.FixedAssets
$distOther = ($augOca - $inventoryAugust - $otherBookReceivables - $cardReceivables + $otherAssets) * $distress.OtherAssets
$distProceeds = $minimumCash + $distInventory + $distReceiv + $distPpe + $distOther
$distOtherCurrent = ($augOcl - $payablesAugust) * $distress.OtherCurrentClaims
$distLease = $augLease * $distress.LeaseClaims
$distOtherLong = $augOncl * $distress.OtherLongClaims
$distClaims = $augDebt + $payablesAugust + $distOtherCurrent + $distLease + $distOtherLong + $distress.AdminAndPriority
$distNet = $distProceeds - $distClaims
$distRawValues = @()
foreach ($discountRate in @($r,($r-0.01d),($r+0.01d))) {
    $factor = 1d
    for ($i = 0; $i -lt $distress.Time; $i++) { $factor *= 1d + $discountRate }
    $distRawValues += $distNet / $factor * 1000d / $shares
}
$w6 = [pscustomobject]@{
    ID='W6'; Name='Financial Distress'; Probability=$distress.Probability; Time=$distress.Time
    Cash=$minimumCash; Inventory=$distInventory; Receivables=$distReceiv; PPE=$distPpe; Other=$distOther
    Proceeds=$distProceeds; Debt=$augDebt; Trade=$payablesAugust; Current=$distOtherCurrent
    Leases=$distLease; Long=$distOtherLong; Admin=$distress.AdminAndPriority; Claims=$distClaims; RawRecovery=$distNet
    BreakEvenPpeRecovery=($distClaims-$distProceeds+$distPpe)/$ppeAugust
    Unfloored=$distRawValues[0]; PerShare=[Math]::Max(0d,$distRawValues[0])
    Minus=[Math]::Max(0d,$distRawValues[1]); Plus=[Math]::Max(0d,$distRawValues[2])
    RawMinus=$distRawValues[1]; RawPlus=$distRawValues[2]
    NoBorrow=[Math]::Max(0d,$distRawValues[0]); Hold=[Math]::Max(0d,$distRawValues[0])
}
$weighted = 0d
$probabilityTotal = 0d
foreach ($outcome in ($center + @($w6))) {
    $weighted += $outcome.Probability * $outcome.PerShare
    $probabilityTotal += $outcome.Probability
}
if ($probabilityTotal -ne 1d) { throw 'The probabilities do not sum to one.' }

$result = [pscustomobject]@{
    Constants=[pscustomobject]@{
        Date=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasuryYield; ERP=$equityRiskPremium; Rate=$r
        Debt=$augDebt; AugustIC=$augIC; AugustFree=$augFree; L=$leverage; Shares=$shares; Excess=$excess
        AugustLiquid=$augLiquid; Reserve=$minimumCash; Blocked=$blocked; StubNWCash=$stubNonWcCash
        StubWcCash=$stubWcCash; StubCfo=$stubNonWcCash+$stubWcCash; StubCapex=$stubCapex; OrdinaryDividend=$stubDividend
        Special=$specialDividend; TaxWithholding=$awardTaxCash; Buybacks=$knownBuybackEstimate; Tariff=$tariffCash
        EstimatedLiquid=$estimatedLiquid; OpeningPPE=$openingPpe; OCA=$openingOca; OCL=$openingOcl
        OpAssets=$openingPpe+$openingOca+$minimumCash+$blocked+$otherAssets+$opRou; OpLiabs=$openingOcl+$augOncl+$augLease
        OWC=$openingWc+$minimumCash; OtherAssets=$otherAssets; OtherLiabs=$augOncl; ROU=$opRou; OpLease=$augLease
        OpenEquity=$openingEquity; OpenCapital=$openingIC; StubSales=$stubSales; StubFees=$stubFees; StubRevenue=$stubRev
        FY27Sales=$fy27Sales; FY27Fees=$fy27Fees; FY27Revenue=$fy27Revenue
        RolledRevenue=$rolledRev; Period1Capex=$p1Capex; StubDna=$stubDna
        CashTaxRates=$cashTaxRates; PriceSmartROIC=$priceSmartROIC; WalmartROI=$walmartReportedROI
        TotalProbability=$probabilityTotal; WeightedValue=$weighted
    }
    Outcomes=$center; Distress=$w6; Inputs=$assumptions
}
if ($Json) { $result | ConvertTo-Json -Depth 8 -Compress }
else {
    $result.Constants | Format-List
    foreach ($outcome in $center) {
        $outcome | Select-Object -Property * -ExcludeProperty Schedule | Format-List
        $outcome.Schedule | Format-Table Year,End,US,CA,Intl,Revenue,EBIT,NI,OCF,Debt,Equity
    }
    $w6 | Format-List
}
