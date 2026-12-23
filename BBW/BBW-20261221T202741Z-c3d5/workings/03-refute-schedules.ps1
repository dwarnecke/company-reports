$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') | Out-Null
$compact = foreach ($id in $finalRows.Keys) {
    foreach ($q in $finalRows[$id]) {
        '| {0}{1} | {2:F2} / {3:F2} / {4:F2} | {5:F2} | {6:F2} / {7:F2} / {8:F2} | {9:F2} / {10:F2} | {11:F2} / {12:F2} | {13:F2} | {14:F2} / {15:F2} / {16:F2} |' -f `
            $id,$q.P,$q.DTC,$q.Commercial,$q.Franchise,$q.Sales,$q.EBIT,$q.Taxes,$q.NI,$q.Capex,$q.DA,$q.DeltaWC,$q.Other,$q.Owner,$q.OpAssets,$q.OpLiab,$q.Equity
    }
}
$header = '| Case / P | DTC / commercial / franchise | Sales | EBIT / tax / NI | Capex / D&A | ΔWC / other | Owner cash flow | Op. assets / liabilities / equity |'
$header,'|---|---:|---:|---:|---:|---:|---:|---:|',$compact | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.md')
$terminal = foreach ($id in $finalRows.Keys) {
    $v = $result[$id]
    '| {0} | {1:F2} / {2:F2} | {3:P2} / {4:P2} | {5:P2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f `
        $id,$finalRows[$id][4].Sales,$finalRows[$id][-1].Sales,$v.Size5,$v.Size10,$finalRows[$id][-1].Margin,$v.Terminal.Reinvest,$v.Terminal.TermFlow,$v.Terminal.TV,$v.Terminal.PVExplicit,$v.Terminal.PVT,$v.Base
}
$tHead = '| ID | P5 / P10 revenue | Anchor gap P5 / P10 | P10 EBIT margin | P11 net investment | P11 owner CF | Terminal value | PV years 1–10 | PV terminal | Per share |'
$tHead,'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|',$terminal | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.md')
$h = '| Outcome | Modeled value | Recomputed, original drivers | Recomputed, corrected |'
$w = foreach ($v in $result.Values) { '| {0} | {1:F2} | {2:F2} | {3:F2} |' -f $v.ID,$v.Old,$v.Independent,$v.Base }
$h,'|---|---:|---:|---:|',$w | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-comparison.md')
$tHead; $terminal
