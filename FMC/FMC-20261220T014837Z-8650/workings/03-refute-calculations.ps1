# Cash-principal and liquidation corrections to the frozen model.
$ErrorActionPreference = 'Stop'
$principalAdditions = @(43.7,1.3,0.1)
$filedTradeAndOtherPayables = 723.9
$probabilities = [ordered]@{A=.35;B=.20;C=.20;D=.05;E=.15;F=.05}
$before = [ordered]@{A=14.67;B=26.00;C=0.00;D=4.34;E=0.00;F=13.87}
$model = Join-Path $PSScriptRoot '02-model-owner-cash-flow.ps1'
$prefix = '03-refute'
$principal = ($principalAdditions | Measure-Object -Sum).Sum
$baseline = @(& $model)
$revised = @(& $model -OpeningPrincipalBridge $principal -LiquidationTradeClaims $filedTradeAndOtherPayables -TablePrefix $prefix -SaveTables)
$constants = $revised[0] | ConvertFrom-Json
$sens = $revised[-1] | ConvertFrom-Json
$schedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "$prefix-schedules.csv")
$priorUnrounded = ($baseline[0] | ConvertFrom-Json).WeightedFairValue
$reorg = $revised[5] | ConvertFrom-Json

function Get-PrintedValue([double]$v) { [math]::Round([decimal]$v,2,[MidpointRounding]::AwayFromZero) }
function Format-Price([decimal]$v) { $v.ToString('0.00',[cultureinfo]::InvariantCulture) }

$weighted = [decimal]0
$weightSum = [decimal]0
$statuses = foreach($s in $sens) {
    $value = Get-PrintedValue $s.Base
    $p = [decimal]$s.Weight
    if($p -ne [decimal]$probabilities[$s.ID]){throw "Weight mismatch for $($s.ID)"}
    $weighted += $p*$value
    $weightSum += $p
    [pscustomobject]@{
        ID=$s.ID; Name=$s.Name; Probability=$p; Before=[decimal]$before[$s.ID]; Value=$value
        Raw=(Get-PrintedValue $s.BaseUnfloored); Low=(Get-PrintedValue $s.LowRate); High=(Get-PrintedValue $s.HighRate)
        NoBorrow=(Get-PrintedValue $s.NoBorrow); Peak=(Get-PrintedValue $s.Peak)
    }
}
if($weightSum -ne 1){throw 'Weight sum must equal one.'}
$head = [pscustomobject]@{
    Principal=$constants.OpeningDebtPrincipal; BookL=$constants.L; OpenCash=$constants.OpenCash
    OpenTrade=$constants.OpenTrade; OpenCommon=$constants.OpenCommon; Excess=$constants.Excess
    WeightedUnrounded=$constants.WeightedFairValue; WeightedPrinted=$weighted; FairValue=(Get-PrintedValue $weighted)
    ChangeFromPrevious=(Get-PrintedValue $weighted)-(Get-PrintedValue $priorUnrounded); ProportionalTerminal=$constants.WeightedIfTerminalDebtGrowsAtG
}
if((Get-PrintedValue $head.WeightedUnrounded) -ne $head.FairValue){throw 'Final weighted rounding differs between printed and full values.'}
if($schedules.Count -ne 50){throw 'Expected 50 going-concern periods.'}
foreach($row in $schedules){if([math]::Abs([double]$row.BalanceCheck) -gt 0.00001){throw "Balance check failed $($row.ID) $($row.P)"}}
$jsonLines = @('[')
for($i=0;$i -lt $statuses.Count;$i++){
    $s=$statuses[$i]
    $quotedName=ConvertTo-Json -InputObject $s.Name -Compress
    $separator=if($i -eq $statuses.Count-1){''}else{','}
    $jsonLines += ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}{3}' -f $quotedName,(Format-Price $s.Probability),(Format-Price $s.Value),$separator)
}
$jsonLines+=']'
$jsonLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Encoding UTF8
$parsed = ($jsonLines -join [Environment]::NewLine) | ConvertFrom-Json
$parsedWeight = [decimal]0
$parsedValue = [decimal]0
foreach($entry in $parsed){ $parsedWeight += [decimal]$entry.probability; $parsedValue += [decimal]$entry.probability*[decimal]$entry.fair_value }
if($parsedWeight -ne 1 -or (Get-PrintedValue $parsedValue) -ne $head.FairValue){throw 'JSON and published value disagree.'}

$head | ConvertTo-Json -Compress
$statuses | ConvertTo-Json -Compress
$reorg | ConvertTo-Json -Compress
$revised[1..6]
foreach($p in @(1,2)) {
    $weightedRevenue=0.0; $weightedNI=0.0; $coverage=0.0
    foreach($row in ($schedules | Where-Object {$_.P -eq $p})){
        $w=$probabilities[$row.ID]
        $weightedRevenue += $w*[double]$row.Sales
        $weightedNI += $w*[double]$row.NetIncome
        $coverage += $w
    }
    $a=$schedules | Where-Object {$_.ID -eq 'A' -and $_.P -eq $p}
    [pscustomobject]@{P=$p;GoingConcernWeight=$coverage;UnconditionalModeledRevenue=$weightedRevenue;UnconditionalModeledNI=$weightedNI
       ConditionalRevenue=$weightedRevenue/$coverage;ConditionalNI=$weightedNI/$coverage
       ConditionalEPS=$weightedNI/$coverage/156.0;ARevenue=[double]$a.Sales;ANI=[double]$a.NetIncome;AEPS=[double]$a.NetIncome/156.0} | ConvertTo-Json -Compress
}
$schedules | Where-Object {$_.P -eq 1} | Select-Object ID,Sales,EBIT,Interest,CashTax,NetIncome,Capex,DA,WCInvestment,OtherInvestment,Investment,NetBorrowing,OwnerCash,Debt,Capital,Common,TradeWC,Productive | ConvertTo-Json -Compress
$jsonLines
