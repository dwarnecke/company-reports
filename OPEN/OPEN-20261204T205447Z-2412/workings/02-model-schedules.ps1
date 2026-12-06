$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$model = & $modelPath -Objects
$openingBook = [decimal]713 + [decimal]378 + [decimal]1924
$closingBook = [decimal]1005 + [decimal]193 + [decimal]1120
$openingCash = [decimal]671
$closingCash = [decimal]962
$operatingCash = [decimal]500
$historicalEbit = [decimal]-287
$averageBookCapital = ($openingBook + $closingBook - $openingCash - $closingCash + [decimal]2 * $operatingCash) / [decimal]2
$historicalRoic = $historicalEbit / $averageBookCapital

function Format-Fields($Values, [string]$NumberFormat = '0.0') {
    return ($Values | ForEach-Object { $_.ToString($NumberFormat, [Globalization.CultureInfo]::InvariantCulture) }) -join '/'
}

$lines = [Collections.Generic.List[string]]::new()
$lines.Add(('FY2025 historical ROIC proxy: {0:P4} on average capital {1:N1} million' -f $historicalRoic,$averageBookCapital))
foreach ($outcome in $model.Outcomes) {
    $lines.Add('')
    $lines.Add(('### {0} — {1}' -f $outcome.Id,$outcome.Name))
    $lines.Add('')
    if ($outcome.Id -eq 'E') {
        $lines.Add(('VIE net sale proceeds {0:N2}; VIE surplus {1:N2}; residual {2:N2}; raw {3:N6}; floor {4:N6}' -f $outcome.Collateral,$outcome.VieSurplus,$outcome.ParentResidual,$outcome.Unfloored,$outcome.Value))
        continue
    }
    $lines.Add(('| P | Acquired/sold | Resale/fee revenue | Op. margin | SBC | Corp. interest/tax | Net income | D&A/capex | Net WC investment | Net borrow | Owner CF | PV |'))
    $lines.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($row in $outcome.Rows) {
        $lines.Add(('| {0} | {1} | {2} | {3:P2} | {4:0.0} | {5} | {6:0.0} | {7} | {8:0.0} | {9:0.0} | {10:0.0} | {11:0.0} |' -f $row.P,(Format-Fields ($row.Acquired,$row.Homes) '0'),(Format-Fields ($row.Principal,$row.FeeRevenue)),$row.Margin,$row.Sbc,(Format-Fields ($row.Interest,$row.Tax)),$row.Net,(Format-Fields ($row.Da,$row.Capex)),$row.WcChange,$row.Borrow,$row.Fcfe,$row.Dcf))
    }
    $lines.Add('')
    $lines.Add('| P | Cash/restricted | Inventory | Other current assets | Net fixed assets/goodwill | Assets | Operating payables/property funds | Parent debt | Equity |')
    $lines.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($row in $outcome.Rows) {
        $lines.Add(('| {0} | {1} | {2:0.0} | {3:0.0} | {4} | {5:0.0} | {6} | {7:0.0} | {8:0.0} |' -f $row.P,(Format-Fields ($row.Cash,$row.Restricted)),$row.Inventory,$row.Receivables,(Format-Fields ($row.Plant,$row.Goodwill)),$row.Assets,(Format-Fields ($row.Payables,$row.Warehouse)),$row.CorporateDebt,$row.Equity))
    }
    $lines.Add('')
    $lines.Add('| P | Gross resale | Selling/holding | Acq. expense | Direct fees cost | Fixed expense | Prop. interest | Fee closings | Fee per close |')
    $lines.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($row in $outcome.Rows) {
        $lines.Add(('| {0} | {1:0.0} | {2} | {3:0.0} | {4:0.0} | {5:0.0} | {6:0.0} | {7:0} | {8:0} |' -f $row.P,$row.Gross,(Format-Fields ($row.Direct,$row.Hold)),$row.Acquire,$row.FeeCost,$row.Overhead,$row.Funding,$row.FeeCloses,$row.FeePer))
    }
    $lines.Add('')
    $lines.Add(('Terminal revenue {0:N2}; EBIT {1:N2}; NOPAT {2:N2}; corporate interest {3:N2}; net {4:N2}; reinvestment {5:N2}; borrowing {6:N2}; owner CF {7:N2}; TV {8:N2}; PV TV {9:N2}; explicit PV {10:N2}; raw/share {11:N6}; floor/share {12:N6}.' -f $outcome.TerminalRevenue,$outcome.TerminalEbit,$outcome.TerminalNopat,$outcome.TerminalInterest,$outcome.TerminalNet,$outcome.TerminalInvest,$outcome.TerminalBorrow,$outcome.TerminalFcfe,$outcome.TerminalValue,$outcome.PvTerminal,$outcome.Pv,$outcome.Unfloored,$outcome.Value))
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$lines
