# Gildan research arithmetic. All dollar inputs are USD millions unless marked.
$ErrorActionPreference = 'Stop'
$fy25 = [ordered]@{ Sales=3619.236d; Ebit=619.938d; ContinuingNet=393.935d; Net=398.879d; DA=147.566d; Ppe=106.436d; Intangibles=7.371d; WcCash=-11.177d; TaxWc=10.578d; SBC=47.951d; MAndA=122.717d; Cfo=606.315d; DebtInterest=108.992d }
$ytd25 = [ordered]@{ Sales=2540.743d; Ebit=521.245d; ContinuingNet=342.766d; Net=342.766d; DA=105.072d; Ppe=77.114d; Intangibles=4.771d; WcCash=-229.504d; TaxWc=22.264d; SBC=35.978d; MAndA=0d; Cfo=269.903d; DebtInterest=76.245d }
$ytd26 = [ordered]@{ Sales=4215.067d; Ebit=528.283d; ContinuingNet=288.474d; Net=143.626d; DA=179.007d; Ppe=73.463d; Intangibles=5.032d; WcCash=100.459d; TaxWc=-44.382d; SBC=29.055d; MAndA=0d; Cfo=700.630d; DebtInterest=158.667d }
$fy24 = [ordered]@{ Sales=3270.590d; Ebit=618.239d; ContinuingNet=400.865d; Net=400.865d; DA=138.202d; Ppe=145.332d; Intangibles=5.020d; WcCash=-65.921d; TaxWc=27.588d; SBC=64.529d; MAndA=0d; Cfo=501.388d; DebtInterest=80.256d }
$fy23 = [ordered]@{ Sales=3195.911d; Ebit=643.853d; ContinuingNet=533.580d; Net=533.580d; DA=121.644d; Ppe=203.289d; Intangibles=4.720d; WcCash=-84.468d; TaxWc=-4.841d; SBC=26.957d; MAndA=0d; Cfo=546.606d }
$basic = 185203126d
$options = 27999d
$rsus = 1606456d
$revolver = 1600d
$paper = 390.593d
$buybacks = @(@(185.9d,3.749900d), @(761.5d,17.735095d), @(370.4d,11.830618d))
$companyAdjustedEbit = @(778.7d,915.4d,555.7d)
$tariffBenefit = 176.9d + 24.6d
$q3AdjustedEbit = 396.2d
$q3Sales = 1466.649d
$q4ProFormaWholesale25 = 733.7d
$q4ProFormaRetail25 = 734.1d
$fyProFormaWholesale25 = 3024.9d
$fyProFormaRetail25 = 3064.2d
$ytdWholesale26 = 2056.215d
$ytdRetail26 = 2158.852d
$industryPairs = [ordered]@{
    Pce19to20=@(319.385d,275.925d)
    GarmentPrice19to20=@(98.393d,92.670d)
    RealPce19to20=@(324.600d,297.750d)
    DomesticShip19to20=@(10357.900d,8869.786d)
    DomesticInv19to20=@(1739.481d,1699.416d)
    ApparelImportValue22to23=@(99.9d,79.3d)
    DomesticInv22to23=@(1963.105d,1812.671d)
    HanesContinuingSales22to24=@(3862.809d,3507.438d)
    DeltaSales22to23=@(484.859d,415.351d)
}
$earlySales = 2922.6d
$lateSales = 3270.590d
$promoPeak = 24.2d
$promoTrough = 19.6d
$pastMargins = @(@(13.9d,10.2d,-9.1d,22.3d), @(10.2d,-9.1d,22.3d), @(18.6d,20.1d,18.9d))
$laterAdjMargins = @(19.7d,17.3d,21.3d)

# Check simple decimal addition and repeated multiplication before using the method.
if ((0.1d + 0.2d) -ne 0.3d -or (1.1d * 1.1d) -ne 1.21d) { throw 'Decimal check failed.' }
function Get-ChangePercent([decimal]$start, [decimal]$end) { 100d * ($end / $start - 1d) }
$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) { $ttm[$line] = $fy25[$line] + $ytd26[$line] - $ytd25[$line] }
foreach ($history in @($ttm,$fy25,$fy24,$fy23)) {
    [pscustomobject]@{ Sales=$history.Sales; EBIT=$history.Ebit; ContinuingNet=$history.ContinuingNet; Net=$history.Net; DA=$history.DA; Ppe=$history.Ppe; Intangibles=$history.Intangibles; WCInvestment=-$history.WcCash; OperatingWCInvestment=$history.TaxWc-$history.WcCash; SBC=$history.SBC; Acquisitions=$history.MAndA; CFO=$history.Cfo }
}
'EBIT / borrowing interest = {0:N2}x' -f ($ttm.Ebit/$ttm.DebtInterest)
'TTM borrowing interest = {0:N3}' -f $ttm.DebtInterest
'Gross potential shares = {0:N0}' -f ($basic+$options+$rsus)
'Revolver capacity net of CP before other encumbrances = {0:N3}' -f ($revolver-$paper)
'Average FY25/FY24/FY23 repurchase prices based on disclosed cost:'
foreach ($pair in $buybacks) { '{0:N2}' -f ($pair[0]/$pair[1]) }
$factor = $lateSales / $earlySales
$low = 0d
$high = 1d
for ($i=0; $i -lt 50; $i++) {
    $mid = ($low+$high)/2d
    $trial = 1d+$mid
    if (($trial*$trial*$trial) -gt $factor) { $high=$mid } else { $low=$mid }
}
'FY21-FY24 nominal sales CAGR = {0:P2}' -f $mid
'Promo pandemic peak-to-trough = {0:N2}%' -f (Get-ChangePercent $promoPeak $promoTrough)
foreach ($set in $pastMargins) { $sum=0d; foreach ($margin in $set) { $sum+=$margin }; 'Mean GAAP margin = {0:N2}%' -f ($sum/$set.Count) }
$sum=0d
foreach ($margin in $laterAdjMargins) { $sum+=$margin }
'FY22-FY24 mean adjusted operating margin = {0:N2}%' -f ($sum/$laterAdjMargins.Count)
$adjustedTtm = $companyAdjustedEbit[0]+$companyAdjustedEbit[1]-$companyAdjustedEbit[2]
'Adjusted EBIT TTM, and TTM adjusted EBIT excluding 2026 tariff credits = {0:N1}, {1:N1}' -f $adjustedTtm, ($adjustedTtm-$tariffBenefit)
'Margin ex tariff refunds Q3/9M/TTM = {0:P1}, {1:P1}, {2:P1}' -f (($q3AdjustedEbit-176.9d)/$q3Sales), (($companyAdjustedEbit[1]-$tariffBenefit)/$ytd26.Sales), (($adjustedTtm-$tariffBenefit)/$ttm.Sales)
'Net debt excluding HAA cash and leases, before October repayment = {0:N1}' -f (4135.4d-109.4d+10d)
'Net booked plus factored receivables snapshots = {0:N1}, {1:N1}' -f (955.670d+777d), (1004.899d+875.9d)
foreach ($series in $industryPairs.Keys) {
    $pair = $industryPairs[$series]
    '{0} = {1:N2}%' -f $series,(Get-ChangePercent $pair[0] $pair[1])
}
'2022 to 2023 implied apparel import cost per SME = {0:P1}' -f ((79.3d/99.9d)/(1d-0.217d)-1d)
'TTM combined-scope Wholesale/Retail/Total = {0:N1}, {1:N1}, {2:N1}' -f ($q4ProFormaWholesale25+$ytdWholesale26), ($q4ProFormaRetail25+$ytdRetail26), ($q4ProFormaWholesale25+$q4ProFormaRetail25+$ytd26.Sales)
$proFormaWholesale9m = $fyProFormaWholesale25-$q4ProFormaWholesale25
$proFormaRetail9m = $fyProFormaRetail25-$q4ProFormaRetail25
'9M 2026 comparable-scope change, Wholesale/Retail/Total = {0:N1}%, {1:N1}%, {2:N1}%' -f (Get-ChangePercent $proFormaWholesale9m $ytdWholesale26), (Get-ChangePercent $proFormaRetail9m $ytdRetail26), (Get-ChangePercent ($proFormaWholesale9m+$proFormaRetail9m) $ytd26.Sales)
