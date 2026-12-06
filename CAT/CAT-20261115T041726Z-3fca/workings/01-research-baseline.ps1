# Caterpillar research-stage baseline calculations
# All dollar inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Sanity check required by the analytical policy.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw "Decimal arithmetic sanity check failed" }
Write-Output "Known decimal check: 1 + 2 = $known"

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round(($numerator / $denominator) * [decimal]100, 2)
}

# TTM = FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]67589, [decimal]58640, [decimal]48456)
    NetIncomeAttributableToCommon = @([decimal]8884, [decimal]9429, [decimal]6482)
    DepreciationAndAmortization = @([decimal]2262, [decimal]1826, [decimal]1664)
    CapexExcludingEquipmentLeasedToOthers = @([decimal]2821, [decimal]2012, [decimal]1923)
}

Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025):"
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $result = $v[0] + $v[1] - $v[2]
    $recheck = ($v[0] - $v[2]) + $v[1]
    if ($result -ne $recheck) { throw "TTM recheck failed for $line" }
    Write-Output ("{0}: {1} + {2} - {3} = {4}; recheck = {5}" -f $line,$v[0],$v[1],$v[2],$result,$recheck)
}

# Working-capital cash impacts are the eight comparable operating cash-flow lines.
# Investment is the negative of their aggregate cash impact. Finance-receivable and
# leased-equipment additions are excluded because they are separate reinvestment lines.
$wcFY2025 = @([decimal]-2138,-1477,1179,438,187,1933,-176,-294)
$wc9M2026 = @([decimal]-3761,-4118,1752,354,107,4002,-251,237)
$wc9M2025 = @([decimal]-788,-2015,1086,51,-296,1649,-138,-355)

$wcCashFY2025 = ($wcFY2025 | Measure-Object -Sum).Sum
$wcCash9M2026 = ($wc9M2026 | Measure-Object -Sum).Sum
$wcCash9M2025 = ($wc9M2025 | Measure-Object -Sum).Sum
$wcInvFY2025 = -$wcCashFY2025
$wcInv9M2026 = -$wcCash9M2026
$wcInv9M2025 = -$wcCash9M2025
$wcInvTTM = $wcInvFY2025 + $wcInv9M2026 - $wcInv9M2025
$wcRecheck = -($wcCashFY2025 + $wcCash9M2026 - $wcCash9M2025)
if ($wcInvTTM -ne $wcRecheck) { throw "Working-capital TTM recheck failed" }
Write-Output "`nWorking-capital cash impact and investment:"
Write-Output "FY2025 cash impact $wcCashFY2025; investment $wcInvFY2025"
Write-Output "9M2026 cash impact $wcCash9M2026; investment $wcInv9M2026"
Write-Output "9M2025 cash impact $wcCash9M2025; investment $wcInv9M2025"
Write-Output "TTM investment: $wcInvFY2025 + $wcInv9M2026 - $wcInv9M2025 = $wcInvTTM; recheck = $wcRecheck"

# Five-year history. Operating profit is included to show operating margin in addition
# to the requested common-net-income margin. WCInvestment uses the definition above.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]50971; OperatingProfit=[decimal]6878; NetIncome=[decimal]6489; DA=[decimal]2352; Capex=[decimal]1093; WCInvestment=[decimal]647; SBC=[decimal]200},
    [pscustomobject]@{Year=2022; Revenue=[decimal]59427; OperatingProfit=[decimal]7904; NetIncome=[decimal]6705; DA=[decimal]2219; Capex=[decimal]1296; WCInvestment=[decimal]1800; SBC=[decimal]193},
    [pscustomobject]@{Year=2023; Revenue=[decimal]67060; OperatingProfit=[decimal]12966; NetIncome=[decimal]10335; DA=[decimal]2144; Capex=[decimal]1597; WCInvestment=[decimal]-151; SBC=[decimal]208},
    [pscustomobject]@{Year=2024; Revenue=[decimal]64809; OperatingProfit=[decimal]13072; NetIncome=[decimal]10792; DA=[decimal]2153; Capex=[decimal]1988; WCInvestment=[decimal]859; SBC=[decimal]223},
    [pscustomobject]@{Year=2025; Revenue=[decimal]67589; OperatingProfit=[decimal]11151; NetIncome=[decimal]8884; DA=[decimal]2262; Capex=[decimal]2821; WCInvestment=[decimal]348; SBC=[decimal]242}
)

Write-Output "`nFive-year ratios (% of revenue):"
$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        OperatingMarginPct = Pct $_.OperatingProfit $_.Revenue
        CommonNetMarginPct = Pct $_.NetIncome $_.Revenue
        DAPct = Pct $_.DA $_.Revenue
        CapexPct = Pct $_.Capex $_.Revenue
        WCInvestmentPct = Pct $_.WCInvestment $_.Revenue
        SBCPct = Pct $_.SBC $_.Revenue
    }
} | Format-Table -AutoSize | Out-String | Write-Output

# Segment margins and reconciliation, FY2025/FY2024.
$segments = @(
    [pscustomobject]@{Segment='Construction Industries'; Rev25=[decimal]25060; Rev24=[decimal]25455; Profit25=[decimal]4675; Profit24=[decimal]6165},
    [pscustomobject]@{Segment='Resource Industries'; Rev25=[decimal]12474; Rev24=[decimal]12471; Profit25=[decimal]1988; Profit24=[decimal]2538},
    [pscustomobject]@{Segment='Power & Energy'; Rev25=[decimal]32201; Rev24=[decimal]28854; Profit25=[decimal]6418; Profit24=[decimal]5736},
    [pscustomobject]@{Segment='Financial Products'; Rev25=[decimal]4220; Rev24=[decimal]4053; Profit25=[decimal]966; Profit24=[decimal]932},
    [pscustomobject]@{Segment='All Other'; Rev25=[decimal]327; Rev24=[decimal]344; Profit25=[decimal]-8; Profit24=[decimal]43},
    [pscustomobject]@{Segment='Corporate items / eliminations'; Rev25=[decimal]-6693; Rev24=[decimal]-6368; Profit25=[decimal]-2888; Profit24=[decimal]-2342}
)
$rev25Total = ($segments.Rev25 | Measure-Object -Sum).Sum
$rev24Total = ($segments.Rev24 | Measure-Object -Sum).Sum
$profit25Total = ($segments.Profit25 | Measure-Object -Sum).Sum
$profit24Total = ($segments.Profit24 | Measure-Object -Sum).Sum
if ($rev25Total -ne 67589 -or $rev24Total -ne 64809 -or $profit25Total -ne 11151 -or $profit24Total -ne 13072) {
    throw "Segment reconciliation failed"
}
Write-Output "Segment reconciliation: revenue $rev25Total / $rev24Total; operating profit $profit25Total / $profit24Total"
Write-Output "Segment profit margins:"
$segments | ForEach-Object {
    [pscustomobject]@{
        Segment=$_.Segment
        Margin2025Pct=if ($_.Rev25 -ne 0) { Pct $_.Profit25 $_.Rev25 } else { $null }
        Margin2024Pct=if ($_.Rev24 -ne 0) { Pct $_.Profit24 $_.Rev24 } else { $null }
    }
} | Format-Table -AutoSize | Out-String | Write-Output

# Shares: latest cover shares plus current-quarter treasury-stock dilution increment.
$coverSharesMillions = [decimal]457.594174
$quarterBasicMillions = [decimal]459.1
$quarterDilutedMillions = [decimal]460.9
$dilutionIncrementMillions = $quarterDilutedMillions - $quarterBasicMillions
$valuationDilutedMillions = $coverSharesMillions + $dilutionIncrementMillions
Write-Output "Shares: $coverSharesMillions + ($quarterDilutedMillions - $quarterBasicMillions) = $valuationDilutedMillions million"

# Balance-sheet arithmetic and explicit excess-cash judgment.
$cash = [decimal]7929
$liquidMarketableSecurities = [decimal]1600
$restrictedCash = [decimal]6
$minimumOperatingCash = [decimal]6000
$excessLiquidAssets = $cash + $liquidMarketableSecurities - $minimumOperatingCash
$debtMPE = [decimal]36 + [decimal]10614
$debtFinancialProducts = [decimal]4855 + [decimal]8144 + [decimal]21552
$totalDebt = $debtMPE + $debtFinancialProducts
Write-Output "Debt: MP&E $debtMPE + Financial Products $debtFinancialProducts = $totalDebt"
Write-Output "Excess liquid assets at 2026-09-30: $cash cash + $liquidMarketableSecurities liquid marketable securities - $minimumOperatingCash minimum = $excessLiquidAssets; restricted cash separately excluded = $restrictedCash"

# Comparable disclosed restructuring expense. TTM = FY2025 + 9M2026 - 9M2025.
$restructuringFY2025 = [decimal]448
$restructuring9M2026 = [decimal]284
$restructuring9M2025 = [decimal]129
$restructuringTTM = $restructuringFY2025 + $restructuring9M2026 - $restructuring9M2025
Write-Output "TTM restructuring expense: $restructuringFY2025 + $restructuring9M2026 - $restructuring9M2025 = $restructuringTTM"

# Other reinvestment and financing inputs that are distinct from the filed capex line.
$leasedFleetSpendFY2025 = [decimal]1465
$leasedFleetSpend9M2026 = [decimal]1214
$leasedFleetSpend9M2025 = [decimal]1021
$leasedFleetSpendTTM = $leasedFleetSpendFY2025 + $leasedFleetSpend9M2026 - $leasedFleetSpend9M2025

# Disposal proceeds combine leased assets and ordinary PP&E, so this is a combined
# net-investment measure, not a pure leased-fleet measure.
$combinedDisposalsFY2025 = [decimal]708
$combinedDisposals9M2026 = [decimal]773
$combinedDisposals9M2025 = [decimal]544
$combinedDisposalsTTM = $combinedDisposalsFY2025 + $combinedDisposals9M2026 - $combinedDisposals9M2025
$leasedAndPPENetTTM = $leasedFleetSpendTTM - $combinedDisposalsTTM

$netFinanceReceivableFY2025 = [decimal]15329 - [decimal]13515 - [decimal]71
$netFinanceReceivable9M2026 = [decimal]13123 - [decimal]12149 - [decimal]56
$netFinanceReceivable9M2025 = [decimal]10964 - [decimal]9890 - [decimal]26
$netFinanceReceivableTTM = $netFinanceReceivableFY2025 + $netFinanceReceivable9M2026 - $netFinanceReceivable9M2025

$netBorrowingFY2025 = ([decimal]1976 + [decimal]9129) - ([decimal]51 + [decimal]8030) + [decimal]1106
$netBorrowing9M2026 = [decimal]10490 - [decimal]7495 - [decimal]748
$netBorrowing9M2025 = [decimal]8454 - [decimal]6205 + [decimal]106
$netBorrowingTTM = $netBorrowingFY2025 + $netBorrowing9M2026 - $netBorrowing9M2025

Write-Output "TTM gross leased-equipment spend: $leasedFleetSpendFY2025 + $leasedFleetSpend9M2026 - $leasedFleetSpend9M2025 = $leasedFleetSpendTTM"
Write-Output "TTM combined leased-asset and PP&E disposal proceeds: $combinedDisposalsFY2025 + $combinedDisposals9M2026 - $combinedDisposals9M2025 = $combinedDisposalsTTM"
Write-Output "TTM leased-equipment spend less combined disposals: $leasedFleetSpendTTM - $combinedDisposalsTTM = $leasedAndPPENetTTM"
Write-Output "TTM net finance-receivable investment: $netFinanceReceivableFY2025 + $netFinanceReceivable9M2026 - $netFinanceReceivable9M2025 = $netFinanceReceivableTTM"
Write-Output "TTM net borrowing: $netBorrowingFY2025 + $netBorrowing9M2026 - $netBorrowing9M2025 = $netBorrowingTTM"

# Valuation-date event after the last balance sheet: Cat Financial issued these notes
# on 2026-11-13. This does not establish total valuation-date debt because intervening
# repayments and commercial-paper movements are not disclosed.
$postQuarterFloatingNotes = [decimal]400
$postQuarterFixedNotes = [decimal]600
$postQuarterGrossDebtIssued = $postQuarterFloatingNotes + $postQuarterFixedNotes
$postQuarterNetProceeds = [decimal]399.400 + [decimal]598.974
Write-Output "Known post-quarter debt issued: $postQuarterFloatingNotes + $postQuarterFixedNotes = $postQuarterGrossDebtIssued; disclosed net proceeds = $postQuarterNetProceeds"
