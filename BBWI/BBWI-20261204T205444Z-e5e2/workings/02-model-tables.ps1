$ErrorActionPreference = 'Stop'
$Folder = $PSScriptRoot
$summary = Import-Csv (Join-Path $Folder '02-model-summary-final.csv')
$open = Import-Csv (Join-Path $Folder '02-model-opening-final.csv')
$rank = Import-Csv (Join-Path $Folder '02-model-ranking-initial.csv')
$finalRank = Import-Csv (Join-Path $Folder '02-model-ranking-final.csv')
function Num($x) { '{0:F0}' -f [decimal]$x }
function Rate($x) { '{0:P1}' -f [decimal]$x }
function Money($x) { '{0:F2}' -f [decimal]$x }
function MarkdownRow($cells) { '| ' + ($cells -join ' | ') + ' |' }
$output = @('# Operating, cash flow and valuation schedules','')
foreach ($id in @('A','B','C')) {
    $s = @($summary | Where-Object ID -eq $id)[0]
    $rows = @(Import-Csv (Join-Path $Folder "02-model-$id-final.csv"))
    $output += @("## $id $($s.Name)",'')
    $output += '| P | Stores | Direct | Wholesale | Royalty | Sales | Merch | Buy/occ | Sell | Mktg | G&A | EBIT | Margin | Interest | Tax | Net income |'
    $output += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $cells = foreach ($f in @('P','Stores','Direct','Wholesale','Royalty','Sales','Merch','BuyingOcc','Selling','Marketing','GA','EBIT','Margin','Interest','Tax','NI')) {
            if ($f -eq 'Margin') { Rate $row.$f } else { Num $row.$f }
        }
        $output += (MarkdownRow $cells)
    }
    $output += @('','| P | D&A | Capex | Δ WC | Net inv. | Net borrow | FCFE | PV | A/R + other current | Inventory | A/P + accruals | NWC | PP&E | Debt | Equity |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        $cells = @((Num $row.P),(Num $row.DA),(Num $row.Capex),(Num $row.WCInv),(Num $row.NetInvest),
            (Num $row.Borrow),(Num $row.FCFE),(Num $row.PV),(Num ([decimal]$row.AR+[decimal]$row.Prepaid)),(Num $row.Inventory),
            (Num ([decimal]$row.AP+[decimal]$row.Accrual)),(Num $row.NWC),(Num $row.PP),(Num $row.Debt),(Num $row.Equity))
        $output += (MarkdownRow $cells)
    }
    $output += @('',('Growth by period: ' + (($rows | ForEach-Object { Rate $_.Growth }) -join ', ')),
        ('Doors by period: ' + (($rows | ForEach-Object { Num $_.Doors }) -join ', ')),
        ('P5/P10 gaps: ' + (Rate $s.P5vs) + ' / ' + (Rate $s.P10vs)),'')
}
$output += @('## Terminal and equity','','| ID | Sales | EBIT | Interest | NI | NOPAT | Net inv | Borrow | FCFE | Terminal | PV terminal | PV periods | Adj assets | Unfloored | Floored |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($s in $summary | Where-Object ID -ne 'D') {
    $output += (MarkdownRow @($s.ID,(Num $s.TerminalSales),(Num $s.TerminalEBIT),(Num $s.TerminalInterest),(Num $s.TerminalNI),(Num $s.TerminalNOPAT),(Num $s.TerminalInvestment),(Num $s.TerminalBorrow),(Num $s.TerminalFCFE),(Num $s.Terminal),(Num $s.PVTerminal),(Num $s.PVFCFE),(Num $s.Excess),(Money $s.Raw),(Money $s.Value)))
}
$output += @('','## Sensitivities','','| ID | Minus 100 bp | Plus 100 bp | Without new borrowing | Ratios pre-fade |','|---|---:|---:|---:|---:|')
foreach ($s in $summary) { $output += (MarkdownRow @($s.ID,(Money $s.Minus100),(Money $s.Plus100),(Money $s.NoNew),(Money $s.Frozen))) }
$output += @('','## Outcomes','','| ID | Name | Probability | Per share |','|---|---|---:|---:|')
$weighted = [decimal]0
foreach ($s in $summary) {
    $weighted += [decimal]$s.Prob*[decimal]$s.Value
    $output += (MarkdownRow @($s.ID,$s.Name,(Money $s.Prob),(Money $s.Value)))
}
$output += (MarkdownRow @('','Weighted','1.00',(Money $weighted)))
$output += @('','## Opening','','| Item | Amount |','|---|---:|')
foreach ($item in $open) { $output += (MarkdownRow @($item.Input,$item.Amount)) }
$output += @('','## Distress','','| Receipts | Claims | Unfloored equity/share |','|---:|---:|---:|')
$d = @($summary | Where-Object ID -eq D)[0]
$output += (MarkdownRow @((Money $d.Receipts),(Money $d.Claims),(Money $d.Raw)))
$output += @('','## Assumption ranges','','| Input | Low | High | Initial low value | Initial high value | Final low value | Final high value |','|---|---:|---:|---:|---:|---:|---:|')
foreach ($band in $rank) {
    $new = @($finalRank | Where-Object Key -eq $band.Key)[0]
    $output += (MarkdownRow @($band.Key,$band.Low,$band.High,(Money $band.LowValue),(Money $band.HighValue),(Money $new.LowValue),(Money $new.HighValue)))
}
$output | Set-Content -Encoding UTF8 (Join-Path $Folder '02-model-tables.md')
$output

