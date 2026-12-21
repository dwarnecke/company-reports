$ErrorActionPreference = 'Stop'

$ResearchPath = Join-Path $PSScriptRoot '..\01-research.md'
$RefutePath = Join-Path $PSScriptRoot '..\03-refute.md'
$TablesPath = Join-Path $PSScriptRoot '04-report-tables.md'
$TreasuryYield = [decimal]0.0498
$EquityRiskPremium = [decimal]0.0462
$MarketRiskLoading = [decimal]1.20 # Judgment for systematic exposure, after recurring revenue and net cash.
$RepurchaseConsideration = [decimal]980.1
$SharesRepurchased = [decimal]4.597
$Descriptions = [ordered]@{
    'Suite Renewal' = 'Referrals, direct sales, free accounts and AI discovery restore acquisition while established customers renew and selectively add Hubs and agents.'
    'Agent Monetization' = 'Customers repeatedly pay HubSpot agents to do work previously done by staff or outside providers, generating more revenue than lost seats.'
    'Vendor Consolidation' = 'Larger growth companies choose HubSpot as their core CRM and replace specialized applications, transferring existing software budgets to the suite.'
    'Inbound Erosion' = 'AI answers and intermediaries permanently weaken low-cost customer acquisition, alternative channels recover part of the loss, and deeply embedded accounts renew.'
    'Workflow Commoditization' = 'Easier workflow migration weakens renewals and pricing in established accounts, so HubSpot cuts back to the products it can sell profitably.'
    'Execution Fracture' = 'Disruption from simultaneous organizational, partner and pricing changes weakens sales and implementation before management resets incentives and focuses on profitable accounts.'
    'Trust Break' = 'A major data or agent incident interrupts deployments and damages renewals, and HubSpot rebuilds with tighter controls and higher compliance costs.'
    'Creditor Restructuring' = 'Exceptional liabilities or sustained losses exhaust liquidity despite cuts and halted buybacks, leading to a creditor-controlled sale or restructuring.'
    'Interface Displacement' = 'Customers keep HubSpot as their system of record but move daily work to external agents, limiting paid seat and native-agent expansion.'
}

function Format-ShareValue([decimal]$Value) {
    if ([math]::Abs($Value) -lt 5) { return '\$' + $Value.ToString('F2') }
    return '\$' + [math]::Round($Value, 0, [MidpointRounding]::AwayFromZero).ToString('F0')
}

$RefuteText = Get-Content -LiteralPath $RefutePath -Encoding UTF8 -Raw
$FinalOutcomeText = ($RefuteText -split '(?m)^## Outcome table\s*$')[-1]
$OutcomeRows = [regex]::Matches($FinalOutcomeText, '(?m)^\| ([A-I]) \| ([^|]+?) \| ([\d.]+) \| \$([\d.]+) \|')
$SensitivityText = ($RefuteText -split '(?m)^## Sensitivities\s*$')[1] -split '(?m)^## Change log\s*$' | Select-Object -First 1
$SensitivityRows = [regex]::Matches($SensitivityText, '(?m)^\| ([A-I]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| (?:\$([\d.]+)|[^$|]+) \|')
if ($OutcomeRows.Count -ne $Descriptions.Count -or $SensitivityRows.Count -ne $OutcomeRows.Count) {
    throw 'The final outcome or sensitivity set is incomplete.'
}

$ProbabilityTotal = [decimal]0
$WeightedValue = [decimal]0
$Names = @{}
$OutcomeTable = foreach ($Row in $OutcomeRows) {
    $Id = $Row.Groups[1].Value
    $Name = $Row.Groups[2].Value
    $Probability = [decimal]$Row.Groups[3].Value
    $Value = [decimal]$Row.Groups[4].Value
    $Names[$Id] = $Name
    $ProbabilityTotal += $Probability
    $WeightedValue += $Probability * $Value
    "| $Name | $($Descriptions[$Name]) | $($Probability.ToString('F2')) | $(Format-ShareValue $Value) |"
}
if ($ProbabilityTotal -ne 1) { throw 'The final probabilities do not sum to one.' }

$MarketRate = [math]::Round(($TreasuryYield + $MarketRiskLoading * $EquityRiskPremium) * 200, 0) / 200
$SensitivityTable = foreach ($Row in $SensitivityRows) {
    $Name = $Names[$Row.Groups[1].Value]
    $Figures = for ($Column = 2; $Column -le 5; $Column++) {
        if ($Row.Groups[$Column].Success) { Format-ShareValue ([decimal]$Row.Groups[$Column].Value) } else { [char]0x2014 }
    }
    "| $Name | $($Figures -join ' | ') |"
}

$ResearchText = Get-Content -LiteralPath $ResearchPath -Encoding UTF8 -Raw
$FinancialBlock = (($ResearchText -split '(?m)^### Financials\s*$')[1] -split '(?m)^### Segments\s*$')[0]
$FinancialTable = foreach ($Line in ($FinancialBlock -split '\r?\n' | Where-Object { $_ -match '^\| .+ \| -?[\d,]+\.\d+ \|' })) {
    $Cells = $Line.Trim('|').Split('|').Trim()
    $Figures = $Cells[1..4] | ForEach-Object { ([decimal]($_ -replace ',', '')).ToString('N1') }
    $Label = $Cells[0] -replace ' \(D\)$','' -replace 'D&A', 'depreciation and amortization' -replace 'PP&E capex', 'property and equipment capital expenditure' -replace 'PP&E', 'property and equipment spending' -replace 'SBC', 'stock-based compensation'
    $Label = $Label.Substring(0,1).ToUpperInvariant() + $Label.Substring(1)
    "| $Label | $($Figures -join ' | ') |"
}
if ($FinancialTable.Count -ne 18) { throw 'The financials table is incomplete.' }

$Output = @(
    '## Valuation Summary'
    ''
    "Weighted fair value is **$(Format-ShareValue $WeightedValue) per share**, based on the probabilities and values below."
    ''
    '| Outcome | Description | Probability | Value |'
    '|---|---|---:|---:|'
    $OutcomeTable
    ''
    '## Business Segments'
    ''
    'HubSpot reports one customer-platform segment, with subscription fees driven by tiers, seats and contacts, metered AI usage, and smaller fees from onboarding, training and payments.'
    ''
    '## Competitive Moat'
    ''
    '| Bucket | Moat | Benefit | Barrier | Durability class | End condition |'
    '|---|---|---|---|---|---|'
    '| Customer captivity | Embedded workflows and records | Stronger renewal and expansion economics | Rebuild live automations, integrations, permissions and team routines | Outcome-dependent | Routine, low-disruption migration of configured accounts |'
    ''
    '## Financial Analysis'
    ''
    '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
    '|---|---:|---:|---:|---:|'
    $FinancialTable
    ''
    '## Risks'
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    $SensitivityTable
)

$Output | Set-Content -LiteralPath $TablesPath -Encoding UTF8
$Output
'Market rate: {0:P1}' -f $MarketRate
'Exact probability: {0:F2}. Exact weighted value: {1:F4}.' -f $ProbabilityTotal,$WeightedValue
'Buyback consideration per share: {0:F2}.' -f ($RepurchaseConsideration / $SharesRepurchased)
