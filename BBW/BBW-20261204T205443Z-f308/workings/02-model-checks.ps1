$ErrorActionPreference = 'Stop'
# Check the exported forecasts independently using the research revenue anchors.
$report = Import-Csv -LiteralPath 02-model-valuations.csv
$anchors = @{ A=@(570d,650d); B=@(690d,925d); C=@(410d,390d) }
$r=0.0508d+0.0462d
$g=0.025d
$shareCount=12.166096d
$probabilitySum=0d
$weighted=@{Value=0d;Minus100=0d;Plus100=0d;NoBorrow=0d;Freeze=0d}
foreach ($item in $report) {
    $probabilitySum += [decimal]$item.Probability
    foreach ($key in @($weighted.Keys)) { $weighted[$key]+=[decimal]$item.$key*[decimal]$item.Probability }
    if ($item.ID -eq 'D') { continue }
    $paths=Import-Csv -LiteralPath "02-model-outcome-$($item.ID).csv"
    if ($paths.Count -ne 10) { throw 'Forecast length' }
    $presentValue=0d
    $compound=1d
    for ($i=0; $i -lt $paths.Count; $i++) {
        $row=$paths[$i]
        $amount=[decimal]$row.NetIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.DeltaWC-[decimal]$row.Film+[decimal]$row.Borrow
        $difference=[decimal]$row.Assets-[decimal]$row.Liabilities-[decimal]$row.Equity
        if ([math]::Abs($difference) -gt 0.000001d -or [math]::Abs([decimal]$row.Owner-$amount) -gt 0.000001d) {
            throw "$($item.ID) book/cash-flow reconciliation in year $($row.P)"
        }
        $compound *= 1d+$r
        $presentValue+=$amount/$compound
    }
    $terminal=([decimal]$item.TermNet-($g/[decimal]$item.R)*[decimal]$item.TermNOPAT)/($r-$g)
    $value=($presentValue+$terminal/$compound)/$shareCount
    if ([math]::Abs($value-[decimal]$item.Value) -gt 0.000001d) { throw 'DCF reconciliation' }
    if ([math]::Abs([decimal]$item.P10Growth-$g) -gt 0.02d) { throw 'Terminal growth' }
    $fifth=[decimal]$item.P5/$anchors[$item.ID][0]-1d
    $tenth=[decimal]$item.P10/$anchors[$item.ID][1]-1d
    if ([math]::Abs($fifth) -gt 0.25d -or [math]::Abs($tenth) -gt 0.25d) { throw 'Revenue size' }
    '{0} anchors: {1:P2} P5, {2:P2} P10' -f $item.ID,$fifth,$tenth
}
if ($probabilitySum -ne 1d) { throw 'Probability sum' }
'Weighted value {0:N4}, -100 bp {1:N4}, +100 bp {2:N4}, no borrowing {3:N4}, pre-fade ratios {4:N4}' -f $weighted.Value,$weighted.Minus100,$weighted.Plus100,$weighted.NoBorrow,$weighted.Freeze

