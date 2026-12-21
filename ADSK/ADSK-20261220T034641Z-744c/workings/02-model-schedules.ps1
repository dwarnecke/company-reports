$ErrorActionPreference = 'Stop'
$caseIds = @('A', 'B', 'C', 'D')
$outputFile = Join-Path $PSScriptRoot '02-model-schedules.md'
$summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv')

function Format-Number($value) { '{0:N0}' -f [double]$value }
function Format-Percent($value) { '{0:P1}' -f [double]$value }
function Format-Amount($value) { '{0:N2}' -f [double]$value }
function Format-Group($values) { ($values | ForEach-Object { Format-Number $_ }) -join ' / ' }

$lines = foreach ($case in $caseIds) {
    $forecasts = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$case-forecast.csv"))
    $statements = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$case-cashflow.csv"))
    $result = $summary | Where-Object { $_.ID -eq $case }
    "### $case. $($result.Name)"
    ''
    'Families show AEC / AutoCAD and LT / manufacturing / media and other / MaintainX. Cost lines show direct cost / sales and marketing / R&D / G&A / purchased-intangible amortization / exit costs. Operating profit includes SBC. Amounts in USD millions.'
    ''
    '| Year | Revenue | Growth | Families | Costs | EBIT / margin | Interest / tax / common net income |'
    '|---:|---:|---:|---|---|---|---|'
    for ($i=0; $i -lt $forecasts.Count; $i++) {
        $f = $forecasts[$i]
        $s = $statements[$i]
        $families = Format-Group @($f.AEC,$f.AutoCAD,$f.MFG,$f.MediaOther,$f.MaintainX)
        $costs = Format-Group @($f.DirectCost,$f.SM,$f.RD,$f.GA,$s.IntangibleAmort,$f.Exit)
        $pretax = Format-Group @($s.Interest,$s.Tax,$s.CommonNI)
        '| {0} | {1} | {2} | {3} | {4} | {5} / {6} | {7} |' -f $s.Year,(Format-Number $s.Revenue),(Format-Percent $s.Growth),$families,$costs,(Format-Number $s.EBIT),(Format-Percent $s.Margin),$pretax
    }
    ''
    '| Year | Capex / D&A / WC investment / other investment | Net investment | Net borrowing | Owner cash / PV | Operating assets / operating liabilities / debt / equity |'
    '|---:|---|---:|---:|---|---|'
    foreach ($s in $statements) {
        $reinvest = Format-Group @($s.Capex,$s.DA,$s.WCInvestment,$s.OtherInvestment)
        $flows = Format-Group @($s.OwnerCF,$s.PV)
        $balance = Format-Group @($s.Assets,$s.Liabilities,$s.Debt,$s.Equity)
        '| {0} | {1} | {2} | {3} | {4} | {5} |' -f $s.Year,$reinvest,(Format-Number $s.NetInvestment),(Format-Number $s.Borrowing),$flows,$balance
    }
    ''
    'Terminal revenue {0}, EBIT {1}, NOPAT {2}, interest {3}, common net income {4}, net investment {5}, borrowing {6} and owner cash flow {7}.' -f (Format-Number $result.TerminalRevenue),(Format-Number $result.TerminalEbit),(Format-Number $result.TerminalNopat),(Format-Number $result.TerminalInterest),(Format-Number $result.TerminalNI),(Format-Number $result.TerminalInvestment),(Format-Number $result.TerminalBorrowing),(Format-Number $result.TerminalOwnerCF)
    'Terminal value {0}, present value of explicit cash flow {1}, present value of terminal value {2}, and value per share ${3}.' -f (Format-Number $result.TerminalValue),(Format-Number $result.PVExplicit),(Format-Number $result.PVTerminal),(Format-Amount $result.Value)
    ''
}
$lines | Set-Content -LiteralPath $outputFile -Encoding UTF8
$lines
''
'| ID | Lower rate | Higher rate | No new borrowing | Peak held | Base | Terminal extra investment | Size deviations |'
'|---|---:|---:|---:|---:|---:|---:|---|'
foreach ($result in $summary) {
    $extra = if ($result.TerminalExtraInvestment) { Format-Number $result.TerminalExtraInvestment } else { '-' }
    $size = if ($result.Prior5Diff) { (Format-Percent $result.Prior5Diff) + ' / ' + (Format-Percent $result.Prior10Diff) } else { '-' }
    '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $result.ID,(Format-Amount $result.LowRate),(Format-Amount $result.HighRate),(Format-Amount $result.WithoutNewBorrowing),(Format-Amount $result.PeakHeld),(Format-Amount $result.Value),$extra,$size
}
