$ErrorActionPreference = 'Stop'

# Jack Henry FY2026 Form 10-K pp. 41–42, USD millions.
$peerEBIT = [decimal] 635.033
$peerEq26 = [decimal] 2051.949
$peerEq25 = [decimal] 2130.832
$peerDebt26 = [decimal] 40
$peerDebt25 = [decimal] 0
$peerCash26 = [decimal] 12.056
$peerCash25 = [decimal] 101.953
$peerTaxProxy = [decimal] .24
$peerCapital = ($peerEq26 + $peerDebt26 - $peerCash26 + $peerEq25 + $peerDebt25 - $peerCash25) / 2
'Peer approximate ROIC {0:P2}' -f ($peerEBIT * (1 - $peerTaxProxy) / $peerCapital)

$rate = [decimal] .096
$shares = [decimal] .533147720
$excess = [decimal] 1.231
$ids = @('A','B','C','D','E')
$prob = [decimal[]] (.45,.20,.15,.10,.08)
$weighted = [decimal] 0
for ($i = 0; $i -lt $ids.Length; $i++) {
    $id = $ids[$i]
    $rows = @(Import-Csv -LiteralPath "$PSScriptRoot/02-model-$id.csv")
    if ($rows.Count -ne 10) { throw "Wrong row count for $id" }
    $terminal = Import-Csv -LiteralPath "$PSScriptRoot/02-model-$id-terminal.csv"
    $factor = [decimal] 1
    $pv = [decimal] 0
    $step = [decimal] 1 / (1+$rate)
    foreach ($row in $rows) {
        $factor *= $step
        $flow = [decimal] $row.NI + [decimal] $row.DA - [decimal] $row.Capex - [decimal] $row.WCInvestment - [decimal] $row.OtherInvestment + [decimal] $row.Borrow
        $capital = [decimal] $row.WC + [decimal] $row.Advances + [decimal] $row.Assets + [decimal] $row.FixedOther
        if ([math]::Abs($flow - [decimal] $row.Owner) -gt [decimal] .00000001 -or
            [math]::Abs($capital - [decimal] $row.Debt - [decimal] $row.Equity) -gt [decimal] .00000001) { throw "Cash flow or balance check failed for $id period $($row.Year)" }
        $pv += $flow * $factor
    }
    $value = ($pv + [decimal] $terminal.TerminalOwner / ($rate - [decimal] $terminal.G) * $factor + $excess) / $shares
    if ([math]::Abs($value - [decimal] $terminal.Value) -gt [decimal] .00000001) { throw "DCF check failed for $id" }
    $weighted += $prob[$i] * $value
    "${id}: $($rows.Count) cash flow and balance checks passed."
}
'Weighted value before output rounding = {0:N6}' -f $weighted
