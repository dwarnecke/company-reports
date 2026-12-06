# Bloom Energy weigh-stage calculations. No discounting or fair values are computed here.
# USD amounts are millions unless stated otherwise.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic self-test failed" }
Write-Output "Decimal arithmetic self-test: 2 + 3 = $known"

# Valuation date and twelve-month forecast periods.
$valuationDate = [datetime]'2026-11-09'
Write-Output "`nForecast period ends (each period is twelve months from the valuation date):"
1..10 | ForEach-Object {
    $start = $valuationDate.AddYears($_ - 1).AddDays(1)
    $end = $valuationDate.AddYears($_)
    Write-Output ("P{0}: {1:yyyy-MM-dd} through {2:yyyy-MM-dd}" -f $_, $start, $end)
}

# Research-stage baseline and 2023 accepted-system unit revenue.
$ttmRevenue = [decimal]3829.939
$ttmNetIncomeCommon = [decimal]518.306
$ttmDA = [decimal]54.014
$ttmCapex = [decimal]254.264
$ttmWCInvestment = [decimal]-68.314
$preOtherReinvestmentAndFinancingOwnerCash = $ttmNetIncomeCommon + $ttmDA - $ttmCapex - $ttmWCInvestment

$acceptedKW2023 = [decimal]268000
$productRevenue2023Thousand = [decimal]975245
$installationRevenue2023Thousand = [decimal]92796
$revenuePerKW = [decimal]1000 * ($productRevenue2023Thousand + $installationRevenue2023Thousand) / $acceptedKW2023
$revenuePerGW = $revenuePerKW * [decimal]1000000 / [decimal]1000000 # USD millions per GW

Write-Output "`nBaseline cross-checks:"
Write-Output ("TTM pre-other-reinvestment/pre-financing owner cash: {0:N3} + {1:N3} - {2:N3} - ({3:N3}) = {4:N3}" -f $ttmNetIncomeCommon, $ttmDA, $ttmCapex, $ttmWCInvestment, $preOtherReinvestmentAndFinancingOwnerCash)
Write-Output ("TTM bridge margin: {0:N3} / {1:N3} = {2:N2}%" -f $preOtherReinvestmentAndFinancingOwnerCash, $ttmRevenue, ([decimal]100 * $preOtherReinvestmentAndFinancingOwnerCash / $ttmRevenue))
Write-Output ("2023 product + installation revenue per accepted kW: {0:N2}" -f $revenuePerKW)
Write-Output ("2023 product + installation revenue equivalent per accepted GW: {0:N3} million" -f $revenuePerGW)

# Subjective unconditional probabilities selected from primary evidence.
$probabilities = [ordered]@{
    O1_PowerPlatform = [decimal]0.40
    O2_ContractHarvest = [decimal]0.35
    O3_PermissionBottleneck = [decimal]0.14
    O4_ExecutionImpairment = [decimal]0.08
    O5_Restructuring = [decimal]0.03
}
[decimal]$probabilitySum = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probabilitySum += $entry.Value
    Write-Output ("{0}: {1:P2}" -f $entry.Key, $entry.Value)
}
Write-Output ("Probability sum: {0}" -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to one within 1e-9"
}

# Representative owner-cash margins. Each line is:
# normalized common NI + D&A - capex - working-capital investment
# - other reinvestment + net borrowing, all as percentages of revenue.
$marginBridges = @(
    [pscustomobject]@{Outcome='O1'; Phase='P1-P3'; NI=[decimal]14.0; DA=[decimal]1.5; Capex=[decimal]4.0; WC=[decimal]3.0; Other=[decimal]1.0; NetBorrowing=[decimal]1.0},
    [pscustomobject]@{Outcome='O1'; Phase='P6-P10'; NI=[decimal]15.0; DA=[decimal]1.5; Capex=[decimal]3.0; WC=[decimal]1.5; Other=[decimal]0.5; NetBorrowing=[decimal]0.0},
    [pscustomobject]@{Outcome='O2'; Phase='P1-P3'; NI=[decimal]9.0; DA=[decimal]1.5; Capex=[decimal]3.0; WC=[decimal]2.5; Other=[decimal]0.5; NetBorrowing=[decimal]0.0},
    [pscustomobject]@{Outcome='O2'; Phase='P6-P10'; NI=[decimal]8.0; DA=[decimal]1.5; Capex=[decimal]2.5; WC=[decimal]1.5; Other=[decimal]0.5; NetBorrowing=[decimal]0.0},
    [pscustomobject]@{Outcome='O3'; Phase='P1-P3'; NI=[decimal]0.0; DA=[decimal]2.0; Capex=[decimal]3.0; WC=[decimal]-2.0; Other=[decimal]0.0; NetBorrowing=[decimal]0.0},
    [pscustomobject]@{Outcome='O3'; Phase='P6-P10'; NI=[decimal]4.0; DA=[decimal]2.0; Capex=[decimal]2.0; WC=[decimal]1.0; Other=[decimal]0.5; NetBorrowing=[decimal]0.0},
    [pscustomobject]@{Outcome='O4'; Phase='P1-P5'; NI=[decimal]-12.0; DA=[decimal]3.0; Capex=[decimal]3.0; WC=[decimal]-1.0; Other=[decimal]1.0; NetBorrowing=[decimal]5.0},
    [pscustomobject]@{Outcome='O4'; Phase='P6-P10'; NI=[decimal]0.0; DA=[decimal]3.0; Capex=[decimal]2.0; WC=[decimal]0.0; Other=[decimal]0.5; NetBorrowing=[decimal]0.0}
)

Write-Output "`nRepresentative owner-cash margin bridges (% of revenue):"
foreach ($row in $marginBridges) {
    $preFinancing = $row.NI + $row.DA - $row.Capex - $row.WC - $row.Other
    $ownerCash = $preFinancing + $row.NetBorrowing
    Write-Output ("{0} {1}: {2:N1} + {3:N1} - {4:N1} - ({5:N1}) - {6:N1} + {7:N1} = {8:N1}% (pre-financing {9:N1}%)" -f $row.Outcome, $row.Phase, $row.NI, $row.DA, $row.Capex, $row.WC, $row.Other, $row.NetBorrowing, $ownerCash, $preFinancing)
}
