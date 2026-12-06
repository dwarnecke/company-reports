# USD millions, except ratios and USD/share. Cutoff is 2026-11-30 central time.
# Treasury daily nominal par curve 11/30/26, Damodaran November adjusted-payout ERP.
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[decimal]$rateSensitivity = 0.01
[decimal]$shares = 668.523
[decimal]$basicShares = 667.323

# Corteva Nov 12 8-K Ex. 99.3 p. 3 and Notes 2-5, plus Ex. 99.1 Notes 6, 8, 11-12.
$opening = @{
    Assets = [decimal]19589; TotalEquity = [decimal]12120; Preferred = [decimal]239
    Cash = [decimal]1798; Marketable = [decimal]1; Debt = [decimal]1004
    Receivable = [decimal]4106; IdentifiableTaxReceivable = [decimal]18
    CurrentIndemnity = [decimal]76; Inventory = [decimal]2661
    Payable = [decimal]2514; DeferredSales = [decimal]67; TaxPayable = [decimal]94
    OtherCurrentLiabilities = [decimal]1316; CurrentLitigation = [decimal]261
    PPE = [decimal]1729; Intangibles = [decimal]978; NetDTA = [decimal]637
    Pension = [decimal](789 + 16); TaxMatters = [decimal]187; RestrictedCash = [decimal]417
}
[decimal]$minCash = 1500
[decimal]$yearEndCashGuide = 1500
[decimal]$cashDividendPerShare = 0.05
[decimal]$preferredDividend = 10
[decimal]$normalTax = 0.28
[decimal]$historicalRoic = 0.0696
[decimal]$moatROC = 0.1095
[decimal]$fy25CarveOutPretax = 888
[decimal]$fy25CarveOutTaxExpense = 219
[decimal]$fy25CarveOutCashTaxes = 492

# 2026 stub sources: nine-month Article 11 results, Q3 non-GAAP guidance and call.
[decimal]$nineMonthSales = 5357
[decimal]$fourthQuarterSales = 2000
[decimal]$nineMonthAdjustedEBITDA = 943
[decimal]$fullYearAdjustedEBITDALow = 1100
[decimal]$fullYearAdjustedEBITDAHigh = 1125
[decimal]$fourthQuarterDA = 108
[decimal]$fourthQuarterAmortization = 39
[decimal]$fourthQuarterRD = 144
[decimal]$fourthQuarterSGA = 394
[decimal]$fourthQuarterCapex = 90
[decimal]$octNovShare = 2 / [decimal]3
[decimal]$stubRestructuringPayments = 20
[decimal]$stubPensionPayments = 12
[decimal]$stubClaimsPayments = 10
[decimal]$stubTaxMattersPayments = 0

# September principal and coupon; refi occurs after the period containing maturity.
$fixedDebt = @(
    @{ Principal = [decimal]65; Coupon = [decimal]0.023; LastPeriod = 4 }
    @{ Principal = [decimal]24; Coupon = [decimal]0.05125; LastPeriod = 6 }
    @{ Principal = [decimal]72; Coupon = [decimal]0.048; LastPeriod = 7 }
    @{ Principal = [decimal]700; Coupon = [decimal]0.060; LastPeriod = 10 }
    @{ Principal = [decimal]95; Coupon = [decimal]0.0383; LastPeriod = 10 }
)
[decimal]$floatingRate = 0.060

# Shared projected cash schedules after Nov 30. Net costs are operating cash uses.
[decimal[]]$restructuring = 120,40,0,0,0,0,0,0,0,0
[decimal[]]$pensionRunoff = 40,35,30,25,25,20,20,15,15,10
[decimal[]]$baseClaims = 60,55,45,35,30,25,20,15,10,5
[decimal[]]$taxMatters = 95,40,25,12,8,7,0,0,0,0
[decimal]$ongoingBenefitCash = 50
[decimal]$ongoingLegacyCash = 15
[decimal]$sbcRatio = 0.006
[decimal[]]$amortization = 150,138,124,108,90,73,60,50,45,40

# Next arrays are FY27 inputs in slot 1, then Nov-ending annual inputs in slots 2-10.
# Organic volume includes the market and sell-through; Mix is net of cannibalization.
# Ratios cover cost categories including embedded SBC; Gross is GAAP-style after PPE D&A.
$cases = [ordered]@{
 A = @{
    Name = 'Portfolio Renewal'; Probability = [decimal]0.50; Moat = $true
    G = [decimal]0.020; CreditRate = [decimal]0.060; PreFade = 6
    Price = [decimal[]](-.010,-.0075,-.005,-.0025,0,0,0,0,0,0)
    Volume = [decimal[]](.025,.030,.0325,.030,.0275,.025,.023,.022,.021,.020)
    Mix = [decimal[]](.010,.0175,.0175,.015,.0125,.010,.007,.005,.004,.003)
    Gross = [decimal[]](.397,.402,.408,.411,.413,.413,.410,.408,.406,.405)
    RD = [decimal[]](.065,.066,.0665,.0665,.0665,.0665,.066,.0655,.065,.065)
    SGA = [decimal[]](.196,.194,.1915,.1895,.188,.1865,.1865,.1865,.187,.187)
    Capex = [decimal[]](.032,.033,.034,.035,.035,.035,.0345,.034,.0335,.033)
    Dep = [decimal[]](.0365,.036,.035,.034,.033,.032,.031,.030,.029,.028)
    NWC = [decimal[]](.565,.555,.545,.54,.53,.525,.5225,.52,.52,.52)
    License = [decimal[]](25,30,40,50,50,50,45,45,42,42)
    GrowthAccess = [decimal[]](0,0,0,0,0,0,10,24,34,43)
    Credits = [decimal[]](15,10,5,0,0,0,0,0,0,0)
    ExtraClaims = [decimal[]](0,0,0,0,0,0,0,0,0,0)
 }
 B = @{
    Name = 'Generic Erosion'; Probability = [decimal]0.30; Moat = $false
    G = [decimal]0.0125; CreditRate = [decimal]0.0675; PreFade = 4
    Price = [decimal[]](-.0275,-.025,-.020,-.0175,-.015,-.0125,-.010,-.0075,-.005,-.005)
    Volume = [decimal[]](.015,.0125,.015,.015,.015,.015,.015,.015,.015,.015)
    Mix = [decimal[]](.0025,.0025,.005,.005,.005,.005,.005,.005,.004,.003)
    Gross = [decimal[]](.378,.372,.368,.365,.363,.361,.360,.360,.360,.360)
    RD = [decimal[]](.064,.064,.063,.062,.061,.060,.059,.059,.0585,.058)
    SGA = [decimal[]](.200,.200,.198,.1945,.1915,.1895,.188,.1865,.186,.186)
    Capex = [decimal[]](.031,.030,.029,.028,.0275,.027,.027,.027,.027,.027)
    Dep = [decimal[]](.037,.0365,.0355,.0345,.0335,.0325,.0315,.030,.0285,.027)
    NWC = [decimal[]](.600,.605,.600,.590,.580,.57,.565,.560,.555,.550)
    License = [decimal[]](18,20,25,27,30,30,30,30,32,32)
    GrowthAccess = [decimal[]](0,0,0,0,0,0,8,18,29,38)
    Credits = [decimal[]](8,5,2,0,0,0,0,0,0,0)
    ExtraClaims = [decimal[]](0,0,0,0,0,0,0,0,0,0)
 }
 C = @{
    Name = 'Claims Constrain Capital'; Probability = [decimal]0.15; Moat = $true
    G = [decimal]0.0175; CreditRate = [decimal]0.0725; PreFade = 5
    Price = [decimal[]](-.015,-.012,-.0075,-.005,-.005,-.003,-.003,-.002,-.002,-.002)
    Volume = [decimal[]](.023,.026,.030,.028,.026,.024,.023,.022,.021,.020)
    Mix = [decimal[]](.007,.010,.0095,.008,.007,.006,.004,.003,.002,.002)
    Gross = [decimal[]](.391,.396,.400,.403,.404,.403,.401,.399,.398,.397)
    RD = [decimal[]](.0645,.064,.064,.0635,.0635,.063,.0625,.0625,.0625,.0625)
    SGA = [decimal[]](.1975,.196,.194,.192,.190,.189,.189,.189,.189,.189)
    Capex = [decimal[]](.031,.030,.030,.030,.031,.031,.031,.031,.031,.031)
    Dep = [decimal[]](.037,.0365,.0355,.0345,.0335,.0325,.0315,.0305,.0295,.029)
    NWC = [decimal[]](.580,.585,.58,.570,.560,.555,.550,.545,.540,.540)
    License = [decimal[]](20,22,26,30,34,35,35,35,36,36)
    GrowthAccess = [decimal[]](0,0,0,0,0,0,12,28,42,50)
    Credits = [decimal[]](15,10,5,0,0,0,0,0,0,0)
    ExtraClaims = [decimal[]](0,150,250,250,225,200,175,125,100,75)
 }
}

# D: stressed sale and collection at P4. Restructuring costs and asset marks are judgments.
$distress = @{
    Probability = [decimal]0.05; Year = 4
    Cash = [decimal]300; ReceivableRecovery = [decimal]0.70
    InventoryRecovery = [decimal]0.55; PPERecovery = [decimal]0.50
    IntangibleRecovery = [decimal]0.25; OtherRecoveries = [decimal]0
    Debt = [decimal]1600; RestructuringCost = [decimal]200
    LegacyClaims = [decimal]1750; StabilizedSales = [decimal]7000
    StabilizedMargin = [decimal]0.07
}

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-DecimalSum {
    param([decimal[]]$Values)
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

[decimal]$checkDivisor = 1
for ($index = 0; $index -lt 2; $index++) { $checkDivisor *= [decimal]1.10 }
if ($checkDivisor -ne [decimal]1.21 -or [decimal]121 / $checkDivisor -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$rate = $treasury + $erp
[decimal]$latestExcess = $opening.Cash + $opening.Marketable - $minCash
[decimal]$investedCapital = $opening.TotalEquity + $opening.Debt - $latestExcess
[decimal]$debtShare = $opening.Debt / $investedCapital

[decimal]$fy26Sales = $nineMonthSales + $fourthQuarterSales
[decimal]$decSales = $fourthQuarterSales / 3
[decimal]$decShareOfSales = $decSales / $fy26Sales
[decimal]$q4Ebitda = ($fullYearAdjustedEBITDALow + $fullYearAdjustedEBITDAHigh) / 2 - $nineMonthAdjustedEBITDA
[decimal]$q4Ebit = $q4Ebitda - $fourthQuarterDA
[decimal]$q4GP = $q4Ebit + $fourthQuarterRD + $fourthQuarterSGA + $fourthQuarterAmortization
[decimal]$debtCoupon = 0
foreach ($note in $fixedDebt) { $debtCoupon += $note.Principal * $note.Coupon }
$debtCoupon += [decimal]60 * $floatingRate
[decimal]$q4CommonDividend = $cashDividendPerShare * $basicShares
[decimal]$octNovCashChange = ($yearEndCashGuide + $q4CommonDividend - $opening.Cash) * $octNovShare
[decimal]$valuationCash = $opening.Cash + $octNovCashChange
[decimal]$excess = $valuationCash + $opening.Marketable - $minCash
[decimal]$stubCharges = $stubRestructuringPayments + $stubPensionPayments + $stubClaimsPayments + $stubTaxMattersPayments
[decimal]$q4NetIncome = ($q4Ebit - ($debtCoupon + $ongoingBenefitCash + $ongoingLegacyCash) / 4) *
    (1 - $normalTax) - $preferredDividend / 4
# Pension and legacy assumptions are after-tax cash equivalents. Undo the modeled tax shield.
$q4NetIncome -= ($ongoingBenefitCash + $ongoingLegacyCash) / 4 * $normalTax
[decimal]$octNovOwnerCashBeforeNWC = ($q4NetIncome + $fourthQuarterDA - $fourthQuarterCapex) * $octNovShare - $stubCharges
[decimal]$septNWC = $opening.Receivable - $opening.IdentifiableTaxReceivable - $opening.CurrentIndemnity +
    $opening.Inventory - $opening.Payable - $opening.DeferredSales
[decimal]$octNovNWCChange = $octNovOwnerCashBeforeNWC - $octNovCashChange
[decimal]$novNWC = $septNWC + $octNovNWCChange
[decimal]$novPPE = $opening.PPE + ($fourthQuarterCapex - $fourthQuarterDA + $fourthQuarterAmortization) * $octNovShare
[decimal]$novIntangibles = $opening.Intangibles - $fourthQuarterAmortization * $octNovShare
[decimal]$septOther = $opening.TotalEquity + $opening.Debt - $opening.Cash - $opening.Marketable -
    $septNWC - $opening.PPE - $opening.Intangibles - $opening.NetDTA
[decimal]$novOther = $septOther + $stubCharges
[decimal]$novBookEquity = $opening.TotalEquity + $q4NetIncome * $octNovShare

function Get-Interest {
    param([decimal]$Debt, [decimal]$RefiRate, [int]$Period)
    [decimal]$activePrincipal = 0
    [decimal]$coupon = 0
    foreach ($note in $fixedDebt) {
        if ($Period -le $note.LastPeriod) {
            $activePrincipal += $note.Principal
            $coupon += $note.Principal * $note.Coupon
        }
    }
    # Use remaining fixed principal as the proportional interest-rate weight.
    # Book and principal differ by amortized issuance costs; original short debt resets at 6%.
    [decimal]$activeBook = $activePrincipal * [decimal]944 / [decimal]956
    if ($activeBook -gt $Debt) { return $coupon * $Debt / $activeBook }
    if ($Period -eq 1) { return $coupon + ($Debt - $activeBook) * $floatingRate }
    return $coupon + ($Debt - $activeBook) * $RefiRate
}

function Invoke-Valuation {
    param([string]$ID, [decimal]$DiscountRate, [decimal]$Leverage, [switch]$FreezeRatios)
    $case = $cases[$ID]
    [decimal]$revenue = $fy26Sales
    [decimal]$nwc = $novNWC
    [decimal]$ppe = $novPPE
    [decimal]$intangibles = $novIntangibles
    [decimal]$dta = $opening.NetDTA
    [decimal]$extraReserve = Get-DecimalSum $case.ExtraClaims
    [decimal]$otherNet = $novOther - $extraReserve
    [decimal]$debt = $opening.Debt
    [decimal]$commonEquity = $novBookEquity - $excess - $opening.Preferred - $extraReserve
    [decimal]$pvExplicit = 0
    [decimal]$discountDivisor = 1
    [decimal]$terminalROC = $DiscountRate
    if ($case.Moat) { $terminalROC = $moatROC }
    $schedule = @(
        for ($index = 0; $index -lt 10; $index++) {
            $period = $index + 1
            $driverIndex = $index
            if ($FreezeRatios -and $period -gt $case.PreFade) { $driverIndex = $case.PreFade - 1 }
            [decimal]$growth = $case.Price[$index] + $case.Volume[$index] + $case.Mix[$index]
            [decimal]$revenueNext = $revenue * (1 + $growth)
            [decimal]$grossProfit = $revenueNext * $case.Gross[$driverIndex]
            [decimal]$rd = $revenueNext * $case.RD[$driverIndex]
            [decimal]$sga = $revenueNext * $case.SGA[$driverIndex]
            [decimal]$amort = $amortization[$index]
            [decimal]$dep = $revenueNext * $case.Dep[$driverIndex]
            [decimal]$capex = $revenueNext * $case.Capex[$driverIndex]
            [decimal]$perpetualCosts = ($ongoingBenefitCash + $ongoingLegacyCash) * $revenueNext / $fy26Sales
            if ($period -eq 1) {
                [decimal]$elevenMonths = 1 - $decShareOfSales
                $revenueNext = $revenueNext * $elevenMonths + $decSales
                $grossProfit = $grossProfit * $elevenMonths + $q4GP / 3
                $rd = $rd * $elevenMonths + $fourthQuarterRD / 3
                $sga = $sga * $elevenMonths + $fourthQuarterSGA / 3
                $amort = $amort * $elevenMonths + $fourthQuarterAmortization / 3
                $dep = $dep * $elevenMonths + ($fourthQuarterDA - $fourthQuarterAmortization) / 3
                $capex = $capex * $elevenMonths + $fourthQuarterCapex / 3
                $perpetualCosts = $perpetualCosts * $elevenMonths + ($ongoingBenefitCash + $ongoingLegacyCash) / 12
            }
            if ($FreezeRatios -and $period -gt $case.PreFade) {
                $anchor = $freezeAnchor
                $grossProfit = $revenueNext * $anchor.GrossRatio
                $rd = $revenueNext * $anchor.RDRatio
                $sga = $revenueNext * $anchor.SGARatio
                $amort = $revenueNext * $anchor.AmortRatio
                $dep = $revenueNext * $anchor.DepRatio
                $capex = $revenueNext * $anchor.CapexRatio
            }
            if ($period -eq $case.PreFade) {
                $freezeAnchor = @{
                    GrossRatio = $grossProfit / $revenueNext; RDRatio = $rd / $revenueNext
                    SGARatio = $sga / $revenueNext; AmortRatio = $amort / $revenueNext
                    DepRatio = $dep / $revenueNext; CapexRatio = $capex / $revenueNext
                }
            }
            [decimal]$ebit = $grossProfit - $rd - $sga - $amort
            [decimal]$netInterest = Get-Interest $debt $case.CreditRate $period
            [decimal]$tax = ($ebit - $netInterest) * $normalTax
            [decimal]$ni = $ebit - $netInterest - $tax - $perpetualCosts - $preferredDividend
            [decimal]$da = $amort + $dep
            [decimal]$nwcNext = $revenueNext * $case.NWC[$driverIndex]
            [decimal]$nwcInvestment = $nwcNext - $nwc
            [decimal]$runoff = $restructuring[$index] + $pensionRunoff[$index] + $baseClaims[$index] +
                $taxMatters[$index] + $case.ExtraClaims[$index]
            [decimal]$growthAccess = $case.GrowthAccess[$index]
            [decimal]$otherInvestment = $case.License[$index] + $growthAccess + $runoff - $case.Credits[$index]
            [decimal]$netInvestment = $capex - $da + $nwcInvestment + $otherInvestment
            [decimal]$newDebt = $Leverage * $netInvestment
            [decimal]$ownerCash = $ni - $netInvestment + $newDebt

            $nwc = $nwcNext
            $ppe += $capex - $dep
            $intangibles += $case.License[$index] - $amort
            $dta -= $case.Credits[$index]
            $otherNet += $runoff + $growthAccess
            $debt += $newDebt
            $commonEquity += $ni - $ownerCash
            [decimal]$netOperatingAssets = $minCash + $nwc + $ppe + $intangibles + $dta + $otherNet
            [decimal]$errorAmount = $netOperatingAssets - $debt - $opening.Preferred - $commonEquity
            if ($errorAmount -gt [decimal]0.000001 -or $errorAmount -lt [decimal](-0.000001) -or
                $debt -lt 0 -or $ppe -lt 0 -or $intangibles -lt 0) {
                throw "Invalid balance sheet for $ID at period $period, difference $errorAmount."
            }

            $discountDivisor *= 1 + $DiscountRate
            [decimal]$pv = $ownerCash / $discountDivisor
            $pvExplicit += $pv
            [pscustomobject]@{
                Period = $period; Year = 2026 + $period; Sales = $revenueNext; GrossProfit = $grossProfit
                RD = $rd; SGA = $sga; Amort = $amort; EBIT = $ebit; Margin = $ebit / $revenueNext
                Interest = $netInterest; Tax = $tax; CashTax = $tax - $case.Credits[$index]
                OtherRecurring = $perpetualCosts; PreferredCash = $preferredDividend; ToCommon = $ni
                DA = $da; Capex = $capex; ChangeNWC = $nwcInvestment; OtherInvestment = $otherInvestment
                NetBorrowing = $newDebt; OwnerCash = $ownerCash; PV = $pv
                MinCash = $minCash; NWC = $nwc; PPE = $ppe; Intangibles = $intangibles; DTA = $dta
                OtherNet = $otherNet; NetOperatingAssets = $netOperatingAssets; Debt = $debt
                Preferred = $opening.Preferred; CommonEquity = $commonEquity; BalanceError = $errorAmount
                SBCMemo = $revenueNext * $sbcRatio
            }
            $revenue = $revenueNext
        }
    )
    $last = $schedule[-1]
    [decimal]$g = $case.G
    [decimal]$sales11 = $last.Sales * (1 + $g)
    [decimal]$ebit11 = $last.EBIT * (1 + $g)
    [decimal]$nopat11 = $ebit11 * (1 - $normalTax)
    [decimal]$interest11 = Get-Interest $last.Debt $case.CreditRate 11
    [decimal]$ni11 = ($ebit11 - $interest11) * (1 - $normalTax) -
        $last.OtherRecurring * (1 + $g) - $preferredDividend
    [decimal]$reinvestmentRate = $g / $terminalROC
    [decimal]$investment11 = $reinvestmentRate * $nopat11
    [decimal]$ratioInvestment11 = ($last.Capex - $last.DA) * (1 + $g) + $last.NWC * $g
    [decimal]$otherInvestment11 = $investment11 - $ratioInvestment11
    [decimal]$borrowing11 = $Leverage * $investment11
    [decimal]$ownerCash11 = $ni11 - $investment11 + $borrowing11
    [decimal]$terminalValue = $ownerCash11 / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue / $discountDivisor
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $excess
    [decimal]$floored = $unfloored
    if ($floored -lt 0) { $floored = 0 }
    return [pscustomobject]@{
        ID = $ID; Periods = $schedule; Sales11 = $sales11; EBIT11 = $ebit11; NOPAT11 = $nopat11
        Interest11 = $interest11; NI11 = $ni11; Investment11 = $investment11
        OtherInvestment11 = $otherInvestment11; Borrowing11 = $borrowing11; OwnerCash11 = $ownerCash11
        Growth = $g; ROC = $terminalROC; ReinvestmentRate = $reinvestmentRate
        PVExplicit = $pvExplicit; TerminalValue = $terminalValue; PVTerminal = $pvTerminal
        Equity = $unfloored; UnflooredPerShare = $unfloored / $shares; PerShare = $floored / $shares
    }
}

function Get-DistressValue {
    param([decimal]$DiscountRate, [decimal]$DistressDebt)
    [decimal]$ar = ($opening.Receivable - $opening.CurrentIndemnity - $opening.IdentifiableTaxReceivable) *
        $distress.ReceivableRecovery
    [decimal]$inv = $opening.Inventory * $distress.InventoryRecovery
    [decimal]$ppe = $opening.PPE * $distress.PPERecovery
    [decimal]$intangible = $opening.Intangibles * $distress.IntangibleRecovery
    [decimal]$proceeds = $distress.Cash + $ar + $inv + $ppe + $intangible + $distress.OtherRecoveries
    [decimal]$otherPriorClaims = $opening.Payable + $opening.DeferredSales + $opening.TaxPayable +
        $opening.OtherCurrentLiabilities - $opening.CurrentLitigation - [decimal]16 + $opening.TaxMatters
    [decimal]$priorClaims = $otherPriorClaims + $DistressDebt + $distress.RestructuringCost +
        $distress.LegacyClaims + $opening.Pension + $opening.Preferred
    # Going-concern buyer assumes trade working capital. Its embedded claims
    # therefore are not deducted again; only the separate tax-sharing item is.
    [decimal]$operatingRecovery = $distress.StabilizedSales * $distress.StabilizedMargin *
        (1 - $normalTax) / $DiscountRate
    [decimal]$continuationClaims = $DistressDebt + $distress.RestructuringCost + $distress.LegacyClaims +
        $opening.Pension + $opening.Preferred + $opening.TaxMatters
    [decimal]$continuationResidual = $operatingRecovery + $distress.Cash - $continuationClaims
    [decimal]$discountDivisor = 1
    for ($period = 0; $period -lt $distress.Year; $period++) { $discountDivisor *= 1 + $DiscountRate }
    [decimal]$unfloored = $continuationResidual / $discountDivisor
    [decimal]$floored = $unfloored
    if ($floored -lt 0) { $floored = 0 }
    return [pscustomobject]@{
        AR = $ar; Inventory = $inv; PPE = $ppe; Intangibles = $intangible; Proceeds = $proceeds
        OtherPriorClaims = $otherPriorClaims; PriorClaims = $priorClaims; Excess = $proceeds - $priorClaims
        OperatingRecovery = $operatingRecovery; ContinuationClaims = $continuationClaims
        ContinuationResidual = $continuationResidual
        Equity = $unfloored; UnflooredPerShare = $unfloored / $shares; PerShare = $floored / $shares
    }
}

function Write-Schedule {
    param($Result, [string[]]$Columns)
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---:' }) -join ' | ') + ' |'
    foreach ($record in $Result.Periods) {
        $cells = foreach ($column in $Columns) {
            if ($column -eq 'Year') { [string]$record.$column }
            elseif ($column -eq 'Margin') { '{0:P2}' -f $record.$column }
            else { '{0:F1}' -f $record.$column }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

'Decimal check passed. Treasury {0:P2}, ERP {1:P2}, r {2:P2}, L {3:P6}, past ROIC {4:P2}.' -f
    $treasury, $erp, $rate, $debtShare, $historicalRoic
'Discounted cash units USD millions. Shares (millions) {0:F3}. Opening invested capital {1:F2}.' -f $shares, $investedCapital
'Valuation-day cash {0:F3}, excess assets {1:F3}, Oct-Nov change {2:F3}, dividend {3:F3}, prior note coupon run rate {4:F3}.' -f
    $valuationCash, $excess, $octNovCashChange, $q4CommonDividend, $debtCoupon
'Q4 sales {0}, EBITDA {1:F2}, EBIT {2:F2}, gross profit {3:F2}, Q4 NI {4:F2}, Dec revenue share {5:P4}.' -f
    $fourthQuarterSales, $q4Ebitda, $q4Ebit, $q4GP, $q4NetIncome, $decShareOfSales
'Sept NWC {0:F3}; Nov NWC {1:F3}; Oct-Nov inferred change {2:F3}; Nov PPE {3:F3}; Nov intangibles {4:F3}; Nov other net {5:F3}; Nov total equity {6:F3}.' -f
    $septNWC, $novNWC, $octNovNWCChange, $novPPE, $novIntangibles, $novOther, $novBookEquity
'FY25 carve-out effective tax {0:P2}; cash tax / continuing pretax income {1:P2}.' -f
    ($fy25CarveOutTaxExpense / $fy25CarveOutPretax), ($fy25CarveOutCashTaxes / $fy25CarveOutPretax)

[decimal]$weighted = 0
[decimal]$probabilitySum = $distress.Probability
foreach ($id in $cases.Keys) {
    $scenario = $cases[$id]
    $base = Invoke-Valuation $id $rate $debtShare
    $minus = Invoke-Valuation $id ($rate - $rateSensitivity) $debtShare
    $plus = Invoke-Valuation $id ($rate + $rateSensitivity) $debtShare
    $noDebt = Invoke-Valuation $id $rate 0
    $frozen = Invoke-Valuation $id $rate $debtShare -FreezeRatios
    $probabilitySum += $scenario.Probability
    $weighted += $base.PerShare * $scenario.Probability

    "OUTCOME $id $($scenario.Name)"
    'December 2026 sales {0:F2}; modeled January-November 2027 sales {1:F2}.' -f
        $decSales, ($base.Periods[0].Sales - $decSales)
    Write-Schedule $base @('Year','Sales','GrossProfit','RD','SGA','Amort','EBIT','Margin','Interest','Tax','OtherRecurring','ToCommon')
    Write-Schedule $base @('Year','DA','Capex','ChangeNWC','OtherInvestment','NetBorrowing','OwnerCash','PV')
    Write-Schedule $base @('Year','NWC','PPE','Intangibles','DTA','OtherNet','NetOperatingAssets','Debt','CommonEquity')
    'SBC memo, embedded: ' + (($base.Periods | ForEach-Object { '{0:F1}' -f $_.SBCMemo }) -join ', ')
    'Cash taxes: ' + (($base.Periods | ForEach-Object { '{0:F1}' -f $_.CashTax }) -join ', ')
    'P11 sales {0:F2}; EBIT {1:F2}; NOPAT {2:F2}; interest {3:F2}; NI common {4:F2}; net investment {5:F2}; other investment required by R {6:F2}; borrowing {7:F2}; FCFE {8:F2}.' -f
        $base.Sales11, $base.EBIT11, $base.NOPAT11, $base.Interest11, $base.NI11, $base.Investment11,
        $base.OtherInvestment11, $base.Borrowing11, $base.OwnerCash11
    'g {0:P2}; R {1:P2}; reinvest {2:P4}; PV explicit {3:F2}; TV {4:F2}; PV TV {5:F2}; equity {6:F2}; unfloored {7:F4}; per share {8:F4}.' -f
        $base.Growth, $base.ROC, $base.ReinvestmentRate, $base.PVExplicit, $base.TerminalValue, $base.PVTerminal,
        $base.Equity, $base.UnflooredPerShare, $base.PerShare
    'Sensitivities: low-r {0:F4}; high-r {1:F4}; zero incremental borrowing {2:F4}; pre-fade P{3} {4:F4}.' -f
        $minus.PerShare, $plus.PerShare, $noDebt.PerShare, $scenario.PreFade, $frozen.PerShare
    'Frozen terminal implied other investment: {0:F2}.' -f $frozen.OtherInvestment11
}
if ($probabilitySum -ne [decimal]1) { throw 'Probability sum is not 1.' }
'OUTCOME D Financial Restructuring'
$recovery = Get-DistressValue $rate $distress.Debt
$recovery | Format-List
'D low-r {0:F4}; high-r {1:F4}; no incremental borrowing {2:F4}. There are no fade ratios in D.' -f
    (Get-DistressValue ($rate - $rateSensitivity) $distress.Debt).PerShare,
    (Get-DistressValue ($rate + $rateSensitivity) $distress.Debt).PerShare,
    (Get-DistressValue $rate $opening.Debt).PerShare
$weighted += $recovery.PerShare * $distress.Probability
'Weighted per share: {0:F4}.' -f $weighted
