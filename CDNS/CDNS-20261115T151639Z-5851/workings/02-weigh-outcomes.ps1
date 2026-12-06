# Cadence Design Systems (CDNS) - Stage 02 Weigh calculations
# All dollar inputs are USD millions. Percentage inputs are percentage points.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Arithmetic self-test required by the analytical policy.
$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4.00) { throw "Decimal arithmetic self-test failed." }

# Research-stage TTM baseline, September 2026.
$ttmRevenue = [decimal]6132.096
$ttmNetIncome = [decimal]1380.619
$ttmDA = [decimal]384.718
$ttmCapex = [decimal]204.295
$ttmWorkingCapitalInvestment = [decimal]311.745
$ttmNetBorrowing = [decimal]150.000
$ttmAcquisitionCash = [decimal]2322.272

# Management's FY2026 midpoint and disclosed forward indicators.
$fy2026RevenueMidpoint = ([decimal]6387 + [decimal]6417) / [decimal]2
$fy2026OperatingCashFlow = [decimal]2000
$fy2026Capex = [decimal]240
$backlog = [decimal]8200
$nextTwelveMonthRPO = [decimal]4200

# D&E transaction and China exposure.
$dePurchaseConsideration = [decimal]3123.931
$deGoodwill = [decimal]2170.179
$deAcquiredIntangibles = [decimal]1248.000
$deExpected2026Revenue = [decimal]160.000 # Management call estimate; partial year, not an annual run rate.
$reportedNineMonthRevenue = [decimal]4691.982
$deProFormaNineMonthRevenue = [decimal]4755.577
$reportedNineMonthNetIncome = [decimal]992.483
$deProFormaNineMonthNetIncome = [decimal]978.842
$q3GaapOperatingMargin2026 = [decimal]26.2
$q3GaapOperatingMargin2025 = [decimal]31.8
$ttmRecurringMix2026 = [decimal]78.0
$ttmRecurringMix2025 = [decimal]80.0
$inventorySeptember2026 = [decimal]448.824
$inventoryDecember2025 = [decimal]303.545
$ttmChinaRevenue = [decimal]855.573
$chinaLossLow = [decimal]0.70
$chinaLossHigh = [decimal]0.90

# Outcome probabilities are independent judgments based only on primary evidence.
$probabilities = [ordered]@{
    O1 = [decimal]0.24
    O2 = [decimal]0.43
    O3 = [decimal]0.15
    O4 = [decimal]0.10
    O5 = [decimal]0.08
}

# Central normalized owner-cash margins for the later model. Net income already
# includes interest, minority claims and SBC expense; SBC is never added back.
# Other reinvestment represents normalized cash acquisitions and acquired assets,
# separate from capex. Persistent net borrowing is zero in every outcome.
$ownerCashBridges = @(
    [pscustomobject]@{ ID='O1'; Phase='Mature'; NetIncome=[decimal]25.0; DA=[decimal]4.5; Capex=[decimal]3.5; WorkingCapital=[decimal]1.0; OtherReinvestment=[decimal]1.0; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O2'; Phase='Mature'; NetIncome=[decimal]23.0; DA=[decimal]4.5; Capex=[decimal]3.5; WorkingCapital=[decimal]1.5; OtherReinvestment=[decimal]1.5; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O3'; Phase='Mature'; NetIncome=[decimal]19.0; DA=[decimal]5.0; Capex=[decimal]3.5; WorkingCapital=[decimal]1.5; OtherReinvestment=[decimal]4.0; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O4'; Phase='Mature'; NetIncome=[decimal]11.5; DA=[decimal]4.0; Capex=[decimal]3.5; WorkingCapital=[decimal]0.5; OtherReinvestment=[decimal]1.5; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O5'; Phase='Reset';  NetIncome=[decimal]14.5; DA=[decimal]4.5; Capex=[decimal]3.5; WorkingCapital=[decimal]0.5; OtherReinvestment=[decimal]1.5; NetBorrowing=[decimal]0.0 },
    [pscustomobject]@{ ID='O5'; Phase='Mature'; NetIncome=[decimal]20.0; DA=[decimal]4.5; Capex=[decimal]3.5; WorkingCapital=[decimal]1.5; OtherReinvestment=[decimal]1.5; NetBorrowing=[decimal]0.0 }
)

$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

$ttmOwnerCashBeforeOtherReinvestment = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment + $ttmNetBorrowing
$ttmOwnerCashAfterAcquisitions = $ttmOwnerCashBeforeOtherReinvestment - $ttmAcquisitionCash
$managementFreeCashFlow = $fy2026OperatingCashFlow - $fy2026Capex

Write-Output "DECIMAL SELF-TEST = $test"
Write-Output "PROBABILITY SUM = $($probabilitySum.ToString('0.0000000000'))"
Write-Output ""
Write-Output "BASELINE CHECKS"
Write-Output ("TTM owner cash before other reinvestment = {0:N3}; margin = {1:N2}%" -f $ttmOwnerCashBeforeOtherReinvestment, (($ttmOwnerCashBeforeOtherReinvestment / $ttmRevenue) * 100))
Write-Output ("TTM owner cash after acquisition cash = {0:N3}; margin = {1:N2}%" -f $ttmOwnerCashAfterAcquisitions, (($ttmOwnerCashAfterAcquisitions / $ttmRevenue) * 100))
Write-Output ("Management FY2026 CFO less capex = {0:N3}; margin = {1:N2}% (not policy owner cash because CFO adds back SBC)" -f $managementFreeCashFlow, (($managementFreeCashFlow / $fy2026RevenueMidpoint) * 100))
Write-Output ("Backlog / FY2026 revenue midpoint = {0:N2}%" -f (($backlog / $fy2026RevenueMidpoint) * 100))
Write-Output ("Next-12-month RPO / FY2026 revenue midpoint = {0:N2}%" -f (($nextTwelveMonthRPO / $fy2026RevenueMidpoint) * 100))
Write-Output ""
Write-Output "D&E AND CHINA CHECKS"
Write-Output ("D&E goodwill / purchase consideration = {0:N2}%" -f (($deGoodwill / $dePurchaseConsideration) * 100))
Write-Output ("D&E acquired intangibles / purchase consideration = {0:N2}%" -f (($deAcquiredIntangibles / $dePurchaseConsideration) * 100))
Write-Output ("D&E partial-year 2026 revenue estimate / FY2026 revenue midpoint = {0:N2}%" -f (($deExpected2026Revenue / $fy2026RevenueMidpoint) * 100))
Write-Output ("D&E 9M26 pro forma less reported revenue = {0:N3}" -f ($deProFormaNineMonthRevenue - $reportedNineMonthRevenue))
Write-Output ("D&E 9M26 pro forma less reported net income = {0:N3}" -f ($deProFormaNineMonthNetIncome - $reportedNineMonthNetIncome))
Write-Output ("Q3 GAAP operating-margin change = {0:N1} percentage points" -f ($q3GaapOperatingMargin2026 - $q3GaapOperatingMargin2025))
Write-Output ("TTM recurring-mix change = {0:N1} percentage points" -f ($ttmRecurringMix2026 - $ttmRecurringMix2025))
Write-Output ("Inventory increase since FY2025 = {0:N3}, or {1:N2}%" -f ($inventorySeptember2026 - $inventoryDecember2025), ((($inventorySeptember2026 / $inventoryDecember2025) - 1) * 100))
Write-Output ("TTM China revenue / TTM revenue = {0:N2}%" -f (($ttmChinaRevenue / $ttmRevenue) * 100))
Write-Output ("70%-90% loss of TTM China revenue = {0:N3} to {1:N3}, or {2:N2}% to {3:N2}% of TTM revenue" -f ($ttmChinaRevenue * $chinaLossLow), ($ttmChinaRevenue * $chinaLossHigh), ((($ttmChinaRevenue * $chinaLossLow) / $ttmRevenue) * 100), ((($ttmChinaRevenue * $chinaLossHigh) / $ttmRevenue) * 100))
Write-Output ""
Write-Output "OWNER-CASH MARGIN BRIDGES (percentage points)"
foreach ($bridge in $ownerCashBridges) {
    $ownerCashMargin = $bridge.NetIncome + $bridge.DA - $bridge.Capex - $bridge.WorkingCapital - $bridge.OtherReinvestment + $bridge.NetBorrowing
    Write-Output ("{0} {1}: {2:N1} NI + {3:N1} D&A - {4:N1} capex - {5:N1} WC - {6:N1} other reinvestment + {7:N1} net borrowing = {8:N1}% owner cash" -f $bridge.ID, $bridge.Phase, $bridge.NetIncome, $bridge.DA, $bridge.Capex, $bridge.WorkingCapital, $bridge.OtherReinvestment, $bridge.NetBorrowing, $ownerCashMargin)
}
