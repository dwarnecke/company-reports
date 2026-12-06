$ErrorActionPreference = 'Stop'

# Read corrected output for presentation after independent verification.
$names = 'A','B','C','E'
foreach ($id in $names) {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-changed-$id.csv")
    $p5, $p10 = $rows[4],$rows[9]
    $incrementalMargin = ([decimal]$p10.EBIT - [decimal]$p5.EBIT) / ([decimal]$p10.Revenue - [decimal]$p5.Revenue)
    '### {0} | P5-P10 incremental EBIT margin {1:P2}' -f $id,$incrementalMargin
    '| P | NI common | Capex / WC use / other | Net borrowing | Owner CF / PV | Net operating assets / debt / book equity |'
    '|---:|---:|---|---:|---|---|'
    foreach ($x in $rows) {
        $assets = [decimal]$x.NetOperatingAssets
        $debt = [decimal]$x.Debt
        $equity = [decimal]$x.Equity
        if ([Math]::Abs($assets - $debt - $equity) -gt [decimal]0.000001) { throw 'Unbalanced output row.' }
        '| {0} | {1:F1} | {2:F1} / {3:F1} / {4:F1} | {5:F1} | {6:F1} / {7:F1} | {8:F1} / {9:F1} / {10:F1} |' -f $x.Period,([decimal]$x.EarningsCommon),([decimal]$x.Capex),([decimal]$x.DeltaWC),([decimal]$x.OtherInvestment),([decimal]$x.NetBorrowing),([decimal]$x.OwnerCF),([decimal]$x.PV),$assets,$debt,$equity
    }
    ''
}
