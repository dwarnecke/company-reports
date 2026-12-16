# Formats the DCF's decimal outputs as the report's annual schedules.
# Run .\02-model-dcf.ps1 -Mode All -WriteTables before running this script.
$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$valuation = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$lines = [System.Collections.Generic.List[string]]::new()

function Number($value, [int]$digits=0) {
    return [decimal]::Round([decimal]$value,$digits).ToString("F$digits")
}
function TableRow($cells) { return '| ' + ($cells -join ' | ') + ' |' }

foreach ($item in $valuation) {
    if ($item.ID -eq 'E') { continue }
    $lines.Add("### $($item.ID). $($item.Name)")
    $lines.Add('')
    $lines.Add('| P | Tons | ASP | Canada steel sales | Metallics | Other businesses | Revenue | Variable $/ton | Fixed site costs | SG&A incl. SBC | Other op. costs | EBIT | EBIT % |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $pathRows = $rows | Where-Object ID -eq $item.ID
    foreach ($row in $pathRows) {
        $lines.Add((TableRow @($row.Period, (Number $row.Tons 2), (Number $row.ASP), (Number $row.CanadaSteel), (Number $row.Metallics),
            (Number $row.OtherSales), (Number $row.Revenue), (Number ([decimal]$row.VariableCost/[decimal]$row.Tons)), (Number $row.FixedCost),
            (Number ([decimal]$row.SGA+[decimal]$row.SBC)), (Number $row.Central), (Number $row.EBIT), (Number (100*[decimal]$row.Margin) 1))))
    }
    $lines.Add('')
    $lines.Add('| P | Interest | Cash tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Net debt issued | Owner CF | PV of owner CF |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $pathRows) {
        $lines.Add((TableRow @($row.Period, (Number $row.Interest), (Number $row.CashTax), (Number $row.NetIncome), (Number $row.DA),
            (Number $row.Capex), (Number $row.WCInvestment), (Number $row.OtherReinvestment), (Number $row.Borrowing), (Number $row.OwnerCF), (Number $row.PV))))
    }
    $lines.Add('')
    $lines.Add('| P | Operating W/C | PP&E + intangibles | Other assets less other liabilities | Invested capital | Debt | Common funding |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $pathRows) {
        $lines.Add((TableRow @($row.Period, (Number $row.WC), (Number ([decimal]$row.PPE+[decimal]$row.Intangibles)),
            (Number ([decimal]$row.OtherAssets-[decimal]$row.OtherLiabs)), (Number $row.Capital), (Number $row.Debt), (Number $row.Equity))))
    }
    $lines.Add('')
}
$lines | Set-Content -Encoding utf8 -Path (Join-Path $PSScriptRoot '02-model-schedules.md')
$lines
