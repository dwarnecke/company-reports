$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions and billions of shares. Ratios are fractions with decimal arithmetic.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$riskPremium = [decimal]'0.0441'
$shares = [decimal]'0.901022611'
$minimumParentCash = [decimal]'1.200'
$availableParentCash = [decimal]'1.200'
$terminalReturn = [decimal]'0.105'
$netIncomeTax = [decimal]'0.22'
$earlyTax = [decimal]'0.21'
$sbcRate = [decimal]'0.00225'
$minorityRate = [decimal]'0.0017'
$propertyShareOfDa = [decimal]'0.62'
$sensitivity = [decimal]'0.01'
$lastPreFade = 6

# Q3 2026 10-Q balance sheet, Note 7 seller consideration and Item 2 cash.
$balance = @{
    Assets = [decimal]312.782; Liabilities = [decimal]207.237
    Cash = [decimal]25.845; ShortInvestments = [decimal]2.704; LongInvestments = [decimal]58.064
    Receivables = [decimal]20.543; OtherReceivables = [decimal]27.577
    Prepaids = [decimal]8.926; OtherAssets = [decimal]24.822
    NetProperty = [decimal]10.950; Goodwill = [decimal]112.974; Intangibles = [decimal]20.377
    MedicalPayable = [decimal]39.352; AccountsPayable = [decimal]39.560; Unearned = [decimal]3.397
    Debt = [decimal]74.331; SellerPayable = [decimal]1.500
    Equity = [decimal]104.129; RedeemableMinority = [decimal]1.416; OtherMinority = [decimal]6.033
}

# Q3 filing nine-month segment revenue and group revenue. Q4 is a modeled fiscal stub.
$segments = @('U', 'H', 'I', 'R')
$nineMonthSegment = [decimal[]]@(258.612, 70.491, 16.001, 113.955)
$nineMonthRevenue = [decimal]336.447
$nineMonthCommonIncome = [decimal]15.874
$quarterRevenue = [decimal[]]@(82.500, 22.800, 5.700, 40.500)
$quarterDirectRates = [decimal[]]@(0.885, 0.838, 0.582, 0.910)
$quarterMargins = [decimal[]]@(0.0055, 0.0100, 0.1900, 0.0460)
$quarterAffiliates = [decimal[]]@(0, 0.620, 0.635, 0.605)
$quarterBorrowingRate = [decimal]0.051
$quarterDa = [decimal]1.100
$quarterCapex = [decimal]1.050
$quarterWorkingInvestment = [decimal]0.100
$quarterOtherInvestment = [decimal]1.050

# Knots are periods 1, 3, 6 and 10. Each pair is a decimal percentage, divided by 100.
# Volume proxies and price/mix multiply. Direct costs and overhead are gross segment ratios.
# Overhead includes SBC and D&A. Internal revenue and its matching costs are eliminated.
$caseA = @{
    U = @('-0.8 0.9 1.4 0.5', '4.7 4.3 3.4 2.8', '85.35 85.0 84.6 85.1', '10.75 10.5 10.3 10.2')
    H = @('-4.0 1.8 2.0 0.6', '3.8 3.8 3.3 2.7', '82.0 81.0 80.0 80.8', '15.0 14.5 14.4 14.9')
    I = @('1.4 2.5 2.2 0.8', '2.2 2.7 2.5 2.3', '58.0 57.0 56.5 57.2', '22.0 21.4 21.0 21.9')
    R = @('0.1 1.0 1.2 0.8', '4.3 3.6 3.2 2.6', '91.6 91.4 91.0 91.45', '4.3 4.3 4.3 4.45')
}
$caseB = $caseA.Clone()
$caseB.U = @('0.2 2.3 2.4 0.9', '4.7 4.4 3.6 2.8', '85.3 84.7 84.1 84.7', '10.75 10.5 10.3 10.2')
$caseB.H = @('-2.0 5.0 5.0 1.1', '3.8 4.2 3.7 2.9', '81.9 79.8 78.3 79.5', '15.0 14.9 14.7 14.6')
$caseB.I = @('1.4 3.2 2.6 1.2', '2.2 2.8 2.5 2.4', $caseA.I[2], $caseA.I[3])
$caseB.R = @('0.4 2.0 2.0 1.0', '4.3 3.7 3.4 2.7', $caseA.R[2], $caseA.R[3])
$caseC = $caseA.Clone()
$caseC.U = @('-2.0 -5.5 -0.2 0.1', '4.3 2.3 3.3 2.7', '85.65 87.0 86.35 86.3', '10.75 10.65 10.55 10.5')
$caseC.H = @('-5.0 -6.0 0.0 0.3', '3.8 2.1 3.1 2.5', '82.5 84.2 82.7 82.7', '15.1 15.3 14.9 14.5')
$caseC.I = @('0.8 1.4 1.8 0.7', '2.2 2.4 2.3 2.1', $caseA.I[2], $caseA.I[3])
$caseC.R = @('-0.6 -2.6 0.8 0.6', '4.2 3.0 3.0 2.5', $caseA.R[2], '4.35 4.5 4.45 4.45')
$caseD = $caseA.Clone()
$caseD.R = @('-0.5 -4.5 -0.2 0.5', '3.9 -2.5 2.3 2.3', '91.65 92.4 92.0 92.05', '4.35 5.4 5.1 5.3')
$caseE = $caseA.Clone()
$caseE.I = @('0.7 -4.5 -0.5 0.3', '2.0 0.5 1.1 2.0', '58.1 60.4 60.0 60.1', '22.0 24.3 23.7 23.8')

# Working capital, capex, D&A and other investment are percentages of consolidated revenue.
# Affiliation is a percentage of segment revenue. Borrow rate is blended on opening funded debt.
$cases = [ordered]@{
    A = @{ Name='Underwriting Repair'; P=[decimal]0.50; G=[decimal]0.030; Segment=$caseA
        WC='-7.50 -7.40 -7.40 -7.00'; Capex='0.82 0.85 0.85 0.83'
        Da='0.935 0.920 0.900 0.870'; Other='0.95 0.95 0.90 0.90'; Debt='5.10 5.15 5.25 5.25'
        Affiliate=@('0 0 0 0', '62 62 62 62', '63.5 63.5 63.5 63.5', '60.5 60.5 60.5 60.5') }
    B = @{ Name='Care Delivery Gains'; P=[decimal]0.20; G=[decimal]0.033; Segment=$caseB
        WC='-7.50 -7.40 -7.30 -6.90'; Capex='0.85 0.94 0.96 0.90'
        Da='0.940 0.950 0.960 0.920'; Other='1.10 1.25 1.20 1.15'; Debt='5.10 5.15 5.20 5.20'
        Affiliate=@('0 0 0 0', '62 60 58 58', '63.5 63.5 63.5 63.5', '60.5 60.5 60.5 60.5') }
    C = @{ Name='Public Payer Reset'; P=[decimal]0.20; G=[decimal]0.025; Segment=$caseC
        WC='-7.35 -6.50 -6.10 -6.00'; Capex='0.83 0.86 0.83 0.80'
        Da='0.940 0.930 0.900 0.850'; Other='1.10 1.15 0.85 0.79'; Debt='5.15 5.80 5.70 5.60'
        Affiliate=@('0 0 0 0', '61.6 58 58 59', '63.5 62 62 62', '60 57 58 59') }
    D = @{ Name='Pharmacy Unbundling'; P=[decimal]0.06; G=[decimal]0.0275; Segment=$caseD
        WC='-7.50 -7.10 -7.00 -6.70'; Capex='0.83 0.90 0.87 0.83'
        Da='0.940 0.950 0.910 0.880'; Other='0.95 1.05 0.90 0.85'; Debt='5.10 5.45 5.45 5.40'
        Affiliate=@('0 0 0 0', '62 62 62 62', '63.5 63.5 63.5 63.5', '60.5 63.5 64.5 64.5') }
    E = @{ Name='Claims Network Erosion'; P=[decimal]0.03; G=[decimal]0.0285; Segment=$caseE
        WC='-7.50 -7.35 -7.30 -6.90'; Capex='0.85 0.95 0.91 0.86'
        Da='0.940 0.980 0.960 0.900'; Other='0.95 1.10 0.95 0.90'; Debt='5.10 5.35 5.35 5.35'
        Affiliate=@('0 0 0 0', '62 62 62 62', '63.5 68 70 69', '60.5 60.5 60.5 60.5') }
}

# Historical columns 2022, 2023, 2024, 2025, September 2026.
$historicalDebt = [decimal[]]@(57.623, 62.537, 76.904, 78.389, 75.831)
$historicalEquity = [decimal[]]@(81.450, 94.421, 98.268, 100.090, 104.129)
$historicalRedeemable = [decimal[]]@(4.897, 4.498, 4.323, 1.608, 1.416)
$historicalEbit = [decimal[]]@(32.358, 32.287, 18.964, 23.924)
$normalizedEbit = [decimal[]]@(32.358, 31.074, 21.716, 26.340)
$historicalPretax = [decimal[]]@(29.112, 20.071, 14.697)
$historicalTaxPaid = [decimal[]]@(6.078, 4.620, 3.714)
$september2025Capital = [decimal]80.136 + [decimal]101.569 + [decimal]4.244
$cignaDebt = [decimal[]]@(31.972, 31.463)
$cignaEquity = [decimal[]]@(41.243, 41.874)
$cignaPretax = [decimal]7.781
$cignaInterest = [decimal]1.408
$cignaSaleGain = [decimal]0.013
$cignaInvestmentLoss = [decimal]0.024

# Liquidation at end of period 3. Fractions by asset class are recovery judgments.
$distress = @{ P=[decimal]0.01; Year=3; Liquid=[decimal]0.97; Receivables=[decimal]0.85
    Property=[decimal]0.60; Franchise=[decimal]0.25; Costs=[decimal]2.50 }

if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne [decimal]100) {
    throw 'Decimal discount arithmetic check failed.'
}

$r = $treasury + $riskPremium
[decimal]$excessAssets = $availableParentCash - $minimumParentCash
if ($excessAssets -lt 0) { $excessAssets = 0 }
$balanceInvested = $balance.Debt + $balance.SellerPayable + $balance.Equity + $balance.RedeemableMinority - $excessAssets
$L = ($balance.Debt + $balance.SellerPayable) / $balanceInvested
$openingWorkingCapital = $balance.Receivables + $balance.OtherReceivables -
    $balance.MedicalPayable - $balance.AccountsPayable - $balance.Unearned
$openingOther = $balanceInvested - $openingWorkingCapital - $balance.NetProperty
if ($balance.Assets - ($balance.Liabilities - $balance.Debt - $balance.SellerPayable) - $excessAssets -ne $balanceInvested) {
    throw 'The September assets and funding do not reconcile.'
}

$quarterGroupRevenue = [decimal]0
$quarterEbit = [decimal]0
$quarterDirect = [decimal]0
$fiscal26Segment = [decimal[]]@(0, 0, 0, 0)
for ($j = 0; $j -lt $segments.Count; $j++) {
    $fiscal26Segment[$j] = $nineMonthSegment[$j] + $quarterRevenue[$j]
    $quarterGroupRevenue += $quarterRevenue[$j] * (1 - $quarterAffiliates[$j])
    $quarterEbit += $quarterRevenue[$j] * $quarterMargins[$j]
    $quarterDirect += $quarterRevenue[$j] * ($quarterDirectRates[$j] - $quarterAffiliates[$j])
}
$quarterInterest = $balance.Debt * $quarterBorrowingRate / 4
$quarterMinority = $quarterGroupRevenue * $minorityRate
$quarterCommonIncome = ($quarterEbit - $quarterInterest) * (1 - $earlyTax) - $quarterMinority
$preValuationFraction = [decimal]2 / [decimal]3
$preValuationInvestment = ($quarterCapex - $quarterDa + $quarterWorkingInvestment + $quarterOtherInvestment) *
    $preValuationFraction
$preValuationRetainedCash = $quarterCommonIncome * $preValuationFraction - $preValuationInvestment

# Retain the estimated October-November cash in the operating group pending distributability.
# New net parent financing in these two unreported months is estimated at zero.
$opening = @{
    WC = $openingWorkingCapital + $quarterWorkingInvestment * $preValuationFraction
    PPE = $balance.NetProperty + ($quarterCapex - $quarterDa * $propertyShareOfDa) * $preValuationFraction
    Other = $openingOther + ($quarterOtherInvestment - $quarterDa * (1 - $propertyShareOfDa)) *
        $preValuationFraction + $preValuationRetainedCash
    FundedDebt = $balance.Debt
    Seller = $balance.SellerPayable
    Equity = $balance.Equity + $balance.RedeemableMinority + $quarterCommonIncome * $preValuationFraction - $excessAssets
}
$openingGap = $opening.WC + $opening.PPE + $opening.Other - $opening.FundedDebt - $opening.Seller - $opening.Equity
if ($openingGap -gt [decimal]0.0000001 -or $openingGap -lt [decimal]-0.0000001) {
    throw 'The November balance sheet does not reconcile.'
}

function Get-Knot {
    param([string]$Values, [int]$Period)
    $years = @(1, 3, 6, 10)
    $valuesAtKnots = $Values.Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries)
    for ($k = 1; $k -lt $years.Count; $k++) {
        if ($Period -le $years[$k]) {
            $position = ([decimal]$Period - $years[$k - 1]) / ($years[$k] - $years[$k - 1])
            $lower = [decimal]$valuesAtKnots[$k - 1]
            $upper = [decimal]$valuesAtKnots[$k]
            return ($lower + ($upper - $lower) * $position) / 100
        }
    }
    throw "Forecast period $Period is outside the knot range."
}

function Get-Floor {
    param([decimal]$Value)
    if ($Value -lt 0) { return [decimal]0 }
    return $Value
}

function Get-DCF {
    param([hashtable]$Case, [decimal]$Rate, [decimal]$DebtShare, [object[]]$HoldRatiosFrom)
    if ($Rate -le $Case.G -or $terminalReturn -le $Rate) { throw 'Check r, g and terminal R.' }
    $previous = $opening.Clone()
    $lastSegment = $fiscal26Segment.Clone()
    $lastRevenue = $nineMonthRevenue + $quarterGroupRevenue
    $rows = @()
    $discount = [decimal]1
    $pvPeriods = [decimal]0
    for ($year = 1; $year -le 10; $year++) {
        $revenue = $direct = $overhead = $elimination = [decimal]0
        $segmentRevenue = [decimal[]]@(0, 0, 0, 0)
        $segmentEbit = [decimal[]]@(0, 0, 0, 0)
        for ($j = 0; $j -lt $segments.Count; $j++) {
            $segment = $Case.Segment[$segments[$j]]
            $volume = Get-Knot $segment[0] $year
            $price = Get-Knot $segment[1] $year
            $directRate = Get-Knot $segment[2] $year
            $overheadRate = Get-Knot $segment[3] $year
            $affiliate = Get-Knot $Case.Affiliate[$j] $year
            $gross = $lastSegment[$j] * (1 + $volume) * (1 + $price)
            $segmentAffiliated = $gross * $affiliate
            $segmentDirect = $gross * $directRate
            $segmentOverhead = $gross * $overheadRate
            if ($year -eq 1) {
                $gross = $gross * 11 / 12 + $quarterRevenue[$j] / 3
                $segmentAffiliated = $segmentAffiliated * 11 / 12 + $quarterRevenue[$j] * $quarterAffiliates[$j] / 3
                $segmentDirect = $segmentDirect * 11 / 12 + $quarterRevenue[$j] * $quarterDirectRates[$j] / 3
                $stubOverhead = $quarterRevenue[$j] * (1 - $quarterDirectRates[$j] - $quarterMargins[$j])
                $segmentOverhead = $segmentOverhead * 11 / 12 + $stubOverhead / 3
            }
            $segmentRevenue[$j] = $gross
            $segmentEbit[$j] = $gross - $segmentDirect - $segmentOverhead
            $elimination += $segmentAffiliated
            $revenue += $gross - $segmentAffiliated
            $direct += $segmentDirect - $segmentAffiliated
            $overhead += $segmentOverhead
        }
        $grossProfit = $revenue - $direct
        $ebit = $grossProfit - $overhead
        $workingRatio = Get-Knot $Case.WC $year
        $capexRatio = Get-Knot $Case.Capex $year
        $daRatio = Get-Knot $Case.Da $year
        $otherRatio = Get-Knot $Case.Other $year
        $loanRate = Get-Knot $Case.Debt $year
        $taxRate = $netIncomeTax
        if ($year -le 2) { $taxRate = $earlyTax }
        if ($HoldRatiosFrom.Count -gt 0 -and $year -gt $lastPreFade) {
            $reference = $HoldRatiosFrom[$lastPreFade - 1]
            $ebit = $revenue * $reference.Margin
            $overhead = $grossProfit - $ebit
            $workingRatio = $reference.WorkingRatio
            $capexRatio = $reference.Capex / $reference.Revenue
            $daRatio = $reference.Da / $reference.Revenue
        }
        $workingCapital = $revenue * $workingRatio
        $workingInvestment = $workingCapital - $previous.WC
        $capex = $revenue * $capexRatio
        $da = $revenue * $daRatio
        $otherInvestment = $revenue * $otherRatio
        if ($year -eq 1) {
            $capex = ($revenue - $quarterGroupRevenue / 3) * $capexRatio + $quarterCapex / 3
            $da = ($revenue - $quarterGroupRevenue / 3) * $daRatio + $quarterDa / 3
            $otherInvestment = ($revenue - $quarterGroupRevenue / 3) * $otherRatio + $quarterOtherInvestment / 3
        }
        $nopat = $ebit * (1 - $taxRate)
        if ($year -gt $lastPreFade) {
            $fade = [decimal]($year - $lastPreFade) / (10 - $lastPreFade)
            $normalizedInvestment = $Case.G / $terminalReturn * $nopat
            $requiredOther = $normalizedInvestment - ($capex - $da + $workingInvestment)
            $otherInvestment += ($requiredOther - $otherInvestment) * $fade
            if ($HoldRatiosFrom.Count -gt 0) { $otherInvestment = $HoldRatiosFrom[$year - 1].OtherInvestment }
        }
        $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
        $newFundedDebt = $DebtShare * $netInvestment
        $sellerPayment = $previous.Seller
        $netBorrow = $newFundedDebt - $sellerPayment
        $interest = $previous.FundedDebt * $loanRate
        $tax = ($ebit - $interest) * $taxRate
        $minorityIncome = $revenue * $minorityRate
        $commonIncome = $ebit - $interest - $tax - $minorityIncome
        $ownerCash = $commonIncome - $netInvestment + $netBorrow
        $discount *= (1 + $Rate)
        $pv = $ownerCash / $discount
        $pvPeriods += $pv
        $next = @{
            WC = $workingCapital
            PPE = $previous.PPE + $capex - $da * $propertyShareOfDa
            Other = $previous.Other + $otherInvestment - $da * (1 - $propertyShareOfDa)
            FundedDebt = $previous.FundedDebt + $newFundedDebt
            Seller = $previous.Seller - $sellerPayment
            Equity = $previous.Equity + $commonIncome - $ownerCash
        }
        $balanceGap = $next.WC + $next.PPE + $next.Other - $next.FundedDebt - $next.Seller - $next.Equity
        if ($balanceGap -gt [decimal]0.0000001 -or $balanceGap -lt [decimal]-0.0000001) {
            throw "Period $year failed to balance."
        }
        $sbc = $revenue * $sbcRate
        $rows += [pscustomobject]@{
            Year = $year; SegmentRevenue = $segmentRevenue; SegmentEbit = $segmentEbit
            Elimination = $elimination; Revenue = $revenue; Growth = $revenue / $lastRevenue - 1
            GrossProfit = $grossProfit; OtherOverhead = $overhead - $sbc - $da; Sbc = $sbc
            Ebit = $ebit; Margin = $ebit / $revenue; Interest = $interest; Tax = $tax
            Minority = $minorityIncome; CommonIncome = $commonIncome
            Da = $da; Capex = $capex; WorkingInvestment = $workingInvestment; WorkingRatio = $workingRatio
            OtherInvestment = $otherInvestment; NetBorrow = $netBorrow; OwnerCash = $ownerCash; PV = $pv
            WC = $next.WC; PPE = $next.PPE; Other = $next.Other; Debt = $next.FundedDebt + $next.Seller
            Equity = $next.Equity; Rate = $loanRate
        }
        $previous = $next
        $lastRevenue = $revenue
        $lastSegment = $segmentRevenue
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $Case.G)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1 - $netIncomeTax)
    $terminalInterest = $last.Debt * $last.Rate
    $terminalCommon = ($terminalEbit - $terminalInterest) * (1 - $netIncomeTax) - $terminalRevenue * $minorityRate
    $shareReinvested = $Case.G / $terminalReturn
    $terminalInvestment = $shareReinvested * $terminalNopat
    $terminalCapex = $last.Capex * (1 + $Case.G)
    $terminalDa = $last.Da * (1 + $Case.G)
    $terminalWcInvestment = $last.WC * $Case.G
    $terminalOther = $terminalInvestment - ($terminalCapex - $terminalDa + $terminalWcInvestment)
    $terminalBorrow = $DebtShare * $terminalInvestment
    $terminalOwnerCash = $terminalCommon - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwnerCash / ($Rate - $Case.G)
    $terminalPv = $terminalValue / $discount
    $unfloored = ($pvPeriods + $terminalPv + $excessAssets) / $shares
    return [pscustomobject]@{
        Rows = $rows; TerminalRevenue = $terminalRevenue; TerminalEbit = $terminalEbit; TerminalNopat = $terminalNopat
        TerminalInterest = $terminalInterest; TerminalCommon = $terminalCommon; Reinvest = $shareReinvested
        TerminalInvestment = $terminalInvestment; TerminalBorrow = $terminalBorrow; TerminalCash = $terminalOwnerCash
        TerminalCapex = $terminalCapex; TerminalDa = $terminalDa
        TerminalWcInvestment = $terminalWcInvestment; TerminalOther = $terminalOther
        TerminalValue = $terminalValue; PVTerminal = $terminalPv; PVPeriods = $pvPeriods
        Unfloored = $unfloored; Floored = Get-Floor $unfloored
    }
}

function Format-Billions {
    param([decimal[]]$Values)
    return (($Values | ForEach-Object { $_.ToString('0.00', [cultureinfo]::InvariantCulture) }) -join ' / ')
}

'r={0:P2} (Treasury {1:P2} + ERP {2:P2}); L={3:P8}; R={4:P2}; excess={5:N3}; shares={6}; valuation={7:yyyy-MM-dd}' -f (
    $r, $treasury, $riskPremium, $L, $terminalReturn, $excessAssets, $shares, $valuationDate)
'September core WC/PPE/other/IC: ' + (Format-Billions @($openingWorkingCapital, $balance.NetProperty, $openingOther, $balanceInvested))
'November core WC/PPE/other/debt/equity: ' + (Format-Billions @($opening.WC, $opening.PPE, $opening.Other, ($opening.FundedDebt + $opening.Seller), $opening.Equity))
'October-November funded net investment / common earnings / cash retained: ' + (Format-Billions @(
    $preValuationInvestment, ($quarterCommonIncome * $preValuationFraction), $preValuationRetainedCash))
'Q4: revenue / EBIT / interest / common NI: ' + (Format-Billions @($quarterGroupRevenue, $quarterEbit, $quarterInterest, $quarterCommonIncome))
'FY26 bridge: segments / consolidated revenue and common NI: ' + (Format-Billions $fiscal26Segment) + ' | ' +
    (Format-Billions @(($quarterGroupRevenue + $nineMonthRevenue), ($quarterCommonIncome + $nineMonthCommonIncome)))
for ($i = 0; $i -lt $historicalEbit.Count; $i++) {
    $beginningCapital = $historicalDebt[$i] + $historicalEquity[$i] + $historicalRedeemable[$i]
    if ($i -eq 3) { $beginningCapital = $september2025Capital }
    $endingCapital = $historicalDebt[$i + 1] + $historicalEquity[$i + 1] + $historicalRedeemable[$i + 1]
    $averageCapital = ($beginningCapital + $endingCapital) / 2
    $periodLabel = @('FY23', 'FY24', 'FY25', 'TTM Sep26')[$i]
    '{0} average capital {1:N3}; reported ROIC {2:P2}; adjusted ROIC {3:P2}' -f (
        $periodLabel, $averageCapital, ($historicalEbit[$i] * (1 - $netIncomeTax) / $averageCapital),
        ($normalizedEbit[$i] * (1 - $netIncomeTax) / $averageCapital))
    if ($i -lt $historicalPretax.Count) {
        '{0} cash taxes / reported pretax {1:P2}' -f ($periodLabel, ($historicalTaxPaid[$i] / $historicalPretax[$i]))
    }
}
$peerAverageCapital = ($cignaDebt[0] + $cignaEquity[0] + $cignaDebt[1] + $cignaEquity[1]) / 2
$peerNopat = ($cignaPretax + $cignaInterest - $cignaSaleGain + $cignaInvestmentLoss) * (1 - $netIncomeTax)
'Cigna FY25 comparable book ROIC {0:P2}; average capital {1:N3}; NOPAT {2:N3}' -f (
    ($peerNopat / $peerAverageCapital), $peerAverageCapital, $peerNopat)

$weighted = [decimal]0
$sumProbability = $distress.P
$results = @()
foreach ($caseItem in $cases.GetEnumerator()) {
    $case = $caseItem.Value
    $base = Get-DCF -Case $case -Rate $r -DebtShare $L -HoldRatiosFrom @()
    $terminalGrowthGap = $base.Rows[-1].Growth - $case.G
    if ($terminalGrowthGap -gt [decimal]0.02 -or $terminalGrowthGap -lt [decimal]-0.02) {
        throw "Period-10 growth is too far from terminal growth for $($case.Name)."
    }
    $plus = Get-DCF -Case $case -Rate ($r + $sensitivity) -DebtShare $L -HoldRatiosFrom @()
    $minus = Get-DCF -Case $case -Rate ($r - $sensitivity) -DebtShare $L -HoldRatiosFrom @()
    $noBorrow = Get-DCF -Case $case -Rate $r -DebtShare 0 -HoldRatiosFrom @()
    $noFade = Get-DCF -Case $case -Rate $r -DebtShare $L -HoldRatiosFrom $base.Rows
    $weighted += $case.P * $base.Floored
    $sumProbability += $case.P
    $results += [pscustomobject]@{
        ID=$caseItem.Key; Name=$case.Name; Probability=$case.P; Value=$base.Floored
        Minus=$minus.Floored; Plus=$plus.Floored; NoBorrow=$noBorrow.Floored; NoFade=$noFade.Floored
    }
    ''
    '### ' + $caseItem.Key + ' ' + $case.Name
    '| P | U/H/I/R revenue | U/H/I/R EBIT | Elim. | Group revenue / growth | Gross profit / overhead ex D&A/SBC / SBC | EBIT / margin | Interest / tax / minority | Common NI | D&A / capex | WC investment / other | Net borrowing | Owner cash / PV | WC / PP&E / other assets | Debt / equity |'
    '|---:|---|---|---:|---|---|---|---|---:|---|---|---:|---|---|---|'
    foreach ($row in $base.Rows) {
        '| {0} | {1} | {2} | {3:0.00} | {4:0.00} / {5:P2} | {6} | {7:0.00} / {8:P2} | {9} | {10:0.00} | {11} | {12} | {13:0.00} | {14} | {15} | {16} |' -f (
            $row.Year, (Format-Billions $row.SegmentRevenue), (Format-Billions $row.SegmentEbit), $row.Elimination,
            $row.Revenue, $row.Growth, (Format-Billions @($row.GrossProfit, $row.OtherOverhead, $row.Sbc)),
            $row.Ebit, $row.Margin, (Format-Billions @($row.Interest, $row.Tax, $row.Minority)), $row.CommonIncome,
            (Format-Billions @($row.Da, $row.Capex)), (Format-Billions @($row.WorkingInvestment, $row.OtherInvestment)),
            $row.NetBorrow, (Format-Billions @($row.OwnerCash, $row.PV)), (Format-Billions @($row.WC, $row.PPE, $row.Other)),
            (Format-Billions @($row.Debt, $row.Equity)))
    }
    'Terminal g {0:P2}; reinvest {1:P2}; revenue/EBIT/NOPAT/interest/common/net investment/borrowing/FCFE/TV/PV TV/PV years 1-10: {2}' -f (
        $case.G, $base.Reinvest, (Format-Billions @($base.TerminalRevenue, $base.TerminalEbit, $base.TerminalNopat,
            $base.TerminalInterest, $base.TerminalCommon, $base.TerminalInvestment, $base.TerminalBorrow, $base.TerminalCash,
            $base.TerminalValue, $base.PVTerminal, $base.PVPeriods)))
    'Terminal capex/D&A/WC investment/other: ' + (Format-Billions @($base.TerminalCapex, $base.TerminalDa,
        $base.TerminalWcInvestment, $base.TerminalOther))
    'Unfloored {0:N2}; floored {1:N2}; capex/D&A/WC ratios P6: {2:P3} / {3:P3} / {4:P3}; P10: {5:P3} / {6:P3} / {7:P3}' -f (
        $base.Unfloored, $base.Floored,
        ($base.Rows[5].Capex / $base.Rows[5].Revenue), ($base.Rows[5].Da / $base.Rows[5].Revenue), $base.Rows[5].WorkingRatio,
        ($base.Rows[-1].Capex / $base.Rows[-1].Revenue), ($base.Rows[-1].Da / $base.Rows[-1].Revenue), $base.Rows[-1].WorkingRatio)
}

$distressedLiquid = ($balance.Cash + $balance.ShortInvestments + $balance.LongInvestments) * $distress.Liquid
$distressedReceivables = ($balance.Receivables + $balance.OtherReceivables + $balance.Prepaids + $balance.OtherAssets) *
    $distress.Receivables
$distressedProperty = $balance.NetProperty * $distress.Property
$distressedFranchise = ($balance.Goodwill + $balance.Intangibles) * $distress.Franchise
$recoveredAssets = $distressedLiquid + $distressedReceivables + $distressedProperty + $distressedFranchise
$aheadOfCommon = $balance.Liabilities + $balance.RedeemableMinority + $balance.OtherMinority + $distress.Costs
$distressResidual = $recoveredAssets - $aheadOfCommon
$distressValues = foreach ($rate in @($r, ($r - $sensitivity), ($r + $sensitivity))) {
    $discountDistress = [decimal]1
    for ($year = 1; $year -le $distress.Year; $year++) { $discountDistress *= 1 + $rate }
    $distressResidual / $discountDistress / $shares
}
$distressValue = Get-Floor $distressValues[0]
$weighted += $distress.P * $distressValue
$results += [pscustomobject]@{
    ID='F'; Name='Capital Distress'; Probability=$distress.P; Value=$distressValue
    Minus=Get-Floor $distressValues[1]; Plus=Get-Floor $distressValues[2]; NoBorrow=$null; NoFade=$null
}
if ($sumProbability -ne [decimal]1) { throw 'Total probability differs from 1.' }
'Distress buckets, total/priority claims/residual: ' + (Format-Billions @(
    $distressedLiquid, $distressedReceivables, $distressedProperty, $distressedFranchise, $recoveredAssets,
    $aheadOfCommon, $distressResidual))
'Distress unfloored {0:N2}; floored {1:N2}' -f ($distressValues[0], $distressValue)
'| ID | Probability | Value | r minus 100 bp | r plus 100 bp | No new borrowing | Pre-fade ratios |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($result in $results) {
    '| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} |' -f (
        $result.ID, $result.Probability, $result.Value, $result.Minus, $result.Plus, $result.NoBorrow, $result.NoFade)
}
'Probability-weighted value per share: {0:N2}' -f $weighted
