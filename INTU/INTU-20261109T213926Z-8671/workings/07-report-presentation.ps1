$ErrorActionPreference = 'Stop'

# Presentation arithmetic only. Inputs are copied from the reviewed schedules.
[decimal]$r = 0.0929
[decimal]$shares = 268.236
[decimal]$excess = 2941.21432
[decimal]$cashIncome = 90.98769537745261057532424334

$cases = @(
    [pscustomobject]@{ Name='Agentic expansion'; P1Rev=[decimal]24034.19; P1OCF=[decimal]5632.57; P1PV=[decimal]5153.78; P5Rev=[decimal]39587.51; P5OCF=[decimal]9276.25; P5PV=[decimal]5949.36; P10Rev=[decimal]65041.75; P10OCF=[decimal]14427.60; P10PV=[decimal]5934.58; TermRev=[decimal]67643.42; TermCore=[decimal]14886.58; PVExplicit=[decimal]59197.50; PVTerminal=[decimal]116156.58; ExactPS=[decimal]664.6956174501753; Prob=[decimal]0.17 },
    [pscustomobject]@{ Name='Platform compounding'; P1Rev=[decimal]23826.95; P1OCF=[decimal]5622.35; P1PV=[decimal]5144.43; P5Rev=[decimal]33227.49; P5OCF=[decimal]7733.41; P5PV=[decimal]4959.85; P10Rev=[decimal]45425.35; P10OCF=[decimal]9513.74; P10PV=[decimal]3913.33; TermRev=[decimal]47015.24; TermCore=[decimal]9738.23; PVExplicit=[decimal]47292.39; PVTerminal=[decimal]69585.55; ExactPS=[decimal]446.69303433379634; Prob=[decimal]0.48 },
    [pscustomobject]@{ Name='Franchise maturity'; P1Rev=[decimal]23658.02; P1OCF=[decimal]5756.33; P1PV=[decimal]5267.03; P5Rev=[decimal]27939.06; P5OCF=[decimal]6196.44; P5PV=[decimal]3974.11; P10Rev=[decimal]32180.51; P10OCF=[decimal]5718.50; P10PV=[decimal]2352.22; TermRev=[decimal]33145.92; TermCore=[decimal]5790.63; PVExplicit=[decimal]38063.99; PVTerminal=[decimal]38270.73; ExactPS=[decimal]295.54549623808545; Prob=[decimal]0.27 },
    [pscustomobject]@{ Name='Open-stack erosion'; P1Rev=[decimal]23454.20; P1OCF=[decimal]5219.68; P1PV=[decimal]4775.99; P5Rev=[decimal]22488.37; P5OCF=[decimal]1917.82; P5PV=[decimal]1230.00; P10Rev=[decimal]23198.98; P10OCF=[decimal]1642.92; P10PV=[decimal]675.79; TermRev=[decimal]23546.97; TermCore=[decimal]1574.49; PVExplicit=[decimal]18134.65; PVTerminal=[decimal]8716.63; ExactPS=[decimal]111.06820874414667; Prob=[decimal]0.075 }
)

Write-Output ('known_decimal_test=' + ([decimal]7 + [decimal]3))

[decimal]$factor = 1
1..10 | ForEach-Object { $factor = $factor * (1 + $r) }
Write-Output ('discount_factor_10=' + $factor)

foreach ($case in $cases) {
    [decimal]$termOCF = $case.TermCore + $cashIncome
    [decimal]$equityRoundedComponents = $case.PVExplicit + $case.PVTerminal + $excess
    [decimal]$equityExactPS = $case.ExactPS * $shares
    Write-Output ('CASE=' + $case.Name)
    Write-Output ('p1_margin=' + ($case.P1OCF / $case.P1Rev))
    Write-Output ('p5_margin=' + ($case.P5OCF / $case.P5Rev))
    Write-Output ('p10_margin=' + ($case.P10OCF / $case.P10Rev))
    Write-Output ('terminal_ocf=' + $termOCF)
    Write-Output ('terminal_margin=' + ($termOCF / $case.TermRev))
    Write-Output ('equity_rounded_components=' + $equityRoundedComponents)
    Write-Output ('equity_from_exact_ps=' + $equityExactPS)
}

[decimal]$dPV = [decimal]3690.72 - [decimal]3521.01 - [decimal]4596.32
[decimal]$dEquity = $dPV + $excess
Write-Output ('D_pv_pre_event=' + $dPV)
Write-Output ('D_unfloored_equity=' + $dEquity)
Write-Output ('D_unfloored_ps=' + ($dEquity / $shares))
Write-Output ('D_p1_margin=' + ([decimal]4033.59 / [decimal]22921.03))

[decimal]$weighted = 0
foreach ($case in $cases) { $weighted += $case.Prob * $case.ExactPS }
Write-Output ('weighted_exact=' + $weighted)
