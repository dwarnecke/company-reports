param([switch]$Markdown)

# USD billions, nominal. Ending date in each forecast period is November 30.
# Official November 30 Treasury and the November 1 Damodaran observation.
[decimal]$treasury = '0.0493'
[decimal]$equityRiskPremium = '0.0441'
[decimal]$rate = $treasury + $equityRiskPremium
[decimal]$dilutedShares = '7.939469898'
$valuationDate = [datetime]'2026-11-30'

# Walmart October 31, 2026 10-Q, balance sheet and Notes 3 and 4.
$opening = @{
    Cash = 13.432d; TrappedCash = 6.000d; MinimumDomesticCash = 5.000d
    Receivables = 12.769d; Inventory = 70.630d; Prepaid = 4.611d
    Payables = 71.410d; Accruals = 32.550d; TaxPayable = 0.487d
    Fixed = 146.694d; FinanceROU = 6.177d; OperatingROU = 16.001d
    Goodwill = 29.027d; OtherAssets = 12.274d; Investments = 4.486d
    ShortDebt = 12.277d; CurrentDebt = 3.221d; LongDebt = 41.962d
    FinanceLease = 6.832d; OperatingLease = 16.860d; OtherLiabilities = 17.271d
    FinancingHedges = 1.382d
    DividendPayable = 1.984d; CommonEquity = 100.223d; MinorityEquity = 6.538d
    Assets = 311.615d
}
[decimal]$trailingRevenue = 745.179d
[decimal]$openingOperatingCash = $opening.TrappedCash + $opening.MinimumDomesticCash
[decimal]$excess = $opening.Cash - $openingOperatingCash + $opening.Investments
[decimal]$openingDebt = $opening.ShortDebt + $opening.CurrentDebt + $opening.LongDebt + $opening.FinanceLease
[decimal]$openingCapital = $openingDebt + $opening.FinancingHedges + $opening.CommonEquity + $opening.MinorityEquity +
    $opening.DividendPayable - $excess
[decimal]$leverage = $openingDebt / $openingCapital
[decimal]$openingOpCurrentAssets = $opening.Receivables + $opening.Inventory + $opening.Prepaid
[decimal]$openingNwc = $openingOpCurrentAssets - $opening.Payables - $opening.Accruals
[decimal]$openingFixed = $opening.Fixed + $opening.FinanceROU
[decimal]$openingOtherAssets = $opening.Goodwill + $opening.OtherAssets - $opening.Investments
[decimal]$openingCommon = $opening.CommonEquity + $opening.DividendPayable - $excess

# Segment order: Walmart U.S., International, Sam's U.S., Corporate.
# Walmart FY26 10-K, Note 11 and October 2026 10-Q, Note 6.
[decimal[]]$fy26Revenue = 485.599d,131.988d,95.540d,0.036d
[decimal[]]$nineMonthsFy26Revenue = 355.702d,95.647d,71.141d,0.017d
[decimal[]]$nineMonthsFy27Revenue = 369.954d,107.490d,77.016d,0.063d
[decimal[]]$fourthQuarterFy26Sales = 129.223d,35.927d,23.763d,0.000d
[decimal]$nineMonthsFy27Sales = 548.541d
[decimal]$nineMonthsFy27Capex = 22.621d
[decimal]$fourthQuarterFy26Ebit = 8.708d
[decimal[]]$fourthQuarterFy27Growth = 4.7d,6.6d,4.2d,0.0d
[decimal]$fourthQuarterEbitGrowth = 0.05d
[decimal]$fourthQuarterGrossMargin = 0.25d
[decimal]$fullYearCapexRatioToNetSales = 0.04d
[decimal]$fourthQuarterDAndA = 4.150d
[decimal]$novemberShareOfQ4 = 0.35d
[decimal]$minorityIncomePerInternationalSalesDollar = 0.0045d

# Growth and ratio knots are percentages or percentage points, not decimals.
# Base retail drivers have knots in periods 2, 4, 7 and 10.
$priceMix = @(
    (2.0d,2.0d,1.9d,1.9d),
    (2.3d,2.2d,2.0d,1.95d),
    (1.7d,1.8d,1.8d,1.8d)
)
$trafficUnitsAndAncillary = @(
    (2.6d,2.2d,1.6d,1.25d),
    (4.0d,3.3d,2.3d,1.50d),
    (3.9d,3.1d,2.3d,1.65d)
)
# Operating and capital ratios are P2/P4/P7/P10. Stub inputs are percent of FY28 nine-month revenue.
# P1 is built independently from a common FY27 Q4 and case-specific FY28 nine months and November.
$cases = [ordered]@{
    A = @{
        Name='Retail Scale'; Probability=0.50d; G=0.030d; R=0.13d
        StubGrowth=4.8d,6.8d,5.8d,0.0d; StubGross=25.40d; StubSGA=21.00d; StubCapex=4.10d; StubDA=2.10d
        Delta=@((0d,0d,0d,0d),(0d,0d,0d,0d),(0d,0d,0d,0d))
        Gross=25.48d,25.65d,25.68d,25.63d; SGA=21.00d,20.99d,21.01d,21.03d
        Capex=4.05d,3.93d,3.44d,3.05d; DA=2.12d,2.22d,2.27d,2.23d
        NWC=-2.00d,-2.00d,-2.05d,-2.08d,-2.10d; Other=0.10d,0.10d,0.10d,0.10d,0.10d
        DebtRate=4.70d; Tax=24.0d; SBC=0.40d
    }
    B = @{
        Name='Merchant Platform'; Probability=0.20d; G=0.0335d; R=0.16d
        StubGrowth=5.5d,7.5d,6.0d,0.0d; StubGross=25.47d; StubSGA=21.00d; StubCapex=4.25d; StubDA=2.12d
        Delta=@((0.80d,1.35d,1.10d,0.65d),(0.50d,0.80d,0.65d,0.40d),(0.20d,0.35d,0.25d,0.15d))
        Gross=25.65d,26.15d,26.55d,26.62d; SGA=21.06d,21.03d,20.99d,21.02d
        Capex=4.30d,4.35d,3.72d,3.13d; DA=2.15d,2.28d,2.34d,2.31d
        NWC=-2.05d,-2.05d,-2.15d,-2.30d,-2.35d; Other=0.18d,0.18d,0.18d,0.15d,0.12d
        DebtRate=4.70d; Tax=24.0d; SBC=0.45d
    }
    C = @{
        Name='Membership Economics'; Probability=0.10d; G=0.032d; R=0.14d
        StubGrowth=5.3d,6.8d,7.7d,0.0d; StubGross=25.43d; StubSGA=21.03d; StubCapex=4.20d; StubDA=2.11d
        Delta=@((0.35d,0.65d,0.65d,0.35d),(0.00d,0.15d,0.12d,0.05d),(1.80d,2.50d,1.70d,0.80d))
        Gross=25.54d,25.85d,26.03d,26.02d; SGA=21.06d,21.03d,21.04d,21.02d
        Capex=4.23d,4.19d,3.60d,3.15d; DA=2.14d,2.23d,2.31d,2.28d
        NWC=-2.06d,-2.06d,-2.20d,-2.35d,-2.40d; Other=0.10d,0.10d,0.11d,0.10d,0.10d
        DebtRate=4.70d; Tax=24.0d; SBC=0.40d
    }
    D = @{
        Name='Delivery Convergence'; Probability=0.15d; G=0.026d; R=0.115d
        StubGrowth=4.1d,6.5d,4.9d,0.0d; StubGross=25.36d; StubSGA=21.05d; StubCapex=4.23d; StubDA=2.12d
        Delta=@((-0.65d,-1.55d,-1.05d,-0.65d),(-0.45d,-0.65d,-0.45d,-0.30d),(-0.70d,-1.05d,-0.80d,-0.45d))
        Gross=25.26d,25.00d,24.95d,24.90d; SGA=21.12d,21.20d,21.17d,21.20d
        Capex=4.22d,3.75d,3.03d,2.69d; DA=2.15d,2.24d,2.18d,2.10d
        NWC=-1.96d,-1.96d,-1.65d,-1.75d,-1.80d; Other=0.09d,0.09d,0.08d,0.07d,0.06d
        DebtRate=4.90d; Tax=24.0d; SBC=0.40d
    }
    E = @{
        Name='Supplier Reset'; Probability=0.04d; G=0.024d; R=0.11d
        StubGrowth=4.5d,6.0d,5.6d,0.0d; StubGross=25.39d; StubSGA=21.02d; StubCapex=4.05d; StubDA=2.10d
        Delta=@((-0.40d,-2.20d,-1.45d,-0.90d),(-0.70d,-1.30d,-0.95d,-0.55d),(-0.45d,-1.45d,-1.00d,-0.65d))
        Gross=25.14d,24.20d,24.28d,24.25d; SGA=21.10d,21.15d,21.01d,21.00d
        Capex=3.95d,3.50d,2.95d,2.57d; DA=2.12d,2.16d,2.13d,2.07d
        NWC=-1.95d,-1.95d,-1.00d,-1.12d,-1.15d; Other=0.09d,0.09d,0.08d,0.07d,0.06d
        DebtRate=5.05d; Tax=24.5d; SBC=0.40d
    }
}
[decimal]$firstYearDebtRate = 0.047d
[decimal]$firstYearTax = 0.235d
$preFadeYear = 4
[decimal]$sensitivityRateMove = 0.01d

# Restructuring scale proxy uses October 2026 book amounts. Fractions are judgments.
$recovery = @{
    Probability=0.01d; Year=3; Receivables=0.80d; Inventory=0.70d; Fixed=0.50d; Investments=0.80d
    LeaseClaims=0.25d; OtherClaims=0.50d; Costs=3.0d
}
# Benchmark calculations, from Costco FY26 10-K pp. 26 and 37–39.
[decimal]$costcoOperatingIncome = 11.685d
[decimal]$costcoTaxRate = 0.247d
[decimal]$costcoEquityCurrent = 35.803d
[decimal]$costcoEquityPrior = 29.164d
[decimal]$costcoDebtCurrent = 2.248d + 3.914d
[decimal]$costcoDebtPrior = 0.075d + 5.713d
$ErrorActionPreference = 'Stop'
[decimal]$knownFactor = 1
foreach ($year in 1..2) { $knownFactor *= 1.10d }
if (121d / $knownFactor -ne 100d) { throw 'Decimal test failed.' }

function Get-KnotValue {
    param([int]$Year, [int[]]$Knots, [decimal[]]$Values)
    for ($index = 1; $index -lt $Knots.Length; $index++) {
        if ($Year -le $Knots[$index]) {
            [decimal]$weight = [decimal]($Year - $Knots[$index - 1]) / ($Knots[$index] - $Knots[$index - 1])
            return $Values[$index - 1] + $weight * ($Values[$index] - $Values[$index - 1])
        }
    }
    return $Values[-1]
}

[decimal[]]$fourthQuarterRevenue = foreach ($index in 0..3) {
    ($fy26Revenue[$index] - $nineMonthsFy26Revenue[$index]) * (1 + $fourthQuarterFy27Growth[$index] / 100d)
}
[decimal]$q4Revenue = 0
[decimal]$q4Sales = 0
foreach ($index in 0..3) {
    $q4Revenue += $fourthQuarterRevenue[$index]
    $q4Sales += $fourthQuarterFy26Sales[$index] * (1 + $fourthQuarterFy27Growth[$index] / 100d)
}
[decimal]$q4Ebit = $fourthQuarterFy26Ebit * (1 + $fourthQuarterEbitGrowth)
[decimal]$q4Gross = $q4Revenue * $fourthQuarterGrossMargin
[decimal]$q4Sga = $q4Gross - $q4Ebit
[decimal]$q4Capex = $fullYearCapexRatioToNetSales * ($nineMonthsFy27Sales + $q4Sales) - $nineMonthsFy27Capex
[decimal]$q4Remaining = 1 - $novemberShareOfQ4
$knots = 2,4,7,10
$allKnots = 1,2,4,7,10

function Invoke-Outcome {
    param($Case, [decimal]$DiscountRate, [decimal]$FundingShare, [switch]$HoldRatios)
    [decimal]$debt = $openingDebt
    [decimal]$common = $openingCommon
    [decimal]$nwc = $openingNwc
    [decimal]$cash = $openingOperatingCash
    [decimal]$fixed = $openingFixed
    [decimal]$otherAssets = $openingOtherAssets
    [decimal]$factor = 1
    [decimal]$pvCash = 0
    [decimal]$previousRevenue = 0
    [decimal[]]$segments = 0d,0d,0d,0d
    $rows = foreach ($year in 1..10) {
        $factor *= (1 + $DiscountRate)
        [decimal]$nwcRatio = (Get-KnotValue $year $allKnots $Case.NWC) / 100d
        [decimal]$otherRate = (Get-KnotValue $year $allKnots $Case.Other) / 100d
        [decimal]$debtRate = $Case.DebtRate / 100d
        [decimal]$taxRate = $Case.Tax / 100d
        if ($year -eq 1) {
            [decimal]$fy28Nine = 0
            [decimal]$fy28Nov = 0
            foreach ($index in 0..3) {
                [decimal]$growth = 1 + $Case.StubGrowth[$index] / 100d
                [decimal]$nine = $nineMonthsFy27Revenue[$index] * $growth
                [decimal]$nov = $fourthQuarterRevenue[$index] * $novemberShareOfQ4 * $growth
                $fy28Nine += $nine
                $fy28Nov += $nov
                $segments[$index] = $fourthQuarterRevenue[$index] * $q4Remaining + $nine + $nov
            }
            [decimal]$nextFiscalStub = $fy28Nine + $fy28Nov
            [decimal]$revenue = $q4Revenue * $q4Remaining + $nextFiscalStub
            [decimal]$gross = $q4Gross * $q4Remaining + $nextFiscalStub * $Case.StubGross / 100d
            [decimal]$sga = $q4Sga * $q4Remaining + $nextFiscalStub * $Case.StubSGA / 100d
            [decimal]$capex = $q4Capex * $q4Remaining + $nextFiscalStub * $Case.StubCapex / 100d
            [decimal]$da = $fourthQuarterDAndA * $q4Remaining + $nextFiscalStub * $Case.StubDA / 100d
            $debtRate = $firstYearDebtRate
            $taxRate = $firstYearTax
        } else {
            [decimal]$revenue = $segments[3]
            foreach ($index in 0..2) {
                [decimal]$price = Get-KnotValue $year $knots $priceMix[$index]
                [decimal]$traffic = Get-KnotValue $year $knots $trafficUnitsAndAncillary[$index]
                [decimal]$delta = Get-KnotValue $year $knots $Case.Delta[$index]
                $segments[$index] *= 1 + ($price + $traffic + $delta) / 100d
                $revenue += $segments[$index]
            }
            $ratioYear = $year
            if ($HoldRatios -and $year -gt $preFadeYear) {
                $ratioYear = $preFadeYear
                $nwcRatio = (Get-KnotValue $ratioYear $allKnots $Case.NWC) / 100d
            }
            [decimal]$gross = $revenue * (Get-KnotValue $ratioYear $knots $Case.Gross) / 100d
            [decimal]$sga = $revenue * (Get-KnotValue $ratioYear $knots $Case.SGA) / 100d
            [decimal]$capex = $revenue * (Get-KnotValue $ratioYear $knots $Case.Capex) / 100d
            [decimal]$da = $revenue * (Get-KnotValue $ratioYear $knots $Case.DA) / 100d
        }

        [decimal]$ebit = $gross - $sga
        [decimal]$interest = $debt * $debtRate
        [decimal]$tax = ($ebit - $interest) * $taxRate
        [decimal]$minority = $segments[1] * $minorityIncomePerInternationalSalesDollar
        [decimal]$ni = $ebit - $interest - $tax - $minority
        [decimal]$sbc = $revenue * $Case.SBC / 100d

        [decimal]$closingNwc = $revenue * $nwcRatio
        [decimal]$wcInvestment = $closingNwc - $nwc
        [decimal]$closingCash = $opening.TrappedCash + $opening.MinimumDomesticCash * $revenue / $trailingRevenue
        [decimal]$cashInvestment = $closingCash - $cash
        [decimal]$assetInvestment = $revenue * $otherRate
        [decimal]$otherInvestment = $assetInvestment + $cashInvestment
        [decimal]$investment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowing = $FundingShare * $investment
        [decimal]$ownerCash = $ni - $investment + $borrowing
        $pvCash += $ownerCash / $factor

        $debt += $borrowing
        $common += $ni - $ownerCash
        $fixed += $capex - $da
        $otherAssets += $assetInvestment
        $cash = $closingCash
        $nwc = $closingNwc
        [decimal]$wcAssets = $openingOpCurrentAssets * $revenue / $trailingRevenue
        [decimal]$wcLiabilities = $wcAssets - $nwc
        [decimal]$leaseAddition = $opening.OperatingROU * ($revenue / $trailingRevenue - 1)
        [decimal]$assets = $cash + $wcAssets + $fixed + $otherAssets + $opening.OperatingROU + $leaseAddition
        [decimal]$operatingLiabilities = $wcLiabilities + $opening.TaxPayable + $opening.OtherLiabilities -
            $opening.FinancingHedges + $opening.OperatingLease + $leaseAddition
        [decimal]$claims = $operatingLiabilities + $debt + $opening.FinancingHedges + $common + $opening.MinorityEquity
        if ([math]::Abs([decimal]($assets - $claims)) -gt 0.0000001d) {
            throw "Balance sheet does not balance in period $year."
        }

        [decimal]$yearGrowth = 0
        if ($year -gt 1) { $yearGrowth = $revenue / $previousRevenue - 1 }
        $previousRevenue = $revenue
        [pscustomobject]@{
            Y=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            US=$segments[0]; Intl=$segments[1]; Sam=$segments[2]; Corp=$segments[3]; Revenue=$revenue
            Growth=$yearGrowth; Gross=$gross; SGA=$sga; SBC=$sbc; Ebit=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$tax; DebtRate=$debtRate; TaxRate=$taxRate; NCI=$minority; NI=$ni
            DA=$da; Capex=$capex; DeltaNWC=$wcInvestment; Other=$otherInvestment
            AssetInvestment=$assetInvestment; CashInvestment=$cashInvestment; NetInvestment=$investment
            Borrow=$borrowing; Owner=$ownerCash; PV=$ownerCash/$factor
            Cash=$cash; WCAssets=$wcAssets; WCLiabilities=$wcLiabilities; NWC=$nwc; Fixed=$fixed
            ROU=$opening.OperatingROU+$leaseAddition; OperatingLease=$opening.OperatingLease+$leaseAddition
            OtherAssets=$otherAssets; OperatingLiab=$operatingLiabilities; Debt=$debt; Common=$common; Assets=$assets
        }
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Case.G)
    [decimal]$terminalEbit = $terminalRevenue * $last.Margin
    [decimal]$terminalNopat = $terminalEbit * (1 - $last.TaxRate)
    [decimal]$terminalInterest = $last.Debt * $last.DebtRate
    [decimal]$terminalMinority = $last.NCI * (1 + $Case.G)
    [decimal]$terminalNi = ($terminalEbit - $terminalInterest) * (1 - $last.TaxRate) - $terminalMinority
    [decimal]$terminalInvestment = $Case.G / $Case.R * $terminalNopat
    [decimal]$terminalBorrow = $FundingShare * $terminalInvestment
    [decimal]$terminalOwner = $terminalNi - $terminalInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalOwner / ($DiscountRate - $Case.G)
    [decimal]$terminalPV = $terminalValue / $factor
    [decimal]$raw = ($pvCash + $terminalPV + $excess) / $dilutedShares

    [decimal]$impliedTerminalCapex = $terminalInvestment + $last.DA * (1 + $Case.G) -
        $last.NWC * $Case.G - $last.AssetInvestment * (1 + $Case.G) -
        ($last.Cash - $opening.TrappedCash) * $Case.G
    [pscustomobject]@{
        Rows=$rows; Fy28Nine=$fy28Nine; Fy28Nov=$fy28Nov; PVExplicit=$pvCash; PVTerminal=$terminalPV; TerminalValue=$terminalValue
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest
        TerminalMinority=$terminalMinority; TerminalNI=$terminalNi; TerminalNetInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; ImpliedTerminalCapexRatio=$impliedTerminalCapex/$terminalRevenue
        TerminalDebtGrowth=$terminalBorrow/$last.Debt; Raw=$raw; Floor=[math]::Max(0d,$raw)
    }
}

[decimal]$recoveryAssets = $opening.Cash - $opening.TrappedCash + $opening.Receivables * $recovery.Receivables +
    $opening.Inventory * $recovery.Inventory + $openingFixed * $recovery.Fixed + $opening.Investments * $recovery.Investments
[decimal]$recoveryClaims = $openingDebt + $opening.FinancingHedges + $opening.Payables + $opening.Accruals + $opening.TaxPayable +
    $opening.OperatingLease * $recovery.LeaseClaims +
    ($opening.OtherLiabilities - $opening.FinancingHedges) * $recovery.OtherClaims + $recovery.Costs
[decimal]$recoveryRaw = $recoveryAssets - $recoveryClaims

function Get-RecoveryValue {
    param([decimal]$DiscountRate)
    [decimal]$discount = 1
    foreach ($year in 1..$recovery.Year) { $discount *= (1 + $DiscountRate) }
    return $recoveryRaw / $discount / $dilutedShares
}

if ([math]::Abs([decimal]($opening.Assets - $excess - ($openingOperatingCash + $openingOpCurrentAssets + $openingFixed +
    $openingOtherAssets + $opening.OperatingROU))) -gt 0.000001d) { throw 'Opening asset reclassification failed.' }
if ([math]::Abs([decimal]($openingCapital - $openingDebt - $opening.FinancingHedges - $openingCommon - $opening.MinorityEquity)) -gt 0.000001d) {
    throw 'Opening capital reconciliation failed.'
}
[decimal]$weighted = 0
[decimal]$probabilities = $recovery.Probability
$valuations = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Invoke-Outcome $case $rate $leverage
    $low = Invoke-Outcome $case ($rate - $sensitivityRateMove) $leverage
    $high = Invoke-Outcome $case ($rate + $sensitivityRateMove) $leverage
    $noBorrow = Invoke-Outcome $case $rate 0d
    $held = Invoke-Outcome $case $rate $leverage -HoldRatios
    $weighted += $case.Probability * $base.Floor
    $probabilities += $case.Probability
    if ($Markdown) {
        ''
        "### $id - $($case.Name)"
        '| P | US | Intl | Sam | Gross % | SG&A % | EBIT | Interest | Tax | NCI | Common NI | D&A | Capex | dWC | Other | Debt + | FCFE |'
        '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
        foreach ($row in $base.Rows) {
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} |' -f
                $row.Y,$row.US,$row.Intl,$row.Sam,(100d*$row.Gross/$row.Revenue),(100d*$row.SGA/$row.Revenue),$row.Ebit,
                $row.Interest,$row.Tax,$row.NCI,$row.NI,$row.DA,$row.Capex,$row.DeltaNWC,$row.Other,$row.Borrow,$row.Owner
        }
        ''
        '| P | Cash | WC assets | WC liabilities | Net fixed | Other assets incl. ROU | Other op. liab. | Debt | Parent equity | Total assets |'
        '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
        foreach ($row in $base.Rows) {
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} |' -f
                $row.Y,$row.Cash,$row.WCAssets,$row.WCLiabilities,$row.Fixed,($row.OtherAssets+$row.ROU),
                ($row.OperatingLiab-$row.WCLiabilities),$row.Debt,$row.Common,$row.Assets
        }
        'P1 revenue {0:F3}; P1 9M FY28 {1:F3}; P1 Nov FY28 {2:F3}; P10 growth {3:P3}; P10 margin {4:P3}' -f
            $base.Rows[0].Revenue, $base.Fy28Nine, $base.Fy28Nov, $base.Rows[-1].Growth, $base.Rows[-1].Margin
        'P11 Rev {0:F3}; EBIT {1:F3}; interest {2:F3}; NCI {3:F3}; NOPAT {4:F3}; NI {5:F3}; net investment {6:F3}; borrow {7:F3}; FCFE {8:F3}; implied capex/rev {9:P3}; implied debt growth {10:P3}' -f
            $base.TerminalRevenue,$base.TerminalEbit,$base.TerminalInterest,$base.TerminalMinority,$base.TerminalNopat,$base.TerminalNI,
            $base.TerminalNetInvestment,$base.TerminalBorrow,$base.TerminalOwner,$base.ImpliedTerminalCapexRatio,$base.TerminalDebtGrowth
        [decimal]$peakBorrow = 0
        [decimal]$minCoverage = 100
        foreach ($row in $base.Rows) {
            $peakBorrow = [math]::Max($peakBorrow,$row.Borrow)
            $minCoverage = [math]::Min($minCoverage,$row.Ebit/$row.Interest)
        }
        'Peak net borrowing {0:F3}; minimum EBIT/interest {1:F2}' -f $peakBorrow,$minCoverage
    }
    '{0} | P10 growth {1:P3} | P10 margin {2:P3} | R {3:P2} | g/R {4:P3} | PV explicit {5:F3} | TV {6:F3} | PV TV {7:F3} | raw {8:F4} | floor {9:F4} | -100bp {10:F4} | +100bp {11:F4} | no borrowing {12:F4} | hold P4 {13:F4}' -f
        $id,$base.Rows[-1].Growth,$base.Rows[-1].Margin,$case.R,($case.G/$case.R),$base.PVExplicit,
        $base.TerminalValue,$base.PVTerminal,$base.Raw,$base.Floor,$low.Floor,$high.Floor,$noBorrow.Floor,$held.Floor
}
if ($probabilities -ne 1d) { throw 'Probability check failed.' }
'Check passed: 121 discounted two periods at 10% gives 100. Balanced all schedules in all runs.'
'r={0}; excess={1}; openingDebt={2}; investedCapital={3}; L={4}; common={5}; shares={6}' -f
    $rate,$excess,$openingDebt,$openingCapital,$leverage,$openingCommon,$dilutedShares
'Costco after-tax operating return on average gross book debt and equity: {0:P3}' -f (
    $costcoOperatingIncome * (1 - $costcoTaxRate) /
    (($costcoEquityCurrent + $costcoDebtCurrent + $costcoEquityPrior + $costcoDebtPrior) / 2d)
)
'P1 bridge: Q4 FY27 segment revenue {0}; Q4 sales {1:F3}; total revenue {2:F3}; EBIT {3:F3}; capex {4:F3}; D&A {5:F3}; Dec-Jan revenue {6:F3}; Dec-Jan EBIT {7:F3}' -f
    ($fourthQuarterRevenue -join ', '),$q4Sales,$q4Revenue,$q4Ebit,$q4Capex,$fourthQuarterDAndA,($q4Revenue*$q4Remaining),($q4Ebit*$q4Remaining)
$valuations
'F | assets {0:F3} | claims {1:F3} | raw {2:F3} | PV raw per share {3:F4} | recovery per share 0.0000' -f
    $recoveryAssets,$recoveryClaims,$recoveryRaw,(Get-RecoveryValue $rate)
'Weighted common value per share: {0:F6}' -f $weighted
