$ErrorActionPreference = 'Stop'

$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv')
$recovery = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-recovery.csv')
$outputPath = Join-Path $PSScriptRoot '02-model-schedules.md'

function Show-Amounts {
    param([object[]]$Values)
    return ($Values | ForEach-Object { '{0:0}' -f [double]$_ }) -join '/'
}
function Show-Percent {
    param([double]$Value)
    return '{0:0.0}%' -f (100*$Value)
}

$lines = @(
    '# Annual forecast and valuation schedules'
    ''
    'USD millions, rounded. Annual periods end on December 19 in 2027 through 2036. P11 is the terminal year.'
    ''
    'Product revenue cells show Sportsbook / iGaming / Predictions / Other. Cost cells show gaming tax / direct cash / marketing / technology / corporate / SBC / D&A.'
    'Income bridge cells show interest / tax / normalized income to common. Investment cells show capex / change in operating working capital / other reinvestment.'
    'Balance cells show operating assets / operating liabilities / financial debt / operating equity. Equity includes the owner cash contribution or distribution.'
    ''
)
foreach ($case in $summary | Where-Object ID -ne 'R') {
    $id = $case.ID
    $end = $terminal | Where-Object ID -eq $id
    $lines += ('## {0} - {1} - ${2:0.00}/share' -f $id,$case.Name,[double]$case.PerShare)
    $lines += ''
    $lines += '| P | Products | Revenue | Costs | EBIT (%) | Income bridge | Investment | Net borrowing | Operating balance | Owner CF / PV |'
    $lines += '|---:|---|---:|---|---|---|---|---:|---|---|'
    foreach ($row in $annual | Where-Object ID -eq $id) {
        $products = Show-Amounts @($row.Sports,$row.Casino,$row.Predictions,$row.Other)
        $costs = Show-Amounts @($row.GamingTax,$row.Direct,$row.Marketing,$row.Tech,$row.Corporate,$row.SBC,$row.DA)
        $income = Show-Amounts @($row.Interest,$row.CashTax,$row.NetIncome)
        $investment = Show-Amounts @($row.Capex,$row.WCInvest,$row.OtherInvest)
        $balance = Show-Amounts @($row.OpAssets,$row.OpLiabs,$row.Debt,$row.OperatingEquity)
        $owner = Show-Amounts @($row.OwnerCF,$row.PV)
        $lines += ('| {0} | {1} | {2} | {3} | {4} ({5}) | {6} | {7} | {8} | {9} | {10} |' -f
            $row.Period,$products,(Show-Amounts @($row.Revenue)),$costs,(Show-Amounts @($row.EBIT)),
            (Show-Percent $row.Margin),$income,$investment,(Show-Amounts @($row.Borrow)),$balance,$owner)
    }
    $lines += ''
    $lines += ('P5/P10 revenue {0}, differences from research {1}/{2}. FY2027 modeled fiscal revenue/adjusted EBITDA proxy {3}. P2 demand/EBIT-margin shock vs same case without cycle {4}/{5} points. P2 gross/first-lien leverage proxy {6:0.00}/{7:0.00}x.' -f
        (Show-Amounts @($case.Period5,$case.Period10)),(Show-Percent $case.P5vsResearch),(Show-Percent $case.P10vsResearch),
        (Show-Amounts @($case.Fiscal27Revenue,$case.Fiscal27AdjustedProxy)),(Show-Percent $case.P2RevenueShock),
        (Show-Percent $case.P2MarginShock),[double]$case.P2GrossLeverage,[double]$case.P2FirstLienLeverage)
    $lines += ''
    $lines += ('P11 revenue/EBIT/NOPAT {0}. Interest/tax/net income {1}. Capex/DA/WC/other {2}. Net investment/borrow/owner CF {3}. Operating balance {4}. Undiscounted terminal value {5}. PV period 1-10 / terminal / excess assets {6}.' -f
        (Show-Amounts @($end.TerminalRevenue,$end.TerminalEBIT,$end.TerminalNOPAT)),
        (Show-Amounts @($end.TerminalInterest,$end.TerminalTax,$end.TerminalIncome)),
        (Show-Amounts @($end.TerminalCapex,$end.TerminalDA,$end.TerminalWC,$end.TerminalOtherCapital)),
        (Show-Amounts @($end.TerminalReinvestment,$end.TerminalBorrow,$end.TerminalCF)),
        (Show-Amounts @($end.TerminalAssets,$end.TerminalLiabs,$end.TerminalDebtEnd,$end.TerminalEquityEnd)),
        (Show-Amounts @($end.TV)),(Show-Amounts @($end.PVAnnual,$end.PVTerminal,$end.Excess)))
    if ([double]$end.TerminalTaxShieldAtP10 -gt .001) {
        $lines += ('P11 literal cash tax {0}. Finite tax-shield value at period 10 {1}; the schedule uses the equivalent year-one tax in the growing perpetuity.' -f
            (Show-Amounts @($end.TerminalTaxCashActual)),(Show-Amounts @($end.TerminalTaxShieldAtP10)))
    }
    $lines += ''
}
$lines += '## R - Debt Restructuring'
$lines += ''
$lines += ('Gross realizations {0}; unfloored recovery and present value {1}; per share unfloored ${2:0.00}, floored ${3:0.00}.' -f
    (Show-Amounts @($recovery.Gross)),(Show-Amounts @($recovery.UnflooredAtRecovery,$recovery.UnflooredPV)),
    [double]$recovery.UnflooredPerShare,[double]$recovery.PerShare)
$lines += ''
$lines += '| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Ratios held at peak margin |'
$lines += '|---|---:|---:|---:|---:|'
foreach ($case in $summary) {
    $lines += ('| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} |' -f $case.ID,
        [double]$case.Minus100,[double]$case.Plus100,[double]$case.NoNewBorrow,[double]$case.PeakMargin)
}
$lines += ''
$lines += '| ID | Name | Probability | Per-share value |'
$lines += '|---|---|---:|---:|'
foreach ($case in $summary) {
    $lines += ('| {0} | {1} | {2:0%} | {3:0.00} |' -f $case.ID,$case.Name,
        [double]$case.Probability,[double]$case.PerShare)
}
$weighted = ($summary | ForEach-Object { [double]$_.Probability*[double]$_.PerShare } | Measure-Object -Sum).Sum
$lines += ('| | Probability-weighted | 100% | {0:0.00} |' -f $weighted)
$lines | Set-Content -Encoding UTF8 -LiteralPath $outputPath
$lines
