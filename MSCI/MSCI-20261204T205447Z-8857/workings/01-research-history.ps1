$ErrorActionPreference = 'Stop'

# USD millions except where indicated. Filing and source references are in the research tables.
$fy21Revenue = [decimal]2043.544
$fy25Revenue = [decimal]3134.459
$fy21AssetFees = [decimal]553.991
$fy25AssetFees = [decimal]770.670
$fy21AdjustedEbitda = [decimal]1196.790
$fy25AdjustedEbitda = [decimal]1906.452
$fy23Revenue = [decimal]2528.920
$fy23Ebit = [decimal]1384.609
$fy25Ebit = [decimal]1713.567
$fy25Buybacks = [decimal]2418.512
$fy25CashDividends = [decimal]556.521
$fy25OperatingCash = [decimal]1588.446
$fy25Capex = [decimal]129.861
$fy2025Diluted = [decimal]76.636
$fy2023Diluted = [decimal]79.843
$q3Buybacks = [decimal]981061
$combinedBuybacks = [decimal]1116460

$marketCycles = @(
    @{ Name='2022'; IndustryPeak=[decimal]10.27; IndustryTrough=[decimal]8.35; MsciPeak=[decimal]1451.6; MsciTrough=[decimal]1081.2 },
    @{ Name='2020'; IndustryPeak=[decimal]6.37; IndustryTrough=[decimal]5.37; MsciPeak=[decimal]934.4; MsciTrough=[decimal]709.5 }
)
$legacyYears = @(
    @{ Year=2007; Revenue=[decimal]369.886; Ebit=[decimal]129.959 },
    @{ Year=2008; Revenue=[decimal]430.961; Ebit=[decimal]135.790 },
    @{ Year=2009; Revenue=[decimal]442.948; Ebit=[decimal]150.992 }
)
$legacyLinkedAum = [decimal[]](191.7,119.0)
$legacyGain = [decimal]143.029
$fy23NetIncome = [decimal]1148.592
$ttmNetIncome = [decimal]1383.705
$taxBenefit = [decimal]88
$benchmarkAum = [decimal]22.8
$marketProxy = [decimal]70
$selectedDealPrice = [decimal]913
$selectedDealAnnualRevenue = [decimal]90
$selectedDealMargin = [decimal]0.15

if (([decimal]75 / [decimal]100) -ne [decimal]0.75) { throw 'Arithmetic check failed.' }
foreach ($cycle in $marketCycles) {
    '{0} market drawdown {1:P1}; linked MSCI AUM drawdown {2:P1}' -f $cycle.Name,(1 - $cycle.IndustryTrough / $cycle.IndustryPeak),(1 - $cycle.MsciTrough / $cycle.MsciPeak)
}
$sumLegacyMargin = [decimal]0
foreach ($item in $legacyYears) {
    $margin = $item.Ebit / $item.Revenue
    $sumLegacyMargin += $margin
    '{0} operating margin {1:P1}' -f $item.Year,$margin
}
'GFC average operating margin {0:P1}; linked AUM decline {1:P1}' -f ($sumLegacyMargin / $legacyYears.Count),(1 - $legacyLinkedAum[1]/$legacyLinkedAum[0])
'2022 annual cycle mean including FY23 recovery {0:P1}; 2020 peak-to-trough two-quarter mean {1:P1}' -f (([decimal]0.525 + [decimal]0.537 + $fy23Ebit/$fy23Revenue)/3),(([decimal]0.490 + [decimal]0.499)/2)
'2021 to 2025 ex-asset-fees levels and factor: {0:F3} to {1:F3}, {2:F3}x; adjusted EBITDA factor {3:F3}x, FY25 margin {4:P1}' -f ($fy21Revenue-$fy21AssetFees),($fy25Revenue-$fy25AssetFees),(($fy25Revenue-$fy25AssetFees)/($fy21Revenue-$fy21AssetFees)),($fy25AdjustedEbitda/$fy21AdjustedEbitda),($fy25AdjustedEbitda/$fy25Revenue)
'Burgiss announcement basis, illustrative initial EBITDA/cash paid {0:P1} (revenue floor and mid-teens margin midpoint)' -f ($selectedDealMargin*$selectedDealAnnualRevenue/$selectedDealPrice)
'2023 net income less step gain {0:F1}; TTM net income less tax benefit {1:F1}' -f ($fy23NetIncome-$legacyGain),($ttmNetIncome-$taxBenefit)
'FY25 open-market buybacks and cash dividends above cash flow less capex {0:F1}; FY23–25 diluted shares decline {1:P1}; October 1–19 program repurchases implied {2} shares' -f ($fy25Buybacks+$fy25CashDividends-$fy25OperatingCash+$fy25Capex),(1-$fy2025Diluted/$fy2023Diluted),($combinedBuybacks-$q3Buybacks)
'Current benchmark coverage proxy {0:P1}; illustrative annual ETF license on $100bn at 2.28 bps is {1:F1}m' -f ($benchmarkAum/$marketProxy),([decimal]100000*[decimal]2.28/[decimal]10000)
