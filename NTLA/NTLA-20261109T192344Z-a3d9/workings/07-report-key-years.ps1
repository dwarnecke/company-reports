$ErrorActionPreference = 'Stop'

# Inputs copied from the recorded annual schedules; USD millions.
$r = [decimal]0.0927
$rows = @(
    [pscustomobject]@{ Name='Dual franchise'; P1Revenue=210.0; P1OCF=-381.3; P5Revenue=1797.7; P5OCF=690.5; P10Revenue=2850.9; P10OCF=978.0; TerminalRevenue=2922.18; TerminalOCF=22.335; TerminalPV=135.955 },
    [pscustomobject]@{ Name='HAE franchise'; P1Revenue=210.0; P1OCF=-296.5; P5Revenue=1341.0; P5OCF=588.3; P10Revenue=993.4; P10OCF=255.6; TerminalRevenue=1018.26; TerminalOCF=16.853; TerminalPV=102.585 },
    [pscustomobject]@{ Name='ATTR rescue'; P1Revenue=35.0; P1OCF=-502.5; P5Revenue=471.8; P5OCF=-298.5; P10Revenue=1857.5; P10OCF=414.7; TerminalRevenue=1903.92; TerminalOCF=18.865; TerminalPV=114.831 },
    [pscustomobject]@{ Name='Niche HAE'; P1Revenue=63.0; P1OCF=-220.3; P5Revenue=124.3; P5OCF=-26.6; P10Revenue=121.0; P10OCF=4.7; TerminalRevenue=123.99; TerminalOCF=1.957; TerminalPV=11.913 },
    [pscustomobject]@{ Name='Platform renewal'; P1Revenue=35.0; P1OCF=-357.0; P5Revenue=120.0; P5OCF=-216.2; P10Revenue=390.0; P10OCF=45.6; TerminalRevenue=399.75; TerminalOCF=14.062; TerminalPV=85.597 },
    [pscustomobject]@{ Name='Asset runoff'; P1Revenue=30.0; P1OCF=-323.7; P5Revenue=0.0; P5OCF=-73.6; P10Revenue=0.0; P10OCF=-8.6; TerminalRevenue=0.0; TerminalOCF=0.0; TerminalPV=0.0 },
    [pscustomobject]@{ Name='Capital break'; P1Revenue=30.0; P1OCF=-373.7; P5Revenue=0.0; P5OCF=0.0; P10Revenue=0.0; P10OCF=0.0; TerminalRevenue=0.0; TerminalOCF=0.0; TerminalPV=0.0 }
)

$factor = [decimal]1
$discount = @{}
1..10 | ForEach-Object {
    $factor = $factor * ([decimal]1 + $r)
    $discount[$_] = $factor
}

Write-Output ('Known decimal test: ' + ([decimal]0.10 + [decimal]0.20))
foreach ($row in $rows) {
    $p1Margin = if ($row.P1Revenue -ne 0) { [decimal]$row.P1OCF / [decimal]$row.P1Revenue } else { $null }
    $p5Margin = if ($row.P5Revenue -ne 0) { [decimal]$row.P5OCF / [decimal]$row.P5Revenue } else { $null }
    $p10Margin = if ($row.P10Revenue -ne 0) { [decimal]$row.P10OCF / [decimal]$row.P10Revenue } else { $null }
    $terminalMargin = if ($row.TerminalRevenue -ne 0) { [decimal]$row.TerminalOCF / [decimal]$row.TerminalRevenue } else { $null }
    [pscustomobject]@{
        Outcome = $row.Name
        P1Margin = $p1Margin
        P5Margin = $p5Margin
        P10Margin = $p10Margin
        TerminalMargin = $terminalMargin
        P1PV = [decimal]$row.P1OCF / $discount[1]
        P5PV = [decimal]$row.P5OCF / $discount[5]
        P10PV = [decimal]$row.P10OCF / $discount[10]
        TerminalPV = [decimal]$row.TerminalPV
    }
}
