$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions. Trailing revenue streams and pro forma interest are from the
# company investigation. Relative market sensitivities are judgment inputs.
$contractualRevenue = [decimal]739.192
$transactionRevenue = [decimal]400.369
$serviceRevenue = [decimal]20.073
$operatingIncome = [decimal]232.554
$grossInterest = [decimal]65.564
$incrementalAnnualInterest = [decimal]25.2
$contractualMarketSensitivity = [decimal]0.50
$transactionMarketSensitivity = [decimal]1.00
$serviceMarketSensitivity = [decimal]1.00
$treasury = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$halfPercent = [decimal]0.005
$analysesDirectory = Split-Path -Parent $PSScriptRoot
$descriptions = [ordered]@{
    'Embedded Renewals' = 'Installed records support renewals and measured price increases, while digital giving grows and Blackbaud pays down debt before refinancing.'
    'Workflow Expansion' = 'Paid automation wins fundraising, finance and school workflows, increasing subscription revenue and bringing more customer payments onto Blackbaud.'
    'CRM Displacement' = 'Repeatable migrations remove donor records and downstream payments, leaving a smaller franchise that stabilizes after product and cost reductions.'
    'Payments Unbundling' = 'Customers retain Blackbaud records while directing more gifts elsewhere or negotiating lower fees, partly offset by reduced processor costs.'
    'Trust Shock' = 'A severe security or service event triggers claims, delays and departures, while remediation and lender relief allow the core to recover.'
    'Credit Restructuring' = 'Weak cash generation or tighter lending leaves a funding gap, and a creditor-led transaction determines the recovery for common shareholders.'
    'VAT Repricing' = 'An adverse UK tax decision triggers prior-period charges and pricing concessions on affected services, while the local operation remains profitable.'
    'Public Funding Retreat' = 'Sustained cuts to grants and reimbursement reduce customer seats, add-on sales and payment activity while the installed software remains competitive.'
}

$culture = [System.Globalization.CultureInfo]::InvariantCulture
$review = Get-Content -Encoding utf8 -Raw -LiteralPath (Join-Path $analysesDirectory '03-refute.md')
$valuation = Get-Content -Encoding utf8 -Raw -LiteralPath (Join-Path $analysesDirectory '02-model.md')
$research = Get-Content -Encoding utf8 -Raw -LiteralPath (Join-Path $analysesDirectory '01-research.md')

function Format-Share([decimal]$value) {
    $format = if([math]::Abs($value) -lt 5){'N2'}else{'N0'}
    return '\$'+$value.ToString($format,$culture)
}

function Get-Sensitivities([string]$document) {
    $parts = [regex]::Split($document,'(?m)^#{2,3} Sensitivities\s*$')
    if($parts.Count -ne 2){throw 'Expected exactly one sensitivity section.'}
    $section = [regex]::Split($parts[1],'(?m)^#{2,3} ')[0]
    $rows = @{}
    foreach($row in [regex]::Matches($section,'(?m)^\| ([A-H]) \| \$?([0-9.]+) \| \$?([0-9.]+) \| \$?([0-9.]+) \| \$?([0-9.]+) \| *\r?$')) {
        $numbers = foreach($i in 2..5){[decimal]::Parse($row.Groups[$i].Value,$culture)}
        $rows.Add($row.Groups[1].Value,$numbers)
    }
    return $rows
}

$outcomeSection = [regex]::Split($review,'(?m)^\| ID \| Name \| Probability \| Per-share value \|\s*$')
if($outcomeSection.Count -ne 2){throw 'Expected exactly one final outcome table.'}
$rows = [regex]::Matches($outcomeSection[1],'(?m)^\| ([A-H]) \| ([A-Za-z ]+) \| (0\.\d+) \| \$([0-9.]+) \| *\r?$')
$jsonPattern = [regex]::Match($outcomeSection[1],'(?s)```json\s*(\[.*?\])\s*```')
$confirmed = ConvertFrom-Json -InputObject $jsonPattern.Groups[1].Value
if($rows.Count -ne 8 -or $confirmed.Count -ne $rows.Count){throw 'The final table and machine-readable outcome count must match.'}

$ratesByCase = Get-Sensitivities $valuation
$latest = Get-Sensitivities $review
foreach($id in $latest.Keys){$ratesByCase[$id] = $latest[$id]}
$valueRows = [System.Collections.Generic.List[string]]::new()
$valueRows.Add('| Outcome | Description | Probability | Value |')
$valueRows.Add('|---|---|---:|---:|')
$sensitivityRows = [System.Collections.Generic.List[string]]::new()
$sensitivityRows.Add('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$sensitivityRows.Add('|---|---:|---:|---:|---:|')
$sum = [decimal]0
$fairValue = [decimal]0
for($i=0;$i -lt $rows.Count;$i++) {
    $cells = $rows[$i].Groups
    $id = $cells[1].Value
    $name = $cells[2].Value
    $probability = [decimal]::Parse($cells[3].Value,$culture)
    $perShare = [decimal]::Parse($cells[4].Value,$culture)
    if($confirmed[$i].name -cne $name -or [decimal]$confirmed[$i].probability -ne $probability -or [decimal]$confirmed[$i].fair_value -ne $perShare){
        throw "The final table and machine-readable values differ for $name."
    }
    $sum += $probability
    $fairValue += $probability*$perShare
    $valueRows.Add("| $name | $($descriptions[$name]) | $($cells[3].Value) | $(Format-Share $perShare) |")
    $values = $ratesByCase[$id] | ForEach-Object { Format-Share $_ }
    if(@($values).Count -ne 4){throw "Expected four sensitivities for $name."}
    $sensitivityRows.Add("| $name | $($values -join ' | ') |")
}
if($sum -ne 1){throw 'Outcome probabilities must sum to one.'}

$revenue = $contractualRevenue+$transactionRevenue+$serviceRevenue
$weightedOperatingSensitivity = ($contractualRevenue*$contractualMarketSensitivity+$transactionRevenue*$transactionMarketSensitivity+$serviceRevenue*$serviceMarketSensitivity)/$revenue
$cashEarningsSensitivity = $operatingIncome/($operatingIncome-$grossInterest-$incrementalAnnualInterest)
$marketRate = $treasury+$equityRiskPremium*$weightedOperatingSensitivity*$cashEarningsSensitivity
$roundedMarketRate = [math]::Round($marketRate/$halfPercent,0,[MidpointRounding]::AwayFromZero)*$halfPercent

$financial = [regex]::Match($research,'(?ms)^\| Line \| TTM to Sep\. 30, 2026 .*?\r?\n\r?\n').Value.Trim()
$financialRows = [System.Collections.Generic.List[string]]::new()
$financialRows.Add('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |')
$financialRows.Add('|---|---:|---:|---:|---:|')
foreach($line in ($financial -split '\r?\n' | Select-Object -Skip 2)) {
    $cells = $line.Trim().Trim('|').Split('|').Trim()
    if($cells.Count -ne 5){throw 'Malformed financial history row.'}
    $cells[0] = $cells[0] -replace ' \([SD](, rounded)?\)$','' -replace '^D&A, cash-flow statement$','Depreciation and amortization' -replace '^PP&E cash capex$','Cash capex for property and equipment' -replace '^SBC, cash-flow statement$','Stock-based compensation'
    foreach($i in 1..4) {
        $numeric = [decimal]0
        if([decimal]::TryParse($cells[$i].Replace([char]0x2212,'-'),[Globalization.NumberStyles]::Number,$culture,[ref]$numeric)) {
            $cells[$i] = $numeric.ToString('N1',$culture)
        }
    }
    $financialRows.Add("| $($cells -join ' | ') |")
}
if($financialRows.Count -ne 18){throw 'Expected 16 historical financial lines.'}

$valueRows | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '04-report-outcomes.md')
$sensitivityRows | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '04-report-sensitivities.md')
$financialRows | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '04-report-financials.md')
"Fair value $(Format-Share $fairValue)"
"Market rate $($roundedMarketRate.ToString('P1',$culture))"
$valueRows
$financialRows
$sensitivityRows
