param([switch]$Details)
$ErrorActionPreference='Stop'
$format=[System.Globalization.CultureInfo]::InvariantCulture
$lines = New-Object 'System.Collections.Generic.List[string]'
$summaries = New-Object 'System.Collections.Generic.List[string]'
if (([decimal]'1.20'+[decimal]'0.30') -ne [decimal]'1.50') {throw 'Decimal formatting check failed'}
function F($v,[int]$digits=1){ return ([decimal]$v).ToString("F$digits",$format) }
function Group-Values($row,$columns,[int]$digits=1){
    return (($columns | ForEach-Object { F $row.$_ $digits }) -join '/')
}
foreach($id in 'A','B','C','D','E','F','G'){
    $rows=Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    if($rows.Count -lt 10){throw "Missing periods for $id"}
    $lines.Add("### $id")
    $lines.Add('')
    $lines.Add('| P | Sales S/C/B | EBIT % | Interest/tax/NI | D&A/capex | WCI/other/borrowing | FCFE/PV | Capital/debt/operating equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($r in $rows){
        $errorInBalance = [decimal]$r.Capital - [decimal]$r.Debt - [decimal]$r.OpEquity
        if ($errorInBalance -gt 0.00000001d -or $errorInBalance -lt -0.00000001d) {throw "Balance error in $id $($r.T)"}
        $lines.Add(('| {0} | {1} | {2}% | {3} | {4} | {5} | {6} | {7} |' -f $r.T,
            (Group-Values $r @('Services','Cloud','Bets')),
            (F ([decimal]$r.Margin*100)),
            (Group-Values $r @('Interest','Tax','NI')),
            (Group-Values $r @('DA','Capex')),
            (Group-Values $r @('WcSpend','OtherNet','Borrow')),
            (Group-Values $r @('Fcfe','Pv')),
            (Group-Values $r @('Capital','Debt','OpEquity'))))
    }
    $lines.Add('')
    $selected= @($rows[0],$rows[2],$rows[4],$rows[6],$rows[9])
    if($rows.Count -gt 10){$selected+=@($rows[10],$rows[14],$rows[19])}
    foreach($r in $selected){
        $summaries.Add(('{0}{1} Sales {2}; EBIT {3}; capex/DA {4}; SBC {5}; WC/cash/DTax {6}; gross/other {7}; gross growth {8}%' -f $id,$r.T,
            (Group-Values $r @('Revenue','Ads','Search','YouTube','Network','Subscriptions','Play','Devices','Merchant','Core','Ai','Systems','Apps','Waymo','Other')),
            (Group-Values $r @('ServiceEbit','CloudEbit','BetsEbit','SharedEbit','EBIT')),
            (Group-Values $r @('Capex','DA')),
            (F $r.Sbc),
            (Group-Values $r @('Wc','OpCash','OperatingDtax')),
            (Group-Values $r @('OtherGross','OtherNet')),
            (F ([decimal]$r.Growth*100))))
    }
}
$lines | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
if($Details){$summaries}else{$lines}

