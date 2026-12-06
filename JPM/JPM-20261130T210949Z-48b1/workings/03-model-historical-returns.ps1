$ErrorActionPreference = 'Stop'

# USD billions. JPM 2024 and 2025 10-K, consolidated results and sources of funds.
$balances = @{
    2023 = @{ Senior=[decimal]191.202; Sub=[decimal]19.708; Cp=[decimal]14.737; Common=[decimal]300.474; Preferred=[decimal]27.404 }
    2024 = @{ Senior=[decimal]203.639; Sub=[decimal]16.060; Cp=[decimal]14.932; Common=[decimal]324.708; Preferred=[decimal]20.050 }
    2025 = @{ Senior=[decimal]210.571; Sub=[decimal]20.101; Cp=[decimal]12.111; Common=[decimal]342.393; Preferred=[decimal]20.045 }
}
$pretax = @{ 2024=[decimal]75.081; 2025=[decimal]72.595 }
$tax = @{ 2024=[decimal]16.610; 2025=[decimal]15.547 }
$pretaxNormalization = @{ 2024=[decimal](-6.900); 2025=[decimal]2.200 }
$revenueNormalization = @{ 2024=[decimal](-7.900); 2025=[decimal]0 }
$netRevenue = @{ 2024=[decimal]177.556; 2025=[decimal]182.447 }
$financingYieldProxy = [decimal]0.049
$q3GaapRevenue = [decimal]50.172
$q3Pretax = [decimal]20.134
$q3SecuritiesLoss = [decimal]0.658
$q3FinancingDebt = [decimal]246.679

$factor = [decimal]1
for ($i=0; $i -lt 2; $i++) { $factor *= [decimal]1.10 }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Known calculation failed.' }

foreach ($year in 2024,2025) {
    $prior = $balances[$year - 1]
    $current = $balances[$year]
    $avgDebt = ($prior.Senior + $prior.Sub + $prior.Cp + $current.Senior + $current.Sub + $current.Cp) / [decimal]2
    $avgEquity = ($prior.Common + $prior.Preferred + $current.Common + $current.Preferred) / [decimal]2
    $averageCapital = $avgDebt + $avgEquity
    $financeInterest = $avgDebt * $financingYieldProxy
    $reportedTaxRate = $tax[$year] / $pretax[$year]
    $nopat = ($pretax[$year] + $financeInterest) * ([decimal]1 - $reportedTaxRate)
    $margin = ($pretax[$year] + $financeInterest) / ($netRevenue[$year] + $financeInterest)
    $adjustedMargin = ($pretax[$year] + $pretaxNormalization[$year] + $financeInterest) /
        ($netRevenue[$year] + $revenueNormalization[$year] + $financeInterest)
    '{0}: average finance debt {1:F3} | average equity incl. preferred {2:F3} | capital {3:F3} | financing interest {4:F3} | NOPAT {5:F3} | ROIC proxy {6:P2} | pre-financing operating margin {7:P2} | margin adjusted for specified item {8:P2}' -f $year,$avgDebt,$avgEquity,$averageCapital,$financeInterest,$nopat,($nopat/$averageCapital),$margin,$adjustedMargin
}

$quarterlyFinancingInterest = $q3FinancingDebt * $financingYieldProxy / [decimal]4
$q3AdjustedMargin = ($q3Pretax + $q3SecuritiesLoss + $quarterlyFinancingInterest) /
    ($q3GaapRevenue + $q3SecuritiesLoss + $quarterlyFinancingInterest)
'3Q26 pre-financing operating margin excluding securities loss {0:P2}' -f $q3AdjustedMargin
