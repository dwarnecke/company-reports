$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Nominal 10-year Treasury par yield, December 18, and Damodaran monthly ERP,
# December 1, trailing 12 months with adjusted payout.
$RiskFree = 0.0498
$MarketPremium = 0.0462
$DecemberDividend = 0.05
$ExDividendDate = '2026-12-01'
$InitialTradingEnds = '2026-10-08'
$CompanyEvents = @('2026-10-09','2026-10-12','2026-10-21','2026-10-22','2026-11-12','2026-11-13')
$PriceFile = Join-Path $PSScriptRoot '04-report-market-prices.csv'
$OutcomeFile = Join-Path (Split-Path $PSScriptRoot) '03-refute.md'
$TableFile = Join-Path $PSScriptRoot '04-report-tables.md'

function Get-Beta($Rows) {
    $MeanShare = ($Rows | Measure-Object -Property Share -Average).Average
    $MeanIndex = ($Rows | Measure-Object -Property Index -Average).Average
    $CovarianceSum = 0.0
    $VarianceSum = 0.0
    foreach ($Row in $Rows) {
        $CovarianceSum += ($Row.Share-$MeanShare)*($Row.Index-$MeanIndex)
        $VarianceSum += [math]::Pow($Row.Index-$MeanIndex,2)
    }
    return $CovarianceSum/$VarianceSum
}

function Get-ClosingPairs($Rows) {
    for ($i=1; $i -lt $Rows.Count; $i++) {
        $Current = $Rows[$i]
        $Previous = $Rows[$i-1]
        $Dividend = if ($Current.Date -eq $ExDividendDate) { $DecemberDividend } else { 0.0 }
        [pscustomobject]@{
            Date=$Current.Date
            Share=(([double]$Current.CortevaClose+$Dividend)/[double]$Previous.CortevaClose)-1
            Index=([double]$Current.SP500Close/[double]$Previous.SP500Close)-1
        }
    }
}

$Closing = @(Import-Csv -LiteralPath $PriceFile | Sort-Object Date)
if($Closing[0].Date -ne '2026-10-01' -or $Closing.Count -lt 55){throw 'The post-spin series is incomplete.'}
$Paired = @(Get-ClosingPairs $Closing)
$Core = @($Paired | Where-Object { $_.Date -gt $InitialTradingEnds -and $_.Date -notin $CompanyEvents })
$Beta = Get-Beta $Core
$AllBeta = Get-Beta $Paired
$Indicated = $RiskFree+$Beta*$MarketPremium
$MarketRate = [math]::Round($Indicated/0.005,0,[MidpointRounding]::AwayFromZero)*0.005

$Report = Get-Content -Raw -Encoding UTF8 -LiteralPath $OutcomeFile
$Json = [regex]::Matches($Report,'(?s)```json\s*(\[.*?\])\s*```')
if($Json.Count -ne 1){throw 'Expected one outcome array.'}
$Outcomes = $Json[0].Groups[1].Value | ConvertFrom-Json
$Probability = 0d
$FairValue = 0d
foreach($Outcome in $Outcomes){
    $Probability += [decimal]$Outcome.probability
    $FairValue += [decimal]$Outcome.probability*[decimal]$Outcome.fair_value
}
if($Probability -ne 1d){throw 'The probabilities must total one.'}

function Format-PerShare([decimal]$Amount){
    $Places = if($Amount -lt 5d){2}else{0}
    $Rounded = [math]::Round($Amount,$Places,[MidpointRounding]::AwayFromZero)
    return '\$'+$Rounded.ToString("F$Places",[System.Globalization.CultureInfo]::InvariantCulture)
}

$Table = Get-Content -Encoding UTF8 -LiteralPath $TableFile
$SensitivitySection = [regex]::Match($Report,'(?s)## Sensitivities\b(.*?)## Change log\b').Groups[1].Value
for($i=0;$i -lt $Outcomes.Count;$i++){
    $Outcome = $Outcomes[$i]
    $Name = [regex]::Escape($Outcome.name)
    $SummaryRows = @($Table | Where-Object {$_ -match "^\| $Name \|"})
    if($SummaryRows.Count -ne 2){throw "Expected summary and sensitivity rows for $Name"}
    $SummaryColumns = $SummaryRows[0].Split('|').Trim()
    if($SummaryColumns[4] -ne (Format-PerShare $Outcome.fair_value) -or [decimal]$SummaryColumns[3] -ne [decimal]$Outcome.probability){
        throw "Wrong displayed outcome for $Name"
    }
    $Id = [char](65+$i)
    $SourceRow = [regex]::Match($SensitivitySection,"(?m)^\| $Id \|[^`r`n]+$").Value
    if(-not $SourceRow){throw "Missing source sensitivity for $Name"}
    $SourceColumns = $SourceRow.Split('|').Trim()
    $SensitivityColumns = $SummaryRows[1].Split('|').Trim()
    for($j=2;$j -le 5;$j++){
        $Expected = Format-PerShare ([decimal]($SourceColumns[$j].TrimStart('$')))
        if($SensitivityColumns[$j] -ne $Expected){throw "Wrong displayed sensitivity for $Name"}
    }
}
$Summary = @(
    "Matched span $($Closing[0].Date) to $($Closing[-1].Date); pairs $($Paired.Count) inclusive and $($Core.Count) normal trading observations",
    "Whole period beta $($AllBeta.ToString('F6')); post-spin ordinary trading beta $($Beta.ToString('F6'))",
    "Indicated rate $($Indicated.ToString('P5')); market rate $($MarketRate.ToString('P1'))",
    "Weighted fair value $FairValue; displayed $(Format-PerShare $FairValue); probability $Probability",
    'All displayed outcome values, probabilities and sensitivities reconcile to the source report.'
)
$Summary | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-market-rate.md')
$Summary
