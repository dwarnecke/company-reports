$ErrorActionPreference = 'Stop'

# Normalized annual revenue in USD billions, near the date of valuation.
# Four analytical blocks, with GOJO included once; these are not filed segments.
$base = [ordered]@{
    USRetail = [decimal]'5.00'
    LegacyProfessional = [decimal]'0.65'
    LegacyInternational = [decimal]'1.05'
    GOJO = [decimal]'0.80'
}
$scenarios = @(
    @{ ID = 'A'; Probability = '0.50'; Early = @('0.022','0.035','0.030','0.045'); Late = @('0.022','0.035','0.030','0.045'); Reach = '0.90' },
    @{ ID = 'B'; Probability = '0.20'; Early = @('0.032','0.070','0.035','0.075'); Late = @('0.032','0.070','0.035','0.075'); Reach = '0.92' },
    @{ ID = 'C'; Probability = '0.20'; Early = @('-0.008','0.035','0.028','0.045'); Late = @('0.011','0.035','0.028','0.045'); Reach = '0.77' },
    @{ ID = 'D'; Probability = '0.05'; Early = @('0.022','0.015','0.030','-0.050'); Late = @('0.022','0.015','0.030','0.015'); Reach = '0.89' },
    @{ ID = 'E'; Probability = '0.04'; Early = @('-0.014','0.005','0.015','-0.060'); Late = @('0.007','0.020','0.020','0.010'); Reach = '0.72' },
    @{ ID = 'F'; Probability = '0.01' }
)
$households2045 = [decimal]'147.9'
$newHouseholds2035To2045 = [decimal]'5.1'

function Get-CompoundedValue([decimal]$Start, [decimal]$Rate, [int]$Years) {
    $value = $Start
    for ($year = 1; $year -le $Years; $year++) {
        $value *= [decimal]1 + $Rate
    }
    $value
}

if ((Get-CompoundedValue 100 ([decimal]'0.10') 2) -ne [decimal]121) {
    throw 'Compounding check failed.'
}

$households2036 = $households2045 - $newHouseholds2035To2045 + $newHouseholds2035To2045 / [decimal]10
$totalProbability = [decimal]0
"Period 10 US households, millions: $households2036"
'ID | Probability | P5 total ($bn) | P10 total ($bn) | P10 US retail ($bn) | P10 US households buying CLX (millions)'
foreach ($scenario in $scenarios) {
    $totalProbability += [decimal]$scenario.Probability
    if ($null -eq $scenario.Early) {
        "$($scenario.ID) | $($scenario.Probability) | n/a | n/a | n/a | n/a"
        continue
    }
    $period5 = [decimal]0
    $period10 = [decimal]0
    $retail10 = [decimal]0
    $block = 0
    foreach ($business in $base.Keys) {
        $sales5 = Get-CompoundedValue $base[$business] ([decimal]$scenario.Early[$block]) 5
        $sales10 = Get-CompoundedValue $sales5 ([decimal]$scenario.Late[$block]) 5
        $period5 += $sales5
        $period10 += $sales10
        if ($business -eq 'USRetail') {
            $retail10 = $sales10
        }
        $block++
    }
    $reached = $households2036 * [decimal]$scenario.Reach
    '{0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F1}' -f $scenario.ID, $scenario.Probability, $period5, $period10, $retail10, $reached
}
if ($totalProbability -ne [decimal]1) {
    throw "Outcome probability sum is $totalProbability."
}
"Total probability: $totalProbability"
