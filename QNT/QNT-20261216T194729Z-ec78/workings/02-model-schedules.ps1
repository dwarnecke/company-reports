$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
$here = $PSScriptRoot
function Pair($items) {
    ($items | ForEach-Object { '{0:F1}' -f [decimal]$_ }) -join '/'
}
$lines = [Collections.Generic.List[string]]::new()
foreach ($id in 'A','B','C','D') {
    $p = Import-Csv -LiteralPath (Join-Path $here "02-model-$id.csv")
    $lines.Add("### $id")
    $lines.Add('')
    $lines.Add('| P | H/A/P sales | H/A/P costs | R&D/S&M/G&A | SBC/D&A | EBIT (% sales) | Interest/tax/NI | Capex/WC/software/borrowing | Owner CF/PV | BS assets (cash/current/fixed) | BS claims (operating/debt/equity) |')
    $lines.Add('|---:|---|---|---|---|---|---|---|---|---|---|')
    $cumulative = [decimal]0
    $low = [decimal]0
    $lowPeriod = 0
    $lastP = [int]$p[-1].Period
    $gate = @{A=4;B=4;C=7;D=5}[$id]
    $pvAfterGate = [decimal]0
    foreach ($a in $p) {
        $cumulative += [decimal]$a.OwnerCF
        if ($cumulative -lt $low) { $low = $cumulative; $lowPeriod = $a.Period }
        if ([int]$a.Period -gt $gate) { $pvAfterGate += [decimal]$a.PVCF }
        $fixed = [decimal]$a.PPE+[decimal]$a.Software+[decimal]$a.Intangible+[decimal]$a.Goodwill+[decimal]$a.ROU
        $opLiab = [decimal]$a.OperatingLiabilities+[decimal]$a.OpLease
        $expectedLiab = $opLiab+[decimal]$a.Debt+[decimal]$a.NetOperatingEquity
        if ([math]::Abs([decimal]$a.Assets-$expectedLiab) -gt [decimal]0.000001) { throw 'Balance sheet does not balance.' }
        $row = @(
            $a.Period
            (Pair @($a.Hardware,$a.Access,$a.Projects))
            (Pair @($a.HardwareCost,$a.AccessCost,$a.ProjectCost))
            (Pair @($a.RD,$a.Selling,$a.Admin))
            (Pair @($a.SBC,$a.DA))
            ('{0:F1} ({1:F1}%)' -f [decimal]$a.EBIT,([decimal]$a.Margin*100))
            (Pair @($a.Interest,$a.Tax,$a.NI))
            (Pair @($a.Capex,$a.WCI,$a.Other,$a.Borrowing))
            (Pair @($a.OwnerCF,$a.PVCF))
            (Pair @($a.Cash,$a.OperatingAssets,$fixed))
            (Pair @($opLiab,$a.Debt,$a.NetOperatingEquity))
        )
        $lines.Add('| '+($row -join ' | ')+' |')
    }
    $lines.Add('')
    $lines.Add(('Peak cumulative owner cash use {0:F1} in P{1}. PV before terminal of cash flows after P{2} {3:F1}.' -f (-$low),$lowPeriod,$gate,$pvAfterGate))
    $lines.Add('')
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $here '02-model-schedules.md')
$lines
