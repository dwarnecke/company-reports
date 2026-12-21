$ErrorActionPreference = 'Stop'

# USD billions, except merchant market in USD trillions and gross payments yield in bps.
[decimal]$startRevenue = 4.924
[decimal]$startVolume = 237
[decimal]$fy23Revenue = 2.565
[decimal]$fy25Revenue = 4.180
[decimal]$fy22Revenue = 1.9936
[decimal]$pos2025 = 28.5
[decimal]$online2025 = 7.6
[decimal]$posFactor = 1.034
[decimal]$onlineFactor = 1.075
[decimal]$post2030Factor = 1.04
[decimal]$troughPaymentsFactor = 0.91
[decimal]$troughTfsFactor = 0.086
[decimal]$period10TfsRecoveryFactor = 0.90
$paths = @(
    @{ Id = 'A'; Probability = 0.50; P5 = @(335, 167, 0.66, 0.60); P10 = @(475, 161, 1.00, 0.78) }
    @{ Id = 'B'; Probability = 0.20; P5 = @(440, 165, 0.78, 0.76); P10 = @(700, 158, 1.28, 1.15) }
    @{ Id = 'C'; Probability = 0.15; P5 = @(260, 153, 0.66, 0.50); P10 = @(290, 138, 1.00, 0.55) }
    @{ Id = 'D'; Probability = 0.10; P5 = @(330, 164, 0.33, 0.59); P10 = @(460, 157, 0.29, 0.75) }
    @{ Id = 'E'; Probability = 0.05 }
)

function Get-CompoundFactor([decimal]$factor, [int]$periods) {
    [decimal]$value = 1
    foreach ($period in 1..$periods) { $value *= $factor }
    return $value
}

function Get-Cagr([decimal]$start, [decimal]$end, [int]$periods) {
    [decimal]$low = 0.1
    [decimal]$high = 3
    for ($step = 0; $step -lt 48; $step++) {
        [decimal]$mid = ($low + $high) / 2
        if ((Get-CompoundFactor $mid $periods) -lt ($end / $start)) { $low = $mid }
        else { $high = $mid }
    }
    return (($low + $high) / 2 - 1)
}

if ((Get-CompoundFactor 1.10 2) -ne [decimal]1.21) { throw 'Decimal check failed' }
[decimal]$market2026 = $pos2025 * $posFactor + $online2025 * $onlineFactor
[decimal]$market2030 = $pos2025 * (Get-CompoundFactor $posFactor 5) + $online2025 * (Get-CompoundFactor $onlineFactor 5)
[decimal]$market2036 = $market2030 * (Get-CompoundFactor $post2030Factor 6)
'Merchant market 2025 / 2026 / 2030 / 2036: {0:N2} / {1:N2} / {2:N2} / {3:N2} trillion USD' -f ($pos2025 + $online2025), $market2026, $market2030, $market2036
'Shift4 equivalent 2026 market share: {0:P2}' -f ($startVolume / (1000 * $market2026))
'Historical gross growth FY2022-25 and FY2023-25: {0:P1} / {1:P1}' -f (Get-Cagr $fy22Revenue $fy25Revenue 3), (Get-Cagr $fy23Revenue $fy25Revenue 2)

[decimal]$probabilityTotal = 0
foreach ($path in $paths) {
    $probabilityTotal += [decimal]$path.Probability
    if (!$path.ContainsKey('P5')) { continue }
    [decimal]$p5 = [decimal]$path.P5[0] * [decimal]$path.P5[1] / 10000 + [decimal]$path.P5[2] + [decimal]$path.P5[3]
    [decimal]$p10Tfs = [decimal]$path.P10[2] * $period10TfsRecoveryFactor
    [decimal]$p10 = [decimal]$path.P10[0] * [decimal]$path.P10[1] / 10000 + $p10Tfs + [decimal]$path.P10[3]
    [decimal]$p6Gross = [decimal]$path.P5[0] * [decimal]$path.P5[1] / 10000 * $troughPaymentsFactor +
        [decimal]$path.P5[2] * $troughTfsFactor + [decimal]$path.P5[3]
    '{0} | P5 {1:N3} | P10 {2:N3} | CAGR 0-5 {3:P1} | 0-10 {4:P1} | 5-10 {5:P1} | P10 market share {6:P2} | P6 TFS trough {7:N3} | P10 TFS {8:N3} | P6 net merchant payments annual index {9:N1}' -f (
        $path.Id, $p5, $p10, (Get-Cagr $startRevenue $p5 5), (Get-Cagr $startRevenue $p10 10),
        (Get-Cagr $p5 $p10 5), ([decimal]$path.P10[0] / (1000 * $market2036)),
        ([decimal]$path.P5[2] * $troughTfsFactor), $p10Tfs, (100 * $troughPaymentsFactor))
    '{0} | Illustrative P6 gross revenue at the common trough {1:N3}' -f $path.Id, $p6Gross
}
if ($probabilityTotal -ne [decimal]1) { throw "Probability sum is $probabilityTotal" }
'Probability sum: {0:N2}' -f $probabilityTotal
