# Corteva CTVA refutation, November 30, 2026 Central. USD millions and millions of shares.
# Original operating judgments transcribed from the Model assumptions. No execution dependency.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[decimal]$par = .0493
[decimal]$premium = .0441
[decimal]$shareCount = 668.523
[decimal]$tax = .28
[decimal]$preferred = 239
[decimal]$preferredCash = 10
[decimal]$standaloneCash = 1798
[decimal]$marketable = 1
[decimal]$fundingDebt = 1004
[decimal]$bookEquity = 12120
[decimal]$workingCash = 1500
[decimal]$ppeStart = 1729
[decimal]$intangibleStart = 978
[decimal]$dtaStart = 637
[decimal]$awardedReturn = .1095
[decimal[]]$oneOffRunoff = 315,170,100,72,63,52,40,30,25,15
[decimal[]]$amortization = 150,138,124,108,90,73,60,50,45,40
[decimal[]]$p1Quarter = 2000,169.5,108,39,144,394,90,42
[decimal]$guidedQuarterCapex = 55
[decimal[]]$recurringCashUses = 50,15
# Dates below are the first November-ending year that opens after each maturity.
$loanTerms = @(
    @{ Principal = [decimal]65; Coupon = [decimal]0.023; Reprice = 5 }
    @{ Principal = [decimal]24; Coupon = [decimal]0.05125; Reprice = 7 }
    @{ Principal = [decimal]72; Coupon = [decimal]0.048; Reprice = 8 }
    @{ Principal = [decimal]700; Coupon = [decimal]0.06; Reprice = 11 }
    @{ Principal = [decimal]95; Coupon = [decimal]0.0383; Reprice = 11 }
)
# Filed inputs by fiscal year 2025, nine months 2026, and nine months 2025.
$carveOut = [ordered]@{
    Revenue = [decimal[]](7840,5536,5519); COGS = [decimal[]](4739,3225,3376)
    RD = [decimal[]](479,346,328); SGA = [decimal[]](1390,1014,987)
    Amortization = [decimal[]](155,117,116); Restructuring = [decimal[]](143,130,128)
    Separation = [decimal[]](0,1,0); NetIncome = [decimal[]](669,197,406)
    PreferredDividend = [decimal[]](10,7,7); Discontinued = [decimal[]](-99,-95,-87); DA = [decimal[]](422,314,311)
    Capex = [decimal[]](245,146,155); SBCEquity = [decimal[]](33,34,23)
    CashFlowReceivables = [decimal[]](-307,26,-512); CashFlowInventory = [decimal[]](-43,-203,-252)
    CashFlowPayables = [decimal[]](97,277,564); CashFlowDefRevenue = [decimal[]](34,-279,-244)
    OtherCashFlow = [decimal[]](-368,-711,-160); Acquisitions = [decimal[]](0,43,0)
    InvestmentAndLoan = [decimal[]](9,6,0); CashFromOperations = [decimal[]](510,-1240,97)
}
$proForma = [ordered]@{
    Revenue = [decimal[]](7592,5357,5419); COGS = [decimal[]](4696,3205,3366)
    RD = [decimal[]](480,346,328); SGA = [decimal[]](1375,1011,982)
    Amortization = [decimal[]](155,117,116); Restructuring = [decimal[]](143,130,128)
    Separation = [decimal[]](0,1,0); NetIncomeCommon = [decimal[]](523,105,340)
    DA = [decimal[]](424,316,312); AdjustedEbitda = [decimal[]](1267,943,937)
}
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


function Get-PresentFactor([decimal]$discountRate, [int]$period) {
    [decimal]$growthFactor = 1
    for ($step = 1; $step -le $period; $step++) { $growthFactor *= 1 + $discountRate }
    return (1 / $growthFactor)
}

if ((Get-PresentFactor .10 2) * 121 -ne 100) { throw 'Decimal discount test failed.' }

function Get-TTM($series) {
    $totals = @{}
    foreach ($line in $series.Keys) {
        $totals[$line] = $series[$line][0] + $series[$line][1] - $series[$line][2]
    }
    $totals['EBIT'] = $totals.Revenue - $totals.COGS - $totals.RD - $totals.SGA -
        $totals.Amortization - $totals.Restructuring - $totals.Separation
    return $totals
}

[decimal]$r = $par + $premium
[decimal]$leverage = $fundingDebt / ($bookEquity + $fundingDebt - ($standaloneCash + $marketable - $workingCash))
[decimal]$pfYearSales = $proForma.Revenue[1] + $p1Quarter[0]
[decimal]$decemberWeight = $p1Quarter[0] / 3 / $pfYearSales
[decimal]$decemberDividend = [decimal]667.323 * [decimal]0.05
[decimal]$cashThroughCutoff = ($workingCash + $decemberDividend - $standaloneCash) * (2 / [decimal]3)
[decimal]$excess = $standaloneCash + $cashThroughCutoff + $marketable - $workingCash
[decimal]$benefitAndLegacy = $recurringCashUses[0] + $recurringCashUses[1]
[decimal]$q4Ebit = $p1Quarter[1] - $p1Quarter[2]
[decimal]$q4Gross = $q4Ebit + $p1Quarter[3] + $p1Quarter[4] + $p1Quarter[5]

function Get-Coupon([decimal]$openingDebt, [int]$period, [decimal]$resetRate) {
    [decimal]$legacyFace = 0
    [decimal]$fixedCoupon = 0
    foreach ($loan in $loanTerms) {
        if ($period -lt $loan.Reprice) {
            $legacyFace += $loan.Principal
            $fixedCoupon += $loan.Principal * $loan.Coupon
        }
    }
    [decimal]$remainingFixedBook = $legacyFace * (944 / [decimal]956)
    if ($remainingFixedBook -gt $openingDebt) {
        return ($fixedCoupon * $openingDebt / $remainingFixedBook)
    }
    return ($fixedCoupon + ($openingDebt - $remainingFixedBook) * $resetRate)
}

[decimal]$q4Income = ($q4Ebit - (Get-Coupon $fundingDebt 1 .06) / 4) * (1 - $tax) -
    ($benefitAndLegacy + $preferredCash) / 4
[decimal]$openingWorkingCapital = 4106 - 18 - 76 + 2661 - 2514 - 67 +
    ($q4Income + $p1Quarter[2] - $p1Quarter[6]) * (2 / [decimal]3) - $p1Quarter[7] - $cashThroughCutoff
[decimal]$openingPPE = $ppeStart + ($p1Quarter[6] - $p1Quarter[2] + $p1Quarter[3]) * (2 / [decimal]3)
[decimal]$openingIntangibles = $intangibleStart - $p1Quarter[3] * (2 / [decimal]3)
[decimal]$openingOther = $bookEquity + $fundingDebt - ($standaloneCash + $marketable) -
    (4106 - 18 - 76 + 2661 - 2514 - 67) - $ppeStart - $intangibleStart - $dtaStart + $p1Quarter[7]
[decimal]$openingEquity = $bookEquity + $q4Income * (2 / [decimal]3) - $excess - $preferred

function Get-RefutedValue {
    param([string]$id, [decimal]$rate, [decimal]$debtFraction, [bool]$holdRatios,
          [bool]$fixedPreferred, [bool]$debtPerpetuity, [bool]$enforceMoat, [bool]$useGuidedCapex = $false)
    $plan = $cases[$id]
    [decimal]$extraProvision = 0
    foreach ($claim in $plan.ExtraClaims) { $extraProvision += $claim }

    [decimal]$quarterCapex = $p1Quarter[6]
    if ($useGuidedCapex) { $quarterCapex = $guidedQuarterCapex }
    [decimal]$priorCapexChange = ($quarterCapex - $p1Quarter[6]) * (2 / [decimal]3)
    $state = [ordered]@{
        Sales = $pfYearSales; NWC = $openingWorkingCapital - $priorCapexChange
        PPE = $openingPPE + $priorCapexChange
        Intangibles = $openingIntangibles; DTA = $dtaStart
        Other = $openingOther - $extraProvision; Debt = $fundingDebt; Equity = $openingEquity - $extraProvision
    }
    [decimal]$pvAnnual = 0
    [decimal]$maxBalanceError = 0
    [decimal]$maxFlowError = 0
    $rows = for ($year = 1; $year -le 10; $year++) {
        $slot = $year - 1
        $ratioSlot = $slot
        if ($holdRatios) { $ratioSlot = [Math]::Min($slot, $plan.PreFade - 1) }
        [decimal]$sales = $state.Sales * (1 + $plan.Price[$slot] + $plan.Volume[$slot] + $plan.Mix[$slot])
        [decimal]$gross = $sales * $plan.Gross[$ratioSlot]
        [decimal]$research = $sales * $plan.RD[$ratioSlot]
        [decimal]$overhead = $sales * $plan.SGA[$ratioSlot]
        [decimal]$assetAmort = $amortization[$ratioSlot]
        if ($ratioSlot -ne $slot) {
            $assetAmort *= $sales / $anchorSales
        }
        [decimal]$depreciation = $sales * $plan.Dep[$ratioSlot]
        [decimal]$capex = $sales * $plan.Capex[$ratioSlot]
        [decimal]$otherOperating = $benefitAndLegacy * $sales / $pfYearSales
        if ($year -eq 1) {
            $sales = $sales * (1 - $decemberWeight) + $p1Quarter[0] / 3
            $gross = $gross * (1 - $decemberWeight) + $q4Gross / 3
            $research = $research * (1 - $decemberWeight) + $p1Quarter[4] / 3
            $overhead = $overhead * (1 - $decemberWeight) + $p1Quarter[5] / 3
            $assetAmort = $assetAmort * (1 - $decemberWeight) + $p1Quarter[3] / 3
            $depreciation = $depreciation * (1 - $decemberWeight) + ($p1Quarter[2] - $p1Quarter[3]) / 3
            $capex = $capex * (1 - $decemberWeight) + $quarterCapex / 3
            $otherOperating = $otherOperating * (1 - $decemberWeight) + $benefitAndLegacy / 12
        }
        if ($year -eq $plan.PreFade) { [decimal]$anchorSales = $sales }
        [decimal]$pretaxOperating = $gross - $research - $overhead - $assetAmort
        [decimal]$couponRate = $plan.CreditRate
        if ($year -eq 1) { $couponRate = .06 }
        [decimal]$interest = Get-Coupon $state.Debt $year $couponRate
        [decimal]$afterTaxCommon = ($pretaxOperating - $interest) * (1 - $tax) - $otherOperating - $preferredCash
        [decimal]$runoff = $oneOffRunoff[$slot] + $plan.ExtraClaims[$slot]

        $newState = [ordered]@{
            Sales = $sales; NWC = $sales * $plan.NWC[$ratioSlot]
            PPE = $state.PPE + $capex - $depreciation
            Intangibles = $state.Intangibles + $plan.License[$slot] - $assetAmort
            DTA = $state.DTA - $plan.Credits[$slot]
            Other = $state.Other + $runoff + $plan.GrowthAccess[$slot]
        }
        # Compute investment independently from the roll-forward of operating assets.
        [decimal]$investment = 0
        foreach ($line in @('NWC','PPE','Intangibles','DTA','Other')) {
            $investment += $newState[$line] - $state[$line]
        }
        [decimal]$otherInvestment = $runoff + $plan.GrowthAccess[$slot] + $plan.License[$slot] - $plan.Credits[$slot]
        [decimal]$borrowing = $debtFraction * $investment
        [decimal]$flow = $afterTaxCommon + $depreciation + $assetAmort - $capex -
            ($newState.NWC - $state.NWC) - $otherInvestment + $borrowing
        $newState['Debt'] = $state.Debt + $borrowing
        $newState['Equity'] = $state.Equity + $afterTaxCommon - $flow
        [decimal]$assets = $workingCash + $newState.NWC + $newState.PPE + $newState.Intangibles + $newState.DTA + $newState.Other
        [decimal]$balanceError = [Math]::Abs($assets - $newState.Debt - $preferred - $newState.Equity)
        [decimal]$flowError = [Math]::Abs($flow - ($afterTaxCommon - $investment + $borrowing))
        $maxBalanceError = [Math]::Max($maxBalanceError, $balanceError)
        $maxFlowError = [Math]::Max($maxFlowError, $flowError)
        $pvAnnual += $flow * (Get-PresentFactor $rate $year)
        [pscustomobject]@{
            Year = $year; Sales = $sales; EBIT = $pretaxOperating; OtherOperating = $otherOperating
            NWC = $newState.NWC; Capex = $capex; DA = $depreciation + $assetAmort
            Investment = $investment; Interest = $interest; NI = $afterTaxCommon; Debt = $newState.Debt
            Borrowing = $borrowing; OwnerCF = $flow; Gross = $gross; RD = $research; SGA = $overhead
            Amortization = $assetAmort; BalanceError = $balanceError; PPE = $newState.PPE
            Intangibles = $newState.Intangibles; DTA = $newState.DTA; Other = $newState.Other; BookEquity = $newState.Equity
        }
        $state = $newState
    }
    if ($maxBalanceError -gt [decimal]0.000001 -or $maxFlowError -gt [decimal]0.000001) {
        throw "Financial schedules did not reconcile for $id."
    }
    $p10 = $rows[-1]
    [decimal]$return = $rate
    if ($plan.Moat -and -not $enforceMoat) { $return = $awardedReturn }
    [decimal]$growth = $plan.G
    [decimal]$period11Nopat = $p10.EBIT * (1 + $growth) * (1 - $tax)
    [decimal]$netInvest11 = ($growth / $return) * $period11Nopat
    [decimal]$borrow11 = $debtFraction * $netInvest11
    [decimal]$interest11 = $p10.Debt * $plan.CreditRate
    [decimal]$fcfe11 = $period11Nopat - $interest11 * (1 - $tax) -
        $p10.OtherOperating * (1 + $growth) - $preferredCash - $netInvest11 + $borrow11
    [decimal]$constantCharge = 0
    if ($fixedPreferred) { $constantCharge += $preferredCash }
    if ($debtPerpetuity) {
        # Debt implied by net borrowing at growth, with residual debt constant in nominal terms.
        [decimal]$growingOpeningDebt = $borrow11 / $growth
        $constantCharge += ($p10.Debt - $growingOpeningDebt) * $plan.CreditRate * (1 - $tax)
    }
    [decimal]$terminal = ($fcfe11 + $constantCharge) / ($rate - $growth) - $constantCharge / $rate
    if ($fixedPreferred -and $debtPerpetuity) {
        [decimal]$terminalByYear = 0
        [decimal]$p11BeforeInterestAndPreferred = $fcfe11 + $interest11 * (1 - $tax) + $preferredCash
        [decimal]$debtBalance = $p10.Debt
        [decimal]$factor = 1
        [decimal]$discountFactor = 1
        [decimal]$oneYearFactor = 1 / (1 + $rate)
        for ($year = 1; $year -le 700; $year++) {
            $discountFactor *= $oneYearFactor
            [decimal]$eachCashFlow = $p11BeforeInterestAndPreferred * $factor -
                $debtBalance * $plan.CreditRate * (1 - $tax) - $preferredCash
            $terminalByYear += $eachCashFlow * $discountFactor
            $debtBalance += $borrow11 * $factor
            $factor *= 1 + $growth
        }
        if ([Math]::Abs($terminalByYear - $terminal) -gt [decimal]0.000001) {
            throw "Terminal year-by-year cash flow did not reconcile for $id."
        }
    }
    [decimal]$terminalPV = $terminal * (Get-PresentFactor $rate 10)
    [decimal]$unfloored = ($pvAnnual + $terminalPV + $excess) / $shareCount
    return [pscustomobject]@{
        Value = [Math]::Max([decimal]0, $unfloored); Unfloored = $unfloored; Schedule = $rows
        PVAnnual = $pvAnnual; Terminal = $terminal; PVTerminal = $terminalPV; R = $return
        BalanceError = $maxBalanceError; FlowError = $maxFlowError
        P11NOPAT = $period11Nopat; P11NetInvestment = $netInvest11; P11Borrowing = $borrow11
        P11Interest = $interest11; P11FCFE = $fcfe11; ConstantCharge = $constantCharge
    }
}

function Get-Distress([decimal]$rate) {
    [decimal]$proceeds = 300 + (4106 - 76 - 18) * [decimal]0.70 + 2661 * [decimal]0.55 +
        1729 * [decimal]0.50 + 978 * [decimal]0.25
    [decimal]$seniorClaims = 1600 + 200 + 1750 + 805 + $preferred + 187
    [decimal]$liquidationClaims = $seniorClaims + 2514 + 67 + 94 + 1316 - 261 - 16
    [decimal]$continuationEnterprise = 7000 * [decimal]0.07 * (1 - $tax) / $rate
    [decimal]$residual = ($continuationEnterprise + 300 - $seniorClaims) * (Get-PresentFactor $rate 4) / $shareCount
    return [pscustomobject]@{
        Proceeds = $proceeds; LiquidationClaims = $liquidationClaims; PriorClaims = $seniorClaims
        Enterprise = $continuationEnterprise; Unfloored = $residual; Value = [Math]::Max([decimal]0,$residual)
    }
}

$history = Get-TTM $carveOut
$article11 = Get-TTM $proForma
'Carve-out TTM Sales {0}, EBIT {1}, NI common continuing {2}, DA {3}, capex {4}, SBC equity {5}' -f $history.Revenue,
    $history.EBIT, ($history.NetIncome - $history.PreferredDividend), $history.DA, $history.Capex, $history.SBCEquity
'Carve-out TTM NI common both operations {0}' -f ($history.NetIncome + $history.Discontinued - $history.PreferredDividend)
'Other WC cash-use {0}, core WC cash-use {1}, acquisitions {2}, affiliates {3}, pension-stub-adjusted CFO {4}' -f
    (-$history.OtherCashFlow), (-($history.CashFlowReceivables + $history.CashFlowInventory +
    $history.CashFlowPayables + $history.CashFlowDefRevenue)), $history.Acquisitions, $history.InvestmentAndLoan,
    ($history.CashFromOperations + 1460)
'Article 11 TTM Sales {0}, EBIT {1}, NI common {2}, DA {3}, EBITDA adjusted {4}' -f $article11.Revenue,
    $article11.EBIT, $article11.NetIncomeCommon, $article11.DA, $article11.AdjustedEbitda
'r {0:P4} / L {1:P7} / valuation cash {2:F6} / excess {3:F6} / Oct-Nov NWC use {4:F6}' -f $r, $leverage,
    ($standaloneCash + $cashThroughCutoff), $excess, ($openingWorkingCapital - 4092)
[decimal[]]$weighted = 0,0,0,0,0
[decimal]$probabilitySum = .05
foreach ($id in $cases.Keys) {
    $probabilitySum += $cases[$id].Probability
    $original = Get-RefutedValue $id $r $leverage $false $false $false $false
    $prefFixed = Get-RefutedValue $id $r $leverage $false $true $false $false
    $debtFixed = Get-RefutedValue $id $r $leverage $false $true $true $false
    $moatGate = Get-RefutedValue $id $r $leverage $false $true $true $true
    $corrected = Get-RefutedValue $id $r $leverage $false $true $true $true $true
    $versions = @($original,$prefFixed,$debtFixed,$moatGate,$corrected)
    for ($index = 0; $index -lt $versions.Count; $index++) {
        $weighted[$index] += $cases[$id].Probability * $versions[$index].Value
    }
    'OUTCOME {0} original {1:F8} -> fixed preferred {2:F8} -> debt interest {3:F8} -> moat gate {4:F8} -> Q4 capex {5:F8}' -f
        $id, $original.Value, $prefFixed.Value, $debtFixed.Value, $moatGate.Value, $corrected.Value
    'Base annual PV {0:F6} / P10 TV {1:F6} / TV PV {2:F6} / fixed charge {3:F6} / R {4:P6} / max errors BS {5:E3} FCFE {6:E3}' -f
        $corrected.PVAnnual, $corrected.Terminal, $corrected.PVTerminal, $corrected.ConstantCharge, $corrected.R,
        $corrected.BalanceError, $corrected.FlowError
    'P11 original NOPAT {0:F6} net invest {1:F6} borrowing {2:F6} FCFE {3:F6}; corrected {4:F6} {5:F6} {6:F6} {7:F6}' -f
        $original.P11NOPAT, $original.P11NetInvestment, $original.P11Borrowing, $original.P11FCFE,
        $corrected.P11NOPAT, $corrected.P11NetInvestment, $corrected.P11Borrowing, $corrected.P11FCFE
    'Sensitivity rates -100, +100, zero borrowing, and frozen ratios'
    $minusOld = Get-RefutedValue $id ($r - [decimal]0.01) $leverage $false $false $false $false
    $plusOld = Get-RefutedValue $id ($r + [decimal]0.01) $leverage $false $false $false $false
    $zeroOld = Get-RefutedValue $id $r 0 $false $false $false $false
    $freezeOld = Get-RefutedValue $id $r $leverage $true $false $false $false
    '{0:F8} {1:F8} {2:F8} {3:F8} original' -f $minusOld.Value,$plusOld.Value,$zeroOld.Value,$freezeOld.Value
    $minusNew = Get-RefutedValue $id ($r - [decimal]0.01) $leverage $false $true $true $true $true
    $plusNew = Get-RefutedValue $id ($r + [decimal]0.01) $leverage $false $true $true $true $true
    $zeroNew = Get-RefutedValue $id $r 0 $false $true $true $true $true
    $freezeNew = Get-RefutedValue $id $r $leverage $true $true $true $true $true
    '{0:F8} {1:F8} {2:F8} {3:F8} corrected' -f $minusNew.Value,$plusNew.Value,$zeroNew.Value,$freezeNew.Value
    $corrected.Schedule | ForEach-Object {
        'P{0} sales {1:F3} EBIT {2:F3} NI {3:F3} I {4:F3} borrow {5:F3} FCFE {6:F3} debt {7:F3} NWC {8:F3} Capex {9:F3} DA {10:F3}' -f
            $_.Year,$_.Sales,$_.EBIT,$_.NI,$_.Investment,$_.Borrowing,$_.OwnerCF,$_.Debt,$_.NWC,$_.Capex,$_.DA
    }
    $anchor = $corrected.Schedule[$cases[$id].PreFade - 1]
    $end = $corrected.Schedule[-1]
    $p9 = $corrected.Schedule[-2]
    'Pre-fade margin/capex/DA/NWC {0:P3}, {1:P3}, {2:P3}, {3:P3}; P10 {4:P3}, {5:P3}, {6:P3}, {7:P3}; incremental EBIT P9 to P10 {8:P3}.' -f
        ($anchor.EBIT/$anchor.Sales),($anchor.Capex/$anchor.Sales),($anchor.DA/$anchor.Sales),($anchor.NWC/$anchor.Sales),
        ($end.EBIT/$end.Sales),($end.Capex/$end.Sales),($end.DA/$end.Sales),($end.NWC/$end.Sales),
        (($end.EBIT - $p9.EBIT)/($end.Sales - $p9.Sales))
}
$d = Get-Distress $r
if ($probabilitySum -ne 1) { throw 'Probabilities do not total one.' }
'D at base enterprise {0:F6} liquidation {1:F6} claims {2:F6} / {3:F6} unfloored {4:F8} floor {5:F8}' -f
    $d.Enterprise,$d.Proceeds,$d.PriorClaims,$d.LiquidationClaims,$d.Unfloored,$d.Value
'D minus, plus, no borrow {0:F8} {1:F8} {2:F8}' -f
    (Get-Distress ($r - [decimal]0.01)).Value,(Get-Distress ($r + [decimal]0.01)).Value,$d.Value
'Weighted {0:F8}, {1:F8}, {2:F8}, {3:F8}, {4:F8}; total probability {5:F2}' -f
    $weighted[0],$weighted[1],$weighted[2],$weighted[3],$weighted[4],$probabilitySum
'Finding effects {0:+0.00000000;-0.00000000}, {1:+0.00000000;-0.00000000}, {2:+0.00000000;-0.00000000}, {3:+0.00000000;-0.00000000}' -f
    ($weighted[1]-$weighted[0]),($weighted[2]-$weighted[1]),($weighted[3]-$weighted[2]),($weighted[4]-$weighted[3])





