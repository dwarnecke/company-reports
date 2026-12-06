Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NVIDIA Stage 03 model. All monetary inputs and calculations are USD millions
# unless explicitly identified as percentages, per-share amounts, or dates.

# Calculation-tool sanity test required by the analytical policy.
$KnownTest = [decimal]2 + [decimal]3
if ($KnownTest -ne [decimal]5) { throw 'Decimal arithmetic sanity test failed.' }

# Common constants.
$ValuationDate = [datetime]'2026-11-12'
$Treasury10Y = [decimal]0.0510
$ImpliedERP = [decimal]0.0441
$HurdleRate = $Treasury10Y + $ImpliedERP
$DilutedShares = [decimal]24195
$ExcessAssets = [decimal]52469
$DebtPrincipal = [decimal]33500

# July 26, 2026 operating invested capital. Restricted/illiquid investments are
# non-operating and excluded. The $10bn minimum operating cash balance is included.
$MinimumOperatingCash = [decimal]10000
$OperatingNWC = [decimal]63059 + [decimal]31575 + [decimal]3409 - [decimal]15059 - [decimal]26960
$OtherOperatingAssets = [decimal]15746 - [decimal]4957 - [decimal]824
$NetLongOperatingCapital = $MinimumOperatingCash + [decimal]14285 + [decimal]5390 + [decimal]21125 + [decimal]2998 + [decimal]12159 + $OtherOperatingAssets - [decimal]4985 - [decimal]10918
$OperatingInvestedCapital = $OperatingNWC + $NetLongOperatingCapital
$LeverageShare = $DebtPrincipal / $OperatingInvestedCapital

# Estimated post-balance-sheet bridge through the valuation date. Q3 FY2027 had
# ended but was unreported. No receipt earned in this bridge is discounted as future.
$BridgeQ3Revenue = [decimal]108000
$BridgeElapsedQ4Revenue = [decimal]117000 * ([decimal]18 / [decimal]98)
$BridgeRevenue = $BridgeQ3Revenue + $BridgeElapsedQ4Revenue
$BridgeWCInvestment = $BridgeRevenue * [decimal]0.10
$BridgeCapex = $BridgeRevenue * [decimal]0.03
$BridgeDA = $BridgeRevenue * [decimal]0.012
$BridgeOtherReinvestment = $BridgeRevenue * [decimal]0.03
$OpeningNWC = $OperatingNWC + $BridgeWCInvestment
$OpeningLongCapital = $NetLongOperatingCapital + $BridgeCapex - $BridgeDA
$OpeningSupportAssets = $BridgeOtherReinvestment
$OpeningInvestedCapital = $OpeningNWC + $OpeningLongCapital + $OpeningSupportAssets
$OpeningDebt = $DebtPrincipal

# Weighted effective rate on the filed note principal is 4.4102238806%. The path
# then reflects contractual maturities/refinancing toward a 6% sustainable rate.
$InterestRates = @(
    [decimal]0.0441022388059701492537313433,
    [decimal]0.046,
    [decimal]0.048,
    [decimal]0.050,
    [decimal]0.052,
    [decimal]0.054,
    [decimal]0.056,
    [decimal]0.058,
    [decimal]0.060,
    [decimal]0.060
)
$TerminalInterestRate = [decimal]0.060

# Period-1 evidence calculations.
$LatestQuarterRevenueAnnualized = [decimal]96221 * [decimal]4
$LatestQuarterOperatingMargin = ([decimal]63734 + [decimal]222) / [decimal]96221
$LatestQuarterCapexAnnualized = ([decimal]4434 - [decimal]1757) * [decimal]4
$LatestQuarterDAAnnualized = ([decimal]2124 - [decimal]997) * [decimal]4
$LatestQuarterTaxRate = [decimal]0.165
$GuidanceRevenueAnnualized = [decimal]108000 * [decimal]4
$GuidanceOperatingMargin = [decimal]0.74 - ([decimal]9200 / [decimal]108000)
$GuidanceTaxRate = [decimal]0.17
$EstimatedFY27Revenue = [decimal]81615 + [decimal]96221 + [decimal]108000 + [decimal]117000
$FY28TargetRevenue = $EstimatedFY27Revenue * [decimal]1.70
$RemainingQ4FY27Fraction = [decimal]80 / [decimal]98
$EarlyQ4FY28Fraction = [decimal]12 / [decimal]91
$FY28Q1 = [decimal]150000
$FY28Q2 = [decimal]165000
$FY28Q3 = [decimal]180000
$FY28Q4 = $FY28TargetRevenue - $FY28Q1 - $FY28Q2 - $FY28Q3
$Period1ManagementProxy = ([decimal]117000 * $RemainingQ4FY27Fraction) + $FY28Q1 + $FY28Q2 + $FY28Q3 + ($FY28Q4 * $EarlyQ4FY28Fraction)

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$ComputeP1,
        [decimal]$GraphicsP1,
        [decimal[]]$Period1Components,
        [decimal[]]$ComputeGrowth,
        [decimal[]]$GraphicsGrowth,
        [decimal[]]$GrossMargin,
        [decimal[]]$OpexRatio,
        [decimal[]]$TaxRate,
        [decimal[]]$DARatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$NWCRatio,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$SBCRatio,
        [decimal]$TerminalGrowth
    )
    [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability
        ComputeP1 = $ComputeP1; GraphicsP1 = $GraphicsP1
        Period1Components = $Period1Components
        ComputeGrowth = $ComputeGrowth; GraphicsGrowth = $GraphicsGrowth
        GrossMargin = $GrossMargin; OpexRatio = $OpexRatio; TaxRate = $TaxRate
        DARatio = $DARatio; CapexRatio = $CapexRatio; NWCRatio = $NWCRatio
        OtherReinvestmentRatio = $OtherReinvestmentRatio; SBCRatio = $SBCRatio
        TerminalGrowth = $TerminalGrowth
    }
}

$TaxPath = @([decimal]0.17,[decimal]0.17,[decimal]0.175,[decimal]0.18,[decimal]0.185,[decimal]0.19,[decimal]0.195,[decimal]0.20,[decimal]0.20,[decimal]0.20)
$O1P1RemainingQ4 = [decimal]117000 * $RemainingQ4FY27Fraction
$O1P1Components = @($O1P1RemainingQ4,[decimal]150000,[decimal]165000,[decimal]180000,([decimal]620000 - $O1P1RemainingQ4 - [decimal]150000 - [decimal]165000 - [decimal]180000))
$O2P1Components = @([decimal]90000,[decimal]120000,[decimal]145000,[decimal]165000,[decimal]30000)
$O3P1Components = @([decimal]85000,[decimal]110000,[decimal]130000,[decimal]150000,[decimal]25000)
$O4P1Components = @([decimal]75000,[decimal]90000,[decimal]110000,[decimal]135000,[decimal]20000)
$O5P1Components = @([decimal]80000,[decimal]100000,[decimal]120000,[decimal]135000,[decimal]20000)

$Scenarios = @(
    (New-Scenario -Id 'O1' -Name 'Platform Expansion' -Probability ([decimal]0.28) -ComputeP1 ([decimal]590000) -GraphicsP1 ([decimal]30000) `
        -Period1Components $O1P1Components `
        -ComputeGrowth @([decimal]0.35,[decimal]0.25,[decimal]0.18,[decimal]0.13,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.04) `
        -GraphicsGrowth @([decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.04) `
        -GrossMargin @([decimal]0.725,[decimal]0.73,[decimal]0.73,[decimal]0.725,[decimal]0.72,[decimal]0.71,[decimal]0.70,[decimal]0.69,[decimal]0.68,[decimal]0.67) `
        -OpexRatio @([decimal]0.115,[decimal]0.12,[decimal]0.13,[decimal]0.145,[decimal]0.15,[decimal]0.15,[decimal]0.15,[decimal]0.15,[decimal]0.145,[decimal]0.135) `
        -TaxRate $TaxPath `
        -DARatio @([decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.014,[decimal]0.014,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
        -CapexRatio @([decimal]0.035,[decimal]0.035,[decimal]0.034,[decimal]0.033,[decimal]0.032,[decimal]0.031,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030) `
        -NWCRatio @([decimal]0.18,[decimal]0.17,[decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.07) `
        -OtherReinvestmentRatio @([decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.045,[decimal]0.045,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.05) `
        -SBCRatio @([decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.019,[decimal]0.018,[decimal]0.017,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
        -TerminalGrowth ([decimal]0.04)),
    (New-Scenario -Id 'O2' -Name 'Merchant Leadership' -Probability ([decimal]0.35) -ComputeP1 ([decimal]522000) -GraphicsP1 ([decimal]28000) `
        -Period1Components $O2P1Components `
        -ComputeGrowth @([decimal]0.18,[decimal]0.12,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.035,[decimal]0.035) `
        -GraphicsGrowth @([decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.035,[decimal]0.035,[decimal]0.035,[decimal]0.035) `
        -GrossMargin @([decimal]0.71,[decimal]0.705,[decimal]0.695,[decimal]0.685,[decimal]0.67,[decimal]0.655,[decimal]0.64,[decimal]0.625,[decimal]0.61,[decimal]0.60) `
        -OpexRatio @([decimal]0.13,[decimal]0.145,[decimal]0.165,[decimal]0.195,[decimal]0.21,[decimal]0.205,[decimal]0.20,[decimal]0.195,[decimal]0.185,[decimal]0.18) `
        -TaxRate $TaxPath `
        -DARatio @([decimal]0.013,[decimal]0.013,[decimal]0.014,[decimal]0.014,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.016,[decimal]0.016) `
        -CapexRatio @([decimal]0.032,[decimal]0.032,[decimal]0.031,[decimal]0.030,[decimal]0.030,[decimal]0.029,[decimal]0.029,[decimal]0.028,[decimal]0.028,[decimal]0.028) `
        -NWCRatio @([decimal]0.18,[decimal]0.17,[decimal]0.15,[decimal]0.13,[decimal]0.12,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.08) `
        -OtherReinvestmentRatio @([decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04) `
        -SBCRatio @([decimal]0.023,[decimal]0.023,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.019,[decimal]0.019,[decimal]0.018,[decimal]0.018,[decimal]0.018) `
        -TerminalGrowth ([decimal]0.035)),
    (New-Scenario -Id 'O3' -Name 'Custom Migration' -Probability ([decimal]0.22) -ComputeP1 ([decimal]474000) -GraphicsP1 ([decimal]26000) `
        -Period1Components $O3P1Components `
        -ComputeGrowth @([decimal]0.10,[decimal]0.02,[decimal]-0.05,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.03) `
        -GraphicsGrowth @([decimal]0.05,[decimal]0.04,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03) `
        -GrossMargin @([decimal]0.64,[decimal]0.61,[decimal]0.58,[decimal]0.55,[decimal]0.53,[decimal]0.51,[decimal]0.50,[decimal]0.49,[decimal]0.485,[decimal]0.48) `
        -OpexRatio @([decimal]0.14,[decimal]0.17,[decimal]0.20,[decimal]0.22,[decimal]0.24,[decimal]0.24,[decimal]0.24,[decimal]0.23,[decimal]0.225,[decimal]0.22) `
        -TaxRate $TaxPath `
        -DARatio @([decimal]0.014,[decimal]0.014,[decimal]0.015,[decimal]0.015,[decimal]0.016,[decimal]0.016,[decimal]0.017,[decimal]0.017,[decimal]0.018,[decimal]0.018) `
        -CapexRatio @([decimal]0.035,[decimal]0.035,[decimal]0.035,[decimal]0.033,[decimal]0.032,[decimal]0.031,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030) `
        -NWCRatio @([decimal]0.18,[decimal]0.17,[decimal]0.15,[decimal]0.13,[decimal]0.12,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.08) `
        -OtherReinvestmentRatio @([decimal]0.03,[decimal]0.03,[decimal]0.035,[decimal]0.04,[decimal]0.05,[decimal]0.05,[decimal]0.055,[decimal]0.06,[decimal]0.06,[decimal]0.06) `
        -SBCRatio @([decimal]0.025,[decimal]0.025,[decimal]0.024,[decimal]0.023,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020) `
        -TerminalGrowth ([decimal]0.03)),
    (New-Scenario -Id 'O4' -Name 'Capital Unwind' -Probability ([decimal]0.10) -ComputeP1 ([decimal]407000) -GraphicsP1 ([decimal]23000) `
        -Period1Components $O4P1Components `
        -ComputeGrowth @([decimal]-0.25,[decimal]-0.20,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025) `
        -GraphicsGrowth @([decimal]-0.10,[decimal]-0.05,[decimal]0.00,[decimal]0.01,[decimal]0.02,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025) `
        -GrossMargin @([decimal]0.52,[decimal]0.40,[decimal]0.32,[decimal]0.34,[decimal]0.38,[decimal]0.41,[decimal]0.43,[decimal]0.44,[decimal]0.45,[decimal]0.45) `
        -OpexRatio @([decimal]0.22,[decimal]0.35,[decimal]0.42,[decimal]0.39,[decimal]0.38,[decimal]0.36,[decimal]0.33,[decimal]0.29,[decimal]0.27,[decimal]0.27) `
        -TaxRate $TaxPath `
        -DARatio @([decimal]0.015,[decimal]0.018,[decimal]0.020,[decimal]0.022,[decimal]0.022,[decimal]0.021,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020) `
        -CapexRatio @([decimal]0.030,[decimal]0.025,[decimal]0.020,[decimal]0.015,[decimal]0.018,[decimal]0.020,[decimal]0.022,[decimal]0.024,[decimal]0.025,[decimal]0.025) `
        -NWCRatio @([decimal]0.16,[decimal]0.12,[decimal]0.10,[decimal]0.09,[decimal]0.09,[decimal]0.09,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08) `
        -OtherReinvestmentRatio @([decimal]0.05,[decimal]0.08,[decimal]0.08,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06) `
        -SBCRatio @([decimal]0.030,[decimal]0.035,[decimal]0.040,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.028,[decimal]0.027,[decimal]0.026,[decimal]0.025) `
        -TerminalGrowth ([decimal]0.025)),
    (New-Scenario -Id 'O5' -Name 'Succession Breakdown' -Probability ([decimal]0.05) -ComputeP1 ([decimal]430000) -GraphicsP1 ([decimal]25000) `
        -Period1Components $O5P1Components `
        -ComputeGrowth @([decimal]0.00,[decimal]-0.10,[decimal]-0.08,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.03) `
        -GraphicsGrowth @([decimal]0.00,[decimal]-0.05,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.025,[decimal]0.03,[decimal]0.03,[decimal]0.03) `
        -GrossMargin @([decimal]0.60,[decimal]0.55,[decimal]0.50,[decimal]0.48,[decimal]0.50,[decimal]0.52,[decimal]0.53,[decimal]0.54,[decimal]0.55,[decimal]0.55) `
        -OpexRatio @([decimal]0.22,[decimal]0.25,[decimal]0.28,[decimal]0.30,[decimal]0.28,[decimal]0.27,[decimal]0.26,[decimal]0.25,[decimal]0.25,[decimal]0.25) `
        -TaxRate $TaxPath `
        -DARatio @([decimal]0.015,[decimal]0.016,[decimal]0.017,[decimal]0.018,[decimal]0.019,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020) `
        -CapexRatio @([decimal]0.040,[decimal]0.040,[decimal]0.038,[decimal]0.035,[decimal]0.033,[decimal]0.031,[decimal]0.030,[decimal]0.029,[decimal]0.028,[decimal]0.028) `
        -NWCRatio @([decimal]0.18,[decimal]0.16,[decimal]0.14,[decimal]0.13,[decimal]0.12,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.08) `
        -OtherReinvestmentRatio @([decimal]0.04,[decimal]0.05,[decimal]0.06,[decimal]0.07,[decimal]0.07,[decimal]0.07,[decimal]0.07,[decimal]0.07,[decimal]0.07,[decimal]0.07) `
        -SBCRatio @([decimal]0.035,[decimal]0.040,[decimal]0.045,[decimal]0.045,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.028,[decimal]0.026,[decimal]0.025) `
        -TerminalGrowth ([decimal]0.03))
)

function Get-Ratio {
    param([decimal[]]$Array, [int]$Index, [bool]$HoldYear5Ratios)
    if ($HoldYear5Ratios -and $Index -ge 5) { return [decimal]$Array[4] }
    return [decimal]$Array[$Index]
}

function Evaluate-Scenario {
    param(
        [pscustomobject]$Scenario,
        [decimal]$DiscountRate = $HurdleRate,
        [bool]$ZeroNetBorrowing = $false,
        [bool]$HoldYear5Ratios = $false
    )

    $period1ComponentSum = [decimal]0
    foreach ($component in $Scenario.Period1Components) { $period1ComponentSum += [decimal]$component }
    if ($period1ComponentSum -ne ([decimal]$Scenario.ComputeP1 + [decimal]$Scenario.GraphicsP1)) {
        throw "Period-1 components do not sum to segment revenue for $($Scenario.Id)."
    }

    $rows = [System.Collections.Generic.List[object]]::new()
    $computeRevenue = [decimal]$Scenario.ComputeP1
    $graphicsRevenue = [decimal]$Scenario.GraphicsP1
    $openingNWCForYear = $OpeningNWC
    $openingLongForYear = $OpeningLongCapital
    $openingSupportForYear = $OpeningSupportAssets
    $openingICForYear = $OpeningInvestedCapital
    $openingDebtForYear = $OpeningDebt
    $discountDenominator = [decimal]1
    $pvExplicit = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $computeRevenue *= ([decimal]1 + [decimal]$Scenario.ComputeGrowth[$i - 1])
            $graphicsRevenue *= ([decimal]1 + [decimal]$Scenario.GraphicsGrowth[$i - 1])
        }
        $revenue = $computeRevenue + $graphicsRevenue
        $grossMargin = Get-Ratio $Scenario.GrossMargin $i $HoldYear5Ratios
        $opexRatio = Get-Ratio $Scenario.OpexRatio $i $HoldYear5Ratios
        $taxRate = Get-Ratio $Scenario.TaxRate $i $HoldYear5Ratios
        $daRatio = Get-Ratio $Scenario.DARatio $i $HoldYear5Ratios
        $capexRatio = Get-Ratio $Scenario.CapexRatio $i $HoldYear5Ratios
        $nwcRatio = Get-Ratio $Scenario.NWCRatio $i $HoldYear5Ratios
        $otherRatio = Get-Ratio $Scenario.OtherReinvestmentRatio $i $HoldYear5Ratios
        $sbcRatio = Get-Ratio $Scenario.SBCRatio $i $HoldYear5Ratios

        $grossProfit = $revenue * $grossMargin
        $opex = $revenue * $opexRatio
        $ebit = $grossProfit - $opex
        $interestExpense = $openingDebtForYear * $InterestRates[$i]
        $pretaxIncome = $ebit - $interestExpense
        $tax = if ($pretaxIncome -gt [decimal]0) { $pretaxIncome * $taxRate } else { [decimal]0 }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $endingNWC = $revenue * $nwcRatio
        $wcInvestment = $endingNWC - $openingNWCForYear
        $otherReinvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $LeverageShare * $netInvestment }
        $endingDebt = $openingDebtForYear + $netBorrowing
        if ($endingDebt -lt [decimal]0) {
            $endingDebt = [decimal]0
            $netBorrowing = -$openingDebtForYear
        }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $endingLongCapital = $openingLongForYear + $capex - $da
        $endingSupportAssets = $openingSupportForYear + $otherReinvestment
        $endingIC = $endingNWC + $endingLongCapital + $endingSupportAssets
        $icCheck = $openingICForYear + $netInvestment
        if ([math]::Abs([decimal]($endingIC - $icCheck)) -gt [decimal]0.0001) { throw "Operating balance sheet failed to roll for $($Scenario.Id), year $($i+1)." }

        $discountDenominator *= ([decimal]1 + $DiscountRate)
        $discountFactor = [decimal]1 / $discountDenominator
        $pvOwnerCash = $ownerCash * $discountFactor
        $pvExplicit += $pvOwnerCash
        $periodEnd = $ValuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')

        $row = [pscustomobject]@{
            Period = $i + 1; EndDate = $periodEnd
            ComputeRevenue = $computeRevenue; GraphicsRevenue = $graphicsRevenue; Revenue = $revenue
            GrossMargin = $grossMargin; OpexRatio = $opexRatio; OperatingMargin = $grossMargin - $opexRatio
            EBIT = $ebit; Interest = $interestExpense; PretaxIncome = $pretaxIncome; TaxRate = $taxRate; Tax = $tax
            NetIncome = $netIncome; SBC = $revenue * $sbcRatio; DA = $da; Capex = $capex
            EndingNWC = $endingNWC; WCInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash
            OwnerCashMargin = $ownerCash / $revenue; DiscountFactor = $discountFactor; PVOwnerCash = $pvOwnerCash
            LongOperatingCapital = $endingLongCapital; SupportAssets = $endingSupportAssets
            InvestedCapital = $endingIC; Debt = $endingDebt
            NOPAT = $ebit * ([decimal]1 - $taxRate)
        }
        $rows.Add($row)
        $openingNWCForYear = $endingNWC
        $openingLongForYear = $endingLongCapital
        $openingSupportForYear = $endingSupportAssets
        $openingICForYear = $endingIC
        $openingDebtForYear = $endingDebt
    }

    $last = $rows[9]
    $g = [decimal]$Scenario.TerminalGrowth
    $terminalComputeRevenue = $last.ComputeRevenue * ([decimal]1 + $g)
    $terminalGraphicsRevenue = $last.GraphicsRevenue * ([decimal]1 + $g)
    $terminalRevenue = $terminalComputeRevenue + $terminalGraphicsRevenue
    $terminalGrossMargin = Get-Ratio $Scenario.GrossMargin 9 $HoldYear5Ratios
    $terminalOpexRatio = Get-Ratio $Scenario.OpexRatio 9 $HoldYear5Ratios
    $terminalTaxRate = Get-Ratio $Scenario.TaxRate 9 $HoldYear5Ratios
    $terminalDARatio = Get-Ratio $Scenario.DARatio 9 $HoldYear5Ratios
    $terminalCapexRatio = Get-Ratio $Scenario.CapexRatio 9 $HoldYear5Ratios
    $terminalNWCRatio = Get-Ratio $Scenario.NWCRatio 9 $HoldYear5Ratios
    $terminalOtherRatio = Get-Ratio $Scenario.OtherReinvestmentRatio 9 $HoldYear5Ratios
    $terminalEBIT = $terminalRevenue * ($terminalGrossMargin - $terminalOpexRatio)
    $terminalInterest = $last.Debt * $TerminalInterestRate
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * $terminalTaxRate } else { [decimal]0 }
    $terminalNI = $terminalPretax - $terminalTax
    $terminalDA = $terminalRevenue * $terminalDARatio
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalNWC = $terminalRevenue * $terminalNWCRatio
    $terminalWCInvestment = $terminalNWC - $last.EndingNWC
    $terminalOtherReinvestment = $terminalRevenue * $terminalOtherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $LeverageShare * $terminalNetInvestment }
    $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    $pvTerminal = $terminalValue / $discountDenominator
    $operatingEquityPV = $pvExplicit + $pvTerminal
    $unflooredEquityValue = $operatingEquityPV + $ExcessAssets
    $equityValue = if ($unflooredEquityValue -gt [decimal]0) { $unflooredEquityValue } else { [decimal]0 }
    $perShare = $equityValue / $DilutedShares
    $unflooredPerShare = $unflooredEquityValue / $DilutedShares
    $terminalNOPAT = $terminalEBIT * ([decimal]1 - $terminalTaxRate)
    $terminalReinvestmentRate = if ($terminalNOPAT -ne [decimal]0) { $terminalNetInvestment / $terminalNOPAT } else { $null }
    $impliedRONIC = if ($null -ne $terminalReinvestmentRate -and $terminalReinvestmentRate -ne [decimal]0) { $g / $terminalReinvestmentRate } else { $null }
    $balanceSheetRONIC = ($terminalNOPAT - $last.NOPAT) / $terminalNetInvestment
    $terminalIC = $last.InvestedCapital + $terminalNetInvestment
    $terminalROIC = $terminalNOPAT / (($last.InvestedCapital + $terminalIC) / [decimal]2)

    [pscustomobject]@{
        Scenario = $Scenario; Rows = $rows
        PVExplicit = $pvExplicit; TerminalValue = $terminalValue; PVTerminal = $pvTerminal
        OperatingEquityPV = $operatingEquityPV; UnflooredEquityValue = $unflooredEquityValue
        EquityValue = $equityValue; PerShare = $perShare; UnflooredPerShare = $unflooredPerShare
        Terminal = [pscustomobject]@{
            Revenue = $terminalRevenue; GrossMargin = $terminalGrossMargin
            OperatingMargin = $terminalGrossMargin - $terminalOpexRatio
            NetIncome = $terminalNI; DA = $terminalDA; Capex = $terminalCapex
            NWC = $terminalNWC; WCInvestment = $terminalWCInvestment
            OtherReinvestment = $terminalOtherReinvestment; NetInvestment = $terminalNetInvestment
            NetBorrowing = $terminalNetBorrowing; OwnerCash = $terminalOwnerCash
            ReinvestmentRate = $terminalReinvestmentRate; ImpliedRONIC = $impliedRONIC
            BalanceSheetRONIC = $balanceSheetRONIC; ROIC = $terminalROIC
            InvestedCapital = $terminalIC; Growth = $g
        }
    }
}

function F-Bn([decimal]$Value) { return ('{0:N1}' -f ($Value / [decimal]1000)) }
function F-Pct([decimal]$Value) { return ('{0:P1}' -f $Value) }
function F-PerShare([decimal]$Value) { return ('$' + ('{0:N2}' -f $Value)) }

$Results = [System.Collections.Generic.List[object]]::new()
foreach ($scenario in $Scenarios) {
    $base = Evaluate-Scenario -Scenario $scenario
    $zeroBorrow = Evaluate-Scenario -Scenario $scenario -ZeroNetBorrowing $true
    $lowRate = Evaluate-Scenario -Scenario $scenario -DiscountRate ($HurdleRate - [decimal]0.01)
    $highRate = Evaluate-Scenario -Scenario $scenario -DiscountRate ($HurdleRate + [decimal]0.01)
    $preFade = Evaluate-Scenario -Scenario $scenario -HoldYear5Ratios $true
    $Results.Add([pscustomobject]@{
        Base = $base; ZeroBorrow = $zeroBorrow; LowRate = $lowRate; HighRate = $highRate; PreFade = $preFade
    })
}

Write-Output ("KNOWN_TEST={0}" -f $KnownTest)
Write-Output ("CONSTANTS|r={0}|treasury={1}|erp={2}|IC={3}|L={4}|shares={5}|excess={6}|openingIC={7}" -f $HurdleRate,$Treasury10Y,$ImpliedERP,$OperatingInvestedCapital,$LeverageShare,$DilutedShares,$ExcessAssets,$OpeningInvestedCapital)
Write-Output ("P1_EVIDENCE|runRevenue={0}|runOpMargin={1}|runCapex={2}|runDA={3}|runTax={4}|guideRevenue={5}|guideOpMargin={6}|guideTax={7}|targetProxy={8}" -f $LatestQuarterRevenueAnnualized,$LatestQuarterOperatingMargin,$LatestQuarterCapexAnnualized,$LatestQuarterDAAnnualized,$LatestQuarterTaxRate,$GuidanceRevenueAnnualized,$GuidanceOperatingMargin,$GuidanceTaxRate,$Period1ManagementProxy)

foreach ($result in $Results) {
    $base = $result.Base
    $s = $base.Scenario
    Write-Output ''
    Write-Output ("### {0} {1}" -f $s.Id,$s.Name)
    Write-Output ("VALUE|prob={0}|perShare={1}|unfloored={2}|zeroBorrow={3}|rateMinus100={4}|ratePlus100={5}|preFade={6}|preFadeUnfloored={7}|pvExplicit={8}|pvTerminal={9}" -f $s.Probability,$base.PerShare,$base.UnflooredPerShare,$result.ZeroBorrow.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare,$result.PreFade.PerShare,$result.PreFade.UnflooredPerShare,$base.PVExplicit,$base.PVTerminal)
    Write-Output ("P1_COMPONENTS|remainingQ4FY27={0}|Q1FY28={1}|Q2FY28={2}|Q3FY28={3}|earlyQ4FY28={4}|total={5}" -f $s.Period1Components[0],$s.Period1Components[1],$s.Period1Components[2],$s.Period1Components[3],$s.Period1Components[4],($s.ComputeP1 + $s.GraphicsP1))
    $headers = ($base.Rows | ForEach-Object { 'P{0} {1}' -f $_.Period,$_.EndDate }) -join ' | '
    Write-Output ("| Line | {0} |" -f $headers)
    Write-Output ('|---|' + (($base.Rows | ForEach-Object { '---:' }) -join '|') + '|')
    $scheduleLines = @(
        @{N='Compute & Networking revenue'; F={param($x) F-Bn $x.ComputeRevenue}},
        @{N='Graphics revenue'; F={param($x) F-Bn $x.GraphicsRevenue}},
        @{N='Total revenue'; F={param($x) F-Bn $x.Revenue}},
        @{N='Gross margin'; F={param($x) F-Pct $x.GrossMargin}},
        @{N='Operating margin'; F={param($x) F-Pct $x.OperatingMargin}},
        @{N='EBIT'; F={param($x) F-Bn $x.EBIT}},
        @{N='Interest'; F={param($x) F-Bn $x.Interest}},
        @{N='Tax'; F={param($x) F-Bn $x.Tax}},
        @{N='Net income common'; F={param($x) F-Bn $x.NetIncome}},
        @{N='SBC (memo; no add-back)'; F={param($x) F-Bn $x.SBC}},
        @{N='D&A'; F={param($x) F-Bn $x.DA}},
        @{N='Capex'; F={param($x) F-Bn $x.Capex}},
        @{N='Working-capital investment'; F={param($x) F-Bn $x.WCInvestment}},
        @{N='Other reinvestment'; F={param($x) F-Bn $x.OtherReinvestment}},
        @{N='Net borrowing'; F={param($x) F-Bn $x.NetBorrowing}},
        @{N='Owner cash'; F={param($x) F-Bn $x.OwnerCash}},
        @{N='Owner-cash margin'; F={param($x) F-Pct $x.OwnerCashMargin}},
        @{N='Discount factor'; F={param($x) ('{0:N4}' -f $x.DiscountFactor)}},
        @{N='PV owner cash'; F={param($x) F-Bn $x.PVOwnerCash}},
        @{N='Operating NWC balance'; F={param($x) F-Bn $x.EndingNWC}},
        @{N='Net long operating capital'; F={param($x) F-Bn $x.LongOperatingCapital}},
        @{N='Cumulative support assets'; F={param($x) F-Bn $x.SupportAssets}},
        @{N='Operating invested capital'; F={param($x) F-Bn $x.InvestedCapital}},
        @{N='Debt'; F={param($x) F-Bn $x.Debt}}
    )
    foreach ($line in $scheduleLines) {
        $values = ($base.Rows | ForEach-Object { & $line.F $_ }) -join ' | '
        Write-Output ("| {0} | {1} |" -f $line.N,$values)
    }
    $t = $base.Terminal
    Write-Output ("TERMINAL|revenue={0}|grossMargin={1}|opMargin={2}|NI={3}|DA={4}|capex={5}|NWC={6}|wcInv={7}|otherInv={8}|netInv={9}|netBorrow={10}|ownerCash={11}|reinvRate={12}|impliedRONIC={13}|bsRONIC={14}|ROIC={15}|IC={16}|g={17}" -f $t.Revenue,$t.GrossMargin,$t.OperatingMargin,$t.NetIncome,$t.DA,$t.Capex,$t.NWC,$t.WCInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.ReinvestmentRate,$t.ImpliedRONIC,$t.BalanceSheetRONIC,$t.ROIC,$t.InvestedCapital,$t.Growth)
}

$ProbabilitySum = [decimal]0
$WeightedValue = [decimal]0
foreach ($result in $Results) {
    $reconstructed = ($result.Base.PVExplicit + $result.Base.PVTerminal + $ExcessAssets) / $DilutedShares
    if ([math]::Abs([decimal]($reconstructed - $result.Base.PerShare)) -gt [decimal]0.0000001) {
        throw "Valuation reconstruction failed for $($result.Base.Scenario.Id)."
    }
    if ($result.Base.Scenario.TerminalGrowth -ge $HurdleRate) {
        throw "Terminal growth is not below the hurdle rate for $($result.Base.Scenario.Id)."
    }
    $ProbabilitySum += $result.Base.Scenario.Probability
    $WeightedValue += $result.Base.Scenario.Probability * $result.Base.PerShare
    Write-Output ("WEIGHTED|id={0}|probability={1}|perShare={2}|contribution={3}" -f $result.Base.Scenario.Id,$result.Base.Scenario.Probability,$result.Base.PerShare,($result.Base.Scenario.Probability * $result.Base.PerShare))
}
if ($ProbabilitySum -ne [decimal]1) { throw "Outcome probabilities sum to $ProbabilitySum, not 1." }
Write-Output ''
Write-Output ("TOTAL|probability={0}|weightedPerShare={1}" -f $ProbabilitySum,$WeightedValue)
