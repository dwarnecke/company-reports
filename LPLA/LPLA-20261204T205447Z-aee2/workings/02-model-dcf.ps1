[CmdletBinding()]
param(
    [ValidateSet('Summary','Schedules','Ranges','Data')][string]$Report = 'Summary',
    [string]$Assumption,
    [decimal]$Level
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, million shares, and decimal rates. Operating volume is client assets in USD millions.
# Rates: Treasury December 3, 2026; Damodaran December 1, 2026, adjusted payout.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$valuationDate = [datetime]'2026-12-04'
$shares = [decimal]78.178413
$discountRate = $treasury + $erp
$base = @{
    Growth = [decimal]0.035
    MoatReturn = [decimal]0.125
    OrganicShift = [decimal]0
    PayoutShift = [decimal]0
    CashYieldShift = [decimal]-0.002
    CoreCostFactor = [decimal]1
    AdvisoryFeeFactor = [decimal]1
    CapexShift = [decimal]0
    WorkingCapitalShift = [decimal]0
    LoanBalanceFactor = [decimal]1
    DealPriceBps = [decimal]85
    DealVolumeFactor = [decimal]1
    Tax = [decimal]0.255
    BorrowingRateShift = [decimal]0
    MarketBaseShift = [decimal]0
    ResetSpreadLoss = [decimal]0.017
    TransitionContribution = [decimal]245
    ExcessAssets = [decimal]239.359
}
# Initial ranges reflect filings and the research report. Later evidence may change the chosen figure.
$ranges = [ordered]@{
    Growth = @(0.027,0.040)
    MoatReturn = @(0.104,0.160)
    OrganicShift = @(-0.018,0.016)
    PayoutShift = @(-0.010,0.015)
    CashYieldShift = @(-0.009,0.007)
    CoreCostFactor = @(0.87,1.16)
    AdvisoryFeeFactor = @(0.88,1.06)
    CapexShift = @(-0.004,0.009)
    WorkingCapitalShift = @(-0.025,0.035)
    LoanBalanceFactor = @(0.8,1.25)
    DealPriceBps = @(58,114)
    DealVolumeFactor = @(0.65,1.30)
    Tax = @(0.24,0.275)
    BorrowingRateShift = @(-0.003,0.012)
    MarketBaseShift = @(-0.017,0.016)
    ResetSpreadLoss = @(0.012,0.024)
    TransitionContribution = @(105,325)
    ExcessAssets = @(0,339.359)
}
$opening = @{
    ReportedAssets = [decimal]19870.620
    BookDebt = [decimal]7802.917
    ReportedEquity = [decimal]5812.318
    SeptemberExcess = [decimal]262.759
    Debt = [decimal]8253.400
    OpLiabilities = [decimal]6255.385
    Loans = [decimal]3979.817
    Property = [decimal]1681.641
    Goodwill = [decimal]2699.747
    Intangibles = [decimal]3472.226
    Aua = [decimal]2560900
    Advisors = [decimal]32597
    TaxCredits = [decimal]4.868
}
$q4 = @{
    Advisory = [decimal]2930; Sales = [decimal]787; Trails = [decimal]505
    Sponsor = [decimal]415; Sweep = [decimal]490; Service = [decimal]215
    Transactions = [decimal]82; MarginInterest = [decimal]55; Other = [decimal]20
    Payout = [decimal]0.8838; Clearing = [decimal]51; Core = [decimal]565
    Forgiveness = [decimal]160; Promotion = [decimal]88; SBC = [decimal]23
    Compliance = [decimal]8; TechnologyDA = [decimal]130; IntangibleDA = [decimal]75
    CashCapex = [decimal]205; Integration = [decimal]90
}
$fy27Days = [decimal]338
$stubDays = [decimal]27
$stubShareQuarter = $stubDays / [decimal]92
$forecastShareYear = $fy27Days / [decimal]365
$stableMarket = @(0.047,0.050,0,0.110,0.090,0.047,0.046,0.044,0.041,0.038)
$normalCashAllocation = @(0.0216,0.0215,0.0260,0.0230,0.0215,0.0212,0.0212,0.0212,0.0212,0.0212)
$effectiveSweepYield = @(0.0362,0.0340,0.0265,0.0290,0.0310,0.0310,0.0310,0.0310,0.0310,0.0310)
$q4AssetMix = @([decimal]0.472,[decimal]0.137)
$assumed2026FullYearRevenue = [decimal]20968.087
$preFadeYear = 5
$scenarios = [ordered]@{
    A = @{ Name='Platform Compounding'; P=[decimal]0.60; Moat=$true; Reset=$false
        Organic=@(0.046,0.047,0.034,0.047,0.044,0.036,0.030,0.023,0.018,0.013)
        Deals=@(0,0,0,0,0,0,0,0,0,0)
        Corporate=@(.482,.493,.498,.509,.519,.529,.537,.543,.547,.550)
        Independent=@(.139,.140,.142,.143,.144,.145,.146,.147,.148,.149)
        MaturePayout=.886; MatureCore=.091; MatureCapex=.032; MatureNwc=.070
        MatureFee=.00940; MatureDebt=.0565; Research5=31; Research10=45 }
    B = @{ Name='Consolidation Flywheel'; P=[decimal]0.15; Moat=$true; Reset=$false
        Organic=@(0.046,0.057,0.039,0.059,0.056,0.047,0.041,0.026,0.010,0.006)
        Deals=@(0,190000,0,205000,200000,240000,220000,140000,45000,10000)
        Corporate=@(.482,.496,.503,.518,.528,.538,.550,.558,.563,.568)
        Independent=@(.139,.139,.140,.140,.141,.141,.141,.141,.142,.142)
        MaturePayout=.884; MatureCore=.087; MatureCapex=.033; MatureNwc=.071
        MatureFee=.00948; MatureDebt=.058; Research5=39; Research10=61 }
    C = @{ Name='Adviser Disintermediation'; P=[decimal]0.15; Moat=$false; Reset=$false
        Organic=@(0.046,0.010,-0.011,-0.011,-0.004,0.003,0.005,0.005,0.004,0.003)
        Deals=@(0,0,0,0,0,0,0,0,0,0)
        Corporate=@(.482,.478,.469,.456,.449,.446,.445,.443,.442,.441)
        Independent=@(.139,.153,.163,.174,.185,.190,.193,.195,.196,.197)
        MaturePayout=.905; MatureCore=.105; MatureCapex=.034; MatureNwc=.081
        MatureFee=.00860; MatureDebt=.063; Research5=23; Research10=26 }
    D = @{ Name='Sweep Reset'; P=[decimal]0.07; Moat=$true; Reset=$true
        Organic=@(0.046,0.047,0.034,0.047,0.044,0.036,0.030,0.023,0.018,0.013)
        Deals=@(0,0,0,0,0,0,0,0,0,0)
        Corporate=@(.482,.493,.498,.509,.519,.529,.537,.543,.547,.550)
        Independent=@(.139,.140,.142,.143,.144,.145,.146,.147,.148,.149)
        MaturePayout=.886; MatureCore=.094; MatureCapex=.032; MatureNwc=.072
        MatureFee=.00940; MatureDebt=.059; Research5=29; Research10=42 }
    E = @{ Name='Creditor Restructuring'; P=[decimal]0.02 }
    F = @{ Name='Dual Moat Loss'; P=[decimal]0.01; Moat=$false; Reset=$true
        Organic=@(0.046,0.010,-0.011,-0.011,-0.004,0.003,0.005,0.005,0.004,0.003)
        Deals=@(0,0,0,0,0,0,0,0,0,0)
        Corporate=@(.482,.478,.469,.456,.449,.446,.445,.443,.442,.441)
        Independent=@(.139,.153,.163,.174,.185,.190,.193,.195,.196,.197)
        MaturePayout=.905; MatureCore=.108; MatureCapex=.034; MatureNwc=.083
        MatureFee=.00860; MatureDebt=.066; Research5=22; Research10=24 }
}
$recovery = @{
    Year=4; NetWorkingAssets=[decimal]850; AdviserLoanCollections=[decimal]800
    PlatformTransfer=[decimal]1700; Other=[decimal]150; PriorityAndWindDown=[decimal]750
    SecuredAndUnsecured=[decimal]8253.4
}

function Blend ([decimal]$first, [decimal]$last, [decimal]$weight) {
    return $first + ($last - $first) * $weight
}

function Get-DiscountFactor ([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($year = 1; $year -le $period; $year++) {
        $factor /= (1 + $rate)
    }
    return $factor
}

if ((Get-DiscountFactor 0.25 2) -ne [decimal]0.64 -or (Blend 4 8 0.25) -ne [decimal]5) {
    throw 'Decimal discount or interpolation failed the known-value check.'
}
$openingCapital = $opening.ReportedAssets - $opening.OpLiabilities - $opening.SeptemberExcess
$debtShare = $opening.BookDebt / $openingCapital
if ($openingCapital -ne ($opening.BookDebt + $opening.ReportedEquity - $opening.SeptemberExcess)) {
    throw 'Opening capitalization does not reconcile.'
}
$openingNwc = $openingCapital - $opening.Loans - $opening.Property - $opening.Goodwill - $opening.Intangibles

function Get-Outcome ([string]$id, [hashtable]$inputCase, [decimal]$rate, [string]$sensitivity) {
    $scenario = $scenarios[$id]
    if ($id -eq 'E') {
        $estate = $recovery.NetWorkingAssets + $recovery.AdviserLoanCollections + $recovery.PlatformTransfer + $recovery.Other
        $surplus = $estate - $recovery.PriorityAndWindDown - $recovery.SecuredAndUnsecured
        $rawValue = $surplus * (Get-DiscountFactor $rate $recovery.Year) / $shares
        return [pscustomobject]@{ ID=$id; Probability=$scenario.P; Value=[decimal]0; Raw=$rawValue; Estate=$estate; Surplus=$surplus }
    }
    $g = [decimal]$inputCase.Growth
    if ($rate -le $g) { throw 'Terminal growth must be below the discount rate.' }
    $fundingShare = $debtShare
    if ($sensitivity -eq 'NoBorrowing') { $fundingShare = [decimal]0 }
    $asset = $opening.Aua
    $advisors = $opening.Advisors
    $nwc = $openingNwc
    $loans = $opening.Loans
    $property = $opening.Property
    $goodwill = $opening.Goodwill
    $intangibles = $opening.Intangibles
    $debt = $opening.Debt
    $equity = $openingCapital - $debt
    $credits = $opening.TaxCredits
    $pastRevenue = $assumed2026FullYearRevenue
    $costInflation = [decimal]1
    $pv = [decimal]0
    $factor = [decimal]1
    $rows = @(for ($year = 1; $year -le 10; $year++) {
        $index = $year - 1
        $mix = [decimal]$index / 9
        $afterP1 = [decimal][int]($year -gt 1)
        $market = [decimal]$stableMarket[$index] + [decimal]$inputCase.MarketBaseShift * $afterP1
        $organic = [decimal]$scenario.Organic[$index] + [decimal]$inputCase.OrganicShift * $afterP1
        $dealAssets = [decimal]$scenario.Deals[$index] * [decimal]$inputCase.DealVolumeFactor
        if ($year -eq 3) { $market = [decimal]-0.14 - $organic }
        $endAssets = $asset * (1 + $market + $organic) + $dealAssets
        # Four equal quarterly billings on beginning-of-quarter assets.
        $avgAssets = (5 * $asset + 3 * $endAssets) / 8
        $avgInstantAssets = ($asset + $endAssets) / 2
        $fee = (Blend 0.00964 ([decimal]$scenario.MatureFee) $mix) *
            (Blend 1 ([decimal]$inputCase.AdvisoryFeeFactor) ([decimal]$year / 10))
        $corporateShare = [decimal]$scenario.Corporate[$index]
        $independentShare = [decimal]$scenario.Independent[$index]
        $brokerage = $avgAssets * (1 - $corporateShare - $independentShare)
        $advisorGrowth = [decimal]0.005 + $organic * [decimal]0.46
        $endAdvisors = $advisors * (1 + $advisorGrowth) + $dealAssets / 85
        $avgAdvisors = ($advisors + $endAdvisors) / 2

        $advisory = $avgAssets * $corporateShare * $fee
        $commissionSales = $brokerage * (Blend 0.00308 0.00293 $mix)
        if ($year -eq 3) { $commissionSales *= [decimal]0.90 }
        $commissionTrails = $brokerage * (Blend 0.00199 0.00187 $mix)
        $sponsor = $avgAssets * (Blend 0.00063 0.00061 $mix)
        $sweepBalance = $avgInstantAssets * [decimal]$normalCashAllocation[$index]
        $sweepYield = [decimal]$effectiveSweepYield[$index] + [decimal]$inputCase.CashYieldShift * $afterP1
        if ($scenario.Reset -and $year -ge 3) {
            $resetFraction = (Blend 0.60 1 ([decimal]([Math]::Min($year,5)-3) / 2))
            $sweepYield -= [decimal]$inputCase.ResetSpreadLoss * $resetFraction
        }
        $cashFees = $sweepBalance * $sweepYield
        $service = $avgAssets * $independentShare * [decimal]0.00118 + $avgAdvisors * [decimal]0.0130
        $transactions = $brokerage * [decimal]0.00031
        $marginInterest = $avgInstantAssets * [decimal]0.000088
        $otherRevenue = $avgAdvisors * [decimal]0.0024

        $payoutRate = (Blend 0.882 ([decimal]$scenario.MaturePayout) $mix) + [decimal]$inputCase.PayoutShift * $afterP1
        $payout = ($advisory + $commissionSales + $commissionTrails) * $payoutRate
        $clearing = $brokerage * [decimal]0.000203
        $revenue = $advisory + $commissionSales + $commissionTrails + $sponsor + $cashFees + $service + $transactions + $marginInterest + $otherRevenue
        $coreRatio = Blend 0.106 ([decimal]$scenario.MatureCore) $mix
        $costInflation *= [decimal]1.024
        $coreUnitBuild = (950 + $avgAdvisors * [decimal]0.030 + $avgInstantAssets * [decimal]0.000145) * $costInflation
        $core = (Blend $coreUnitBuild ($revenue * $coreRatio) 0.65) *
            (Blend 1 ([decimal]$inputCase.CoreCostFactor) ([decimal]$year / 10))
        if ($year -eq 3) { $core = Blend $core ($pastRevenue * $coreRatio) 0.60 }
        $promotion = $avgAdvisors * (Blend 0.0108 0.0118 $mix)
        $sbc = $revenue * [decimal]0.0043
        $compliance = $revenue * [decimal]0.0015
        if ($scenario.Reset -and $year -ge 3) { $compliance += $revenue * [decimal]0.0007 }
        $forgiveness = $loans * [decimal]0.160
        $integration = $dealAssets * [decimal]0.00045
        if ($year -eq 1) { $integration += 65 }
        if ($year -eq 2) { $integration += 30 }
        if ($scenario.Reset -and $year -eq 3) { $compliance += 145 }
        # Reflect post-conversion synergy once, net of the acquired business already in the Q3 base.
        $transition = [decimal]$inputCase.TransitionContribution
        if ($year -eq 1) { $transition *= [decimal]0.72 }
        if ($year -ge 3) { $transition *= $revenue / [decimal]24000 }
        if ($scenario.Reset -and $year -ge 3) { $transition *= [decimal]0.60 }
        $core -= $transition * [decimal]0.52
        $sponsor += $transition * [decimal]0.48

        $capexRatio = (Blend 0.036 ([decimal]$scenario.MatureCapex) $mix) + [decimal]$inputCase.CapexShift * $afterP1
        $nwcRatio = (Blend 0.078 ([decimal]$scenario.MatureNwc) $mix) + [decimal]$inputCase.WorkingCapitalShift * $afterP1
        $successionSpend = Blend 0.0045 0.0068 $mix
        if ($scenario.Moat) { $successionSpend = Blend 0.0045 0.0090 $mix }
        $acquisitions = $dealAssets * [decimal]$inputCase.DealPriceBps / 10000 + $revenue * $successionSpend
        $rollLoanRate = (Blend 0.00149 0.00143 $mix) * [decimal]$inputCase.LoanBalanceFactor
        $nextLoans = $endAssets * $rollLoanRate
        if ($nextLoans -lt ($loans * [decimal]0.973)) { $nextLoans = $loans * [decimal]0.973 }
        $debtRate = (Blend 0.0566 ([decimal]$scenario.MatureDebt) $mix) + [decimal]$inputCase.BorrowingRateShift

        if ($year -eq 1) {
            $advisory = $advisory * $forecastShareYear + $q4.Advisory * $stubShareQuarter
            $commissionSales = $commissionSales * $forecastShareYear + $q4.Sales * $stubShareQuarter
            $commissionTrails = $commissionTrails * $forecastShareYear + $q4.Trails * $stubShareQuarter
            $sponsor = $sponsor * $forecastShareYear + $q4.Sponsor * $stubShareQuarter
            $cashFees = $cashFees * $forecastShareYear + $q4.Sweep * $stubShareQuarter
            $service = $service * $forecastShareYear + $q4.Service * $stubShareQuarter
            $transactions = $transactions * $forecastShareYear + $q4.Transactions * $stubShareQuarter
            $marginInterest = $marginInterest * $forecastShareYear + $q4.MarginInterest * $stubShareQuarter
            $otherRevenue = $otherRevenue * $forecastShareYear + $q4.Other * $stubShareQuarter
            $payout = $payout * $forecastShareYear + ($q4.Advisory + $q4.Sales + $q4.Trails) * $q4.Payout * $stubShareQuarter
            $clearing = $clearing * $forecastShareYear + $q4.Clearing * $stubShareQuarter
            $core = $core * $forecastShareYear + $q4.Core * $stubShareQuarter
            $promotion = $promotion * $forecastShareYear + $q4.Promotion * $stubShareQuarter
            $sbc = $sbc * $forecastShareYear + $q4.SBC * $stubShareQuarter
            $forgiveness = $forgiveness * $forecastShareYear + $q4.Forgiveness * $stubShareQuarter
            $compliance = $compliance * $forecastShareYear + $q4.Compliance * $stubShareQuarter
            $integration = $integration * $forecastShareYear + $q4.Integration * $stubShareQuarter
        }
        $revenue = $advisory + $commissionSales + $commissionTrails + $sponsor + $cashFees + $service + $transactions + $marginInterest + $otherRevenue
        $marginInterest -= [decimal]$inputCase.ExcessAssets * [decimal]0.039
        $revenue -= [decimal]$inputCase.ExcessAssets * [decimal]0.039
        $capex = $revenue * $capexRatio
        $technologyDA = $property * [decimal]0.29 + $capex * [decimal]0.066
        $intangibleDA = $intangibles * [decimal]0.079 + $acquisitions * [decimal]0.023
        if ($year -eq 1) {
            $capex = $capex * $forecastShareYear + $q4.CashCapex * $stubShareQuarter
            $technologyDA = $technologyDA * $forecastShareYear + $q4.TechnologyDA * $stubShareQuarter
            $intangibleDA = $intangibleDA * $forecastShareYear + $q4.IntangibleDA * $stubShareQuarter
        }
        $da = $technologyDA + $intangibleDA
        $ebitBeforeDA = $revenue - $payout - $clearing - $core - $promotion - $sbc - $forgiveness - $compliance - $integration
        $ebit = $ebitBeforeDA - $da
        if ($year -eq $preFadeYear) {
            $holdMargin = $ebit / $revenue
            $holdCapex = $capex / $revenue
            $holdTechDA = $technologyDA / $revenue
            $holdIntangDA = $intangibleDA / $revenue
            $holdNwc = $nwcRatio
        }
        if ($sensitivity -eq 'Freeze' -and $year -gt $preFadeYear) {
            $ebit = $revenue * $holdMargin
            $capex = $revenue * $holdCapex
            $technologyDA = $revenue * $holdTechDA
            $intangibleDA = $revenue * $holdIntangDA
            $da = $technologyDA + $intangibleDA
            $nwcRatio = $holdNwc
        }
        $interest = $debt * $debtRate
        $pretax = $ebit - $interest
        $bookTax = $pretax * [decimal]$inputCase.Tax
        $creditUsed = [Math]::Min($credits, [decimal]2)
        if ($pretax -le 0) { $creditUsed = [decimal]0 }
        $credits -= $creditUsed
        $netIncome = $pretax - $bookTax
        $cashTaxes = $bookTax - $creditUsed
        # The opening NWC already includes the tax asset. Its redemption reduces NWC once.
        $actualNwc = $revenue * $nwcRatio + $credits
        $wcInvestment = $actualNwc - $nwc
        $loanInvestment = $nextLoans - $loans
        $otherInvestment = $loanInvestment + $acquisitions
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $borrowing = $fundingShare * $netInvestment
        $owner = $netIncome - $netInvestment + $borrowing
        $debt += $borrowing
        $equity += $netIncome - $owner
        $property += $capex - $technologyDA
        $goodwill += $acquisitions * [decimal]0.43
        $intangibles += $acquisitions * [decimal]0.57 - $intangibleDA
        $loans = $nextLoans
        $nwc = $actualNwc
        $operatingLiabilities = $opening.OpLiabilities * $endAssets / $opening.Aua
        $workingAssets = $operatingLiabilities + $nwc
        $assetTotal = $workingAssets + $loans + $property + $goodwill + $intangibles
        $liabilityEquityTotal = $operatingLiabilities + $debt + $equity
        $balanceError = $assetTotal - $liabilityEquityTotal
        if ([Math]::Abs($balanceError) -gt [decimal]0.0000001) {
            throw "Balance proof failed for outcome $id in period $year."
        }
        if ($intangibles -lt 0 -or $property -lt 0) { throw "A fixed asset became negative in $id, period $year." }
        $factor /= 1 + $rate
        $ownerPv = $owner * $factor
        $pv += $ownerPv
        [pscustomobject][ordered]@{
            Year=$year; Assets=$endAssets; Advisors=$endAdvisors; Market=$market; Organic=$organic; DealAssets=$dealAssets
            Advisory=$advisory; Sales=$commissionSales; Trails=$commissionTrails; Sponsor=$sponsor; Sweep=$cashFees
            Service=$service; Transactions=$transactions; MarginInterest=$marginInterest; OtherRevenue=$otherRevenue
            Revenue=$revenue; Growth=($revenue/$pastRevenue-1); Payout=$payout; Clearing=$clearing; Core=$core
            Promotion=$promotion; SBC=$sbc; Forgiveness=$forgiveness; Compliance=$compliance; Integration=$integration
            TechDA=$technologyDA; IntangDA=$intangibleDA; DA=$da; Ebit=$ebit; Margin=($ebit/$revenue)
            Interest=$interest; DebtRate=$debtRate; BookTax=$bookTax; CashTax=$cashTaxes; NI=$netIncome
            Capex=$capex; WcInvestment=$wcInvestment; GrossLoans=($loanInvestment+$forgiveness)
            LoanInvestment=$loanInvestment; Acquisition=$acquisitions; NetInvestment=$netInvestment
            Borrowing=$borrowing; Owner=$owner; DF=$factor; PV=$ownerPv
            WorkingAssets=$workingAssets; OpLiabilities=$operatingLiabilities; NWC=$nwc; Loans=$loans
            Property=$property; Goodwill=$goodwill; Intangibles=$intangibles; Debt=$debt; Equity=$equity
            BsAssets=$assetTotal; BsClaims=$liabilityEquityTotal; BsError=$balanceError
        }
        $pastRevenue = $revenue
        $asset = $endAssets
        $advisors = $endAdvisors
    })
    $last = $rows[-1]
    $newReturn = $rate
    if ($scenario.Moat) { $newReturn = [decimal]$inputCase.MoatReturn }
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalNopat = $terminalEbit * (1 - [decimal]$inputCase.Tax)
    $terminalInterest = $last.Debt * $last.DebtRate
    $terminalNetIncome = ($terminalEbit - $terminalInterest) * (1 - [decimal]$inputCase.Tax)
    $reinvestShare = $g / $newReturn
    $terminalInvestment = $reinvestShare * $terminalNopat
    $terminalBorrowing = $fundingShare * $terminalInvestment
    $terminalOwner = $terminalNetIncome - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwner / ($rate - $g)
    $terminalPV = $terminalValue * $factor
    $rawValue = ($pv + $terminalPV + [decimal]$inputCase.ExcessAssets) / $shares
    return [pscustomobject][ordered]@{
        ID=$id; Probability=$scenario.P; Rows=$rows; Research5=$scenario.Research5; Research10=$scenario.Research10
        Return=$newReturn; ShareReinvested=$reinvestShare; PV=$pv; TerminalPV=$terminalPV
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNetIncome; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        Raw=$rawValue; Value=[Math]::Max([decimal]0,$rawValue)
    }
}

function Get-Weighted ([hashtable]$inputCase, [decimal]$rate, [string]$sensitivity) {
    $weighted = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $result = Get-Outcome $id $inputCase $rate $sensitivity
        $weighted += $result.Value * $result.Probability
    }
    return $weighted
}

function Write-Table ($records, $fields) {
    Write-Output ('| ' + ($fields -join ' | ') + ' |')
    Write-Output ('| ' + (($fields | ForEach-Object { '---:' }) -join ' | ') + ' |')
    foreach ($record in $records) {
        $display = foreach ($field in $fields) {
            $number = $record.$field
            if ($field -in @('Margin','Growth','Organic','Market','Probability')) { '{0:P2}' -f $number }
            elseif ($field -in @('Year','ID')) { $number }
            elseif ($field -eq 'DF') { '{0:N5}' -f $number }
            else { '{0:N1}' -f $number }
        }
        Write-Output ('| ' + ($display -join ' | ') + ' |')
    }
}

if ($PSBoundParameters.ContainsKey('Assumption')) {
    if (!$base.ContainsKey($Assumption) -or !$PSBoundParameters.ContainsKey('Level')) {
        throw 'Specify a recognized assumption and its level.'
    }
    $base[$Assumption] = $Level
}
$probability = [decimal]0
foreach ($scenario in $scenarios.Values) { $probability += $scenario.P }
if ($probability -ne [decimal]1) { throw 'Scenario probabilities do not sum to one.' }

switch ($Report) {
    'Ranges' {
        $rangeResults = foreach ($entry in $ranges.GetEnumerator()) {
            $low = $base.Clone()
            $high = $base.Clone()
            $low[$entry.Key] = [decimal]$entry.Value[0]
            $high[$entry.Key] = [decimal]$entry.Value[1]
            $lowValue = Get-Weighted $low $discountRate 'Base'
            $highValue = Get-Weighted $high $discountRate 'Base'
            [pscustomobject]@{ Assumption=$entry.Key; Base=$base[$entry.Key]; Low=$low[$entry.Key]; High=$high[$entry.Key]
                AtLow=$lowValue; AtHigh=$highValue; Span=[Math]::Abs($highValue-$lowValue) }
        }
        $rangeResults | Sort-Object Span -Descending | ConvertTo-Csv -NoTypeInformation
    }
    'Data' {
        $results = @(foreach ($id in $scenarios.Keys) { Get-Outcome $id $base $discountRate 'Base' })
        $results | ConvertTo-Json -Depth 7
    }
    'Schedules' {
        foreach ($id in $scenarios.Keys) {
            $result = Get-Outcome $id $base $discountRate 'Base'
            if ($id -eq 'E') { continue }
            Write-Output ("### " + $id + ' ' + $scenarios[$id].Name)
            Write-Output ''
            Write-Table $result.Rows @('Year','Assets','Advisory','Sales','Trails','Sponsor','Sweep','Service','Transactions','MarginInterest','OtherRevenue','Revenue','Growth')
            Write-Output ''
            Write-Table $result.Rows @('Year','Payout','Clearing','Core','Promotion','SBC','Forgiveness','Compliance','Integration','DA','Ebit','Margin','Interest','BookTax','NI')
            Write-Output ''
            Write-Table $result.Rows @('Year','Capex','WcInvestment','LoanInvestment','Acquisition','NetInvestment','Borrowing','Owner','DF','PV')
            Write-Output ''
            Write-Table $result.Rows @('Year','WorkingAssets','Loans','Property','Goodwill','Intangibles','BsAssets','OpLiabilities','Debt','Equity','BsClaims','BsError')
            Write-Output ''
        }
    }
    'Summary' {
        Write-Output ('r={0:P2} L={1:P6} share count={2}m excess assets={3}m beginning NWC={4}m' -f $discountRate,$debtShare,$shares,$base.ExcessAssets,$openingNwc)
        $summary = foreach ($id in $scenarios.Keys) {
            $outcome = Get-Outcome $id $base $discountRate 'Base'
            $down = Get-Outcome $id $base ($discountRate - [decimal]0.01) 'Base'
            $up = Get-Outcome $id $base ($discountRate + [decimal]0.01) 'Base'
            $no = Get-Outcome $id $base $discountRate 'NoBorrowing'
            $fade = Get-Outcome $id $base $discountRate 'Freeze'
            [pscustomobject]@{ ID=$id; P=$outcome.Probability; Raw=$outcome.Raw; Value=$outcome.Value
                Down=$down.Value; Up=$up.Value; NoBorrowing=$no.Value; Freeze=$fade.Value }
        }
        $summary | ConvertTo-Csv -NoTypeInformation
        $weighted = [decimal]0
        foreach ($row in $summary) { $weighted += $row.P * $row.Value }
        Write-Output ('Weighted value: {0:N2}' -f $weighted)
    }
}
