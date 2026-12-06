# IREN research-stage baseline calculations
# All monetary inputs are USD millions. Q1 FY27/FY26 inputs are rounded to the
# nearest $1m in the filed 10-Q; fiscal-year inputs are in $0.001m.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return [decimal]100 * $Numerator / $Denominator
}

# Required arithmetic smoke test.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Arithmetic test: 2 + 3 = $known"

# TTM = FY2026 + Q1 FY2027 - Q1 FY2026.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]707.007, [decimal]228, [decimal]240)
    NetIncome = @([decimal]-702.621, [decimal]-263, [decimal]385)
    DandA = @([decimal]417.729, [decimal]148, [decimal]85)
    # Capex = PP&E excluding computer hardware + computer hardware + intangibles.
    Capex = @([decimal]4440.660, [decimal]4889, [decimal]280)
    # Working-capital investment is the negative of the cash-flow-statement cash
    # effect from receivables, payables/accruals, other operating assets/liabilities,
    # deferred revenue, and prepayments/deposits. Taxes and leases are excluded.
    WorkingCapitalInvestment = @([decimal]-1832.518, [decimal]-485, [decimal]-49)
    SBC = @([decimal]205.023, [decimal]106, [decimal]72)
}

Write-Output "`nTTM bridge (FY2026 + Q1 FY2027 - Q1 FY2026):"
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm = $v[0] + $v[1] - $v[2]
    Write-Output ("{0}: {1:N3} + {2:N3} - {3:N3} = {4:N3}" -f $line,$v[0],$v[1],$v[2],$ttm)
}

# Five-year history. FY2022 is IFRS as filed; FY2023 onward below uses US GAAP.
# FY2022 operating result is the filed profit before interest, FX and income tax.
$history = @(
    [pscustomobject]@{FY=2022; Revenue=[decimal]59.037; Operating=[decimal]0.307; NetIncome=[decimal]-419.770; DandA=[decimal]7.741; Capex=[decimal]294.247; WCInvestment=[decimal]-6.295; SBC=[decimal]13.896},
    [pscustomobject]@{FY=2023; Revenue=[decimal]75.509; Operating=[decimal]-157.241; NetIncome=[decimal]-171.827; DandA=[decimal]30.673; Capex=[decimal]116.064; WCInvestment=[decimal]-7.752; SBC=[decimal]14.356},
    [pscustomobject]@{FY=2024; Revenue=[decimal]187.192; Operating=[decimal]-27.234; NetIncome=[decimal]-28.920; DandA=[decimal]50.470; Capex=[decimal]479.909; WCInvestment=[decimal]-10.391; SBC=[decimal]23.636},
    [pscustomobject]@{FY=2025; Revenue=[decimal]501.023; Operating=[decimal]17.327; NetIncome=[decimal]86.941; DandA=[decimal]181.136; Capex=[decimal]1372.627; WCInvestment=[decimal]7.620; SBC=[decimal]42.642},
    [pscustomobject]@{FY=2026; Revenue=[decimal]707.007; Operating=[decimal]-1046.714; NetIncome=[decimal]-702.621; DandA=[decimal]417.729; Capex=[decimal]4440.660; WCInvestment=[decimal]-1832.518; SBC=[decimal]205.023}
)

Write-Output "`nFive-year ratios (% of revenue):"
foreach ($h in $history) {
    Write-Output ("FY{0}: op margin {1:N1}%; net margin {2:N1}%; D&A {3:N1}%; capex {4:N1}%; WC investment {5:N1}%; SBC {6:N1}%" -f `
        $h.FY,(Pct $h.Operating $h.Revenue),(Pct $h.NetIncome $h.Revenue),(Pct $h.DandA $h.Revenue), `
        (Pct $h.Capex $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue))
}

# Latest reported segment cash gross margin excludes D&A, which the filing does
# not allocate by revenue stream; it is not an economic ROIC measure.
$aiRevenue = [decimal]200
$aiCost = [decimal]28
$btcRevenue = [decimal]28
$btcCost = [decimal]18
Write-Output "`nQ1 FY2027 cash gross margins excluding D&A:"
Write-Output ("AI Cloud: ({0} - {1}) / {0} = {2:N1}%" -f $aiRevenue,$aiCost,(Pct ($aiRevenue-$aiCost) $aiRevenue))
Write-Output ("Bitcoin: ({0} - {1}) / {0} = {2:N1}%" -f $btcRevenue,$btcCost,(Pct ($btcRevenue-$btcCost) $btcRevenue))

$segments = @(
    [pscustomobject]@{Period='FY2023'; AIRevenue=[decimal]0; AICost=[decimal]0; BTCRevenue=[decimal]75.509; BTCCost=[decimal]39.419},
    [pscustomobject]@{Period='FY2024'; AIRevenue=[decimal]3.105; AICost=[decimal]0.379; BTCRevenue=[decimal]184.087; BTCCost=[decimal]86.688},
    [pscustomobject]@{Period='FY2025'; AIRevenue=[decimal]16.394; AICost=[decimal]1.319; BTCRevenue=[decimal]484.629; BTCCost=[decimal]157.673},
    [pscustomobject]@{Period='FY2026'; AIRevenue=[decimal]128.795; AICost=[decimal]16.932; BTCRevenue=[decimal]578.212; BTCCost=[decimal]202.774},
    [pscustomobject]@{Period='Q1 FY2027'; AIRevenue=[decimal]200; AICost=[decimal]28; BTCRevenue=[decimal]28; BTCCost=[decimal]18}
)
Write-Output "`nSegment revenue and cash gross margin excluding D&A:"
foreach ($s in $segments) {
    $aiMargin = if ($s.AIRevenue -eq 0) {'n/m'} else {'{0:N1}%' -f (Pct ($s.AIRevenue-$s.AICost) $s.AIRevenue)}
    $btcMargin = '{0:N1}%' -f (Pct ($s.BTCRevenue-$s.BTCCost) $s.BTCRevenue)
    Write-Output ("{0}: AI revenue {1:N3}, margin {2}; Bitcoin revenue {3:N3}, margin {4}" -f $s.Period,$s.AIRevenue,$aiMargin,$s.BTCRevenue,$btcMargin)
}

# Capital structure and baseline dilution.
$cash = [decimal]3522
$minimumOperatingCash = [decimal]1000 # Research-stage judgment.
$excessCash = $cash - $minimumOperatingCash
$debtPrincipal = [decimal]10041
$financeLeases = [decimal]311
$coverShares = [decimal]424357381
$antiDilutiveRSUs = [decimal]31720097
$baselineDilutedShares = $coverShares + $antiDilutiveRSUs
$june2024Shares = [decimal]187864454
$shareGrowth = Pct ($coverShares - $june2024Shares) $june2024Shares
Write-Output "`nCapital structure:"
Write-Output ("Excess unrestricted cash: {0:N0} - {1:N0} = {2:N0}" -f $cash,$minimumOperatingCash,$excessCash)
Write-Output ("Debt principal: {0:N0}; finance leases: {1:N0}" -f $debtPrincipal,$financeLeases)
Write-Output ("Baseline diluted shares: {0:N0} + {1:N0} = {2:N0}" -f $coverShares,$antiDilutiveRSUs,$baselineDilutedShares)
Write-Output ("Ordinary share growth Jun-2024 to Oct-2026: ({0:N0} - {1:N0}) / {1:N0} = {2:N1}%" -f $coverShares,$june2024Shares,$shareGrowth)

# Mechanical (not normalized) TTM owner-cash bridge. Equity issuance is excluded;
# borrowing includes new debt less principal repayments and finance-lease repayments.
$ttmNetIncome = [decimal]-1350.621
$ttmDandA = [decimal]480.729
$ttmCapex = [decimal]9049.660
$ttmWCInvestment = [decimal]-2268.518
$ttmOtherReinvestment = [decimal]540.439
$fy26NetBorrowing = [decimal]6299.555 + [decimal]938 - [decimal]9.213 - [decimal]48.876
$q1fy27NetBorrowing = [decimal]2360 - [decimal]25 - [decimal]30
$q1fy26NetBorrowing = [decimal]0
$ttmNetBorrowing = $fy26NetBorrowing + $q1fy27NetBorrowing - $q1fy26NetBorrowing
$rawOwnerCash = $ttmNetIncome + $ttmDandA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
Write-Output "`nMechanical TTM owner-cash bridge (not normalized):"
Write-Output ("Net borrowing: {0:N3} + {1:N3} - {2:N3} = {3:N3}" -f $fy26NetBorrowing,$q1fy27NetBorrowing,$q1fy26NetBorrowing,$ttmNetBorrowing)
Write-Output ("{0:N3} + {1:N3} - {2:N3} - ({3:N3}) - {4:N3} + {5:N3} = {6:N3}" -f `
    $ttmNetIncome,$ttmDandA,$ttmCapex,$ttmWCInvestment,$ttmOtherReinvestment,$ttmNetBorrowing,$rawOwnerCash)
