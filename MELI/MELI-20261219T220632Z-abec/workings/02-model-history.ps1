Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# MercadoLibre annual 2025 10-K and September 2026 10-Q. USD billions.
# Cash retention for comparable 2024 and 2025 opening invested capital holds
# the same share of eligible liquid assets as at the latest balance date.
$yearEnds = @(
    @{ Label='2024'; Equity=[decimal]4.351; Debt=[decimal]5.715; AssetBacked=[decimal]1.842; Certificates=[decimal]1.348; Available=[decimal]4.603 },
    @{ Label='2025'; Equity=[decimal]6.748; Debt=[decimal]9.193; AssetBacked=[decimal]2.852; Certificates=[decimal]2.282; Available=[decimal]6.710 },
    @{ Label='9M26'; Equity=[decimal]8.200; Debt=[decimal]13.190; AssetBacked=[decimal]4.164; Certificates=[decimal]3.119; Available=[decimal]8.126 }
)
$periods = @(
    @{ Label='2023'; EBIT=[decimal]2.207; Pretax=[decimal]1.553; GAAP=[decimal]0.569; Cash=[decimal]0.651 },
    @{ Label='2024'; EBIT=[decimal]2.631; Pretax=[decimal]2.432; GAAP=[decimal]0.521; Cash=[decimal]1.052 },
    @{ Label='2025'; EBIT=[decimal]3.201; Pretax=[decimal]2.842; GAAP=[decimal]0.845; Cash=[decimal]1.013 },
    @{ Label='9M26'; EBIT=[decimal]1.970; Pretax=[decimal]1.786; GAAP=[decimal]0.455; Cash=$null }
)
[decimal]$latestReserve = 3.600
[decimal]$nopatTax = 0.293
[decimal]$currentEbitTtm = 2.859
[decimal]$q32025Gmv = 20.141
[decimal]$q32026EbayGmv = 23.2
[decimal]$q32026EbayFirstPartyAds = 0.575
[decimal]$q42025InstacartGtv = 9.852
[decimal]$q42025InstacartAdsOther = 0.294
[decimal]$stoneTpvBRL = 147.4
[decimal]$stoneRevenueBRL = 3.6861
[decimal]$stoneTransactionBRL = 0.4253
[decimal]$brlPerUSD = 5.6807
$retainedFraction = $latestReserve / $yearEnds[2].Available
$capital = foreach ($snapshot in $yearEnds) {
    $corporate=$snapshot.Debt-$snapshot.AssetBacked-$snapshot.Certificates
    $excess=$snapshot.Available*(1-$retainedFraction)
    $ic=$snapshot.Equity+$corporate-$excess
    '{0}: Financing debt {1:F3}; excess {2:F3}; IC {3:F3}' -f $snapshot.Label,$corporate,$excess,$ic | Write-Host
    $ic
}
foreach ($period in $periods) {
    if ($null -eq $period.Cash) {
        '{0}: GAAP effective tax {1:P1}' -f $period.Label,($period.GAAP/$period.Pretax)
    } else {
        '{0}: GAAP effective tax {1:P1}; cash tax/pretax {2:P1}' -f $period.Label,($period.GAAP/$period.Pretax),($period.Cash/$period.Pretax)
    }
}
'FY25 normalized NOPAT/avg IC {0:P1}; TTM NOPAT/latest IC {1:P1}' -f ($periods[2].EBIT*(1-$nopatTax)/(($capital[0]+$capital[1])/2)),($currentEbitTtm*(1-$nopatTax)/$capital[2])
'eBay first-party ads/GMV {0:P2}; Instacart advertising and other/GTV {1:P2}' -f ($q32026EbayFirstPartyAds/$q32026EbayGmv),($q42025InstacartAdsOther/$q42025InstacartGtv)
'Stone transaction/TPV {0:P2}; total revenue/TPV {1:P2}; dollar transaction/revenue/TPV {2:F3}/{3:F3}/{4:F3}' -f ($stoneTransactionBRL/$stoneTpvBRL),($stoneRevenueBRL/$stoneTpvBRL),($stoneTransactionBRL/$brlPerUSD),($stoneRevenueBRL/$brlPerUSD),($stoneTpvBRL/$brlPerUSD)
'Amazon Brazil DBA tiers USD {0:F2}, {1:F2}, {2:F2}' -f ([decimal]4.50/$brlPerUSD),([decimal]6.50/$brlPerUSD),([decimal]6.75/$brlPerUSD)
