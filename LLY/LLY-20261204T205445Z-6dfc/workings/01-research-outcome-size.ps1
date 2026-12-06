$ErrorActionPreference = 'Stop'
# Users are annual-equivalent millions, prices are USD thousands per annual equivalent.
# Revenue outputs are USD billions. Market counts include people using older ways of meeting the need.
$overweightAdultsMillions = [decimal]3250
$additionalLeanDiabetesMillions = [decimal]150
$traditionalCareOnlyMillions = [decimal]400
$allSupplierIncretinPatients10 = @{
    A = [decimal]75
    B = [decimal]110
    C = [decimal]85
    D = [decimal]95
    E = [decimal]35
}
$cases = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.45; Users5=[decimal]30; Price5=[decimal]3.2; Other5=[decimal]29; Users10=[decimal]30; Price10=[decimal]2.9; Other10=[decimal]33; IncrementalLegacyUsers10=[decimal]4 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.20; Users5=[decimal]40; Price5=[decimal]3; Other5=[decimal]30; Users10=[decimal]50; Price10=[decimal]2.8; Other10=[decimal]34; IncrementalLegacyUsers10=[decimal]4 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.25; Users5=[decimal]26; Price5=[decimal]2.75; Other5=[decimal]28.5; Users10=[decimal]23; Price10=[decimal]1.9; Other10=[decimal]32; IncrementalLegacyUsers10=[decimal]5 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.07; Users5=[decimal]23; Price5=[decimal]2.65; Other5=[decimal]29; Users10=[decimal]15; Price10=[decimal]1.8; Other10=[decimal]33; IncrementalLegacyUsers10=[decimal]6 }
    [pscustomobject]@{ ID='E'; Probability=[decimal]0.03; Users5=[decimal]15; Price5=[decimal]2.7; Other5=[decimal]29.5; Users10=[decimal]9; Price10=[decimal]2.4; Other10=[decimal]29; IncrementalLegacyUsers10=[decimal]6 }
)

if (([decimal]2 * [decimal]3 + [decimal]4) -ne [decimal]10) {
    throw 'Decimal unit-to-revenue check failed.'
}
Write-Output 'Check: 2 million users at $3,000 plus $4 billion is $10 billion.'
$broadNeedSize = $overweightAdultsMillions + $additionalLeanDiabetesMillions
$probabilityTotal = [decimal]0
$cases | ForEach-Object {
    $probabilityTotal += $_.Probability
    $activeMarketSize = $traditionalCareOnlyMillions + $allSupplierIncretinPatients10[$_.ID]
    $lillyUsers = $_.Users10 + $_.IncrementalLegacyUsers10
    [pscustomobject][ordered]@{
        ID = $_.ID
        Probability = $_.Probability
        Period5RevenueBillions = $_.Users5 * $_.Price5 + $_.Other5
        Period10RevenueBillions = $_.Users10 * $_.Price10 + $_.Other10
        ActiveMarketMillions = $activeMarketSize
        ActiveMarketSharePercent = [decimal]::Round(100 * $lillyUsers / $activeMarketSize, 2)
        BroadNeedSharePercent = [decimal]::Round(100 * $lillyUsers / $broadNeedSize, 2)
    }
} | Format-Table -AutoSize
if ($probabilityTotal -ne [decimal]1) { throw 'Scenario probabilities must sum to one.' }
Write-Output "Probability total: $probabilityTotal"
