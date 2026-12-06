$ErrorActionPreference = 'Stop'

# Inputs copied from the completed analysis. USD millions unless stated.
[decimal]$ConsolidatedRevenue = 52853
$Segments = @(
    [pscustomobject]@{ Name = 'CCG'; Revenue = [decimal]32228; PriorRevenue = [decimal]33346; OperatingIncome = [decimal]9317 },
    [pscustomobject]@{ Name = 'DCAI'; Revenue = [decimal]16919; PriorRevenue = [decimal]16125; OperatingIncome = [decimal]3422 },
    [pscustomobject]@{ Name = 'Intel Foundry'; Revenue = [decimal]17826; PriorRevenue = [decimal]17317; OperatingIncome = [decimal]-10318 }
)

$Outcomes = @(
    [pscustomobject]@{ Name = 'External scale'; Probability = [decimal]0.18; Value = [decimal]27.842536540 },
    [pscustomobject]@{ Name = 'Product engine'; Probability = [decimal]0.32; Value = [decimal]20.339421629 },
    [pscustomobject]@{ Name = 'Fab-lite reset'; Probability = [decimal]0.25; Value = [decimal]17.208900333 },
    [pscustomobject]@{ Name = 'Capital drag'; Probability = [decimal]0.20; Value = [decimal]0.231596770 },
    [pscustomobject]@{ Name = 'Forced restructuring'; Probability = [decimal]0.05; Value = [decimal]0 }
)

[decimal]$WeightedValue = 0
[decimal]$ProbabilityTotal = 0
foreach ($Outcome in $Outcomes) {
    $WeightedValue += $Outcome.Probability * $Outcome.Value
    $ProbabilityTotal += $Outcome.Probability
}

'SEGMENTS'
foreach ($Segment in $Segments) {
    [decimal]$Share = $Segment.Revenue / $ConsolidatedRevenue
    [decimal]$Growth = ($Segment.Revenue / $Segment.PriorRevenue) - 1
    [decimal]$Margin = $Segment.OperatingIncome / $Segment.Revenue
    '{0}|share={1:P3}|growth={2:P3}|margin={3:P3}' -f $Segment.Name, $Share, $Growth, $Margin
}

'VALUATION'
'probability={0:F12}|weighted={1:F12}|quote={2:F2}|quote-less-high={3:F9}' -f $ProbabilityTotal, $WeightedValue, ([decimal]59.66), ([decimal]59.66 - [decimal]27.842536540)
