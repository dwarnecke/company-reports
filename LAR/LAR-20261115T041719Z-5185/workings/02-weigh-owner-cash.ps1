$ErrorActionPreference = 'Stop'

# Lithium Argentina AG — weigh-stage arithmetic
# Units are US$ millions except per-tonne data, tonnes, margins and probabilities.
# Inputs are sourced or explicitly labelled judgments in the accompanying report.

# Decimal arithmetic check required by the analytical policy.
$test = [decimal]1 / [decimal]8
if ($test -ne [decimal]0.125) { throw 'Decimal arithmetic check failed.' }

function Show-Bridge {
    param(
        [string]$Name,
        [decimal]$NetIncome,
        [decimal]$DA,
        [decimal]$Capex,
        [decimal]$WorkingCapitalAndOtherOperatingInvestment,
        [decimal]$OtherReinvestment,
        [decimal]$NetBorrowing,
        [decimal]$Revenue
    )
    $ownerCash = $NetIncome + $DA - $Capex - $WorkingCapitalAndOtherOperatingInvestment - $OtherReinvestment + $NetBorrowing
    $margin = $ownerCash / $Revenue
    [pscustomobject]@{
        Case = $Name
        NetIncome = $NetIncome
        DA = $DA
        Capex = $Capex
        WCAndOtherOperatingInvestment = $WorkingCapitalAndOtherOperatingInvestment
        OtherReinvestment = $OtherReinvestment
        NetBorrowing = $NetBorrowing
        OwnerCash = $ownerCash
        Revenue = $Revenue
        OwnerCashMargin = $margin
    }
}

# 9M 2026 Minera Exar disclosed data.
$exarNetIncome9m = [decimal]113.061
$exarDA9m = [decimal]47.700 # Q1 $16.1m + Q2 $15.0m + Q3 $16.6m
$exarCFO9m = [decimal]272.552
$exarCapex9m = [decimal]6.465
$exarCapitalizedInterestSettlement9m = [decimal]36.146
$exarRevenue9m = [decimal]526.797

# The filing gives only a summarized Exar cash-flow statement. This residual combines
# working-capital investment/release and other operating adjustments; it is not a pure WC line.
$impliedWcAndOther9m = $exarNetIncome9m + $exarDA9m - $exarCFO9m

# Balance-change proxy for net borrowing: third-party debt increase plus reductions in
# Exar Capital and PGCo loans. It can include accrued-interest/FX effects and is labelled a proxy.
$thirdPartyNetBorrowing9m = [decimal]357.570 - [decimal]292.690
$exarCapitalNetBorrowing9m = [decimal]845.291 - [decimal]911.338
$pgcoNetBorrowing9m = [decimal]0 - [decimal]71.537
$allDebtNetBorrowingProxy9m = $thirdPartyNetBorrowing9m + $exarCapitalNetBorrowing9m + $pgcoNetBorrowing9m

$actualBridge = Show-Bridge -Name 'Exar 9M 2026 disclosed-balance proxy' `
    -NetIncome $exarNetIncome9m -DA $exarDA9m -Capex $exarCapex9m `
    -WorkingCapitalAndOtherOperatingInvestment $impliedWcAndOther9m `
    -OtherReinvestment $exarCapitalizedInterestSettlement9m `
    -NetBorrowing $allDebtNetBorrowingProxy9m -Revenue $exarRevenue9m

# Approximate common-attributable cash claim: 49% of Exar bridge less parent continuing
# operating cash use. This is a sizing reference, not distributable cash or a valuation input.
$cashAllocationShare = [decimal]0.49
$parentContinuingCashOverhead9m = [decimal]20.240
$larAttributedOwnerCashProxy9m = ($actualBridge.OwnerCash * $cashAllocationShare) - $parentContinuingCashOverhead9m
$larAttributedRevenueProxy9m = $exarRevenue9m * $cashAllocationShare
$larAttributedMarginProxy9m = $larAttributedOwnerCashProxy9m / $larAttributedRevenueProxy9m

# Mature operating-path sizing. These are transparent judgments anchored to company data:
# Stage 1: 40kt, Q3 C2 cost rounded to $6,700/t, $23.7m annual sustaining capex.
# Stage 2: 45kt, $5,006/t technical-study opex plus $494/t selling/royalty allowance,
# $378m / 40 years sustaining capex, 50% debt-funded initial capital at 7% cash interest.
# PPG Stage 1: 50kt, $5,351/t disclosed AISC, 70% debt on $1.1bn at 7% cash interest.
# Cash tax is 25% on positive cash earnings after D&A and interest; working capital and
# net borrowing are zero in mature steady state. Parent overhead is $27m annually.
$stage1Volume = [decimal]40000
$stage1CashCostPerTonne = [decimal]6700
$stage1DA = [decimal]64
$stage1ThirdPartyInterest = [decimal]25
$stage1SustainingCapex = [decimal]23.7

$stage2Volume = [decimal]45000
$stage2CashCostPerTonne = [decimal]5500
$stage2DA = [decimal]50
$stage2ThirdPartyInterest = ([decimal]1013.676 * [decimal]0.50 * [decimal]0.07)
$stage2SustainingCapex = [decimal]378 / [decimal]40

$ppg1Volume = [decimal]50000
$ppg1AiscPerTonne = [decimal]5351
$ppg1DA = [decimal]55
$ppg1ThirdPartyInterest = [decimal]1100 * [decimal]0.70 * [decimal]0.07

$taxRate = [decimal]0.25
$larCauchariEconomicShare = [decimal]0.448
$larPpgShare = [decimal]0.33
$parentAnnualCashOverhead = [decimal]27

function Get-MatureOwnerCash {
    param(
        [decimal]$Price,
        [decimal]$Volume,
        [decimal]$CashCostPerTonne,
        [decimal]$DA,
        [decimal]$CashInterest,
        [decimal]$SustainingCapex
    )
    $revenue = $Price * $Volume / [decimal]1000000
    $cashCosts = $CashCostPerTonne * $Volume / [decimal]1000000
    $ebitda = $revenue - $cashCosts
    $taxableIncome = $ebitda - $DA - $CashInterest
    $cashTax = if ($taxableIncome -gt 0) { $taxableIncome * $taxRate } else { [decimal]0 }
    # Equivalent policy bridge in mature state:
    # NI=(EBITDA-D&A-interest-tax); +D&A; -sustaining capex; WC=0; other=0; net borrowing=0.
    $netIncome = $ebitda - $DA - $CashInterest - $cashTax
    $ownerCash = $netIncome + $DA - $SustainingCapex
    [pscustomobject]@{
        Revenue = $revenue
        NetIncome = $netIncome
        DA = $DA
        SustainingCapex = $SustainingCapex
        CashTax = $cashTax
        OwnerCash = $ownerCash
        OwnerCashMargin = $ownerCash / $revenue
    }
}

$prices = @([decimal]10000, [decimal]16000, [decimal]18000)
$matureCases = foreach ($price in $prices) {
    $s1 = Get-MatureOwnerCash -Price $price -Volume $stage1Volume -CashCostPerTonne $stage1CashCostPerTonne -DA $stage1DA -CashInterest $stage1ThirdPartyInterest -SustainingCapex $stage1SustainingCapex
    $s2 = Get-MatureOwnerCash -Price $price -Volume $stage2Volume -CashCostPerTonne $stage2CashCostPerTonne -DA $stage2DA -CashInterest $stage2ThirdPartyInterest -SustainingCapex $stage2SustainingCapex
    $ppg = Get-MatureOwnerCash -Price $price -Volume $ppg1Volume -CashCostPerTonne $ppg1AiscPerTonne -DA $ppg1DA -CashInterest $ppg1ThirdPartyInterest -SustainingCapex 0

    # The 10kt module uses a different adsorption process and has no disclosed capex.
    # This sensitivity mechanically scales the 45kt study only to show order of magnitude;
    # it is not a company estimate or a module feasibility case.
    $moduleScale = [decimal]10 / [decimal]45
    $moduleMechanicalInterest = ([decimal]1013.676 * $moduleScale * [decimal]0.50 * [decimal]0.07)
    $module = Get-MatureOwnerCash -Price $price -Volume ([decimal]10000) `
        -CashCostPerTonne $stage2CashCostPerTonne -DA ($stage2DA * $moduleScale) `
        -CashInterest $moduleMechanicalInterest -SustainingCapex ($stage2SustainingCapex * $moduleScale)

    $larS1Revenue = $s1.Revenue * $larCauchariEconomicShare
    $larS1OwnerCash = ($s1.OwnerCash * $larCauchariEconomicShare) - $parentAnnualCashOverhead
    $larS1Margin = $larS1OwnerCash / $larS1Revenue

    $larCauchariFullRevenue = ($s1.Revenue + $s2.Revenue) * $larCauchariEconomicShare
    $larCauchariFullOwnerCash = (($s1.OwnerCash + $s2.OwnerCash) * $larCauchariEconomicShare) - $parentAnnualCashOverhead
    $larCauchariFullMargin = $larCauchariFullOwnerCash / $larCauchariFullRevenue

    $larModuleRevenue = ($s1.Revenue + $module.Revenue) * $larCauchariEconomicShare
    $larModuleOwnerCash = (($s1.OwnerCash + $module.OwnerCash) * $larCauchariEconomicShare) - $parentAnnualCashOverhead
    $larModuleMargin = $larModuleOwnerCash / $larModuleRevenue

    $larPpgFirstRevenue = ($s1.Revenue * $larCauchariEconomicShare) + ($ppg.Revenue * $larPpgShare)
    $larPpgFirstOwnerCash = ($s1.OwnerCash * $larCauchariEconomicShare) + ($ppg.OwnerCash * $larPpgShare) - $parentAnnualCashOverhead
    $larPpgFirstMargin = $larPpgFirstOwnerCash / $larPpgFirstRevenue

    $larDualRevenue = (($s1.Revenue + $s2.Revenue) * $larCauchariEconomicShare) + ($ppg.Revenue * $larPpgShare)
    $larDualOwnerCash = (($s1.OwnerCash + $s2.OwnerCash) * $larCauchariEconomicShare) + ($ppg.OwnerCash * $larPpgShare) - $parentAnnualCashOverhead
    $larDualMargin = $larDualOwnerCash / $larDualRevenue

    [pscustomobject]@{
        PricePerTonne = $price
        Stage1ProjectMargin = $s1.OwnerCashMargin
        Stage1LARAfterParentMargin = $larS1Margin
        ModuleLARAfterParentMargin = $larModuleMargin
        FullCauchariLARAfterParentMargin = $larCauchariFullMargin
        PPGFirstLARAfterParentMargin = $larPpgFirstMargin
        DualBuildLARAfterParentMargin = $larDualMargin
        Stage1LAROwnerCash = $larS1OwnerCash
        ModuleLAROwnerCash = $larModuleOwnerCash
        FullCauchariLAROwnerCash = $larCauchariFullOwnerCash
        PPGFirstLAROwnerCash = $larPpgFirstOwnerCash
        DualBuildLAROwnerCash = $larDualOwnerCash
    }
}

# Mechanical capital exposure, not a forecast of financing or value.
$stage2GrossInitialCapex = [decimal]1013.676
$stage2LarFundingAt49 = $stage2GrossInitialCapex * [decimal]0.49
$moduleMechanicalGrossCapex = $stage2GrossInitialCapex * ([decimal]10 / [decimal]45)
$moduleLarFundingAt49 = $moduleMechanicalGrossCapex * [decimal]0.49
$ppgStage1GrossInitialCapex = [decimal]1100
$ppgStage1LarFundingAt33 = $ppgStage1GrossInitialCapex * [decimal]0.33
$dualHeadlineLarFunding = $stage2LarFundingAt49 + $ppgStage1LarFundingAt33

# Final unconditional probability judgments.
$probabilities = [ordered]@{
    O1_SteadyHarvest = [decimal]0.18
    O2_ModularGrowth = [decimal]0.27
    O3_CauchariBuildout = [decimal]0.14
    O4_PPGFirst = [decimal]0.13
    O5_DualBuildout = [decimal]0.18
    O6_OperatingImpairment = [decimal]0.08
    O7_FinancialRestructuring = [decimal]0.02
}
$probabilitySum = [decimal]0
foreach ($value in $probabilities.Values) { $probabilitySum += $value }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) { throw "Probability sum failed: $probabilitySum" }

'DECIMAL TEST'
$test
'9M 2026 EXAR OWNER-CASH BRIDGE PROXY'
$actualBridge | Format-List
'LAR-ATTRIBUTABLE 9M PROXY'
[pscustomobject]@{
    OwnerCash = $larAttributedOwnerCashProxy9m
    AttributedRevenue = $larAttributedRevenueProxy9m
    OwnerCashMargin = $larAttributedMarginProxy9m
} | Format-List
'MATURE OWNER-CASH PATH SIZING'
$matureCases | Format-Table -AutoSize
'MECHANICAL CAPITAL EXPOSURE'
[pscustomobject]@{
    ModuleGross = $moduleMechanicalGrossCapex
    ModuleLAR49 = $moduleLarFundingAt49
    Stage2Gross = $stage2GrossInitialCapex
    Stage2LAR49 = $stage2LarFundingAt49
    PPGStage1Gross = $ppgStage1GrossInitialCapex
    PPGStage1LAR33 = $ppgStage1LarFundingAt33
    DualHeadlineLAR = $dualHeadlineLarFunding
} | Format-List
'PROBABILITIES'
$probabilities.GetEnumerator() | ForEach-Object { [pscustomobject]@{ Outcome = $_.Key; Probability = $_.Value } } | Format-Table -AutoSize
"Probability sum: $probabilitySum"
