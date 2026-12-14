param(
    [ValidateSet('Base','Screen','Detail')][string]$Mode = 'Detail',
    [switch]$BeforeEvidence
)
$ErrorActionPreference = 'Stop'
$Treasury = 0.0493d
$ERP = 0.0462d
$Rate = $Treasury + $ERP
$Growth = 0.0275d
$Shares = 141.751120d + 145.579d - 142.253d
$HistoricalRevenue = 6.466491d
$CashAndInvestments = 2.635597d
$PostClosingBuybacks = 0.043200d
$MinimumCash = 0.450d
$TrappedCash = 0.250d
$SeniorNotes = 0.400d
$Convert = 2.875d
$FinanceLeases = 0.038703d
$Debt = $SeniorNotes + $Convert + $FinanceLeases
$BookEquity = 3.138d
$GrowthDebtCost = $Treasury + 0.0175d
$LeaseCost = 0.0756d
$Legacy2026NWC = @(1.434155d, 0.835552d, 0.592343d, 0.795895d, 0.549574d, 0.296727d)
$HistoricalPPE = 0.523462d
$HistoricalIntangible = 0.240988d
$HistoricalGoodwill = 0.548860d
$HistoricalOtherOperating = 0.165699d - 0.046709d + 0.044449d - 0.049224d
$HistoricalNetDTA = 1.057689d
$HistoricalTaxPayable = 0.073039d
$HistoricalSupplierAdvance = 0.120d
$HistoricalAmort = @(0.052715d,0.038863d,0.036997d,0.035274d,0.010105d,0.000071d,0d,0d,0d,0d)
$InServiceAmort = 0.066963d / 5
$StubDays = 41d
$QuarterDays = 91d
$FirstQuarter = 1.850d
$StubCapex = 0.325d * $StubDays / 364d
$StubDA = 0.200d * $StubDays / 364d
$StubWC = 0.090d
$StubAdvance = 0.030d
$StubEBITMargin = 0.183d
$StubTax = 0.17d
$StubInterest = (0.016d + $FinanceLeases * $LeaseCost) * $StubDays / 365d
$StubSales = $FirstQuarter * $StubDays / $QuarterDays
$StubCash = ($StubSales * $StubEBITMargin - $StubInterest) * (1 - $StubTax) + $StubDA - $StubCapex - $StubWC - $StubAdvance
$Excess = $CashAndInvestments - $PostClosingBuybacks + $StubCash - $MinimumCash - $TrappedCash
$InvestedCapital = $BookEquity + $Debt - ($CashAndInvestments - $MinimumCash - $TrappedCash)
$L = $Debt / $InvestedCapital
$StrongMarket = @(23d,26.5d,31d,26.97d,29.667d,33d,36.15d,39.55d,43.15d,45d)
$RestrainedMarket = @(23d,24d,25d,21.75d,23.925d,25.3d,26.6d,27.75d,29d,30d)
$GrowthWeights = @(0d,.10d,.25d,.38d,.55d,.65d,.75d,.85d,.93d,1d)
$SystemPrice = @(1d,.99d,.985d,.959d,.955d,.949d,.943d,.937d,.931d,.925d)
$MerchantPrice = @(1d,.965d,.935d,.88d,.866d,.85d,.835d,.821d,.809d,.797d)
$InsidePrice = @(1d,.975d,.95d,.915d,.9d,.887d,.874d,.861d,.848d,.835d)
$RoutePrice = @(1d,.985d,.97d,.95d,.94d,.929d,.918d,.909d,.9d,.891d)
$DaysAR = @(81d,80d,78d,85d,80d,77d,75d,74d,73d,73d)
$DaysInventory = @(102d,103d,105d,125d,95d,89d,85d,82d,81d,80d)
$DaysPayables = @(83d,85d,87d,92d,86d,84d,83d,82d,82d,82d)
$AdvanceRate = @(.027d,.030d,.032d,.040d,.021d,.016d,.013d,.012d,.012d,.012d)
$DefaultGrossRecovery = @(0.85d,0.45d,0.25d,0.45d,0.20d)
$DefaultLiquidity = 0.60d
$DefaultAdministration = 0.125d
$DTAUse = 0.085d
$HedgeCredit = @(0.043d,0.043d,0.043d,0.043d,0.035d,0d,0d,0d,0d,0d)
$UsableTaxCreditRate = 0.018d
$OpticalGrossPadding = 0.02d

# WAN shares are blended commercial reach. Inside and routing are volumes at a fixed reference mix and price.
$Cases = [ordered]@{
    A = @{ Name='Systems Franchise'; P=.35d; Market='Strong'; Moat=$true; FY27=8.60d; Q128=2.45d;
        Share=@(.266d,.282d,.295d,.305d,.319d,.314d,.308d,.305d,.301d,.30d);
        Inside=@(.64d,.83d,1.03d,.95d,1.18d,1.20d,1.22d,1.25d,1.28d,1.30d);
        Route=@(1.50d,1.72d,1.95d,1.83d,2.05d,2.20d,2.35d,2.50d,2.59d,2.65d);
        Gross=@(.465d,.495d,.522d,.455d,.499d,.503d,.498d,.491d,.483d,.478d); Module=.34d; Tech=.0015d; Target5=14d; Target10=19d }
    B = @{ Name='Dual Franchise'; P=.15d; Market='Strong'; Moat=$true; FY27=8.65d; Q128=2.55d;
        Share=@(.266d,.289d,.297d,.308d,.323d,.322d,.32d,.317d,.314d,.3111111111d);
        Inside=@(.69d,1.40d,3.30d,3.0d,5.5d,6.7d,7.70d,8.55d,9.12d,9.38d);
        Route=@(1.50d,1.76d,2.00d,1.90d,2.13d,2.29d,2.45d,2.62d,2.76d,2.88d);
        Gross=@(.465d,.497d,.524d,.456d,.501d,.505d,.501d,.494d,.488d,.481d); Module=.34d; Tech=.0035d; Target5=18d; Target10=26d }
    C = @{ Name='Open Procurement'; P=.20d; Market='Strong'; Moat=$false; FY27=8.58d; Q128=2.33d;
        Share=@(.265d,.258d,.248d,.254d,.253d,.243d,.232d,.225d,.217d,.2111111111d);
        Inside=@(.62d,.78d,.90d,.84d,.92d,.98d,1.04d,1.10d,1.15d,1.2d);
        Route=@(1.49d,1.62d,1.70d,1.62d,1.72d,1.83d,1.94d,2.05d,2.15d,2.23d);
        Gross=@(.463d,.465d,.453d,.393d,.428d,.427d,.423d,.419d,.415d,.411d); Module=.53d; Tech=.001d; Target5=11d; Target10=13.5d }
    D = @{ Name='Concentrated Clusters'; P=.15d; Market='Restrained'; Moat=$true; FY27=8.55d; Q128=2.20d;
        Share=@(.265d,.281d,.256d,.266d,.263d,.263d,.264d,.265d,.266d,.2666666667d);
        Inside=@(.60d,.70d,.77d,.71d,.75d,.80d,.84d,.89d,.93d,.96d);
        Route=@(1.48d,1.51d,1.54d,1.46d,1.53d,1.61d,1.68d,1.78d,1.87d,1.96d);
        Gross=@(.459d,.469d,.464d,.402d,.445d,.453d,.456d,.453d,.450d,.447d); Module=.35d; Tech=.0007d; Target5=9d; Target10=11.5d }
    E = @{ Name='Merchant Squeeze'; P=.09d; Market='Restrained'; Moat=$false; FY27=8.51d; Q128=2.05d;
        Share=@(.263d,.252d,.222d,.227d,.200d,.192d,.188d,.186d,.184d,.1833333333d);
        Inside=@(.57d,.58d,.59d,.52d,.50d,.52d,.53d,.54d,.55d,.56d);
        Route=@(1.46d,1.46d,1.40d,1.31d,1.30d,1.35d,1.42d,1.48d,1.55d,1.61d);
        Gross=@(.454d,.442d,.420d,.363d,.385d,.393d,.394d,.392d,.390d,.389d); Module=.54d; Tech=.0004d; Target5=7d; Target10=8.5d }
    F = @{ Name='Merchant Interconnects'; P=.05d; Market='Strong'; Moat=$false; FY27=8.60d; Q128=2.48d;
        Share=@(.265d,.267d,.260d,.266d,.266d,.258d,.251d,.245d,.239d,.2333333333d);
        Inside=@(.65d,1.30d,2.50d,2.25d,3.45d,4.40d,5.10d,5.80d,6.25d,6.55d);
        Route=@(1.49d,1.67d,1.78d,1.65d,1.77d,1.90d,2.00d,2.12d,2.24d,2.36d);
        Gross=@(.461d,.469d,.464d,.401d,.431d,.434d,.43d,.426d,.422d,.418d); Module=.53d; Tech=.0030d; Target5=13.5d; Target10=19.5d }
}

$CleanAssumptions = [ordered]@{ G=$Growth; WANGrowth=1d; WANPrice=1d; SharePremium=0d; OpticalGross=0d; MerchantGross=0d;
    InsideVolume=1d; RNDPad=0d; SalesPad=0d; CostGrowth=0.033d; Tax=0.210d; R=0.14d;
    CapexPad=0d; WCPad=0d; RefiCost=$GrowthDebtCost; StubWC=$StubWC; MinimumCash=$MinimumCash; TrappedCash=$TrappedCash }
$FinalChanges = [ordered]@{ SharePremium=-.0125d; RNDPad=.005d }
$Ranges = [ordered]@{
    G=@(.022d,.0325d); WANGrowth=@(.84d,1.17d); WANPrice=@(.96d,1.035d); SharePremium=@(-.035d,.025d);
    OpticalGross=@(-.044d,.034d); MerchantGross=@(-.05d,.025d); InsideVolume=@(.57d,1.31d);
    RNDPad=@(-.012d,.020d); SalesPad=@(-.008d,.009d); CostGrowth=@(.023d,.047d);
    Tax=@(.175d,.245d); R=@(.112d,.181d); CapexPad=@(-.009d,.011d); WCPad=@(-.040d,.058d);
    RefiCost=@(.060d,.085d); StubWC=@(.045d,.140d); MinimumCash=@(.35d,.60d); TrappedCash=@(.10d,.40d)
}

function Get-Factor([decimal]$rate, [int]$n) {
    $factor = 1d
    for ($i = 0; $i -lt $n; $i++) { $factor *= 1 + $rate }
    return $factor
}

function Get-Assumptions([string]$key, [decimal]$value) {
    $settings = [ordered]@{}
    foreach ($k in $CleanAssumptions.Keys) { $settings[$k] = $CleanAssumptions[$k] }
    if (!$BeforeEvidence) { foreach ($k in $FinalChanges.Keys) { $settings[$k] = $FinalChanges[$k] } }
    if ($key) { $settings[$key] = $value }
    return $settings
}

function Get-Waterfall {
    $assetClaims = @($Legacy2026NWC[0],$Legacy2026NWC[1],$Legacy2026NWC[2],$HistoricalPPE,$HistoricalIntangible+$HistoricalGoodwill)
    $gross = $DefaultLiquidity
    for ($j = 0; $j -lt $assetClaims.Count; $j++) { $gross += $assetClaims[$j] * $DefaultGrossRecovery[$j] }
    $priority = $Debt + $Legacy2026NWC[3] + $Legacy2026NWC[4] + $HistoricalTaxPayable + $DefaultAdministration
    return [pscustomobject]@{ Gross=$gross; Priority=$priority; Residual=$gross - $priority; Date='2031-09-15' }
}

function Invoke-Case([string]$id, [System.Collections.IDictionary]$a, [decimal]$discount, [switch]$noBorrow, [switch]$holdRatios) {
    $openingExcess = $Excess - ($a.StubWC - $StubWC) - ($a.MinimumCash - $MinimumCash) - ($a.TrappedCash - $TrappedCash)
    $openingReserve = $a.MinimumCash + $a.TrappedCash
    $invested = $InvestedCapital + ($openingReserve - $MinimumCash - $TrappedCash)
    $fundingShare = $Debt / $invested
    if ($noBorrow) { $fundingShare = 0d }
    if ($id -eq 'G') {
        $waterfall = Get-Waterfall
        $rawDefault = $waterfall.Residual / (Get-Factor $discount 5) / $Shares * 1000
        return [pscustomobject]@{ Id=$id; Name='Credit Restructuring'; P=.01d; Raw=$rawDefault; Value=[math]::Max(0d,$rawDefault); Waterfall=$waterfall }
    }

    $c = $Cases[$id]
    $market = $StrongMarket
    if ($c.Market -eq 'Restrained') { $market = $RestrainedMarket }
    $loan = $Debt
    $oldWC = $Legacy2026NWC[0] + $Legacy2026NWC[1] + $Legacy2026NWC[2] - $Legacy2026NWC[3] - $Legacy2026NWC[4] - $Legacy2026NWC[5] + $openingReserve + $a.StubWC
    $ppe = $HistoricalPPE + $StubCapex - ($StubDA - .006d)
    $intang = $HistoricalIntangible - .006d
    $newIntang = 0d
    $otherNet = $HistoricalOtherOperating
    $supplier = $HistoricalSupplierAdvance + $StubAdvance
    $dta = $HistoricalNetDTA
    $taxPool = $DTAUse
    $equity = $oldWC + $ppe + $intang + $HistoricalGoodwill + $otherNet + $supplier + $dta - $HistoricalTaxPayable - $loan
    $previousRevenue = $HistoricalRevenue
    $installed = 1d
    $discountFactor = 1d
    $presentExplicit = 0d
    $held = $null
    $rows = for ($n = 0; $n -lt 10; $n++) {
        $year = $n + 1
        $trend = $GrowthWeights[$n]
        $newMarket = $market[$n] * (1 + ($a.WANGrowth - 1) * $trend)
        $commercialShare = $c.Share[$n]
        if ($c.Moat) { $commercialShare += $a.SharePremium * $trend }
        $merchantMix = .24d + ($c.Module - .24d) * $trend
        $systemUnits = ($newMarket * $commercialShare * (1 - $merchantMix)) / $SystemPrice[$n]
        $merchantUnits = ($newMarket * $commercialShare * $merchantMix) / $MerchantPrice[$n]
        $wanPriceRealization = 1d + ($a.WANPrice - 1) * $trend
        $wan = ($systemUnits * $SystemPrice[$n] + $merchantUnits * $MerchantPrice[$n]) * $wanPriceRealization
        $insideTilt = 1d
        if ($id -in @('B','F')) { $insideTilt += ($a.InsideVolume - 1) * $trend }
        $inside = $c.Inside[$n] * $insideTilt * $InsidePrice[$n]
        $routing = .5846d * $c.Route[$n] * $RoutePrice[$n]

        # Translate projected deployments to maintenance contracts, licenses and installation jobs.
        $wanForAttachment = $wan
        if ($n -eq 0) { $wanForAttachment = 6.3d }
        $deployed = $wanForAttachment / 4.5d
        $installed = .77d * $installed + .23d * $deployed
        $servicePrice = Get-Factor .018d $year
        $maintenance = .3591d * $installed * $servicePrice
        $implementation = .3384d * ($deployed + .08d * $inside / .65d) * $servicePrice
        $advisory = .0489d * (1 + .55d * ($installed - 1)) * $servicePrice
        $services = $maintenance + $implementation + $advisory
        $platform = .383628d * (1 + .65d * ($installed - 1)) * (Get-Factor .016d $year)
        $blue = .091787d * (1 + .46d * ($installed - 1)) * (Get-Factor .009d $year)
        if ($n -eq 0) {
            $revenue = $c.FY27 + ($c.Q128 - $FirstQuarter) * $StubDays / $QuarterDays
            $wan = $revenue - $inside - $routing - $platform - $blue - $services
            $commercialShare = $wan / $newMarket
        } else {
            $revenue = $wan + $inside + $routing + $platform + $blue + $services
        }

        # Supplier ordering, receivable days and stocked products determine capital.
        $optGross = $c.Gross[$n] + $a.OpticalGross * (.35d + .65d * $trend)
        $merchantGross = $optGross - .095d + $a.MerchantGross * (.25d + .75d * $trend)
        $systemGross = $optGross + $OpticalGrossPadding
        $insideGross = .392d + .057d * $trend + .70d * $a.MerchantGross * $trend
        if ($id -in @('B','F')) { $insideGross += .023d * $trend }
        $routeGross = .376d + .018d * $trend
        if (!$c.Moat) { $routeGross -= .024d * $trend }
        $serviceGross = .407d + .018d * $trend
        if ($year -eq 4) { $insideGross -= .02d; $routeGross -= .034d; $serviceGross -= .037d }
        $productCost = $wan / $wanPriceRealization * (1 - $systemGross * (1 - $merchantMix) - $merchantGross * $merchantMix) + $inside * (1 - $insideGross) + $routing * (1 - $routeGross)
        $serviceAndSoftwareCost = $platform * .15d + $blue * .55d + $services * (1 - $serviceGross)
        $costDrift = Get-Factor $a.CostGrowth $year
        $directRD = (.61d + .055d + .076d + .0368d + .0045d) * $costDrift + .014d * $wan + .065d * $inside + .027d * $routing + $a.RNDPad * $revenue * (.2d + .8d * $trend)
        $selling = .465d * $costDrift + (.015d + $a.SalesPad * $trend) * $revenue
        $general = .173d * $costDrift + .008d * $revenue
        $sbc = (.031d - .004d * $trend) * $revenue
        $otherCost = .0018d * $revenue
        if ($year -eq 4) { $otherCost += .006d * $revenue }

        $ageAmort = $HistoricalAmort[$n]
        if ($year -eq 1) { $ageAmort += ($HistoricalAmort[1] - $HistoricalAmort[0]) * $StubDays / 364d }
        if ($year -ge 3 -and $year -le 7) { $ageAmort += $InServiceAmort }
        $ageAmort = [math]::Min($ageAmort, $intang)
        $techSpend = $c.Tech * $revenue
        $newAmort = .20d * $newIntang + .10d * $techSpend
        $acquiredAmort = $ageAmort + $newAmort
        $overallCost = $productCost + $serviceAndSoftwareCost
        $ebit = $revenue - $overallCost - $directRD - $selling - $general - $sbc - $otherCost - $acquiredAmort

        $capexRate = @(.0377d,.048d,.048d,.037d,.039d,.036d,.034d,.033d,.032d,.0315d)[$n] + $a.CapexPad * (.3d + .7d * $trend)
        if ($id -in @('B','F')) { $capexRate += .007d * $trend }
        if ($c.Market -eq 'Restrained') { $capexRate -= .005d * $trend }
        $capex = $capexRate * $revenue
        $plantDA = .235d * $ppe + .105d * $capex
        $da = $plantDA + $acquiredAmort
        $receivables = $revenue * $DaysAR[$n] / 365d
        $inventories = $productCost * $DaysInventory[$n] / 365d
        $prepaids = $revenue * (.080d + $a.WCPad * (.30d + .70d * $trend))
        $payables = $productCost * $DaysPayables[$n] / 365d
        $accrued = .081d * $revenue
        $deferred = .038d * $revenue
        $reserve = $a.TrappedCash + $a.MinimumCash + .052d * ($revenue - $HistoricalRevenue)
        if ($holdRatios -and $year -ge 8) {
            $ratio = $revenue / $held.Revenue
            $ebit = $held.EBIT * $ratio
            $capex = $held.Capex * $ratio
            $da = $held.DA * $ratio
            $plantDA = $da - $acquiredAmort
            $receivables = $held.AR * $ratio
            $inventories = $held.Inventory * $ratio
            $prepaids = $held.Prepaids * $ratio
            $payables = $held.AP * $ratio
            $accrued = $held.Accrued * $ratio
            $deferred = $held.DeferredRevenue * $ratio
            $reserve = $held.OperatingCash * $ratio
        }
        $wc = $receivables + $inventories + $prepaids + $reserve - $payables - $accrued - $deferred
        $deltaWC = $wc - $oldWC
        $nextSupplier = $AdvanceRate[$n] * ($wan + $inside + $routing)
        $nextOther = $HistoricalOtherOperating + .014d * ($revenue - $HistoricalRevenue)
        $otherReinvestment = $nextSupplier - $supplier + $nextOther - $otherNet + $techSpend
        $netInvestment = $capex - $da + $deltaWC + $otherReinvestment
        $borrow = $fundingShare * $netInvestment

        # Interest is on opening principal, with the original tranches repriced only after maturity.
        $seniorRate = .04d
        if ($year -eq 4) { $seniorRate = .04d * 51d / 365d + $a.RefiCost * 314d / 365d }
        if ($year -gt 4) { $seniorRate = $a.RefiCost }
        $convertRate = 0d
        if ($year -eq 5) { $convertRate = $a.RefiCost * 87d / 365d }
        if ($year -gt 5) { $convertRate = $a.RefiCost }
        $interest = $SeniorNotes * $seniorRate + $Convert * $convertRate + $FinanceLeases * $LeaseCost + ($loan - $Debt) * $a.RefiCost
        $pretax = $ebit - $interest
        $taxProvision = [math]::Max(0d, $pretax * $a.Tax)
        $benefit = [math]::Min($taxPool, [math]::Max(0d,$pretax * $UsableTaxCreditRate))
        $hedgeBenefit = [math]::Min($HedgeCredit[$n], [math]::Max(0d,$taxProvision - $benefit))
        $taxPool -= $benefit
        $taxBenefit = $benefit + $hedgeBenefit
        $tax = $taxProvision - $taxBenefit
        $netIncome = $pretax - $tax
        $owner = $netIncome - $netInvestment + $borrow
        $discountFactor *= 1 + $discount
        $pv = $owner / $discountFactor
        $presentExplicit += $pv

        $ppe += $capex - $plantDA
        $intang -= $ageAmort
        $newIntang += $techSpend - $newAmort
        $dta -= $taxBenefit
        $loan += $borrow
        $equity += $netIncome - $taxBenefit - $owner
        $assets = $receivables + $inventories + $prepaids + $reserve + $ppe + $intang + $newIntang + $HistoricalGoodwill + $nextOther + $nextSupplier + $dta
        $liabilities = $payables + $accrued + $deferred + $loan + $HistoricalTaxPayable
        if ([math]::Abs($assets - $liabilities - $equity) -gt .000000001d) { throw "Balance error $id period $year" }
        $row = [pscustomobject][ordered]@{
            Id=$id; Year=$year; Date="$(2026 + $year)-12-11"; Revenue=$revenue; Growth=($revenue/$previousRevenue-1);
            Market=$newMarket; WANShare=$commercialShare; WAN=$wan; Inside=$inside; Routing=$routing; Platform=$platform; Blue=$blue; Services=$services;
            Maintenance=$maintenance; Implementation=$implementation; Advisory=$advisory; ProductCost=$productCost; OtherCOGS=$serviceAndSoftwareCost;
            DirectRD=$directRD; Selling=$selling; GA=$general; SBC=$sbc; OtherCost=$otherCost; AcquiredAmort=$acquiredAmort;
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; CashTax=$tax; TaxBenefit=$taxBenefit; Income=$netIncome;
            DA=$da; Capex=$capex; DeltaWC=$deltaWC; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; Borrow=$borrow; OwnerCF=$owner; PV=$pv;
            AR=$receivables; Inventory=$inventories; Prepaids=$prepaids; OperatingCash=$reserve; AP=$payables; Accrued=$accrued; DeferredRevenue=$deferred;
            NWC=$wc; PPE=$ppe; Intangibles=$intang+$newIntang; Goodwill=$HistoricalGoodwill; OtherOpNet=$nextOther; SupplierAdvance=$nextSupplier;
            DTA=$dta; TaxPayable=$HistoricalTaxPayable; Debt=$loan; Equity=$equity; Assets=$assets; Liabilities=$liabilities; Check=$assets-$liabilities-$equity
        }
        if ($year -eq 7) { $held = $row }
        $previousRevenue = $revenue
        $oldWC = $wc
        $supplier = $nextSupplier
        $otherNet = $nextOther
        $row
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $a.G)
    $terminalEBIT = $last.Margin * $terminalRevenue
    $terminalNOPAT = $terminalEBIT * (1 - $a.Tax)
    $terminalInterest = ($last.Debt - $FinanceLeases) * $a.RefiCost + $FinanceLeases * $LeaseCost
    $terminalIncome = ($terminalEBIT - $terminalInterest) * (1 - $a.Tax)
    $terminalReturn = $discount
    if ($c.Moat) { $terminalReturn = $a.R }
    $terminalReinvestment = $a.G / $terminalReturn * $terminalNOPAT
    $terminalCapex = $last.Capex * (1 + $a.G)
    $terminalDA = $last.DA * (1 + $a.G)
    $terminalWC = $last.NWC * $a.G
    $terminalOther = $terminalReinvestment - ($terminalCapex - $terminalDA + $terminalWC)
    $terminalBorrow = $fundingShare * $terminalReinvestment
    $terminalOwner = $terminalIncome - $terminalReinvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($discount - $a.G)
    $presentTerminal = $terminalValue / $discountFactor
    $raw = ($presentExplicit + $presentTerminal + $openingExcess) / $Shares * 1000
    return [pscustomobject]@{ Id=$id; Name=$c.Name; P=$c.P; Rows=$rows; ExplicitPV=$presentExplicit; TerminalPV=$presentTerminal; Excess=$openingExcess;
        TerminalRev=$terminalRevenue; TerminalEBIT=$terminalEBIT; NOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest; TerminalIncome=$terminalIncome;
        R=$terminalReturn; ReinvestShare=$a.G/$terminalReturn; TerminalInvest=$terminalReinvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TV=$terminalValue;
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther;
        Raw=$raw; Value=[math]::Max(0d,$raw); P5Gap=$rows[4].Revenue/$c.Target5-1; P10Gap=$last.Revenue/$c.Target10-1 }
}

function Invoke-Portfolio([System.Collections.IDictionary]$a, [decimal]$discount, [switch]$noBorrow, [switch]$holdRatios) {
    $values = foreach ($key in @('A','B','C','D','E','F','G')) {
        Invoke-Case $key $a $discount -noBorrow:$noBorrow -holdRatios:$holdRatios
    }
    $weighted = 0d
    $total = 0d
    foreach ($result in $values) { $weighted += $result.P * $result.Value; $total += $result.P }
    if ($total -ne 1d) { throw 'Probabilities do not sum to 1' }
    return [pscustomobject]@{ Values=$values; Weighted=$weighted }
}

if ((Get-Factor .1d 2) -ne 1.21d -or [decimal]1 / (Get-Factor .1d 2) * 121d -ne 100d) { throw 'Decimal test failed' }
$assumptions = Get-Assumptions
$base = Invoke-Portfolio $assumptions $Rate
"r=$Rate g=$($assumptions.G) L=$L invested capital=$InvestedCapital shares=$Shares excess=$Excess stub CFO before payout=$StubCash"
"Base weighted value: {0:N3}" -f $base.Weighted
if ($Mode -eq 'Screen') {
    foreach ($key in $Ranges.Keys) {
        $limits = $Ranges[$key]
        $low = (Invoke-Portfolio (Get-Assumptions $key $limits[0]) $Rate).Weighted
        $high = (Invoke-Portfolio (Get-Assumptions $key $limits[1]) $Rate).Weighted
        [pscustomobject]@{ Key=$key; Low=$limits[0]; High=$limits[1]; AtLow=$low; AtHigh=$high; Spread=[math]::Abs($high-$low) }
    }
    return
}

$base.Values | Select-Object Id, P, Value, Raw, ExplicitPV,TerminalPV,R,ReinvestShare,P5Gap,P10Gap | Format-Table -AutoSize
if ($Mode -eq 'Base') { return }
$minus = Invoke-Portfolio $assumptions ($Rate - .01d)
$plus = Invoke-Portfolio $assumptions ($Rate + .01d)
$noLoan = Invoke-Portfolio $assumptions $Rate -noBorrow
$hold = Invoke-Portfolio $assumptions $Rate -holdRatios
$format = [System.Globalization.CultureInfo]::InvariantCulture
function Format-Value([decimal]$value, [string]$pattern='0.00') { return $value.ToString($pattern, $format) }
$blocks = New-Object 'System.Collections.Generic.List[string]'
foreach ($case in $base.Values) {
    $key = $case.Id
    if ($key -eq 'G') { continue }
    $blocks.Add("### $key $($case.Name)")
    $blocks.Add('')
    $blocks.Add('| P | WAN / Inside / Routing / Platform / Blue / Services | Sales | COGS / R&D / S&M / G&A / SBC / Other incl. acquired amort. | EBIT (% sales) | Interest / cash tax | NI to common |')
    $blocks.Add('|---:|---|---:|---|---:|---|---:|')
    foreach ($row in $case.Rows) {
        $segments = (@($row.WAN,$row.Inside,$row.Routing,$row.Platform,$row.Blue,$row.Services) | ForEach-Object { Format-Value $_ }) -join ' / '
        $costs = (@(($row.ProductCost+$row.OtherCOGS),$row.DirectRD,$row.Selling,$row.GA,$row.SBC,($row.OtherCost+$row.AcquiredAmort)) | ForEach-Object { Format-Value $_ }) -join ' / '
        $blocks.Add("| $($row.Year) | $segments | $(Format-Value $row.Revenue) | $costs | $(Format-Value $row.EBIT) ($(Format-Value (100*$row.Margin) '0.0')%) | $(Format-Value $row.Interest) / $(Format-Value $row.CashTax) | $(Format-Value $row.Income) |")
    }
    $blocks.Add('')
    $blocks.Add('| P | D&A | Capex | Change WC | Other reinv. | Net borrowing | Owner CF / PV | Closing WC / PP&E / other net operating assets | Debt / funding equity |')
    $blocks.Add('|---:|---:|---:|---:|---:|---:|---|---|---|')
    foreach ($row in $case.Rows) {
        $asset = (@($row.NWC,$row.PPE,($row.Intangibles+$row.Goodwill+$row.OtherOpNet+$row.SupplierAdvance+$row.DTA-$row.TaxPayable)) | ForEach-Object { Format-Value $_ }) -join ' / '
        $blocks.Add("| $($row.Year) | $(Format-Value $row.DA) | $(Format-Value $row.Capex) | $(Format-Value $row.DeltaWC) | $(Format-Value $row.OtherReinvestment) | $(Format-Value $row.Borrow) | $(Format-Value $row.OwnerCF) / $(Format-Value $row.PV) | $asset | $(Format-Value $row.Debt) / $(Format-Value $row.Equity) |")
    }
    $blocks.Add('')
    $blocks.Add("Terminal revenue $(Format-Value $case.TerminalRev), EBIT $(Format-Value $case.TerminalEBIT), NOPAT $(Format-Value $case.NOPAT), interest $(Format-Value $case.TerminalInterest), net income $(Format-Value $case.TerminalIncome), net investment $(Format-Value $case.TerminalInvest), borrowing $(Format-Value $case.TerminalBorrow), owner CF $(Format-Value $case.TerminalOwner), terminal value $(Format-Value $case.TV). Explicit PV $(Format-Value $case.ExplicitPV), terminal PV $(Format-Value $case.TerminalPV), excess $(Format-Value $case.Excess), raw $(Format-Value $case.Raw), floored $(Format-Value $case.Value).")
    $blocks.Add("Terminal reinvestment bridge: capex $(Format-Value $case.TerminalCapex), D&A $(Format-Value $case.TerminalDA), WC $(Format-Value $case.TerminalWC), other implied investment $(Format-Value $case.TerminalOther).")
    $blocks.Add('')
    $case.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $PSScriptRoot "02-model-schedule-$key.csv")
}
$blocks | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
for ($i = 0; $i -lt $base.Values.Count; $i++) {
    "{0} sens: {1:N2}, {2:N2}, {3:N2}, {4:N2}" -f $base.Values[$i].Id,$minus.Values[$i].Value,$plus.Values[$i].Value,$noLoan.Values[$i].Value,$hold.Values[$i].Value
}
"Weighted sensitivities: {0:N2}, {1:N2}, {2:N2}, {3:N2}" -f $minus.Weighted,$plus.Weighted,$noLoan.Weighted,$hold.Weighted
"Default waterfall: $($base.Values[-1].Waterfall | Out-String)"
