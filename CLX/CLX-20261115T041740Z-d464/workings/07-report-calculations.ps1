$ErrorActionPreference = 'Stop'

# CLX Stage 07 report presentation calculations.
# Inputs are only figures already recorded in the completed analysis, plus the
# required November 13, 2026 regular-session closing quote.

Write-Output 'KNOWN DECIMAL TEST'
Write-Output ('1.5 + 2.5 = {0}' -f ([decimal]1.5 + [decimal]2.5))

$fy26Total = [decimal]6720
$segments = @(
    [pscustomobject]@{Name='Health and Wellness'; FY26=[decimal]2697; FY25=[decimal]2697; OperatingIncome=[decimal]678},
    [pscustomobject]@{Name='Household'; FY26=[decimal]1787; FY25=[decimal]2001; OperatingIncome=[decimal]192},
    [pscustomobject]@{Name='Lifestyle'; FY26=[decimal]1123; FY25=[decimal]1303; OperatingIncome=[decimal]208},
    [pscustomobject]@{Name='International'; FY26=[decimal]1113; FY25=[decimal]1065; OperatingIncome=[decimal]113}
)

Write-Output "`nSEGMENT PRESENTATION"
foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment=$segment.Name
        RevenueShare=$segment.FY26/$fy26Total
        RevenueGrowth=$segment.FY26/$segment.FY25-[decimal]1
        OperatingMargin=$segment.OperatingIncome/$segment.FY26
    } | Format-List | Out-String | Write-Output
}

$outcomes = @(
    [pscustomobject]@{Name='Health-led Renewal'; Probability=[decimal]'0.25'; Value=[decimal]'112.41'},
    [pscustomobject]@{Name='Managed Repair'; Probability=[decimal]'0.45'; Value=[decimal]'83.00'},
    [pscustomobject]@{Name='Brand Erosion'; Probability=[decimal]'0.18'; Value=[decimal]'45.14'},
    [pscustomobject]@{Name='Acquisition Strain'; Probability=[decimal]'0.09'; Value=[decimal]'29.95'},
    [pscustomobject]@{Name='Financing Break'; Probability=[decimal]'0.03'; Value=[decimal]'0.00'}
)
[decimal]$weightedDisplayed=0
foreach($outcome in $outcomes){$weightedDisplayed += $outcome.Probability*$outcome.Value}
$weightedExact=[decimal]'76.272410233157555987122975887'
$quote=[decimal]'109.46'
$high=$outcomes[0].Value

Write-Output "`nVALUATION AND QUOTE"
[pscustomobject]@{
    ProbabilitySum=($outcomes | Measure-Object Probability -Sum).Sum
    WeightedFromDisplayedValues=$weightedDisplayed
    WeightedExact=$weightedExact
    Quote=$quote
    QuoteLessWeighted=$quote-$weightedExact
    QuotePremiumToWeighted=($quote/$weightedExact)-[decimal]1
    HighOutcomeValue=$high
    QuoteBelowHigh=$high-$quote
} | Format-List | Out-String | Write-Output
