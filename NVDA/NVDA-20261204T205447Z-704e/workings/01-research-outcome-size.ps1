$ErrorActionPreference = 'Stop'
# Midpoint judgments. Market quantities are annual gross IT-load GW (new and refreshed).
# Multiplying GW by millions of USD per MW yields billions of USD.
$scenarios = @(
    @{ Id='A'; Probability='0.40'; P5New=35; P5Refresh=30; P5Share='0.56'; P5Price=18; P5Other=35; P10New=30; P10Refresh=75; P10Share='0.56'; P10Price=18; P10Other=42 },
    @{ Id='B'; Probability='0.30'; P5New=35; P5Refresh=30; P5Share='0.43'; P5Price=16; P5Other=33; P10New=30; P10Refresh=75; P10Share='0.34'; P10Price=15; P10Other=35 },
    @{ Id='C'; Probability='0.15'; P5New=20; P5Refresh=25; P5Share='0.52'; P5Price=15; P5Other=29; P10New=15; P10Refresh=45; P10Share='0.53'; P10Price=15; P10Other=33 },
    @{ Id='D'; Probability='0.10'; P5New=35; P5Refresh=30; P5Share='0.36'; P5Price=16; P5Other=26; P10New=30; P10Refresh=75; P10Share='0.25'; P10Price=15; P10Other=26 },
    @{ Id='E'; Probability='0.04'; P5New=25; P5Refresh=30; P5Share='0.26'; P5Price=16; P5Other=21; P10New=25; P10Refresh=70; P10Share='0.31'; P10Price=15; P10Other=28 }
)
$restructuringProbability = [decimal]0.01
$probability = $restructuringProbability
foreach ($s in $scenarios) {
    $probability += [decimal]$s.Probability
    $p5Market = [decimal]$s.P5New + $s.P5Refresh
    $p10Market = [decimal]$s.P10New + $s.P10Refresh
    $p5Units = $p5Market * [decimal]$s.P5Share
    $p10Units = $p10Market * [decimal]$s.P10Share
    $p5Sales = $p5Units * [decimal]$s.P5Price + $s.P5Other
    $p10Sales = $p10Units * [decimal]$s.P10Price + $s.P10Other
    "$($s.Id) | p=$($s.Probability) | P5 GW=$p5Units/$p5Market; USD B=$p5Sales | P10 GW=$p10Units/$p10Market; USD B=$p10Sales"
}
if ($probability -ne [decimal]1) { throw "Probabilities must sum to 1. Actual $probability." }
"Total probability, including restructuring: $probability"
