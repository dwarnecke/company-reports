$ErrorActionPreference = 'Stop'
$annual=Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$term=Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$screen=Import-Csv (Join-Path $PSScriptRoot '02-model-evidence-screen.csv')
$markdown=[System.Collections.Generic.List[string]]::new()
foreach ($v in $values) {
    $markdown.Add("### $($v.ID) - $($v.Name)")
    $markdown.Add('')
    $markdown.Add(('| PV of annual flows | PV of terminal | PV of 10X run-off | Excess assets | Option claims | Unfloored/share | Floored/share |'))
    $markdown.Add('|---:|---:|---:|---:|---:|---:|---:|')
    $markdown.Add(('| {0:F1} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F2} | {6:F2} |' -f [decimal]$v.ForecastPV,[decimal]$v.TerminalPV,[decimal]$v.RunOffPV,[decimal]$v.Excess,[decimal]$v.OptionClaimsPV,[decimal]$v.Raw,[decimal]$v.Base))
    if ($v.ID -eq 'G') { $markdown.Add(''); continue }
    $markdown.Add('')
    $markdown.Add('| P | Sales M/X | Support PPA/X/45X | EBIT | Interest/tax/common NI | Capex/DD&A/dWC/other | Net debt raised | Owner CF | End PP&E/NWC/other | End debt/common book |')
    $markdown.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in ($annual | Where-Object ID -eq $v.ID)) {
        $markdown.Add(('| {0} | {1:F0}/{2:F0} | {3:F0}/{4:F0}/{5:F0} | {6:F0} | {7:F0}/{8:F0}/{9:F0} | {10:F0}/{11:F0}/{12:F0}/{13:F0} | {14:F0} | {15:F0} | {16:F0}/{17:F0}/{18:F0} | {19:F0}/{20:F0} |' -f
             $row.P,[decimal]$row.Materials,[decimal]$row.Magnetics,[decimal]$row.PPA,[decimal]$row.XSupport,[decimal]$row.Credit45X,[decimal]$row.EBIT,[decimal]$row.Interest,[decimal]$row.Taxes,[decimal]$row.NICommon,[decimal]$row.Capex,[decimal]$row.DDA,[decimal]$row.DeltaWC,[decimal]$row.OtherSpend,[decimal]$row.Borrowing,[decimal]$row.OwnerCF,[decimal]$row.PPE,[decimal]$row.WC,[decimal]$row.OtherOperating,[decimal]$row.Debt,[decimal]$row.CommonBook))
    }
    $markdown.Add('')
}
$markdown.Add('')
$markdown.Add('### Terminal')
$markdown.Add('')
$markdown.Add('| ID | Sales | EBIT | NOPAT | R | Reinvest % | Net reinvest | Common NI | Debt raise | Owner CF | Rate P10 |')
$markdown.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $term) {
    $growth10 = [decimal](($annual | Where-Object { $_.ID -eq $row.ID -and $_.P -eq 10 }).Growth)
    $markdown.Add(('| {0} | {1:F1} | {2:F1} | {3:F1} | {4:P2} | {5:P1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:P1} |' -f $row.ID,[decimal]$row.Revenue,[decimal]$row.EBIT,[decimal]$row.NOPAT,[decimal]$row.R,[decimal]$row.ReinvestRate,[decimal]$row.NetInvestment,[decimal]$row.NI,[decimal]$row.NetBorrowing,[decimal]$row.OwnerCF,$growth10))
}
$markdown.Add('')
$markdown.Add('### Sensitivities')
$markdown.Add('')
$markdown.Add('| ID | Base | Minus100 | Plus100 | No new debt | Pre-fade ratios |')
$markdown.Add('|---|---:|---:|---:|---:|---:|')
$weighted=[decimal[]]@(0,0,0,0,0)
foreach ($row in $values) {
    $markdown.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} |' -f $row.ID,[decimal]$row.Base,[decimal]$row.Minus100,[decimal]$row.Plus100,[decimal]$row.NoBorrow,[decimal]$row.Freeze))
    $valuesForRow=@($row.Base,$row.Minus100,$row.Plus100,$row.NoBorrow,$row.Freeze)
    for ($i=0;$i -lt 5;$i++) { $weighted[$i]+=[decimal]$row.Prob*[decimal]$valuesForRow[$i] }
}
$markdown.Add(('| Weighted | {0:F2} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $weighted[0],$weighted[1],$weighted[2],$weighted[3],$weighted[4]))
$markdown.Add('')
$markdown.Add('### Evidence screen')
$markdown.Add('')
$markdown.Add('| Assumption | Base | Low | High | Weighted at low | Weighted at high |')
$markdown.Add('|---|---:|---:|---:|---:|---:|')
foreach ($row in $screen) {
    $markdown.Add(('| {0} | {1} | {2} | {3} | {4:F2} | {5:F2} |' -f $row.Assumption,$row.Base,$row.LowInput,$row.HighInput,[decimal]$row.ValueAtLow,[decimal]$row.ValueAtHigh))
}
$research = @{A=@(1130.5,1352.5); B=@(906.4,1072.5); C=@(1412.9,1697.5); D=@(1185,2022); E=@(595.6,778); F=@(728.5,920.5)}
$markdown.Add('')
$markdown.Add('### Revenue anchors in 2026 dollars')
$markdown.Add('')
$markdown.Add('| ID | P | Model real sales | Research | Difference | GAAP-style EBIT margin | Merchant EBIT margin |')
$markdown.Add('|---|---:|---:|---:|---:|---:|---:|')
foreach ($row in ($annual | Where-Object { $_.P -in @(5,10) })) {
    $deflator=[decimal]1
    for ($j=0;$j -lt [int]$row.P;$j++) { $deflator *= [decimal]1.02 }
    $model=[decimal]$row.Revenue/$deflator
    $researchP=[decimal]$research[$row.ID][([int]$row.P/5-1)]
    $difference=$model/$researchP-1
    if ($difference -lt [decimal](-0.25) -or $difference -gt [decimal]0.25) { throw "Revenue mismatch $($row.ID) period $($row.P)" }
    $markdown.Add(('| {0} | {1} | {2:F1} | {3:F1} | {4:P1} | {5:P1} | {6:P1} |' -f $row.ID,$row.P,$model,$researchP,$difference,[decimal]$row.Margin,([decimal]$row.MerchantEBIT/[decimal]$row.Revenue)))
}
$markdown | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-tables.md')
$markdown
