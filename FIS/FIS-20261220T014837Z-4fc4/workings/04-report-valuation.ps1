param([switch]$Write)
$ErrorActionPreference = 'Stop'

# Valuation inputs and the company beta from ValueInvesting.io's December 10 snapshot.
$TreasuryYield = [decimal]0.0498
$EquityRiskPremium = [decimal]0.0462
$EquityBeta = [decimal]1.33
$MarketRateStep = [decimal]0.005
$Culture = [Globalization.CultureInfo]::InvariantCulture
$ResearchPath = Join-Path $PSScriptRoot '..\01-research.md'
$ReviewPath = Join-Path $PSScriptRoot '..\03-refute.md'

$Review = Get-Content -Raw -Encoding UTF8 $ReviewPath
$OutcomeBlock = ($Review -split '(?m)^## Outcome table\s*$', 2)[1]
$Rows = [regex]::Matches($OutcomeBlock, '(?m)^\| [A-F] \| (?<Name>[^|]+) \| (?<Probability>\d\.\d{2}) \| \$(?<Value>\d+\.\d{2}) \|')
if ($Rows.Count -ne 6) { throw 'Expected six rows in the final outcome table.' }
$Outcomes = @(foreach ($Row in $Rows) {
    [pscustomobject]@{
        Name = $Row.Groups['Name'].Value.Trim()
        Probability = [decimal]::Parse($Row.Groups['Probability'].Value, $Culture)
        Value = [decimal]::Parse($Row.Groups['Value'].Value, $Culture)
    }
})
$Weighted = [decimal]0
$ProbabilitySum = [decimal]0
foreach ($Outcome in $Outcomes) {
    $Weighted += $Outcome.Probability * $Outcome.Value
    $ProbabilitySum += $Outcome.Probability
}
if ($ProbabilitySum -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
$MarketRate = [math]::Round(($TreasuryYield + $EquityBeta * $EquityRiskPremium) / $MarketRateStep, 0, [MidpointRounding]::AwayFromZero) * $MarketRateStep

function Format-PerShare([decimal]$Value) {
    $Precision = if ([math]::Abs($Value) -lt 5) { 2 } else { 0 }
    '\$' + [math]::Round($Value, $Precision, [MidpointRounding]::AwayFromZero).ToString('N' + $Precision, $Culture)
}

$Text = [System.Collections.Generic.List[string]]::new()
$Text.Add('Weighted fair value ' + (Format-PerShare $Weighted))
$Text.Add('Market rate ' + $MarketRate.ToString('P1', $Culture).Replace(' ',''))
$Text.Add('')
$Text.Add('| Outcome | Probability | Per-share value |')
$Text.Add('|---|---:|---:|')
foreach ($Outcome in $Outcomes) {
    $Probability = $Outcome.Probability.ToString('P0', $Culture).Replace(' ','')
    $Text.Add('| ' + ($Outcome.Name, $Probability, (Format-PerShare $Outcome.Value) -join ' | ') + ' |')
}

$Research = Get-Content -Raw -Encoding UTF8 $ResearchPath
$SegmentBlock = ($Research -split '(?m)^### Segments\s*$', 2)[1] -split '(?m)^### Funding and capital allocation\s*$', 2 | Select-Object -First 1
$SegmentRows = [regex]::Matches($SegmentBlock, '(?m)^\| (?<Name>Banking Solutions|Capital Market Solutions|Corporate and Other, including unallocated costs) \| [^|]+ \| (?<Revenue>[\d,]+) \| (?<Prior>[\d,]+) \| [^\d]*?(?<Profit>[\d,]+) \(')
if ($SegmentRows.Count -ne 3) { throw 'Expected both reportable segments and Corporate and Other.' }
$Segments = @(foreach ($Row in $SegmentRows) {
    [pscustomobject]@{
        Name = $Row.Groups['Name'].Value
        Revenue = [decimal]::Parse($Row.Groups['Revenue'].Value, $Culture)
        Prior = [decimal]::Parse($Row.Groups['Prior'].Value, $Culture)
        AdjustedProfit = [decimal]::Parse($Row.Groups['Profit'].Value, $Culture) * $(if ($Row.Groups['Name'].Value.StartsWith('Corporate')) { -1 } else { 1 })
    }
})
$TotalRevenue = [decimal]($Segments | Measure-Object Revenue -Sum).Sum
$Text.Add('')
$Text.Add('| Segment | Revenue share | Revenue growth | Adjusted EBITDA, millions | Adjusted EBITDA margin |')
$Text.Add('|---|---:|---:|---:|---:|')
foreach ($Segment in $Segments) {
    $Share = ($Segment.Revenue / $TotalRevenue).ToString('P1', $Culture).Replace(' ','')
    $Growth = ($Segment.Revenue / $Segment.Prior - 1).ToString('P1', $Culture).Replace(' ','')
    $Margin = ($Segment.AdjustedProfit / $Segment.Revenue).ToString('P1', $Culture).Replace(' ','')
    $Text.Add('| ' + ($Segment.Name, $Share, $Growth, $Segment.AdjustedProfit.ToString('N1', $Culture), $Margin -join ' | ') + ' |')
}

$RiskBlock = ($Review -split '(?m)^## Sensitivities\s*$', 2)[1] -split '(?m)^## Change log\s*$', 2 | Select-Object -First 1
$RiskRows = [regex]::Matches($RiskBlock, '(?m)^\| [A-F] \| \$(?<Low>\d+\.\d{2}) \| \$(?<High>\d+\.\d{2}) \| \$(?<Debt>\d+\.\d{2}) \| \$(?<Peak>\d+\.\d{2}) \|')
if ($RiskRows.Count -ne $Outcomes.Count) { throw 'Sensitivity rows do not match outcomes.' }
$Text.Add('')
$Text.Add('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$Text.Add('|---|---:|---:|---:|---:|')
for ($Index = 0; $Index -lt $Outcomes.Count; $Index++) {
    $Row = $RiskRows[$Index]
    $RiskValues = foreach ($Key in 'Low','High','Debt','Peak') { Format-PerShare ([decimal]::Parse($Row.Groups[$Key].Value, $Culture)) }
    $Text.Add('| ' + ($Outcomes[$Index].Name, ($RiskValues -join ' | ') -join ' | ') + ' |')
}
$Text
if ($Write) { $Text | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '04-report-tables.md') }
