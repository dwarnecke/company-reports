# Tencent Music Entertainment Group (TME) research-stage baseline
# Units: RMB millions except per-share data and ratios.
# Sources and line references are documented in the research-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
[decimal]$known = ([decimal]100 + [decimal]25 - [decimal]10) / [decimal]5
if ($known -ne [decimal]23) { throw "Decimal arithmetic sanity check failed" }

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]31244; GrossProfit=[decimal]9404; CoreOperatingProfit=[decimal]2717; ReportedOperatingProfit=[decimal]3800; NetIncomeCommon=[decimal]3029; DA=[decimal]1001; Capex=[decimal]2758; WorkingCapitalInvestment=[decimal]-573; SBC=[decimal]752},
    [pscustomobject]@{Year=2022; Revenue=[decimal]28339; GrossProfit=[decimal]8773; CoreOperatingProfit=[decimal]3216; ReportedOperatingProfit=[decimal]4443; NetIncomeCommon=[decimal]3677; DA=[decimal]1160; Capex=[decimal]1053; WorkingCapitalInvestment=[decimal]-2221; SBC=[decimal]823},
    [pscustomobject]@{Year=2023; Revenue=[decimal]27752; GrossProfit=[decimal]9795; CoreOperatingProfit=[decimal]4777; ReportedOperatingProfit=[decimal]6059; NetIncomeCommon=[decimal]4920; DA=[decimal]1004; Capex=[decimal]1164; WorkingCapitalInvestment=[decimal]-786; SBC=[decimal]670},
    [pscustomobject]@{Year=2024; Revenue=[decimal]28401; GrossProfit=[decimal]12025; CoreOperatingProfit=[decimal]7349; ReportedOperatingProfit=[decimal]8710; NetIncomeCommon=[decimal]6644; DA=[decimal]978; Capex=[decimal]1032; WorkingCapitalInvestment=[decimal]-1556; SBC=[decimal]596},
    [pscustomobject]@{Year=2025; Revenue=[decimal]32902; GrossProfit=[decimal]14535; CoreOperatingProfit=[decimal]9678; ReportedOperatingProfit=[decimal]13364; NetIncomeCommon=[decimal]11056; DA=[decimal]1375; Capex=[decimal]1188; WorkingCapitalInvestment=[decimal]1033; SBC=[decimal]669}
)

function Pct([decimal]$n, [decimal]$d) {
    return [math]::Round([double](($n / $d) * [decimal]100), 2)
}

"Known decimal test: 100 + 25 - 10, divided by 5 = $known"
""
"Five-year history and ratios"
"Year | Revenue | Gross margin | Core operating margin* | Reported IFRS operating margin** | Common net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue"
foreach ($row in $history) {
    "{0} | {1} | {2:N2}% | {3:N2}% | {4:N2}% | {5:N2}% | {6:N2}% | {7:N2}% | {8:N2}% | {9:N2}%" -f `
        $row.Year, $row.Revenue, (Pct $row.GrossProfit $row.Revenue), (Pct $row.CoreOperatingProfit $row.Revenue), `
        (Pct $row.ReportedOperatingProfit $row.Revenue), (Pct $row.NetIncomeCommon $row.Revenue), (Pct $row.DA $row.Revenue), (Pct $row.Capex $row.Revenue), `
        (Pct $row.WorkingCapitalInvestment $row.Revenue), (Pct $row.SBC $row.Revenue)
}
"* Gross profit less selling/marketing and G&A."
"** Includes interest income and other gains under TME's IFRS presentation, including the RMB2,373m UMG deemed-disposal gain in 2025."

# TTM = FY 2025 + H1 2026 - H1 2025.
$fy = [ordered]@{
    Revenue=[decimal]32902; NetIncomeCommon=[decimal]11056; DA=[decimal]1375; Capex=[decimal]1188
    WorkingCapitalInvestment=[decimal]1033; SBC=[decimal]669; AcquisitionCash=[decimal]1056; NetBorrowing=[decimal]-2131
}
$cy = [ordered]@{
    Revenue=[decimal]16828; NetIncomeCommon=[decimal]4562; DA=[decimal]757; Capex=[decimal]432
    WorkingCapitalInvestment=[decimal]1150; SBC=[decimal]339; AcquisitionCash=[decimal]7415; NetBorrowing=[decimal]12715
}
$py = [ordered]@{
    Revenue=[decimal]15798; NetIncomeCommon=[decimal]6700; DA=[decimal]667; Capex=[decimal]558
    WorkingCapitalInvestment=[decimal]1019; SBC=[decimal]297; AcquisitionCash=[decimal]1053; NetBorrowing=[decimal]0
}

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = $fy[$key] + $cy[$key] - $py[$key] }

""
"TTM bridge: FY2025 + H1 2026 - H1 2025"
"Line | FY2025 | H1 2026 | H1 2025 | TTM"
foreach ($key in $ttm.Keys) {
    "{0} | {1} | {2} | {3} | {4}" -f $key,$fy[$key],$cy[$key],$py[$key],$ttm[$key]
}
"Working-capital investment for H1 2026 and H1 2025 is the filing's disclosed main operating-asset/liability movement (RMB1,150m and RMB1,019m), not a complete interim reconciliation; therefore the RMB1,164m TTM amount is an approximation."

[decimal]$ownerCashBeforeAcqAndDebt = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment
[decimal]$ownerCashAfterAcqAndDebt = $ownerCashBeforeAcqAndDebt - $ttm.AcquisitionCash + $ttm.NetBorrowing
""
"Mechanical owner-cash bridge before normalization"
"Net income attributable to common: $($ttm.NetIncomeCommon)"
"+ D&A: $($ttm.DA)"
"- capex: $($ttm.Capex)"
"- working-capital investment: $($ttm.WorkingCapitalInvestment)"
"= pre-acquisition, pre-borrowing cash bridge: $ownerCashBeforeAcqAndDebt"
"- cash acquisition reinvestment: $($ttm.AcquisitionCash)"
"+ net borrowing: $($ttm.NetBorrowing)"
"= acquisition-cycle cash bridge: $ownerCashAfterAcqAndDebt"
"Note: normalized owner cash must begin with normalized common net income. The after-tax and minority allocation of the TTM normalization items is not disclosed, so this research-stage bridge deliberately retains reported common net income and is not the normalized valuation input."

# TTM volatile/non-operating items in 'other gains, net'.
# Each TTM amount is FY2025 + H1 2026 - H1 2025.
$ttmOtherGains = [ordered]@{
    UMGDeemedDisposalGain = [decimal]2373 + [decimal]0 - [decimal]2373
    DividendsFromInvestments = [decimal]173 + [decimal]107 - [decimal]92
    GovernmentGrantsAndTaxRebates = [decimal]59 + [decimal]53 - [decimal]20
    AcquisitionConsiderationLiabilityFVGain = [decimal]0 + [decimal]28 - [decimal]0
    InvestmentFVGain = [decimal]49 + [decimal]11 - [decimal]39
    NetEquityInvestmentGain = [decimal]8 + [decimal]2 - [decimal]3
    AssociateImpairment = [decimal]-82 + [decimal]0 - [decimal]0
    StepUpAcquisitionLoss = [decimal]-6 + [decimal]0 - [decimal]0
    Other = [decimal]58 + [decimal]17 - [decimal]44
}
""
"TTM volatile/non-operating items within other gains, net"
foreach ($key in $ttmOtherGains.Keys) { "$key`: $($ttmOtherGains[$key])" }
"TTM other gains total: $(($ttmOtherGains.Values | Measure-Object -Sum).Sum)"

# Diluted share count: latest supported H1 2026 weighted average.
[decimal]$dilutedOrdinaryShares = 3132392396
[decimal]$adsEquivalent = $dilutedOrdinaryShares / [decimal]2
""
"Latest supported diluted count: $dilutedOrdinaryShares ordinary shares = $adsEquivalent ADS equivalents"
