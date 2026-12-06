$ErrorActionPreference = 'Stop'

# Start with the current generated model tables.
$rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$precision = [System.Globalization.CultureInfo]::InvariantCulture

function Number($Value, [string]$Format = 'F0') {
    return ([decimal]$Value).ToString($Format, $precision)
}

function TableRow($Values) {
    return '| ' + ($Values -join ' | ') + ' |'
}

$output = [System.Collections.Generic.List[string]]::new()
foreach ($value in $values) {
    $caseRows = @($rows | Where-Object ID -eq $value.ID)
    $output.Add("## $($value.ID) $($value.Name)")
    $output.Add('')
    $output.Add('| P | Americas | EMEA | Asia | Net sales | Adj EBITDA | EBIT | EBIT % | Affiliate / NCI | Interest / tax | Common NI | D&A / capex | WC / other | Borrowing | Owner cash |')
    $output.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($row in $caseRows) {
        $output.Add((TableRow @($row.P, (Number $row.AM), (Number $row.EU), (Number $row.AS), (Number $row.Sales), (Number $row.AdjustedEBITDA), (Number $row.EBIT), (Number $row.Margin 'P1'),
            "$(Number $row.AffiliateIncome) / $(Number $row.NCI)", "$(Number $row.Interest) / $(Number $row.Tax)", (Number $row.CommonNI), "$(Number $row.DA) / $(Number $row.Capex)",
            "$(Number $row.WCInvestment) / $(Number $row.OtherInvestment)", (Number $row.NetBorrowing), (Number $row.OwnerCash))))
    }
    $output.Add('')
    $output.Add('| P | Cash retained | Core WC | Launch assets | PP&E + intangibles + goodwill | Affiliate + other net operating less pension | Net operating assets | Debt | Common equity |')
    $output.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($row in $caseRows) {
        [decimal]$productiveAssets = [decimal]$row.PPandE + [decimal]$row.Intangibles + [decimal]$row.Goodwill
        [decimal]$otherNetAssets = [decimal]$row.AffiliateAsset + [decimal]$row.OtherOp - [decimal]$row.Pension
        $output.Add((TableRow @($row.P, (Number $row.OpCash), (Number $row.CoreWC), (Number $row.Launch), (Number $productiveAssets), (Number $otherNetAssets),
            (Number $row.NetOperatingAssets), (Number $row.Debt), (Number $row.CommonEquity))))
    }
    $output.Add('')
    $output.Add('| P10 growth | P11 sales | P11 EBIT | P11 NOPAT | P11 NI | P11 net investment | P11 borrowing | P11 owner cash | PV explicit | PV terminal | Excess assets | Raw/share | Floored/share |')
    $output.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    $output.Add((TableRow @((Number $value.P10Growth 'P2'), (Number $value.TerminalSales), (Number $value.TerminalEBIT), (Number $value.TerminalNOPAT), (Number $value.TerminalNI),
        (Number $value.TerminalInvestment), (Number $value.TerminalBorrow), (Number $value.TerminalOwnerCash), (Number $value.PVYears), (Number $value.PVTerminal), (Number $value.ExcessAssets),
        (Number $value.RawPerShare 'F2'), (Number $value.Value 'F2'))))
    $output.Add('')
}
$output.Add('| ID | r - 100 bp | r + 100 bp | No new borrowing | Hold P5 ratios |')
$output.Add('|---|--:|--:|--:|--:|')
foreach ($s in $sensitivities) {
    $output.Add((TableRow @($s.ID, (Number $s.Minus100bp 'F2'), (Number $s.Plus100bp 'F2'), (Number $s.NoNewBorrow 'F2'), (Number $s.HoldPreFadeRatios 'F2'))))
}
$output | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedule-tables.md')
$output
