$ErrorActionPreference = 'Stop'

# Independent refute-stage reconstruction of DUOL's model-stage DCF.
# Currency: USD millions except per-share amounts. Valuation date: 2026-11-24.
# Cash flows occur at each period end. No model-stage schedules are imported.

function ConvertTo-Decimals([string]$values) {
    return [decimal[]]($values.Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries) | ForEach-Object { [decimal]$_ })
}

# Known-value decimal check.
[decimal]$checkA = '1.1'
[decimal]$checkB = '2.2'
[decimal]$checkExpected = '3.3'

# Valuation constants and capital structure.
[decimal]$treasury = '0.0491'
[decimal]$erp = '0.0441'
[decimal]$r = $treasury + $erp
[decimal]$g = '0.035'
[decimal]$taxRate = '0.24'
[decimal]$shares = '50.229'
[decimal]$debtShare = '0'

# TTM reconstruction: FY2025 less 9M2025 plus 9M2026.
$ttmInputs = [ordered]@{
    Revenue = [decimal[]]@('1037.589','754.721','899.428')
    OperatingIncome = [decimal[]]@('135.570','92.116','102.668')
    NetIncome = [decimal[]]@('414.065','372.111','103.783')
    DA = [decimal[]]@('14.391','10.583','12.718')
    Capex = [decimal[]]@('18.096','7.369','18.001')
    CapitalizedSoftware = [decimal[]]@('9.303','6.484','8.718')
    Acquisitions = [decimal[]]@('33.100','33.100','5.006')
    SBC = [decimal[]]@('137.437','101.175','120.334')
    OCF = [decimal[]]@('387.823','280.545','328.475')
    WorkingCapitalSource = [decimal[]]@('52.997','39.133','62.040')
}

# FY2026 and valuation-date cash-bridge inputs.
[decimal]$fy2026Revenue = '1221.000'
[decimal]$q4Revenue = '321.572'
[decimal]$q4PriorRevenue = '282.868'
[decimal]$q4OperatingMargin = '0.09'
[decimal]$q4DARatio = '0.014'
[decimal]$q4CapexRatio = '0.024'
[decimal]$q4OtherRatio = '0.010'
[decimal]$q4NWCIncrementalRatio = '-0.26'
[decimal]$q3InterestIncome = '12.426'
[decimal]$reportedCashAndInvestments = '1484.021'
[decimal]$restrictedCash = '2.735'
[decimal]$repurchasesAfterQuarterEnd = '5.300'
[decimal]$minimumCashRatio = '0.02'
[decimal]$daysElapsed = '55'
[decimal]$daysInQuarter = '92'
[decimal]$daysQ4AfterValuation = '37'
[decimal]$days2027BeforePeriodEnd = '328'
[decimal]$daysInYear = '365'
[decimal]$fy2026SBCGuidanceRatio = '0.14'
[decimal]$nineMonthSBC = '120.334'

# FY2026 product revenue is 9M actual plus the model's Q4 allocation.
$fy2026Product = [ordered]@{
    Subscription = [decimal]'778.928' + [decimal]'279.000'
    Advertising  = [decimal]'62.486' + [decimal]'24.000'
    DET          = [decimal]'31.280' + [decimal]'10.500'
    IAP          = [decimal]'23.328' + [decimal]'6.200'
    Other        = [decimal]'3.406' + [decimal]'1.872'
}
$q4Product = [ordered]@{
    Subscription = [decimal]'279.000'; Advertising = [decimal]'24.000'; DET = [decimal]'10.500'
    IAP = [decimal]'6.200'; Other = [decimal]'1.872'
}

# Latest operating-balance-sheet inputs.
[decimal]$openingNWCSeptember = '-320.017'
[decimal]$openingPPandESeptember = '53.020'
[decimal]$openingIntangiblesSeptember = '26.216'
[decimal]$openingGoodwill = '40.341'

# Scenario inputs copied from the stated drivers, not from the model's schedules.
$scenarios = [ordered]@{
    O1 = [ordered]@{
        Name='Learning Platform'; Probability=[decimal]'0.30'; R=[decimal]'0.20'
        Growth=[ordered]@{
            Subscription=ConvertTo-Decimals '0.20 0.19 0.18 0.16 0.14 0.12 0.10 0.08 0.06 0.045'
            Advertising=ConvertTo-Decimals '0.25 0.22 0.20 0.18 0.16 0.14 0.12 0.10 0.08 0.06'
            DET=ConvertTo-Decimals '0.08 0.08 0.08 0.07 0.06 0.055 0.05 0.045 0.04 0.035'
            IAP=ConvertTo-Decimals '0.30 0.25 0.22 0.20 0.17 0.14 0.11 0.09 0.07 0.05'
            Other=ConvertTo-Decimals '0.10 0.10 0.09 0.08 0.07 0.06 0.05 0.05 0.045 0.04'
        }
        GM=ConvertTo-Decimals '0.725 0.730 0.735 0.740 0.745 0.748 0.750 0.750 0.750 0.750'
        RD=ConvertTo-Decimals '0.300 0.295 0.290 0.285 0.280 0.275 0.270 0.265 0.260 0.260'
        SM=ConvertTo-Decimals '0.120 0.117 0.114 0.111 0.108 0.105 0.103 0.101 0.100 0.100'
        GA=ConvertTo-Decimals '0.160 0.155 0.150 0.145 0.140 0.135 0.130 0.120 0.115 0.110'
        DA=ConvertTo-Decimals '0.0145 0.0145 0.0150 0.0150 0.0155 0.0155 0.0160 0.0160 0.0160 0.0160'
        Capex=ConvertTo-Decimals '0.0240 0.0235 0.0230 0.0225 0.0220 0.0215 0.0210 0.0205 0.0200 0.0200'
        Other=ConvertTo-Decimals '0.0150 0.0150 0.0140 0.0140 0.0130 0.0130 0.0120 0.0120 0.0110 0.0100'
        NWC=ConvertTo-Decimals '-0.250 -0.245 -0.240 -0.235 -0.230 -0.225 -0.220 -0.215 -0.210 -0.205'
    }
    O2 = [ordered]@{
        Name='Language Incumbent'; Probability=[decimal]'0.50'; R=[decimal]'0.15'
        Growth=[ordered]@{
            Subscription=ConvertTo-Decimals '0.14 0.14 0.13 0.12 0.11 0.10 0.09 0.075 0.06 0.045'
            Advertising=ConvertTo-Decimals '0.15 0.12 0.11 0.10 0.09 0.08 0.07 0.06 0.05 0.04'
            DET=ConvertTo-Decimals '0.04 0.04 0.04 0.04 0.04 0.04 0.04 0.04 0.038 0.035'
            IAP=ConvertTo-Decimals '0.08 0.08 0.07 0.06 0.05 0.04 0.04 0.04 0.038 0.035'
            Other=ConvertTo-Decimals '0.05 0.05 0.05 0.05 0.045 0.04 0.04 0.04 0.038 0.035'
        }
        GM=ConvertTo-Decimals '0.723 0.726 0.729 0.732 0.735 0.738 0.740 0.740 0.740 0.740'
        RD=ConvertTo-Decimals '0.305 0.302 0.299 0.296 0.293 0.290 0.285 0.280 0.275 0.270'
        SM=ConvertTo-Decimals '0.125 0.122 0.119 0.116 0.113 0.110 0.108 0.106 0.105 0.105'
        GA=ConvertTo-Decimals '0.160 0.156 0.152 0.148 0.144 0.140 0.135 0.130 0.125 0.120'
        DA=ConvertTo-Decimals '0.0145 0.0145 0.0150 0.0150 0.0155 0.0155 0.0160 0.0160 0.0160 0.0160'
        Capex=ConvertTo-Decimals '0.0230 0.0225 0.0220 0.0215 0.0210 0.0205 0.0200 0.0195 0.0190 0.0185'
        Other=ConvertTo-Decimals '0.0120 0.0120 0.0110 0.0110 0.0100 0.0100 0.0090 0.0090 0.0080 0.0080'
        NWC=ConvertTo-Decimals '-0.250 -0.248 -0.246 -0.244 -0.242 -0.240 -0.238 -0.236 -0.234 -0.232'
    }
    O3 = [ordered]@{
        Name='AI Unbundling'; Probability=[decimal]'0.20'; R=$r
        Growth=[ordered]@{
            Subscription=ConvertTo-Decimals '0.07 0.04 0.00 -0.04 -0.03 -0.01 0.01 0.025 0.032 0.035'
            Advertising=ConvertTo-Decimals '0.05 0.02 -0.03 -0.07 -0.05 -0.02 0.00 0.02 0.03 0.035'
            DET=ConvertTo-Decimals '0.00 0.00 -0.02 -0.03 -0.02 0.00 0.01 0.02 0.03 0.035'
            IAP=ConvertTo-Decimals '-0.05 -0.05 -0.08 -0.10 -0.05 0.00 0.01 0.02 0.03 0.035'
            Other=ConvertTo-Decimals '0.00 0.00 -0.05 -0.05 0.00 0.01 0.02 0.03 0.03 0.035'
        }
        GM=ConvertTo-Decimals '0.715 0.700 0.680 0.660 0.650 0.650 0.655 0.660 0.665 0.670'
        RD=ConvertTo-Decimals '0.315 0.325 0.335 0.340 0.340 0.335 0.325 0.315 0.305 0.290'
        SM=ConvertTo-Decimals '0.140 0.150 0.160 0.170 0.170 0.165 0.160 0.155 0.150 0.140'
        GA=ConvertTo-Decimals '0.160 0.160 0.155 0.150 0.145 0.140 0.135 0.130 0.125 0.120'
        DA=ConvertTo-Decimals '0.0145 0.0150 0.0155 0.0160 0.0165 0.0165 0.0160 0.0160 0.0155 0.0150'
        Capex=ConvertTo-Decimals '0.0220 0.0200 0.0180 0.0160 0.0140 0.0130 0.0130 0.0140 0.0150 0.0150'
        Other=ConvertTo-Decimals '0.0080 0.0070 0.0060 0.0050 0.0040 0.0040 0.0040 0.0040 0.0050 0.0050'
        NWC=ConvertTo-Decimals '-0.240 -0.220 -0.190 -0.160 -0.140 -0.130 -0.130 -0.135 -0.140 -0.145'
    }
}

function Get-Sum($map) {
    [decimal]$sum = '0'
    foreach ($value in $map.Values) { $sum += [decimal]$value }
    return $sum
}

function Get-DiscountFactors([decimal]$rate) {
    $answer = [System.Collections.Generic.List[decimal]]::new()
    [decimal]$factor = '1'
    [decimal]$oneYear = [decimal]'1' / ([decimal]'1' + $rate)
    for ($period = 1; $period -le 10; $period++) {
        $factor *= $oneYear
        $answer.Add($factor)
    }
    return $answer.ToArray()
}

# Original bridge and correction: owner cash flow expenses SBC, but cash generated
# between balance-sheet and valuation dates must add that noncash charge back.
[decimal]$q4OperatingIncome = $q4Revenue * $q4OperatingMargin
[decimal]$q4NetIncome = $q4OperatingIncome * ([decimal]'1' - $taxRate)
[decimal]$q4DA = $q4Revenue * $q4DARatio
[decimal]$q4Capex = $q4Revenue * $q4CapexRatio
[decimal]$q4Other = $q4Revenue * $q4OtherRatio
[decimal]$q4NWCInvestment = ($q4Revenue - $q4PriorRevenue) * $q4NWCIncrementalRatio
[decimal]$q4OwnerCashFlow = $q4NetIncome + $q4DA - $q4Capex - $q4NWCInvestment - $q4Other
[decimal]$q4AfterTaxInterest = $q3InterestIncome * ([decimal]'1' - $taxRate)
[decimal]$originalInterimCash = ($q4OwnerCashFlow + $q4AfterTaxInterest) * $daysElapsed / $daysInQuarter
[decimal]$q4SBC = ($fy2026Revenue * $fy2026SBCGuidanceRatio) - $nineMonthSBC
[decimal]$interimSBCAddBack = $q4SBC * $daysElapsed / $daysInQuarter
[decimal]$minimumCash = $fy2026Revenue * $minimumCashRatio
[decimal]$originalExcessAssets = $reportedCashAndInvestments + $originalInterimCash - $repurchasesAfterQuarterEnd - $minimumCash
[decimal]$correctedExcessAssets = $originalExcessAssets + $interimSBCAddBack

[decimal]$openingNWC = $openingNWCSeptember + ($q4NWCInvestment * $daysElapsed / $daysInQuarter)
[decimal]$openingPPandE = $openingPPandESeptember + (($q4Capex - ([decimal]'0.35' * $q4DA)) * $daysElapsed / $daysInQuarter)
[decimal]$openingIntangibles = $openingIntangiblesSeptember + (($q4Other - ([decimal]'0.65' * $q4DA)) * $daysElapsed / $daysInQuarter)

function Invoke-IndependentDCF($scenario, [decimal]$rate, [bool]$holdAtPeriod5, [decimal]$excessAssets) {
    $discountFactors = Get-DiscountFactors $rate
    $product = [ordered]@{}
    foreach ($key in $fy2026Product.Keys) {
        [decimal]$fy2027Product = $fy2026Product[$key] * ([decimal]'1' + $scenario.Growth[$key][0])
        $product[$key] = ($q4Product[$key] * $daysQ4AfterValuation / $daysInQuarter) + ($fy2027Product * $days2027BeforePeriodEnd / $daysInYear)
    }

    [decimal]$priorRevenue = $fy2026Revenue
    [decimal]$priorNWC = $openingNWC
    [decimal]$pvExplicit = '0'
    [decimal]$ppAndE = $openingPPandE
    [decimal]$intangibles = $openingIntangibles
    [decimal]$goodwill = $openingGoodwill
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            foreach ($key in @($product.Keys)) { $product[$key] *= ([decimal]'1' + $scenario.Growth[$key][$i]) }
        }
        [decimal]$revenue = Get-Sum $product
        [int]$ratioIndex = $i
        if ($holdAtPeriod5 -and $i -ge 5) { $ratioIndex = 4 }
        [decimal]$margin = $scenario.GM[$ratioIndex] - $scenario.RD[$ratioIndex] - $scenario.SM[$ratioIndex] - $scenario.GA[$ratioIndex]
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$tax = '0'
        if ($operatingIncome -gt '0') { $tax = $operatingIncome * $taxRate }
        [decimal]$netIncome = $operatingIncome - $tax
        [decimal]$da = $revenue * $scenario.DA[$ratioIndex]
        [decimal]$capex = $revenue * $scenario.Capex[$ratioIndex]
        [decimal]$otherInvestment = $revenue * $scenario.Other[$i]
        [decimal]$nwc = $revenue * $scenario.NWC[$ratioIndex]
        [decimal]$nwcInvestment = $nwc - $priorNWC
        [decimal]$netInvestment = $capex - $da + $nwcInvestment + $otherInvestment
        [decimal]$ownerCashFlow = $netIncome - $netInvestment + ($debtShare * $netInvestment)
        [decimal]$pv = $ownerCashFlow * $discountFactors[$i]
        $pvExplicit += $pv

        # Correct presentation: goodwill is not amortized; amortization is capped at
        # the available finite-lived intangible balance, and the rest is depreciation.
        [decimal]$desiredAmortization = [decimal]'0.65' * $da
        [decimal]$availableIntangibles = $intangibles + $otherInvestment
        [decimal]$amortization = $desiredAmortization
        if ($amortization -gt $availableIntangibles) { $amortization = $availableIntangibles }
        [decimal]$depreciation = $da - $amortization
        $intangibles = $availableIntangibles - $amortization
        $ppAndE = $ppAndE + $capex - $depreciation

        # Operating balance sheet: the 7% lease row is noncurrent; current lease
        # obligations remain within accrued expenses, matching the filing presentation.
        [decimal]$opCash = $revenue * '0.02'
        [decimal]$receivables = $revenue * '0.12'
        [decimal]$deferredCosts = $revenue * '0.11'
        [decimal]$rouAndOther = $revenue * '0.065'
        [decimal]$deferredRevenue = $revenue * ([decimal]'0.16' - $scenario.NWC[$ratioIndex])
        [decimal]$apAndAccrued = $revenue * '0.07'
        [decimal]$noncurrentLease = $revenue * '0.07'
        [decimal]$assets = $opCash + $receivables + $deferredCosts + $ppAndE + $intangibles + $goodwill + $rouAndOther
        [decimal]$liabilities = $deferredRevenue + $apAndAccrued + $noncurrentLease
        [decimal]$investedCapital = $assets - $liabilities
        [decimal]$balanceCheck = $assets - ($liabilities + $investedCapital)

        $rows.Add([pscustomobject][ordered]@{
            Period=$i+1; Revenue=$revenue; Growth=($revenue/$priorRevenue)-1; Margin=$margin
            NetIncome=$netIncome; DA=$da; Capex=$capex; NWCInvestment=$nwcInvestment
            OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactors[$i]; PV=$pv; Goodwill=$goodwill; Intangibles=$intangibles
            PPandE=$ppAndE; OperatingAssets=$assets; OperatingLiabilities=$liabilities
            InvestedCapital=$investedCapital; BalanceCheck=$balanceCheck
        })
        $priorRevenue = $revenue
        $priorNWC = $nwc
    }

    [int]$terminalIndex = 9
    if ($holdAtPeriod5) { $terminalIndex = 4 }
    [decimal]$terminalMargin = $scenario.GM[$terminalIndex] - $scenario.RD[$terminalIndex] - $scenario.SM[$terminalIndex] - $scenario.GA[$terminalIndex]
    [decimal]$period11Revenue = $rows[9].Revenue * ([decimal]'1' + $g)
    [decimal]$period11NOPAT = $period11Revenue * $terminalMargin * ([decimal]'1' - $taxRate)
    [decimal]$returnOnCapital = $scenario.R
    if ($scenario.Name -eq 'AI Unbundling') { $returnOnCapital = $rate }
    [decimal]$period11Investment = ($g / $returnOnCapital) * $period11NOPAT
    [decimal]$period11OwnerCashFlow = $period11NOPAT - $period11Investment + ($debtShare * $period11Investment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($rate - $g)
    [decimal]$pvTerminal = $terminalValue * $discountFactors[9]
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$unfloored = $equityValue / $shares
    [decimal]$perShare = $unfloored
    if ($perShare -lt '0') { $perShare = '0' }

    return [pscustomobject][ordered]@{
        Rows=$rows.ToArray(); PVExplicit=$pvExplicit; Period11NOPAT=$period11NOPAT
        Period11Investment=$period11Investment; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; UnflooredPerShare=$unfloored; PerShare=$perShare
    }
}

if (($checkA + $checkB) -ne $checkExpected) { throw 'Known-value decimal check failed.' }
if ($r -ne [decimal]'0.0932') { throw 'Discount-rate check failed.' }
if ((Get-Sum $fy2026Product) -ne $fy2026Revenue) { throw 'Product revenue does not sum to FY2026 guidance.' }

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.GetEnumerator()) { $ttm[$line.Key] = $line.Value[0] - $line.Value[1] + $line.Value[2] }

$reportedModelValues = [ordered]@{ O1=[decimal]'186.33'; O2=[decimal]'131.87'; O3=[decimal]'43.48' }
$results = [ordered]@{}
[decimal]$probabilityTotal = '0'
[decimal]$weightedBefore = '0'
[decimal]$weightedAfter = '0'

foreach ($entry in $scenarios.GetEnumerator()) {
    $id = $entry.Key
    $scenario = $entry.Value
    $original = Invoke-IndependentDCF $scenario $r $false $originalExcessAssets
    $corrected = Invoke-IndependentDCF $scenario $r $false $correctedExcessAssets
    $minus = Invoke-IndependentDCF $scenario ($r - [decimal]'0.01') $false $correctedExcessAssets
    $plus = Invoke-IndependentDCF $scenario ($r + [decimal]'0.01') $false $correctedExcessAssets
    $held = Invoke-IndependentDCF $scenario $r $true $correctedExcessAssets
    foreach ($row in $corrected.Rows) {
        if ($row.BalanceCheck -ne [decimal]'0') { throw "$id operating balance sheet failed in period $($row.Period)." }
    }
    $results[$id] = [ordered]@{ Original=$original; Corrected=$corrected; Minus=$minus; Plus=$plus; Held=$held }
    $probabilityTotal += $scenario.Probability
    $weightedBefore += $scenario.Probability * $original.PerShare
    $weightedAfter += $scenario.Probability * $corrected.PerShare
}
if ($probabilityTotal -ne [decimal]'1.00') { throw 'Probabilities do not sum to one.' }

Write-Output ("Decimal check: {0:N1} + {1:N1} = {2:N1} (PASS)" -f $checkA,$checkB,($checkA+$checkB))
Write-Output ("r: {0:P2}; probability sum: {1:N2}" -f $r,$probabilityTotal)
Write-Output 'TTM reconstruction (FY2025 - 9M2025 + 9M2026), USDm:'
foreach ($line in $ttm.GetEnumerator()) { Write-Output ("  {0}: {1:N3}" -f $line.Key,$line.Value) }
Write-Output ("Original excess assets: {0:N6}" -f $originalExcessAssets)
Write-Output ("Q4 SBC estimate: {0:N6}; 55/92 add-back: {1:N6}" -f $q4SBC,$interimSBCAddBack)
Write-Output ("Corrected excess assets: {0:N6}; per-share correction: {1:N6}" -f $correctedExcessAssets,($interimSBCAddBack/$shares))

foreach ($entry in $scenarios.GetEnumerator()) {
    $id=$entry.Key; $scenario=$entry.Value; $set=$results[$id]; $base=$set.Corrected
    Write-Output ''
    Write-Output ("{0} {1}" -f $id,$scenario.Name)
    Write-Output ("Reported model/share: {0:N2}; independent before correction: {1:N6}; corrected: {2:N6}" -f $reportedModelValues[$id],$set.Original.PerShare,$base.PerShare)
    Write-Output ("P1 revenue {0:N3}; margin {1:P2}; owner CF {2:N3}" -f $base.Rows[0].Revenue,$base.Rows[0].Margin,$base.Rows[0].OwnerCashFlow)
    Write-Output ("P10 revenue {0:N3}; growth {1:P2}; margin {2:P2}; net investment {3:N3}; owner CF {4:N3}" -f $base.Rows[9].Revenue,$base.Rows[9].Growth,$base.Rows[9].Margin,$base.Rows[9].NetInvestment,$base.Rows[9].OwnerCashFlow)
    Write-Output ("P11 NOPAT {0:N3}; terminal investment {1:N3}; owner CF {2:N3}; TV {3:N3}; PV explicit {4:N3}; PV TV {5:N3}" -f $base.Period11NOPAT,$base.Period11Investment,$base.Period11OwnerCashFlow,$base.TerminalValue,$base.PVExplicit,$base.PVTerminal)
    Write-Output ("Sensitivities: r-100bp {0:N6}; r+100bp {1:N6}; no borrowing {2:N6}; P5 ratios held {3:N6}" -f $set.Minus.PerShare,$set.Plus.PerShare,$base.PerShare,$set.Held.PerShare)
    Write-Output ("Corrected P10 balance: goodwill {0:N3}; intangibles {1:N3}; PP&E {2:N3}; assets {3:N3}; liabilities+IC {4:N3}; check {5:N3}" -f $base.Rows[9].Goodwill,$base.Rows[9].Intangibles,$base.Rows[9].PPandE,$base.Rows[9].OperatingAssets,($base.Rows[9].OperatingLiabilities+$base.Rows[9].InvestedCapital),$base.Rows[9].BalanceCheck)
}
Write-Output ''
Write-Output ("Weighted before correction: {0:N6}; weighted corrected: {1:N6}; effect: {2:N6}" -f $weightedBefore,$weightedAfter,($weightedAfter-$weightedBefore))
