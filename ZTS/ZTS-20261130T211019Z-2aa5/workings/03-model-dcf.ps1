param([switch]$Compact)
$ErrorActionPreference = 'Stop'

# Sourced inputs, USD millions unless noted.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$equityRiskPremium = [decimal]'0.0441'
$shares = [decimal]'406.316147'
$balanceDateTTM = [decimal]9380
$cash = [decimal]1333
$shortInvestments = [decimal]200
$restrictedCash = [decimal]2
$receivables = [decimal]1692
$inventory = [decimal]2536
$otherCurrentAssets = [decimal]532
$payables = [decimal]419
$accruedExpenses = [decimal]899
$accruedPay = [decimal]300
$otherCurrentLiabilities = [decimal]113
$netFixedAssets = [decimal]3782
$leaseRoa = [decimal]269
$goodwill = [decimal]2888
$intangibleAssets = [decimal]850
$deferredTaxAssets = [decimal]608
$otherNoncurrentAssets = [decimal]398
$currentTaxes = [decimal]201
$deferredTaxLiabilities = [decimal]104
$operatingLeaseNoncurrent = [decimal]188
$otherTaxes = [decimal]295
$otherNoncurrentLiabilities = [decimal]217
$bondCarryingDebt = [decimal]9049
$bondFaceDebt = [decimal]9150
$reportedEquity = [decimal]3303
$reportedLiabilities = [decimal]11785
$reportedAssets = [decimal]15088
$dividendPerShare = [decimal]'0.53'
$actual9M = [decimal[]]@(2889, 713, 1903, 1535, 81)
$actual9MAdjustedCosts = [decimal[]]@(2001, 1742, 526)
$previousAlignedQ4 = [decimal]2259
$guidanceSales = [decimal]9270
$guidanceCostOfSales = [decimal]'0.29'
$guidanceSGA = [decimal]2355
$guidanceRD = [decimal]710
$priorRevenue = [decimal[]]@(9256, 9467)
$priorDebt = [decimal[]]@(6578, 9049) # Includes disclosed finance lease liabilities.
$priorEquity = [decimal[]]@(4770, 3331)
$priorDividendsPayable = [decimal[]]@(224, 232)
$priorCash = [decimal[]]@(1987, 2312)
$priorOperatingProfit = [decimal]3546
$priorEffectiveTax = [decimal]'0.204'

# Explicit operating and financial judgments.
$cashMinimum = [decimal]'0.03'
$overseasReserve = [decimal]100
$financeLeaseCurrent = [decimal]1
$financeLeaseNoncurrent = [decimal]5
$stubTreasuryPurchases = [decimal]180
$q4Revenue = [decimal[]]@(840, 230, 555, 496, 28)
$q4SgaRestoration = [decimal]4
$q4Amortization = [decimal]30
$q4OtherOperating = [decimal]12
$q4DandA = [decimal]121
$q4Capex = [decimal]161
$q4NoncashWorkingCapital = [decimal]-120
$q4OtherSpend = [decimal]20
$q4SbcMemo = [decimal]24
$q4DebtRate = [decimal]'0.0275'
$firstTaxRate = [decimal]'0.21'
$terminalTaxRate = [decimal]'0.215'
$taxAssetUse = [decimal]10
$taxAssetYears = 3
$reservePaymentYear = 3
$leverageCeiling = [decimal]'3.5'
$fadeYear = 5
$recoveryYear = 3
$recoveryFractions = @{ Receivables = [decimal]'0.85'; Inventory = [decimal]'0.55'
    OtherCurrent = [decimal]'0.30'; Fixed = [decimal]'0.60'; OtherNoncurrent = [decimal]'0.35' }
$recoveryFranchise = [decimal]1500
$recoveryCosts = [decimal]'0.07'
$additionalRecoveryClaims = [decimal]200

# Percentage-point inputs. First five positions are FY2027/P1, then P2-P5.
# The sixth position is P10. P6-P9 linearly interpolate between P5 and P10.
# U.S. companion, U.S. livestock, International companion, International livestock, other.
$grossBase = '79.5 57 71.5 62.5 40'
$amortPct = '1.30 1.20 1.10 1.00 0.90 0.85'
$sbcPct = '1.05 1.05 1.05 1.05 1.05 1.05'
$scenarios = [ordered]@{
    A = @{
        Name = 'Clinical Expansion'; Probability = [decimal]'0.30'; Growth = [decimal]'0.030'; Return = [decimal]'0.155'
        Price = @('-1.0 0.7 1.5 1.6 1.6 1.6', '0.8 1.1 1.2 1.2 1.2 1.2', '0.5 1.0 1.4 1.5 1.5 1.4', '0.9 1.0 1.1 1.2 1.2 1.2', '0 0 0 0 0 0')
        Volume = @('-1.5 4.3 5.5 4.9 4.4 1.4', '0.7 1.9 2.3 2.3 2.0 1.8', '6.0 6.5 7.1 6.0 5.0 1.6', '3.1 3.5 3.4 3.0 2.8 1.8', '1 2 3 3 3 3')
        USPetGross = '-0.8 -0.2 0.6 1.2 1.3 0.8'; IntlPetGross = '-0.5 0 0.6 0.8 0.9 0.7'
        SharedGross = '-0.30 0 0.30 0.60 0.60 0.50'; SGA = '25.4 25.3 24.8 24.5 24.1 24.0'
        RD = '7.8 8.0 8.2 8.1 8.0 7.7'; OtherOp = '0.35 0.25 0.20 0.15 0.15 0.10'
        Capex = '5.7 6.2 6.8 6.8 6.6 6.4'; DandA = '5.05 5.0 5.0 5.0 5.0 4.9'
        WorkingCapital = '31.7 32.0 31.8 31.3 31.0 30.5'; OtherInvestment = '1.25 1.50 1.60 1.50 1.40 1.35'
        DebtRate = '2.90 3.20 3.95 4.25 4.45 5.45'
    }
    B = @{
        Name = 'Portfolio Rotation'; Probability = [decimal]'0.50'; Growth = [decimal]'0.025'; Return = [decimal]'0.125'
        Price = @('-1.0 -0.8 -0.4 0 0.4 1.1', '0.7 0.9 1.0 1.0 1.0 1.0', '0.2 0.3 0.5 0.7 0.9 1.1', '0.8 0.9 1.0 1.0 1.0 1.0', '0 0 0 0 0 0')
        Volume = @('-3.0 0.0 1.4 2.0 2.3 1.4', '-0.2 0.6 1.5 1.7 1.7 1.5', '4.3 4.2 4.0 3.3 2.8 1.4', '2.2 2.6 2.5 2.0 1.8 1.5', '0 1 2 2 2 2.5')
        USPetGross = '-1.0 -1.6 -2.0 -2.2 -2.3 -2.5'; IntlPetGross = '-0.3 -0.8 -0.9 -1.0 -1.1 -1.2'
        SharedGross = '-0.3 0 0.35 0.55 0.55 0.45'; SGA = '25.5 25.3 25.0 24.7 24.5 24.5'
        RD = '7.8 7.8 7.75 7.65 7.6 7.6'; OtherOp = '0.35 0.25 0.20 0.18 0.15 0.10'
        Capex = '5.6 5.75 5.9 6.0 6.1 6.05'; DandA = '5.05 5.0 5.0 4.95 4.9 4.8'
        WorkingCapital = '31.5 31.0 30.5 30.2 30.0 29.8'; OtherInvestment = '1.0 1.1 1.0 0.95 0.90 0.80'
        DebtRate = '2.95 3.25 4.05 4.35 4.60 5.65'
    }
    C = @{
        Name = 'Channel Repricing'; Probability = [decimal]'0.15'; Growth = [decimal]'0.020'; Return = $null
        Price = @('-2.2 -3.3 -3.0 -2.0 -1.0 0.7', '0.4 0.5 0.6 0.7 0.8 0.8', '-0.7 -1.3 -1.5 -1.0 -0.4 0.7', '0.7 0.7 0.8 0.8 0.9 0.9', '0 0 0 0 0 0')
        Volume = @('-2.8 -1.2 -0.5 0.5 1.5 1.3', '0.1 0.5 0.9 1.1 1.2 1.2', '3.2 2.8 2.5 2.5 2.4 1.3', '1.8 2.3 2.2 1.7 1.6 1.1', '0 1 1 1.5 2 2')
        USPetGross = '-2.4 -4.4 -6.3 -6.8 -7.2 -7.5'; IntlPetGross = '-1.5 -3.1 -4.2 -4.5 -4.7 -5.0'
        SharedGross = '-0.70 -0.80 -0.80 -0.75 -0.70 -0.60'; SGA = '26.1 26.3 26.5 26.3 26.0 25.6'
        RD = '7.8 7.7 7.6 7.5 7.4 7.4'; OtherOp = '0.45 0.60 0.55 0.45 0.35 0.25'
        Capex = '5.5 5.4 5.25 5.35 5.55 5.7'; DandA = '5.1 5.1 5.05 5.0 4.9 4.75'
        WorkingCapital = '32.7 33.3 33.8 34.1 34.0 33.8'; OtherInvestment = '0.9 0.95 0.9 0.85 0.8 0.7'
        DebtRate = '3.05 3.55 4.50 4.90 5.20 6.30'
    }
    D = @{
        Name = 'Safety Restriction'; Probability = [decimal]'0.04'; Growth = [decimal]'0.0225'; Return = [decimal]'0.115'
        Price = @('-1.0 -1.0 -0.5 0.1 0.5 1.0', '0.6 0.8 0.9 1.0 1.0 1.0', '0.0 -0.4 0.0 0.5 0.8 1.0', '0.8 0.8 0.9 1.0 1.0 1.0', '0 0 0 0 0 0')
        Volume = @('-3.5 -7.5 0.0 2.4 2.7 1.25', '-0.1 0.7 1.3 1.6 1.6 1.25', '2.5 -4.6 2.0 3.5 3.2 1.25', '2.2 2.2 2.1 1.8 1.6 1.25', '0 1 1.5 2 2 2.25')
        USPetGross = '-2.0 -4.2 -4.3 -3.9 -3.1 -2.6'; IntlPetGross = '-0.7 -2.6 -2.8 -2.7 -2.3 -1.7'
        SharedGross = '-0.45 -0.85 -0.65 -0.40 -0.10 0.10'; SGA = '25.9 26.1 25.7 25.2 25.0 24.8'
        RD = '7.9 8.2 8.1 8.0 7.75 7.7'; OtherOp = '0.65 1.25 0.85 0.50 0.30 0.20'
        Capex = '5.6 5.45 5.5 5.7 5.9 5.95'; DandA = '5.1 5.1 5.05 5.0 4.95 4.8'
        WorkingCapital = '32.4 33.5 33.0 32.4 31.8 31.5'; OtherInvestment = '1.0 1.25 1.2 1.1 1.0 0.9'
        DebtRate = '3.00 3.45 4.25 4.65 4.90 5.95'
    }
}
$defaultProbability = [decimal]'0.01'

function Sum-Decimal ([decimal[]]$Numbers) {
    $sum = [decimal]0
    foreach ($number in $Numbers) { $sum += $number }
    return $sum
}

function Get-Ratio ([string]$Path, [int]$Period) {
    $values = $Path.Split(' ')
    if ($Period -le $fadeYear) { return [decimal]$values[$Period - 1] / [decimal]100 }
    $start = [decimal]$values[$fadeYear - 1]
    $weight = [decimal]($Period - $fadeYear) / [decimal](10 - $fadeYear)
    return ($start + $weight * ([decimal]$values[$fadeYear] - $start)) / [decimal]100
}

function Assert-Close ([decimal]$Left, [decimal]$Right, [string]$Label) {
    if ([Math]::Abs($Left - $Right) -gt [decimal]'0.00000001') {
        throw "$Label failed ($Left vs $Right)."
    }
}

$testDiscount = [decimal]1
foreach ($year in 1..2) { $testDiscount *= [decimal]'1.10' }
Assert-Close ([decimal]121 / $testDiscount) ([decimal]100) 'Decimal test'
$r = $treasury + $equityRiskPremium
$fy26 = for ($group = 0; $group -lt $actual9M.Count; $group++) { $actual9M[$group] + $q4Revenue[$group] }
$q4Sales = Sum-Decimal $q4Revenue
Assert-Close (Sum-Decimal $fy26) $guidanceSales 'FY2026 revenue guidance bridge'
$decemberSales = $q4Sales / [decimal]3
$openRevenue = $guidanceSales - $decemberSales + $previousAlignedQ4 / [decimal]3
$q4Costs = $guidanceSales * $guidanceCostOfSales - $actual9MAdjustedCosts[0]
$q4SGA = $guidanceSGA - $actual9MAdjustedCosts[1] + $q4SgaRestoration
$q4RD = $guidanceRD - $actual9MAdjustedCosts[2]
$q4EBIT = $q4Sales - $q4Costs - $q4SGA - $q4RD - $q4Amortization - $q4OtherOperating
$openDebt = $bondCarryingDebt + $financeLeaseCurrent + $financeLeaseNoncurrent
$q4Interest = $openDebt * $q4DebtRate / [decimal]4
$q4NI = ($q4EBIT - $q4Interest) * ([decimal]1 - $firstTaxRate)
$q4NetInvestment = $q4Capex - $q4DandA + $q4NoncashWorkingCapital + $q4OtherSpend
$prePeriod = [decimal]2 / [decimal]3
$oldDividend = $shares * $dividendPerShare
$valuationCash = $cash + $shortInvestments + ($q4NI - $q4NetInvestment) * $prePeriod -
    $stubTreasuryPurchases - $oldDividend
$retainedCash = $openRevenue * $cashMinimum + $restrictedCash + $overseasReserve
$excessAssets = $valuationCash - $retainedCash

$bsDateCash = $balanceDateTTM * $cashMinimum + $restrictedCash + $overseasReserve
$bsDateExcess = $cash + $shortInvestments - $bsDateCash
$bsDateIC = $openDebt + $reportedEquity - $bsDateExcess
$debtShare = $openDebt / $bsDateIC
$bsDateWC = $receivables + $inventory + $otherCurrentAssets - $payables - $accruedExpenses -
    $accruedPay - $otherCurrentLiabilities + $financeLeaseCurrent
$bsDateOther = $leaseRoa + $goodwill + $intangibleAssets + $deferredTaxAssets + $otherNoncurrentAssets -
    $currentTaxes - $deferredTaxLiabilities - $operatingLeaseNoncurrent - $otherTaxes -
    $otherNoncurrentLiabilities + $financeLeaseNoncurrent
Assert-Close ($bsDateWC + $netFixedAssets + $bsDateOther + $bsDateCash) $bsDateIC 'September invested capital'
$openWC = $bsDateWC + $q4NoncashWorkingCapital * $prePeriod
$openFixed = $netFixedAssets + ($q4Capex - ($q4DandA - $q4Amortization)) * $prePeriod
$openOther = $bsDateOther + ($q4OtherSpend - $q4Amortization) * $prePeriod
$openEquity = $reportedEquity + $q4NI * $prePeriod - $stubTreasuryPurchases - $oldDividend
$openOperatingEquity = $openEquity - $excessAssets
Assert-Close ($openWC + $openFixed + $openOther + $retainedCash) ($openDebt + $openOperatingEquity) 'November opening balance'

$historyIC = for ($i = 0; $i -lt 2; $i++) {
    $priorRetained = $priorRevenue[$i] * $cashMinimum + $restrictedCash + $overseasReserve
    $priorDebt[$i] + $priorEquity[$i] + $priorDividendsPayable[$i] - ($priorCash[$i] - $priorRetained)
}
$pastNopat = $priorOperatingProfit * ([decimal]1 - $priorEffectiveTax)
$pastRoic = $pastNopat * [decimal]2 / ($historyIC[0] + $historyIC[1])
$ttmNopat = [decimal]3307 * ([decimal]1 - [decimal]610 / [decimal]3027)
$ttmRoicProxy = $ttmNopat * [decimal]2 / ($historyIC[1] + $bsDateIC)

function Get-OutcomeValue {
    param([string]$Id, [hashtable]$Scenario, [decimal]$Discount, [switch]$NoBorrow, [switch]$Freeze)

    $g = $Scenario.Growth
    $returnOnCapital = $Discount
    if ($null -ne $Scenario.Return) { $returnOnCapital = $Scenario.Return }
    if ($Discount -le $g) { throw "$Id discount rate must be above terminal growth." }
    $leverage = $debtShare
    if ($NoBorrow) { $leverage = [decimal]0 }
    $discountFactor = [decimal]1
    $cashPrev = $retainedCash
    $wcPrev = $openWC
    $fixed = $openFixed
    $other = $openOther
    $debt = $openDebt
    $bookEquity = $openOperatingEquity
    $salesPrev = $openRevenue
    $groups = $fy26
    $presentValue = [decimal]0
    $rows = foreach ($period in 1..10) {
        $ratioYear = $period
        if ($Freeze -and $period -gt $fadeYear) { $ratioYear = $fadeYear }
        $groups = for ($group = 0; $group -lt $groups.Count; $group++) {
            $growth = (Get-Ratio $Scenario.Price[$group] $period) + (Get-Ratio $Scenario.Volume[$group] $period)
            $currentSales = $groups[$group] * ([decimal]1 + $growth)
            if ($period -eq 1) { $currentSales = ($currentSales * [decimal]11 + $q4Revenue[$group] * [decimal]4) / [decimal]12 }
            $currentSales
        }
        $revenue = Sum-Decimal $groups
        $gross = [decimal]0
        for ($group = 0; $group -lt $groups.Count; $group++) {
            $grossRate = [decimal]($grossBase.Split(' ')[$group]) / [decimal]100 + (Get-Ratio $Scenario.SharedGross $period)
            if ($group -eq 0) { $grossRate += Get-Ratio $Scenario.USPetGross $period }
            if ($group -eq 2) { $grossRate += Get-Ratio $Scenario.IntlPetGross $period }
            $gross += $groups[$group] * $grossRate
        }
        $sga = $revenue * (Get-Ratio $Scenario.SGA $period)
        $rd = $revenue * (Get-Ratio $Scenario.RD $period)
        $amort = $revenue * (Get-Ratio $amortPct $period)
        $sbc = $revenue * (Get-Ratio $sbcPct $period)
        $otherOp = $revenue * (Get-Ratio $Scenario.OtherOp $period)
        $capex = $revenue * (Get-Ratio $Scenario.Capex $ratioYear)
        $dandA = $revenue * (Get-Ratio $Scenario.DandA $ratioYear)
        $otherSpend = $revenue * (Get-Ratio $Scenario.OtherInvestment $period)
        if ($period -eq 1) {
            $fy27Sales = $revenue - $decemberSales
            $gross = $gross * $fy27Sales / $revenue + ($q4Sales - $q4Costs) / [decimal]3
            $sga = $sga * $fy27Sales / $revenue + $q4SGA / [decimal]3
            $rd = $rd * $fy27Sales / $revenue + $q4RD / [decimal]3
            $amort = $amort * $fy27Sales / $revenue + $q4Amortization / [decimal]3
            $sbc = $sbc * $fy27Sales / $revenue + $q4SbcMemo / [decimal]3
            $otherOp = $otherOp * $fy27Sales / $revenue + $q4OtherOperating / [decimal]3
            $capex = $capex * $fy27Sales / $revenue + $q4Capex / [decimal]3
            $dandA = $dandA * $fy27Sales / $revenue + $q4DandA / [decimal]3
            $otherSpend = $otherSpend * $fy27Sales / $revenue + $q4OtherSpend / [decimal]3
        }
        $ebit = $gross - $sga - $rd - $amort - $otherOp
        if ($period -eq $fadeYear) { $frozenMargin = $ebit / $revenue }
        if ($Freeze -and $period -gt $fadeYear) { $ebit = $revenue * $frozenMargin }
        $wc = $revenue * (Get-Ratio $Scenario.WorkingCapital $ratioYear)
        $cashNow = $revenue * $cashMinimum + $restrictedCash + $overseasReserve
        $changeWC = $wc - $wcPrev + $cashNow - $cashPrev
        $taxShield = [decimal]0
        if ($period -le $taxAssetYears) { $taxShield = $taxAssetUse }
        $cashReservePayment = [decimal]0
        if ($period -eq $reservePaymentYear) { $cashReservePayment = $otherTaxes }
        $otherNetInvestment = $otherSpend + $cashReservePayment - $taxShield
        $netInvestment = $capex - $dandA + $changeWC + $otherNetInvestment
        $interest = $debt * (Get-Ratio $Scenario.DebtRate $period)
        $taxRate = $firstTaxRate + ($terminalTaxRate - $firstTaxRate) *
            [decimal]([Math]::Min($period - 1, 4)) / [decimal]4
        $pretax = $ebit - $interest
        $tax = [Math]::Max([decimal]0, $pretax) * $taxRate
        $netIncome = $pretax - $tax
        $ebitda = $ebit + $dandA
        $borrow = $leverage * $netInvestment
        $headroom = [Math]::Max([decimal]0, $leverageCeiling * $ebitda + $cashNow -
            $restrictedCash - $overseasReserve - $debt)
        if ($borrow -gt $headroom) { $borrow = $headroom }
        $ownerCash = $netIncome - $netInvestment + $borrow
        $debtOpen = $debt
        $debt += $borrow
        $bookEquity += $netIncome - $ownerCash
        $fixed += $capex - ($dandA - $amort)
        $other += $otherNetInvestment - $amort
        $capital = $cashNow + $wc + $fixed + $other
        Assert-Close $capital ($debt + $bookEquity) "$Id period $period operating balance"
        $discountFactor *= [decimal]1 + $Discount
        $pv = $ownerCash / $discountFactor
        $presentValue += $pv

        [pscustomobject]@{
            Period = $period; End = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            USPet = $groups[0]; USLivestock = $groups[1]; IntlPet = $groups[2]; IntlLivestock = $groups[3]; OtherRevenue = $groups[4]
            Revenue = $revenue; Growth = $revenue / $salesPrev - [decimal]1
            Gross = $gross; SGA = $sga; RD = $rd; Amort = $amort; SBC = $sbc; OtherOp = $otherOp
            EBIT = $ebit; Margin = $ebit / $revenue; Interest = $interest; Tax = $tax; NI = $netIncome
            DandA = $dandA; Capex = $capex; ChangeWC = $changeWC; OtherNetInvestment = $otherNetInvestment
            DebtOpen = $debtOpen; Borrow = $borrow; Owner = $ownerCash; PV = $pv
            Cash = $cashNow; WC = $wc; Fixed = $fixed; OtherAssets = $other; Capital = $capital
            Debt = $debt; Equity = $bookEquity
            Leverage = ($debt - $cashNow + $restrictedCash + $overseasReserve) / $ebitda
        }
        $salesPrev = $revenue
        $wcPrev = $wc
        $cashPrev = $cashNow
    }

    $last = $rows[-1]
    $revenue11 = $last.Revenue * ([decimal]1 + $g)
    $ebit11 = $revenue11 * $last.Margin
    $interest11 = $last.Debt * (Get-Ratio $Scenario.DebtRate 10)
    $nopat11 = $ebit11 * ([decimal]1 - $terminalTaxRate)
    $netIncome11 = ($ebit11 - $interest11) * ([decimal]1 - $terminalTaxRate)
    $investment11 = ($g / $returnOnCapital) * $nopat11
    $borrow11 = $leverage * $investment11
    $owner11 = $netIncome11 - $investment11 + $borrow11
    $terminal = $owner11 / ($Discount - $g)
    $pvTerminal = $terminal / $discountFactor
    $unfloored = ($presentValue + $pvTerminal + $excessAssets) / $shares
    $capexRatio11 = Get-Ratio $Scenario.Capex $ratioYear
    $daRatio11 = Get-Ratio $Scenario.DandA $ratioYear
    $wcRatio11 = (Get-Ratio $Scenario.WorkingCapital $ratioYear) + $cashMinimum
    $retainedInvestment11 = ($capexRatio11 - $daRatio11) * $revenue11 +
        $wcRatio11 * ($revenue11 - $last.Revenue)
    return [pscustomobject]@{
        Rows = $rows; R = $returnOnCapital; G = $g; T11Sales = $revenue11; T11EBIT = $ebit11
        T11Interest = $interest11; T11NOPAT = $nopat11; T11NI = $netIncome11
        T11Investment = $investment11; T11ResidualOther = $investment11 - $retainedInvestment11
        T11Borrow = $borrow11; T11Owner = $owner11; TV = $terminal; TVPV = $pvTerminal
        ExplicitPV = $presentValue; Unfloored = $unfloored; Value = [Math]::Max([decimal]0, $unfloored)
    }
}

$all = [ordered]@{}
$totalProbability = $defaultProbability
foreach ($entry in $scenarios.GetEnumerator()) {
    $case = $entry.Value
    $totalProbability += $case.Probability
    # Determine the purchases of development rights, software and businesses
    # required to sustain terminal growth after physical capacity and WC.
    $initial = Get-OutcomeValue -Id $entry.Key -Scenario $case -Discount $r
    $otherPath = $case.OtherInvestment.Split(' ')
    $terminalPct = [decimal]100 * $initial.T11ResidualOther / $initial.T11Sales
    $otherPath[$fadeYear] = $terminalPct.ToString([Globalization.CultureInfo]::InvariantCulture)
    $case.OtherInvestment = $otherPath -join ' '
    $base = Get-OutcomeValue -Id $entry.Key -Scenario $case -Discount $r
    Assert-Close ($base.Rows[-1].OtherNetInvestment * ([decimal]1 + $base.G)) $base.T11ResidualOther "$($entry.Key) terminal reinvestment ratios"
    $minus = Get-OutcomeValue -Id $entry.Key -Scenario $case -Discount ($r - [decimal]'0.01')
    $plus = Get-OutcomeValue -Id $entry.Key -Scenario $case -Discount ($r + [decimal]'0.01')
    $noDebt = Get-OutcomeValue -Id $entry.Key -Scenario $case -Discount $r -NoBorrow
    $freeze = Get-OutcomeValue -Id $entry.Key -Scenario $case -Discount $r -Freeze
    $all[$entry.Key] = [pscustomobject]@{ Base = $base; Low = $minus.Value; High = $plus.Value
        NoDebt = $noDebt.Value; Freeze = $freeze.Value; Probability = $case.Probability }
}
Assert-Close $totalProbability ([decimal]1) 'Probability total'

$recoverableCash = $valuationCash - $restrictedCash - $overseasReserve
$recoverableReceivables = $receivables * $recoveryFractions.Receivables
$recoverableInventory = $inventory * $recoveryFractions.Inventory
$recoverableCurrent = $otherCurrentAssets * $recoveryFractions.OtherCurrent
$recoverableFixed = $openFixed * $recoveryFractions.Fixed
$recoverableOther = $otherNoncurrentAssets * $recoveryFractions.OtherNoncurrent
$recoveryGross = $recoverableCash + $recoverableReceivables + $recoverableInventory +
    $recoverableCurrent + $recoverableFixed + $recoverableOther + $recoveryFranchise
$priorityOperatingClaims = $reportedLiabilities - $openDebt - $deferredTaxLiabilities
$recoveryTotalClaims = $bondFaceDebt + $financeLeaseCurrent + $financeLeaseNoncurrent +
    $priorityOperatingClaims + $additionalRecoveryClaims + $recoveryCosts * $recoveryGross
$recoveryFactor = [decimal]1
foreach ($period in 1..$recoveryYear) { $recoveryFactor *= [decimal]1 + $r }
$recoveryUnfloored = ($recoveryGross - $recoveryTotalClaims) / $recoveryFactor / $shares
$recoveryValue = [Math]::Max([decimal]0, $recoveryUnfloored)

# Compact mode emits deterministic machine-readable rows for checking and report tables.
if ($Compact) {
    $constants = [ordered]@{
        Discount = $r; Shares = $shares; Excess = $excessAssets; LeverageShare = $debtShare; IC9M = $bsDateIC
        Excess9M = $bsDateExcess; ValuationCash = $valuationCash; SeptemberWC = $bsDateWC; SeptemberOther = $bsDateOther
        OpenCash = $retainedCash; OpenWC = $openWC; OpenFixed = $openFixed; OpenOther = $openOther
        OpenEquity = $openOperatingEquity; OpenDebt = $openDebt; PriorSales = $openRevenue
        Q4Sales = $q4Sales; Q4Gross = $q4Sales - $q4Costs; Q4SGA = $q4SGA; Q4RD = $q4RD
        Q4EBIT = $q4EBIT; Q4Interest = $q4Interest; Q4NI = $q4NI; Q4NetInvestment = $q4NetInvestment
        StubCashFlow = ($q4NI - $q4NetInvestment) * $prePeriod; PriorDividend = $oldDividend
        PastIC24 = $historyIC[0]; PastIC25 = $historyIC[1]; PastNOPAT = $pastNopat
        PastROIC = $pastRoic; TTMROICProxy = $ttmRoicProxy
        RecoveryCash = $recoverableCash; RecoveryReceivables = $recoverableReceivables
        RecoveryInventory = $recoverableInventory; RecoveryOtherCurrent = $recoverableCurrent
        RecoveryFixed = $recoverableFixed; RecoveryOther = $recoverableOther; RecoveryGross = $recoveryGross
        RecoveryCosts = $recoveryCosts * $recoveryGross; RecoveryOperatingClaims = $priorityOperatingClaims
        RecoveryClaims = $recoveryTotalClaims; RecoveryUnfloored = $recoveryUnfloored; RecoveryValue = $recoveryValue
    }
    foreach ($field in $constants.GetEnumerator()) {
        'K,{0},{1:F6}' -f $field.Key, $field.Value
    }
    foreach ($case in $all.GetEnumerator()) {
        $item = $case.Value
        $value = $item.Base
        $totals = @($value.R, $value.G, $value.T11Sales, $value.T11EBIT, $value.T11Interest, $value.T11NOPAT,
            $value.T11NI, $value.T11Investment, $value.T11ResidualOther, $value.T11Borrow, $value.T11Owner,
            $value.TV, $value.TVPV, $value.ExplicitPV, $value.Unfloored, $item.Low, $item.High, $item.NoDebt, $item.Freeze)
        'V,{0},{1}' -f $case.Key, (($totals | ForEach-Object { '{0:F6}' -f $_ }) -join ',')
        foreach ($row in $value.Rows) {
            $fields = @($row.USPet, $row.USLivestock, $row.IntlPet, $row.IntlLivestock, $row.OtherRevenue,
                $row.Revenue, ($row.Growth * [decimal]100), $row.Gross, $row.SGA, $row.RD, $row.Amort, $row.SBC,
                $row.OtherOp, $row.EBIT, ($row.Margin * [decimal]100), $row.Interest, $row.Tax, $row.NI,
                $row.DandA, $row.Capex, $row.ChangeWC, $row.OtherNetInvestment, $row.Borrow, $row.Owner, $row.PV,
                $row.Cash, $row.WC, $row.Fixed, $row.OtherAssets, $row.Capital, $row.Debt, $row.Equity, $row.Leverage)
            'P,{0},{1},{2}' -f $case.Key, $row.Period, (($fields | ForEach-Object { '{0:F3}' -f $_ }) -join ',')
        }
    }
    return
}

'Discount {0:P2}, debt share {1:P4}, excess assets {2:F2}, shares {3:F6}, historical ROIC {4:P2}' -f $r, $debtShare, $excessAssets, $shares, $pastRoic
$weighted = $defaultProbability * $recoveryValue
foreach ($case in $all.GetEnumerator()) {
    $item = $case.Value
    $weighted += $item.Probability * $item.Base.Value
    $case.Key
    $item.Base.Rows | Format-Table Period, End, Revenue, Margin, EBIT, Interest, Tax, NI, Owner, PV
    $item.Base.Rows | Format-Table Period, Cash, WC, Fixed, OtherAssets, Capital, Debt, Equity, Leverage
    $item.Base | Select-Object -ExcludeProperty Rows | Format-List
    'Sensitivity: {0:F2} / {1:F2} / {2:F2} / {3:F2}' -f $item.Low, $item.High, $item.NoDebt, $item.Freeze
}
'E forced recovery, gross {0:F2}, claims {1:F2}, unfloored {2:F2}, floored {3:F2}' -f $recoveryGross, $recoveryTotalClaims, $recoveryUnfloored, $recoveryValue
'Probability-weighted value per share: {0:F4}' -f $weighted
