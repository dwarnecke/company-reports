param([switch]$WriteTables)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$analysis = & (Join-Path $PSScriptRoot '02-model-assumptions.ps1') -AsObject
$model = $analysis.Base
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add(('r={0:P2}; g={1:P2}; L={2:P4}; excess assets={3:F4}; weighted={4:F2} USD per share' -f $model.Rate,$model.Growth,$model.L,$model.Excess,$model.Weighted))
$lines.Add('')
$lines.Add('Annual amounts in USD billions. Segment sales order is Construction, Resource, Power Generation, other P&E, Financial Products. Minor All Other amounts are in the total.')
foreach ($outcome in $model.Outcomes) {
    $lines.Add('')
    $lines.Add(('### {0} {1}' -f $outcome.ID,$outcome.Name))
    if ($outcome.ID -eq 'Z') {
        $lines.Add(('Recovered assets {0:F2}, priority claims {1:F2}, unfloored {2:F2} per share, floored {3:F2} per share.' -f $outcome.LiquidationAssets,$outcome.LiquidationLiabilities,$outcome.Unfloored,$outcome.Value))
        continue
    }
    $lines.Add('')
    $lines.Add('| P | Segment sales | Sales | EBIT (margin) | Common NI | D&A / gross capex | Change in WC / other | Net borrowing | Owner cash | Operating capital / debt / equity |')
    $lines.Add('|---:|---|---:|---:|---:|---|---|---:|---:|---|')
    foreach ($row in $outcome.Rows) {
        $segments = '{0:F1}/{1:F1}/{2:F1}/{3:F1}/{4:F1}' -f $row.Construction,$row.Resource,$row.PowerGen,$row.OtherPE,$row.Finance
        $lines.Add(('| {0} | {1} | {2:F1} | {3:F1} ({4:P1}) | {5:F1} | {6:F1}/{7:F1} | {8:F1}/{9:F1} | {10:F1} | {11:F1} | {12:F1}/{13:F1}/{14:F1} |' -f $row.Period,$segments,$row.Revenue,$row.EBIT,$row.Margin,$row.NetIncome,$row.DA,$row.Capex,$row.NwcInvestment,$row.OtherReinvestment,$row.Borrowing,$row.OwnerCash,$row.OperatingCapital,$row.Debt,$row.OperatingEquity))
    }
    $lines.Add('')
    $lines.Add(('Terminal revenue {0:F2}, NOPAT {1:F2}, common NI {2:F2}, net investment {3:F2}, borrowing {4:F2}, and owner cash {5:F2}. Explicit PV {6:F2}, terminal PV {7:F2}, excess {8:F2}. Unfloored {9:F2} per share and floored {10:F2}. P10 revenue growth {11:P2}.' -f $outcome.TR,$outcome.TNOPAT,$outcome.TNI,$outcome.TInvestment,$outcome.TDebt,$outcome.TOwner,$outcome.PVExplicit,$outcome.PVTerminal,$outcome.Excess,$outcome.Unfloored,$outcome.Value,$outcome.LastGrowth))
    if ($WriteTables) {
        $outcome.Rows | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot ('02-model-' + $outcome.ID + '.csv'))
    }
}
$lines.Add('')
$lines.Add('| ID | Base | Minus 100 bp | Plus 100 bp | No new borrowing | Pre-fade |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($row in $analysis.Sensitivities) {
    $lines.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} |' -f $row.ID,$row.Base,$row.Minus100,$row.Plus100,$row.NoBorrowing,$row.PreFade))
}
$lines.Add('')
$lines.Add('| Assumption | Base | Low | High | Weighted at low | Weighted at high |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($row in $analysis.Ranked) {
    $lines.Add(('| {0} | {1} | {2} | {3} | {4:F2} | {5:F2} |' -f $row.Assumption,$row.Base,$row.Low,$row.High,$row.WeightedAtLow,$row.WeightedAtHigh))
}
if ($WriteTables) {
    $lines | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '02-model-schedules.md')
    $analysis.Ranked | Export-Csv -NoTypeInformation -Encoding utf8 (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
}
$lines

