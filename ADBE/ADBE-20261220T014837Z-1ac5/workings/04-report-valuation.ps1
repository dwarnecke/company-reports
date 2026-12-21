$ErrorActionPreference = 'Stop'

$descriptions = @{
    'Workflow Renewal' = 'Professionals keep Adobe for editing and delivery, AI becomes a routine feature, and Acrobat and enterprise workflows supply much of the growth.'
    'Agentic Expansion' = 'Adobe becomes the paid production and review layer for work across AI models, adding paid output and usage alongside existing seats.'
    'Creative Substitution' = 'Rival design tools and general-purpose assistants win new projects and displace paid Adobe seats, leaving a smaller base of specialist users.'
    'Suite Consolidation' = 'Enterprise buyers shift budgets to competing data and automation suites, reducing Adobe’s expansion and document sales while professional creative seats hold.'
    'Rights Constraint' = 'An enforceable restriction interrupts commercial AI use, raising licensing and remediation costs as Adobe switches to rights-cleared models and reprices usage.'
    'Forced Restructuring' = 'An operating or funding shock exhausts liquidity after conservation measures, leading to a distressed exchange, creditor-controlled sale or court-supervised restructuring.'
}

# Company revenue mix and net financial leverage from the Adobe financial disclosures.
$creative = [decimal]11.89
$productivity = [decimal]7.49
$experience = [decimal]6.39
$sales = [decimal]26.642
$grossDebt = [decimal]6.092
$liquidAssets = [decimal]5.947
$bookEquity = [decimal]12.161
$taxRate = [decimal]0.21
$treasuryRate = [decimal]0.0498
$marketPremium = [decimal]0.0462
# Systematic operating exposures, not probabilities. Renewals cushion creative spending;
# document workflows are more defensive; enterprise expansion follows software and ad budgets.
$creativeExposure = [decimal]0.90
$productivityExposure = [decimal]0.70
$experienceExposure = [decimal]1.15
$otherExposure = [decimal]1.00

function Format-PerShare([decimal]$value) {
    if ([math]::Abs($value) -lt 5) {
        return '\$' + [math]::Round($value, 2, [MidpointRounding]::AwayFromZero).ToString('F2')
    }
    return '\$' + [math]::Round($value, 0, [MidpointRounding]::AwayFromZero).ToString('F0')
}

$review = Get-Content -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) '03-refute.md') -Raw -Encoding UTF8
$outcomeBlock = [regex]::Match($review, '(?ms)^## Outcome table\r?\n(.*?)(?=^```)').Groups[1].Value
$sensitivityBlock = [regex]::Match($review, '(?ms)^## Sensitivities\r?\n(.*?)(?=^## )').Groups[1].Value
$summary = @('| Outcome | Description | Probability | Value |', '|---|---|---:|---:|')
$sensitivities = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|')
$weighted = [decimal]0
$probabilityTotal = [decimal]0
foreach ($line in ($outcomeBlock -split '\r?\n')) {
    if ($line -notmatch '^\| [A-F] \|') { continue }
    $cells = $line.Trim('|').Split('|').Trim()
    $name = $cells[1]
    $probability = [decimal]$cells[2]
    $value = [decimal]$cells[3]
    $weighted += $probability * $value
    $probabilityTotal += $probability
    $summary += '| {0} | {1} | {2:F2} | {3} |' -f $name, $descriptions[$name], $probability, (Format-PerShare $value)
    $sensitivityMatches = @($sensitivityBlock -split '\r?\n' | Where-Object { $_ -match ('^\| ' + $cells[0] + ' \|') })
    if ($sensitivityMatches.Count -ne 1) { throw "Missing or duplicate sensitivity for $name." }
    $sensitivityCells = $sensitivityMatches[0].Trim('|').Split('|').Trim()
    $formatted = $sensitivityCells[1..4] | ForEach-Object { Format-PerShare ([decimal]$_) }
    $sensitivities += '| ' + $name + ' | ' + ($formatted -join ' | ') + ' |'
}
if ($probabilityTotal -ne 1 -or $summary.Count -ne 8) { throw 'Incomplete outcome table.' }

$other = $sales - $creative - $productivity - $experience
$businessExposure = ($creative * $creativeExposure + $productivity * $productivityExposure +
    $experience * $experienceExposure + $other * $otherExposure) / $sales
$equityExposure = $businessExposure * (1 + (1 - $taxRate) * ($grossDebt - $liquidAssets) / $bookEquity)
$marketRate = $treasuryRate + $marketPremium * $equityExposure
$reportedMarketRate = [math]::Round($marketRate * 200, 0, [MidpointRounding]::AwayFromZero) / 200
$headline = 'The probability-weighted fair value is **{0} per share**.' -f (Format-PerShare $weighted)

@($headline, '') + $summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-valuation-summary.md') -Encoding UTF8
$sensitivities | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-sensitivities.md') -Encoding UTF8
$headline
$summary
$sensitivities
'Weighted value {0:F4}; probability {1:F2}; Adobe market rate {2:P1}' -f $weighted, $probabilityTotal, $reportedMarketRate
