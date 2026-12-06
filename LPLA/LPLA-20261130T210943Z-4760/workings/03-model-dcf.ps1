param([switch]$Compact)
$ErrorActionPreference = 'Stop'

# Unless noted, money and shares are in millions, and rates are decimal fractions.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]0.0493 # Treasury daily 10-year par yield, Nov. 30, 2026
$erp = [decimal]0.0441 # Damodaran adjusted trailing-payout implied U.S. ERP, Nov. 1, 2026
$discountRate = $treasury + $erp
$shares = [decimal]78.178413
$taxRate = [decimal]0.26
$earlyCashTaxCredit = [decimal]2.4 # P1 and P2, from approximately $4.9m recorded net credits
$borrowRate = [decimal]0.0585 # November 2026 public note coupon, used on all modeled opening debt
$portabilityBorrowRate = [decimal[]](.0585,.0625,.0675,.0675) # spread stress, bounded by LPL's existing 6.75% note coupon
$excessCashYield = [decimal]0.0493
$minimumCorporateCash = [decimal]450
$corporateCash = [decimal]562.759

# September 30, 2026 consolidated financial condition, at GAAP carrying values.
$filed = [ordered]@{
    Cash = [decimal]1059.019; SegregatedCash = [decimal]1694.088; RestrictedCash = [decimal]149.970
    ClientReceivables = [decimal]1119.673; BrokerReceivables = [decimal]110.715; OtherReceivables = [decimal]1323.879
    TradingAndRegulatorySecurities = [decimal]155.287; AdvisorLoans = [decimal]3979.817; PPE = [decimal]1681.641
    Goodwill = [decimal]2699.747; BoughtIntangibles = [decimal]3472.226; OtherAssets = [decimal]2424.558
    ClientPayables = [decimal]2256.906; BrokerPayables = [decimal]217.055; CommissionPayables = [decimal]403.041
    AP = [decimal]782.312; OtherLiabilities = [decimal]2596.071
    DebtCarrying = [decimal]7802.917; Equity = [decimal]5812.318; Assets = [decimal]19870.620
}
$septFaceDebt = [decimal]7836
$postSepDraw = [decimal]411
$newNote = [decimal]750
$plannedPaydown = [decimal]743.6
$septemberCashOperating = $filed.Cash - ($corporateCash - $minimumCorporateCash)
$extraAssets = $filed.Cash - $septemberCashOperating
$removedAnnualExcessIncome = $extraAssets * $excessCashYield
$investedCapital = $filed.Equity + $filed.DebtCarrying - $extraAssets
$debtShare = $filed.DebtCarrying / $investedCapital
$openingDebt = $septFaceDebt + $postSepDraw + $newNote - $plannedPaydown
$openingNetWorking = $filed.SegregatedCash + $filed.ClientReceivables + $filed.BrokerReceivables + $filed.OtherReceivables +
    $filed.TradingAndRegulatorySecurities - $filed.ClientPayables - $filed.BrokerPayables - $filed.CommissionPayables - $filed.AP
$otherNetOpAssets = $septemberCashOperating + $filed.RestrictedCash + $filed.OtherAssets - $filed.OtherLiabilities

# Q4 2026 forecast from Q3 actuals and October 27 Q4 outlook. Estimates are on a normalized basis.
$q4 = [ordered]@{
    Advisory = [decimal]2990; Commission = [decimal]1270; ClientCash = [decimal]490; Sponsor = [decimal]417
    Service = [decimal]215; Transaction = [decimal]82; NetOperatingInterest = ([decimal]47.4 - $removedAnnualExcessIncome / 4); Other = [decimal]20
    AdvisoryPayout = [decimal]3770.1; Clearing = [decimal]52; CoreGA = [decimal]565; Promo = [decimal]88
    LoanExpense = [decimal]160; OrdinaryRegulatory = [decimal]7; SBC = [decimal]22.5
    PropertyDA = [decimal]130; IntangibleDA = [decimal]71.413; Capex = [decimal]235
}
$fy25FourthQuarterRevenue = [decimal]4932.470 # FY2025 less nine-month 2025 reported revenue
$sepTTMRevenue = [decimal]20401.557
$fy26NineMonthCoreGA = [decimal]1583.5
$nineMonth26Revenue = [decimal]15469.087
$q4YearFractionInP1 = [decimal]1 / 3 # one month of a quarter
$fy27FractionInP1 = [decimal]11 / 12
$decEnd = [ordered]@{ AdvisoryAssets = [decimal]1590000; BrokerageAssets = [decimal]1010000; CashBalances = [decimal]56500; AdvisorsInThousands = [decimal]32.75 }

# Forecast anchors for periods 1, 2, 5 and 10. Piecewise linear interpolation fills intervening years.
# Assets are all client assets including acquired/third-party custody already in the company KPI.
# Revenue drivers: asset growth, yields, count growth, dollars per advisor. Costs are tied to their own bases.
$path = [ordered]@{
    A = @{
        Name = 'Platform Holds'; Probability = [decimal]0.55; TerminalGrowth = [decimal]0.035; MoatReturn = [decimal]0.12
        AdvGrowth = [decimal[]](.10,.09,.065,.039); BrokerGrowth = [decimal[]](.034,.035,.032,.030)
        CashGrowth = [decimal[]](.055,.045,.039,.035); AdvisorGrowth = [decimal[]](.030,.040,.032,.020)
        AdvYield = [decimal[]](.00740,.00739,.00733,.00726); BrokerYield = [decimal[]](.00502,.00500,.00495,.00490)
        SweepYield = [decimal[]](.0354,.0340,.0327,.0320); SponsorYield = [decimal[]](.000657,.000658,.000638,.000620)
        AncillaryPerAdvisor = [decimal[]](44,45,46,50); Payout = [decimal[]](.884,.883,.8835,.885)
        CorporateGrowth = [decimal[]](.0542,.050,.040,.032); ClearingRatio = [decimal[]](.0095,.0093,.0090,.0092)
        PromoRegRatio = [decimal[]](.018,.017,.0155,.0150); SBCRatio = [decimal[]](.00425,.00425,.00425,.00425)
        LoanExpenseRatio = [decimal[]](.028,.0265,.024,.0225); LoanBuildRatio = [decimal[]](.014,.013,.010,.007)
        CapexRatio = [decimal[]](.0395,.036,.032,.0305); PropertyDARatio = [decimal[]](.0230,.0236,.0242,.0245)
        IncrementalWCRatio = [decimal[]](.078,.078,.075,.074); DealRatio = [decimal[]](.013,.013,.014,.0175)
        IncrementalOwnedPurchaseRatio = [decimal[]](0,0,0,0); ClosingCashCost = [decimal]50
    }
    B = @{
        Name = 'Sweep Reset'; Probability = [decimal]0.20; TerminalGrowth = [decimal]0.0325; MoatReturn = [decimal]0.12
        AdvGrowth = [decimal[]](.097,.090,.062,.037); BrokerGrowth = [decimal[]](.035,.035,.031,.027)
        CashGrowth = [decimal[]](.065,.071,.048,.036); AdvisorGrowth = [decimal[]](.032,.038,.031,.018)
        AdvYield = [decimal[]](.00739,.00737,.00731,.00724); BrokerYield = [decimal[]](.00500,.00498,.00493,.00488)
        SweepYield = [decimal[]](.0328,.0268,.0243,.0240); SponsorYield = [decimal[]](.000654,.000650,.000630,.000614)
        AncillaryPerAdvisor = [decimal[]](44,45,46,50); Payout = [decimal[]](.884,.884,.8845,.8855)
        CorporateGrowth = [decimal[]](.073,.050,.038,.030); ClearingRatio = [decimal[]](.0096,.0095,.0093,.0093)
        PromoRegRatio = [decimal[]](.019,.018,.016,.0155); SBCRatio = [decimal[]](.00425,.00425,.00425,.00425)
        LoanExpenseRatio = [decimal[]](.0285,.028,.0257,.024); LoanBuildRatio = [decimal[]](.014,.013,.010,.007)
        CapexRatio = [decimal[]](.0405,.037,.033,.031); PropertyDARatio = [decimal[]](.0233,.0240,.0245,.0245)
        IncrementalWCRatio = [decimal[]](.080,.080,.077,.075); DealRatio = [decimal[]](.011,.011,.0115,.0135)
        IncrementalOwnedPurchaseRatio = [decimal[]](0,0,0,0); ClosingCashCost = [decimal]50
    }
    C = @{
        Name = 'Advisor Portability'; Probability = [decimal]0.15; TerminalGrowth = [decimal]0.025; MoatReturn = [decimal]0
        AdvGrowth = [decimal[]](.068,.053,.044,.031); BrokerGrowth = [decimal[]](.021,.016,.011,.013)
        CashGrowth = [decimal[]](.028,.020,.019,.024); AdvisorGrowth = [decimal[]](.014,.008,.006,.009)
        AdvYield = [decimal[]](.00734,.00726,.00712,.00699); BrokerYield = [decimal[]](.00499,.00494,.00486,.00478)
        SweepYield = [decimal[]](.0348,.0339,.0326,.0315); SponsorYield = [decimal[]](.000642,.000632,.000606,.000596)
        AncillaryPerAdvisor = [decimal[]](43.5,44,45,48); Payout = [decimal[]](.887,.892,.898,.900)
        CorporateGrowth = [decimal[]](.092,.048,.029,.023); ClearingRatio = [decimal[]](.0097,.0098,.0098,.0097)
        PromoRegRatio = [decimal[]](.019,.019,.018,.017); SBCRatio = [decimal[]](.00430,.0043,.0043,.0043)
        LoanExpenseRatio = [decimal[]](.0295,.031,.0315,.030); LoanBuildRatio = [decimal[]](.017,.016,.012,.007)
        CapexRatio = [decimal[]](.041,.038,.035,.032); PropertyDARatio = [decimal[]](.0235,.0242,.0252,.0255)
        IncrementalWCRatio = [decimal[]](.083,.083,.080,.077); DealRatio = [decimal[]](.011,.010,.009,.0085)
        IncrementalOwnedPurchaseRatio = [decimal[]](0,0,0,0); ClosingCashCost = [decimal]70
    }
    D = @{
        Name = 'Practice Ownership'; Probability = [decimal]0.08; TerminalGrowth = [decimal]0.035; MoatReturn = [decimal]0.12
        AdvGrowth = [decimal[]](.10,.092,.070,.039); BrokerGrowth = [decimal[]](.035,.036,.032,.029)
        CashGrowth = [decimal[]](.056,.047,.039,.035); AdvisorGrowth = [decimal[]](.031,.041,.032,.020)
        AdvYield = [decimal[]](.00740,.00739,.00734,.00727); BrokerYield = [decimal[]](.00502,.00500,.00495,.00490)
        SweepYield = [decimal[]](.0354,.0340,.0327,.0320); SponsorYield = [decimal[]](.000657,.000658,.000638,.000620)
        AncillaryPerAdvisor = [decimal[]](44,45,46,50); Payout = [decimal[]](.884,.883,.882,.883)
        CorporateGrowth = [decimal[]](.061,.052,.041,.033); ClearingRatio = [decimal[]](.0095,.0093,.0090,.0092)
        PromoRegRatio = [decimal[]](.018,.017,.0155,.015); SBCRatio = [decimal[]](.00425,.00425,.00425,.00425)
        LoanExpenseRatio = [decimal[]](.0285,.027,.025,.0235); LoanBuildRatio = [decimal[]](.015,.014,.010,.007)
        CapexRatio = [decimal[]](.041,.038,.034,.0315); PropertyDARatio = [decimal[]](.0233,.0240,.0248,.0250)
        IncrementalWCRatio = [decimal[]](.079,.079,.076,.074); DealRatio = [decimal[]](.013,.013,.012,.013)
        IncrementalOwnedPurchaseRatio = [decimal[]](.015,.021,.022,.019); ClosingCashCost = [decimal]50
    }
}
$boughtIntangibleFraction = [decimal]0.65
$newIntangibleLife = [decimal]14
# September 10-Q Note 7, 2027–30. $245m annual run-off judgment thereafter.
$existingIntangibleDACalendar = [decimal[]](281.914,280.217,273.858,271.381,245,245,245,245,245,245)
$ownershipRunoff = [decimal]0.10
$ownedIncrementalRevenueYield = [decimal]0.21
$ownedVariableCostRate = [decimal]0.36
$defaultProbability = [decimal]0.02
$distressLoanRecovery = [decimal]0.80
$distressPropertyRecovery = [decimal]0.55
$distressFranchiseRecovery = [decimal]0.25
$defaultAdminCost = [decimal]200

function Get-RateAtPeriod([decimal[]]$Anchor, [int]$Period) {
    if ($Period -le 2) { return $Anchor[$Period - 1] }
    if ($Period -le 5) { return $Anchor[1] + ($Anchor[2] - $Anchor[1]) * [decimal]($Period - 2) / 3 }
    $Anchor[2] + ($Anchor[3] - $Anchor[2]) * [decimal]($Period - 5) / 5
}

function Get-Midpoint([decimal]$Opening, [decimal]$Closing) { ($Opening + $Closing) / 2 }
function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$denominator = 1
    for ($i = 1; $i -le $Period; $i++) { $denominator *= (1 + $Rate) }
    1 / $denominator
}

if ((Get-DiscountFactor .25 2) -ne [decimal]0.64 -or (Get-RateAtPeriod ([decimal[]](1,2,5,10)) 4) -ne [decimal]4) {
    throw 'Known calculation failed.'
}

[decimal]$q4Revenue = $q4.Advisory + $q4.Commission + $q4.ClientCash + $q4.Sponsor + $q4.Service + $q4.Transaction + $q4.NetOperatingInterest + $q4.Other
[decimal]$q4Cost = $q4.AdvisoryPayout + $q4.Clearing + $q4.CoreGA + $q4.Promo + $q4.LoanExpense + $q4.OrdinaryRegulatory + $q4.SBC + $q4.PropertyDA + $q4.IntangibleDA
[decimal]$operatingBasisRevenue = $sepTTMRevenue + ($q4Revenue - $fy25FourthQuarterRevenue) * (1 - $q4YearFractionInP1)
[decimal]$fy26CoreGA = $fy26NineMonthCoreGA + $q4.CoreGA
[decimal]$openingCheck = $openingNetWorking + $otherNetOpAssets + $filed.AdvisorLoans + $filed.PPE + $filed.BoughtIntangibles + $filed.Goodwill
if ($openingCheck -ne $investedCapital) { throw "Opening operating balance does not tie: $openingCheck vs $investedCapital" }

function Get-Outcome([hashtable]$Case, [decimal]$Rate, [decimal]$FundingShare, [bool]$HoldRatios) {
    [decimal]$advStart = $decEnd.AdvisoryAssets
    [decimal]$brokerStart = $decEnd.BrokerageAssets
    [decimal]$cashStart = $decEnd.CashBalances
    [decimal]$advisorStart = $decEnd.AdvisorsInThousands
    [decimal]$previousRevenue = $operatingBasisRevenue
    [decimal]$fullCoreGA = $fy26CoreGA
    [decimal]$netWorking = $openingNetWorking
    [decimal]$loanAssets = $filed.AdvisorLoans
    [decimal]$ppe = $filed.PPE
    [decimal]$intang = $filed.BoughtIntangibles
    [decimal]$newIntangiblesPlaced = 0
    [decimal]$goodwill = $filed.Goodwill
    [decimal]$practiceAssets = 0
    [decimal]$debt = $openingDebt
    [decimal]$equity = $investedCapital - $debt
    [decimal]$pv = 0
    $preFade = $null

    $rows = @(foreach ($period in 1..10) {
        $firstPeriod = $period -eq 1
        [decimal]$decWeight = 0
        [decimal]$periodWeight = 1
        if ($firstPeriod) { $decWeight = $q4YearFractionInP1; $periodWeight = $fy27FractionInP1 }
        [decimal]$advEnd = $advStart * (1 + (Get-RateAtPeriod $Case.AdvGrowth $period) * $periodWeight)
        [decimal]$brokerEnd = $brokerStart * (1 + (Get-RateAtPeriod $Case.BrokerGrowth $period) * $periodWeight)
        [decimal]$cashEnd = $cashStart * (1 + (Get-RateAtPeriod $Case.CashGrowth $period) * $periodWeight)
        [decimal]$advisorEnd = $advisorStart * (1 + (Get-RateAtPeriod $Case.AdvisorGrowth $period) * $periodWeight)
        [decimal]$advAvg = Get-Midpoint $advStart $advEnd
        [decimal]$brokerAvg = Get-Midpoint $brokerStart $brokerEnd
        [decimal]$adv = $q4.Advisory * $decWeight + $advAvg * (Get-RateAtPeriod $Case.AdvYield $period) * $periodWeight
        [decimal]$broker = $q4.Commission * $decWeight + $brokerAvg * (Get-RateAtPeriod $Case.BrokerYield $period) * $periodWeight
        [decimal]$cash = $q4.ClientCash * $decWeight + (Get-Midpoint $cashStart $cashEnd) * (Get-RateAtPeriod $Case.SweepYield $period) * $periodWeight
        [decimal]$sponsor = $q4.Sponsor * $decWeight + ($advAvg + $brokerAvg) * (Get-RateAtPeriod $Case.SponsorYield $period) * $periodWeight
        [decimal]$decAncillary = ($q4.Service + $q4.Transaction + $q4.NetOperatingInterest + $q4.Other) * $decWeight
        [decimal]$ancillary = $decAncillary + ((Get-Midpoint $advisorStart $advisorEnd) * (Get-RateAtPeriod $Case.AncillaryPerAdvisor $period) - $removedAnnualExcessIncome) * $periodWeight
        [decimal]$platformRevenue = $adv + $broker + $cash + $sponsor + $ancillary
        [decimal]$nextYearPlatform = $platformRevenue - $q4Revenue * $decWeight
        [decimal]$ownedPurchases = $platformRevenue * (Get-RateAtPeriod $Case.IncrementalOwnedPurchaseRatio $period)
        [decimal]$ownedProceeds = $practiceAssets * $ownershipRunoff
        [decimal]$closingPracticeAssets = $practiceAssets + $ownedPurchases - $ownedProceeds
        [decimal]$ownedRevenue = (Get-Midpoint $practiceAssets $closingPracticeAssets) * $ownedIncrementalRevenueYield
        [decimal]$revenue = $platformRevenue + $ownedRevenue
        [decimal]$payout = $q4.AdvisoryPayout * $decWeight + ($adv + $broker - ($q4.Advisory + $q4.Commission) * $decWeight) * (Get-RateAtPeriod $Case.Payout $period)
        [decimal]$clearing = $q4.Clearing * $decWeight + $nextYearPlatform * (Get-RateAtPeriod $Case.ClearingRatio $period)
        [decimal]$prevCore = $fullCoreGA
        $fullCoreGA *= 1 + (Get-RateAtPeriod $Case.CorporateGrowth $period)
        [decimal]$core = $q4.CoreGA * $decWeight + $fullCoreGA * $periodWeight
        if (!$firstPeriod) { $core = ($prevCore + $fullCoreGA * 11) / 12 }
        [decimal]$promo = ($q4.Promo + $q4.OrdinaryRegulatory) * $decWeight + $nextYearPlatform * (Get-RateAtPeriod $Case.PromoRegRatio $period)
        [decimal]$sbc = $q4.SBC * $decWeight + ($revenue - $q4Revenue * $decWeight) * (Get-RateAtPeriod $Case.SBCRatio $period)
        [decimal]$loanExpense = $q4.LoanExpense * $decWeight + $nextYearPlatform * (Get-RateAtPeriod $Case.LoanExpenseRatio $period)
        [decimal]$ownedCost = $ownedRevenue * $ownedVariableCostRate
        [decimal]$propertyDA = $q4.PropertyDA * $decWeight + $nextYearPlatform * (Get-RateAtPeriod $Case.PropertyDARatio $period)
        [decimal]$intangibleDA = $q4.IntangibleDA * $decWeight + $existingIntangibleDACalendar[$period-1] * $periodWeight
        if (!$firstPeriod) {
            $intangibleDA = ($existingIntangibleDACalendar[$period-2] + $existingIntangibleDACalendar[$period-1] * 11) / 12
            $intangibleDA += $newIntangiblesPlaced / $newIntangibleLife
        }
        [decimal]$capex = $q4.Capex * $decWeight + $nextYearPlatform * (Get-RateAtPeriod $Case.CapexRatio $period)
        [decimal]$changeRevenue = $revenue - $previousRevenue
        [decimal]$wcRatio = Get-RateAtPeriod $Case.IncrementalWCRatio $period
        [decimal]$loanRatio = Get-RateAtPeriod $Case.LoanBuildRatio $period
        if ($HoldRatios -and $period -gt 5) {
            $propertyDA = $preFade.PropertyDA / $preFade.Revenue * $revenue
            $intangibleDA = $preFade.IntangibleDA / $preFade.Revenue * $revenue
            $capex = $preFade.Capex / $preFade.Revenue * $revenue
            $wcRatio = $preFade.WCRatio
            $loanRatio = $preFade.LoanRatio
        }
        [decimal]$da = $propertyDA + $intangibleDA
        [decimal]$gross = $revenue - $payout - $clearing
        [decimal]$operating = $gross - $core - $promo - $sbc - $loanExpense - $ownedCost - $da
        if ($HoldRatios -and $period -gt 5) {
            [decimal]$heldOperating = $preFade.Margin * $revenue
            $core += $operating - $heldOperating # balancing overhead to apply the held margin
            $operating = $heldOperating
        }
        [decimal]$coupon = $borrowRate
        if ($Case.Name -eq 'Advisor Portability') { $coupon = Get-RateAtPeriod $portabilityBorrowRate $period }
        [decimal]$interest = $debt * $coupon
        [decimal]$pretax = $operating - $interest
        [decimal]$credit = 0
        if ($period -le 2) { $credit = $earlyCashTaxCredit }
        [decimal]$incomeTax = $pretax * $taxRate - $credit
        [decimal]$income = $pretax - $incomeTax
        [decimal]$wcInvestment = $changeRevenue * $wcRatio
        [decimal]$loanInvestment = $platformRevenue * $loanRatio
        [decimal]$ordinaryDealInvestment = $platformRevenue * (Get-RateAtPeriod $Case.DealRatio $period)
        [decimal]$integration = 0
        if ($firstPeriod) { $integration = $Case.ClosingCashCost }
        [decimal]$otherInvestment = $loanInvestment + $ordinaryDealInvestment + $ownedPurchases - $ownedProceeds + $integration
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$newBorrowing = $FundingShare * $netInvestment
        [decimal]$ownerCF = $income - $netInvestment + $newBorrowing
        [decimal]$df = Get-DiscountFactor $Rate $period
        $pv += $ownerCF * $df

        $netWorking += $wcInvestment
        $loanAssets += $loanInvestment
        $ppe += $capex - $propertyDA
        $intang += $ordinaryDealInvestment * $boughtIntangibleFraction - $intangibleDA
        $newIntangiblesPlaced += $ordinaryDealInvestment * $boughtIntangibleFraction
        $goodwill += $ordinaryDealInvestment * (1 - $boughtIntangibleFraction)
        $practiceAssets = $closingPracticeAssets
        [decimal]$startDebt = $debt
        $debt += $newBorrowing
        $equity += $income - $integration - $ownerCF
        [decimal]$netOperatingAssets = $netWorking + $loanAssets + $ppe + $intang + $goodwill + $practiceAssets + $otherNetOpAssets
        [decimal]$balanceError = $netOperatingAssets - $debt - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.0000001 -or $intang -lt 0) {
            throw "Balance failed: $($Case.Name) P$period difference $balanceError; intangible assets $intang."
        }

        $row = [pscustomobject]@{
            Period=$period; End=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); AdvEnd=$advEnd; BrokerEnd=$brokerEnd; CashEnd=$cashEnd; Advisors=$advisorEnd
            Revenue=$revenue; Growth=$changeRevenue/$previousRevenue; Advisory=$adv; Commission=$broker; CashRevenue=$cash; Sponsor=$sponsor; Ancillary=$ancillary; OwnedRevenue=$ownedRevenue
            Payout=$payout; Clearing=$clearing; Gross=$gross; CoreGA=$core; PromoReg=$promo; SBC=$sbc; LoanExpense=$loanExpense; OwnedCost=$ownedCost
            PropertyDA=$propertyDA; IntangibleDA=$intangibleDA; DA=$da; OpIncome=$operating; Margin=$operating/$revenue
            OpeningDebt=$startDebt; Coupon=$coupon; Interest=$interest; Pretax=$pretax; Taxes=$incomeTax; NetIncome=$income
            Capex=$capex; WC=$wcInvestment; WCRatio=$wcRatio; LoanRatio=$loanRatio; AdvisorLoanGrowth=$loanInvestment; CashLoanFunding=$loanInvestment+$loanExpense
            BaseDeals=$ordinaryDealInvestment; OwnedPurchase=$ownedPurchases; OwnedProceeds=$ownedProceeds; Integration=$integration; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; Borrowing=$newBorrowing; FCFE=$ownerCF; DiscountFactor=$df; PV=$ownerCF*$df
            EndingNWC=$netWorking; EndingLoans=$loanAssets; EndingPPE=$ppe; EndingIntangibles=$intang; EndingGoodwill=$goodwill
            EndingPractice=$practiceAssets; FixedOtherNet=$otherNetOpAssets; NetOpAssets=$netOperatingAssets; EndingDebt=$debt; EndingEquity=$equity; Error=$balanceError
            DebtToEBITDA=$debt/($operating+$da); EBITCoverage=$operating/$interest
        }
        if ($period -eq 5) { $preFade = $row }
        $advStart=$advEnd; $brokerStart=$brokerEnd; $cashStart=$cashEnd; $advisorStart=$advisorEnd; $previousRevenue=$revenue
        $row
    })

    $p10 = $rows[9]
    [decimal]$g = $Case.TerminalGrowth
    [decimal]$return = $Rate
    if ($Case.MoatReturn -gt 0) { $return = $Case.MoatReturn }
    if ($Rate -le $g -or $return -le $g) { throw 'Rate or return must exceed growth.' }
    [decimal]$p11Revenue = $p10.Revenue * (1 + $g)
    [decimal]$p11OpIncome = $p10.OpIncome * (1 + $g)
    [decimal]$p11NOPAT = $p11OpIncome * (1 - $taxRate)
    [decimal]$p11Interest = $p10.EndingDebt * $p10.Coupon
    [decimal]$p11Income = ($p11OpIncome - $p11Interest) * (1 - $taxRate)
    [decimal]$p11Investment = $g / $return * $p11NOPAT
    [decimal]$p11Capex = $p10.Capex * (1 + $g)
    [decimal]$p11DA = $p10.DA * (1 + $g)
    [decimal]$p11WC = $p10.WCRatio * ($p11Revenue - $p10.Revenue)
    [decimal]$p11Other = $p11Investment - ($p11Capex - $p11DA + $p11WC)
    [decimal]$p11Borrow = $FundingShare * $p11Investment
    [decimal]$p11CF = $p11Income - $p11Investment + $p11Borrow
    [decimal]$tv = $p11CF / ($Rate - $g)
    [decimal]$pvTV = $tv * $p10.DiscountFactor
    [decimal]$perShare = ($pv + $pvTV + $extraAssets) / $shares
    [pscustomobject]@{
        Years=$rows; Growth=$g; Return=$return; ReinvestPercent=$g/$return; P11Revenue=$p11Revenue; P11OpIncome=$p11OpIncome
        P11NOPAT=$p11NOPAT; P11Interest=$p11Interest; P11NI=$p11Income; P11Capex=$p11Capex; P11DA=$p11DA; P11WC=$p11WC
        P11Other=$p11Other; P11Investment=$p11Investment; P11Borrow=$p11Borrow; P11CF=$p11CF; TV=$tv; PVTV=$pvTV; PVP1to10=$pv
        Unfloored=$perShare; Value=[math]::Max([decimal]0,$perShare)
    }
}

$base = [ordered]@{}
$sens = [ordered]@{}
foreach ($id in $path.Keys) {
    $case = $path[$id]
    $base[$id] = Get-Outcome $case $discountRate $debtShare $false
    $sens[$id] = [pscustomobject]@{
        RateDown=(Get-Outcome $case ($discountRate-.01) $debtShare $false).Value
        RateUp=(Get-Outcome $case ($discountRate+.01) $debtShare $false).Value
        NoBorrow=(Get-Outcome $case $discountRate 0 $false).Value
        HoldRatios=(Get-Outcome $case $discountRate $debtShare $true).Value
    }
}

# Distressed asset realization. Net client and settlement amounts stay net of associated liabilities.
$defaultTangibleNet = $investedCapital + $extraAssets - $filed.Goodwill - $filed.BoughtIntangibles
$defaultLoanHaircut = $filed.AdvisorLoans * (1 - $distressLoanRecovery)
$defaultPropertyHaircut = $filed.PPE * (1 - $distressPropertyRecovery)
$defaultFranchise = ($filed.Goodwill + $filed.BoughtIntangibles) * $distressFranchiseRecovery
$defaultGrossResidual = $defaultTangibleNet - $defaultLoanHaircut - $defaultPropertyHaircut + $defaultFranchise - $defaultAdminCost - $openingDebt
$defaultUnfloored = $defaultGrossResidual / $shares
$defaultValue = [math]::Max([decimal]0,$defaultUnfloored)

function Write-Table([string[]]$Columns, [object[]]$Rows, [int]$Places = 1) {
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($item in $Rows) {
        $values = foreach ($column in $Columns) {
            $v = $item.$column
            if ($v -is [decimal]) { [decimal]::Round($v,$Places).ToString("F$Places",[cultureinfo]::InvariantCulture) } else { [string]$v }
        }
        '| ' + ($values -join ' | ') + ' |'
    }
}

[pscustomobject]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury; ERP=$erp; Rate=$discountRate; Shares=$shares; Excess=$extraAssets
    L=$debtShare; BookIC=$investedCapital; OpeningDebt=$openingDebt; OpeningNWC=$openingNetWorking; FixedNetOperatingAssets=$otherNetOpAssets
    OpeningEquity=$investedCapital-$openingDebt; RemovedAnnualExcessCashIncome=$removedAnnualExcessIncome
    Q4Revenue=$q4Revenue; Q4Costs=$q4Cost; Q4Op=$q4Revenue-$q4Cost; FY26Revenue=$nineMonth26Revenue+$q4Revenue; FY26CoreGA=$fy26CoreGA
    NovTrailingRevenueProxy=$operatingBasisRevenue; DecemberRevenue=$q4Revenue/3; DecemberOp=($q4Revenue-$q4Cost)/3
} | Format-List | Out-String -Width 200

foreach ($id in $path.Keys) {
    $answer = $base[$id]
    "## $id $($path[$id].Name)"
    if ($Compact) {
        $compactRows = $answer.Years | ForEach-Object {
            [pscustomobject]@{
                P=$_.Period; Adv=$_.Advisory; Comm=$_.Commission; Sweep=$_.CashRevenue; OtherRevenue=$_.Sponsor+$_.Ancillary+$_.OwnedRevenue
                Revenue=$_.Revenue; Gross=$_.Gross; Core=$_.CoreGA; SBC=$_.SBC; EBIT=$_.OpIncome; Margin=$_.Margin*100
                Interest=$_.Interest; Tax=$_.Taxes; NI=$_.NetIncome; DA=$_.DA; Capex=$_.Capex; WC=$_.WC; OtherInv=$_.OtherInvestment
                Borrow=$_.Borrowing; FCFE=$_.FCFE; PV=$_.PV; WCAndLoans=$_.EndingNWC+$_.EndingLoans; PPE=$_.EndingPPE
                Acquired=$_.EndingIntangibles+$_.EndingGoodwill+$_.EndingPractice; IC=$_.NetOpAssets; Debt=$_.EndingDebt; Equity=$_.EndingEquity
            }
        }
        Write-Table @('P','Adv','Comm','Sweep','OtherRevenue','Revenue','Gross','Core','SBC','EBIT','Margin','Interest','Tax','NI') $compactRows
        Write-Table @('P','DA','Capex','WC','OtherInv','Borrow','FCFE','PV','WCAndLoans','PPE','Acquired','IC','Debt','Equity') $compactRows
        $ranges = $answer.Years
        [pscustomobject]@{P1Growth=$ranges[0].Growth; P10Growth=$ranges[9].Growth; P10Margin=$ranges[9].Margin; PeakDebtEBITDA=($ranges.DebtToEBITDA | Measure-Object -Maximum).Maximum; MinEBITCoverage=($ranges.EBITCoverage | Measure-Object -Minimum).Minimum} | Format-List | Out-String -Width 160
    } else {
    Write-Table @('Period','AdvEnd','BrokerEnd','CashEnd','Advisors','Advisory','Commission','CashRevenue','Sponsor','Ancillary','OwnedRevenue','Revenue') $answer.Years
    Write-Table @('Period','Payout','Clearing','CoreGA','PromoReg','SBC','LoanExpense','OwnedCost','DA','OpIncome','Interest','Taxes','NetIncome') $answer.Years
    Write-Table @('Period','DA','Capex','WC','AdvisorLoanGrowth','BaseDeals','OwnedPurchase','OwnedProceeds','Integration','OtherInvestment','NetInvestment','Borrowing','FCFE','PV') $answer.Years
    Write-Table @('Period','EndingNWC','EndingLoans','EndingPPE','EndingIntangibles','EndingGoodwill','EndingPractice','FixedOtherNet','NetOpAssets','EndingDebt','EndingEquity','Error') $answer.Years
    }
    Write-Table @('Growth','Return','ReinvestPercent','P11Revenue','P11OpIncome','P11NOPAT','P11Interest','P11NI','P11Capex','P11DA','P11WC','P11Other','P11Investment','P11Borrow','P11CF','TV','PVTV','PVP1to10','Unfloored','Value') @($answer) 4
    if (!$Compact) {
        $answer.Years | ForEach-Object { [pscustomobject]@{P=$_.Period; GrowthPercent=$_.Growth*100; OpMarginPercent=$_.Margin*100; DebtEBITDA=$_.DebtToEBITDA; EbitInterest=$_.EBITCoverage} } | Format-Table -AutoSize | Out-String -Width 160
    }
}

"## E Financial Restructuring"
[pscustomobject]@{TangibleNet=$defaultTangibleNet; LoanHaircut=$defaultLoanHaircut; PropertyHaircut=$defaultPropertyHaircut; Franchise=$defaultFranchise; Admin=$defaultAdminCost; SeniorDebt=$openingDebt; Residual=$defaultGrossResidual; Unfloored=$defaultUnfloored; Value=$defaultValue} | Format-List | Out-String -Width 160

$results = @(foreach ($id in $path.Keys) {
    [pscustomobject]@{ID=$id; Probability=$path[$id].Probability; Value=$base[$id].Value; RateDown=$sens[$id].RateDown; RateUp=$sens[$id].RateUp; NoBorrow=$sens[$id].NoBorrow; HoldRatios=$sens[$id].HoldRatios}
})
$results += [pscustomobject]@{ID='E'; Probability=$defaultProbability; Value=$defaultValue; RateDown=$defaultValue; RateUp=$defaultValue; NoBorrow=$defaultValue; HoldRatios=$defaultValue}
[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
foreach ($result in $results) { $probabilityTotal += $result.Probability; $weightedValue += $result.Probability*$result.Value }
if ($probabilityTotal -ne 1) { throw 'Scenario probabilities must sum to one.' }
Write-Table @('ID','Probability','Value','RateDown','RateUp','NoBorrow','HoldRatios') $results 2
"Weighted per-share value: $([decimal]::Round($weightedValue,2))"
