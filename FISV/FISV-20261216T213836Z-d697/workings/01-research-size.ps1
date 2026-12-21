# USD billions for revenue, USD trillions for commerce spending and processed volume.
$trailingRevenue = [decimal]20.799
$fy23 = [decimal]19.093
$fy24 = [decimal]20.456
$fy25 = [decimal]21.193
$commerce2025 = [decimal]7.6 + [decimal]28.5
$commerce2030 = [decimal]11 + [decimal]33.7
$futureCommerceGrowth = [decimal]0.045
$platformVolume2025 = [decimal]4.6
# Elements are Merchant, Financial and Corporate/Other. Periods end December 16.
$outcomes = @(
    @{ ID='A'; P=[decimal]0.45; P5=@(14.0,11.4,1.1); P10=@(18.2,13.7,1.1); V10=[decimal]7.0 }
    @{ ID='B'; P=[decimal]0.20; P5=@(17.8,12.1,1.1); P10=@(28.5,16.4,1.1); V10=[decimal]9.5 }
    @{ ID='C'; P=[decimal]0.20; P5=@(10.7,10.2,1.1); P10=@(11.8,11.1,1.1); V10=[decimal]4.8 }
    @{ ID='D'; P=[decimal]0.08; P5=@(14.0,7.9,1.1); P10=@(17.8,8.1,1.1); V10=[decimal]6.8 }
    @{ ID='E'; P=[decimal]0.05; P5=@(12.7,9.2,1.1); P10=@(14.4,9.5,1.1); V10=[decimal]5.7 }
)
$restructuringProbability = [decimal]0.02
function ConvertTo-Factor([decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    for ($year = 0; $year -lt $years; $year++) { $factor *= 1 + $rate }
    $factor
}
function Get-GrowthRate([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$low = -1
    [decimal]$high = 2
    for ($step = 0; $step -lt 50; $step++) {
        $midpoint = ($low + $high) / 2
        if ($start * (ConvertTo-Factor $midpoint $years) -lt $end) {
            $low = $midpoint
        } else {
            $high = $midpoint
        }
    }
    ($low + $high) / 2
}
function Get-Total($amounts) {
    [decimal]$sum = 0
    foreach ($amount in $amounts) { $sum += [decimal]$amount }
    $sum
}
if ((ConvertTo-Factor 0.1 2) -ne [decimal]1.21 -or
    [decimal]::Round((Get-GrowthRate 100 121 2), 10) -ne [decimal]0.1) {
    throw 'Known calculation failed'
}
$probability = $restructuringProbability
foreach ($outcome in $outcomes) { $probability += $outcome.P }
if ($probability -ne 1) { throw 'Probabilities must sum to 1' }
$market10 = $commerce2030 * (ConvertTo-Factor $futureCommerceGrowth 6)
$market26 = $commerce2025 * (ConvertTo-Factor (Get-GrowthRate $commerce2025 $commerce2030 5) 1)
"Industry volume 2025, 2026 proxy, 2036: $commerce2025, $([decimal]::Round($market26,1)), $([decimal]::Round($market10,1))"
"Matched share 2025: $('{0:P1}' -f ($platformVolume2025 / $commerce2025))"
"GAAP growth FY24, FY25; FY23 to FY25 CAGR: $('{0:P1}' -f ($fy24/$fy23-1)), $('{0:P1}' -f ($fy25/$fy24-1)), $('{0:P1}' -f (Get-GrowthRate $fy23 $fy25 2))"
'ID | P5 | P10 | Initial to P5 CAGR | Initial to P10 CAGR | P5 to P10 CAGR | P10 share | P10 Merchant bps of volume'
foreach ($o in $outcomes) {
    $r5 = Get-Total $o.P5
    $r10 = Get-Total $o.P10
    "$($o.ID) | $r5 | $r10 | $('{0:P1}' -f (Get-GrowthRate $trailingRevenue $r5 5)) | $('{0:P1}' -f (Get-GrowthRate $trailingRevenue $r10 10)) | $('{0:P1}' -f (Get-GrowthRate $r5 $r10 5)) | $('{0:P1}' -f ($o.V10 / $market10)) | $([decimal]::Round([decimal]$o.P10[0] / ($o.V10 * 1000) * 10000,1))"
}

