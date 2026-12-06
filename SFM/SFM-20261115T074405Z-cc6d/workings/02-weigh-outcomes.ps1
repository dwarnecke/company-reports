$ErrorActionPreference = 'Stop'

# All financial amounts are $ thousands unless a percentage is explicitly shown.
# Baseline: FY2025 + 39 weeks 2026 - 39 weeks 2025.
[decimal]$Revenue = 9108394
[decimal]$NetIncome = 496165
[decimal]$DA = 179390
[decimal]$CashCapex = 356396
[decimal]$WorkingCapitalInvestment = 48016
[decimal]$FinanceLeasePrincipal = 822
[decimal]$OwnerCash = $NetIncome + $DA - $CashCapex - $WorkingCapitalInvestment - $FinanceLeasePrincipal

# Guidance evolution: July 2026 midpoint versus October 2026 52-week guide.
[decimal]$JulyEbitMid = (675000 + 685000) / 2
[decimal]$OctoberEbit = 605000
[decimal]$JulyEpsMid = ([decimal]5.32 + [decimal]5.40) / 2
[decimal]$OctoberEps = [decimal]4.80
[decimal]$JulyCompMid = ([decimal]-0.5 + [decimal]0.5) / 2
[decimal]$OctoberComp = [decimal]-1.7

# July 2026 investor-deck new-store target box economics ($ millions).
[decimal]$NewStoreYear1Sales = 13
[decimal]$NewStoreYear5GrowthLow = [decimal]0.20
[decimal]$NewStoreYear5GrowthHigh = [decimal]0.25
[decimal]$NewStoreEbitdaMargin = [decimal]0.08
[decimal]$NewStoreCashInvestment = [decimal]3.8
[decimal]$FY2025SalesPerAverageStore = [decimal]19.2065

# Outcome probabilities are judgments, entered rather than mechanically fitted.
$Probabilities = [ordered]@{
    O1_EngagementFlywheel = [decimal]0.20
    O2_StoreLedResilience = [decimal]0.40
    O3_MarginFundedRepair = [decimal]0.30
    O4_FormatRetrenchment = [decimal]0.10
}

# Normalized owner-cash margin component ranges by outcome.
# Positive WC is an investment/use. Net borrowing is zero in normalized paths.
$OutcomeComponents = @(
    [pscustomobject]@{ID='O1'; NetLow=5.8; NetHigh=6.8; DALow=1.7; DAHigh=2.0; CapexLow=3.2; CapexHigh=3.8; WCLow=0.1; WCHigh=0.4},
    [pscustomobject]@{ID='O2'; NetLow=4.8; NetHigh=5.8; DALow=1.8; DAHigh=2.0; CapexLow=3.0; CapexHigh=3.7; WCLow=0.0; WCHigh=0.3},
    [pscustomobject]@{ID='O3'; NetLow=3.4; NetHigh=4.5; DALow=1.9; DAHigh=2.1; CapexLow=2.8; CapexHigh=3.5; WCLow=0.0; WCHigh=0.3},
    [pscustomobject]@{ID='O4'; NetLow=-1.0; NetHigh=2.0; DALow=1.9; DAHigh=2.3; CapexLow=1.5; CapexHigh=2.5; WCLow=-0.5; WCHigh=0.2}
)

Write-Output ('KNOWN_ADD={0}' -f ([decimal]1.2 + [decimal]3.4))
Write-Output ('TTM_OWNER_CASH={0}' -f $OwnerCash)
Write-Output ('TTM_OWNER_CASH_MARGIN_PCT={0:N3}' -f (($OwnerCash / $Revenue) * 100))
Write-Output ('TTM_NET_MARGIN_PCT={0:N3}' -f (($NetIncome / $Revenue) * 100))
Write-Output ('TTM_DA_PCT={0:N3}' -f (($DA / $Revenue) * 100))
Write-Output ('TTM_CAPEX_PCT={0:N3}' -f (($CashCapex / $Revenue) * 100))
Write-Output ('TTM_WC_INVESTMENT_PCT={0:N3}' -f (($WorkingCapitalInvestment / $Revenue) * 100))
Write-Output ('JULY_TO_OCT_EBIT_CHANGE_PCT={0:N3}' -f ((($OctoberEbit / $JulyEbitMid) - 1) * 100))
Write-Output ('JULY_TO_OCT_EPS_CHANGE_PCT={0:N3}' -f ((($OctoberEps / $JulyEpsMid) - 1) * 100))
Write-Output ('JULY_TO_OCT_COMP_CHANGE_POINTS={0:N1}' -f ($OctoberComp - $JulyCompMid))
[decimal]$NewStoreYear5SalesLow = $NewStoreYear1Sales * (1 + $NewStoreYear5GrowthLow)
[decimal]$NewStoreYear5SalesHigh = $NewStoreYear1Sales * (1 + $NewStoreYear5GrowthHigh)
Write-Output ('NEW_STORE_YEAR5_SALES_TARGET_LOW_M={0:N2}' -f $NewStoreYear5SalesLow)
Write-Output ('NEW_STORE_YEAR5_SALES_TARGET_HIGH_M={0:N2}' -f $NewStoreYear5SalesHigh)
Write-Output ('NEW_STORE_YEAR5_EBITDA_TARGET_LOW_M={0:N3}' -f ($NewStoreYear5SalesLow * $NewStoreEbitdaMargin))
Write-Output ('NEW_STORE_YEAR5_EBITDA_TARGET_HIGH_M={0:N3}' -f ($NewStoreYear5SalesHigh * $NewStoreEbitdaMargin))
Write-Output ('NEW_STORE_CASH_RETURN_TARGET_LOW_PCT={0:N1}' -f ((($NewStoreYear5SalesLow * $NewStoreEbitdaMargin) / $NewStoreCashInvestment) * 100))
Write-Output ('NEW_STORE_CASH_RETURN_TARGET_HIGH_PCT={0:N1}' -f ((($NewStoreYear5SalesHigh * $NewStoreEbitdaMargin) / $NewStoreCashInvestment) * 100))
Write-Output ('NEW_STORE_YEAR5_SALES_VS_FY25_AVERAGE_LOW_PCT={0:N1}' -f ((($NewStoreYear5SalesLow / $FY2025SalesPerAverageStore) - 1) * 100))
Write-Output ('NEW_STORE_YEAR5_SALES_VS_FY25_AVERAGE_HIGH_PCT={0:N1}' -f ((($NewStoreYear5SalesHigh / $FY2025SalesPerAverageStore) - 1) * 100))

[decimal]$ProbabilitySum = 0
foreach ($p in $Probabilities.Values) { $ProbabilitySum += $p }
Write-Output ('PROBABILITY_SUM={0:N9}' -f $ProbabilitySum)

$OutcomeMargins = foreach ($o in $OutcomeComponents) {
    # Conservative bound combines low earnings/DA with high reinvestment.
    [decimal]$Low = [decimal]$o.NetLow + [decimal]$o.DALow - [decimal]$o.CapexHigh - [decimal]$o.WCHigh
    # Favorable bound combines high earnings/DA with low reinvestment.
    [decimal]$High = [decimal]$o.NetHigh + [decimal]$o.DAHigh - [decimal]$o.CapexLow - [decimal]$o.WCLow
    [pscustomobject]@{
        ID = $o.ID
        OwnerCashMarginLowPct = [math]::Round($Low, 1)
        OwnerCashMarginHighPct = [math]::Round($High, 1)
    }
}
$OutcomeMargins | Format-Table -AutoSize
