# Share amounts in millions, monetary amounts in USD millions except per-share prices.
# Form 10-Q cover and Note 13, November 19 Form 8-K, and Q1 FY2027 earnings release outlook.
[decimal]$split = 8
[decimal]$basicOctober26 = '142.289365'
[decimal]$basicQ1Weighted = 146
[decimal]$dilutedQ1Weighted = 154
[decimal]$dilutedQ2Guide = 151
[decimal]$basicFY2025End = 146
[decimal]$basicFY2026End = 146
[decimal]$basicQ1End = 144
[decimal]$marketCloseReference = '89.83'

# Form 10-K Item 5, Form 10-Q Part II Item 2, and the related cash flow statements.
[decimal]$fy26SharesRepurchased = '2.836275'
[decimal]$fy26FiledAveragePrice = 1600
[decimal]$fy26BuybackCash = 4524
[decimal]$q1FirstBlockShares = '1.851864'
[decimal]$q1SecondBlockShares = '1.298505'
[decimal]$q1FirstBlockPrice = '1551.37'
[decimal]$q1SecondBlockPrice = '1638.10'
[decimal]$q1BuybackCash = 5000

# Form S-1 summary balance sheets, FY2026 Form 10-K consolidated balance sheets and results.
[decimal]$assetsFY23 = 13820
[decimal]$assetsFY24 = 13506
[decimal]$assetsFY25 = 12985
[decimal]$assetsFY26 = 22507
[decimal]$ebitFY24 = -468
[decimal]$ebitFY25 = -1377
[decimal]$ebitFY26 = 12389
[decimal]$specifiedEBITFY25 = 507
[decimal]$specifiedEBITFY26 = 12468

# Cash-flow reconciliations, FY2026 and Q1 FY2027 earnings releases. FY2025 distributions
# that were classified as investing are part of the issuer's adjusted free cash flow.
[decimal]$fy26OnBalanceFCF = 11494
[decimal]$fy26JVNet = -275
[decimal]$fy26NBMReceipts = 2476
[decimal]$q127FCF = 6309
[decimal]$q127JVNet = -148
[decimal]$q127NBMReceipts = 465
[decimal]$q126FCF = 438
[decimal]$q126JVNet = 10
[decimal]$q126NBMReceipts = 0
[decimal]$fy25FCF = -120
[decimal]$fy25JVNetIncludingDistributions = 358

# Form 10-Q and FY2026 Form 10-K. Overall bit shipments described as up almost 10%
# and up mid-teens, respectively. These factors are explicit rounded approximations.
[decimal]$q1BitFactor = '1.10'
[decimal]$fy26BitFactor = '1.15'
[decimal]$q1Revenue = 11031
[decimal]$q1PriorRevenue = 2308
[decimal]$q1Cost = 1653
[decimal]$q1PriorCost = 1621
[decimal]$fy26Revenue = 20248
[decimal]$fy25Revenue = 7355
[decimal]$fy26Cost = 5776
[decimal]$fy25Cost = 5143
[decimal]$cash = 5136
[decimal]$shortTermInvestments = 70
[decimal]$revolver = 1500
[decimal]$rpoOctober = 88900
[decimal]$rpoJuly = 59800
[decimal]$rpoFirstYearOctober = '0.20'
[decimal]$rpoFirstYearJuly = '0.19'

if (([decimal]'1.25' * [decimal]8) -ne [decimal]10) { throw 'Decimal arithmetic check failed.' }

$basic = $basicOctober26 * $split
$diluted = ($basicOctober26 + $dilutedQ1Weighted - $basicQ1Weighted) * $split
$q1BuybackShares = $q1FirstBlockShares + $q1SecondBlockShares
$weightedQ1Price = ($q1FirstBlockShares * $q1FirstBlockPrice + $q1SecondBlockShares * $q1SecondBlockPrice) / $q1BuybackShares
$totalBuybackCash = $fy26BuybackCash + $q1BuybackCash
$totalBuybackShares = ($fy26SharesRepurchased + $q1BuybackShares) * $split
$fy26AdjustedFCF = $fy26OnBalanceFCF + $fy26JVNet - $fy26NBMReceipts
$q127AdjustedFCF = $q127FCF + $q127JVNet - $q127NBMReceipts
$q126AdjustedFCF = $q126FCF + $q126JVNet - $q126NBMReceipts

[pscustomobject][ordered]@{
    'October 26 basic shares, split adjusted (millions)' = $basic
    'Valuation-date diluted proxy, split adjusted (millions)' = $diluted
    'Q1 diluted weighted average, split adjusted (millions)' = $dilutedQ1Weighted * $split
    'Q2 guidance diluted weighted average, split adjusted (millions)' = $dilutedQ2Guide * $split
    'Basic shares FY2025, FY2026, Q1 FY2027 ends (millions, split adjusted)' = @($basicFY2025End * $split; $basicFY2026End * $split; $basicQ1End * $split) -join ', '
    'Basic market cap at reference close' = $basic * $marketCloseReference
    'FY2026 repurchase price (split adjusted, Item 5)' = $fy26FiledAveragePrice / $split
    'Q1 FY2027 weighted repurchase price (split adjusted, Item 2)' = $weightedQ1Price / $split
    'Two-quarter repurchase shares, split adjusted (millions)' = $totalBuybackShares
    'Two-quarter cash paid per split-adjusted share retired' = $totalBuybackCash / $totalBuybackShares
    'Reference close discount to two-quarter cash per share (%)' = [decimal]100 * (1 - $marketCloseReference / ($totalBuybackCash / $totalBuybackShares))
    'FY2024 EBIT over average total book assets (%)' = [decimal]200 * $ebitFY24 / ($assetsFY23 + $assetsFY24)
    'FY2025 EBIT over average total book assets (%)' = [decimal]200 * $ebitFY25 / ($assetsFY24 + $assetsFY25)
    'FY2026 EBIT over average total book assets (%)' = [decimal]200 * $ebitFY26 / ($assetsFY25 + $assetsFY26)
    'FY2025 EBIT before specified items over average total book assets (%)' = [decimal]200 * $specifiedEBITFY25 / ($assetsFY24 + $assetsFY25)
    'FY2026 EBIT before specified items over average total book assets (%)' = [decimal]200 * $specifiedEBITFY26 / ($assetsFY25 + $assetsFY26)
    'FY2025 issuer adjusted FCF' = $fy25FCF + $fy25JVNetIncludingDistributions
    'FY2026 issuer adjusted FCF' = $fy26AdjustedFCF
    'Q1 FY2027 issuer adjusted FCF' = $q127AdjustedFCF
    'Q1 FY2026 issuer adjusted FCF' = $q126AdjustedFCF
    'LTM adjusted FCF on the issuer definition' = $fy26AdjustedFCF + $q127AdjustedFCF - $q126AdjustedFCF
    'LTM NBM net cash receipts removed in issuer definition' = $fy26NBMReceipts + $q127NBMReceipts - $q126NBMReceipts
    'Q1 FY2027 to prior Q1 revenue per GB (times)' = $q1Revenue / $q1PriorRevenue / $q1BitFactor
    'Q1 FY2027 to prior Q1 cost per GB (times)' = $q1Cost / $q1PriorCost / $q1BitFactor
    'FY2026 to FY2025 revenue per GB (times)' = $fy26Revenue / $fy25Revenue / $fy26BitFactor
    'FY2026 to FY2025 cost per GB (times)' = $fy26Cost / $fy25Cost / $fy26BitFactor
    'Cash and short-term investments' = $cash + $shortTermInvestments
    'Cash and short-term investments plus undrawn revolver' = $cash + $shortTermInvestments + $revolver
    'October RPO expected in twelve months at disclosed percentage' = $rpoOctober * $rpoFirstYearOctober
    'July RPO expected in twelve months at disclosed percentage' = $rpoJuly * $rpoFirstYearJuly
} | Format-List
