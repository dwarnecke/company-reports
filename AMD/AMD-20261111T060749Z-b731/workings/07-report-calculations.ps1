$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# AMD report-stage presentation calculations. USD millions except per-share values.
# Inputs are the final Review schedules and values; no operating assumption is changed.
$reviewOutput = . (Join-Path $PSScriptRoot '06-review-recompute.ps1')
$reviewOutput = $null

function Report-Pow([decimal]$Base,[int]$Exponent) {
    $value=[decimal]1
    if($Exponent -gt 0){1..$Exponent | ForEach-Object {$value*=$Base}}
    return $value
}

if((Report-Pow ([decimal]'1.1') 2) -ne [decimal]'1.21'){throw 'Decimal power test failed'}

$weighted=[decimal]0
foreach($result in $ReviewResults){$weighted += $result.Probability*$result.Value.PerShare}
"KNOWN TEST|1.1^2=$(Report-Pow ([decimal]'1.1') 2)"
"WEIGHTED|$weighted"

foreach($result in $ReviewResults){
    $v=$result.Value
    "BRIDGE|$($result.ID)|PVFlows=$($v.PVFlows)|PVTerminal=$($v.PVTerminal)|Excess=$($v.ExcessAssets)|Unfloored=$($v.Unfloored)|PerShare=$($v.PerShare)"
    foreach($period in @(1,5,10)){
        $row=$result.Model.Rows[$period-1]
        $margin=if($row.Revenue -ne 0){$row.OwnerCash/$row.Revenue}else{[decimal]0}
        $pv=$row.OwnerCash/(Report-Pow ([decimal]1+$Hurdle) $period)
        "KEY|$($result.ID)|P$period|Revenue=$($row.Revenue)|OwnerCash=$($row.OwnerCash)|Margin=$margin|PV=$pv"
    }
    if($result.Outcome.DefaultPeriod -eq 0){
        $terminalRevenue=$v.TerminalRevenue
        $terminalMargin=$v.TerminalCash/$terminalRevenue
        $reinvestmentRate=if($v.TerminalNOPAT -ne 0){$v.CorrectedNetInvestment/$v.TerminalNOPAT}else{[decimal]0}
        $returnOnNewCapital=if($v.CorrectedNetInvestment -ne 0){$result.Outcome.TerminalGrowth*$v.TerminalNOPAT/$v.CorrectedNetInvestment}else{[decimal]0}
        "TERMINAL|$($result.ID)|Revenue=$terminalRevenue|OwnerCash=$($v.TerminalCash)|Margin=$terminalMargin|PVCapitalized=$($v.PVTerminal)|Growth=$($result.Outcome.TerminalGrowth)|ReinvestmentRate=$reinvestmentRate|RONIC=$returnOnNewCapital"
    } else {
        "TERMINAL|$($result.ID)|none"
    }
}

$roundedWeighted=[decimal]'0.30'*[decimal]'286.43'+[decimal]'0.37'*[decimal]'150.12'+[decimal]'0.21'*[decimal]'69.33'+[decimal]'0.10'*[decimal]'11.55'+[decimal]'0.02'*[decimal]'0'
"ROUNDED TABLE WEIGHTED|$roundedWeighted"
