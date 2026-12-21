$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$base = & $model -Objects
$minus = & $model -DiscountShift (-0.01d) -Objects
$plus = & $model -DiscountShift (0.01d) -Objects
$unleveredDraw = & $model -NoNewBorrowing -Objects
$held = & $model -HoldRatios -Objects
$targets = @{
    A=@(4810d,4830d); B=@(3310d,2960d); C=@(6390d,6580d)
    D=@(5280d,6170d); E=@(4500d,4230d); F=@(4220d,3490d)
}
'Opening: rate {0:P4}, L {1:P9}, shares {2:F6}, excess {3:F0}, property and acquired intangibles {4:F3}, WC {5:F3}, taxes deferred {6:F3}, net other {7:F3}, operating cash {8:F3}' -f $base.Rate,$base.L,$base.Shares,$base.Excess,$base.OpeningFixed,$base.OpeningNwc,$base.OpeningDeferred,$base.OtherNet,$base.MinimumCash
foreach ($o in $base.Outcomes) {
    if ($o.Id -eq 'G') { continue }
    ''
    '### {0}. {1}' -f $o.Id,$o.Name
    ''
    'PV explicit {0:F1}, PV terminal {1:F1}, TV {2:F1}, equity/share {3:F2}, raw {4:F2}.' -f $o.PVOwner,$o.PVTerminal,$o.TerminalValue,$o.Value,$o.Unfloored
    $fp = $o.Rows[4]
    $ep = $o.Rows[-1]
    $cmp = $targets[$o.Id]
    $p5Real = $fp.Sales/$fp.NominalIndex
    $p10Real = $ep.Sales/$ep.NominalIndex
    $p9 = $o.Rows[8]
    $n3 = $o.Rows[2]
    $n1 = $o.Rows[0]
    'Real revenue P5 {0:F0} ({1:+0.0%;-0.0%;0.0%}) and P10 {2:F0} ({3:+0.0%;-0.0%;0.0%}), P10 growth {4:P1}, P3 versus P1 real sales {5:P1}. Terminal sales {6:F0}, common NOPAT {7:F0}, terminal NI {8:F0}, reinvestment {9:F0}, borrowing {10:F0}, FCFE {11:F0}. End period-10 investments {12:F0} consolidated. Median gas per inferred net new well {13:F2}.' -f $p5Real,($p5Real/$cmp[0]-1d),$p10Real,($p10Real/$cmp[1]-1d),($ep.Sales/$p9.Sales-1d),(($n3.Sales/$n3.NominalIndex)/($n1.Sales/$n1.NominalIndex)-1d),$o.TerminalRevenue,$o.TerminalNopat,$o.TerminalNI,$o.TerminalInvest,$o.TerminalBorrow,$o.TerminalOwner,$ep.NetInvestment,(($o.Rows | Measure-Object GasPerWell -Average).Average)
    ''
    '| P | Oil / gas | WTI | Net wells | E&P / midstream revenue | Total sales | EBIT / margin | Hedges | Interest | Book / cash tax | NCI income | Book / normalized common NI |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($f in $o.Rows) {
        '| {0} | {1:F0} / {2:F0} | {3:F1} | {4:F0} | {5:F0} / {6:F0} | {7:F0} | {8:F0} / {9:P1} | {10:F0} | {11:F0} | {12:F0} / {13:F0} | {14:F0} | {15:F0} / {16:F0} |' -f $f.Period,$f.Oil,$f.Gas,$f.Wti,$f.Completions,$f.EandP,$f.MidExt,$f.Sales,$f.EBIT,$f.Margin,$f.Hedge,$f.Interest,$f.BookTax,$f.CashTax,$f.MinorityNi,$f.BookNi,$f.NetIncome
    }
    ''
    '| P | DD&A | Capex | ΔWC | Other | Net debt | Owner CF | PV | Fixed | WC | Deferred tax | Debt | Equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($f in $o.Rows) {
        '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} |' -f $f.Period,$f.CashDna,$f.Capex,$f.Nwc,$f.Land,$f.NetBorrow,$f.Owner,$f.PV,$f.PPE,$f.Wc,$f.Deferred,$f.Debt,$f.Equity
    }
}
''
'| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P6 |'
'|---|---:|---:|---:|---:|'
for ($i=0; $i -lt $base.Outcomes.Count; $i++) {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $base.Outcomes[$i].Id,$minus.Outcomes[$i].Value,$plus.Outcomes[$i].Value,$unleveredDraw.Outcomes[$i].Value,$held.Outcomes[$i].Value
}
'| Weighted | {0:F2} | {1:F2} | {2:F2} | {3:F2} |' -f $minus.Weighted,$plus.Weighted,$unleveredDraw.Weighted,$held.Weighted
''
'| ID | Name | Probability | Raw per share | Per-share value |'
'|---|---|---:|---:|---:|'
foreach ($o in $base.Outcomes) {
    '| {0} | {1} | {2:F2} | {3:F2} | {4:F2} |' -f $o.Id,$o.Name,$o.Probability,$o.Unfloored,$o.Value
}
'| | **Weighted** | **1.00** | | **{0:F2}** |' -f $base.Weighted

