Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions unless otherwise stated.
# Sources: Nebius Group N.V. 2025 Form 20-F and Q3 2026 Form 6-K exhibits.
# TTM is FY2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.

$FY2023 = [ordered]@{
    Revenue = [decimal]9.8
    OperatingIncome = [decimal]-285.7
    NetIncomeContinuing = [decimal]-299.0
    TotalNetIncome = [decimal]265.9
    DepreciationAmortization = [decimal]29.3
    CapexPPEAndIntangibles = [decimal]82.9
    PurchasedIntangiblesIncludedInCapex = [decimal]3.7
    ShareBasedCompensation = [decimal]28.8
    OperatingCashFlowContinuing = [decimal]-222.0
}
$FY2024 = [ordered]@{
    Revenue = [decimal]91.5
    OperatingIncome = [decimal]-399.6
    NetIncomeContinuing = [decimal]-352.0
    TotalNetIncome = [decimal]-641.4
    DepreciationAmortization = [decimal]77.1
    CapexPPEAndIntangibles = [decimal]807.5
    PurchasedIntangiblesIncludedInCapex = [decimal]2.7
    ShareBasedCompensation = [decimal]54.5
    OperatingCashFlowContinuing = [decimal]-269.9
}
$FY2025 = [ordered]@{
    Revenue = [decimal]529.8
    OperatingIncome = [decimal]-611.7
    NetIncomeContinuing = [decimal]9.8
    TotalNetIncome = [decimal]82.5
    DepreciationAmortization = [decimal]417.9
    CapexPPEAndIntangibles = [decimal]4066.0
    PurchasedIntangiblesIncludedInCapex = [decimal]1.7
    ShareBasedCompensation = [decimal]83.2
    OperatingCashFlowContinuing = [decimal]401.9
}
$NineMonths2025 = [ordered]@{
    Revenue = [decimal]302.1
    OperatingIncome = [decimal]-361.7
    NetIncomeContinuing = [decimal]278.6
    TotalNetIncome = [decimal]351.3
    DepreciationAmortization = [decimal]223.3
    CapexPPEAndIntangibles = [decimal]2010.0
    PurchasedIntangiblesIncludedInCapex = [decimal]1.4
    ShareBasedCompensation = [decimal]58.3
    OperatingCashFlowContinuing = [decimal]-432.4
}
$NineMonths2026 = [ordered]@{
    Revenue = [decimal]1962.1
    OperatingIncome = [decimal]-253.5
    NetIncomeContinuing = [decimal]393.3
    TotalNetIncome = [decimal]393.3
    DepreciationAmortization = [decimal]826.4
    CapexPPEAndIntangibles = [decimal]15430.7
    PurchasedIntangiblesIncludedInCapex = [decimal]20.4
    ShareBasedCompensation = [decimal]196.5
    OperatingCashFlowContinuing = [decimal]4231.1
}

# Cash-flow statement signs: positive values are cash sources; negative values are uses.
$WorkingCapitalCashEffects = [ordered]@{
    FY2023 = [decimal[]]@(2.3, -5.6, 1.5, 1.9, -7.8, 6.8)
    FY2024 = [decimal[]]@(-9.8, -14.8, -28.0, 10.0, -23.7, -6.1)
    FY2025 = [decimal[]]@(-714.6, -17.8, -29.0, 1565.8, -339.2, -101.8)
    NineMonths2025 = [decimal[]]@(-81.8, -5.9, -54.4, -0.7, -172.3, -109.0)
    NineMonths2026 = [decimal[]]@(-3333.9, -119.0, -116.4, 7829.0, -842.3, -32.8)
}
$DeferredRevenueCashEffectIndex = 3

# Other reinvestment.
$StrategicEquityInvestmentFY2025 = [decimal](42.7 + 50.0)
$AcquisitionConsiderationTTM = [decimal](189.4 + 97.4 + 331.4)
$AcquisitionCashPaidNetTTM = [decimal]251.6
$ClickHouseRevaluationGainFY2025 = [decimal]598.9
$ClickHouseRevaluationGainNineMonths2025 = [decimal]597.4
$ClickHouseRevaluationGainNineMonths2026 = [decimal]780.6
$StrategicPartnershipRevenueNineMonths2026 = [decimal]409.1
$StrategicPartnershipRevenueQ32026 = [decimal]325.1
$UsefulLifeEstimateDandAReductionNineMonths2026 = [decimal]129.2
$FY2025SegmentAdjustedEBITDA = [decimal]-64.9
$FY2025DandAReconciliation = [decimal]-417.9
$FY2025SBCReconciliation = [decimal]-83.2
$FY2025OneOffReconciliation = [decimal]-45.7
$NebiusRevenueFY2025 = [decimal]480.3
$NebiusRevenueNineMonths2025 = [decimal]266.2
$NebiusRevenueNineMonths2026 = [decimal]1938.4

# September 30, 2026 capital structure.
$LegalOrdinarySharesMillions = [decimal]292.902405
$PreFundedWarrantSharesMillions = [decimal]21.065936
$UnvestedRSUsMillions = [decimal]5.493478
$OptionsOutstandingMillions = [decimal]6.735333
$OptionWeightedAverageStrike = [decimal]90.18
$ReferenceSharePrice = [decimal]97.80
$InTheMoneyJuneNoteSharesMillions = [decimal]3.401353
$DebtCarryingAmount = [decimal]14162.8
$DebtContractualAccretedPrincipal = [decimal]16478.0
$CashAndCashEquivalents = [decimal]7425.6
$RestrictedCash = [decimal]1215.5

function Get-TTM {
    param([decimal]$FiscalYear, [decimal]$CurrentNineMonths, [decimal]$PriorNineMonths)
    return $FiscalYear + $CurrentNineMonths - $PriorNineMonths
}

function Get-Sum {
    param([decimal[]]$Values)
    [decimal]$Total = 0
    foreach ($Value in $Values) { $Total += $Value }
    return $Total
}

function Get-ExDeferredRevenueCashEffect {
    param([decimal[]]$Values)
    [decimal]$Total = 0
    for ($Index = 0; $Index -lt $Values.Count; $Index++) {
        if ($Index -ne $DeferredRevenueCashEffectIndex) { $Total += $Values[$Index] }
    }
    return $Total
}

# Small known decimal-arithmetic check required by the stage policy.
[decimal]$KnownCheck = [decimal]1.25 + [decimal]2.75
if ($KnownCheck -ne [decimal]4.00) { throw 'Decimal arithmetic check failed.' }

$TTM = [ordered]@{}
foreach ($Line in $FY2025.Keys) {
    $TTM[$Line] = Get-TTM $FY2025[$Line] $NineMonths2026[$Line] $NineMonths2025[$Line]
}

$WorkingCapitalInvestment = [ordered]@{
    FY2023 = -(Get-Sum $WorkingCapitalCashEffects.FY2023)
    FY2024 = -(Get-Sum $WorkingCapitalCashEffects.FY2024)
    FY2025 = -(Get-Sum $WorkingCapitalCashEffects.FY2025)
    TTM = -(Get-TTM (Get-Sum $WorkingCapitalCashEffects.FY2025) (Get-Sum $WorkingCapitalCashEffects.NineMonths2026) (Get-Sum $WorkingCapitalCashEffects.NineMonths2025))
}
$WorkingCapitalInvestmentExDeferredRevenueTTM = -(Get-TTM `
    (Get-ExDeferredRevenueCashEffect $WorkingCapitalCashEffects.FY2025) `
    (Get-ExDeferredRevenueCashEffect $WorkingCapitalCashEffects.NineMonths2026) `
    (Get-ExDeferredRevenueCashEffect $WorkingCapitalCashEffects.NineMonths2025))

$BasicEquivalentShares = $LegalOrdinarySharesMillions + $PreFundedWarrantSharesMillions
[decimal]$IncrementalOptionShares = 0
if ($ReferenceSharePrice -gt $OptionWeightedAverageStrike) {
    $IncrementalOptionShares = $OptionsOutstandingMillions * ($ReferenceSharePrice - $OptionWeightedAverageStrike) / $ReferenceSharePrice
}
$CurrentPriceDilutedProxy = $BasicEquivalentShares + $UnvestedRSUsMillions + $IncrementalOptionShares + $InTheMoneyJuneNoteSharesMillions
$NetDebtCashOnly = $DebtCarryingAmount - $CashAndCashEquivalents
$NetDebtIncludingRestrictedCash = $DebtCarryingAmount - $CashAndCashEquivalents - $RestrictedCash
$ClickHouseRevaluationGainTTM = Get-TTM $ClickHouseRevaluationGainFY2025 $ClickHouseRevaluationGainNineMonths2026 $ClickHouseRevaluationGainNineMonths2025
$FY2025UnallocatedReconciliation = $FY2025DandAReconciliation + $FY2025SBCReconciliation + $FY2025OneOffReconciliation
$NebiusRevenueTTM = Get-TTM $NebiusRevenueFY2025 $NebiusRevenueNineMonths2026 $NebiusRevenueNineMonths2025

Write-Output ('Known decimal check: 1.25 + 2.75 = {0:N2}' -f $KnownCheck)
Write-Output ''
Write-Output 'Baseline income, reinvestment, and cash flow (USD millions)'
$Rows = @(
    [pscustomobject]@{ Line='Revenue'; TTM=$TTM.Revenue; FY2025=$FY2025.Revenue; FY2024=$FY2024.Revenue; FY2023=$FY2023.Revenue },
    [pscustomobject]@{ Line='Operating income / (loss)'; TTM=$TTM.OperatingIncome; FY2025=$FY2025.OperatingIncome; FY2024=$FY2024.OperatingIncome; FY2023=$FY2023.OperatingIncome },
    [pscustomobject]@{ Line='Net income / (loss), continuing operations'; TTM=$TTM.NetIncomeContinuing; FY2025=$FY2025.NetIncomeContinuing; FY2024=$FY2024.NetIncomeContinuing; FY2023=$FY2023.NetIncomeContinuing },
    [pscustomobject]@{ Line='Total net income / (loss), incl. discontinued operations'; TTM=$TTM.TotalNetIncome; FY2025=$FY2025.TotalNetIncome; FY2024=$FY2024.TotalNetIncome; FY2023=$FY2023.TotalNetIncome },
    [pscustomobject]@{ Line='Depreciation and amortization'; TTM=$TTM.DepreciationAmortization; FY2025=$FY2025.DepreciationAmortization; FY2024=$FY2024.DepreciationAmortization; FY2023=$FY2023.DepreciationAmortization },
    [pscustomobject]@{ Line='Capex: PPE plus purchased intangibles'; TTM=$TTM.CapexPPEAndIntangibles; FY2025=$FY2025.CapexPPEAndIntangibles; FY2024=$FY2024.CapexPPEAndIntangibles; FY2023=$FY2023.CapexPPEAndIntangibles },
    [pscustomobject]@{ Line='Purchased intangibles (included in capex)'; TTM=$TTM.PurchasedIntangiblesIncludedInCapex; FY2025=$FY2025.PurchasedIntangiblesIncludedInCapex; FY2024=$FY2024.PurchasedIntangiblesIncludedInCapex; FY2023=$FY2023.PurchasedIntangiblesIncludedInCapex },
    [pscustomobject]@{ Line='Working-capital investment (reported; positive = cash use)'; TTM=$WorkingCapitalInvestment.TTM; FY2025=$WorkingCapitalInvestment.FY2025; FY2024=$WorkingCapitalInvestment.FY2024; FY2023=$WorkingCapitalInvestment.FY2023 },
    [pscustomobject]@{ Line='Share-based compensation'; TTM=$TTM.ShareBasedCompensation; FY2025=$FY2025.ShareBasedCompensation; FY2024=$FY2024.ShareBasedCompensation; FY2023=$FY2023.ShareBasedCompensation },
    [pscustomobject]@{ Line='Operating cash flow, continuing operations'; TTM=$TTM.OperatingCashFlowContinuing; FY2025=$FY2025.OperatingCashFlowContinuing; FY2024=$FY2024.OperatingCashFlowContinuing; FY2023=$FY2023.OperatingCashFlowContinuing }
)
$Rows | Format-Table -AutoSize

Write-Output ('TTM working-capital investment excluding deferred-revenue financing: {0:N1}' -f $WorkingCapitalInvestmentExDeferredRevenueTTM)
Write-Output ('TTM acquisition consideration: {0:N1}; cash paid net of cash acquired: {1:N1}' -f $AcquisitionConsiderationTTM, $AcquisitionCashPaidNetTTM)
Write-Output ('FY2025 strategic equity investments: {0:N1}' -f $StrategicEquityInvestmentFY2025)
Write-Output ('TTM ClickHouse revaluation gain: {0:N1}' -f $ClickHouseRevaluationGainTTM)
Write-Output ('9M 2026 strategic-partnership revenue: {0:N1}; Q3 portion: {1:N1}' -f $StrategicPartnershipRevenueNineMonths2026, $StrategicPartnershipRevenueQ32026)
Write-Output ('9M 2026 D&A reduction from useful-life estimate change: {0:N1}' -f $UsefulLifeEstimateDandAReductionNineMonths2026)
Write-Output ('FY2025 unallocated/reconciling operating loss: {0:N1}; consolidated operating loss check: {1:N1}' -f $FY2025UnallocatedReconciliation, ($FY2025SegmentAdjustedEBITDA + $FY2025UnallocatedReconciliation))
Write-Output ('TTM Nebius AI cloud revenue: {0:N1}' -f $NebiusRevenueTTM)
Write-Output ''
Write-Output 'September 30, 2026 capital structure'
Write-Output ('Legal ordinary shares outstanding (millions): {0:N6}' -f $LegalOrdinarySharesMillions)
Write-Output ('Basic-equivalent shares incl. pre-funded NVIDIA warrant (millions): {0:N6}' -f $BasicEquivalentShares)
Write-Output ('Incremental option shares at ${0:N2} reference price (millions): {1:N6}' -f $ReferenceSharePrice, $IncrementalOptionShares)
Write-Output ('Current-price diluted proxy incl. RSUs and in-the-money June notes (millions): {0:N6}' -f $CurrentPriceDilutedProxy)
Write-Output ('Debt carrying amount: {0:N1}; contractual/accreted principal: {1:N1}' -f $DebtCarryingAmount, $DebtContractualAccretedPrincipal)
Write-Output ('Net debt, cash only: {0:N1}; net debt incl. restricted cash: {1:N1}' -f $NetDebtCashOnly, $NetDebtIncludingRestrictedCash)
