$ErrorActionPreference = 'Stop'

# Renders previously exported balances, flows and valuation results. Run 02-model-dcf.ps1 -Export first.
$groups = @(
    'Auto FSD Services Energy Taxi Robot',
    'COGS CashRD CashSGA SBC',
    'Interest Tax NCIIncome NetCommon',
    'DA Capex WCInvestment OtherReinvestment Borrow',
    'OwnerCF PV',
    'Assets OpLiabilities Debt Equity'
)
$lines = [System.Collections.Generic.List[string]]::new()
foreach ($id in @('A','B','C','D','E')) {
    $lines.Add("### $id")
    $lines.Add('')
    $lines.Add('| P | Revenue by activity | Total | COGS/R&D/SG&A/SBC | EBIT | EBIT % | Int/tax/NCI/net income | D&A/capex/WC/other/debt flow | Owner CF/PV | Assets/op liab./debt/common equity |')
    $lines.Add('|--:|---|--:|---|--:|--:|---|---|---|---|')
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    foreach ($row in $rows) {
        $cells = foreach ($group in $groups) {
            $values = foreach ($name in $group.Split(' ')) {
                $n = [decimal]$row.$name
                if ([math]::Abs($n) -lt [decimal]'.05') { $n = [decimal]0 }
                '{0:F1}' -f $n
            }
            $values -join '/'
        }
        $lines.Add(('| {0} | {1} | {2:F1} | {3} | {4:F1} | {5:F1} | {6} | {7} | {8} | {9} |' -f $row.P,$cells[0],[decimal]$row.Revenue,$cells[1],[decimal]$row.EBIT,([decimal]$row.Margin*100),$cells[2],$cells[3],$cells[4],$cells[5]))
    }
    $lines.Add('')
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
