$ErrorActionPreference = 'Stop'

function Format-Row($Row, $Columns) {
    $values = foreach ($column in $Columns) {
        $value = [decimal] $Row.$column
        if ($column -eq 'Margin' -or $column -eq 'Growth') { '{0:N1}%' -f ($value * 100) }
        elseif ($column -eq 'Year') { '{0}' -f $value }
        else { '{0:N2}' -f $value }
    }
    return '| ' + ($values -join ' | ') + ' |'
}

$headings = 'Year','Merchant','Financial','Corporate','Revenue','MerchantEBIT','FinancialEBIT','EBIT','Margin','Interest','Tax','NI','DA','Capex','WCInvestment','OtherInvestment','Borrow','Owner','IC','Debt'
$drivers = 'Year','CloverProc','CloverSoft','CloverHW','OtherSMB','Enterprise','Wholesale','Digital','Issuer','Banking','CorpCash','CorpDA','AcquiredDA'
$terminal = 'R','ReinvestRate','TerminalRevenue','TerminalEBIT','TerminalInterest','TerminalNopat','TerminalNI','TerminalDA','TerminalCapex','TerminalWC','TerminalOther','TerminalInvestment','TerminalBorrow','TerminalOwner','PvFlows','TerminalPV','Value'

foreach ($id in @('A','B','C','D','E')) {
    "## $id"
    $rows = Import-Csv -LiteralPath "$PSScriptRoot/02-model-$id.csv"
    '| ' + ($headings -join ' | ') + ' |'
    '| ' + ((@('---') * $headings.Count) -join ' | ') + ' |'
    foreach ($row in $rows) { Format-Row $row $headings }
    ''
    '| ' + ($drivers -join ' | ') + ' |'
    '| ' + ((@('---') * $drivers.Count) -join ' | ') + ' |'
    foreach ($row in $rows) { Format-Row $row $drivers }
    ''
    $term = Import-Csv -LiteralPath "$PSScriptRoot/02-model-$id-terminal.csv"
    ($terminal | ForEach-Object { '{0}={1:N4}' -f $_,([decimal] $term.$_) }) -join ', '
    ''
}
