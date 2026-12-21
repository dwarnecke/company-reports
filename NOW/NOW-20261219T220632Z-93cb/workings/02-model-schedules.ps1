$ErrorActionPreference = 'Stop'
$annualPath = '02-model-annual.csv'
$valuesPath = '02-model-values.csv'
$terminalPath = '02-model-terminal.csv'
$outputPath = '02-model-schedules.md'
$digits = '0.00'
$cases = @('A','B','C','D','E','F')
$vals = Import-Csv -LiteralPath $valuesPath
$annual = Import-Csv -LiteralPath $annualPath
$terminal = Import-Csv -LiteralPath $terminalPath
$lines = [System.Collections.Generic.List[string]]::new()

function D($v) { ([decimal]$v).ToString($digits,[Globalization.CultureInfo]::InvariantCulture) }
function P($v) { ([decimal]$v*100).ToString('0.0',[Globalization.CultureInfo]::InvariantCulture)+'%' }
function List-Values($row, [string[]]$names) {
    (($names | ForEach-Object { D $row.$_ }) -join ' / ')
}

foreach ($id in $cases) {
    $lines.Add('### '+$id)
    $lines.Add('')
    $lines.Add('| P | Sub / svc | EBIT / margin | Int / book tax / NI | D&A / capex / WC / other / new debt | Owner CF / PV | Assets / op liab / debt / equity |')
    $lines.Add('|--:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $annual | Where-Object ID -EQ $id) {
        $cash = List-Values $row @('DA','Capex','WCI','Other','Borrow')
        $bs = List-Values $row @('Assets','OpLiab','Debt','Equity')
        $lines.Add(('| {0} | {1} | {2} / {3} | {4} | {5} | {6} | {7} |' -f
            $row.T,(List-Values $row @('Sub','Services')),(D $row.EBIT),(P $row.Margin),
            (List-Values $row @('Interest','BookTax','NI')),$cash,(List-Values $row @('OwnerCF','PV')),$bs))
    }
    $lines.Add('')
}
$lines.Add('| ID | Term rev / EBIT / NOPAT | Term interest / NI | Term invest / borrow / owner CF | TV / PV TV | PV explicit / floor-free value |')
$lines.Add('|---|---:|---:|---:|---:|---:|')
foreach ($row in $terminal | Where-Object ID -In $cases) {
    $v = $vals | Where-Object ID -EQ $row.ID
    $lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} |' -f
        $row.ID,(List-Values $row @('TerminalRevenue','TerminalEBIT','TerminalNOPAT')),
        (List-Values $row @('TerminalInterest','TerminalNI')),
        (List-Values $row @('TerminalInvestment','TerminalBorrow','TerminalOwnerCF')),
        (List-Values $row @('TerminalValue','PVTerminal')),(List-Values $v @('PVExplicit','Unfloored'))))
}
Set-Content -LiteralPath $outputPath -Value $lines -Encoding UTF8
$lines

