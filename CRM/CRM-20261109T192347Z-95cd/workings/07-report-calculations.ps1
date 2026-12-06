Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Report presentation calculations. USD millions except per-share figures.
$r = [decimal]0.0929
$quote = [decimal]213.65
$probabilities = @{
  'Agentic Control' = [decimal]0.23
  'Workflow Incumbent' = [decimal]0.43
  'Acquisition Treadmill' = [decimal]0.20
  'Platform Bypass' = [decimal]0.12
  'Debt Restructuring' = [decimal]0.015
  'Liquidation' = [decimal]0.005
}
$values = @{
  'Agentic Control' = [decimal]510.15
  'Workflow Incumbent' = [decimal]247.35
  'Acquisition Treadmill' = [decimal]151.94
  'Platform Bypass' = [decimal]54.36
  'Debt Restructuring' = [decimal]0
  'Liquidation' = [decimal]0
}

$keyYears = @{
  'Agentic Control' = @(
    @{P='P1';R=[decimal]51801.60;OC=[decimal]5963.84;B=[decimal]1410.49},
    @{P='P5';R=[decimal]81384.59;OC=[decimal]17049.00;B=[decimal]-2220.93},
    @{P='P10';R=[decimal]119680.70;OC=[decimal]28800.21;B=[decimal]98.39},
    @{P='Terminal';R=[decimal]125664.73;OC=[decimal]30096.64;B=[decimal]387.85}
  )
  'Workflow Incumbent' = @(
    @{P='P1';R=[decimal]49780.68;OC=[decimal]5491.72;B=[decimal]1342.47},
    @{P='P5';R=[decimal]64617.32;OC=[decimal]12252.48;B=[decimal]-2124.61},
    @{P='P10';R=[decimal]79987.58;OC=[decimal]15550.83;B=[decimal]-43.16},
    @{P='Terminal';R=[decimal]82787.14;OC=[decimal]15948.13;B=[decimal]230.70}
  )
  'Acquisition Treadmill' = @(
    @{P='P1';R=[decimal]48577.84;OC=[decimal]4795.21;B=[decimal]1262.52},
    @{P='P5';R=[decimal]64078.91;OC=[decimal]5611.23;B=[decimal]2555.54},
    @{P='P10';R=[decimal]88688.35;OC=[decimal]8234.93;B=[decimal]5155.22},
    @{P='Terminal';R=[decimal]91349.00;OC=[decimal]10965.94;B=[decimal]1441.42}
  )
  'Platform Bypass' = @(
    @{P='P1';R=[decimal]47003.88;OC=[decimal]4031.06;B=[decimal]1515.05},
    @{P='P5';R=[decimal]44434.82;OC=[decimal]1275.46;B=[decimal]-1019.67},
    @{P='P10';R=[decimal]38321.38;OC=[decimal]2761.93;B=[decimal]40.60},
    @{P='Terminal';R=[decimal]38704.60;OC=[decimal]2647.32;B=[decimal]267.19}
  )
  'Debt Restructuring' = @(
    @{P='P1';R=[decimal]46300.00;OC=[decimal]1254.98;B=[decimal]1774.19}
  )
  'Liquidation' = @(
    @{P='P1';R=[decimal]20000.00;OC=[decimal]-6792.21;B=[decimal]0}
  )
}

if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'Decimal smoke test failed.' }

[decimal]$probabilityTotal = 0
[decimal]$weighted = 0
foreach ($name in $probabilities.Keys) {
  $probabilityTotal += $probabilities[$name]
  $weighted += $probabilities[$name] * $values[$name]
}

"probability_total=$probabilityTotal"
"weighted_from_cent_values=$weighted"
"quote_discount_to_weighted=$([decimal]1-$quote/$weighted)"

foreach ($name in $keyYears.Keys | Sort-Object) {
  foreach ($row in $keyYears[$name]) {
    $ownerCashBeforeBorrowing = $row.OC - $row.B
    $margin = $ownerCashBeforeBorrowing / $row.R
    "KEY $name $($row.P) revenue=$($row.R) owner_cash_including_borrowing=$($row.OC) owner_cash_before_borrowing=$ownerCashBeforeBorrowing margin_before_borrowing=$margin"
  }
}

# Worked terminal-value example: Workflow Incumbent.
$terminalOwnerCash = [decimal]15948.13
$g = [decimal]0.035
[decimal]$discountFactor10 = 1
1..10 | ForEach-Object { $discountFactor10 *= ([decimal]1 + $r) }
$terminalValue = $terminalOwnerCash / ($r - $g)
$presentValueTerminal = $terminalValue / $discountFactor10
"O2_WORKED discount_factor_10=$discountFactor10 terminal_value=$terminalValue pv_terminal=$presentValueTerminal"
