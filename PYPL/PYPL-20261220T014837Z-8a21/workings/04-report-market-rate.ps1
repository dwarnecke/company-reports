$ErrorActionPreference = 'Stop'

# Treasury and implied premium are from the valuation-date inputs.
$riskFreeRate = 0.0498d
$marketEquityPremium = 0.0462d

# Ordinary operating cash flows have market-like systematic exposure.
# Debt is net of distributable cash, with book equity as the observable capital base.
$operatingBeta = 1.0d
$openingFinancingDebt = 12.233d
$distributableCash = 7.109d
$septemberBookEquity = 19.483d
$normalizedMarginalTaxRate = 0.21d
$reportingIncrement = 0.005d

$netDebtToEquity = ($openingFinancingDebt - $distributableCash) / $septemberBookEquity
$equityBeta = $operatingBeta * (1 + (1 - $normalizedMarginalTaxRate) * $netDebtToEquity)
$requiredReturn = $riskFreeRate + $equityBeta * $marketEquityPremium
$displayRate = [math]::Round($requiredReturn / $reportingIncrement, 0, [MidpointRounding]::AwayFromZero) * $reportingIncrement

[pscustomobject]@{
    NetDebtToBookEquity = $netDebtToEquity
    EquityBeta = $equityBeta
    RequiredReturn = $requiredReturn
    MarketRate = $displayRate.ToString('0.0%', [Globalization.CultureInfo]::InvariantCulture)
} | Format-List
