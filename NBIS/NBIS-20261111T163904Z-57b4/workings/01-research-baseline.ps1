# Nebius Group (NBIS) research-stage calculations.
# All monetary inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Sanity check requested by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [math]::Round(($numerator / $denominator) * 100, 2)
}

function WCInvestment([decimal[]]$cashFlowChanges) {
    # Cash-flow statement signs: positive is a cash source. The owner-cash-flow
    # bridge calls investment positive when working capital consumes cash.
    $cashSource = ($cashFlowChanges | Measure-Object -Sum).Sum
    return -[decimal]$cashSource
}

# TTM inputs: FY2025 + H1 2026 - H1 2025. Net income is continuing operations.
$fy2025 = [ordered]@{
    Revenue = [decimal]529.8; NetIncome = [decimal]9.8; DA = [decimal]417.9; Capex = [decimal]4066.0
    WCInvestment = WCInvestment @(-714.6, -17.8, -29.0, 1565.8, -339.2, -101.8)
}
$h12026 = [ordered]@{
    Revenue = [decimal]981.3; NetIncome = [decimal]430.8; DA = [decimal]471.7; Capex = [decimal]8130.3
    WCInvestment = WCInvestment @(427.9, -87.0, -41.8, 4395.0, -583.4, 41.9)
}
$h12025 = [ordered]@{
    Revenue = [decimal]156.0; NetIncome = [decimal]398.2; DA = [decimal]124.3; Capex = [decimal]1054.5
    WCInvestment = WCInvestment @(-44.5, -5.2, -50.1, 3.0, -91.7, -137.1)
}

Write-Output 'TTM BASELINE (USD millions)'
foreach ($line in @('Revenue','NetIncome','DA','Capex','WCInvestment')) {
    $ttm = [decimal]$fy2025[$line] + [decimal]$h12026[$line] - [decimal]$h12025[$line]
    [pscustomobject]@{Line=$line; FY2025=$fy2025[$line]; H12026=$h12026[$line]; H12025=$h12025[$line]; TTM=$ttm}
}

# Current-continuing-business history where available. 2021 is the legacy
# Yandex group that was >95% divested in 2024; 2022 includes Toloka, which was
# later classified as discontinued. 2023-2025 use the latest 2025 recast.
$history = @(
    [ordered]@{Year=2021; Revenue=[decimal]4794.2; OpIncome=[decimal]-178.7; DA=[decimal]324.5; Capex=[decimal]600.6; SBC=[decimal]280.4; WCInvestment=(WCInvestment @(-242.4,-301.7,-64.0,307.4,51.2,4.1,-2.6,-158.0,23.0))},
    [ordered]@{Year=2022; Revenue=[decimal]13.5; OpIncome=[decimal]-158.0; DA=[decimal]27.5; Capex=[decimal]14.6; SBC=[decimal]9.6; WCInvestment=[decimal]10.0},
    [ordered]@{Year=2023; Revenue=[decimal]9.8; OpIncome=[decimal]-285.7; DA=[decimal]29.3; Capex=[decimal]82.9; SBC=[decimal]28.8; WCInvestment=[decimal]0.9},
    [ordered]@{Year=2024; Revenue=[decimal]91.5; OpIncome=[decimal]-399.6; DA=[decimal]77.1; Capex=[decimal]807.5; SBC=[decimal]54.5; WCInvestment=[decimal]72.4},
    [ordered]@{Year=2025; Revenue=[decimal]529.8; OpIncome=[decimal]-611.7; DA=[decimal]417.9; Capex=[decimal]4066.0; SBC=[decimal]83.2; WCInvestment=$fy2025.WCInvestment}
)

Write-Output "`nHISTORICAL RATIOS"
foreach ($y in $history) {
    [pscustomobject]@{
        Year=$y.Year
        OperatingMarginPct=(Pct $y.OpIncome $y.Revenue)
        DAPctRevenue=(Pct $y.DA $y.Revenue)
        CapexPctRevenue=(Pct $y.Capex $y.Revenue)
        WCInvestmentPctRevenue=(Pct $y.WCInvestment $y.Revenue)
        SBCPctRevenue=(Pct $y.SBC $y.Revenue)
    }
}

# June 30, 2026 excess-asset judgment.
$cashAndEquivalents = [decimal]8042.1
$restrictedCash = [decimal]1056.0
$minimumOperatingCash = [decimal]1000.0
$grossExcessCash = $cashAndEquivalents - $minimumOperatingCash
$quarterlyCashOperatingExpense = ([decimal]237.4 + [decimal]258.4 + [decimal]317.7) / [decimal]2

Write-Output "`nCASH JUDGMENT (USD millions)"
[pscustomobject]@{
    CashAndEquivalents=$cashAndEquivalents
    RestrictedCashExcluded=$restrictedCash
    MinimumOperatingCash=$minimumOperatingCash
    GrossExcessCash=$grossExcessCash
    H1CashOperatingExpensePerQuarter=$quarterlyCashOperatingExpense
    MinimumCashCoverageQuarters=[math]::Round(($minimumOperatingCash/$quarterlyCashOperatingExpense),2)
}

# Best-supported valuation-date diluted share base. Options and convertible
# notes are excluded here because dilution depends on the forbidden market quote
# and/or later settlement choice; convertible debt remains in debt.
$ordinaryJune30 = [decimal]271.855218
$prefundedWarrants = [decimal]21.065936
$unvestedRSUs = [decimal]6.234091
$augustExchangeSharesApprox = [decimal]15.8
$valuationDateBase = $ordinaryJune30 + $prefundedWarrants + $unvestedRSUs + $augustExchangeSharesApprox

Write-Output "`nSHARE BASE (millions)"
[pscustomobject]@{
    OrdinaryJune30=$ordinaryJune30
    PrefundedWarrants=$prefundedWarrants
    UnvestedRSUs=$unvestedRSUs
    AugustExchangeSharesApprox=$augustExchangeSharesApprox
    ValuationDateBase=$valuationDateBase
}

# Original principal outstanding after the August exchange; the August 2026
# notes are stated at original principal. June/Sep/Mar 2025-26 notes accrete.
# June-series originals remaining before the exchange are inferred from the
# disclosed maturity-principal balances: 587.5/120% and 612.5/125%. The August
# exchange then removed $400m original principal from each series.
$june2029OriginalAfterExchange = ([decimal]0.5875 / [decimal]1.20) - [decimal]0.4000
$june2031OriginalAfterExchange = ([decimal]0.6125 / [decimal]1.25) - [decimal]0.4000
$september2025Original = [decimal]3.1625
$march2026Original = [decimal]4.3375
$oldOriginalAfterExchange = $june2029OriginalAfterExchange + $june2031OriginalAfterExchange + $september2025Original + $march2026Original
$augustOriginal = [decimal]3.45 + [decimal]2.3
$convertibleOriginal = $oldOriginalAfterExchange + $augustOriginal
$securedJuly = [decimal]0.775
$octoberCommitted = [decimal]3.5

Write-Output "`nPOST-QUARTER DEBT AND CAPACITY (USD billions)"
[pscustomobject]@{
    OldConvertibleOriginalPrincipalAfterExchange=$oldOriginalAfterExchange
    August2026ConvertibleOriginalPrincipal=$augustOriginal
    TotalConvertibleOriginalPrincipal=$convertibleOriginal
    July2026SecuredFacilityPrincipal=$securedJuly
    KnownDebtIfJulyFacilityFullyDrawn=$convertibleOriginal+$securedJuly
    October2026CommittedFacility_DrawStatusUndisclosed=$octoberCommitted
}

# Non-cash revaluation gain embedded in TTM continuing-operations income.
$ttmRevaluationGain = [decimal]598.9 + [decimal]780.6 - [decimal]597.4
Write-Output "`nTTM NON-CASH REVALUATION GAIN (USD millions)"
[pscustomobject]@{FY2025=[decimal]598.9; H12026=[decimal]780.6; H12025=[decimal]597.4; TTM=$ttmRevaluationGain}

# Mechanical owner-cash-flow bridge through June 2026. Acquisitions are treated
# as other identified reinvestment. This is not a normalized run rate: customer
# prepayments drive the working-capital source and new converts drive borrowing.
$ttmNetBorrowing = ([decimal]4162.5 - [decimal]0.8) + [decimal]4337.5 - [decimal]1000.0
$ttmAcquisitions = [decimal]251.6
$ttmOwnerCash = [decimal]42.4 + [decimal]765.3 - [decimal]11141.8 - [decimal]-4841.6 - $ttmAcquisitions + $ttmNetBorrowing
Write-Output "`nMECHANICAL TTM OWNER-CASH-FLOW BRIDGE (USD millions)"
[pscustomobject]@{
    NetIncomeContinuing=[decimal]42.4
    PlusDA=[decimal]765.3
    LessCapex=[decimal]11141.8
    LessWorkingCapitalInvestment=[decimal]-4841.6
    LessOtherReinvestmentAcquisitions=$ttmAcquisitions
    PlusNetBorrowing=$ttmNetBorrowing
    MechanicalOwnerCashFlow=$ttmOwnerCash
}
