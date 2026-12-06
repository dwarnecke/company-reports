$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$base = & $model -Output object
$down = & $model -Output object -DiscountShift ([decimal]'-.01')
$up = & $model -Output object -DiscountShift ([decimal]'.01')
$noBorrow = & $model -Output object -NoBorrow
$freeze = & $model -Output object -Freeze

function Write-TableHeader([string[]]$columns) {
    '| ' + ($columns -join ' | ') + ' |'
    '| ' + (($columns | ForEach-Object { '---' }) -join ' | ') + ' |'
}
function Write-PeriodSeries([object[]]$rows, [string[]]$properties) {
    Write-TableHeader (@('Line') + @(1..10))
    foreach ($name in $properties) {
        $values = foreach ($row in $rows) {
            if ($name -in @('Margin','Growth')) { '{0:P1}' -f $row.$name }
            else { '{0:F2}' -f $row.$name }
        }
        '| ' + $name + ' | ' + ($values -join ' | ') + ' |'
    }
    ''
}

'# Annual schedules and sensitivity checks'
''
'USD billions. P1 ends December 4, 2027. P10 ends December 4, 2036. SBC is included in expenses and printed once as a memorandum.'
''
foreach ($outcome in $base.Results) {
    ('## Outcome {0}' -f $outcome.Id)
    ''
    ('Operating and disposal PV {0:F3}, terminal PV {1:F3}, opening excess assets {2:F3}. USD per share {3:F2}, unfloored {4:F2}.' -f $outcome.PV,$outcome.TVPV,$outcome.ExAssets,$outcome.Value,$outcome.Raw)
    ''
    if ($outcome.Id -eq 'G') { continue }
    Write-PeriodSeries $outcome.Rows @('GBS','Consumer','Mail','Revenue','Growth','Direct','SM','RD','GA','Amort','SBC','EBIT','Margin','Interest','Tax','NI','DA','Capex','WCInvestment','Other','NetInvestment','Borrow','Owner','Sale','PV')
    Write-PeriodSeries $outcome.Rows @('Cash','AR','Prepaid','GrossLoans','PPE','ROU','Goodwill','Intangible','CustomerFunds','Assets','AP','Accrued','Deferred','Warehouse','Lease','OtherLiabilities','OpLiab','Debt','Equity','BalanceError')
    Write-TableHeader @('Stream','P1','P2','P3','P4','P5','P6','P7','P8','P9','P10')
    $names = @('Online bookkeeping','Enterprise subscriptions','Desktop','Payroll and time','Merchant payments','Business lending','Business experts','DIY tax','Assisted tax','Credit Karma','ProTax','Mailchimp')
    for ($i=0; $i -lt $names.Count; $i++) {
        $values = foreach ($row in $outcome.Rows) { '{0:F2}' -f $row.Streams[$i] }
        '| ' + $names[$i] + ' | ' + ($values -join ' | ') + ' |'
    }
    ''
    ('Terminal EBIT {0:F3}, NOPAT {1:F3}, NI {2:F3}, net investment {3:F3}, borrowing {4:F3}, owner cash flow {5:F3}, undiscounted terminal value {6:F3}.' -f $outcome.TVEBIT,$outcome.TVNopat,$outcome.TVNI,$outcome.TVNet,$outcome.TVBorrow,$outcome.TVOCF,$outcome.TV)
    ''
}
'## Sensitivities'
''
Write-TableHeader @('Outcome','Base minus 100 bp','Base plus 100 bp','No new borrowing','P6 ratios frozen')
for ($i=0; $i -lt $base.Results.Count; $i++) {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $base.Results[$i].Id,$down.Results[$i].Value,$up.Results[$i].Value,$noBorrow.Results[$i].Value,$freeze.Results[$i].Value
}
'| Weighted | {0:F2} | {1:F2} | {2:F2} | {3:F2} |' -f $down.Weighted,$up.Weighted,$noBorrow.Weighted,$freeze.Weighted
