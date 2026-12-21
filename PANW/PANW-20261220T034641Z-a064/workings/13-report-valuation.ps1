$ErrorActionPreference = 'Stop'
$discountInputs = @{
    TreasuryYield = 0.0498
    EquityPremium = 0.0462
    OperatingMarketSensitivity = 1.0
    FundedDebt = 1.100
    InvestedCapital = 20.006
    NormalTaxRate = 0.25
}
$caseSummary = [ordered]@{
    'Platform Adoption' = 'Installed customers renew and consolidate adjacent security spending with PANW, expanding SASE, Cortex and Idira while adding observability alongside security.'
    'AI Control Layer' = 'Enterprises operating agents across models and clouds pay PANW separately for independent runtime security, privileged identity controls and observability.'
    'Native Bundle Displacement' = 'Cloud and endpoint bundles absorb new security spending, portable telemetry weakens Cortex, and PANW retains installations that justify specialist pricing.'
    'Integration Retrenchment' = 'Contract changes and product integration disrupt acquired businesses, prompting PANW to pause large deals and retain or sell viable operations.'
    'Trust Break' = 'A material breach or product failure prompts customers to diversify, reducing collections and renewals while remediation preserves a smaller franchise.'
    'Formal Restructuring' = 'Severe liabilities and collapsing renewal receipts exhaust available funding, leaving creditors to restructure the company or sell its remaining assets.'
}
function Format-ShareValue([decimal]$price) {
    $precision = if([math]::Abs($price) -lt 5){2}else{0}
    $format = if($precision -eq 2){'0.00'}else{'0'}
    return '\'+[char]36+[math]::Round($price,$precision,[MidpointRounding]::AwayFromZero).ToString($format,[cultureinfo]::InvariantCulture)
}

$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md') -Raw -Encoding UTF8
$finalOutcomeSection = ($refute -split '(?m)^## Outcome table\s*$',2)[1]
$outcomes = foreach($match in [regex]::Matches($finalOutcomeSection,'(?m)^\| [A-F] \| ([^|]+) \| ([0-9.]+) \| \x24([0-9.]+) \|')) {
    [pscustomobject]@{Name=$match.Groups[1].Value.Trim(); Probability=[decimal]$match.Groups[2].Value; Value=[decimal]$match.Groups[3].Value}
}
if($outcomes.Count -ne $caseSummary.Count){throw 'Expected six outcomes from the final Markdown table.'}
$weighted = [decimal]0
$weight = [decimal]0
foreach($case in $outcomes){
    $weighted += $case.Probability*$case.Value
    $weight += $case.Probability
}
if($weight -ne 1){throw 'Probabilities do not sum to one.'}
$bookEquity = $discountInputs.InvestedCapital-$discountInputs.FundedDebt
$equitySensitivity = $discountInputs.OperatingMarketSensitivity*(1+(1-$discountInputs.NormalTaxRate)*$discountInputs.FundedDebt/$bookEquity)
$marketRate = $discountInputs.TreasuryYield+$discountInputs.EquityPremium*$equitySensitivity
$roundedMarketRate = [math]::Round($marketRate/.005,0,[MidpointRounding]::AwayFromZero)*.005
$rows = [System.Collections.Generic.List[string]]::new()
$rows.Add('Weighted fair value '+(Format-ShareValue $weighted)+' per share.')
$rows.Add(('Market rate {0:P1}' -f $roundedMarketRate))
$rows.Add('')
$rows.Add('| Outcome | Description | Probability | Value |')
$rows.Add('|---|---|---:|---:|')
foreach($case in $outcomes) {
    $rows.Add(('| {0} | {1} | {2:0.00} | {3} |' -f $case.Name,$caseSummary[$case.Name],$case.Probability,(Format-ShareValue $case.Value)))
}
$rows.Add('')
$rows.Add('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$rows.Add('|---|---:|---:|---:|---:|')
$sensitivitySection=(($refute -split '(?m)^## Sensitivities\s*$',2)[1] -split '(?m)^## Change log\s*$',2)[0]
$sensitivityRows=[regex]::Matches($sensitivitySection,'(?m)^\| [A-E] \| \x24([0-9.]+) \| \x24([0-9.]+) \| \x24([0-9.]+) \| \x24([0-9.]+) \|')
if($sensitivityRows.Count -ne 5){throw 'Expected five final operating sensitivities.'}
for($i=0;$i -lt $sensitivityRows.Count;$i++) {
    $values = for($k=1;$k -le 4;$k++){Format-ShareValue ([decimal]$sensitivityRows[$i].Groups[$k].Value)}
    $rows.Add('| '+$outcomes[$i].Name+' | '+($values -join ' | ')+' |')
}
$originalModel = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\02-model.md') -Raw -Encoding UTF8
if($originalModel -notmatch '(?m)^\| F \| 0\.00 \| 0\.00 \| 0\.00 \| 0\.00 \|'){throw 'Formal Restructuring zero sensitivities are missing.'}
$rows.Add('| Formal Restructuring | '+((1..4|ForEach-Object {Format-ShareValue 0}) -join ' | ')+' |')
$rows|Set-Content -LiteralPath (Join-Path $PSScriptRoot '13-report-valuations.md') -Encoding UTF8
$rows
'Unrounded weighted value {0:F5}. Unrounded estimated market rate {1:P4}.' -f $weighted,$marketRate
