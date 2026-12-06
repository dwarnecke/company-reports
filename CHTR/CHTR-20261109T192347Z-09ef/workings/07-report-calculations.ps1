$ErrorActionPreference = 'Stop'

# Inputs copied from the final review. Monetary figures are USD millions.
[decimal]$r = 0.0927
$outcomes = @(
    [pscustomobject]@{ Name = 'Converged Revival'; Probability = [decimal]0.24; Value = [decimal]543.463677 },
    [pscustomobject]@{ Name = 'Cash Harvest'; Probability = [decimal]0.47; Value = [decimal]361.552379 },
    [pscustomobject]@{ Name = 'Access Erosion'; Probability = [decimal]0.24; Value = [decimal]66.544091 },
    [pscustomobject]@{ Name = 'Credit Break'; Probability = [decimal]0.05; Value = [decimal]0.0 }
)

$cashFlows = @(
    [pscustomobject]@{ Name='Converged Revival'; P1Revenue=[decimal]64972.771; P1Cash=[decimal]6065.758; P5Revenue=[decimal]64131.664; P5Cash=[decimal]8830.510; P10Revenue=[decimal]69088.763; P10Cash=[decimal]8012.882; TerminalRevenue=[decimal]70470.539; TerminalCash=[decimal]8214.257 },
    [pscustomobject]@{ Name='Cash Harvest'; P1Revenue=[decimal]64587.791; P1Cash=[decimal]5336.676; P5Revenue=[decimal]59118.590; P5Cash=[decimal]5703.806; P10Revenue=[decimal]56930.412; P10Cash=[decimal]4838.914; TerminalRevenue=[decimal]57499.716; TerminalCash=[decimal]4908.771 },
    [pscustomobject]@{ Name='Access Erosion'; P1Revenue=[decimal]63924.502; P1Cash=[decimal]4415.133; P5Revenue=[decimal]51112.152; P5Cash=[decimal]1400.211; P10Revenue=[decimal]40889.222; P10Cash=[decimal]-211.720; TerminalRevenue=[decimal]40275.884; TerminalCash=[decimal]-283.687 },
    [pscustomobject]@{ Name='Credit Break'; P1Revenue=[decimal]63630.794; P1Cash=[decimal]3661.718; P5Revenue=[decimal]45421.525; P5Cash=[decimal]-15507.209; P10Revenue=[decimal]29461.968; P10Cash=[decimal]-18792.876; TerminalRevenue=[decimal]0; TerminalCash=[decimal]0 }
)

$smoke = ([decimal]2 + [decimal]3) * [decimal]4
$probabilityTotal = ($outcomes | Measure-Object -Property Probability -Sum).Sum
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
}

$discountFactor5 = [decimal]1
1..5 | ForEach-Object { $discountFactor5 *= ([decimal]1 + $r) }
$discountFactor10 = $discountFactor5
6..10 | ForEach-Object { $discountFactor10 *= ([decimal]1 + $r) }

[decimal]$o2TerminalCashBeforePreferred = [decimal]4908.771 + [decimal]412.5
[decimal]$o2TerminalValue = $o2TerminalCashBeforePreferred / ($r - [decimal]0.01) - [decimal]412.5 / $r
[decimal]$o2TerminalPv = $o2TerminalValue / $discountFactor10
[decimal]$o1ReinvestmentRate = [decimal]0.02 / [decimal]0.1643

"Smoke test: $smoke"
"Probability total: $probabilityTotal"
"Weighted value: $weightedValue"
"P5 discount accumulation: $discountFactor5"
"P10 discount accumulation: $discountFactor10"
"O2 terminal value: $o2TerminalValue"
"O2 terminal PV: $o2TerminalPv"
"O1 implied terminal reinvestment rate: $o1ReinvestmentRate"
foreach ($line in $cashFlows) {
    if ($line.P1Revenue -ne 0) { $p1Margin = $line.P1Cash / $line.P1Revenue } else { $p1Margin = [decimal]0 }
    if ($line.P5Revenue -ne 0) { $p5Margin = $line.P5Cash / $line.P5Revenue } else { $p5Margin = [decimal]0 }
    if ($line.P10Revenue -ne 0) { $p10Margin = $line.P10Cash / $line.P10Revenue } else { $p10Margin = [decimal]0 }
    if ($line.TerminalRevenue -ne 0) { $terminalMargin = $line.TerminalCash / $line.TerminalRevenue } else { $terminalMargin = [decimal]0 }
    "{0}: P1={1:P6}; P5={2:P6}; P10={3:P6}; Terminal={4:P6}" -f $line.Name, $p1Margin, $p5Margin, $p10Margin, $terminalMargin
}
