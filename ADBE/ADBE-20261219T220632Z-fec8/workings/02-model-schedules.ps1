param([string]$OutputTag='final')
$ErrorActionPreference = 'Stop'

$Model = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -OutputTag $OutputTag
$HistoricalTargets = @{A=@(35.9,49); B=@(45.6,74); C=@(29.8,34); D=@(22.8,24); E=@(29.8,37)}
$Report = @('# Owner cash flow and valuation schedules', '',
    'USD billions, except per-share values, margins and discount rates.', '',
    ('Weighted value per share: {0:F2}' -f $Model.Weighted), '',
    ('Period-1 group revenue: {0:F3} / {1:F3} / {2:F3} / {3:F3}' -f $Model.FirstPeriod[0],$Model.FirstPeriod[1],$Model.FirstPeriod[2],$Model.FirstPeriod[3]), '',
    '| ID | P | C / P / CXO / rest | Revenue | EBIT | Margin | Interest / income tax | Net income | D&A | Capex | WC investment | Other investment | Net debt raised | Owner cash | PV |',
    '|---|---:|---|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|')

foreach ($Result in $Model.Base) {
    if (-not $Result.Annual) { continue }
    $Target = $HistoricalTargets[$Result.ID]
    for ($Index=0; $Index -lt 2; $Index++) {
        $Period = ($Index+1)*5
        $Ratio = $Result.Annual[$Period-1].Revenue/[decimal]$Target[$Index]
        if ($Ratio -lt [decimal]0.75 -or $Ratio -gt [decimal]1.25) { throw "Revenue size gap $($Result.ID) P$Period" }
    }
    if ([math]::Abs($Result.Annual[-1].Growth-$Model.Growth) -gt [decimal]0.02) { throw "Fade incomplete: $($Result.ID)" }
    foreach ($Year in $Result.Annual) {
        $Report += ('| {0} | {1} | {2:F2} / {3:F2} / {4:F2} / {5:F2} | {6:F2} | {7:F2} | {8:P1} | {9:F2} / {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} | {17:F2} | {18:F2} |' -f
            $Year.ID,$Year.P,$Year.Creativity,$Year.Productivity,$Year.CXO,$Year.Residual,$Year.Revenue,$Year.Ebit,$Year.Margin,
            $Year.Interest,$Year.IncomeTax,$Year.NetIncome,$Year.Da,$Year.Capex,$Year.WcInvestment,$Year.OtherInvestment,$Year.NetBorrowing,$Year.OwnerCash,$Year.Pv)
    }
}
$Report += @('', '## Operating balance sheets', '',
    'Each tuple gives operating assets / operating liabilities / financing debt / operating equity.', '',
    '| P | A | B | C | D | E |', '|---:|---|---|---|---|---|')
for ($Index=0; $Index -lt 10; $Index++) {
    $Tuples = @(foreach ($Result in $Model.Base) {
        if ($Result.Annual) {
            $Year = $Result.Annual[$Index]
            '{0:F2} / {1:F2} / {2:F2} / {3:F2}' -f $Year.Assets,$Year.OperatingLiabilities,$Year.Debt,$Year.Equity
        }
    })
    $Report += ('| {0} | {1} |' -f ($Index+1), ($Tuples -join ' | '))
}
$Report += @('', '## Terminal and present values', '',
    '| ID | Terminal rev. | EBIT | NOPAT | Interest | NI | Net invest. | Debt raised | Owner cash | Terminal value | PV terminal | PV explicit | Raw | Floored |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($Result in $Model.Base) {
    $Report += ('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} |' -f
        $Result.ID,$Result.TerminalRevenue,$Result.TerminalEbit,$Result.TerminalNopat,$Result.TerminalInterest,$Result.TerminalNi,
        $Result.TerminalInvestment,$Result.TerminalBorrow,$Result.TerminalOwner,$Result.TerminalValue,$Result.PvTerminal,$Result.ExplicitPv,$Result.Raw,$Result.Value)
}
$Report += @('', '| ID | Minus 100bp | Plus 100bp | No borrowing | Pre-fade ratios |','|---|---:|---:|---:|---:|')
foreach ($Case in $Model.Sensitivities) {
    $Report += ('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $Case.ID,$Case.Minus100,$Case.Plus100,$Case.NoBorrow,$Case.PreFade)
}
$Report += @('', '## Outcomes', '', '| ID | Name | Probability | Per-share value |', '|---|---|---:|---:|')
foreach ($Result in $Model.Base) {
    $Report += ('| {0} | {1} | {2:P0} | {3:F2} |' -f $Result.ID,$Result.Name,$Result.Probability,$Result.Value)
}
$Report += ('| | Weighted | 100% | {0:F2} |' -f $Model.Weighted)
$Report | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
$Report
