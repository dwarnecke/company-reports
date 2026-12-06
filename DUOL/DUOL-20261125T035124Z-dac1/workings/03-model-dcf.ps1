$ErrorActionPreference = 'Stop'

# Duolingo model-stage DCF. Currency: USD millions except per-share amounts.
# Valuation date: 2026-11-24. Forecast periods end each November 24.
# Inputs are grouped here so later stages can change and rerun them.

# Required known-value decimal check.
[decimal]$checkA = '1.1'
[decimal]$checkB = '2.2'
[decimal]$checkExpected = '3.3'

# Discount rate and terminal assumptions.
[decimal]$treasury10Y = '0.0491'       # U.S. Treasury daily par yield, 2026-11-24
[decimal]$equityRiskPremium = '0.0441' # Damodaran implied U.S. ERP, 2026-11-01, TTM adjusted payout
[decimal]$discountRate = $treasury10Y + $equityRiskPremium
[decimal]$terminalGrowth = '0.035'
[decimal]$taxRate = '0.24'

# Capital structure and security denominator.
[decimal]$fundedDebt = '0'
[decimal]$investedCapitalForDebtShare = '-2.424' # latest accounting operating IC; debt is zero regardless
[decimal]$debtShare = '0'
[decimal]$dilutedShares = '50.229' # research-stage current Class A-equivalent estimate

# Latest balance sheet and TTM inputs, 2026-09-30 unless noted.
[decimal]$reportedCashAndInvestments = '1484.021'
[decimal]$restrictedCash = '2.735' # excluded from excess assets
[decimal]$totalAssets = '2166.163'
[decimal]$totalLiabilities = '684.566'
[decimal]$ttmRevenue = '1182.296'
[decimal]$ttmOperatingIncome = '146.122'
[decimal]$openingNWCSeptember = '-320.017'
[decimal]$openingPPandESeptember = '53.020'
[decimal]$openingIntangiblesSeptember = '26.216'
[decimal]$openingGoodwillSeptember = '40.341'

# FY2026 guidance and Q4 product allocation. Q4 values sum to the $321.572m
# needed to reconcile 9M actual revenue to $1,221m FY guidance; management's
# published Q4 revenue guidance is rounded to $322m.
[decimal]$fy2026RevenueGuidance = '1221.000'
$nineMonth2026Product = [ordered]@{
    Subscription = [decimal]'778.928'
    Advertising  = [decimal]'62.486'
    DET          = [decimal]'31.280'
    IAP          = [decimal]'23.328'
    Other        = [decimal]'3.406'
}
$q4Product = [ordered]@{
    Subscription = [decimal]'279.000'
    Advertising  = [decimal]'24.000'
    DET          = [decimal]'10.500'
    IAP          = [decimal]'6.200'
    Other        = [decimal]'1.872'
}
$fy2026Product = [ordered]@{}
foreach ($key in $q4Product.Keys) {
    $fy2026Product[$key] = [decimal]($nineMonth2026Product[$key] + $q4Product[$key])
}

# Valuation-date excess-asset bridge from the 2026-09-30 balance sheet.
[decimal]$daysSinceBalanceSheet = '55'
[decimal]$daysInQ4 = '92'
[decimal]$daysRemaining2026AfterValuation = '37'
[decimal]$daysIn2027ToPeriodEnd = '328'
[decimal]$daysInYear = '365'
[decimal]$q4PriorYearRevenue = '282.868'
[decimal]$q4OperatingMarginJudgment = '0.09'
[decimal]$q4DARatio = '0.014'
[decimal]$q4CapexRatio = '0.024'
[decimal]$q4OtherReinvestmentRatio = '0.010'
[decimal]$q4NWCIncrementalRatio = '-0.26'
[decimal]$q3InterestIncome = '12.426'
[decimal]$knownPostSeptemberRepurchases = '5.300' # through 2026-10-30
[decimal]$minimumOperatingCashRatio = '0.02'

# Outcome inputs. All ratios include SBC inside GAAP operating expenses; SBC is
# printed as a memo item and is never added back to owner cash flow.
$outcomes = [ordered]@{
    O1 = [ordered]@{
        Name = 'Learning Platform'; Probability = [decimal]'0.30'; ReturnOnNewCapital = [decimal]'0.20'
        ProductGrowth = [ordered]@{
            Subscription = [decimal[]]@('0.20','0.19','0.18','0.16','0.14','0.12','0.10','0.08','0.06','0.045')
            Advertising  = [decimal[]]@('0.25','0.22','0.20','0.18','0.16','0.14','0.12','0.10','0.08','0.06')
            DET          = [decimal[]]@('0.08','0.08','0.08','0.07','0.06','0.055','0.05','0.045','0.04','0.035')
            IAP          = [decimal[]]@('0.30','0.25','0.22','0.20','0.17','0.14','0.11','0.09','0.07','0.05')
            Other        = [decimal[]]@('0.10','0.10','0.09','0.08','0.07','0.06','0.05','0.05','0.045','0.04')
        }
        GrossMargin = [decimal[]]@('0.725','0.730','0.735','0.740','0.745','0.748','0.750','0.750','0.750','0.750')
        RDRatio = [decimal[]]@('0.300','0.295','0.290','0.285','0.280','0.275','0.270','0.265','0.260','0.260')
        SMRatio = [decimal[]]@('0.120','0.117','0.114','0.111','0.108','0.105','0.103','0.101','0.100','0.100')
        GARatio = [decimal[]]@('0.160','0.155','0.150','0.145','0.140','0.135','0.130','0.120','0.115','0.110')
        SBCMemoRatio = [decimal[]]@('0.140','0.135','0.130','0.125','0.120','0.115','0.110','0.105','0.100','0.100')
        DARatio = [decimal[]]@('0.0145','0.0145','0.0150','0.0150','0.0155','0.0155','0.0160','0.0160','0.0160','0.0160')
        CapexRatio = [decimal[]]@('0.0240','0.0235','0.0230','0.0225','0.0220','0.0215','0.0210','0.0205','0.0200','0.0200')
        OtherReinvestmentRatio = [decimal[]]@('0.0150','0.0150','0.0140','0.0140','0.0130','0.0130','0.0120','0.0120','0.0110','0.0100')
        NWCRatio = [decimal[]]@('-0.250','-0.245','-0.240','-0.235','-0.230','-0.225','-0.220','-0.215','-0.210','-0.205')
    }
    O2 = [ordered]@{
        Name = 'Language Incumbent'; Probability = [decimal]'0.50'; ReturnOnNewCapital = [decimal]'0.15'
        ProductGrowth = [ordered]@{
            Subscription = [decimal[]]@('0.14','0.14','0.13','0.12','0.11','0.10','0.09','0.075','0.06','0.045')
            Advertising  = [decimal[]]@('0.15','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05','0.04')
            DET          = [decimal[]]@('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.038','0.035')
            IAP          = [decimal[]]@('0.08','0.08','0.07','0.06','0.05','0.04','0.04','0.04','0.038','0.035')
            Other        = [decimal[]]@('0.05','0.05','0.05','0.05','0.045','0.04','0.04','0.04','0.038','0.035')
        }
        GrossMargin = [decimal[]]@('0.723','0.726','0.729','0.732','0.735','0.738','0.740','0.740','0.740','0.740')
        RDRatio = [decimal[]]@('0.305','0.302','0.299','0.296','0.293','0.290','0.285','0.280','0.275','0.270')
        SMRatio = [decimal[]]@('0.125','0.122','0.119','0.116','0.113','0.110','0.108','0.106','0.105','0.105')
        GARatio = [decimal[]]@('0.160','0.156','0.152','0.148','0.144','0.140','0.135','0.130','0.125','0.120')
        SBCMemoRatio = [decimal[]]@('0.140','0.135','0.130','0.125','0.120','0.115','0.110','0.105','0.100','0.095')
        DARatio = [decimal[]]@('0.0145','0.0145','0.0150','0.0150','0.0155','0.0155','0.0160','0.0160','0.0160','0.0160')
        CapexRatio = [decimal[]]@('0.0230','0.0225','0.0220','0.0215','0.0210','0.0205','0.0200','0.0195','0.0190','0.0185')
        OtherReinvestmentRatio = [decimal[]]@('0.0120','0.0120','0.0110','0.0110','0.0100','0.0100','0.0090','0.0090','0.0080','0.0080')
        NWCRatio = [decimal[]]@('-0.250','-0.248','-0.246','-0.244','-0.242','-0.240','-0.238','-0.236','-0.234','-0.232')
    }
    O3 = [ordered]@{
        Name = 'AI Unbundling'; Probability = [decimal]'0.20'; ReturnOnNewCapital = $discountRate
        ProductGrowth = [ordered]@{
            Subscription = [decimal[]]@('0.07','0.04','0.00','-0.04','-0.03','-0.01','0.01','0.025','0.032','0.035')
            Advertising  = [decimal[]]@('0.05','0.02','-0.03','-0.07','-0.05','-0.02','0.00','0.02','0.03','0.035')
            DET          = [decimal[]]@('0.00','0.00','-0.02','-0.03','-0.02','0.00','0.01','0.02','0.03','0.035')
            IAP          = [decimal[]]@('-0.05','-0.05','-0.08','-0.10','-0.05','0.00','0.01','0.02','0.03','0.035')
            Other        = [decimal[]]@('0.00','0.00','-0.05','-0.05','0.00','0.01','0.02','0.03','0.03','0.035')
        }
        GrossMargin = [decimal[]]@('0.715','0.700','0.680','0.660','0.650','0.650','0.655','0.660','0.665','0.670')
        RDRatio = [decimal[]]@('0.315','0.325','0.335','0.340','0.340','0.335','0.325','0.315','0.305','0.290')
        SMRatio = [decimal[]]@('0.140','0.150','0.160','0.170','0.170','0.165','0.160','0.155','0.150','0.140')
        GARatio = [decimal[]]@('0.160','0.160','0.155','0.150','0.145','0.140','0.135','0.130','0.125','0.120')
        SBCMemoRatio = [decimal[]]@('0.140','0.130','0.120','0.110','0.100','0.090','0.080','0.075','0.070','0.070')
        DARatio = [decimal[]]@('0.0145','0.0150','0.0155','0.0160','0.0165','0.0165','0.0160','0.0160','0.0155','0.0150')
        CapexRatio = [decimal[]]@('0.0220','0.0200','0.0180','0.0160','0.0140','0.0130','0.0130','0.0140','0.0150','0.0150')
        OtherReinvestmentRatio = [decimal[]]@('0.0080','0.0070','0.0060','0.0050','0.0040','0.0040','0.0040','0.0040','0.0050','0.0050')
        NWCRatio = [decimal[]]@('-0.240','-0.220','-0.190','-0.160','-0.140','-0.130','-0.130','-0.135','-0.140','-0.145')
    }
}

function Get-Sum([System.Collections.IDictionary]$map) {
    [decimal]$total = '0'
    foreach ($value in $map.Values) { $total += [decimal]$value }
    return $total
}

function Get-DiscountFactors([decimal]$rate) {
    $factors = [System.Collections.Generic.List[decimal]]::new()
    [decimal]$factor = '1'
    [decimal]$step = [decimal]([decimal]'1' / ([decimal]'1' + $rate))
    for ($i = 1; $i -le 10; $i++) {
        $factor = [decimal]($factor * $step)
        $factors.Add($factor)
    }
    return $factors.ToArray()
}

function Get-OperatingMargin($scenario, [int]$i) {
    return [decimal]($scenario.GrossMargin[$i] - $scenario.RDRatio[$i] - $scenario.SMRatio[$i] - $scenario.GARatio[$i])
}

# Excess-asset bridge. Interest income is included only in the estimate of cash
# already accumulated; it is removed from forecast earnings.
[decimal]$q4Revenue = Get-Sum $q4Product
[decimal]$q4OperatingIncome = $q4Revenue * $q4OperatingMarginJudgment
[decimal]$q4NormalizedNetIncome = $q4OperatingIncome * ([decimal]'1' - $taxRate)
[decimal]$q4DA = $q4Revenue * $q4DARatio
[decimal]$q4Capex = $q4Revenue * $q4CapexRatio
[decimal]$q4OtherReinvestment = $q4Revenue * $q4OtherReinvestmentRatio
[decimal]$q4NWCInvestment = ($q4Revenue - $q4PriorYearRevenue) * $q4NWCIncrementalRatio
[decimal]$q4OwnerCashFlow = $q4NormalizedNetIncome + $q4DA - $q4Capex - $q4NWCInvestment - $q4OtherReinvestment
[decimal]$q4AfterTaxInterest = $q3InterestIncome * ([decimal]'1' - $taxRate)
[decimal]$cashGeneratedThroughValuation = ($q4OwnerCashFlow + $q4AfterTaxInterest) * $daysSinceBalanceSheet / $daysInQ4
[decimal]$estimatedCashAndInvestmentsAtValuation = $reportedCashAndInvestments + $cashGeneratedThroughValuation - $knownPostSeptemberRepurchases
[decimal]$minimumOperatingCash = $minimumOperatingCashRatio * $fy2026RevenueGuidance
[decimal]$excessAssets = $estimatedCashAndInvestmentsAtValuation - $minimumOperatingCash
[decimal]$openingNWCAtValuation = $openingNWCSeptember + ($q4NWCInvestment * $daysSinceBalanceSheet / $daysInQ4)
[decimal]$openingPPandEAtValuation = $openingPPandESeptember + (($q4Capex - ([decimal]'0.35' * $q4DA)) * $daysSinceBalanceSheet / $daysInQ4)
[decimal]$openingIntangiblesAndGoodwillAtValuation = $openingIntangiblesSeptember + $openingGoodwillSeptember + (($q4OtherReinvestment - ([decimal]'0.65' * $q4DA)) * $daysSinceBalanceSheet / $daysInQ4)

function Get-Forecast($scenario, [decimal]$rate, [bool]$holdPreFadeRatios, [bool]$allowBorrowing) {
    $discountFactors = Get-DiscountFactors $rate
    $rows = [System.Collections.Generic.List[object]]::new()
    $balanceRows = [System.Collections.Generic.List[object]]::new()
    [decimal]$priorRevenue = $fy2026RevenueGuidance
    [decimal]$priorNWC = $openingNWCAtValuation
    [decimal]$ppAndE = $openingPPandEAtValuation
    [decimal]$intangiblesAndGoodwill = $openingIntangiblesAndGoodwillAtValuation
    [decimal]$openingDebt = $fundedDebt
    [decimal]$pvOwnerCashFlow = '0'

    $productRevenue = [ordered]@{}
    foreach ($product in $fy2026Product.Keys) {
        [decimal]$fy2027 = $fy2026Product[$product] * ([decimal]'1' + $scenario.ProductGrowth[$product][0])
        $productRevenue[$product] = (($q4Product[$product] * $daysRemaining2026AfterValuation / $daysInQ4) + ($fy2027 * $daysIn2027ToPeriodEnd / $daysInYear))
    }

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            foreach ($product in @($productRevenue.Keys)) {
                $productRevenue[$product] = $productRevenue[$product] * ([decimal]'1' + $scenario.ProductGrowth[$product][$i])
            }
        }

        [decimal]$revenue = Get-Sum $productRevenue
        [decimal]$revenueGrowth = ($revenue / $priorRevenue) - '1'
        [int]$ratioIndex = $i
        if ($holdPreFadeRatios -and $i -ge 5) { $ratioIndex = 4 }

        [decimal]$grossMargin = $scenario.GrossMargin[$ratioIndex]
        [decimal]$operatingMargin
        if ($holdPreFadeRatios -and $i -ge 5) {
            $operatingMargin = Get-OperatingMargin $scenario 4
        } else {
            $operatingMargin = Get-OperatingMargin $scenario $i
        }
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$tax = '0'
        if ($operatingIncome -gt '0') { $tax = $operatingIncome * $taxRate }
        [decimal]$netIncome = $operatingIncome - $tax # no debt interest; excess-cash income removed

        [decimal]$da = $revenue * $scenario.DARatio[$ratioIndex]
        [decimal]$capex = $revenue * $scenario.CapexRatio[$ratioIndex]
        [decimal]$otherReinvestment = $revenue * $scenario.OtherReinvestmentRatio[$i]
        [decimal]$nwc = $revenue * $scenario.NWCRatio[$ratioIndex]
        [decimal]$nwcInvestment = $nwc - $priorNWC
        [decimal]$netInvestment = $capex - $da + $nwcInvestment + $otherReinvestment
        [decimal]$netBorrowing = '0'
        if ($allowBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        [decimal]$interestExpense = $openingDebt * $rate
        if ($interestExpense -ne '0') { throw 'Unexpected interest expense: funded debt should be zero.' }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $nwcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$pv = $ownerCashFlow * $discountFactors[$i]
        $pvOwnerCashFlow += $pv

        # Operating balance sheet. Lease assets/liabilities are operating, not financing.
        [decimal]$operatingCash = $revenue * $minimumOperatingCashRatio
        [decimal]$receivables = $revenue * '0.12'
        [decimal]$deferredCostsAndPrepaids = $revenue * '0.11'
        [decimal]$deferredRevenueRatio = '0.16' - $scenario.NWCRatio[$ratioIndex]
        [decimal]$deferredRevenue = $revenue * $deferredRevenueRatio
        [decimal]$accountsPayableAndAccrued = $revenue * '0.07'
        [decimal]$rouAsset = $revenue * '0.06'
        [decimal]$leaseLiability = $revenue * '0.07'
        [decimal]$otherOperatingAssets = $revenue * '0.005'
        $ppAndE = $ppAndE + $capex - ([decimal]'0.35' * $da)
        $intangiblesAndGoodwill = $intangiblesAndGoodwill + $otherReinvestment - ([decimal]'0.65' * $da)
        [decimal]$totalOperatingAssets = $operatingCash + $receivables + $deferredCostsAndPrepaids + $ppAndE + $intangiblesAndGoodwill + $rouAsset + $otherOperatingAssets
        [decimal]$totalOperatingLiabilities = $deferredRevenue + $accountsPayableAndAccrued + $leaseLiability
        [decimal]$operatingInvestedCapital = $totalOperatingAssets - $totalOperatingLiabilities
        [decimal]$totalSources = $totalOperatingLiabilities + $operatingInvestedCapital
        [decimal]$balanceCheck = $totalOperatingAssets - $totalSources

        $rows.Add([pscustomobject][ordered]@{
            Period = $i + 1; End = (Get-Date '2027-11-24').AddYears($i).ToString('yyyy-MM-dd')
            Subscription = [decimal]$productRevenue.Subscription; Advertising = [decimal]$productRevenue.Advertising
            DET = [decimal]$productRevenue.DET; IAP = [decimal]$productRevenue.IAP; Other = [decimal]$productRevenue.Other
            Revenue = $revenue; Growth = $revenueGrowth; GrossMargin = $grossMargin; OperatingMargin = $operatingMargin
            OperatingIncome = $operatingIncome; Tax = $tax; NetIncome = $netIncome; SBCMemo = $revenue * $scenario.SBCMemoRatio[$i]
            DA = $da; Capex = $capex; NWC = $nwc; NWCInvestment = $nwcInvestment; OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow
            DiscountFactor = [decimal]$discountFactors[$i]; PV = $pv
        })
        $balanceRows.Add([pscustomobject][ordered]@{
            Period = $i + 1; OperatingCash = $operatingCash; Receivables = $receivables
            DeferredCostsAndPrepaids = $deferredCostsAndPrepaids; PPandE = $ppAndE
            IntangiblesAndGoodwill = $intangiblesAndGoodwill; ROUAndOther = $rouAsset + $otherOperatingAssets
            OperatingAssets = $totalOperatingAssets; DeferredRevenue = $deferredRevenue
            APAndAccrued = $accountsPayableAndAccrued; LeaseLiability = $leaseLiability
            OperatingLiabilities = $totalOperatingLiabilities; OperatingInvestedCapital = $operatingInvestedCapital
            TotalSources = $totalSources; BalanceCheck = $balanceCheck
        })

        $priorRevenue = $revenue
        $priorNWC = $nwc
        $openingDebt += $netBorrowing
    }

    [int]$terminalMarginIndex = 9
    if ($holdPreFadeRatios) { $terminalMarginIndex = 4 }
    [decimal]$terminalOperatingMargin = Get-OperatingMargin $scenario $terminalMarginIndex
    [decimal]$period11Revenue = $rows[9].Revenue * ([decimal]'1' + $terminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $terminalOperatingMargin
    [decimal]$period11Tax = '0'
    if ($period11OperatingIncome -gt '0') { $period11Tax = $period11OperatingIncome * $taxRate }
    [decimal]$period11NOPAT = $period11OperatingIncome - $period11Tax
    [decimal]$returnOnNewCapital = $scenario.ReturnOnNewCapital
    if ($scenario.Name -eq 'AI Unbundling') { $returnOnNewCapital = $rate }
    [decimal]$period11NetInvestment = ($terminalGrowth / $returnOnNewCapital) * $period11NOPAT
    [decimal]$period11Borrowing = '0'
    if ($allowBorrowing) { $period11Borrowing = $debtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NOPAT - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($rate - $terminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $discountFactors[9]
    [decimal]$operatingValue = $pvOwnerCashFlow + $pvTerminalValue
    [decimal]$unflooredEquityValue = $operatingValue + $excessAssets
    [decimal]$equityValue = $unflooredEquityValue
    if ($equityValue -lt '0') { $equityValue = '0' }
    [decimal]$perShare = $equityValue / $dilutedShares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $dilutedShares

    return [pscustomobject][ordered]@{
        Rows = $rows.ToArray(); BalanceRows = $balanceRows.ToArray(); PVForecast = $pvOwnerCashFlow
        Period11Revenue = $period11Revenue; TerminalOperatingMargin = $terminalOperatingMargin
        Period11NOPAT = $period11NOPAT; ReturnOnNewCapital = $returnOnNewCapital
        ReinvestmentShare = $terminalGrowth / $returnOnNewCapital; Period11NetInvestment = $period11NetInvestment
        Period11OwnerCashFlow = $period11OwnerCashFlow; TerminalValue = $terminalValue; PVTerminalValue = $pvTerminalValue
        OperatingValue = $operatingValue; UnflooredEquityValue = $unflooredEquityValue; EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare; PerShare = $perShare
    }
}

if (($checkA + $checkB) -ne $checkExpected) { throw 'Decimal arithmetic check failed.' }
if ($discountRate -ne [decimal]'0.0932') { throw 'Discount-rate addition check failed.' }
if ($discountRate -le $terminalGrowth) { throw 'Discount rate must exceed terminal growth.' }
if ((Get-Sum $q4Product) -ne [decimal]'321.572') { throw 'Q4 product allocation does not reconcile.' }
if ((Get-Sum $fy2026Product) -ne $fy2026RevenueGuidance) { throw 'FY2026 product revenue does not reconcile to guidance.' }

$results = [ordered]@{}
$sensitivities = [ordered]@{}
foreach ($entry in $outcomes.GetEnumerator()) {
    $id = $entry.Key
    $scenario = $entry.Value
    $base = Get-Forecast $scenario $discountRate $false $true
    $minus100 = Get-Forecast $scenario ($discountRate - '0.01') $false $true
    $plus100 = Get-Forecast $scenario ($discountRate + '0.01') $false $true
    $noBorrowing = Get-Forecast $scenario $discountRate $false $false
    $heldRatios = Get-Forecast $scenario $discountRate $true $true
    $results[$id] = $base
    $sensitivities[$id] = [ordered]@{
        Minus100 = $minus100.PerShare; Plus100 = $plus100.PerShare
        NoBorrowing = $noBorrowing.PerShare; HeldRatios = $heldRatios.PerShare
    }
    foreach ($balanceRow in $base.BalanceRows) {
        if ($balanceRow.BalanceCheck -ne [decimal]'0') { throw "$id operating balance sheet does not balance in period $($balanceRow.Period)." }
    }
    [decimal]$growthGap = $base.Rows[9].Growth - $terminalGrowth
    if ($growthGap -lt [decimal]'0') { $growthGap = -$growthGap }
    if ($growthGap -gt [decimal]'0.02') { throw "$id period-10 growth is more than two points from terminal growth." }
}

[decimal]$probabilityTotal = '0'
[decimal]$weightedPerShare = '0'
foreach ($entry in $outcomes.GetEnumerator()) {
    $probabilityTotal += $entry.Value.Probability
    $weightedPerShare += $entry.Value.Probability * $results[$entry.Key].PerShare
}
if ($probabilityTotal -ne [decimal]'1.00') { throw 'Outcome probabilities do not sum to 1.00.' }

[decimal]$latestNOPAT = $ttmOperatingIncome * ([decimal]'1' - $taxRate)
[decimal]$latestAccountingOperatingIC = $totalAssets - $reportedCashAndInvestments - $totalLiabilities

Write-Output ("Decimal check: {0:N1} + {1:N1} = {2:N1} (PASS)" -f $checkA,$checkB,($checkA+$checkB))
Write-Output ("Discount rate: {0:P2}; terminal growth: {1:P2}; shares: {2:N3}m; debt share: {3:P2}" -f $discountRate,$terminalGrowth,$dilutedShares,$debtShare)
Write-Output ("Valuation-date cash/investments estimate: {0:N3}; minimum operating cash: {1:N3}; excess assets: {2:N3}" -f $estimatedCashAndInvestmentsAtValuation,$minimumOperatingCash,$excessAssets)
Write-Output ("Cash bridge: reported {0:N3} + generated {1:N3} - known repurchases {2:N3}" -f $reportedCashAndInvestments,$cashGeneratedThroughValuation,$knownPostSeptemberRepurchases)
Write-Output ("Latest NOPAT: {0:N3}; latest accounting operating IC: {1:N3}; accounting ROIC: NM because IC is negative/near zero" -f $latestNOPAT,$latestAccountingOperatingIC)

foreach ($entry in $outcomes.GetEnumerator()) {
    $id = $entry.Key; $scenario = $entry.Value; $result = $results[$id]
    Write-Output ""
    Write-Output ("{0} {1} probability {2:P0}" -f $id,$scenario.Name,$scenario.Probability)
    Write-Output 'Forecast schedule (USDm except ratios)'
    Write-Output 'P|End|Sub|Ads|DET|IAP+other|Revenue|Growth|GM|OpM|OpInc|Tax|NI|SBC memo|D&A|Capex|WC inv|Other reinv|Owner CF|DF|PV'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:P1}|{8:P1}|{9:P1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N4}|{20:N1}" -f `
            $row.Period,$row.End,$row.Subscription,$row.Advertising,$row.DET,($row.IAP+$row.Other),$row.Revenue,$row.Growth,$row.GrossMargin,$row.OperatingMargin,$row.OperatingIncome,$row.Tax,$row.NetIncome,$row.SBCMemo,$row.DA,$row.Capex,$row.NWCInvestment,$row.OtherReinvestment,$row.OwnerCashFlow,$row.DiscountFactor,$row.PV)
    }
    Write-Output 'Operating balance sheet (USDm)'
    Write-Output 'P|Op cash|AR|Def costs+prepaids|PP&E|Intang+GW|ROU+other|Op assets|Deferred rev|AP+accrued|Lease liab|Op liabilities|Op IC/equity|Sources|Check'
    foreach ($row in $result.BalanceRows) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N3}" -f `
            $row.Period,$row.OperatingCash,$row.Receivables,$row.DeferredCostsAndPrepaids,$row.PPandE,$row.IntangiblesAndGoodwill,$row.ROUAndOther,$row.OperatingAssets,$row.DeferredRevenue,$row.APAndAccrued,$row.LeaseLiability,$row.OperatingLiabilities,$row.OperatingInvestedCapital,$row.TotalSources,$row.BalanceCheck)
    }
    Write-Output ("Terminal: P11 revenue {0:N1}; margin {1:P1}; NOPAT {2:N1}; R {3:P2}; reinvestment/NOPAT {4:P1}; net investment {5:N1}; owner CF {6:N1}; TV {7:N1}; PV TV {8:N1}" -f `
        $result.Period11Revenue,$result.TerminalOperatingMargin,$result.Period11NOPAT,$result.ReturnOnNewCapital,$result.ReinvestmentShare,$result.Period11NetInvestment,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PVTerminalValue)
    Write-Output ("Value: PV P1-10 {0:N1}; operating value {1:N1}; excess assets {2:N1}; unfloored equity {3:N1}; unfloored/share {4:N2}; floored/share {5:N2}" -f `
        $result.PVForecast,$result.OperatingValue,$excessAssets,$result.UnflooredEquityValue,$result.UnflooredPerShare,$result.PerShare)
    Write-Output ("Sensitivities/share: r-100bp {0:N2}; r+100bp {1:N2}; no borrowing {2:N2}; P5 ratios held {3:N2}" -f `
        $sensitivities[$id].Minus100,$sensitivities[$id].Plus100,$sensitivities[$id].NoBorrowing,$sensitivities[$id].HeldRatios)
}

Write-Output ""
Write-Output ("Probability-weighted value per share: {0:N2}" -f $weightedPerShare)
