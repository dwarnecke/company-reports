$ErrorActionPreference = 'Stop'

# Revenues and market denominators in USD millions. Scenario inputs are judgments.
$ttmRevenue = [decimal]29.308
$todayBroad = [decimal]82000
$todayQuantum = [decimal]1800
$gartner2026 = [decimal]869.9
$hyperionClassical2029 = [decimal]115930
$classical2036 = [decimal]195000
$bcgHighQuantum2030 = [decimal]5000
$qedQuantum2028 = [decimal]3000
$cases = @(
    @{ ID = 'A'; Probability = [decimal]0.20; P5 = [decimal]450; P10 = [decimal]3500; Broad = [decimal]225000; Quantum = [decimal]30000 },
    @{ ID = 'B'; Probability = [decimal]0.25; P5 = [decimal]220; P10 = [decimal]900; Broad = [decimal]225000; Quantum = [decimal]30000 },
    @{ ID = 'C'; Probability = [decimal]0.15; P5 = [decimal]100; P10 = [decimal]120; Broad = [decimal]225000; Quantum = [decimal]30000 },
    @{ ID = 'D'; Probability = [decimal]0.35; P5 = [decimal]120; P10 = [decimal]200; Broad = [decimal]200000; Quantum = [decimal]4000 }
)
$distressProbability = [decimal]0.05

function Get-AnnualizedGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $low = [decimal]0
    $high = [decimal]5
    for ($attempt = 0; $attempt -lt 50; $attempt++) {
        $factor = ($low + $high) / 2
        $compound = [decimal]1
        for ($year = 0; $year -lt $years; $year++) { $compound *= $factor }
        if ($compound -gt $target) { $high = $factor } else { $low = $factor }
    }
    return (($low + $high) / 2) - 1
}

if ([decimal]::Round((Get-AnnualizedGrowth 100 121 2), 6) -ne [decimal]0.10) { throw 'Growth arithmetic check failed' }
$totalProbability = $distressProbability
Write-Output 'Case | Years 1-5 CAGR | Years 1-10 CAGR | Years 6-10 CAGR | P10 broad share | P10 quantum share'
foreach ($case in $cases) {
    $totalProbability += $case.Probability
    Write-Output ('{0} | {1:P2} | {2:P2} | {3:P2} | {4:P3} | {5:P2}' -f $case.ID, (Get-AnnualizedGrowth $ttmRevenue $case.P5 5), (Get-AnnualizedGrowth $ttmRevenue $case.P10 10), (Get-AnnualizedGrowth $case.P5 $case.P10 5), ($case.P10 / $case.Broad), ($case.P10 / $case.Quantum))
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to one' }
Write-Output ('Probability total: {0:P0}' -f $totalProbability)
Write-Output ('Today broad, quantum and Gartner scope shares: {0:P3}, {1:P2}, {2:P2}' -f ($ttmRevenue / $todayBroad), ($ttmRevenue / $todayQuantum), ($ttmRevenue / $gartner2026))
Write-Output ('Market growth checks: classical 2029-2036 {0:P2}; utility quantum 2030-2036 vs BCG high {1:P2}; niche 2028-2036 vs QED-C {2:P2}' -f (Get-AnnualizedGrowth $hyperionClassical2029 $classical2036 7), (Get-AnnualizedGrowth $bcgHighQuantum2030 $cases[0].Quantum 6), (Get-AnnualizedGrowth $qedQuantum2028 $cases[3].Quantum 8))
