# IREN research-stage baseline calculations
# Units: USD millions except shares, per-share and operating metrics.
# Sources: IREN FY2026 Form 10-K and Q1 FY2027 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs
# -----------------------------
$fy2026 = [ordered]@{
    Revenue = [decimal]707.007; OperatingIncome = [decimal]-1046.714; NetIncome = [decimal]-702.621
    DA = [decimal]417.729; CapexInfrastructure = [decimal]2998.006; CapexComputerHardware = [decimal]1335.081
    SBC = [decimal]205.023; AcquisitionCashSpend = [decimal]92.483; PurchasedIntangibles = [decimal]107.573
    OtherPrepaymentsDeposits = [decimal]203.439; ROUDeposits = [decimal]10.184; RAndDExpense = [decimal]0
    CFO = [decimal]2100.418; DeferredRevenueCashSource = [decimal]1841.662
    WC_AR = [decimal]-29.434; WC_OtherAssets = [decimal]0.494; WC_AP = [decimal]38.017
    WC_OtherLiabilities = [decimal]49.506; WC_DeferredRevenue = [decimal]1841.662; WC_Prepayments = [decimal]-67.727
    Impairment = [decimal]638.805; DisposalGainLoss = [decimal]-24.908
    AIRevenue = [decimal]128.795; AIDirectCost = [decimal]16.932
    BitcoinRevenue = [decimal]578.212; BitcoinDirectCost = [decimal]202.774; BitcoinMined = [decimal]6075
}
$fy2025 = [ordered]@{
    Revenue = [decimal]501.023; OperatingIncome = [decimal]17.327; NetIncome = [decimal]86.941
    DA = [decimal]181.136; CapexInfrastructure = [decimal]573.456; CapexComputerHardware = [decimal]799.171
    SBC = [decimal]42.642; AcquisitionCashSpend = [decimal]0; PurchasedIntangibles = [decimal]0
    OtherPrepaymentsDeposits = [decimal]19.502; ROUDeposits = [decimal]0; RAndDExpense = [decimal]0
    CFO = [decimal]245.886; DeferredRevenueCashSource = [decimal]-1.674
    WC_AR = [decimal]-9.656; WC_OtherAssets = [decimal]0; WC_AP = [decimal]16.689
    WC_OtherLiabilities = [decimal]2.718; WC_DeferredRevenue = [decimal]-1.674; WC_Prepayments = [decimal]-22.227
    Impairment = [decimal]7.223; DisposalGainLoss = [decimal]4.002
    AIRevenue = [decimal]16.394; AIDirectCost = [decimal]1.319
    BitcoinRevenue = [decimal]484.629; BitcoinDirectCost = [decimal]157.673; BitcoinMined = [decimal]5499
}
$fy2024 = [ordered]@{
    Revenue = [decimal]187.192; OperatingIncome = [decimal]-27.234; NetIncome = [decimal]-28.920
    DA = [decimal]50.470; CapexInfrastructure = [decimal]141.855; CapexComputerHardware = [decimal]338.054
    SBC = [decimal]23.636; AcquisitionCashSpend = [decimal]0; PurchasedIntangibles = [decimal]0
    OtherPrepaymentsDeposits = [decimal]18.600; ROUDeposits = [decimal]0; RAndDExpense = [decimal]0
    CFO = [decimal]52.219; DeferredRevenueCashSource = [decimal]2.558
    WC_AR = [decimal]-5.588; WC_OtherAssets = [decimal]0; WC_AP = [decimal]10.072
    WC_OtherLiabilities = [decimal]0.409; WC_DeferredRevenue = [decimal]2.558; WC_Prepayments = [decimal]2.940
    Impairment = [decimal]0; DisposalGainLoss = [decimal]0.043
    AIRevenue = [decimal]3.105; AIDirectCost = [decimal]0.379
    BitcoinRevenue = [decimal]184.087; BitcoinDirectCost = [decimal]86.688; BitcoinMined = [decimal]0
}
$fy2023 = [ordered]@{
    Revenue = [decimal]75.509; OperatingIncome = [decimal]-157.241; NetIncome = [decimal]-171.827
    DA = [decimal]30.673; CapexInfrastructure = [decimal]116.064; CapexComputerHardware = [decimal]0
    SBC = [decimal]14.356; AcquisitionCashSpend = [decimal]0; PurchasedIntangibles = [decimal]0
    OtherPrepaymentsDeposits = [decimal]7.363; ROUDeposits = [decimal]0; RAndDExpense = [decimal]0
    CFO = [decimal]5.729; DeferredRevenueCashSource = [decimal]0
    WC_AR = [decimal]17.641; WC_OtherAssets = [decimal]0; WC_AP = [decimal]-2.097
    WC_OtherLiabilities = [decimal]-1.175; WC_DeferredRevenue = [decimal]0; WC_Prepayments = [decimal]-6.617
    Impairment = [decimal]105.172; DisposalGainLoss = [decimal]-6.628
    AIRevenue = [decimal]0; AIDirectCost = [decimal]0
    BitcoinRevenue = [decimal]75.509; BitcoinDirectCost = [decimal]39.419; BitcoinMined = [decimal]0
}
$q1fy2027 = [ordered]@{
    Revenue = [decimal]228; OperatingIncome = [decimal]-186; NetIncome = [decimal]-263
    DA = [decimal]148; CapexInfrastructure = [decimal]2131; CapexComputerHardware = [decimal]2693
    SBC = [decimal]106; AcquisitionCashSpend = [decimal]-13; PurchasedIntangibles = [decimal]65
    OtherPrepaymentsDeposits = [decimal]337; ROUDeposits = [decimal]0; RAndDExpense = [decimal]7
    CFO = [decimal]529; DeferredRevenueCashSource = [decimal]645
    WC_AR = [decimal]-205; WC_OtherAssets = [decimal]4; WC_AP = [decimal]-11
    WC_OtherLiabilities = [decimal]53; WC_DeferredRevenue = [decimal]645; WC_Prepayments = [decimal]-1
    Impairment = [decimal]2; DisposalGainLoss = [decimal]8
    AIRevenue = [decimal]200; AIDirectCost = [decimal]28
    BitcoinRevenue = [decimal]28; BitcoinDirectCost = [decimal]18; BitcoinMined = [decimal]402
}
$q1fy2026 = [ordered]@{
    Revenue = [decimal]240; OperatingIncome = [decimal]-76; NetIncome = [decimal]385
    DA = [decimal]85; CapexInfrastructure = [decimal]180; CapexComputerHardware = [decimal]100
    SBC = [decimal]72; AcquisitionCashSpend = [decimal]0; PurchasedIntangibles = [decimal]0
    OtherPrepaymentsDeposits = [decimal]0; ROUDeposits = [decimal]0; RAndDExpense = [decimal]0
    CFO = [decimal]142; DeferredRevenueCashSource = [decimal]22
    WC_AR = [decimal]-13; WC_OtherAssets = [decimal]0; WC_AP = [decimal]3
    WC_OtherLiabilities = [decimal]49; WC_DeferredRevenue = [decimal]22; WC_Prepayments = [decimal]-12
    Impairment = [decimal]16; DisposalGainLoss = [decimal]0
    AIRevenue = [decimal]7; AIDirectCost = [decimal]1
    BitcoinRevenue = [decimal]233; BitcoinDirectCost = [decimal]80; BitcoinMined = [decimal]2039
}

$balanceSep2026 = [ordered]@{
    UnrestrictedCash = [decimal]3522; RestrictedCash = [decimal]2256; DebtPrincipal = [decimal]10041
    DebtCarryingValue = [decimal]9897; FinanceLeases = [decimal]311; DeferredRevenue = [decimal]2544
    Commitments = [decimal]18947; TotalAssets = [decimal]20613; StockholdersEquity = [decimal]5116
}
$shares = [ordered]@{
    OrdinaryOct30 = [decimal]424357381; OrdinarySep30 = [decimal]406865943
    ServiceRSUsSep30 = [decimal]34206417; MarketRSUsSep30 = [decimal]6000440
    OptionsSep30 = [decimal]5050763; OptionWeightedAverageStrike = [decimal]71.80
    NvidiaRightsMaximum = [decimal]30000000; NvidiaExercisePrice = [decimal]70
}

# -----------------------------
# Helpers and a small known check
# -----------------------------
function Assert-DecimalEqual([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}
Assert-DecimalEqual -Actual ([decimal]0.1 + [decimal]0.2) -Expected ([decimal]0.3) -Label 'Decimal arithmetic check'

function Get-TTM([string]$Key) {
    return [decimal]$fy2026[$Key] + [decimal]$q1fy2027[$Key] - [decimal]$q1fy2026[$Key]
}
function Get-Capex($Period) {
    return [decimal]$Period.CapexInfrastructure + [decimal]$Period.CapexComputerHardware
}
function Get-WCCashSource($Period, [bool]$IncludeDeferredRevenue) {
    [decimal]$result = $Period.WC_AR + $Period.WC_OtherAssets + $Period.WC_AP + $Period.WC_OtherLiabilities + $Period.WC_Prepayments
    if ($IncludeDeferredRevenue) { $result += $Period.WC_DeferredRevenue }
    return $result
}
function Get-DirectGrossProfit([decimal]$Revenue, [decimal]$DirectCost) { return $Revenue - $DirectCost }
function Get-DirectMargin([decimal]$Revenue, [decimal]$DirectCost) {
    if ($Revenue -eq 0) { return [decimal]0 }
    return (($Revenue - $DirectCost) / $Revenue) * [decimal]100
}

# -----------------------------
# Derived results
# -----------------------------
$ttm = [ordered]@{}
foreach ($key in @('Revenue','OperatingIncome','NetIncome','DA','SBC','AcquisitionCashSpend','PurchasedIntangibles','OtherPrepaymentsDeposits','ROUDeposits','RAndDExpense','CFO','DeferredRevenueCashSource','Impairment','DisposalGainLoss','AIRevenue','AIDirectCost','BitcoinRevenue','BitcoinDirectCost')) {
    $ttm[$key] = Get-TTM $key
}
$ttm.Capex = (Get-Capex $fy2026) + (Get-Capex $q1fy2027) - (Get-Capex $q1fy2026)
$ttm.WCCashSourceIncludingDeferred = (Get-WCCashSource $fy2026 $true) + (Get-WCCashSource $q1fy2027 $true) - (Get-WCCashSource $q1fy2026 $true)
$ttm.WCCashSourceExcludingDeferred = (Get-WCCashSource $fy2026 $false) + (Get-WCCashSource $q1fy2027 $false) - (Get-WCCashSource $q1fy2026 $false)
$ttm.WCInvestmentIncludingDeferred = -$ttm.WCCashSourceIncludingDeferred
$ttm.WCInvestmentExcludingDeferred = -$ttm.WCCashSourceExcludingDeferred
$ttm.CFOExcludingDeferredRevenueSource = $ttm.CFO - $ttm.DeferredRevenueCashSource
$ttm.FreeCashFlow = $ttm.CFO - $ttm.Capex
$ttm.NormalizedOperatingIncomeBeforeImpairmentAndDisposals = $ttm.OperatingIncome + $ttm.Impairment - $ttm.DisposalGainLoss

Assert-DecimalEqual -Actual $ttm.Revenue -Expected ([decimal]695.007) -Label 'TTM revenue bridge'

$periods = @(
    [pscustomobject]@{ Period='TTM Sep-26'; Data=$ttm; Capex=$ttm.Capex; WCInvestment=$ttm.WCInvestmentIncludingDeferred; WCInvestmentExDef=$ttm.WCInvestmentExcludingDeferred }
    [pscustomobject]@{ Period='FY2026'; Data=$fy2026; Capex=(Get-Capex $fy2026); WCInvestment=-(Get-WCCashSource $fy2026 $true); WCInvestmentExDef=-(Get-WCCashSource $fy2026 $false) }
    [pscustomobject]@{ Period='FY2025'; Data=$fy2025; Capex=(Get-Capex $fy2025); WCInvestment=-(Get-WCCashSource $fy2025 $true); WCInvestmentExDef=-(Get-WCCashSource $fy2025 $false) }
    [pscustomobject]@{ Period='FY2024'; Data=$fy2024; Capex=(Get-Capex $fy2024); WCInvestment=-(Get-WCCashSource $fy2024 $true); WCInvestmentExDef=-(Get-WCCashSource $fy2024 $false) }
    [pscustomobject]@{ Period='FY2023 supplemental'; Data=$fy2023; Capex=(Get-Capex $fy2023); WCInvestment=-(Get-WCCashSource $fy2023 $true); WCInvestmentExDef=-(Get-WCCashSource $fy2023 $false) }
)

"Decimal arithmetic check: PASS"
"`nBaseline (USDm)"
$periods | ForEach-Object {
    [pscustomobject]@{
        Period=$_.Period; Revenue=$_.Data.Revenue; OperatingIncome=$_.Data.OperatingIncome; NetIncome=$_.Data.NetIncome
        DA=$_.Data.DA; Capex=$_.Capex; WCInvestmentInclDeferred=$_.WCInvestment; WCInvestmentExDeferred=$_.WCInvestmentExDef
        SBC=$_.Data.SBC; AcquisitionCashSpend=$_.Data.AcquisitionCashSpend; PurchasedIntangibles=$_.Data.PurchasedIntangibles
        OtherPrepaymentsDeposits=$_.Data.OtherPrepaymentsDeposits; RAndDExpense=$_.Data.RAndDExpense
    }
} | Format-Table -AutoSize

"`nCash conversion (USDm)"
[pscustomobject]@{
    TTMCFO=$ttm.CFO; TTMDeferredRevenueCashSource=$ttm.DeferredRevenueCashSource
    TTMCFOExDeferredRevenueSource=$ttm.CFOExcludingDeferredRevenueSource
    TTMCapex=$ttm.Capex; TTMFreeCashFlow=$ttm.FreeCashFlow
} | Format-List

"`nSegments and unit economics"
[pscustomobject]@{
    TTM_AI_Revenue=$ttm.AIRevenue; TTM_AI_DirectGrossProfit=(Get-DirectGrossProfit $ttm.AIRevenue $ttm.AIDirectCost)
    TTM_AI_DirectMarginPct=(Get-DirectMargin $ttm.AIRevenue $ttm.AIDirectCost)
    FY26_AI_DirectMarginPct=(Get-DirectMargin $fy2026.AIRevenue $fy2026.AIDirectCost)
    TTM_Bitcoin_Revenue=$ttm.BitcoinRevenue; TTM_Bitcoin_DirectGrossProfit=(Get-DirectGrossProfit $ttm.BitcoinRevenue $ttm.BitcoinDirectCost)
    FY26_RevenuePerBTC=($fy2026.BitcoinRevenue / $fy2026.BitcoinMined)
    FY26_DirectCostPerBTC=($fy2026.BitcoinDirectCost / $fy2026.BitcoinMined)
    Q1FY27_RevenuePerBTC=($q1fy2027.BitcoinRevenue / $q1fy2027.BitcoinMined)
    Q1FY27_DirectCostPerBTC=($q1fy2027.BitcoinDirectCost / $q1fy2027.BitcoinMined)
} | Format-List

"`nBalance sheet and capital structure (USDm except shares)"
$companyNetDebt = $balanceSep2026.DebtCarryingValue + $balanceSep2026.FinanceLeases - $balanceSep2026.UnrestrictedCash - $balanceSep2026.RestrictedCash
$minimumDilutedShares = $shares.OrdinaryOct30 + $shares.ServiceRSUsSep30 + $shares.MarketRSUsSep30
[pscustomobject]@{
    UnrestrictedCash=$balanceSep2026.UnrestrictedCash; RestrictedCash=$balanceSep2026.RestrictedCash
    DebtPrincipal=$balanceSep2026.DebtPrincipal; FinanceLeases=$balanceSep2026.FinanceLeases
    CompanyNetDebt=$companyNetDebt; DeferredRevenue=$balanceSep2026.DeferredRevenue; Commitments=$balanceSep2026.Commitments
    OrdinarySharesOct30=$shares.OrdinaryOct30; MinimumDilutedSharesIncludingAllSep30RSUs=$minimumDilutedShares
    OTMOptions=$shares.OptionsSep30; OTMNvidiaRightsMax=$shares.NvidiaRightsMaximum
} | Format-List

"`nDebt principal maturities (USDm)"
@(
    [pscustomobject]@{ FiscalPeriod='Remainder FY2027'; Principal=[decimal]723 }
    [pscustomobject]@{ FiscalPeriod='FY2028'; Principal=[decimal]1059 }
    [pscustomobject]@{ FiscalPeriod='FY2029'; Principal=[decimal]821 }
    [pscustomobject]@{ FiscalPeriod='FY2030'; Principal=[decimal]733 }
    [pscustomobject]@{ FiscalPeriod='FY2031'; Principal=[decimal]274 }
    [pscustomobject]@{ FiscalPeriod='Thereafter'; Principal=[decimal]6431 }
) | Format-Table -AutoSize
