$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$screen = Import-Csv (Join-Path $PSScriptRoot '02-model-screen.csv')

function Get-Cells($Row, [string[]]$Fields) {
    $items = foreach ($name in $Fields) {
        $number = [decimal]$Row.$name
        if ($number -eq 0) { '-' } else { '{0:F0}' -f $number }
    }
    $items -join '/'
}
$body = foreach($block in $rows | Group-Object ID) {
    "### $($block.Name)"
    ''
    '| P | Sales H/C/P/K | Costs COGS/R&D/Field/Admin/SBC/CoCo | EBIT / % | Interest/Tax/NI | D&A/Capex/dWC/Other | Borrow/FCFE | Op assets/Op liabilities/Debt/Equity |'
    '|--:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($r in $block.Group) {
        $sales = Get-Cells $r @('HAE','CM','PN','Partner')
        $costs = Get-Cells $r @('COGS','Research','Field','Admin','SBC','AttrShare')
        $earnings = Get-Cells $r @('Interest','CashTax','NI')
        $investment = Get-Cells $r @('Da','Capex','DwC','OtherInvestment')
        $cashFlow = Get-Cells $r @('NetDebt','FCFE')
        $balance = Get-Cells $r @('OpAssets','OpLiab','Debt','OperatingEquity')
        '| {0} | {1} | {2} | {3:F0} / {4:P0} | {5} | {6} | {7} | {8} |' -f $r.P,$sales,$costs,[decimal]$r.EBIT,[decimal]$r.Margin,$earnings,$investment,$cashFlow,$balance
    }
    ''
}
$body | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
$summary = @(
    '| ID | P5 | P10 | P10 growth / margin | PV explicit | Term NI | Term NOPAT | Term invest | Term debt | Term CF | PV term | Raw | Base | -100 | +100 | No new | Frozen |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($v in $values) {
        '| {0} | {1:F1} | {2:F1} | {3:P1} / {4:P1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} | {17:F2} |' -f $v.ID,[decimal]$v.P5,[decimal]$v.P10,[decimal]$v.LastGrowth,[decimal]$v.LastMargin,[decimal]$v.PV,[decimal]$v.TNI,[decimal]$v.TNOPAT,[decimal]$v.TI,[decimal]$v.TB,[decimal]$v.TFCFE,[decimal]$v.TVPV,[decimal]$v.Raw,[decimal]$v.Value,[decimal]$v.Minus100,[decimal]$v.Plus100,[decimal]$v.NoDebt,[decimal]$v.Frozen
    }
    $sums = foreach ($field in @('Value','Minus100','Plus100','NoDebt','Frozen')) {
        $sum = [decimal]0
        foreach ($v in $values) { $sum += [decimal]$v.Prob*[decimal]$v.$field }
        '{0} {1:F4}' -f $field,$sum
    }
    $sums -join ', '
    'Annual vutrisiran payment equivalent from WV schedule and FDA labeled dosage: {0:F2} USD' -f (5008.939d*25d*4d)
    foreach ($block in $rows | Group-Object ID) {
        $running = [decimal]0
        $minimum = [decimal]0
        foreach ($r in $block.Group) {
            $running += [decimal]$r.FCFE
            $minimum = [math]::Min($minimum,$running)
        }
        '{0} peak modeled cumulative owner funding: {1:F1} USDm' -f $block.Name,(-$minimum)
    }
    ''
    '| Input | Low setting | High setting | Value low | Value high | Spread |'
    '|---|---:|---:|---:|---:|---:|'
    foreach($s in $screen) {
        '| {0} | {1} | {2} | {3:F2} | {4:F2} | {5:F2} |' -f $s.Key,$s.Low,$s.High,[decimal]$s.LowValue,[decimal]$s.HighValue,[decimal]$s.Spread
    }
)
$summary | Tee-Object -FilePath (Join-Path $PSScriptRoot '02-model-tables.md')

