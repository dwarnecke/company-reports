[CmdletBinding()]
param([string]$Folder = $PSScriptRoot)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $Folder '02-model-final-schedules.csv')
$values = Import-Csv (Join-Path $Folder '02-model-final-values.csv')
$constants = Import-Csv (Join-Path $Folder '02-model-final-constants.csv')
$rangeInitial = Import-Csv (Join-Path $Folder '02-model-initial-ranges.csv')
$rangeFinal = Import-Csv (Join-Path $Folder '02-model-final-ranges.csv')
$research = @{
    A=@(1870,1262.25); B=@(1320,891); C=@(2420,1633.5); D=@(0,1530)
    E=@(1870,1912.5); G=@(0,0); H=@(0,918)
}
$invariant = [cultureinfo]::InvariantCulture

function N($value, [string]$Format='0') {
    if ([string]::IsNullOrEmpty([string]$value)) { return '-' }
    ([decimal]$value).ToString($Format,$invariant)
}

$list = [System.Collections.Generic.List[string]]::new()
$list.Add("# NXE model schedules")
$list.Add("")
$list.Add("Annual periods end on December 16, P1 in 2027 and P20 in 2046. Money is nominal US$ millions except prices. Volumes are millions of pounds. Rounded totals can differ.")
$list.Add("")
foreach ($value in $values) {
    $id = $value.Id
    $list.Add("## $id $($value.Name)")
    $list.Add("")
    if ($id -eq 'F') {
        $list.Add(('Liquidation at P3. Gross recoverable assets {0}, senior claims and expenses {1}, unfloored present value per share {2}, floored {3}.' -f (N $value.Gross '0.00'),(N $value.Priority '0.00'),(N $value.Raw '0.0000'),(N $value.Value '0.0000')))
        $list.Add("")
        continue
    }
    $list.Add('| P | Shipped @ $/lb | Sales | Cash opex / SBC | D&A | EBIT / margin | Interest / tax | Net income | Capex / WC / other | Debt change | Owner / PV | Net fixed / WC / op cash | Debt / common |')
    $list.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($r in ($rows | Where-Object ID -eq $id)) {
        if ([math]::Abs([decimal]$r.OpAssets) -lt [decimal]0.000001 -and [math]::Abs([decimal]$r.Owner) -lt [decimal]0.000001 -and [int]$r.Period -gt 1) { continue }
        $cost = [decimal]$r.Site+[decimal]$r.Logistics+[decimal]$r.Corporate+[decimal]$r.GrossRoyalty+[decimal]$r.ProfitRoyalty
        $physical = if ([decimal]$r.Sales -gt 0) { "$(N $r.Sales '0.00') @ $(N $r.Price '0.0')" } else { '-' }
        $list.Add(('| {0} | {1} | {2} | {3} / {4} | {5} | {6} / {7} | {8} / {9} | {10} | {11} / {12} / {13} | {14} | {15} / {16} | {17} / {18} / {19} | {20} / {21} |' -f
            $r.Period,$physical,(N $r.Revenue),(N $cost),(N $r.SBC),(N $r.DA),(N $r.EBIT),(N $r.Margin '0%'),(N $r.Interest),(N $r.Tax),(N $r.NI),
            (N $r.Capex),(N $r.WCInvestment),(N $r.Other),(N $r.Borrow),(N $r.Owner),(N $r.PV),(N $r.Fixed),(N $r.WC),(N $r.OpCash),(N $r.Debt),(N $r.Common)))
    }
    $last = ($rows | Where-Object ID -eq $id | Select-Object -Last 1).Period
    $list.Add("")
    $list.Add(('PV of operating owner flows {0}, PV of terminal {1}, excess assets {2}, raw and floored per share {3} and {4}. Final modeled period {5}.' -f
        (N $value.PV '0.00'),(N $value.TV '0.00'),(N $value.Excess '0.00'),(N $value.Raw '0.0000'),(N $value.Value '0.0000'),$last))
    $list.Add("")
}
$list.Add('## Size comparison in December 2026 dollars')
$list.Add('')
$list.Add('| ID | Research P5 | Model P5 | Research P10 | Model P10 |')
$list.Add('|---|---:|---:|---:|---:|')
foreach ($v in ($values | Where-Object Id -ne F)) {
    $size = $research[$v.Id]
    $list.Add(("| {0} | {1} | {2} | {3} | {4} |" -f $v.Id, (N $size[0]), (N $v.P5), (N $size[1]), (N $v.P10)))
}
$list | Set-Content -Encoding UTF8 (Join-Path $Folder '02-model-schedules.md')

$table = [System.Collections.Generic.List[string]]::new()
$table.Add('# NXE model values, sensitivities and evidence runs')
$table.Add('')
$table.Add('| ID | At 8.46% | At 10.46% | No new borrowing | Held ratios |')
$table.Add('|---|---:|---:|---:|---:|')
foreach ($v in $values) {
    $table.Add(("| {0} | {1} | {2} | {3} | {4} |" -f $v.Id,(N $v.Minus '0.0000'),(N $v.Plus '0.0000'),(N $v.NoBorrow '0.0000'),(N $v.Held '0.0000')))
}
$table.Add('')
$table.Add('| ID | Name | Probability | Raw per share | Floored per share |')
$table.Add('|---|---|---:|---:|---:|')
foreach ($v in $values) {
    $table.Add(("| {0} | {1} | {2} | {3} | {4} |" -f $v.Id,$v.Name,(N $v.Weight '0.00'),(N $v.Raw '0.0000'),(N $v.Value '0.0000')))
}
$table.Add(("| Weighted | | 1.00 | | {0} |" -f (N $constants.Weighted '0.0000')))
$table.Add('')
$table.Add('| Scenario | Input | Low endpoint | High endpoint | Weighted at low | Weighted at high | Spread |')
$table.Add('|---|---|---:|---:|---:|---:|---:|')
foreach ($step in @('Initial','Final')) {
    $range = if ($step -eq 'Initial') {$rangeInitial} else {$rangeFinal}
    foreach ($v in $range) {
        $table.Add(("| {0} | {1} | {2} | {3} | {4} | {5} | {6} |" -f $step,$v.Assumption,$v.InputLow,$v.InputHigh,(N $v.Low '0.0000'),(N $v.High '0.0000'),(N $v.Spread '0.0000')))
    }
}
$table | Set-Content -Encoding UTF8 (Join-Path $Folder '02-model-values.md')
