param([switch]$Write)
$ErrorActionPreference='Stop'
$culture=[System.Globalization.CultureInfo]::InvariantCulture
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$final=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-final.csv')
$effects=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-effects.csv')
$baseline=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-baseline.csv')
$labels=@($Plans.Keys)
$rate=$Treasury+$ERP
$weight=0d; $probability=0d
$schedules=[System.Collections.Generic.List[string]]::new()
$outcomes=[System.Collections.Generic.List[string]]::new()

function F([decimal]$N,[string]$Precision='0.000') { $N.ToString($Precision,$culture) }
function CloseTo([decimal]$Expected,[decimal]$Actual,[string]$What) {
    if ([math]::Abs($Expected-$Actual) -gt .000000001d) { throw "$What differs ($Expected expected, $Actual recorded)." }
}

foreach ($id in $labels) {
    $result=$final | Where-Object Id -eq $id
    $old=$baseline | Where-Object Id -eq $id
    $weightOfCase=$Plans[$id].Probability
    $probability+=$weightOfCase
    $amount=[math]::Round([decimal]$result.Value,2)
    $weight+=$amount*$weightOfCase
    $caseName=ConvertTo-Json $Plans[$id].Name -Compress
    $outcomes.Add('  {"name": '+$caseName+', "probability": '+(F $weightOfCase '0.00')+', "fair_value": '+(F $amount '0.00')+'}')
    $prior=[decimal]$old.Raw
    foreach($effect in @($effects | Where-Object Id -eq $id)) {
        CloseTo $prior ([decimal]$effect.RawBefore) "${id} change log chain"
        $prior=[decimal]$effect.RawAfter
    }
    CloseTo $prior ([decimal]$result.Raw) "${id} change log end"
    if ($id -eq 'E') { continue }
    $rows=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    $schedules.Add('#### '+$id)
    $schedules.Add('')
    $schedules.Add('| P | Capex | Cash interest | Reserve income | Cash tax | NI common | Net borrowing | Owner CF | Net property | Assets | Debt | Pref and NCI | Common book equity |')
    $schedules.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    [decimal]$explicit=0; [decimal]$factor=1
    foreach($row in $rows) {
        $factor*=1+$rate
        $owner=[decimal]$row.NICommon+[decimal]$row.DandA-[decimal]$row.Capex-[decimal]$row.WCInvestment-[decimal]$row.Other+[decimal]$row.Borrow
        $assets=[decimal]$row.Property+[decimal]$row.Cash+[decimal]$row.WorkingCapital+[decimal]$row.OtherAssets
        $capital=[decimal]$row.Debt+[decimal]$row.PrefAndNCI+[decimal]$row.CommonBook
        CloseTo $owner ([decimal]$row.OCF) "${id} P$($row.P) owner cash flow"
        CloseTo $assets $capital "${id} P$($row.P) balance sheet"
        $explicit+=$owner/$factor
        $rowValues=@($row.P,(F $row.Capex),(F $row.Interest),(F $row.ReserveIncome),(F $row.CashTax),(F $row.NICommon),(F $row.Borrow),(F $row.OCF),(F $row.Property),(F $row.Assets),(F $row.Debt),(F $row.PrefAndNCI),(F $row.CommonBook))
        $schedules.Add('| '+($rowValues -join ' | ')+' |')
    }
    $schedules.Add('')
    $g=[decimal]$result.G
    $terminalInvest=$g/[decimal]$result.R*[decimal]$result.NOPAT
    CloseTo $terminalInvest ([decimal]$result.TerminalInvestment) "${id} terminal reinvestment"
    $terminalOwner=[decimal]$result.TerminalNI-$terminalInvest+$L*$terminalInvest
    $termPV=$terminalOwner/($rate-$g)/$factor
    CloseTo $explicit ([decimal]$result.PVExplicit) "${id} explicit PV"
    CloseTo $termPV ([decimal]$result.PVTerminal) "${id} terminal PV"
    CloseTo (($explicit+$termPV+$Excess)/[decimal]$result.Shares) ([decimal]$result.Raw) "${id} raw fair value"
}

CloseTo 1d $probability 'Printed probability sum'
$json='['+[Environment]::NewLine+($outcomes -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $labels.Count) { throw 'JSON outcome count mismatch' }
[decimal]$jsonWeight=0; [decimal]$jsonProbability=0
for($i=0;$i -lt $labels.Count;$i++) {
    $row=$parsed[$i]; $id=$labels[$i]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON field mismatch' }
    if ($row.name -ne $Plans[$id].Name -or [decimal]$row.probability -ne $Plans[$id].Probability) { throw "JSON name or probability $id" }
    $jsonProbability+=[decimal]$row.probability
    $jsonWeight+=[decimal]$row.probability*[decimal]$row.fair_value
    $modelRow=$final | Where-Object Id -eq $id
    if ([decimal]$row.fair_value -ne [math]::Round([decimal]$modelRow.Value,2)) { throw "JSON model value $id" }
}
CloseTo 1d $jsonProbability 'JSON probability'
if ([math]::Round($weight,2) -ne [math]::Round($jsonWeight,2)) { throw 'JSON weighted value' }
if ($Write) {
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json')
    $schedules | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
}
"50 annual balances, cash flows, five terminals, six change chains and JSON verified. Printed weighted value = $(F $weight '0.00')"
$json
