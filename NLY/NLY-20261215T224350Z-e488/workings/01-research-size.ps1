$ErrorActionPreference = 'Stop'
# USD billions except share counts. Balances are average earning balances, face-value equivalents.
$ttmRevenue = [decimal]7.861679
$fy23Revenue = [decimal]4.095738
$fy25Revenue = [decimal]6.538797
$marketNow = [decimal]15127.4
$annualMarketGrowth = [decimal]0.03
$principalNow = [decimal]90.599849 + [decimal]0.203901 + [decimal]49.969405
$servicingFee = [decimal]0.0025
$cases = @(
    @{ ID='A'; P5Assets=[decimal]155; P10Assets=[decimal]185; Yield=[decimal]0.0525; P5MSR=[decimal]340; P10MSR=[decimal]455; Probability=[decimal]0.60 }
    @{ ID='B'; P5Assets=[decimal]170; P10Assets=[decimal]235; Yield=[decimal]0.0550; P5MSR=[decimal]460; P10MSR=[decimal]650; Probability=[decimal]0.20 }
    @{ ID='C'; P5Assets=[decimal]100; P10Assets=[decimal]122; Yield=[decimal]0.0520; P5MSR=[decimal]160; P10MSR=[decimal]220; Probability=[decimal]0.10 }
    @{ ID='E'; P5Assets=[decimal]130; P10Assets=[decimal]160; Yield=[decimal]0.0550; P5MSR=[decimal]290; P10MSR=[decimal]350; Probability=[decimal]0.05 }
)
$defaultProbability = [decimal]0.05

function Get-CompoundFactor([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $factor *= 1 + $Rate }
    $factor
}
function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $low = [decimal]-0.99
    $high = [decimal]2
    while (($high - $low) -gt [decimal]0.000000001) {
        $guess = ($low + $high) / 2
        if ((Get-CompoundFactor $guess $Years) * $Start -lt $End) { $low = $guess }
        else { $high = $guess }
    }
    ($low + $high) / 2
}
if ((Get-CompoundFactor 0.1 2) -ne [decimal]1.21 -or [decimal]::Round((Get-AnnualGrowth 100 121 2), 6) -ne [decimal]0.1) { throw 'Growth check failed' }
$market10 = $marketNow * (Get-CompoundFactor $annualMarketGrowth 10)
$totalProbability = $defaultProbability
"Addressable mortgage principal: $marketNow now; $market10 in period 10"
"Holding share today: {0:P2}" -f ($principalNow / $marketNow)
"FY23-FY25 revenue CAGR: {0:P1}. FY25-to-TTM change: {1:P1}" -f (Get-AnnualGrowth $fy23Revenue $fy25Revenue 2), ($ttmRevenue / $fy25Revenue - 1)
foreach ($case in $cases) {
    $p5 = $case.P5Assets * $case.Yield + $case.P5MSR * $servicingFee
    $p10 = $case.P10Assets * $case.Yield + $case.P10MSR * $servicingFee
    $totalProbability += $case.Probability
    '{0}: Revenue P5 ${1:N3}bn / P10 ${2:N3}bn. CAGRs {3:P1} / {4:P1}. P10 holding share {5:P2}.' -f $case.ID, $p5, $p10, (Get-AnnualGrowth $ttmRevenue $p5 5), (Get-AnnualGrowth $ttmRevenue $p10 10), ($case.P10Assets / $market10)
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to 1' }
