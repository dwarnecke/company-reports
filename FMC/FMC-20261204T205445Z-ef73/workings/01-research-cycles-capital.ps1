$ErrorActionPreference = 'Stop'

# USD millions unless noted. Old FMC segment values are pro forma for Cheminova.
$oldRevenue = @(3399.5d,2614.9d,2274.8d)
$oldOperating = @(536.0d,383.8d,399.9d)
$newRevenue = @(5802.3d,4486.8d,4246.1d,3467.4d)
$newOperating = @(1144.3d,555.6d,506.5d,-1628.3d)
$market2015 = 51.2d
$market2015Decline = 0.096d
$market2016 = 49.92d
$authorMarket2014 = 60.5d
$authorMarket2016 = 53.1d
$market2023 = 74.806d
$market2024 = 70.061d
$market2025Preliminary = 68.825d
$cash = 735.8d
$debt = 4177.7d
$unusedRevolver = 1661.4d
$stockholderIncome = -4255.6d
$adjustedRoiNumerator = -199.3d
$roiDenominator = 6237.2d
$operatingTtm = -2729.5d
$interestTtm = 274.1d
$basicShares = 155.558399d
$freshShares = 30.319166d
$restrictedAwards2025 = 0.649d
$performanceAwards2025 = 0.384d
$repurchase2022Cash = 100d
$repurchase2022Shares = 0.875480d
$repurchase2023Cash = 75d
$repurchase2023Shares = 0.651052d

function Get-Margins($revenue, $operating) {
    [decimal]$sum = 0
    for ($index = 0; $index -lt $revenue.Count; $index++) {
        $margin = 100d * $operating[$index] / $revenue[$index]
        $sum += $margin
        'Year {0}: {1:N2}%' -f ($index + 1), $margin
    }
    'Mean: {0:N2}%' -f ($sum / $revenue.Count)
}

if (100d * 2d / 5d -ne 40d) { throw 'Margin decimal check failed' }
'Old cycle operating margins'
Get-Margins $oldRevenue $oldOperating
'Recent cycle operating margins'
Get-Margins $newRevenue $newOperating
$market2014 = $market2015 / (1d - $market2015Decline)
'Old market implied peak and decline: {0:N2}bn, {1:N2}%' -f $market2014, (100d * ($market2016 / $market2014 - 1d))
'Alternative old cycle market decline: {0:N2}%' -f (100d * ($authorMarket2016 / $authorMarket2014 - 1d))
'Recent market changes through 2024 and 2025 preliminary: {0:N2}%, {1:N2}%' -f (100d * ($market2024 / $market2023 - 1d)), (100d * ($market2025Preliminary / $market2023 - 1d))
'Net debt: {0:N1}. Gross cash plus undrawn revolver: {1:N1}' -f ($debt - $cash), ($cash + $unusedRevolver)
'TTM adjusted ROIC: {0:N2}%. Attributable net income divided by FMC denominator: {1:N2}%' -f (100d * $adjustedRoiNumerator / $roiDenominator), (100d * $stockholderIncome / $roiDenominator)
'GAAP operating income over net interest: {0:N2}x' -f ($operatingTtm / $interestTtm)
'New share count less issuance: {0:N6}m. Post-issuance basic shares: {1:N6}m' -f ($basicShares - $freshShares), $basicShares
'Share sensitivity if latest annual unvested equity awards were all incremental: {0:N3}m' -f ($basicShares + $restrictedAwards2025 + $performanceAwards2025)
'Average FY2022 program repurchase price: USD {0:N2}' -f ($repurchase2022Cash / $repurchase2022Shares)
'Average FY2023 program repurchase price: USD {0:N2}' -f ($repurchase2023Cash / $repurchase2023Shares)
