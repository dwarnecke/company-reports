$MarketGamers2029Billion = [decimal]'4.07'
$AnnualAudienceGrowth = [decimal]'0.02'
$YearsAfter2029 = 7
$AdditionalOfflineOnlyPlayers = [decimal]'0.20'

# Components in USD billions: games, social VAS, ads, FinTech and business services, other.
# Audience is distinct annual players in billions. Values are conditional research judgments.
$Paths = [ordered]@{
    A = @{ Probability = [decimal]'0.50'; Year5 = @(66,25,39,55,2); Year10 = @(84,32,59,79,3); Gamers = [decimal]'0.90' }
    B = @{ Probability = [decimal]'0.20'; Year5 = @(70,25,43,68,2); Year10 = @(96,34,71,125,4); Gamers = [decimal]'1.05' }
    C = @{ Probability = [decimal]'0.15'; Year5 = @(59,21,27,46,2); Year10 = @(70,19,29,58,2); Gamers = [decimal]'0.70' }
    D = @{ Probability = [decimal]'0.10'; Year5 = @(53,24,37,52,2); Year10 = @(68,30,55,72,3); Gamers = [decimal]'0.72' }
    E = @{ Probability = [decimal]'0.04'; Year5 = @(37,9,12,24,1); Year10 = @(46,12,18,30,1); Gamers = [decimal]'0.40' }
    F = @{ Probability = [decimal]'0.01' }
}
function Get-DecimalSum($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

if ((Get-DecimalSum @([decimal]'0.2', [decimal]'0.8')) -ne [decimal]1) { throw 'Sum check failed' }
$probabilityTotal = Get-DecimalSum ($Paths.Values | ForEach-Object { $_.Probability })
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must total one' }
$marketGamers = $MarketGamers2029Billion
for ($year = 0; $year -lt $YearsAfter2029; $year++) {
    $marketGamers *= [decimal]1 + $AnnualAudienceGrowth
}
$marketGamers += $AdditionalOfflineOnlyPlayers
"2036 market, billion annual players: $('{0:N3}' -f $marketGamers)"
"Probability total: $probabilityTotal"
'ID | Probability | Period 5 USD bn | Period 10 USD bn | Share of annual players'
foreach ($id in $Paths.Keys) {
    $path = $Paths[$id]
    if ($null -eq $path.Year5) {
        "$id | $($path.Probability) | n/a | n/a | n/a"
        continue
    }
    '{0} | {1} | {2} | {3} | {4:P1}' -f $id, $path.Probability, (Get-DecimalSum $path.Year5), (Get-DecimalSum $path.Year10), ($path.Gamers / $marketGamers)
}

# China advertising includes retail media, broadcast, print and outdoor.
$ChinaAd2026CnyBillion = [decimal]1640
$YuanPerUsd = [decimal]'6.7050'
$AdAnnualGrowth = [decimal]'0.04'
$AdYears = 10
$DomesticShareOfTencentAds = [decimal]'0.95'
$AdMarket = $ChinaAd2026CnyBillion / $YuanPerUsd
for ($year = 0; $year -lt $AdYears; $year++) {
    $AdMarket *= [decimal]1 + $AdAnnualGrowth
}
"2036 China ad market in USD bn: $('{0:N2}' -f $AdMarket)"
foreach ($id in $Paths.Keys) {
    $path = $Paths[$id]
    if ($null -eq $path.Year10) { continue }
    '{0} | China ad share {1:P1}' -f $id, ([decimal]$path.Year10[2] * $DomesticShareOfTencentAds / $AdMarket)
}
