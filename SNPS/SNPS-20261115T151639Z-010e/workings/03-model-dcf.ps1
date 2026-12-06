$ErrorActionPreference = 'Stop'

# SNPS model-stage DCF. USD millions except per-share data and rates.
# Every arithmetic input is stated here so later stages can change and rerun it.

# Control calculation required by the analytical policy.
$control = [decimal]0.1 + [decimal]0.2
if ($control -ne [decimal]0.3) { throw 'Decimal arithmetic control failed.' }

# Common valuation inputs.
$valuationDate = [datetime]'2026-11-15'
$treasury10y = [decimal]0.0515       # Treasury Daily Par Yield Curve, 2026-11-13
$impliedErp = [decimal]0.0441        # Damodaran monthly implied ERP, 2026-11-01
$r = $treasury10y + $impliedErp
$shares = [decimal]190.684646

# Excess assets: July 31 reported excess cash, plus cash generated after the
# balance-sheet date through the valuation date, less the October ASR payment.
$reportedExcessAssets = [decimal]2107.669
$nineMonthCfo = [decimal]2298.603
$nineMonthCapex = [decimal]156.089
$fy26FcfGuide = [decimal]2600
$q4FcfDerived = $fy26FcfGuide - ($nineMonthCfo - $nineMonthCapex)
$fy27FcfGuide = [decimal]3100
$novemberFcfAccrual = $fy27FcfGuide * [decimal]15 / [decimal]365
$octoberAsrPayment = [decimal]1000
$excessAssets = $reportedExcessAssets + $q4FcfDerived + $novemberFcfAccrual - $octoberAsrPayment

# July 31, 2026 operating balance sheet. Cash/investments, debt, restricted
# cash and deferred tax assets are excluded from operating assets; debt is
# separately modeled. Deferred revenue and leases are operating liabilities.
$operatingAssets = [decimal]1318.747 + [decimal]479.129 + [decimal]1238.791 +
    [decimal]749.598 + [decimal]694.603 + [decimal]26834.774 +
    [decimal]11458.656 + [decimal]1248.781
$operatingLiabilities = [decimal]1480.598 + [decimal]137.837 +
    [decimal]2331.173 + [decimal]666.592 + [decimal]383.936 + [decimal]1537.388
$openingInvestedCapital = $operatingAssets - $operatingLiabilities
$openingDebt = [decimal]10037.360
$L = $openingDebt / $openingInvestedCapital

# The effective-rate weighted average of the $10bn senior-note tranches is
# 5.2203%; modeled interest begins at 5.30% to include other debt/hedge-cost
# amortization and reaches a sustainable 5.60% as maturities refinance.
$effectiveNoteRate = (
    [decimal]1000 * [decimal]0.0484 + [decimal]1000 * [decimal]0.0485 +
    [decimal]2000 * [decimal]0.0498 + [decimal]1500 * [decimal]0.0515 +
    [decimal]2400 * [decimal]0.0527 + [decimal]2100 * [decimal]0.0580
) / [decimal]10000
$debtRates = [decimal[]]@(
    0.0530, 0.0540, 0.0550, 0.0560, 0.0560,
    0.0560, 0.0560, 0.0560, 0.0560, 0.0560
)

# Period 1 begins 15 days into FY2027. Each forecast period is the remaining
# 350 days of that fiscal year plus 15 days of the following fiscal year.
$daysCurrentFiscal = [decimal]350
$daysNextFiscal = [decimal]15
$daysYear = [decimal]365
$fy26RevenueGuideMid = [decimal]9715

# Period-1 comparison anchors from the Q3 10-Q and FY2027 guidance.
$q3RevenueAnnualized = [decimal]2476.822 * [decimal]4
$q3NormalizedOperatingMargin = (
    [decimal]357.491 + [decimal]2.164 + [decimal]22.850
) / [decimal]2476.822
$q3CapexAnnualized = ([decimal]156.089 - [decimal]89.518) * [decimal]4
$q3DaQuarter = [decimal]1362.021 - [decimal]907.177
$q3DaAnnualized = $q3DaQuarter * [decimal]4
$q3TaxRate = [decimal]0.202
$fy27RevenueGuideMid = [decimal]11150
$fy27ReportedOperatingMargin = [decimal]0.207
$fy27RestructuringMargin = [decimal]0.007
$fy27NormalizedOperatingMargin = $fy27ReportedOperatingMargin + $fy27RestructuringMargin
$fy27AcquiredAmortizationMid = [decimal]1545
$q3AcquiredAmortization = [decimal]402.426
$fy27Da = $fy27AcquiredAmortizationMid +
    ($q3DaQuarter - $q3AcquiredAmortization) * [decimal]4
$fy27CapexGuide = [decimal]500
$fy27TaxGuide = [decimal]0.18

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$EdaStart,
        [decimal]$SaStart,
        [decimal]$IpStart,
        [decimal]$OtherStart,
        [decimal[]]$EdaGrowth,
        [decimal[]]$SaGrowth,
        [decimal[]]$IpGrowth,
        [decimal[]]$OtherGrowth,
        [decimal[]]$Margins,
        [decimal[]]$DaRatios,
        [decimal[]]$CapexRatios,
        [decimal]$Period1Capex,
        [decimal[]]$TaxRates,
        [decimal]$WcIntensity,
        [decimal]$OtherReinvestmentRatio,
        [decimal]$TerminalGrowth,
        [string]$Mechanism,
        [string]$TerminalMoat
    )
    [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability
        EdaStart = $EdaStart; SaStart = $SaStart; IpStart = $IpStart; OtherStart = $OtherStart
        EdaGrowth = $EdaGrowth; SaGrowth = $SaGrowth; IpGrowth = $IpGrowth; OtherGrowth = $OtherGrowth
        Margins = $Margins; DaRatios = $DaRatios; CapexRatios = $CapexRatios
        Period1Capex = $Period1Capex; TaxRates = $TaxRates
        WcIntensity = $WcIntensity; OtherReinvestmentRatio = $OtherReinvestmentRatio
        TerminalGrowth = $TerminalGrowth; Mechanism = $Mechanism; TerminalMoat = $TerminalMoat
    }
}

$commonTax = [decimal[]]@(0.18,0.185,0.19,0.195,0.20,0.20,0.20,0.20,0.20,0.20)
$otherGrowth = [decimal[]]@(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03)

$outcomes = @(
    New-Outcome -Id 'O1' -Name 'Converged platform' -Probability ([decimal]0.20) `
        -EdaStart ([decimal]5720) -SaStart ([decimal]3200) -IpStart ([decimal]2180) -OtherStart ([decimal]100) `
        -EdaGrowth ([decimal[]]@(0.14,0.14,0.13,0.11,0.09,0.075,0.06,0.05,0.04,0.035)) `
        -SaGrowth ([decimal[]]@(0.12,0.12,0.11,0.10,0.08,0.07,0.055,0.045,0.038,0.035)) `
        -IpGrowth ([decimal[]]@(0.18,0.18,0.17,0.15,0.12,0.10,0.08,0.06,0.045,0.035)) `
        -OtherGrowth $otherGrowth `
        -Margins ([decimal[]]@(0.220,0.245,0.270,0.290,0.305,0.315,0.320,0.322,0.320,0.320)) `
        -DaRatios ([decimal[]]@(0.1575,0.130,0.112,0.095,0.080,0.065,0.052,0.043,0.035,0.030)) `
        -CapexRatios ([decimal[]]@(0,0.045,0.043,0.041,0.039,0.038,0.037,0.036,0.035,0.035)) `
        -Period1Capex ([decimal]505) -TaxRates $commonTax -WcIntensity ([decimal]0.10) `
        -OtherReinvestmentRatio ([decimal]0.005) -TerminalGrowth ([decimal]0.035) `
        -Mechanism 'Paid integrated EDA/simulation layer; broad cross-sell and consumption monetization.' `
        -TerminalMoat 'Design Automation switching costs and efficient-scale advanced-node validation; whole-company protected IP.'

    New-Outcome -Id 'O2' -Name 'IP royalty engine' -Probability ([decimal]0.18) `
        -EdaStart ([decimal]5680) -SaStart ([decimal]3200) -IpStart ([decimal]2170) -OtherStart ([decimal]100) `
        -EdaGrowth ([decimal[]]@(0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.032)) `
        -SaGrowth ([decimal[]]@(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.032,0.032)) `
        -IpGrowth ([decimal[]]@(0.18,0.18,0.17,0.15,0.12,0.10,0.08,0.06,0.04,0.032)) `
        -OtherGrowth $otherGrowth `
        -Margins ([decimal[]]@(0.216,0.235,0.255,0.270,0.282,0.290,0.296,0.300,0.300,0.300)) `
        -DaRatios ([decimal[]]@(0.1575,0.130,0.112,0.095,0.080,0.065,0.052,0.043,0.035,0.030)) `
        -CapexRatios ([decimal[]]@(0,0.043,0.041,0.039,0.037,0.035,0.034,0.033,0.033,0.033)) `
        -Period1Capex ([decimal]500) -TaxRates $commonTax -WcIntensity ([decimal]0.12) `
        -OtherReinvestmentRatio ([decimal]0.005) -TerminalGrowth ([decimal]0.032) `
        -Mechanism 'Application-optimized IP repeats beyond Amazon and adds later production royalties.' `
        -TerminalMoat 'Whole-company protected IP; no Design IP switching-cost moat is assumed.'

    New-Outcome -Id 'O3' -Name 'Durable franchise' -Probability ([decimal]0.37) `
        -EdaStart ([decimal]5680) -SaStart ([decimal]3170) -IpStart ([decimal]2150) -OtherStart ([decimal]100) `
        -EdaGrowth ([decimal[]]@(0.09,0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03)) `
        -SaGrowth ([decimal[]]@(0.08,0.07,0.07,0.06,0.05,0.045,0.04,0.035,0.03,0.03)) `
        -IpGrowth ([decimal[]]@(0.10,0.09,0.08,0.08,0.07,0.06,0.05,0.04,0.032,0.03)) `
        -OtherGrowth $otherGrowth `
        -Margins ([decimal[]]@(0.214,0.225,0.240,0.250,0.258,0.263,0.265,0.265,0.263,0.260)) `
        -DaRatios ([decimal[]]@(0.1575,0.130,0.112,0.095,0.080,0.065,0.052,0.043,0.035,0.030)) `
        -CapexRatios ([decimal[]]@(0,0.040,0.038,0.036,0.034,0.032,0.031,0.030,0.030,0.030)) `
        -Period1Capex ([decimal]500) -TaxRates $commonTax -WcIntensity ([decimal]0.12) `
        -OtherReinvestmentRatio ([decimal]0.005) -TerminalGrowth ([decimal]0.030) `
        -Mechanism 'Core EDA qualification and renewals persist; Ansys is adequate, not transformative.' `
        -TerminalMoat 'Design Automation switching costs and efficient-scale advanced-node validation; whole-company protected IP.'

    New-Outcome -Id 'O4' -Name 'Integration overreach' -Probability ([decimal]0.17) `
        -EdaStart ([decimal]5600) -SaStart ([decimal]3050) -IpStart ([decimal]2050) -OtherStart ([decimal]100) `
        -EdaGrowth ([decimal[]]@(0.06,0.06,0.05,0.05,0.045,0.04,0.035,0.03,0.028,0.025)) `
        -SaGrowth ([decimal[]]@(0.01,0.02,0.02,0.03,0.03,0.03,0.028,0.025,0.025,0.025)) `
        -IpGrowth ([decimal[]]@(0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.025,0.025,0.025)) `
        -OtherGrowth $otherGrowth `
        -Margins ([decimal[]]@(0.170,0.170,0.180,0.185,0.190,0.192,0.192,0.190,0.190,0.190)) `
        -DaRatios ([decimal[]]@(0.1575,0.130,0.110,0.090,0.070,0.055,0.045,0.037,0.030,0.025)) `
        -CapexRatios ([decimal[]]@(0,0.038,0.035,0.032,0.030,0.029,0.028,0.028,0.028,0.028)) `
        -Period1Capex ([decimal]500) -TaxRates $commonTax -WcIntensity ([decimal]0.10) `
        -OtherReinvestmentRatio ([decimal]0.005) -TerminalGrowth ([decimal]0.025) `
        -Mechanism 'Core EDA survives, but Ansys cross-sell and acquired returns disappoint.' `
        -TerminalMoat 'Only the surviving Design Automation switching-cost and efficient-scale moats carry terminal excess returns.'

    New-Outcome -Id 'O5' -Name 'Toolchain commoditization' -Probability ([decimal]0.08) `
        -EdaStart ([decimal]5450) -SaStart ([decimal]2980) -IpStart ([decimal]1920) -OtherStart ([decimal]100) `
        -EdaGrowth ([decimal[]]@(-0.02,-0.01,0.00,0.01,0.015,0.02,0.02,0.02,0.02,0.02)) `
        -SaGrowth ([decimal[]]@(0.04,0.04,0.03,0.03,0.025,0.025,0.02,0.02,0.02,0.02)) `
        -IpGrowth ([decimal[]]@(0.00,0.00,0.01,0.01,0.015,0.02,0.02,0.02,0.02,0.02)) `
        -OtherGrowth ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
        -Margins ([decimal[]]@(0.120,0.110,0.100,0.090,0.090,0.095,0.100,0.100,0.100,0.100)) `
        -DaRatios ([decimal[]]@(0.1575,0.130,0.100,0.075,0.055,0.040,0.030,0.025,0.022,0.020)) `
        -CapexRatios ([decimal[]]@(0,0.030,0.027,0.025,0.023,0.022,0.022,0.023,0.025,0.030)) `
        -Period1Capex ([decimal]400) `
        -TaxRates ([decimal[]]@(0.15,0.15,0.16,0.17,0.18,0.18,0.18,0.18,0.18,0.18)) `
        -WcIntensity ([decimal]0.10) -OtherReinvestmentRatio ([decimal]0.010) `
        -TerminalGrowth ([decimal]0.020) `
        -Mechanism 'Agents, open tools and rival stacks erode commercial EDA price/consumption.' `
        -TerminalMoat 'No excess-return moat is assumed; terminal reinvestment is set to drive return on new capital near/below r.'
)

function Get-FiscalSeries {
    param([decimal]$Start, [decimal[]]$Growth)
    $values = [System.Collections.Generic.List[decimal]]::new()
    $values.Add($Start)
    foreach ($g in $Growth) { $values.Add($values[$values.Count - 1] * ([decimal]1 + $g)) }
    return $values.ToArray()
}

function Get-PeriodSeries {
    param([decimal[]]$Fiscal)
    $values = [System.Collections.Generic.List[decimal]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $values.Add(($Fiscal[$i] * $daysCurrentFiscal + $Fiscal[$i + 1] * $daysNextFiscal) / $daysYear)
    }
    return $values.ToArray()
}

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Periods)
    $factor = [decimal]1
    for ($i = 1; $i -le $Periods; $i++) { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

function Build-Model {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate,
        [bool]$ZeroNetBorrowing = $false,
        [bool]$HoldPreFade = $false
    )

    $eda = Get-PeriodSeries (Get-FiscalSeries $Outcome.EdaStart $Outcome.EdaGrowth)
    $sa = Get-PeriodSeries (Get-FiscalSeries $Outcome.SaStart $Outcome.SaGrowth)
    $ip = Get-PeriodSeries (Get-FiscalSeries $Outcome.IpStart $Outcome.IpGrowth)
    $otherDa = Get-PeriodSeries (Get-FiscalSeries $Outcome.OtherStart $Outcome.OtherGrowth)

    $margins = [decimal[]]$Outcome.Margins.Clone()
    $capexRatios = [decimal[]]$Outcome.CapexRatios.Clone()
    if ($HoldPreFade) {
        # Year 5 is the last high-growth/pre-fade year. Hold its segment growth,
        # normalized margin and capex ratio through years 6-10. D&A continues
        # its disclosed-acquired-amortization fade; terminal g remains unchanged.
        foreach ($series in @($eda,$sa,$ip,$otherDa)) {
            $heldGrowth = $series[4] / $series[3] - [decimal]1
            for ($i = 5; $i -lt 10; $i++) { $series[$i] = $series[$i - 1] * ([decimal]1 + $heldGrowth) }
        }
        for ($i = 5; $i -lt 10; $i++) {
            $margins[$i] = $margins[4]
            $capexRatios[$i] = $capexRatios[4]
        }
    }

    $rows = [System.Collections.Generic.List[object]]::new()
    $openingIc = $openingInvestedCapital
    $debt = $openingDebt
    $priorRevenue = $fy26RevenueGuideMid
    $sumPv = [decimal]0
    $df = [decimal]1

    for ($i = 0; $i -lt 10; $i++) {
        $revenue = $eda[$i] + $sa[$i] + $ip[$i] + $otherDa[$i]
        $designAutomation = $eda[$i] + $sa[$i] + $otherDa[$i]
        $margin = $margins[$i]
        $operatingIncome = $revenue * $margin
        $interest = $debt * $debtRates[$i]
        $pretax = $operatingIncome - $interest
        $tax = $pretax * $Outcome.TaxRates[$i]
        $netIncome = $pretax - $tax
        $da = if ($i -eq 0) { $fy27Da } else { $revenue * $Outcome.DaRatios[$i] }
        $capex = if ($i -eq 0) { $Outcome.Period1Capex } else { $revenue * $capexRatios[$i] }
        $wcInvestment = ($revenue - $priorRevenue) * $Outcome.WcIntensity
        $otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $closingIc = $openingIc + $netInvestment
        $closingDebt = $debt + $netBorrowing
        $df = $df * ([decimal]1 + $DiscountRate)
        $pv = $ownerCash / $df
        $sumPv += $pv
        $rows.Add([pscustomobject]@{
            Period = $i + 1; EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            EdaRevenue = $eda[$i]; SaRevenue = $sa[$i]; OtherDaRevenue = $otherDa[$i]
            DesignAutomationRevenue = $designAutomation; IpRevenue = $ip[$i]; Revenue = $revenue
            Margin = $margin; OperatingIncome = $operatingIncome; OpeningDebt = $debt
            Interest = $interest; PretaxIncome = $pretax; TaxRate = $Outcome.TaxRates[$i]
            Tax = $tax; NetIncome = $netIncome; DA = $da; Capex = $capex
            WcInvestment = $wcInvestment; OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCash = $ownerCash
            OpeningIc = $openingIc; ClosingIc = $closingIc; ClosingDebt = $closingDebt
            DiscountFactor = $df; Pv = $pv
        })
        $priorRevenue = $revenue
        $openingIc = $closingIc
        $debt = $closingDebt
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
    $terminalMargin = if ($HoldPreFade) { $margins[4] } else { $margins[9] }
    $terminalOperatingIncome = $terminalRevenue * $terminalMargin
    $terminalInterest = $last.ClosingDebt * $debtRates[9]
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = $terminalPretax * $Outcome.TaxRates[9]
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $Outcome.DaRatios[9]
    $terminalCapexRatio = if ($HoldPreFade) { $capexRatios[4] } else { $capexRatios[9] }
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalWc = ($terminalRevenue - $last.Revenue) * $Outcome.WcIntensity
    $terminalOther = $terminalRevenue * $Outcome.OtherReinvestmentRatio
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $L * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquity = $sumPv + $pvTerminal + $excessAssets
    $equity = if ($unflooredEquity -lt [decimal]0) { [decimal]0 } else { $unflooredEquity }
    $perShare = $equity / $shares
    $nopat10 = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
    $terminalNopat = $terminalOperatingIncome * ([decimal]1 - $Outcome.TaxRates[9])
    $reinvestmentRate = if ($terminalNopat -eq 0) { [decimal]0 } else { $terminalNetInvestment / $terminalNopat }
    $ronicGrowth = if ($reinvestmentRate -eq 0) { [decimal]0 } else { $Outcome.TerminalGrowth / $reinvestmentRate }
    $ronicBs = if ($terminalNetInvestment -eq 0) { [decimal]0 } else { ($terminalNopat - $nopat10) / $terminalNetInvestment }

    [pscustomobject]@{
        Outcome = $Outcome; Rows = $rows.ToArray(); ExplicitPv = $sumPv
        TerminalRevenue = $terminalRevenue; TerminalMargin = $terminalMargin
        TerminalOperatingIncome = $terminalOperatingIncome; TerminalInterest = $terminalInterest
        TerminalTaxRate = $Outcome.TaxRates[9]; TerminalNetIncome = $terminalNetIncome
        TerminalDa = $terminalDa; TerminalCapex = $terminalCapex; TerminalWc = $terminalWc
        TerminalOther = $terminalOther; TerminalNetInvestment = $terminalNetInvestment
        TerminalNetBorrowing = $terminalNetBorrowing; TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue; PvTerminal = $pvTerminal
        UnflooredEquity = $unflooredEquity; Equity = $equity; PerShare = $perShare
        ReinvestmentRate = $reinvestmentRate; RonicGrowth = $ronicGrowth; RonicBs = $ronicBs
        TerminalClosingIc = $last.ClosingIc + $terminalNetInvestment
        TerminalClosingDebt = $last.ClosingDebt + $terminalNetBorrowing
    }
}

function N2([decimal]$x) { return $x.ToString('0.00') }
function N3([decimal]$x) { return $x.ToString('0.000') }
function P1([decimal]$x) { return ($x * [decimal]100).ToString('0.0') + '%' }

$results = [System.Collections.Generic.List[object]]::new()
foreach ($o in $outcomes) {
    $base = Build-Model $o $r $false $false
    $noBorrow = Build-Model $o $r $true $false
    $lowRate = Build-Model $o ($r - [decimal]0.01) $false $false
    $highRate = Build-Model $o ($r + [decimal]0.01) $false $false
    $held = Build-Model $o $r $false $true
    $results.Add([pscustomobject]@{
        Base = $base; NoBorrow = $noBorrow; LowRate = $lowRate
        HighRate = $highRate; Held = $held
    })
}

# Exact model audits before results are printed.
foreach ($bundle in $results) {
    foreach ($x in $bundle.Base.Rows) {
        $segmentDifference = $x.Revenue - ($x.DesignAutomationRevenue + $x.IpRevenue)
        if ($segmentDifference -lt [decimal]0) { $segmentDifference = -$segmentDifference }
        if ($segmentDifference -gt [decimal]0.000000001) {
            throw "Segment revenue audit failed for $($bundle.Base.Outcome.Id), period $($x.Period)."
        }
        $ownerCashAudit = $x.NetIncome + $x.DA - $x.Capex - $x.WcInvestment -
            $x.OtherReinvestment + $x.NetBorrowing
        if ($x.OwnerCash -ne $ownerCashAudit) {
            throw "Owner-cash bridge audit failed for $($bundle.Base.Outcome.Id), period $($x.Period)."
        }
        if ($x.ClosingDebt -ne ($x.OpeningDebt + $x.NetBorrowing)) {
            throw "Debt roll-forward audit failed for $($bundle.Base.Outcome.Id), period $($x.Period)."
        }
        if ($x.ClosingIc -ne ($x.OpeningIc + $x.NetInvestment)) {
            throw "Invested-capital roll-forward audit failed for $($bundle.Base.Outcome.Id), period $($x.Period)."
        }
    }
}

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
$weightedNoBorrow = [decimal]0
$weightedLowRate = [decimal]0
$weightedHighRate = [decimal]0
$weightedHeld = [decimal]0
foreach ($bundle in $results) {
    $probabilitySum += $bundle.Base.Outcome.Probability
    $weightedValue += $bundle.Base.Outcome.Probability * $bundle.Base.PerShare
    $weightedNoBorrow += $bundle.Base.Outcome.Probability * $bundle.NoBorrow.PerShare
    $weightedLowRate += $bundle.Base.Outcome.Probability * $bundle.LowRate.PerShare
    $weightedHighRate += $bundle.Base.Outcome.Probability * $bundle.HighRate.PerShare
    $weightedHeld += $bundle.Base.Outcome.Probability * $bundle.Held.PerShare
}
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

Write-Output "CONTROL|decimal_0.1_plus_0.2|$control"
Write-Output "CONSTANTS|treasury10y|$treasury10y|erp|$impliedErp|r|$r|shares|$shares|excess_assets|$excessAssets|opening_ic|$openingInvestedCapital|opening_debt|$openingDebt|L|$L|effective_note_rate|$effectiveNoteRate"
Write-Output "EXCESS_ASSETS_BRIDGE|reported|$reportedExcessAssets|q4_fcf|$q4FcfDerived|nov15_fcf_accrual|$novemberFcfAccrual|asr|$octoberAsrPayment|result|$excessAssets"
Write-Output "PERIOD1_ANCHORS|q3_revenue_annualized|$q3RevenueAnnualized|q3_normalized_margin|$q3NormalizedOperatingMargin|q3_capex_annualized|$q3CapexAnnualized|q3_da_annualized|$q3DaAnnualized|q3_tax|$q3TaxRate|fy27_revenue|$fy27RevenueGuideMid|fy27_normalized_margin|$fy27NormalizedOperatingMargin|fy27_da|$fy27Da|fy27_capex|$fy27CapexGuide|fy27_tax|$fy27TaxGuide"
Write-Output "PERIOD1|ID|Revenue|Margin|Capex|DA|Tax"
foreach ($bundle in $results) {
    $x = $bundle.Base.Rows[0]
    Write-Output ("PERIOD1|{0}|{1}|{2}|{3}|{4}|{5}" -f $bundle.Base.Outcome.Id,(N3 $x.Revenue),(P1 $x.Margin),(N3 $x.Capex),(N3 $x.DA),(P1 $x.TaxRate))
}

foreach ($bundle in $results) {
    $m = $bundle.Base
    Write-Output ("OUTCOME|{0}|{1}|probability|{2}|g|{3}|mechanism|{4}" -f $m.Outcome.Id,$m.Outcome.Name,$m.Outcome.Probability,$m.Outcome.TerminalGrowth,$m.Outcome.Mechanism)
    Write-Output "INCOME|Period|End|EDA|S&A|OtherDA|DesignAutomation|DesignIP|Revenue|OpMargin|OpIncome|Interest|Pretax|TaxRate|Tax|NetIncome"
    foreach ($x in $m.Rows) {
        Write-Output ("INCOME|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}" -f $x.Period,$x.EndDate,(N2 $x.EdaRevenue),(N2 $x.SaRevenue),(N2 $x.OtherDaRevenue),(N2 $x.DesignAutomationRevenue),(N2 $x.IpRevenue),(N2 $x.Revenue),(P1 $x.Margin),(N2 $x.OperatingIncome),(N2 $x.Interest),(N2 $x.PretaxIncome),(P1 $x.TaxRate),(N2 $x.Tax),(N2 $x.NetIncome))
    }
    Write-Output "OWNER_CASH|Period|End|NetIncome|D&A|Capex|WCInvestment|OtherReinvestment|NetInvestment|NetBorrowing|OwnerCash|DiscountFactor|PV"
    foreach ($x in $m.Rows) {
        Write-Output ("OWNER_CASH|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $x.Period,$x.EndDate,(N2 $x.NetIncome),(N2 $x.DA),(N2 $x.Capex),(N2 $x.WcInvestment),(N2 $x.OtherReinvestment),(N2 $x.NetInvestment),(N2 $x.NetBorrowing),(N2 $x.OwnerCash),(N3 $x.DiscountFactor),(N2 $x.Pv))
    }
    Write-Output "BALANCE|Period|End|OpeningIC|NetInvestment|ClosingIC|OpeningDebt|NetBorrowing|ClosingDebt|DebtToIC"
    foreach ($x in $m.Rows) {
        Write-Output ("BALANCE|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $x.Period,$x.EndDate,(N2 $x.OpeningIc),(N2 $x.NetInvestment),(N2 $x.ClosingIc),(N2 $x.OpeningDebt),(N2 $x.NetBorrowing),(N2 $x.ClosingDebt),(P1 ($x.ClosingDebt/$x.ClosingIc)))
    }
    Write-Output ("TERMINAL|Revenue|{0}|Margin|{1}|D&A|{2}|Capex|{3}|WC|{4}|Other|{5}|NetInvestment|{6}|NetBorrowing|{7}|OwnerCash|{8}|ReinvestmentRate|{9}|RONIC_g_over_RI|{10}|RONIC_BS|{11}|Moat|{12}" -f (N2 $m.TerminalRevenue),(P1 $m.TerminalMargin),(N2 $m.TerminalDa),(N2 $m.TerminalCapex),(N2 $m.TerminalWc),(N2 $m.TerminalOther),(N2 $m.TerminalNetInvestment),(N2 $m.TerminalNetBorrowing),(N2 $m.TerminalOwnerCash),(P1 $m.ReinvestmentRate),(P1 $m.RonicGrowth),(P1 $m.RonicBs),$m.Outcome.TerminalMoat)
    Write-Output ("VALUE|ExplicitPV|{0}|TV|{1}|PVTV|{2}|ExcessAssets|{3}|UnflooredEquity|{4}|Equity|{5}|PerShare|{6}|NoBorrowPerShare|{7}|RateMinus100bp|{8}|RatePlus100bp|{9}|PreFadeHeld|{10}" -f (N2 $m.ExplicitPv),(N2 $m.TerminalValue),(N2 $m.PvTerminal),(N2 $excessAssets),(N2 $m.UnflooredEquity),(N2 $m.Equity),(N2 $m.PerShare),(N2 $bundle.NoBorrow.PerShare),(N2 $bundle.LowRate.PerShare),(N2 $bundle.HighRate.PerShare),(N2 $bundle.Held.PerShare))
}

Write-Output "SUMMARY|ID|Name|Probability|PerShare|WeightedContribution|NoBorrow|Minus100bp|Plus100bp|PreFadeHeld"
foreach ($bundle in $results) {
    $m = $bundle.Base
    Write-Output ("SUMMARY|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $m.Outcome.Id,$m.Outcome.Name,$m.Outcome.Probability,(N2 $m.PerShare),(N2 ($m.PerShare*$m.Outcome.Probability)),(N2 $bundle.NoBorrow.PerShare),(N2 $bundle.LowRate.PerShare),(N2 $bundle.HighRate.PerShare),(N2 $bundle.Held.PerShare))
}
Write-Output ("WEIGHTED|probability_sum|{0}|per_share|{1}|no_borrow|{2}|minus_100bp|{3}|plus_100bp|{4}|pre_fade_held|{5}" -f $probabilitySum,(N2 $weightedValue),(N2 $weightedNoBorrow),(N2 $weightedLowRate),(N2 $weightedHighRate),(N2 $weightedHeld))
