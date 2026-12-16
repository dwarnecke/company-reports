$ErrorActionPreference = 'Stop'

# Formats the verified decimal forecast outputs. Cash-flow and balance-sheet units are USDm.
function Emit-Table($lines, [string[]]$headings, $rows) {
    $lines.Add('| ' + ($headings -join ' | ') + ' |')
    $lines.Add('| ' + (($headings | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($columns in $rows) { $lines.Add('| ' + ($columns -join ' | ') + ' |') }
    $lines.Add('')
}

function Number([decimal]$x) { '{0:F0}' -f $x }

$lines = New-Object 'System.Collections.Generic.List[string]'
$lines.Add('# Annual operating, owner cash-flow and balance schedules')
$lines.Add('')
$lines.Add('USD millions, rounded. Oil is thousand bbl/day, gas MMcf/day, and realizations USD/bbl or USD/Mcf. Each period ends December 16 in the year shown. Full-precision component rows are in the adjacent CSVs.')
$lines.Add('')
foreach ($id in 'A','B','C','D') {
    $schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    $lines.Add("## Outcome $id")
    $lines.Add('')
    $ops = foreach ($r in $schedule) {
        ,@($r.P,(Number $r.Wells),((Number $r.Oil)+'/'+(Number $r.Gas)),
          ('{0:F1}/{1:F2}' -f [decimal]$r.OilPrice,[decimal]$r.GasPrice),
          ((Number $r.OilSales)+'/'+(Number $r.GasSales)),
          ((Number $r.FeeSales)+'/'+(Number $r.Marketing)),(Number $r.Revenue),
          ((Number $r.LeaseOp)+'/'+(Number ([decimal]$r.Transport+[decimal]$r.ProdTax))),
          ((Number $r.MidCost)+'/'+(Number $r.MarketingCost)),
          ((Number $r.CashGna)+'/'+(Number $r.Sbc)),
          ((Number $r.Dda)+'/'+(Number $r.Accretion)),
          ('{0:F0}/{1:P1}' -f [decimal]$r.Ebit,[decimal]$r.Margin))
    }
    Emit-Table $lines @('P','Wells','Oil/gas','Prices','Oil/gas sales','Fees/marketing','Revenue','LOE/transport plus production taxes','Midstream/purchased gas cost','Cash G&A/SBC','DD&A/ARO accretion','EBIT/margin') $ops
    $cash = foreach ($r in $schedule) {
        ,@($r.P,((Number $r.ParentInt)+'/'+(Number $r.JvInt)),
          ((Number $r.BookTax)+'/'+(Number $r.CashTax)),(Number $r.Nci),
          ((Number $r.BookCommon)+'/'+(Number $r.NiCommon)),
          (Number $r.CommonDda),(Number $r.CommonCapex),(Number $r.CommonWc),(Number $r.Other),
          (Number $r.CommonBorrow),(Number $r.Flow),(Number $r.Pv))
    }
    Emit-Table $lines @('P','Interest parent/JV','Tax book/cash','NCI income','Common NI book/cash-tax','Common DD&A','Common capex','Common WC investment','Other reinvestment','Common net borrowing','Owner CF','PV') $cash
    $balance = foreach ($r in $schedule) {
        ,@($r.P,((Number $r.Tangible)+'/'+(Number $r.Intang)),(Number $r.Wc),(Number $r.OtherOperating),
          (Number $r.Aro),(Number $r.Invested),((Number $r.ParentDebt)+'/'+(Number $r.JvDebt)),
          ((Number $r.CommonEquity)+'/'+(Number $r.NciEquity)))
    }
    Emit-Table $lines @('P','Tangible/intangible','WC','Other net operating','ARO liability','Net operating capital','Parent/JV debt','Common/NCI equity') $balance
}
Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $lines -Encoding UTF8
$lines
