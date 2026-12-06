[decimal]$OutsideRate = 0.1379
[decimal]$OutsideTerminalPV = 864.3
[decimal]$OutsidePrice = 27.23
[decimal]$ModelRate = 0.0970
[decimal]$ModelGrowth = 0.025
[decimal]$DilutedShares = 76.090776
[decimal]$FiledBasicShares = 74.790776
[datetime]$OutsideObservation = '2026-11-30'
[datetime]$ModelValuationDate = '2026-12-04'
[decimal[]]$OutsideCashFlows = @(103.7,185.2,237.9,244.0,251.3,259.4,268.4,278.0,288.3,299.1)

[decimal]$OutsideFactor = 1
[decimal]$ModelFactor = 1
[decimal]$OutsideFirstStage = 0
[decimal]$ModelFirstStage = 0
foreach ($CashFlow in $OutsideCashFlows) {
    $OutsideFactor *= (1 + $OutsideRate)
    $ModelFactor *= (1 + $ModelRate)
    $OutsideFirstStage += $CashFlow / $OutsideFactor
    $ModelFirstStage += $CashFlow / $ModelFactor
}
[decimal]$ModelTerminalCash = $OutsideCashFlows[-1] * (1 + $ModelGrowth)
[decimal]$ModelTerminalPV = $ModelTerminalCash / ($ModelRate - $ModelGrowth) / $ModelFactor
[decimal]$DayGap = ($ModelValuationDate - $OutsideObservation).Days
# Annual dates are approximate. This accretion isolates the four-day observation-date difference.
[decimal]$DateAdjustment = 1 + $ModelRate * $DayGap / 365

[pscustomobject]@{
    PublishedFirstStageRebuilt = $OutsideFirstStage
    PublishedValueAtFiledBasic = ($OutsideFirstStage + $OutsideTerminalPV) / $FiledBasicShares
    ImpliedOutsideSharesFromRoundedSchedule = ($OutsideFirstStage + $OutsideTerminalPV) / $OutsidePrice
    RebasedFirstStageValue = $ModelFirstStage
    RebasedTerminalValue = $ModelTerminalPV
    RebasedPerShareBeforeDateAdjustment = ($ModelFirstStage + $ModelTerminalPV) / $DilutedShares
    RebasedPerShareIncludingDateAdjustment = $DateAdjustment * ($ModelFirstStage + $ModelTerminalPV) / $DilutedShares
} | Format-List
