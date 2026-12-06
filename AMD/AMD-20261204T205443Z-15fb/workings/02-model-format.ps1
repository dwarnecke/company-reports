$ErrorActionPreference = 'Stop'
$results = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$sens = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$key = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-key-sensitivity.csv')
$outcomes = @('A','B','C','D','E','G')
if ($results.Count -ne 7 -or $schedule.Count -ne 80 -or $sens.Count -ne 7 -or $key.Count -ne 5) { throw 'Unexpected export counts' }
function N($value) { '{0:F2}' -f [decimal]$value }
function F($value) { '{0:F1}' -f [decimal]$value }
function Pair($a,$b) { "$(N $a) / $(N $b)" }
function Close([decimal]$a,[decimal]$b) { [Math]::Abs($a-$b) -lt [decimal]'.000000001' }

$doc = foreach ($id in $outcomes) {
    $rows = @($schedule | Where-Object ID -eq $id)
    "### $id"
    ''
    '| P | DC / Client / Game / Emb | Sales | EBIT % | NI | DA / Capex | dWC / Other / NB | Owner CF | Net OA / Debt / Eq |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in $rows) {
        $netAssets = [decimal]$row.Assets - [decimal]$row.Liab
        if (!(Close $netAssets ([decimal]$row.Debt + [decimal]$row.Equity))) { throw "Unbalanced $id P$($row.Period)" }
        if (!(Close ([decimal]$row.Owner) ([decimal]$row.NI + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.ChangeWC - [decimal]$row.Other + [decimal]$row.NetBorrow))) { throw "Wrong cash flow $id P$($row.Period)" }
        "| $($row.Period) | $(F $row.DC)/$(F $row.Client)/$(F $row.Gaming)/$(F $row.Embedded) | $(F $row.Revenue) | $(F (100*[decimal]$row.Margin)) | $(F $row.NI) | $(F $row.DA)/$(F $row.Capex) | $(F $row.ChangeWC)/$(F $row.Other)/$(F $row.NetBorrow) | $(F $row.Owner) | $(F $netAssets)/$(F $row.Debt)/$(F $row.Equity) |"
    }
    ''
}
$doc | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$doc

'VALUE: ID, P1, P5, P10, flows PV, terminal PV, terminal NI, NOPAT, investment, borrow, OCF, terminal value, claim, unfloor, value'
foreach ($r in $results) {
    "$($r.ID) : $(N $r.P1), $(N $r.P5), $(N $r.P10), $(N $r.PVFlows), $(N $r.TerminalPV), $(N $r.TerminalNI), $(N $r.TerminalNOPAT), $(N $r.TerminalInvestment), $(N $r.TerminalBorrow), $(N $r.TerminalFlow), $(N $r.TerminalValue), $(N $r.Claim), $(N $r.Unfloored), $(N $r.Value)"
}
$focus = $schedule | Where-Object {$_.Period -in '1','2','5','7','10','14','20'}
'FOCUS: ID, P, Sales, Growth, EBIT, CashCOGS, R&D, SG&A, SBC, Interest, Tax, PPE, Int, AR, Inv, Pre, AP, Acc, OtherAssets'
foreach ($r in $focus) {
    "$($r.ID) $($r.Period): $(F $r.Revenue), $(F (100*[decimal]$r.Growth)), $(F $r.EBIT), $(F $r.CashCOGS), $(F $r.Research), $(F $r.SalesAdmin), $(F $r.SBC), $(N $r.Interest), $(F $r.CashTax), $(F $r.PPE), $(F $r.Intangible), $(F $r.AR), $(F $r.Inv), $(F $r.Prepaid), $(F $r.AP), $(F $r.Acc), $(F $r.OtherOpAssets)"
}
'SENS'
foreach ($r in $sens) { "$($r.ID) $(N $r.Minus100) $(N $r.Plus100) $(N $r.NoNewDebt) $(N $r.PreFade)" }
foreach ($x in @('Minus100','Plus100','NoNewDebt','PreFade')) {
    $value = [decimal]0
    for ($i=0;$i -lt $results.Count;$i++) { $value += [decimal]$results[$i].Prob * [decimal]$sens[$i].$x }
    "Weighted $x $(N $value)"
}
'KEY'
foreach ($r in $key) { "$($r.Assumption) $($r.Low) $($r.High) $(N $r.LowValue) $(N $r.HighValue) $(N $r.Spread)" }

