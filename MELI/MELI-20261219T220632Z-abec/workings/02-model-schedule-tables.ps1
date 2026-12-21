Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$schedules=Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$results=Get-Content -Raw (Join-Path $PSScriptRoot '02-model-results.json') | ConvertFrom-Json

function Show-Row($Values) {
    '| ' + ($Values -join ' | ') + ' |'
}
function F($Number) { '{0:F2}' -f [decimal]$Number }
function Pct($Number) { '{0:P1}' -f [decimal]$Number }

$report = @(
    $e=$results.Outcomes[4]
    'Default recovered {0}, claims {1}.' -f (F $e.Recovered),(F $e.Claims)
    $o=$results.Outcomes[0].Opening
    'Valuation-date opening: FY26 {0}, Q426 {1}, predate NI {2}, net investment {3}, borrowing {4}, cash {5}, debt {6}, equity {7}, invested capital {8}.' -f (F $o.FY26),(F $o.Q426),(F $o.StubNetIncome),(F $o.StubInvestment),(F $o.StubBorrowing),(F $o.StubCash),(F $o.Debt),(F $o.Equity),(F $o.Capital)
    'Opening net operating balances: plant {0}, commerce WC {1}, settlement {2}, reserve {3}, net loan {4}, other {5}.' -f (F $o.Plant),(F $o.CommerceWC),(F $o.Payment),(F $o.Reserve),(F $o.NetLoan),(F $o.Other)
    foreach ($id in 'A','B','C','D') {
        $case=$results.Outcomes | Where-Object { $_.ID -eq $id }
        $rows=@($schedules | Where-Object { $_.ID -eq $id })
        "## $id. $($case.Name)"
        ''
        'P11 revenue {0}; EBIT {1}; NOPAT {2}; net income {3}; investment {4}; borrowing {5}; owner CF {6}; TV {7}; PV TV {8}; PV explicit {9}.' -f (F $case.TermRevenue),(F $case.TermEBIT),(F $case.Nopat),(F $case.TermNI),(F $case.TermInvestment),(F $case.TermBorrow),(F $case.TermCash),(F $case.TV),(F $case.PVTV),(F $case.PV)
        ''
        '| P | Commerce | Fintech | Revenue | EBIT % | EBIT | Interest | FX | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) { Show-Row @($row.Period,(F $row.Commerce),(F $row.Fintech),(F $row.Revenue),(Pct $row.Margin),(F $row.EBIT),(F $row.Interest),(F $row.FX),(F $row.Tax),(F $row.NI),(F $row.DA),(F $row.Capex),(F $row.WCInvestment),(F $row.OtherReinvestment),(F $row.Borrow),(F $row.Owner)) }
        ''
        '| P | Productive assets | Commerce WC | Payments net | Reserve | Loans net of operating funding | Other net operating | Invested capital | Debt | Operating equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) { Show-Row @($row.Period,(F $row.Plant),(F $row.CommerceWC),(F $row.Payment),(F $row.Reserve),(F $row.NetLoan),(F $row.Other),(F $row.Capital),(F $row.Debt),(F $row.Equity)) }
        ''
        '| P | Brazil | Mexico | Argentina | Other | GMV | Items (bn) | Acquiring TPV | Fees | Ads | Shipping | Merchandise | Payments and wallet | Credit | Devices |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) { Show-Row @($row.Period,(F $row.Brazil),(F $row.Mexico),(F $row.Argentina),(F $row.OtherGeography),(F $row.GMV),(F $row.Items),(F $row.Acquiring),(F $row.Fees),(F $row.Ads),(F $row.Shipping),(F $row.Merchandise),(F $row.Payments),(F $row.Credit),(F $row.Devices)) }
        ''
    }
    '| ID | Base | Raw | r - 100 bp | r + 100 bp | No new borrowing | Hold P7 ratios |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($value in $values) { Show-Row @($value.ID,(F $value.Base),(F $value.Raw),(F $value.RMinus),(F $value.RPlus),(F $value.NoBorrow),(F $value.Held)) }
)
$report | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$report
