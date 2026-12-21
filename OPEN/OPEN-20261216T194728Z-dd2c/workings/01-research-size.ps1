$recentPeakHomes = 6.12d
$recentPeakPrice = 357100d
$currentHomes = 3.955d
$currentPrice = 409400d
$crisisPeakHomes = 7.076d
$crisisPeakPrice = 219600d
$crisisVolumeLow = 4.110d
$crisisVolumeLowPrice = 198100d
$crisisValueLowHomes = 4.260d
$crisisValueLowPrice = 166100d
$recentInvestmentPeak = 905.396d
$recentInvestmentLow = 763.429d
$crisisInvestmentPeak = 1092.987d
$crisisInvestmentLow = 472.150d
$recentCommissionPeak = 233.629d
$recentCommissionLow = 170.024d
$crisisCommissionPeak = 185.231d
$crisisCommissionLow = 89.092d
$period10Homes = 4.8d
$period10Price = 500000d
$sellerSideFee = 0.025d
$revenueTtm = 3361d
$unitsTtm = 8966d
$history = [ordered]@{'2019 to TTM (7 years approx.)'=@(4740.6d,7); '2021 to TTM (5 years approx.)'=@(8021d,5); '2022 to TTM (4 years approx.)'=@(15567d,4); '2023 to TTM (3 years approx.)'=@(6946d,3)}
$cases = @(
    @{ Id='A'; Probability=0.40d; Homes5=15500d; Homes10=20000d; Services5=200d; Services10=200d; FeeSide10=0d },
    @{ Id='B'; Probability=0.15d; Homes5=27000d; Homes10=41000d; Services5=400d; Services10=550d; FeeSide10=46000d },
    @{ Id='C'; Probability=0.15d; Homes5=4500d; Homes10=5000d; Services5=200d; Services10=250d; FeeSide10=0d },
    @{ Id='D'; Probability=0.20d; Homes5=0d; Homes10=0d; Services5=250d; Services10=450d; FeeSide10=45000d },
    @{ Id='E'; Probability=0.10d }
)
$averageResalePrice5 = 400000d
$averageResalePrice10 = 450000d
$period7Progress = 2d / 5d

function Get-Growth([decimal]$From, [decimal]$To, [int]$Years) {
    $low = 0d
    $high = 5d
    for ($iteration = 0; $iteration -lt 68; $iteration++) {
        $mid = ($low + $high) / 2d
        $power = 1d
        for ($year = 0; $year -lt $Years; $year++) {
            $power *= $mid
        }
        if ($power -lt $To / $From) { $low = $mid } else { $high = $mid }
    }
    return (($low + $high) / 2d - 1d)
}

$knownGrowth = Get-Growth 100d 121d 2
if ([decimal]::Round($knownGrowth, 8) -ne 0.1d) { throw 'Known CAGR calculation failed.' }
'Known calculation: 100 to 121 over two years = 10% per year.'
$probabilities = 0d
foreach ($case in $cases) { $probabilities += $case.Probability }
if ($probabilities -ne 1d) { throw "Probabilities sum to $probabilities" }
"Probabilities sum to $probabilities."

$marketToday = $currentHomes * $currentPrice
$market10 = $period10Homes * $period10Price
$recentPeakValue = $recentPeakHomes * $recentPeakPrice
$crisisPeakValue = $crisisPeakHomes * $crisisPeakPrice
$crisisLowValue = $crisisValueLowHomes * $crisisValueLowPrice
$recentFactor = $marketToday / $recentPeakValue
$crisisFactor = $crisisLowValue / $crisisPeakValue
$recentStress = [Math]::Min([decimal]$recentFactor, [decimal]($recentCommissionLow / $recentCommissionPeak))
$crisisStress = [Math]::Min([decimal]$crisisFactor, [decimal]($crisisCommissionLow / $crisisCommissionPeak))
'Current and period-10 proxy market values, USD million: {0:N0} and {1:N0}' -f $marketToday, $market10
'Fee market proxy, USD million: {0:N0} and {1:N0}' -f ($marketToday * $sellerSideFee), ($market10 * $sellerSideFee)
'Current national principal unit share: {0:P3}' -f ($unitsTtm / ($currentHomes * 1000000d))
'Current blended revenue / housing value: {0:P3}' -f ($revenueTtm / $marketToday)
'Recent broad transaction value proxy: {0:N0} to {1:N0}, change {2:P1}; volume change {3:P1}; price change {4:P1}; real investment change {5:P1}' -f $recentPeakValue, $marketToday, ($recentFactor - 1d), ($currentHomes / $recentPeakHomes - 1d), ($currentPrice / $recentPeakPrice - 1d), ($recentInvestmentLow / $recentInvestmentPeak - 1d)
'GFC transaction value proxy: {0:N0} to {1:N0}, change {2:P1}; peak-to-low volume change {3:P1}; peak-to-low price change {4:P1}; real investment change {5:P1}' -f $crisisPeakValue, $crisisLowValue, ($crisisFactor - 1d), ($crisisVolumeLow / $crisisPeakHomes - 1d), ($crisisValueLowPrice / 221900d - 1d), ($crisisInvestmentLow / $crisisInvestmentPeak - 1d)
'2008 transaction value proxy: {0:N0}' -f ($crisisVolumeLow * $crisisVolumeLowPrice)
'Peak-to-trough stress changes: {0:P1} and {1:P1}' -f ($recentStress - 1d), ($crisisStress - 1d)
foreach ($period in $history.Keys) {
    '{0}: {1:P1}' -f $period, (Get-Growth $history[$period][0] $revenueTtm $history[$period][1])
}
'ID | P5 | P10 | CAGR to P5 | CAGR to P10 | P5-P10 CAGR | P10 principal unit share | P10 fee-side share | P7 recent / GFC trough'
foreach ($case in $cases) {
    if ($case.Id -eq 'E') { continue }
    $revenue5 = $case.Homes5 * $averageResalePrice5 / 1000000d + $case.Services5
    $revenue10 = $case.Homes10 * $averageResalePrice10 / 1000000d + $case.Services10
    $period7Normal = $revenue5 + ($revenue10 - $revenue5) * $period7Progress
    '{0} | {1:N0} | {2:N0} | {3:P1} | {4:P1} | {5:P1} | {6:P2} | {7:P2} | {8:N0} / {9:N0}' -f $case.Id, $revenue5, $revenue10, (Get-Growth $revenueTtm $revenue5 5), (Get-Growth $revenueTtm $revenue10 10), (Get-Growth $revenue5 $revenue10 5), ($case.Homes10 / ($period10Homes * 1000000d)), ($case.FeeSide10 / ($period10Homes * 1000000d)), ($period7Normal * $recentStress), ($period7Normal * $crisisStress)
}
