# USD billions. Approximate median outcome endpoints and matching optical transport market inputs.
$baseRevenue = [decimal]'6.466491'
$baseOptical = [decimal]'4.6124'
$baseMarket = [decimal]'19'
$earlierRevenue = [ordered]@{ FY2016='2.600573'; FY2022='3.632661'; FY2023='4.386549'; FY2024='4.014955'; FY2025='4.769507' }
$baseYear = 2026
$baseMarket2025 = [decimal]'16'
$cignalGrowth = [decimal]'0.14'
$dellGrowth2026 = [decimal]'0.16'
$marketShock = [decimal]'0.13'
$oneYearRecovery = [decimal]'0.10'
$paths = @(
    @{ Id='A'; P5='14'; P10='19'; P10Optical='13.5'; P10Market='45'; Probability='0.35' },
    @{ Id='B'; P5='18'; P10='26'; P10Optical='14'; P10Market='45'; Probability='0.15' },
    @{ Id='C'; P5='11'; P10='13.5'; P10Optical='9.5'; P10Market='45'; Probability='0.20' },
    @{ Id='D'; P5='9'; P10='11.5'; P10Optical='8'; P10Market='30'; Probability='0.15' },
    @{ Id='E'; P5='7'; P10='8.5'; P10Optical='5.5'; P10Market='30'; Probability='0.09' },
    @{ Id='F'; P5='13.5'; P10='19.5'; P10Optical='10.5'; P10Market='45'; Probability='0.05' },
    @{ Id='G'; Probability='0.01' }
)

function Get-CompoundFactor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $factor *= 1 + $rate }
    return $factor
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $ratio = $end / $start
    $low = [decimal]'-0.999'
    $high = $ratio + 1
    for ($i = 0; $i -lt 75; $i++) {
        $mid = ($low + $high) / 2
        if ((Get-CompoundFactor $mid $years) -lt $ratio) { $low = $mid } else { $high = $mid }
    }
    return ($low + $high) / 2
}

if ((Get-CompoundFactor ([decimal]'0.1') 2) -ne [decimal]'1.21') { throw 'Decimal compounding check failed' }
if ([decimal]::Round((Get-AnnualGrowth 100 121 2),12) -ne [decimal]'0.1') { throw 'Decimal growth check failed' }
$probability = [decimal]0
foreach ($path in $paths) {
    $probability += [decimal]$path.Probability
    if ($path.Id -eq 'G') { continue }
    $p5 = [decimal]$path.P5
    $p10 = [decimal]$path.P10
    "{0} P5 {1:N1}, P10 {2:N1}; CAGRs 0-5 {3:P2}, 0-10 {4:P2}, 5-10 {5:P2}; P10 share {6:P2}; P10 other revenue {7:N1}" -f $path.Id,$p5,$p10,(Get-AnnualGrowth $baseRevenue $p5 5),(Get-AnnualGrowth $baseRevenue $p10 10),(Get-AnnualGrowth $p5 $p10 5),([decimal]$path.P10Optical / [decimal]$path.P10Market),($p10 - [decimal]$path.P10Optical)
}
if ($probability -ne 1) { throw "Probabilities sum to $probability" }
"Probability sum: $probability"
foreach ($key in $earlierRevenue.Keys) {
    "{0} to FY26 CAGR: {1:P2}" -f $key,(Get-AnnualGrowth ([decimal]$earlierRevenue[$key]) $baseRevenue ($baseYear - [int]$key.Substring(2)))
}
"FY22 to FY25 CAGR: {0:P2}" -f (Get-AnnualGrowth ([decimal]$earlierRevenue.FY2022) ([decimal]$earlierRevenue.FY2025) 3)
"FY23 to FY24 growth: {0:P2}" -f (([decimal]$earlierRevenue.FY2024 / [decimal]$earlierRevenue.FY2023) - 1)
"2026 optical share {0:P2}; Dell indicative 2026 market {1:N2}; Cignal-rate illustrative 2030 market {2:N2}" -f ($baseOptical / $baseMarket),($baseMarket2025 * (1 + $dellGrowth2026)),($baseMarket2025 * (Get-CompoundFactor $cignalGrowth 5))
'Cycle index peak 100, trough {0:N1}, next year {1:N1}; $45B strong and $30B restrained market 10-year CAGR {2:P2} and {3:P2}' -f (100 * (1 - $marketShock)),(100 * (1 - $marketShock) * (1 + $oneYearRecovery)),(Get-AnnualGrowth $baseMarket 45 10),(Get-AnnualGrowth $baseMarket 30 10)
