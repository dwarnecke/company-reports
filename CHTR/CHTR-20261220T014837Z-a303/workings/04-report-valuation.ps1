param([switch]$Save)
$ErrorActionPreference='Stop'

# Inputs for the market-rate estimate. The Charter equity beta is from
# Schwab Stock Research, CHTR Quote Details, snapshot dated December 10, 2026.
$TreasuryYield=[decimal]0.0498
$EquityRiskPremium=[decimal]0.0462
$CharterEquityBeta=[decimal]0.56
$MarketRateIncrement=[decimal]0.005
$RefutePath=Join-Path $PSScriptRoot '..\03-refute.md'
$ResearchPath=Join-Path $PSScriptRoot '..\01-research.md'

$refute=Get-Content -LiteralPath $RefutePath -Raw -Encoding UTF8
$research=Get-Content -LiteralPath $ResearchPath -Raw -Encoding UTF8
$outcomeSection=($refute -split '(?m)^## Outcome table\s*$')[1]
$outcomes=foreach($row in ($outcomeSection -split '\r?\n')){
    if($row -match '^\|\s*([A-F])\s*\|\s*([^|]+?)\s*\|\s*([0-9.]+)\s*\|\s*\$([0-9.,]+)\s*\|'){
        [pscustomobject]@{Key=$Matches[1];Name=$Matches[2];Probability=[decimal]$Matches[3];Value=[decimal]$Matches[4]}
    }
}
$sensitivitySection=($refute -split '(?m)^## Sensitivities\s*$')[1] -split '(?m)^## ' | Select-Object -First 1
$sensitivities=@{}
foreach($row in ($sensitivitySection -split '\r?\n')){
    if($row -match '^\|\s*([A-F])\s*\|'){
        $cells=$row.Trim('|').Split('|').Trim()
        $sensitivities[$cells[0]]=for($i=1;$i -le 4;$i++){[decimal]$cells[$i].TrimStart('$')}
    }
}
$financialSection=($research -split '(?m)^## Financials\s*$')[1] -split '(?m)^## ' | Select-Object -First 1
$totalProbability=[decimal]0
$weightedFairValue=[decimal]0
foreach($outcome in $outcomes){
    $totalProbability+=$outcome.Probability
    $weightedFairValue+=$outcome.Probability*$outcome.Value
}
if($outcomes.Count -ne 6 -or $totalProbability -ne 1.00 -or $sensitivities.Count -ne $outcomes.Count){
    throw 'The final outcome inputs are incomplete.'
}

function Display-Money([decimal]$Amount){
    $places=if([math]::Abs($Amount) -lt 5){2}else{0}
    '\$'+[math]::Round($Amount,$places,[MidpointRounding]::AwayFromZero).ToString("F$places")
}

$marketRate=$TreasuryYield+$CharterEquityBeta*$EquityRiskPremium
$marketRateDisplay=[math]::Round($marketRate/$MarketRateIncrement,0,[MidpointRounding]::AwayFromZero)*$MarketRateIncrement
$reportTables=[Collections.Generic.List[string]]::new()
$reportTables.Add(('Weighted fair value {0}. Market rate {1:P1}.' -f (Display-Money $weightedFairValue),$marketRateDisplay))
$reportTables.Add('')
$reportTables.Add('| Outcome | Probability | Value |')
$reportTables.Add('|---|---:|---:|')
foreach($outcome in $outcomes){
    $reportTables.Add(('| {0} | {1:P0} | {2} |' -f $outcome.Name,$outcome.Probability,(Display-Money $outcome.Value)))
}
$reportTables.Add('')
$reportTables.Add('| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |')
$reportTables.Add('|---|---:|---:|---:|---:|')
foreach($outcome in $outcomes){
    $cells=@($outcome.Name)+@($sensitivities[$outcome.Key] | ForEach-Object {Display-Money $_})
    $reportTables.Add('| '+($cells -join ' | ')+' |')
}
$reportTables.Add('')
$reportTables.Add('| Line | Trailing twelve months | Latest fiscal year 2025 | Prior fiscal year 2024 | Two fiscal years ago 2023 |')
$reportTables.Add('|---|---:|---:|---:|---:|')
foreach($row in ($financialSection -split '\r?\n')){
    if($row -match '^\|[^|]+\|\s*[0-9,(]+'){
        $cells=$row.Trim('|').Split('|').Trim()
        $values=for($i=1;$i -le 4;$i++){
            $amount=[decimal]($cells[$i] -replace '[,)]','' -replace '\(','-')
            [math]::Round($amount/1000,2,[MidpointRounding]::AwayFromZero).ToString('F2')
        }
        $reportTables.Add('| '+((@($cells[0])+$values) -join ' | ')+' |')
    }
}
if($Save){Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8 -Value $reportTables}
$reportTables
