$ErrorActionPreference = 'Stop'

# Reproducibility check for decimal arithmetic.
$test = [decimal]2.50 + [decimal]1.50
if ($test -ne [decimal]4) { throw 'Decimal arithmetic check failed.' }

# Valuation-date operating baseline and management guidance. USD millions.
$fy2025Revenue = [decimal]1944
$guideGrowthLow = [decimal]0.15
$guideGrowthHigh = [decimal]0.25
$fy2026RevenueLow = $fy2025Revenue * (1 + $guideGrowthLow)
$fy2026RevenueHigh = $fy2025Revenue * (1 + $guideGrowthHigh)

# Research-stage TTM owner cash before borrowing was negative $2,511 million.
# The $950 million Arbutus/Genevant settlement was a financing-period cash item
# split between expense and an intangible; adding it back only illustrates the
# ongoing burn before that identified settlement, not a forecast.
$ttmOwnerCashBeforeBorrowing = [decimal]-2511
$settlementCash = [decimal]950
$ttmOwnerCashExSettlement = $ttmOwnerCashBeforeBorrowing + $settlementCash
$cashAndInvestments = [decimal]7976
$restrictedCash = [decimal]1
$minimumOperatingCash = [decimal]2500
$cashAboveMinimum = $cashAndInvestments - $restrictedCash - $minimumOperatingCash
$staticRunwayYears = $cashAboveMinimum / -$ttmOwnerCashExSettlement

# These are judgmental stabilized operating paths for the outcome definitions,
# not DCF schedules or fair values. Net margin is after interest, tax and SBC.
# Owner cash = net income + D&A - capex - WC investment - other reinvestment
#              + net borrowing. Stabilized net borrowing is zero except that
# financing events are described qualitatively for O4/O5.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Therapeutic engine'; Probability=[decimal]0.30; Year=2031
        Revenue=[decimal]8000; NetMargin=[decimal]0.18; DAPct=[decimal]0.03
        CapexPct=[decimal]0.03; WCInvestmentPct=[decimal]0.02
        OtherReinvestmentPct=[decimal]0.01; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        ID='O2'; Name='Vaccine network'; Probability=[decimal]0.28; Year=2031
        Revenue=[decimal]4500; NetMargin=[decimal]0.10; DAPct=[decimal]0.04
        CapexPct=[decimal]0.03; WCInvestmentPct=[decimal]0.01
        OtherReinvestmentPct=[decimal]0.005; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        ID='O3'; Name='Contracted core'; Probability=[decimal]0.24; Year=2031
        Revenue=[decimal]2200; NetMargin=[decimal]0.02; DAPct=[decimal]0.05
        CapexPct=[decimal]0.03; WCInvestmentPct=[decimal]0
        OtherReinvestmentPct=[decimal]0.005; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        ID='O4'; Name='Partnered retrenchment'; Probability=[decimal]0.14; Year=2031
        Revenue=[decimal]1800; NetMargin=[decimal]-0.05; DAPct=[decimal]0.06
        CapexPct=[decimal]0.02; WCInvestmentPct=[decimal]0
        OtherReinvestmentPct=[decimal]0.005; NetBorrowing=[decimal]0
    },
    [pscustomobject]@{
        ID='O5'; Name='Creditor resolution'; Probability=[decimal]0.04; Year=2030
        Revenue=[decimal]1200; NetMargin=[decimal]-0.60; DAPct=[decimal]0.10
        CapexPct=[decimal]0.02; WCInvestmentPct=[decimal]-0.05
        OtherReinvestmentPct=[decimal]0; NetBorrowing=[decimal]0
    }
)

$probabilityTotal = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ($probabilityTotal -ne [decimal]1) { throw "Outcome probabilities sum to $probabilityTotal, not 1." }

Write-Output '2026 REVENUE GUIDANCE BRIDGE'
[pscustomobject]@{
    FY2025Revenue=$fy2025Revenue
    FY2026RevenueLow=$fy2026RevenueLow
    FY2026RevenueHigh=$fy2026RevenueHigh
} | Format-List | Out-String | Write-Output

Write-Output 'STATIC LIQUIDITY STRESS (NOT A FORECAST)'
[pscustomobject]@{
    TTMOwnerCashBeforeBorrowing=$ttmOwnerCashBeforeBorrowing
    SettlementCashAddback=$settlementCash
    TTMOwnerCashExSettlement=$ttmOwnerCashExSettlement
    CashAndInvestments=$cashAndInvestments
    RestrictedCash=$restrictedCash
    MinimumOperatingCash=$minimumOperatingCash
    CashAboveMinimum=$cashAboveMinimum
    StaticRunwayYears=[math]::Round([double]$staticRunwayYears,2)
} | Format-List | Out-String | Write-Output

Write-Output 'STABILIZED OUTCOME ECONOMICS'
$outcomes | ForEach-Object {
    $netIncome = $_.Revenue * $_.NetMargin
    $da = $_.Revenue * $_.DAPct
    $capex = $_.Revenue * $_.CapexPct
    $wcInvestment = $_.Revenue * $_.WCInvestmentPct
    $otherReinvestment = $_.Revenue * $_.OtherReinvestmentPct
    $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $_.NetBorrowing
    [pscustomobject]@{
        ID=$_.ID
        Name=$_.Name
        Probability=$_.Probability
        Year=$_.Year
        Revenue=$_.Revenue
        NetIncome=$netIncome
        DA=$da
        Capex=$capex
        WCInvestment=$wcInvestment
        OtherReinvestment=$otherReinvestment
        NetBorrowing=$_.NetBorrowing
        OwnerCash=$ownerCash
        OwnerCashMarginPct=[math]::Round([double](100 * $ownerCash / $_.Revenue),1)
    }
} | Format-Table ID,Name,Probability,Year,Revenue,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,OwnerCashMarginPct -AutoSize | Out-String -Width 260 | Write-Output

Write-Output ('PROBABILITY TOTAL = {0}' -f $probabilityTotal)
