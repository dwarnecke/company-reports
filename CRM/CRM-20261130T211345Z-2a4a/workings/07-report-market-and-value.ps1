$ErrorActionPreference = 'Stop'

# Company bond anchor and the report's common-equity spread judgment.
$companyNoteCoupon = [decimal]0.0555
$commonEquitySpread = [decimal]0.035
$halfPercentagePoint = [decimal]0.005

# Review's published outcomes, in report order. Prices in USD per common share.
$outcomes = @(
    [pscustomobject]@{ Name='Paid Workflow Expansion'; Probability=[decimal]0.35; Value=[decimal]311.00 }
    [pscustomobject]@{ Name='External Agent Layer'; Probability=[decimal]0.55; Value=[decimal]193.00 }
    [pscustomobject]@{ Name='Enterprise Replatforming'; Probability=[decimal]0.08; Value=[decimal]89.01 }
    [pscustomobject]@{ Name='Financial Restructuring'; Probability=[decimal]0.02; Value=[decimal]0.00 }
)
$regularSessionClose = [decimal]193.56

$discountExample = [decimal]121
foreach ($year in 1..2) { $discountExample /= [decimal]1.10 }
if ($discountExample -ne 100) { throw 'Known decimal arithmetic check failed.' }

$marketRate = [math]::Round(($companyNoteCoupon+$commonEquitySpread)/$halfPercentagePoint,0)*$halfPercentagePoint
$probabilitySum = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability*$outcome.Value
}
if ($probabilitySum -ne 1 -or [math]::Round($weightedValue,2) -ne [decimal]222.12) {
    throw 'Reviewed outcomes do not reconcile.'
}
[pscustomobject]@{
    MarketRatePercent=$marketRate*100
    ProbabilitySum=$probabilitySum
    WeightedUSD=$weightedValue
    DisplayedWeightedUSD=[math]::Round($weightedValue,0)
    RegularSessionCloseUSD=$regularSessionClose
    DisplayedRegularSessionCloseUSD=[math]::Round($regularSessionClose,0)
} | Format-List

