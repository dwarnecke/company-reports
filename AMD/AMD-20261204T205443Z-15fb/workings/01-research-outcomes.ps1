$ErrorActionPreference = 'Stop'

# Judgment inputs, USD billions for revenue and millions of nodes for volume.
$outcomes = @(
    [pscustomobject]@{ Id = 'A'; Probability = '0.25'; Data5 = 111; ClientGaming5 = 27; Embedded5 = 7; Data10 = 185; ClientGaming10 = 36; Embedded10 = 9; Attach5 = '8'; Attach10 = '11'; Market10 = '36' },
    [pscustomobject]@{ Id = 'B'; Probability = '0.35'; Data5 = 66; ClientGaming5 = 21; Embedded5 = 6; Data10 = 105; ClientGaming10 = 28; Embedded10 = 7; Attach5 = '6'; Attach10 = '8'; Market10 = '31' },
    [pscustomobject]@{ Id = 'C'; Probability = '0.15'; Data5 = 37; ClientGaming5 = 19; Embedded5 = 5; Data10 = 55; ClientGaming10 = 26; Embedded10 = 7; Attach5 = '5'; Attach10 = '6.5'; Market10 = '28' },
    [pscustomobject]@{ Id = 'D'; Probability = '0.08'; Data5 = 50; ClientGaming5 = 13; Embedded5 = 4; Data10 = 75; ClientGaming10 = 13; Embedded10 = 5; Attach5 = '4'; Attach10 = '5'; Market10 = '28' },
    [pscustomobject]@{ Id = 'E'; Probability = '0.04'; Data5 = 18; ClientGaming5 = 13; Embedded5 = 3; Data10 = 32; ClientGaming10 = 16; Embedded10 = 5; Attach5 = '2'; Attach10 = '3.2'; Market10 = '28' },
    [pscustomobject]@{ Id = 'F'; Probability = '0.03' },
    [pscustomobject]@{ Id = 'G'; Probability = '0.10'; Data5 = 35; ClientGaming5 = 19; Embedded5 = 5; Data10 = 52; ClientGaming10 = 25; Embedded10 = 6; Attach5 = '4.5'; Attach10 = '6'; Market10 = '27' }
)

$totalProbability = [decimal]0
Write-Output '| ID | Probability | P5 revenue $bn | P10 revenue $bn | P10 node market m | P10 AMD attached m | P10 unit share | P5 AMD content per attached node | P10 AMD content per attached node |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.Probability
    $totalProbability += $probability
    if ($outcome.Id -eq 'F') {
        Write-Output ("| {0} | {1:F2} | n/a | n/a | n/a | n/a | n/a | n/a | n/a |" -f $outcome.Id, $probability)
        continue
    }
    $period5 = [decimal]$outcome.Data5 + [decimal]$outcome.ClientGaming5 + [decimal]$outcome.Embedded5
    $period10 = [decimal]$outcome.Data10 + [decimal]$outcome.ClientGaming10 + [decimal]$outcome.Embedded10
    $unitShare = [decimal]$outcome.Attach10 / [decimal]$outcome.Market10
    $content5 = [decimal]1000 * [decimal]$outcome.Data5 / [decimal]$outcome.Attach5
    $content10 = [decimal]1000 * [decimal]$outcome.Data10 / [decimal]$outcome.Attach10
    Write-Output ("| {0} | {1:F2} | {2:N0} | {3:N0} | {4:N0} | {5:0.0} | {6:P1} | {7:N0} | {8:N0} |" -f $outcome.Id, $probability, $period5, $period10, $outcome.Market10, $outcome.Attach10, $unitShare, $content5, $content10)
}
if ($totalProbability -ne 1) { throw 'Outcome probabilities do not sum to one' }
Write-Output ("Probability total: {0:F2}" -f $totalProbability)
