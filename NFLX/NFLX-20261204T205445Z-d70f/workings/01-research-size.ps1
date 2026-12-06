$ErrorActionPreference = 'Stop'
# Average annual paid accounts, millions. Net subscription yield in USD per account per year.
# Other revenue in USD billions includes ads, partner fees and ancillary revenue.
$cases = @(
    @{ ID='A'; Accounts5=420d; Yield5=145d; Other5=7d; Accounts10=500d; Yield10=163d; Other10=11d },
    @{ ID='B'; Accounts5=465d; Yield5=150d; Other5=15d; Accounts10=600d; Yield10=180d; Other10=29d },
    @{ ID='C'; Accounts5=345d; Yield5=135d; Other5=5d; Accounts10=325d; Yield10=145d; Other10=6d },
    @{ ID='D'; Accounts5=385d; Yield5=140d; Other5=4d; Accounts10=420d; Yield10=152d; Other10=5d }
)
$probabilities = [ordered]@{ A=0.50d; B=0.25d; C=0.20d; D=0.04d; E=0.01d }
# Market in millions of paid service subscriptions. 2025 Omdia source, 2036 author judgments.
$online2025 = 2240d
$payTV2025 = 1030d
$omdiaOnlineGrowth2026 = 0.056d
$onlineAnnualGrowthAfter2026 = 0.037d
$payTVAnnualDeclineAfter2025 = 0.035d
$online2036 = 3400d
$payTV2036 = 700d
$market2036 = $online2036 + $payTV2036

$probabilitySum = 0d
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ($probabilitySum -ne 1d) { throw 'Probabilities must sum to one exactly' }
if ((25d * 40d / 1000d + 2d) -ne 3d) { throw 'Revenue unit conversion failed' }
Write-Output ('Probability sum: {0:F2}' -f $probabilitySum)
Write-Output ('Paid subscription market, 2025 and 2036, millions: {0:N0} and {1:N0}' -f ($online2025+$payTV2025),$market2036)
$online2026 = $online2025 * (1d + $omdiaOnlineGrowth2026)
$onlineEstimate = $online2026
for ($year = 2027; $year -le 2036; $year++) { $onlineEstimate *= (1d + $onlineAnnualGrowthAfter2026) }
$payTVEstimate = $payTV2025
for ($year = 2026; $year -le 2036; $year++) { $payTVEstimate *= (1d - $payTVAnnualDeclineAfter2025) }
Write-Output ('2026 online at Omdia growth: {0:N3}m; unrounded 2036 online and pay TV: {1:N3}m and {2:N3}m' -f $online2026,$onlineEstimate,$payTVEstimate)
foreach ($case in $cases) {
    $sub5 = $case.Accounts5 * $case.Yield5 / 1000d
    $sub10 = $case.Accounts10 * $case.Yield10 / 1000d
    $share = $case.Accounts10 / $market2036
    Write-Output ('{0}: probability {1:F2}; subscription revenue P5/P10 ${2:F3}bn / ${3:F3}bn; total revenue ${4:F3}bn / ${5:F3}bn; P10 paid subscription share {6:P2}' -f $case.ID,$probabilities[$case.ID],$sub5,$sub10,($sub5+$case.Other5),($sub10+$case.Other10),$share)
}
