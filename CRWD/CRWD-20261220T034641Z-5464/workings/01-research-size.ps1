param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
# USD billions. TTM reconstructed from the filed periods in 01-research-baseline.ps1.
$crowdStrikeTTM = 5.745320
$zscalerTTM = 3.513737
$gartnerMarket2026 = 244.0
$marketGrowth = 0.085
$aiMarketGrowth = 0.10
$periodFive = 5
$periodTen = 10
$outcomes = @(
    [pscustomobject]@{ Id = 'A'; Probability = 0.50; Close = $true; Growth = $marketGrowth; Five = 21.0; Ten = 37.0; Reason = 'Cross-sell network and endpoint, retire legacy tools, then fade toward broad-market growth.' }
    [pscustomobject]@{ Id = 'B'; Probability = 0.15; Close = $true; Growth = $aiMarketGrowth; Five = 25.0; Ten = 48.0; Reason = 'New per-agent controls, usage and gateway revenue, plus paid protection on existing workloads.' }
    [pscustomobject]@{ Id = 'C'; Probability = 0.15; Close = $false; Growth = $marketGrowth; Five = 13.5; Ten = 23.0; Reason = 'Falcon keeps selling new modules. Independent network distribution limits expansion.' }
    [pscustomobject]@{ Id = 'D'; Probability = 0.15; Close = $true; Growth = $marketGrowth; Five = 15.0; Ten = 22.0; Reason = 'Suite pricing slows new wins and erodes renewal revenue. Complex deployments remain.' }
    [pscustomobject]@{ Id = 'E'; Probability = 0.04; Close = $true; Growth = $marketGrowth; Five = 11.0; Ten = 17.0; Reason = 'Reliability shock causes churn at renewal, then a smaller business resumes growth.' }
    [pscustomobject]@{ Id = 'F'; Probability = 0.01; Close = $false; Growth = $null; Five = $null; Ten = $null; Reason = 'Recovery case.' }
)

$total = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs($total - 1) -gt 0.0000001) {
    throw "Probabilities must sum to 1. Found $total."
}

$table = @(
    '| ID | Period-5 revenue | Period-10 revenue | Worldwide security market, today to period 10 | Implied share, today to period 10 | What the figures rest on, with annual growth in periods 0-5 / 5-10 |'
    '|---|---:|---:|---|---|---|'
    foreach ($case in $outcomes) {
        if ($null -eq $case.Five) {
            '| F | n/a | n/a | n/a | n/a | Recovery case. |'
            continue
        }
        $opening = $crowdStrikeTTM
        if ($case.Close) { $opening += $zscalerTTM }
        $marketEnd = $gartnerMarket2026 * [math]::Pow(1 + $case.Growth, $periodTen)
        $firstGrowth = [math]::Pow($case.Five / $opening, 1.0 / $periodFive) - 1
        $laterGrowth = [math]::Pow($case.Ten / $case.Five, 1.0 / ($periodTen - $periodFive)) - 1
        '| {0} | ${1:N1}bn | ${2:N1}bn | ${3:N0}bn to ${4:N0}bn ({5:P1}) | {6:P2} to {7:P2} | {8} {9:P1} / {10:P1}. |' -f
            $case.Id, $case.Five, $case.Ten, $gartnerMarket2026, $marketEnd, $case.Growth,
            ($opening / $gartnerMarket2026), ($case.Ten / $marketEnd), $case.Reason, $firstGrowth, $laterGrowth
    }
)
$table
'Probability total: {0:N2}' -f $total
if ($WriteTable) {
    $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8
}
