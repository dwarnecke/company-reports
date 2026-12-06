$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$Shares = [decimal]309.955589
$AnnualSales = @([decimal]4526, [decimal]7231, [decimal]10629)
$AnnualNetIncome = @([decimal]830.7, [decimal]1510, [decimal]2235)
$ReportedNineMonthSales = [decimal]3052.256
$ReportedNineMonthNetIncome = [decimal]517.214
$SondeEquity = [decimal]39296
$Expectation = [decimal]37.90
$Weights = @{ A = [decimal]0.20; B = [decimal]0.50; C = [decimal]0.25; D = [decimal]0.05 }
$Culture = [Globalization.CultureInfo]::InvariantCulture

function Number($Value, $Digits = 2) {
    ([decimal]$Value).ToString("F$Digits", $Culture)
}

if ([decimal]120 / [decimal]1.2 -ne 100) { throw 'Decimal check failed.' }
$Outcomes = @{}
foreach ($Line in (Get-Content -LiteralPath '../02-model.md')) {
    if ($Line -match '^\| ([ABCD]) \| ([^|]+?) \| ([0-9.]+) \| \$?([0-9.]+) \|$') {
        $Outcomes[$Matches[1]] = $Matches[2].Trim()
    }
}
if ($Outcomes.Count -ne 4) { throw 'Expected four original outcome names.' }

$Values = @(Import-Csv -LiteralPath '03-refute-values.csv')
$Weighted = [decimal]0
$WeightSum = [decimal]0
$Rows = foreach ($ID in 'A', 'B', 'C', 'D') {
    $Value = [decimal]0
    if ($ID -ne 'D') {
        $Value = [decimal](Number ($Values | Where-Object ID -eq $ID).New)
    }
    $Probability = $Weights[$ID]
    $Step = if ($Probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($Probability % $Step -ne 0) { throw 'Invalid probability increment.' }
    $WeightSum += $Probability
    $Weighted += $Probability * $Value
    [pscustomobject]@{ ID = $ID; Name = $Outcomes[$ID]; Probability = $Probability; Value = $Value }
}
if ([Math]::Abs([decimal]($WeightSum - 1)) -gt [decimal]0.000000001) { throw 'Probabilities must sum to one.' }
if ([decimal](Number $Weighted) -ne $Expectation) { throw 'Displayed outcome values do not reproduce the weighted value.' }

$JsonRows = foreach ($Row in $Rows) {
    $Name = ConvertTo-Json -InputObject $Row.Name -Compress
    '  {"name": ' + $Name + ', "probability": ' + (Number $Row.Probability) + ', "fair_value": ' + (Number $Row.Value) + '}'
}
$Json = "[`n" + ($JsonRows -join ",`n") + "`n]"
$Parsed = ConvertFrom-Json -InputObject $Json
if ($Parsed.Count -ne $Rows.Count) { throw 'Unexpected number of JSON outcomes.' }
for ($Index = 0; $Index -lt $Rows.Count; $Index++) {
    $Record = $Parsed[$Index]
    $Row = $Rows[$Index]
    if (($Record.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $Record.name -cne $Row.Name -or [decimal]$Record.probability -ne $Row.Probability -or [decimal]$Record.fair_value -ne $Row.Value) {
        throw 'JSON and outcome table disagree.'
    }
}
Set-Content -LiteralPath '03-refute-checked-outcomes.json' -Value $Json -Encoding utf8

$Schedules = @{}
$ScheduleTables = foreach ($ID in 'A', 'B', 'C') {
    $Schedules[$ID] = @(Import-Csv -LiteralPath "03-refute-schedule-$ID.csv")
    "**$ID**"
    ''
    '| Period | Interest | Cash tax | Net income | Net borrowing | Owner cash | PV | Debt | Operating equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Schedules[$ID]) {
        $Balance = [decimal]$Row.WorkingAssets - [decimal]$Row.WorkingLiabilities + [decimal]$Row.Plant + [decimal]$Row.NetOther
        if ([Math]::Abs([decimal]($Balance - [decimal]$Row.Debt - [decimal]$Row.Equity)) -gt [decimal]0.000000001) { throw 'Operating balance sheet does not balance.' }
        $OwnerCash = [decimal]$Row.NI + [decimal]$Row.DA - [decimal]$Row.Capex - [decimal]$Row.WC - [decimal]$Row.Other + [decimal]$Row.NetBorrow
        if ([Math]::Abs([decimal]($OwnerCash - [decimal]$Row.FCFE)) -gt [decimal]0.000000001) { throw 'Owner cash flow does not add.' }
        $Cells = foreach ($Field in 'Interest', 'Tax', 'NI', 'NetBorrow', 'FCFE', 'PV', 'Debt', 'Equity') { Number $Row.$Field 1 }
        '| ' + $Row.P + ' | ' + ($Cells -join ' | ') + ' |'
    }
    ''
}
Set-Content -LiteralPath '03-refute-corrected-schedules.md' -Value $ScheduleTables -Encoding utf8

function Rebase($Estimates, [decimal]$NineMonthActual) {
    ([decimal]27 / 92) * ($Estimates[0] - $NineMonthActual) + ([decimal]338 / 365) * $Estimates[1]
    ([decimal]27 / 365) * $Estimates[1] + ([decimal]339 / 366) * $Estimates[2]
}

$ConsensusSales = @(Rebase -Estimates $AnnualSales -NineMonthActual $ReportedNineMonthSales)
$ConsensusNI = @(Rebase -Estimates $AnnualNetIncome -NineMonthActual $ReportedNineMonthNetIncome)
$ConsensusTables = @('| Period | Series | Revenue | Net income | EPS |', '|---:|---|---:|---:|---:|')
$GapTables = @('| Period | Net income gap | Basis | Scale | Margin |', '|---:|---:|---|---:|---|')
for ($Index = 0; $Index -lt 2; $Index++) {
    $Period = $Index + 1
    $ModelSales = [decimal]0
    $ModelNI = [decimal]0
    foreach ($ID in 'A', 'B', 'C') {
        $ModelSales += $Weights[$ID] * [decimal]$Schedules[$ID][$Index].Sales
        $ModelNI += $Weights[$ID] * [decimal]$Schedules[$ID][$Index].NI
    }
    $ModalSales = [decimal]$Schedules.B[$Index].Sales
    $ModalNI = [decimal]$Schedules.B[$Index].NI
    $StreetSales = $ConsensusSales[$Index]
    $StreetNI = $ConsensusNI[$Index]
    $ConsensusTables += "| $Period | Consensus rebased | $(Number $StreetSales 1) | $(Number $StreetNI 1) | $(Number ($StreetNI / $Shares)) |"
    $ConsensusTables += "| $Period | Probability weighted | $(Number $ModelSales 1) | $(Number $ModelNI 1) | $(Number ($ModelNI / $Shares)) |"
    $ConsensusTables += "| $Period | B | $(Number $ModalSales 1) | $(Number $ModalNI 1) | $(Number ($ModalNI / $Shares)) |"
    $Gap = [decimal](Number $StreetNI 1) - [decimal](Number $ModalNI 1)
    $Scale = ($StreetSales - $ModalSales) * ($ModalNI / $ModalSales)
    $Unallocated = $Gap - [decimal](Number $Scale 1)
    $GapTables += "| $Period | $(Number $Gap 1) | NC | $(Number $Scale 1) | NC (basis and margin together $(Number $Unallocated 1)) |"
}

$OperatingComparisons = foreach ($ID in 'A', 'B', 'C') {
    $Indices = switch ($ID) { 'A' { @(0, 4) } 'B' { @(0, 3) } 'C' { @(6, 9) } }
    $Start = $Schedules[$ID][$Indices[0]]
    $End = $Schedules[$ID][$Indices[1]]
    $IncrementalMargin = ([decimal]$End.EBIT - [decimal]$Start.EBIT) / ([decimal]$End.Sales - [decimal]$Start.Sales)
    "$ID incremental EBIT per added dollar $(Number (100 * $IncrementalMargin) 1)%"
}
$Output = @($ConsensusTables) + @('') + @($GapTables) + @('') + @($OperatingComparisons) + @("Sonde equity on run shares $(Number ($SondeEquity / $Shares))", '', "Probability check $(Number $WeightSum 9)", "Weighted from displayed values $(Number $Weighted 4)", '', $Json)
Set-Content -LiteralPath '03-refute-final-checks.md' -Value $Output -Encoding utf8
$Output
