$ErrorActionPreference = 'Stop'

# Inputs
[decimal]$TreasuryYield = 0.0484
[decimal]$EquityRiskPremium = 0.0462
[decimal]$OperatingReturnRequirement = 0.07
[decimal]$SeniorFundingCost = 0.04
[decimal]$CashTax = 0.247
[decimal]$DebtFraction = 0.4605456444148386890338795207
[decimal]$ExchangeRate = 1.0704
[decimal]$Close = 15.14
[decimal]$BaselineSales = 9404
[decimal]$SecondMaturityBucket = 1843
[decimal]$SecondMaturityTender = 319.4 + 141.5
[decimal]$SecondMaturityMakeWhole = 280.6
$Segments = @(
    @{Name = 'Americas'; Sales = [decimal]2584; Prior = [decimal]3154; OperatingIncome = [decimal]659},
    @{Name = 'Asia and Rest of World'; Sales = [decimal]3920; Prior = [decimal]4635; OperatingIncome = [decimal]1074},
    @{Name = 'Europe'; Sales = [decimal]2900; Prior = [decimal]3170; OperatingIncome = [decimal]690}
)
$Outcomes = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json') | ConvertFrom-Json

if (([decimal]121 / [decimal]1.10 / [decimal]1.10) -ne 100) {
    throw 'Decimal calculation check failed.'
}
[decimal]$Probability = 0
[decimal]$WeightedValue = 0
foreach ($Outcome in $Outcomes) {
    $Probability += [decimal]$Outcome.probability
    $WeightedValue += [decimal]$Outcome.probability * [decimal]$Outcome.fair_value
}
if ($Probability -ne 1 -or $WeightedValue -ne 12.5670) {
    throw 'Final outcome table check failed.'
}
$AfterTaxDebtRate = $SeniorFundingCost * (1 - $CashTax)
$EquityReturnRequirement = ($OperatingReturnRequirement - $DebtFraction * $AfterTaxDebtRate) / (1 - $DebtFraction)
$RoundedMarketRate = [decimal]::Round($EquityReturnRequirement * 200, 0, [MidpointRounding]::AwayFromZero) / 200
$SecondMaturityUSD = ($SecondMaturityBucket - $SecondMaturityTender - $SecondMaturityMakeWhole) * $ExchangeRate
$SegmentResults = foreach ($Segment in $Segments) {
    [pscustomobject]@{
        Name = $Segment.Name
        RevenueShare = '{0:P1}' -f ($Segment.Sales / $BaselineSales)
        RevenueGrowth = '{0:P1}' -f ($Segment.Sales / $Segment.Prior - 1)
        OperatingIncomeUSDm = '{0:N1}' -f ($Segment.OperatingIncome * $ExchangeRate)
        OperatingMargin = '{0:P1}' -f ($Segment.OperatingIncome / $Segment.Sales)
    }
}
[pscustomobject]@{
    DiscountRate = $TreasuryYield + $EquityRiskPremium
    ProbabilitySum = $Probability
    WeightedValue = $WeightedValue
    ReportWeightedValue = [decimal]::Round($WeightedValue, 0, [MidpointRounding]::AwayFromZero)
    MarketRate = $RoundedMarketRate
    ClosingQuote = $Close
    SecondMaturityBucketUSDm = $SecondMaturityUSD
}
$SegmentResults | Format-Table -AutoSize
