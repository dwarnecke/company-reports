Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Eli Lilly model stage. All monetary figures are USD millions unless stated.
# Inputs are deliberately at the top so later stages can change and rerun them.

# Required decimal arithmetic smoke test.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
[decimal]$knownResult = $knownLeft + $knownRight
if ($knownResult -ne [decimal]5) { throw 'Decimal smoke test failed.' }

# Valuation constants.
[decimal]$treasury10 = 0.0485
[decimal]$erp = 0.0441
[decimal]$discountRate = $treasury10 + $erp
[decimal]$shares = 894.0
[decimal]$terminalRWithMoat = 0.1800

# Latest balance sheet and excess-asset inputs at September 30, 2026.
[decimal]$openingDebt = 49503
[decimal]$bookEquity = 40271
[decimal]$cash = 4885
[decimal]$shortInvestments = 74
[decimal]$liquidNoncurrentInvestments = 355 + 84 + 760
[decimal]$ttmRevenue = 86462
[decimal]$ttmCoreOperatingIncome = 44315
[decimal]$ttmDA = 2174
[decimal]$minimumOperatingCash = ($ttmRevenue - $ttmCoreOperatingIncome - $ttmDA) / [decimal]12
[decimal]$grossExcessAssets = $cash + $shortInvestments + $liquidNoncurrentInvestments - $minimumOperatingCash
[decimal]$postBalanceSheetReserve = $grossExcessAssets # Merida upfront is undisclosed; reserve all otherwise-excess liquidity.
[decimal]$excessAssetsAdded = $grossExcessAssets - $postBalanceSheetReserve
[decimal]$openingInvestedCapital = $openingDebt + $bookEquity - $grossExcessAssets
[decimal]$debtShare = $openingDebt / $openingInvestedCapital
[decimal]$openingNWC = 22089 + 3142 + 18194 + 16862 + 91 - 5793 - 2292 - 24170 - 12224
[decimal]$openingLongTermNetOperatingAssets = $openingInvestedCapital - $minimumOperatingCash - $openingNWC

# 2026 guidance bridge. Nine-month product-area revenue is used only to allocate
# the $91.5bn guidance midpoint; it does not change management's total guidance.
[decimal]$guidance2026 = 91500
[decimal]$nineMonthTotal = 67170
$nineMonthSegments = [ordered]@{
    Cardiometabolic = [decimal]53877
    Oncology         = [decimal]7437
    Immunology       = [decimal]4055
    Neuroscience     = [decimal]1254
    Other            = [decimal]546
}
[decimal]$remainingQ4Days = 35
[decimal]$q4Days = 92
[decimal]$days2027InP1 = 330
[decimal]$daysInYear = 365

# Normalized tax and historical return inputs.
[decimal]$taxRate = 0.2100
[decimal]$fy2025CoreOperatingIncome = 29696
[decimal]$fy2025EffectiveTax = 0.1980
[decimal]$fy2025Debt = 42503
[decimal]$fy2025Equity = 26535
[decimal]$fy2025Revenue = 65179
[decimal]$fy2025DA = 1997
[decimal]$fy2025Cash = 7268
[decimal]$fy2025ShortInvestments = 105
[decimal]$fy2025LiquidNoncurrent = 360 + 85 + 223
[decimal]$fy2025MinimumCash = ($fy2025Revenue - $fy2025CoreOperatingIncome - $fy2025DA) / [decimal]12
[decimal]$fy2025Excess = $fy2025Cash + $fy2025ShortInvestments + $fy2025LiquidNoncurrent - $fy2025MinimumCash
[decimal]$fy2025InvestedCapital = $fy2025Debt + $fy2025Equity - $fy2025Excess
[decimal]$fy2025Nopat = $fy2025CoreOperatingIncome * ([decimal]1 - $fy2025EffectiveTax)
[decimal]$fy2025Roic = $fy2025Nopat / $fy2025InvestedCapital
[decimal]$ttmNopat = $ttmCoreOperatingIncome * ([decimal]1 - $taxRate)
[decimal]$averageInvestedCapital = ($fy2025InvestedCapital + $openingInvestedCapital) / [decimal]2
[decimal]$ttmRoic = $ttmNopat / $averageInvestedCapital

function DArray {
    param([object[]]$Values)
    $result = @()
    foreach ($value in $Values) { $result += [decimal]$value }
    return ,$result
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$InterestRate,
        [decimal]$TerminalGrowth,
        [decimal]$ReturnOnNewCapital,
        [hashtable]$SegmentGrowth,
        [decimal[]]$Margin,
        [decimal[]]$CogsRatio,
        [decimal[]]$RdRatio,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$NwcRatio,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$SbcRatio,
        [decimal[]]$OperatingLiabilityRatio
    )
    if ($Margin.Count -ne 10) { throw "$Id must have ten periods." }
    return [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability; InterestRate = $InterestRate
        TerminalGrowth = $TerminalGrowth; ReturnOnNewCapital = $ReturnOnNewCapital
        SegmentGrowth = $SegmentGrowth; Margin = $Margin; CogsRatio = $CogsRatio
        RdRatio = $RdRatio; DaRatio = $DaRatio; CapexRatio = $CapexRatio
        NwcRatio = $NwcRatio; OtherReinvestmentRatio = $OtherReinvestmentRatio
        SbcRatio = $SbcRatio; OperatingLiabilityRatio = $OperatingLiabilityRatio
    }
}

$outcomes = @()

$outcomes += New-Outcome -Id 'W1' -Name 'Platform compounds' -Probability 0.55 -InterestRate 0.050 -TerminalGrowth 0.030 -ReturnOnNewCapital $terminalRWithMoat `
    -SegmentGrowth @{
        Cardiometabolic = DArray 0.18,0.16,0.14,0.12,0.10,0.08,0.065,0.050,0.040,0.035
        Oncology         = DArray 0.10,0.10,0.09,0.08,0.07,0.06,0.050,0.045,0.040,0.035
        Immunology       = DArray 0.14,0.12,0.10,0.09,0.08,0.07,0.060,0.050,0.045,0.040
        Neuroscience     = DArray 0.20,0.18,0.15,0.12,0.10,0.08,0.060,0.050,0.045,0.040
        Other            = DArray 0.00,0.02,0.02,0.02,0.02,0.02,0.020,0.020,0.020,0.020
    } `
    -Margin (DArray 0.515,0.520,0.525,0.530,0.530,0.525,0.520,0.510,0.500,0.490) `
    -CogsRatio (DArray 0.160,0.158,0.155,0.152,0.150,0.155,0.160,0.165,0.170,0.175) `
    -RdRatio (DArray 0.180,0.180,0.180,0.180,0.180,0.180,0.180,0.180,0.180,0.180) `
    -DaRatio (DArray 0.030,0.035,0.040,0.045,0.050,0.050,0.048,0.045,0.042,0.040) `
    -CapexRatio (DArray 0.130,0.120,0.100,0.085,0.070,0.060,0.052,0.048,0.045,0.045) `
    -NwcRatio (DArray 0.170,0.160,0.150,0.140,0.130,0.125,0.120,0.120,0.120,0.120) `
    -OtherReinvestmentRatio (DArray 0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.030,0.030) `
    -SbcRatio (DArray 0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008) `
    -OperatingLiabilityRatio (DArray 0.650,0.620,0.600,0.580,0.560,0.540,0.520,0.500,0.500,0.500)

$outcomes += New-Outcome -Id 'W2' -Name 'Regulated volume' -Probability 0.20 -InterestRate 0.055 -TerminalGrowth 0.025 -ReturnOnNewCapital $discountRate `
    -SegmentGrowth @{
        Cardiometabolic = DArray 0.12,0.10,0.08,0.06,0.05,0.04,0.030,0.025,0.025,0.025
        Oncology         = DArray 0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.030,0.030
        Immunology       = DArray 0.10,0.09,0.08,0.07,0.06,0.05,0.040,0.035,0.030,0.030
        Neuroscience     = DArray 0.15,0.12,0.10,0.08,0.06,0.05,0.040,0.035,0.030,0.030
        Other            = DArray 0.00,0.01,0.01,0.01,0.01,0.01,0.010,0.010,0.010,0.010
    } `
    -Margin (DArray 0.490,0.470,0.450,0.430,0.410,0.390,0.370,0.360,0.350,0.340) `
    -CogsRatio (DArray 0.170,0.180,0.190,0.200,0.210,0.220,0.230,0.235,0.240,0.245) `
    -RdRatio (DArray 0.180,0.185,0.190,0.190,0.190,0.190,0.190,0.190,0.190,0.190) `
    -DaRatio (DArray 0.030,0.035,0.040,0.045,0.047,0.045,0.043,0.042,0.040,0.040) `
    -CapexRatio (DArray 0.120,0.100,0.080,0.065,0.055,0.050,0.045,0.042,0.040,0.040) `
    -NwcRatio (DArray 0.170,0.165,0.160,0.155,0.150,0.145,0.140,0.140,0.140,0.140) `
    -OtherReinvestmentRatio (DArray 0.055,0.050,0.045,0.040,0.035,0.030,0.030,0.030,0.030,0.030) `
    -SbcRatio (DArray 0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008) `
    -OperatingLiabilityRatio (DArray 0.670,0.670,0.660,0.650,0.640,0.630,0.620,0.610,0.600,0.600)

$outcomes += New-Outcome -Id 'W3' -Name 'Competitive turnover' -Probability 0.10 -InterestRate 0.060 -TerminalGrowth 0.025 -ReturnOnNewCapital $discountRate `
    -SegmentGrowth @{
        Cardiometabolic = DArray 0.10,0.04,-0.05,-0.08,-0.05,-0.02,0.000,0.010,0.020,0.025
        Oncology         = DArray 0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.030,0.030
        Immunology       = DArray 0.10,0.09,0.08,0.07,0.06,0.05,0.040,0.035,0.030,0.030
        Neuroscience     = DArray 0.15,0.12,0.10,0.08,0.06,0.05,0.040,0.035,0.030,0.030
        Other            = DArray 0.00,0.01,0.01,0.01,0.01,0.01,0.010,0.010,0.010,0.010
    } `
    -Margin (DArray 0.490,0.450,0.390,0.330,0.300,0.310,0.320,0.330,0.340,0.350) `
    -CogsRatio (DArray 0.170,0.180,0.200,0.220,0.230,0.225,0.220,0.215,0.210,0.205) `
    -RdRatio (DArray 0.180,0.190,0.200,0.210,0.210,0.205,0.200,0.195,0.190,0.190) `
    -DaRatio (DArray 0.030,0.035,0.040,0.045,0.048,0.048,0.045,0.042,0.040,0.040) `
    -CapexRatio (DArray 0.110,0.090,0.070,0.050,0.040,0.040,0.040,0.040,0.040,0.040) `
    -NwcRatio (DArray 0.170,0.170,0.160,0.150,0.140,0.140,0.140,0.140,0.140,0.140) `
    -OtherReinvestmentRatio (DArray 0.060,0.070,0.080,0.080,0.070,0.060,0.050,0.040,0.035,0.030) `
    -SbcRatio (DArray 0.008,0.009,0.009,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
    -OperatingLiabilityRatio (DArray 0.650,0.630,0.610,0.590,0.570,0.550,0.530,0.510,0.500,0.500)

$outcomes += New-Outcome -Id 'W4' -Name 'Patent breach' -Probability 0.05 -InterestRate 0.060 -TerminalGrowth 0.025 -ReturnOnNewCapital $discountRate `
    -SegmentGrowth @{
        Cardiometabolic = DArray 0.12,0.08,-0.20,-0.15,-0.08,0.00,0.020,0.025,0.025,0.025
        Oncology         = DArray 0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.030,0.030
        Immunology       = DArray 0.10,0.09,0.08,0.07,0.06,0.05,0.040,0.035,0.030,0.030
        Neuroscience     = DArray 0.15,0.12,0.10,0.08,0.06,0.05,0.040,0.035,0.030,0.030
        Other            = DArray 0.00,0.01,0.01,0.01,0.01,0.01,0.010,0.010,0.010,0.010
    } `
    -Margin (DArray 0.490,0.470,0.370,0.310,0.280,0.290,0.300,0.310,0.320,0.330) `
    -CogsRatio (DArray 0.170,0.180,0.250,0.300,0.320,0.310,0.300,0.290,0.280,0.270) `
    -RdRatio (DArray 0.180,0.190,0.200,0.210,0.210,0.205,0.200,0.195,0.190,0.190) `
    -DaRatio (DArray 0.030,0.035,0.040,0.045,0.048,0.045,0.042,0.040,0.040,0.040) `
    -CapexRatio (DArray 0.100,0.080,0.060,0.045,0.040,0.040,0.040,0.040,0.040,0.040) `
    -NwcRatio (DArray 0.170,0.170,0.150,0.140,0.130,0.130,0.130,0.130,0.130,0.130) `
    -OtherReinvestmentRatio (DArray 0.060,0.070,0.080,0.080,0.070,0.060,0.050,0.040,0.035,0.030) `
    -SbcRatio (DArray 0.008,0.009,0.009,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
    -OperatingLiabilityRatio (DArray 0.650,0.630,0.610,0.590,0.570,0.550,0.530,0.510,0.500,0.500)

$outcomes += New-Outcome -Id 'W5' -Name 'Capacity misfire' -Probability 0.05 -InterestRate 0.065 -TerminalGrowth 0.025 -ReturnOnNewCapital $discountRate `
    -SegmentGrowth @{
        Cardiometabolic = DArray 0.08,0.00,-0.05,-0.02,0.02,0.03,0.030,0.030,0.025,0.025
        Oncology         = DArray 0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.030,0.030
        Immunology       = DArray 0.10,0.09,0.08,0.07,0.06,0.05,0.040,0.035,0.030,0.030
        Neuroscience     = DArray 0.15,0.12,0.10,0.08,0.06,0.05,0.040,0.035,0.030,0.030
        Other            = DArray 0.00,0.01,0.01,0.01,0.01,0.01,0.010,0.010,0.010,0.010
    } `
    -Margin (DArray 0.450,0.390,0.330,0.300,0.310,0.320,0.330,0.340,0.350,0.360) `
    -CogsRatio (DArray 0.200,0.250,0.300,0.320,0.300,0.280,0.260,0.240,0.230,0.220) `
    -RdRatio (DArray 0.180,0.190,0.190,0.190,0.190,0.190,0.190,0.190,0.190,0.190) `
    -DaRatio (DArray 0.030,0.040,0.050,0.060,0.060,0.055,0.050,0.045,0.042,0.040) `
    -CapexRatio (DArray 0.150,0.140,0.120,0.100,0.080,0.060,0.050,0.045,0.040,0.040) `
    -NwcRatio (DArray 0.190,0.210,0.220,0.200,0.180,0.160,0.150,0.150,0.150,0.150) `
    -OtherReinvestmentRatio (DArray 0.050,0.060,0.060,0.050,0.040,0.035,0.030,0.030,0.030,0.030) `
    -SbcRatio (DArray 0.009,0.009,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
    -OperatingLiabilityRatio (DArray 0.700,0.720,0.720,0.700,0.660,0.620,0.580,0.550,0.550,0.550)

$outcomes += New-Outcome -Id 'W6' -Name 'Safety restriction' -Probability 0.04 -InterestRate 0.070 -TerminalGrowth 0.020 -ReturnOnNewCapital $discountRate `
    -SegmentGrowth @{
        Cardiometabolic = DArray 0.00,-0.25,-0.20,-0.10,-0.02,0.00,0.010,0.020,0.020,0.025
        Oncology         = DArray 0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.030,0.030,0.030
        Immunology       = DArray 0.10,0.10,0.10,0.09,0.08,0.07,0.060,0.050,0.040,0.030
        Neuroscience     = DArray 0.15,0.14,0.12,0.10,0.08,0.06,0.050,0.040,0.030,0.030
        Other            = DArray 0.00,0.01,0.01,0.01,0.01,0.01,0.010,0.010,0.010,0.010
    } `
    -Margin (DArray 0.400,0.220,0.150,0.180,0.220,0.260,0.290,0.310,0.320,0.330) `
    -CogsRatio (DArray 0.200,0.280,0.350,0.350,0.320,0.290,0.270,0.250,0.240,0.230) `
    -RdRatio (DArray 0.190,0.220,0.240,0.230,0.220,0.210,0.200,0.190,0.190,0.190) `
    -DaRatio (DArray 0.030,0.040,0.050,0.060,0.060,0.055,0.050,0.045,0.042,0.040) `
    -CapexRatio (DArray 0.080,0.050,0.030,0.030,0.030,0.035,0.040,0.040,0.040,0.040) `
    -NwcRatio (DArray 0.160,0.140,0.120,0.120,0.120,0.120,0.120,0.120,0.120,0.120) `
    -OtherReinvestmentRatio (DArray 0.050,0.060,0.060,0.050,0.040,0.035,0.030,0.030,0.030,0.030) `
    -SbcRatio (DArray 0.009,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
    -OperatingLiabilityRatio (DArray 0.700,0.800,0.850,0.800,0.750,0.700,0.650,0.600,0.550,0.550)

function Get-PeriodOneSegments {
    param($Outcome)
    $segments = [ordered]@{}
    foreach ($segment in $nineMonthSegments.Keys) {
        [decimal]$share = $nineMonthSegments[$segment] / $nineMonthTotal
        [decimal]$calendar2026 = $guidance2026 * $share
        [decimal]$q4Remainder = $calendar2026 - $nineMonthSegments[$segment]
        [decimal]$calendar2027 = $calendar2026 * ([decimal]1 + $Outcome.SegmentGrowth[$segment][0])
        [decimal]$periodOne = $q4Remainder * ($remainingQ4Days / $q4Days) + $calendar2027 * ($days2027InP1 / $daysInYear)
        $segments[$segment] = $periodOne
    }
    return $segments
}

function Invoke-Valuation {
    param(
        $Outcome,
        [decimal]$Rate,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )
    [decimal]$rateDelta = $Rate - $discountRate
    [decimal]$terminalReturn = if ($Outcome.Id -eq 'W1') { $Outcome.ReturnOnNewCapital + $rateDelta } else { $Rate }
    [decimal]$discountFactor = 1
    [decimal]$presentValueExplicit = 0
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNWC
    [decimal]$longTermNetAssets = $openingLongTermNetOperatingAssets
    [decimal]$investedCapital = $openingInvestedCapital
    $periodSegments = Get-PeriodOneSegments -Outcome $Outcome
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            foreach ($segment in @($periodSegments.Keys)) {
                $periodSegments[$segment] = $periodSegments[$segment] * ([decimal]1 + $Outcome.SegmentGrowth[$segment][$i])
            }
        }

        [decimal]$revenue = 0
        foreach ($segment in $periodSegments.Keys) { $revenue += $periodSegments[$segment] }

        [int]$ratioIndex = if ($HoldPreFadeRatios -and $i -gt 4) { 4 } else { $i }
        [decimal]$margin = $Outcome.Margin[$ratioIndex]
        [decimal]$cogsRatio = $Outcome.CogsRatio[$ratioIndex]
        [decimal]$rdRatio = $Outcome.RdRatio[$ratioIndex]
        [decimal]$msaRatio = [decimal]1 - $margin - $cogsRatio - $rdRatio
        [decimal]$daRatio = $Outcome.DaRatio[$ratioIndex]
        [decimal]$capexRatio = $Outcome.CapexRatio[$ratioIndex]
        [decimal]$nwcRatio = $Outcome.NwcRatio[$ratioIndex]

        [decimal]$cogs = $revenue * $cogsRatio
        [decimal]$rd = $revenue * $rdRatio
        [decimal]$msa = $revenue * $msaRatio
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $Outcome.SbcRatio[$i]
        [decimal]$interest = $debt * $Outcome.InterestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNwc - $nwc
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($AllowNewBorrowing) { $debtShare * $netInvestment } else { [decimal]0 }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $longTermNetAssets = $longTermNetAssets + $capex - $da + $otherReinvestment
        $investedCapital = $minimumOperatingCash + $endingNwc + $longTermNetAssets
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$operatingLiabilities = $revenue * $Outcome.OperatingLiabilityRatio[$i]
        [decimal]$operatingAssets = $investedCapital + $operatingLiabilities
        [decimal]$ownerCapital = $investedCapital - $endingDebt
        [decimal]$balanceCheck = $operatingAssets - $operatingLiabilities - $endingDebt - $ownerCapital

        # Repeated multiplication only: no floating-point exponentiation.
        $discountFactor = $discountFactor * ([decimal]1 + $Rate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow / $discountFactor
        $presentValueExplicit += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period = $i + 1
            Cardiometabolic = $periodSegments.Cardiometabolic
            Oncology = $periodSegments.Oncology
            Immunology = $periodSegments.Immunology
            Neuroscience = $periodSegments.Neuroscience
            Other = $periodSegments.Other
            Revenue = $revenue
            Cogs = $cogs; RD = $rd; MSA = $msa; OperatingIncome = $operatingIncome
            Margin = $margin; SBC = $sbc; Interest = $interest; Tax = $tax; NetIncome = $netIncome
            DA = $da; Capex = $capex; WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow
            OperatingAssets = $operatingAssets; OperatingLiabilities = $operatingLiabilities
            Debt = $endingDebt; OwnerCapital = $ownerCapital; BalanceCheck = $balanceCheck
            InvestedCapital = $investedCapital; DiscountFactor = $discountFactor
            PresentValueOwnerCashFlow = $pvOwnerCashFlow
        }

        $debt = $endingDebt
        $nwc = $endingNwc
    }

    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * $last.Margin
    [decimal]$nopat11 = $operatingIncome11 * ([decimal]1 - $taxRate)
    [decimal]$interest11 = $last.Debt * $Outcome.InterestRate
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRate } else { [decimal]0 }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$netInvestment11 = ($Outcome.TerminalGrowth / $terminalReturn) * $nopat11
    [decimal]$netBorrowing11 = if ($AllowNewBorrowing) { $debtShare * $netInvestment11 } else { [decimal]0 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $Outcome.TerminalGrowth)
    [decimal]$presentValueTerminal = $terminalValue / $discountFactor
    [decimal]$unflooredEquity = $presentValueExplicit + $presentValueTerminal + $excessAssetsAdded
    [decimal]$flooredEquity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [decimal]$perShare = $flooredEquity / $shares

    return [pscustomobject]@{
        Id = $Outcome.Id; Name = $Outcome.Name; Probability = $Outcome.Probability
        Rate = $Rate; TerminalReturn = $terminalReturn; Rows = $rows
        Revenue11 = $revenue11; Nopat11 = $nopat11; NetIncome11 = $netIncome11
        NetInvestment11 = $netInvestment11; NetBorrowing11 = $netBorrowing11
        OwnerCashFlow11 = $ownerCashFlow11; TerminalValue = $terminalValue
        PresentValueExplicit = $presentValueExplicit; PresentValueTerminal = $presentValueTerminal
        UnflooredEquity = $unflooredEquity; FlooredEquity = $flooredEquity; PerShare = $perShare
    }
}

function F {
    param([decimal]$Value, [int]$Places = 1)
    return ([decimal]::Round($Value, $Places)).ToString("N$Places")
}

function Pct {
    param([decimal]$Value, [int]$Places = 1)
    return (([decimal]::Round($Value * [decimal]100, $Places)).ToString("N$Places") + '%')
}

$baseResults = @{}
$sensitivities = @{}
foreach ($outcome in $outcomes) {
    $base = Invoke-Valuation -Outcome $outcome -Rate $discountRate
    $baseResults[$outcome.Id] = $base
    $sensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100bp = Invoke-Valuation -Outcome $outcome -Rate ($discountRate - [decimal]0.01)
        Plus100bp = Invoke-Valuation -Outcome $outcome -Rate ($discountRate + [decimal]0.01)
        NoNewBorrowing = Invoke-Valuation -Outcome $outcome -Rate $discountRate -AllowNewBorrowing $false
        PreFadeRatios = Invoke-Valuation -Outcome $outcome -Rate $discountRate -HoldPreFadeRatios $true
    }
}

# W7 liquidation/restructuring recovery schedule.
$liquidationAssets = [ordered]@{
    'Cash' = [pscustomobject]@{ Book = [decimal]4885; Recovery = [decimal]1.00 }
    'Receivables' = [pscustomobject]@{ Book = [decimal]25231; Recovery = [decimal]0.70 }
    'Inventory' = [pscustomobject]@{ Book = [decimal]18194; Recovery = [decimal]0.35 }
    'Prepaids and other current' = [pscustomobject]@{ Book = [decimal]16953; Recovery = [decimal]0.10 }
    'Investments' = [pscustomobject]@{ Book = [decimal]4013; Recovery = [decimal]0.50 }
    'Goodwill and intangibles' = [pscustomobject]@{ Book = [decimal]27958; Recovery = [decimal]0.10 }
    'Deferred tax assets' = [pscustomobject]@{ Book = [decimal]10955; Recovery = [decimal]0.00 }
    'Property and equipment' = [pscustomobject]@{ Book = [decimal]32188; Recovery = [decimal]0.45 }
    'Other noncurrent assets' = [pscustomobject]@{ Book = [decimal]7695; Recovery = [decimal]0.20 }
}
[decimal]$liquidationBookAssets = 0
[decimal]$grossLiquidationRecovery = 0
foreach ($item in $liquidationAssets.Values) {
    $liquidationBookAssets += $item.Book
    $grossLiquidationRecovery += $item.Book * $item.Recovery
}
[decimal]$operatingClaims = 58298
[decimal]$restructuringCosts = $liquidationBookAssets * [decimal]0.05
[decimal]$debtClaims = $openingDebt
[decimal]$commonRecoveryUnfloored = $grossLiquidationRecovery - $operatingClaims - $restructuringCosts - $debtClaims
[decimal]$commonRecoveryFloored = if ($commonRecoveryUnfloored -gt 0) { $commonRecoveryUnfloored } else { [decimal]0 }
[decimal]$w7PerShare = $commonRecoveryFloored / $shares

Write-Output "DECIMAL CHECK: 2 + 3 = $knownResult"
Write-Output "CONSTANTS"
Write-Output ("r={0}; Treasury={1}; ERP={2}; shares={3}; minimum cash={4}; gross excess={5}; excess added={6}; invested capital={7}; L={8}" -f (Pct $discountRate 2),(Pct $treasury10 2),(Pct $erp 2),(F $shares 1),(F $minimumOperatingCash 1),(F $grossExcessAssets 1),(F $excessAssetsAdded 1),(F $openingInvestedCapital 1),(Pct $debtShare 2))
Write-Output ("ROIC: FY2025={0}; TTM={1}; W1 terminal R={2}" -f (Pct $fy2025Roic 1),(Pct $ttmRoic 1),(Pct $terminalRWithMoat 1))

foreach ($outcome in $outcomes) {
    $result = $baseResults[$outcome.Id]
    Write-Output ""
    Write-Output ("{0} {1}" -f $outcome.Id,$outcome.Name)
    Write-Output 'P|Cardio|Oncology|Immunology|Neuro|Other|Revenue|Margin|Op income|Interest|Tax|NI|D&A|Capex|WC inv|Other inv|Borrowing|Owner CF|Debt|IC|PV OCF|BS check'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}" -f $row.Period,(F $row.Cardiometabolic),(F $row.Oncology),(F $row.Immunology),(F $row.Neuroscience),(F $row.Other),(F $row.Revenue),(Pct $row.Margin),(F $row.OperatingIncome),(F $row.Interest),(F $row.Tax),(F $row.NetIncome),(F $row.DA),(F $row.Capex),(F $row.WorkingCapitalInvestment),(F $row.OtherReinvestment),(F $row.NetBorrowing),(F $row.OwnerCashFlow),(F $row.Debt),(F $row.InvestedCapital),(F $row.PresentValueOwnerCashFlow),(F $row.BalanceCheck 4))
    }
    Write-Output 'P|Operating assets|Operating liabilities|Debt|Owner capital|Balance check'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $row.Period,(F $row.OperatingAssets),(F $row.OperatingLiabilities),(F $row.Debt),(F $row.OwnerCapital),(F $row.BalanceCheck 4))
    }
    Write-Output ("P11 NI={0}; NOPAT={1}; net investment={2}; owner CF={3}; TV={4}; PV explicit={5}; PV TV={6}; unfloored equity={7}; value/share={8}" -f (F $result.NetIncome11),(F $result.Nopat11),(F $result.NetInvestment11),(F $result.OwnerCashFlow11),(F $result.TerminalValue),(F $result.PresentValueExplicit),(F $result.PresentValueTerminal),(F $result.UnflooredEquity),(F $result.PerShare 2))
}

Write-Output ''
Write-Output 'SENSITIVITIES (per share)'
Write-Output 'ID|r-100bp|r+100bp|No new borrowing|P5 ratios held'
foreach ($outcome in $outcomes) {
    $s = $sensitivities[$outcome.Id]
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $outcome.Id,(F $s.Minus100bp.PerShare 2),(F $s.Plus100bp.PerShare 2),(F $s.NoNewBorrowing.PerShare 2),(F $s.PreFadeRatios.PerShare 2))
}

Write-Output ''
Write-Output 'W7 LIQUIDATION'
Write-Output 'Asset|Book|Recovery rate|Recovered'
foreach ($name in $liquidationAssets.Keys) {
    $item = $liquidationAssets[$name]
    Write-Output ("{0}|{1}|{2}|{3}" -f $name,(F $item.Book),(Pct $item.Recovery),(F ($item.Book * $item.Recovery)))
}
Write-Output ("Gross recovered={0}; operating claims={1}; restructuring costs={2}; debt={3}; common unfloored={4}; common floored/share={5}" -f (F $grossLiquidationRecovery),(F $operatingClaims),(F $restructuringCosts),(F $debtClaims),(F $commonRecoveryUnfloored),(F $w7PerShare 2))

Write-Output ''
Write-Output 'OUTCOME VALUES'
Write-Output 'ID|Probability|Per share'
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $value = $baseResults[$outcome.Id].PerShare
    $weightedValue += $outcome.Probability * $value
    Write-Output ("{0}|{1}|{2}" -f $outcome.Id,(F $outcome.Probability 2),(F $value 2))
}
$weightedValue += [decimal]0.01 * $w7PerShare
Write-Output ("W7|0.01|{0}" -f (F $w7PerShare 2))
Write-Output ("Probability-weighted value per share={0}" -f (F $weightedValue 2))
