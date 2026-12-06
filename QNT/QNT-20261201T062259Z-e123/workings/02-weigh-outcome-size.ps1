$ErrorActionPreference = 'Stop'

# Buyer counts, blended annual revenue per buyer in USD millions, and market
# buyer counts are conditional midpoint judgments. Each buyer is a purchasing
# organization counted once in its market. Periods end December 1, 2031 and 2036.
$outcomes = @(
    [pscustomobject]@{
        Id = 'R'
        Probability = [decimal]0.45
        Buyers5 = 80
        RevenuePerBuyer5 = [decimal]1.50
        Buyers10 = 160
        RevenuePerBuyer10 = [decimal]1.25
        InstitutionalMarketBuyers10 = 500
        CommercialMarketBuyers10 = 1000
    }
    [pscustomobject]@{
        Id = 'C'
        Probability = [decimal]0.20
        Buyers5 = 120
        RevenuePerBuyer5 = [decimal]2.50
        Buyers10 = 400
        RevenuePerBuyer10 = [decimal]3.00
        InstitutionalMarketBuyers10 = 1000
        CommercialMarketBuyers10 = 4000
    }
    [pscustomobject]@{
        Id = 'U'
        Probability = [decimal]0.15
        Buyers5 = 150
        RevenuePerBuyer5 = [decimal]4.00
        Buyers10 = 600
        RevenuePerBuyer10 = [decimal]7.00
        InstitutionalMarketBuyers10 = 1000
        CommercialMarketBuyers10 = 4000
    }
    [pscustomobject]@{
        Id = 'P'
        Probability = [decimal]0.10
        Buyers5 = 75
        RevenuePerBuyer5 = [decimal]0.80
        Buyers10 = 150
        RevenuePerBuyer10 = [decimal]0.80
        InstitutionalMarketBuyers10 = 1000
        CommercialMarketBuyers10 = 2000
    }
)
$failureProbability = [decimal]0.10
$controlBuyers = [decimal]5
$controlRevenuePerBuyer = [decimal]0.25
$controlMarketBuyers = [decimal]20

$controlRevenue = $controlBuyers * $controlRevenuePerBuyer
$controlShare = [decimal]100 * $controlBuyers / $controlMarketBuyers
if ($controlRevenue -ne [decimal]1.25 -or $controlShare -ne [decimal]25) {
    throw 'Decimal control failed.'
}
Write-Output "Known calculation: $controlRevenue million revenue and $controlShare percent buyer share."

$totalProbability = $failureProbability
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $revenue5 = [decimal]$outcome.Buyers5 * $outcome.RevenuePerBuyer5
    $revenue10 = [decimal]$outcome.Buyers10 * $outcome.RevenuePerBuyer10
    $marketBuyers10 = [decimal]$outcome.InstitutionalMarketBuyers10 + [decimal]$outcome.CommercialMarketBuyers10
    $share10 = [decimal]100 * [decimal]$outcome.Buyers10 / $marketBuyers10
    Write-Output "$($outcome.Id): probability $($outcome.Probability), period 5 USD $revenue5 million, period 10 USD $revenue10 million, period 10 market $marketBuyers10 buyers, QNT buyer share $share10 percent."
}
if ($totalProbability -ne [decimal]1) {
    throw "Probabilities sum to $totalProbability."
}
Write-Output "F: probability $failureProbability. No going-concern size."
Write-Output "Total probability: $totalProbability."
