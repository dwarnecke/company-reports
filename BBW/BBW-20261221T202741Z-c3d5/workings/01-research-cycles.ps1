$ErrorActionPreference = 'Stop'

# Filed dollars in thousands. Positive net interest is an expense.
# Each row is fiscal year, revenue, pretax income, signed net interest, capex, operating cash flow.
$history = @(
    @(2007, 474361, 35023, -1531, 32101, 56374),
    @(2008, 467861, 7227, -799, 21620, 23615),
    @(2009, 395906, -23840, -143, 5727, 23990),
    @(2010, 401452, -2472, -250, 14086, 22021),
    @(2011, 394375, -2652, -81, 12035, 16010),
    @(2012, 380941, -48429, 3, 16633, 14864),
    @(2013, 379069, -2118, -259, 19055, 19058),
    @(2014, 392354, 16024, 53, 10790, 34884),
    @(2015, 377694, 17898, -143, 22466, 32047),
    @(2016, 364204, 5309, 5, 27251, 16014),
    @(2017, 357866, 13813, 11, 17763, 21088),
    @(2018, 336585, -18507, 85, 11253, 9683),
    @(2019, 338543, 1561, 15, 12384, 21609),
    @(2020, 255310, -20186, 10, 5046, 13386),
    @(2021, 411522, 50710, -5, 8130, 28077),
    @(2022, 467937, 61924, 19, 13634, 47276),
    @(2023, 486114, 66329, -929, 18295, 64310),
    @(2024, 496404, 67141, -861, 19317, 47087),
    @(2025, 529832, 67227, -801, 25545, 65052)
)
$windows = @(
    @{Label = 'Recession and reset through recovery in margin'; Peak = 2007; RevenueTrough = 2013; MarginTrough = 2012; End = 2015},
    @{Label = 'Merchandise and traffic reset through last pre-COVID year'; Peak = 2014; RevenueTrough = 2018; MarginTrough = 2018; End = 2019},
    @{Label = 'Pandemic through recovery'; Peak = 2019; RevenueTrough = 2020; MarginTrough = 2020; End = 2021}
)

$rows = foreach ($entry in $history) {
    $year, $sales, $pretax, $netInterest, $capex, $cashOperations = $entry
    $ebit = $pretax + $netInterest
    [pscustomobject]@{ Year = $year; Revenue = $sales / 1000; EBIT = $ebit / 1000; Margin = $ebit / $sales;
        Capex = if ($null -ne $capex) { $capex / 1000 }; CFO = if ($null -ne $cashOperations) { $cashOperations / 1000 } }
}

$table = @(
    '| Fiscal year | Revenue ($m) | EBIT ($m) | EBIT margin | Capex ($m) | Operating cash flow ($m) |'
    '|---|---:|---:|---:|---:|---:|'
    $rows | ForEach-Object {
        $cashCapex = if ($null -eq $_.Capex) { 'n/a' } else { '{0:N2}' -f $_.Capex }
        $cashOperations = if ($null -eq $_.CFO) { 'n/a' } else { '{0:N2}' -f $_.CFO }
        '| {0} | {1:N2} | {2:N2} | {3:P2} | {4} | {5} |' -f $_.Year, $_.Revenue, $_.EBIT, $_.Margin, $cashCapex, $cashOperations
    }
)
$table | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '01-research-cycle-financials.md')
$table
foreach ($window in $windows) {
    $peak = $rows | Where-Object Year -eq $window.Peak
    $revenueTrough = $rows | Where-Object Year -eq $window.RevenueTrough
    $marginTrough = $rows | Where-Object Year -eq $window.MarginTrough
    $period = $rows | Where-Object { $_.Year -ge $window.Peak -and $_.Year -le $window.End }
    $mean = ($period | Measure-Object -Property Margin -Average).Average
    $revenueDrawdown = $revenueTrough.Revenue / $peak.Revenue - 1
    $marginChange = 100 * ($marginTrough.Margin - $peak.Margin)
    '{0}: sales drawdown {1:P2}, margin {2:P2} to {3:P2} ({4:N2} pp), arithmetic mean {5:P2}' -f
        $window.Label, $revenueDrawdown, $peak.Margin, $marginTrough.Margin, $marginChange, $mean
}
$marginPeak2015 = ($rows | Where-Object Year -eq 2015).Margin
'2015 local margin peak {0:P2}' -f $marginPeak2015
