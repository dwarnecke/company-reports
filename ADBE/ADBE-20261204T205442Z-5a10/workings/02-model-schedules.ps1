[CmdletBinding()]
param([switch]$Save)
$ErrorActionPreference = 'Stop'
$model = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Sensitivity
function Dollars($Value) { return ('{0:N2}' -f [decimal]$Value) }
function Format-Values($Values) { return (($Values | ForEach-Object { Dollars $_ }) -join ' / ') }
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('# Annual schedules')
$lines.Add('')
$lines.Add('USD billions. Demand = creative / documents / experience / legacy. Operating costs = delivery / R&D / selling / G&A / separate acquired amortization. Below EBIT = interest / tax / net income to common. Investment = D&A / capex / working-capital investment / other reinvestment / net borrowing. Balance = assets / operating liabilities / financing debt / equity.')
foreach ($outcome in $model.Outcomes) {
    $lines.Add('')
    $lines.Add(('## {0} · {1}' -f $outcome.ID,$outcome.Name))
    $lines.Add('')
    if ($outcome.ID -eq 'F') {
        $lines.Add(('Year {0} proceeds {1:N2} against senior claims and costs {2:N2}. Present value per share {3:N2}, floored to {4:N2}.' -f $outcome.RecoveryYear,$outcome.RecoveryAssets,$outcome.Claims,$outcome.Unfloored,$outcome.Value))
        continue
    }
    $lines.Add(('| P | Demand | Revenue | Operating costs | EBIT margin | Interest / tax / net income | Investment | Owner CF | Balance |'))
    $lines.Add(('|---:|---|---:|---|---:|---|---|---:|---|'))
    foreach ($row in $outcome.Rows) {
        $lines.Add(('| {0} | {1} | {2} | {3} | {4:P1} | {5} | {6} | {7} | {8} |' -f $row.P,(Format-Values @($row.Creative,$row.Docs,$row.CX,$row.Legacy)),(Dollars $row.Revenue),(Format-Values @($row.Delivery,$row.RD,$row.Sales,$row.GA,$row.StandaloneAmort)),$row.Margin,(Format-Values @($row.Interest,$row.Taxes,$row.NI)),(Format-Values @($row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.Borrow)),(Dollars $row.Owner),(Format-Values @($row.Assets,$row.OperatingLiabilities,$row.Debt,$row.Equity))))
    }
    $lines.Add('')
    $lines.Add(('P10 exit growth {0:P2}. Terminal revenue, NOPAT, common income, net investment, net borrowing and owner cash {1}.' -f $outcome.GrowthAtEnd,(Format-Values @($outcome.TerminalRevenue,$outcome.TerminalNOPAT,$outcome.TerminalNI,$outcome.TerminalReinvestment,$outcome.TerminalBorrowing,$outcome.TerminalOwner))))
    $lines.Add(('PV explicit, PV terminal and excess assets {0}. Unfloored USD/share {1:N2}; floored USD/share {2:N2}.' -f (Format-Values @($outcome.PVExplicit,$outcome.PVT,$outcome.Excess)),$outcome.Unfloored,$outcome.Value))
}
$lines.Add('')
$lines.Add(('**Weighted value USD {0:N2}/share.**' -f $model.Weighted))
if ($Save) { $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8 }
$lines


