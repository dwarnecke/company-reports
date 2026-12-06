$ErrorActionPreference = 'Stop'

# Inputs: USD millions except per-share values and rates.
[decimal]$ConsolidatedRevenue = 46398
$Segments = @(
    [pscustomobject]@{ Name = 'North America'; Revenue = [decimal]20511; PriorRevenue = [decimal]19572; OperatingIncome = [decimal]5362 },
    [pscustomobject]@{ Name = 'EMEA'; Revenue = [decimal]12572; PriorRevenue = [decimal]12257; OperatingIncome = [decimal]2418 },
    [pscustomobject]@{ Name = 'Greater China'; Revenue = [decimal]5847; PriorRevenue = [decimal]6586; OperatingIncome = [decimal]1222 },
    [pscustomobject]@{ Name = 'APLA'; Revenue = [decimal]6243; PriorRevenue = [decimal]6251; OperatingIncome = [decimal]1380 },
    [pscustomobject]@{ Name = 'Global Brand Divisions'; Revenue = [decimal]49; PriorRevenue = [decimal]48; OperatingIncome = [decimal]-4607 },
    [pscustomobject]@{ Name = 'Converse'; Revenue = [decimal]1174; PriorRevenue = [decimal]1692; OperatingIncome = [decimal]17 }
)
$Outcomes = @(
    [pscustomobject]@{ Name = 'Performance renewal'; Probability = [decimal]0.40; FairValue = [decimal]52.23 },
    [pscustomobject]@{ Name = 'Managed maturity'; Probability = [decimal]0.35; FairValue = [decimal]30.83 },
    [pscustomobject]@{ Name = 'Brand erosion'; Probability = [decimal]0.20; FairValue = [decimal]14.38 },
    [pscustomobject]@{ Name = 'Forced reset'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)
[decimal]$RegularSessionClose = 36.66

# Known decimal discounting check, built by repeated division.
[decimal]$KnownCheck = 100
$KnownCheck = $KnownCheck / [decimal]1.10
$KnownCheck = $KnownCheck / [decimal]1.10
Write-Output ('KNOWN_CHECK=' + [decimal]::Round($KnownCheck, 6) + ';EXPECTED=82.644628')

foreach ($Segment in $Segments) {
    [decimal]$RevenueShare = $Segment.Revenue / $ConsolidatedRevenue
    [decimal]$Growth = ($Segment.Revenue / $Segment.PriorRevenue) - [decimal]1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    Write-Output ('SEGMENT|' + $Segment.Name + '|share=' + [decimal]::Round($RevenueShare * 100, 2) + '%|growth=' + [decimal]::Round($Growth * 100, 2) + '%|margin=' + [decimal]::Round($Margin * 100, 2) + '%')
}

[decimal]$ProbabilitySum = 0
[decimal]$WeightedValue = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.FairValue
}
[decimal]$QuoteDifference = $RegularSessionClose - $WeightedValue
Write-Output ('VALUATION|probability_sum=' + $ProbabilitySum + '|weighted=' + $WeightedValue + '|rounded=' + [decimal]::Round($WeightedValue, 2) + '|quote_gap=' + [decimal]::Round($QuoteDifference, 2))
