# Walmart report-stage calculations
# Inputs are copied from the supplied research and final review records.

[decimal]$KnownCalculation = [decimal]2 + [decimal]2
if ($KnownCalculation -ne [decimal]4) { throw 'Known decimal check failed.' }

[decimal]$FY2026Revenue = [decimal]'713.163'
$Segments = @(
    [pscustomobject]@{ Name='Walmart U.S.'; Revenue=[decimal]'485.599'; PriorRevenue=[decimal]'465.009'; OperatingIncome=[decimal]'25.158' },
    [pscustomobject]@{ Name='Walmart International'; Revenue=[decimal]'131.988'; PriorRevenue=[decimal]'123.363'; OperatingIncome=[decimal]'5.103' },
    [pscustomobject]@{ Name="Sam's Club U.S."; Revenue=[decimal]'95.540'; PriorRevenue=[decimal]'92.561'; OperatingIncome=[decimal]'2.442' }
)

$Outcomes = @(
    [pscustomobject]@{ Name='Flywheel compounds'; Probability=[decimal]'0.30'; Value=[decimal]'52.30' },
    [pscustomobject]@{ Name='Scale endures'; Probability=[decimal]'0.45'; Value=[decimal]'36.46' },
    [pscustomobject]@{ Name='Ecosystem stalls'; Probability=[decimal]'0.20'; Value=[decimal]'18.65' },
    [pscustomobject]@{ Name='Regulatory fracture'; Probability=[decimal]'0.04'; Value=[decimal]'18.50' },
    [pscustomobject]@{ Name='Balance restructuring'; Probability=[decimal]'0.01'; Value=[decimal]'0.00' }
)

[decimal]$ProbabilitySum = 0
[decimal]$WeightedValue = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.Value
}
if ($ProbabilitySum -ne [decimal]1) { throw 'Probability check failed.' }

[decimal]$Quote = [decimal]'132.31'
[decimal]$HighOutcomeValue = [decimal]'52.30'
[decimal]$QuotePremiumToHigh = ($Quote / $HighOutcomeValue) - [decimal]1
[decimal]$QuotePremiumToWeighted = ($Quote / $WeightedValue) - [decimal]1

'Known decimal check: {0}' -f $KnownCalculation
'Segment | revenue share | revenue growth | operating margin'
foreach ($Segment in $Segments) {
    [decimal]$Share = $Segment.Revenue / $FY2026Revenue
    [decimal]$Growth = ($Segment.Revenue / $Segment.PriorRevenue) - [decimal]1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    '{0} | {1:P2} | {2:P2} | {3:P2}' -f $Segment.Name,$Share,$Growth,$Margin
}
'Probability sum: {0:N2}' -f $ProbabilitySum
'Weighted fair value from printed final table: {0:N3}; nearest dollar: {1:N0}' -f $WeightedValue,[decimal]::Round($WeightedValue,0,[MidpointRounding]::AwayFromZero)
'Quote: {0:N2}; premium to high outcome: {1:P1}; premium to weighted value: {2:P1}' -f $Quote,$QuotePremiumToHigh,$QuotePremiumToWeighted
