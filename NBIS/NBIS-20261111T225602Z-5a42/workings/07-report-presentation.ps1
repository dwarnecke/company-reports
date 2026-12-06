$ErrorActionPreference = 'Stop'

# Inputs copied from the reviewed schedules. USD millions unless noted.
$outcomes = @(
    [pscustomobject]@{ Name='Platform Breakout'; Probability=[decimal]0.25; FairValue=[decimal]427.81; P1Revenue=[decimal]8450.0; P1Cash=[decimal]-1665.0; P5Revenue=[decimal]50050.0; P5Cash=[decimal]8483.7; P10Revenue=[decimal]64840.0; P10Cash=[decimal]13615.8; TerminalRevenue=[decimal]66785.2; TerminalCash=[decimal]13879.6 },
    [pscustomobject]@{ Name='Contracted Scale'; Probability=[decimal]0.40; FairValue=[decimal]76.28; P1Revenue=[decimal]7500.0; P1Cash=[decimal]-1956.1; P5Revenue=[decimal]23332.5; P5Cash=[decimal]1199.2; P10Revenue=[decimal]26420.0; P10Cash=[decimal]1908.5; TerminalRevenue=[decimal]27212.6; TerminalCash=[decimal]1941.0 },
    [pscustomobject]@{ Name='Buildout Shortfall'; Probability=[decimal]0.17; FairValue=[decimal]0.00; P1Revenue=[decimal]5395.0; P1Cash=[decimal]-7761.8; P5Revenue=[decimal]11722.5; P5Cash=[decimal]-2279.9; P10Revenue=[decimal]14120.0; P10Cash=[decimal]-440.0; TerminalRevenue=[decimal]14543.6; TerminalCash=[decimal]-422.1 },
    [pscustomobject]@{ Name='Demand Reset'; Probability=[decimal]0.13; FairValue=[decimal]0.00; P1Revenue=[decimal]7500.0; P1Cash=[decimal]-6915.1; P5Revenue=[decimal]10750.0; P5Cash=[decimal]-643.7; P10Revenue=[decimal]8637.5; P10Cash=[decimal]-268.0; TerminalRevenue=[decimal]8551.1; TerminalCash=[decimal]-278.1 },
    [pscustomobject]@{ Name='Capital Restructuring'; Probability=[decimal]0.05; FairValue=[decimal]0.00; P1Revenue=$null; P1Cash=[decimal]-1000.0; P5Revenue=$null; P5Cash=[decimal]0; P10Revenue=$null; P10Cash=[decimal]0; TerminalRevenue=$null; TerminalCash=[decimal]0 }
)

$weighted = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.FairValue
    if ($null -ne $outcome.P1Revenue) {
        $p1Margin = $outcome.P1Cash / $outcome.P1Revenue
        $p5Margin = $outcome.P5Cash / $outcome.P5Revenue
        $p10Margin = $outcome.P10Cash / $outcome.P10Revenue
        $terminalMargin = $outcome.TerminalCash / $outcome.TerminalRevenue
        '{0}: P1 {1:P2}; P5 {2:P2}; P10 {3:P2}; Terminal {4:P2}' -f $outcome.Name, $p1Margin, $p5Margin, $p10Margin, $terminalMargin
    }
}

'Weighted fair value from displayed per-share values: {0:N4}' -f $weighted

$shares = [decimal]321.695845
$o2Explicit = [decimal]2996.3
$o2Terminal = [decimal]12381.0
$excessAssets = [decimal]9162.6
$o2Equity = $o2Explicit + $o2Terminal + $excessAssets
$o2PerShare = $o2Equity / $shares
'O2 displayed bridge equity: {0:N1}; per share: {1:N9}' -f $o2Equity, $o2PerShare
