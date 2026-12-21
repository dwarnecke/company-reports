$ErrorActionPreference = 'Stop'
$cashHeader = '| P | Revenue Services / Cloud / Bets | EBIT % | Interest / book tax / NI | D&A / capex | WC / other / borrow | Owner CF / PV | Operating capital / debt / equity |'
$cashDivider = '|---:|---:|---:|---:|---:|---:|---:|---:|'
$start = @{ D=16; F=2 }
foreach($id in 'D','F') {
    $rows=Import-Csv "03-refute-schedule-$id.csv"
    "### $id"
    ''
    $cashHeader
    $cashDivider
    foreach($row in $rows | Where-Object {[int]$_.T -ge $start[$id]}) {
        '| {0} | {1:N1} / {2:N1} / {3:N1} | {4:P1} | {5:N1} / {6:N1} / {7:N1} | {8:N1} / {9:N1} | {10:N1} / {11:N1} / {12:N1} | {13:N1} / {14:N1} | {15:N1} / {16:N1} / {17:N1} |' -f $row.T,([decimal]$row.Services),([decimal]$row.Cloud),([decimal]$row.Bets),([decimal]$row.Margin),([decimal]$row.Interest),([decimal]$row.Tax),([decimal]$row.NI),([decimal]$row.DA),([decimal]$row.Capex),([decimal]$row.WcSpend),([decimal]$row.OtherNet),([decimal]$row.Borrow),([decimal]$row.Fcfe),([decimal]$row.Pv),([decimal]$row.Capital),([decimal]$row.Debt),([decimal]$row.OpEquity)
    }
    ''
}
'Economics checks'
foreach($id in 'A','B','C','D','E','F','G') {
    $path=if($id -in 'D','F'){"03-refute-schedule-$id.csv"}else{"02-model-schedule-$id.csv"}
    $rows=Import-Csv $path; $first=$rows[0]; $second=$rows[1]; $fifth=$rows[4]; $tenth=$rows[9]; $last=$rows[-1]; $previous=$rows[-2]
    $p5p10Margin=([decimal]$tenth.EBIT-[decimal]$fifth.EBIT)/([decimal]$tenth.Revenue-[decimal]$fifth.Revenue)
    $lastGrowth=[decimal]$last.Revenue/[decimal]$previous.Revenue-1d
    $cycle=[decimal]$rows[2].Ads/[decimal]$second.Ads-1d
    $netCapital=[decimal]$last.NetInvest/([decimal]$last.EBIT*(1d-0.205d))
    '{0} P1/P2 {1:N6}/{2:N6} revenue, {3:N6}/{4:N6} common NI. End growth {5:P3}, P5-10 incremental EBIT margin {6:P3}, P3 ads {7:P3}, end investment to NOPAT {8:P3}' -f $id,([decimal]$first.Revenue),([decimal]$second.Revenue),([decimal]$first.NI),([decimal]$second.NI),$lastGrowth,$p5p10Margin,$cycle,$netCapital
}
