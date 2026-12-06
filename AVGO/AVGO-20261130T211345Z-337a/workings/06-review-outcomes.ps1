# Review inputs for Broadcom at 30 November 2026. Amounts and shares are in billions.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$runFolder = Split-Path -Parent $PSScriptRoot
[decimal]$filedPrincipal = 61.079         # Broadcom August 10-Q, Note 6
[decimal]$filedCarryingDebt = 59.419       # Broadcom August 10-Q, Note 6
[decimal]$filedRemainingMaturities = 2.252 # Broadcom August 10-Q, Note 6, rest of FY2026
[decimal]$filedFacilitySize = 7.500       # Broadcom August 10-Q, Note 6, revolving facility
[decimal]$outstandingShares = 4.773629865 # Broadcom August 10-Q, cover, 28 August
[decimal]$dilutedAwardEffect = 0.121      # Broadcom August 10-Q, Note 5, August quarter
[decimal]$yield = 0.0493                  # U.S. Treasury nominal 10-year par yield, 30 November
[decimal]$premium = 0.0441                # Damodaran adjusted payout premium, 1 November
[decimal]$probabilityTolerance = 0.000000001
$invariant = [System.Globalization.CultureInfo]::InvariantCulture

function Assert-Equal($Actual, $Expected, [string]$Label) {
    if ($Actual -cne $Expected) { throw "$Label differs. Expected $Expected, obtained $Actual." }
}

function Get-Cents([decimal]$Value) {
    [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    [decimal]$factor = 1
    [decimal]$periodFactor = 1 / (1 + $Rate)
    for ($period = 0; $period -lt $Periods; $period++) { $factor *= $periodFactor }
    $factor
}

# Known cash flow of 121 discounted for two annual periods at 10% gives 100.
Assert-Equal (Get-Cents ([decimal]121 * (Get-DiscountFactor 0.10 2))) 100 'Known discount check'

[decimal]$rate = $yield + $premium
[decimal]$shareCount = $outstandingShares + $dilutedAwardEffect
Assert-Equal $rate $discountRate 'Discount rate source inputs'
Assert-Equal $shareCount $shares 'Diluted share proxy'
Assert-Equal $filedRemainingMaturities ([decimal]$bridgeQ4.PrincipalPaid) 'R1 maturity assumption'
Assert-Equal ($valuationDate.AddYears($restructuring.Period)) ([datetime]'2028-11-30') 'F recovery date'
Assert-Equal ([decimal]$restructuring.EmergencyRevolver) $filedFacilitySize 'Scenario full revolver draw'

[decimal]$estatePrincipal = $filedPrincipal - $filedRemainingMaturities
[decimal]$oldDebt = $filedCarryingDebt - $filedRemainingMaturities
[decimal]$semiconductorProceeds = [decimal]$restructuring.SemiEBITDA * [decimal]$restructuring.SemiSaleMultiple
[decimal]$softwareProceeds = [decimal]$restructuring.SoftwareEBITDA * [decimal]$restructuring.SoftwareSaleMultiple
[decimal]$proceeds = $semiconductorProceeds + $softwareProceeds + [decimal]$restructuring.CashRecovery
[decimal]$otherClaims = [decimal]$restructuring.EmergencyRevolver + [decimal]$restructuring.NetGuaranteeClaims +
    [decimal]$restructuring.OtherContractClaims + [decimal]$restructuring.AdminClaims
[decimal]$allClaims = $estatePrincipal + $otherClaims
[decimal]$oldClaims = $oldDebt + $otherClaims
[decimal]$shortfall = $proceeds - $allClaims
[decimal]$oldShortfall = $proceeds - $oldClaims
[decimal]$factor = Get-DiscountFactor $rate $restructuring.Period
[decimal]$presentResidual = $shortfall * $factor
[decimal]$rawValue = $presentResidual / $shareCount
[decimal]$oldRawValue = $oldShortfall * $factor / $shareCount
[decimal]$floor = [Math]::Max([decimal]0, $rawValue)
[decimal]$oldFloor = [Math]::Max([decimal]0, $oldRawValue)
[decimal]$weightedEffect = [decimal]$restructuring.Probability * ($floor - $oldFloor)

function Get-OutcomeTable([string]$Document) {
    $section = [regex]::Match($Document, '(?ms)^## Outcome table\s*$(?<body>.*?)(?=^## |\z)')
    if (!$section.Success) { throw 'Outcome table heading missing.' }
    $rows = [regex]::Matches($section.Groups['body'].Value,
        '(?m)^\| (?<id>[A-Z]) \| (?<name>[^|]+?) \| (?<probability>[0-9]+\.[0-9]+) \| \$(?<value>[0-9,.]+) \|[ \t]*\r?$')
    foreach ($item in $rows) {
        [pscustomobject]@{
            Id = $item.Groups['id'].Value
            Name = $item.Groups['name'].Value
            Probability = [decimal]::Parse($item.Groups['probability'].Value, $invariant)
            Value = [decimal]::Parse($item.Groups['value'].Value, $invariant)
        }
    }
}

$weighText = Get-Content -LiteralPath (Join-Path $runFolder '02-weigh.md') -Raw -Encoding UTF8
$modelText = Get-Content -LiteralPath (Join-Path $runFolder '03-model.md') -Raw -Encoding UTF8
$refuteText = Get-Content -LiteralPath (Join-Path $runFolder '04-refute.md') -Raw -Encoding UTF8
$compareText = Get-Content -LiteralPath (Join-Path $runFolder '05-compare.md') -Raw -Encoding UTF8
$modelRows = @(Get-OutcomeTable $modelText)
$refuteRows = @(Get-OutcomeTable $refuteText)
$rows = @(Get-OutcomeTable $compareText)
Assert-Equal $rows.Count 6 'Outcome count'
Assert-Equal $modelRows.Count $rows.Count 'Model row count'
Assert-Equal $refuteRows.Count $rows.Count 'Refute row count'
Assert-Equal @($rows.Id | Select-Object -Unique).Count $rows.Count 'Unique outcome IDs'
Assert-Equal @($rows.Name | Select-Object -Unique).Count $rows.Count 'Unique outcome names'

[decimal]$sum = 0
[decimal]$weightedPrinted = 0
for ($index = 0; $index -lt $rows.Count; $index++) {
    $row = $rows[$index]
    foreach ($field in @('Id', 'Name', 'Probability', 'Value')) {
        Assert-Equal $row.$field $modelRows[$index].$field "Model $($row.Id) $field"
        Assert-Equal $row.$field $refuteRows[$index].$field "Refute $($row.Id) $field"
    }
    $weighPattern = '(?m)^\| ' + $row.Id + ' \| ' + [regex]::Escape($row.Name) + ' \| [^|]+ \| (?<p>[0-9.]+) \|'
    $weigh = [regex]::Match($weighText, $weighPattern)
    if (!$weigh.Success) { throw "No Weigh outcome for $($row.Id)." }
    Assert-Equal $row.Probability ([decimal]::Parse($weigh.Groups['p'].Value, $invariant)) "Weigh odds $($row.Id)"
    [decimal]$step = 0.05
    if ($row.Probability -lt [decimal]0.10) { $step = 0.01 }
    Assert-Equal ($row.Probability % $step) 0 "Probability steps for $($row.Id)"
    $sum += $row.Probability
    $weightedPrinted += $row.Probability * $row.Value
}
if ([Math]::Abs($sum - [decimal]1) -gt $probabilityTolerance) { throw "Invalid probability sum $sum." }

$refuteApplied = [regex]::Matches($refuteText, '(?m)^\| R\d+ \|[^\r\n]*\| (?:Confirmed|Partly confirmed), applied \|')
Assert-Equal $refuteApplied.Count 1 'Applied Refute finding count'
Assert-Equal ([regex]::Matches($compareText, '(?m)^\| C\d+ \|[^\r\n]*\| Confirmed \|').Count) 0 'Adopted Compare finding count'
$findingLog = [regex]::Match($refuteText, '\| R1 \| F \| (?<oldP>[0-9.]+) \u2192 (?<newP>[0-9.]+) \| \$(?<old>[0-9.]+) \u2192 \$(?<new>[0-9.]+) after the floor\. Unfloored \u2212\$(?<oldRaw>[0-9.]+) \u2192 \u2212\$(?<newRaw>[0-9.]+)\.')
if (!$findingLog.Success) { throw 'R1 before and after change log missing.' }
Assert-Equal ([decimal]$findingLog.Groups['oldP'].Value) ([decimal]$restructuring.Probability) 'R1 old probability'
Assert-Equal ([decimal]$findingLog.Groups['newP'].Value) ([decimal]$restructuring.Probability) 'R1 new probability'
Assert-Equal $oldFloor ([decimal]$findingLog.Groups['old'].Value) 'R1 old floored value'
Assert-Equal $floor ([decimal]$findingLog.Groups['new'].Value) 'R1 new floored value'
Assert-Equal (Get-Cents $oldRawValue) (-[decimal]$findingLog.Groups['oldRaw'].Value) 'R1 old unfloored value'
Assert-Equal (Get-Cents $rawValue) (-[decimal]$findingLog.Groups['newRaw'].Value) 'R1 new unfloored value'
Assert-Equal (Get-Cents $weightedEffect) 0 'R1 weighted effect'
$estateRow = $rows | Where-Object Id -eq 'F'
Assert-Equal $estateRow.Value $floor 'F final value'

$weightMatch = [regex]::Match($compareText, '\| \*\*Total\*\* \| \*\*Probability-weighted fair value\*\* \| \*\*(?<sum>[0-9.]+)\*\* \| \*\*\$(?<value>[0-9,.]+)\*\* \|')
if (!$weightMatch.Success) { throw 'Compare weighted total missing.' }
Assert-Equal $sum ([decimal]$weightMatch.Groups['sum'].Value) 'Printed total probability'
Assert-Equal (Get-Cents $weightedPrinted) ([decimal]$weightMatch.Groups['value'].Value) 'Printed weighted value'

$jsonLines = foreach ($row in $rows) {
    $quotedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $quotedName,
        $row.Probability.ToString('F2', $invariant), $row.Value.ToString('F2', $invariant)
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
Assert-Equal $parsed.Count $rows.Count 'JSON outcome count'
for ($index = 0; $index -lt $rows.Count; $index++) {
    $row = $rows[$index]
    $parsedRow = $parsed[$index]
    Assert-Equal (($parsedRow.PSObject.Properties.Name) -join ',') 'name,probability,fair_value' 'JSON schema'
    Assert-Equal ($parsedRow.name -is [string]) $true 'JSON name string'
    Assert-Equal ($parsedRow.probability -is [string]) $false 'JSON probability numeric'
    Assert-Equal ($parsedRow.fair_value -is [string]) $false 'JSON fair value numeric'
    Assert-Equal $parsedRow.name $row.Name 'JSON name'
    Assert-Equal ([decimal]$parsedRow.probability) $row.Probability 'JSON probability'
    Assert-Equal ([decimal]$parsedRow.fair_value) $row.Value 'JSON value'
}

'F proceeds {0:F3} | estate principal {1:F3} | other claims {2:F3} | claims {3:F3} | residual {4:F3}' -f $proceeds,$estatePrincipal,$otherClaims,$allClaims,$shortfall
'F discount factor {0:F12} | present residual {1:F6} | shares {2:F9}' -f $factor,$presentResidual,$shareCount
'F before -> after unfloored {0:F8} -> {1:F8} | after floor {2:F2} | weighted effect {3:F2}' -f $oldRawValue,$rawValue,$floor,$weightedEffect
foreach ($change in @([decimal]-0.01, [decimal]0.01)) {
    [decimal]$rateTest = $rate + $change
    [decimal]$rawTest = $shortfall * (Get-DiscountFactor $rateTest $restructuring.Period) / $shareCount
    'F at {0:P2} | unfloored {1:F6} | floored {2:F2}' -f $rateTest,$rawTest,([Math]::Max([decimal]0,$rawTest))
}
'Probability sum {0:F9} | recomputed weighted from printed values {1:F6} -> {2:F2}' -f $sum,$weightedPrinted,(Get-Cents $weightedPrinted)
$json
