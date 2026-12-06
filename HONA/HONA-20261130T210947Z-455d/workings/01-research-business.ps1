
$ErrorActionPreference = 'Stop'

# Honeywell Aerospace Information Statement, Note 5 and Note 19.
# Q3 2026 Form 10-Q, Notes 4 and 17, and Q3 earnings release, operating results. Values are USD millions.
$channels = @(
    @{Name='Commercial Aftermarket'; FY23=6303d; FY24=7146d; FY25=7661d; YTD25=5822d; YTD26=6123d}
    @{Name='Commercial Original Equipment'; FY23=2419d; FY24=2161d; FY25=2594d; YTD25=1914d; YTD26=2026d}
    @{Name='Defense and Space'; FY23=5068d; FY24=6138d; FY25=7149d; YTD25=5160d; YTD26=5369d}
)
$segments = @(
    @{Name='Electronic Solutions'; Sales25=6816d; Sales24=6025d; Sales23=5098d; SalesYTD25=4903d; SalesYTD26=5299d; Profit25=1988d; Profit24=1912d; Profit23=1580d; ProfitYTD25=1395d; ProfitYTD26=1533d; DirectCost25=3820d; OtherItems25=1008d}
    @{Name='Engines & Power Systems'; Sales25=5411d; Sales24=4731d; Sales23=4595d; SalesYTD25=4142d; SalesYTD26=4341d; Profit25=691d; Profit24=692d; Profit23=1021d; ProfitYTD25=748d; ProfitYTD26=705d; DirectCost25=4202d; OtherItems25=518d}
    @{Name='Control Systems'; Sales25=5177d; Sales24=4689d; Sales23=4097d; SalesYTD25=3851d; SalesYTD26=3878d; Profit25=1523d; Profit24=1226d; Profit23=1267d; ProfitYTD25=1184d; ProfitYTD26=1098d; DirectCost25=3221d; OtherItems25=433d}
    @{Name='Corporate and All Other'; Sales25=0d; Sales24=0d; Sales23=0d; SalesYTD25=0d; SalesYTD26=0d; Profit25=-117d; Profit24=-122d; Profit23=-93d; ProfitYTD25=-70d; ProfitYTD26=-85d; DirectCost25=0d; OtherItems25=117d}
)
[decimal]$companySales25 = 17404
[decimal]$governmentSales25 = 4604
[decimal]$flexjetSalesCharge = 312
[decimal]$flexjetProfitCharge = 373
[decimal]$bombardierCharge = 372
[decimal]$fy25Backlog = 18122
[decimal]$latestBacklog = 19324
[decimal]$fy25OneYearShare = 0.62
[decimal]$latestOneYearShare = 0.59

Write-Output 'Channels, USD million and percent'
$channelResults = foreach ($channel in $channels) {
    [pscustomobject]@{
        Channel = $channel.Name
        SalesFY23 = $channel.FY23
        SalesFY24 = $channel.FY24
        SalesFY25 = $channel.FY25
        TTM = $channel.FY25 + $channel.YTD26 - $channel.YTD25
        FY25MixPercent = [decimal]::Round(100d * $channel.FY25 / $companySales25, 2)
        FY25GrowthPercent = [decimal]::Round(100d * ($channel.FY25 / $channel.FY24 - 1d), 2)
        YTD26GrowthPercent = [decimal]::Round(100d * ($channel.YTD26 / $channel.YTD25 - 1d), 2)
    }
}

$channelResults | Format-List | Out-String

Write-Output 'Segments, USD million and percent'
$segmentResults = foreach ($segment in $segments) {
    if ($segment.Sales25 -gt 0d) {
        if ($segment.Sales25 - $segment.DirectCost25 - $segment.OtherItems25 -ne $segment.Profit25) {
            throw ('Segment profit does not reconcile for ' + $segment.Name)
        }
        $profitMargin = [decimal]::Round(100d * $segment.Profit25 / $segment.Sales25, 2)
    } else {
        $profitMargin = $null
    }
    [pscustomobject]@{
        Segment = $segment.Name
        SalesFY25 = $segment.Sales25
        SalesTTM = $segment.Sales25 + $segment.SalesYTD26 - $segment.SalesYTD25
        ProfitFY25 = $segment.Profit25
        ProfitTTM = $segment.Profit25 + $segment.ProfitYTD26 - $segment.ProfitYTD25
        ProfitMarginFY25Percent = $profitMargin
    }
}

$segmentResults | Format-List | Out-String

$engines = $segments[1]
$aftermarket = $channels[0]
[pscustomobject]@{
    FY25USGovernmentSalesMixPercent = [decimal]::Round(100d * $governmentSales25 / $companySales25, 2)
    FY25BacklogRoughConversionUSDm = $fy25Backlog * $fy25OneYearShare
    September26BacklogRoughConversionUSDm = $latestBacklog * $latestOneYearShare
    FY25EnginesSalesBeforeFlexjet = $engines.Sales25 + $flexjetSalesCharge
    FY25EnginesProfitBeforeFlexjet = $engines.Profit25 + $flexjetProfitCharge
    FY25EnginesMarginBeforeFlexjetPercent = [decimal]::Round(100d * ($engines.Profit25 + $flexjetProfitCharge) / ($engines.Sales25 + $flexjetSalesCharge), 2)
    FY24EnginesSalesBeforeBombardier = $engines.Sales24 + $bombardierCharge
    FY24EnginesProfitBeforeBombardier = $engines.Profit24 + $bombardierCharge
    FY24EnginesMarginBeforeBombardierPercent = [decimal]::Round(100d * ($engines.Profit24 + $bombardierCharge) / ($engines.Sales24 + $bombardierCharge), 2)
    FY25AftermarketGrowthBeforeFlexjetPercent = [decimal]::Round(100d * (($aftermarket.FY25 + $flexjetSalesCharge) / $aftermarket.FY24 - 1d), 2)
} | Format-List | Out-String



