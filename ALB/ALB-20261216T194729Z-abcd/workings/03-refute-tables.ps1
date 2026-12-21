$ErrorActionPreference='Stop'
$work=Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$ends=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
function Int([decimal]$number) { ([math]::Round($number)).ToString('F0') }
function Num([decimal]$number) { ([math]::Round($number,2)).ToString('F2') }
function Row([string[]]$parts) {'| '+($parts -join ' | ')+' |'}
$header='| P | A1 | A2 | A3 | A4 | A5 | A6 |'
$bars='|---:|---:|---:|---:|---:|---:|---:|'
$cash=@(
    $header
    $bars
    foreach ($p in 1..10) {
        $cells = foreach ($row in $work | Where-Object {[int]$_.P -eq $p}) {
            "$(Int $row.Common)/$(Int $row.Capex)/$(Int $row.WCChange)/$(Int $row.Other)/$(Int $row.Borrow)/$(Int $row.Owner)"
        }
        Row (@($p)+$cells)
    }
)
$bs=@(
    $header
    $bars
    foreach ($p in 1..10) {
        $cells=foreach ($row in $work | Where-Object {[int]$_.P -eq $p}) {
            "$(Int $row.OWC)/$(Int $row.Plant)/$(Int $row.OtherAsset)/$(Int $row.Debt)/$(Int $row.Equity)"
        }
        Row (@($p)+$cells)
    }
)
$terminal=@(
    '| ID | Terminal NOPAT | Net investment | Borrowing | Net income common | Owner CF | PV years 1–10 | PV terminal |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $ends | Where-Object ID -ne 'A7') {
        Row @($a.ID,(Int $a.TerminalNOPAT),(Int $a.TerminalInvestment),(Int $a.TerminalBorrow),(Int $a.TerminalCommon),(Int $a.TerminalOwner),(Int $a.PVForecast),(Int $a.PVTerminal))
    }
)
$valuation=@(
    '| ID | Modeled value | Independent original | Recomputed final |'
    '|---|---:|---:|---:|'
    $original=Import-Csv (Join-Path $PSScriptRoot '03-refute-original.csv')
    for ($idx=0;$idx -lt $ends.Count;$idx++) {
        Row @($ends[$idx].ID,(Num $original[$idx].Value),(Num $original[$idx].Value),(Num $ends[$idx].Value))
    }
)
$tables=@('# Corrected cash flow','','Each cell: NI common / capex / working capital investment / other investment / borrowing / owner CF, USDm.','')+$cash+
    @('','# Corrected operating balances','','Each cell: operating working capital / plant / other net assets / debt / equity. Operating cash constant $1,326.925m.','')+$bs+
    @('','# Corrected terminal year','')+$terminal+@('','# Valuation checks','')+$valuation
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$tables

