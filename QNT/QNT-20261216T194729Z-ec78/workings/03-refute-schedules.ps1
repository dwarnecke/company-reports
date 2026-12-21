$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
$cases = @('A','B','C','D')
$openingCash = [decimal]1794.0487826086956521739130435
$reserve = [decimal]100
$required = [decimal]0.0946
$note = [decimal]40
$assetProceeds = [decimal]80
$closure = [decimal]129
$license = [decimal]55.345
$shares = [decimal]271.713028
$decisionPeriod = @{ A=0; B=4; C=7; D=5 }
$summary = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv'))
$rows = @{}
foreach ($case in $cases) {
    $rows[$case] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$case.csv"))
}
function F([decimal]$x) { $x.ToString('0.00') }
function Tuple($row) {
    if ($null -eq $row) { return '—' }
    $fields='DA','EBIT','NI','Borrowing','OwnerCF','Assets'
    ($fields | ForEach-Object { F ([decimal]$row.$_) }) -join ' / '
}
$lines= @(
    '| Period | Legacy amortization | A | B | C | D |',
    '|---:|---:|---:|---:|---:|---:|'
)
foreach ($period in 1..20) {
    $ix=$period-1
    $tuples=foreach ($case in $cases) { Tuple $rows[$case][$ix] }
    $lines += "| $period | $(F $rows.A[$ix].LegacyAmortization) | $($tuples -join ' | ') |"
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.md')
$lines

foreach ($case in $cases) {
    $acc=[decimal]0
    $low=[decimal]0
    $year=0
    $decision=$decisionPeriod[$case]
    $remaining=[decimal]($summary | Where-Object ID -eq $case).RevisedTerminalPV
    foreach ($row in $rows[$case]) {
        $acc+=[decimal]$row.OwnerCF
        if ([int]$row.Period -gt $decision) { $remaining+=[decimal]$row.PV }
        if ($acc -lt $low) { $low=$acc; $year=[int]$row.Period }
        if ([decimal]$row.Assets -ne [decimal]$row.LiabilitiesEquity) {
            if ([Math]::Abs([decimal]$row.Assets-[decimal]$row.LiabilitiesEquity) -gt [decimal]0.00000001) {
                throw "$case period $($row.Period) balance mismatch"
            }
        }
    }
    for ($i=0;$i -lt $decision;$i++) { $remaining*=1+$required }
    $last=$rows[$case][-1]
    "$case P$year peak $(F (-$low)), excess cash shortfall $(F (-$low-$openingCash+$reserve)), peak $year, last margins $(F (100*[decimal]$last.Margin))%, last sales $(F ([decimal]$last.Revenue))"
    "$case P$decision continuation before opening excess assets $(F $remaining)"
}
$immediateRecovery=$openingCash+$note+$assetProceeds-$closure-$license
"Illustrative immediate winddown, substituting earlier cash with the same costs and proceeds $(F $immediateRecovery), $(F ($immediateRecovery/$shares)) per share"
