$ErrorActionPreference = 'Stop'
$valuation = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$ranges = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv')
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('# Model schedules')
$lines.Add('')
$lines.Add('USD billions except margins and per-share values. Periods end December 4. Annual figures rounded for display.')
$lines.Add('Columns listing several figures show them in header order. Other operating capital includes minimum cash and net noncurrent operating balances.')
foreach ($id in @('A','B','C','D','E')) {
    $lines.Add('')
    $lines.Add("### $id")
    $lines.Add('')
    $lines.Add('| P | Cloud/Core/Mobile/Auto | Sales | EBIT % / NI | D&A / capex | WC use / other | Net debt+deposit change | Owner CF / PV | Net PP&E / NWC / other incl. cash | IC / debt / deposit / equity |')
    $lines.Add('|---:|---|---:|---|---|---|---:|---|---|---|')
    foreach ($item in ($annual | Where-Object ID -eq $id)) {
        $lines.Add(('| {0} | {1:F0}/{2:F0}/{3:F0}/{4:F0} | {5:F0} | {6:F0}%/{7:F0} | {8:F0}/{9:F0} | {10:F0}/{11:F0} | {12:F1} | {13:F0}/{14:F0} | {15:F0}/{16:F0}/{17:F0} | {18:F0}/{19:F0}/{20:F0}/{21:F0} |' -f
          $item.Period, [decimal]$item.Cloud, [decimal]$item.Core, [decimal]$item.Mobile, [decimal]$item.Auto, [decimal]$item.Revenue,
          (100d * [decimal]$item.Margin), [decimal]$item.NetIncome, [decimal]$item.DAndA, [decimal]$item.Capex,
          [decimal]$item.WCInvestment, [decimal]$item.OtherInvestment, ([decimal]$item.DebtChange + [decimal]$item.DepositChange),
          [decimal]$item.OwnerCash, [decimal]$item.PV, [decimal]$item.Ppe, [decimal]$item.Wc, ([decimal]$item.Cash + [decimal]$item.Other),
          [decimal]$item.Capital, [decimal]$item.Debt, [decimal]$item.Deposits, [decimal]$item.Equity))
    }
}
$lines.Add('')
$lines.Add('### Valuation and sensitivities')
$lines.Add('')
$lines.Add('| Case | p | PV years | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Value/share | r minus 100bp | r plus 100bp | No borrowing | Pre-fade ratios |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($item in $valuation) {
    $lines.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f
        $item.ID, [decimal]$item.Probability, [decimal]$item.PVYears, [decimal]$item.PVTerminal, [decimal]$item.Excess, [decimal]$item.Unfloored,
        [decimal]$item.UnflooredPerShare, [decimal]$item.PerShare, [decimal]$item.Less100, [decimal]$item.Plus100, [decimal]$item.NoBorrowing, [decimal]$item.Prefade))
}
$lines.Add('')
$lines.Add('### One-at-a-time ranges')
$lines.Add('')
$lines.Add('| Assumption | Figure | Low | High | Weighted value at low | Weighted value at high |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($item in $ranges) {
    $lines.Add(('| {0} | {1} | {2} | {3} | {4:F2} | {5:F2} |' -f
        $item.Key, $item.Base, $item.Low, $item.High, [decimal]$item.LowValue, [decimal]$item.HighValue))
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$lines
