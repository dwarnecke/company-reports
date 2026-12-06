$ErrorActionPreference = 'Stop'
function Row($Values) { '| ' + (($Values | ForEach-Object { if ($_ -is [string]) { $_ } else { [decimal]::Round([decimal]$_,0).ToString('0') } }) -join ' | ') + ' |' }
function Pct([decimal]$Value) { ([decimal]::Round(100*$Value,2)).ToString('0.00') }
$Path = $PSScriptRoot
$Bridge = Import-Csv -LiteralPath (Join-Path $Path '02-model-period-one.csv')
'# Period 1 bridge, USD millions'
'| Revenue | Full FY27 Q4 | FY27 rest | FY28 9M | FY28 Q4 early | P1 |'
'|---|---:|---:|---:|---:|---:|'
foreach ($x in $Bridge) { Row @($x.Driver,[decimal]$x.Q4FY27,[decimal]$x.Rest,[decimal]$x.NineFY28,[decimal]$x.Early,[decimal]$x.P1) }
$Totals=@{}
foreach ($field in @('Q4FY27','Rest','NineFY28','Early','P1')) {
    $Totals[$field]=[decimal]0
    foreach ($x in $Bridge) { $Totals[$field]+=[decimal]$x.$field }
}
Row @('Total',$Totals.Q4FY27,$Totals.Rest,$Totals.NineFY28,$Totals.Early,$Totals.P1)
foreach ($Case in @('A','B','C')) {
    ''
    "## $Case"
    $Data = Import-Csv -LiteralPath (Join-Path $Path "02-model-schedule-$Case.csv")
    '| P | AEC design | AutoCAD | Construction | Manufacturing | MaintainX | Media/other | Revenue | Growth % | Delivery | Sales | R&D | G&A | SBC | D&A | EBIT | Margin % |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $Data) {
        $Growth = Pct $x.Growth
        if ($x.P -eq '1') { $Growth='—' }
        Row @($x.P,[decimal]$x.DesignAEC,[decimal]$x.AutoCAD,[decimal]$x.Construction,[decimal]$x.Manufacturing,[decimal]$x.MaintainX,[decimal]$x.MediaOther,[decimal]$x.Revenue,$Growth,[decimal]$x.Delivery,[decimal]$x.Sales,[decimal]$x.RD,[decimal]$x.GA,[decimal]$x.SBC,[decimal]$x.DA,[decimal]$x.EBIT,(Pct $x.Margin))
    }
    ''
    '| P | Interest | Book tax | Cash tax | Net income | Capex | WC investment | Other reinvestment | Net investment | Net borrow | Owner CF | PV | Op assets | Op liabilities | Debt | Op equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $Data) {
        $OtherInvestment = [decimal]$x.Purchased+[decimal]$x.HostingAdd+[decimal]$x.Replacement
        Row @($x.P,[decimal]$x.Interest,[decimal]$x.BookTax,[decimal]$x.CashTax,[decimal]$x.NI,[decimal]$x.Capex,[decimal]$x.WC,$OtherInvestment,[decimal]$x.NetInvestment,[decimal]$x.Borrow,[decimal]$x.OwnerCF,[decimal]$x.PV,[decimal]$x.OperatingAssets,[decimal]$x.OperatingLiabilities,[decimal]$x.Debt,[decimal]$x.OperatingEquity)
    }
    $last=$Data[9]
    ''
    "P10 replacement spend $([decimal]::Round([decimal]$last.Replacement,2)); capital intensity capex $([decimal]::Round(100*[decimal]$last.Capex/[decimal]$last.Revenue,2))% and D&A $([decimal]::Round(100*[decimal]$last.DA/[decimal]$last.Revenue,2))%; net investment $([decimal]::Round([decimal]$last.NetInvestment,2))."
}
