$ErrorActionPreference = 'Stop'

$tolerance = 1e-8
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$results = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-results.csv')
$endings = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$assumptions = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-constants.csv') | Select-Object -First 1

function Confirm-Close {
    param([double]$Left,[double]$Right,[string]$Name)
    if ([math]::Abs($Left-$Right) -gt $tolerance) { throw "$Name failed, $Left versus $Right." }
}

$probability = 0d
$weighted = 0.0
foreach ($row in $results) {
    $probability += [decimal]$row.Probability
    $weighted += [double]$row.Probability*[double]$row.PerShare
}
if ($probability -ne 1d -or $annual.Count -ne 60 -or $endings.Count -ne 6) { throw 'Incomplete schedules or probabilities.' }
Confirm-Close $weighted $assumptions.WeightedPerShare 'Weighted value'
foreach ($row in $annual) {
    $key = "$($row.ID) P$($row.Period)"
    Confirm-Close $row.Revenue ([double]$row.Checkout+[double]$row.PSP+[double]$row.Consumer) "$key revenue"
    Confirm-Close $row.Assets ([double]$row.OpLiabs+[double]$row.Debt+[double]$row.Equity) "$key balance sheet"
    Confirm-Close $row.OwnerCF ([double]$row.NI-[double]$row.NetInvestment+[double]$row.NewDebt) "$key owner cash flow"
    Confirm-Close $row.Interest ([double]$row.OpeningDebt*[double]$row.DebtRate) "$key opening debt interest"
    Confirm-Close $row.NewDebt ([double]$assumptions.L*[double]$row.NetInvestment) "$key borrowing"
}
foreach ($row in $endings) {
    $key = "$($row.ID) terminal"
    Confirm-Close $row.TerminalReinvestment ([double]$row.TerminalNOPAT*[double]$assumptions.TerminalGrowth/[double]$row.R) "$key investment"
    Confirm-Close $row.TerminalValue ([double]$row.TerminalCF/([double]$assumptions.DiscountRate-[double]$assumptions.TerminalGrowth)) "$key discount"
    Confirm-Close $row.PerShare (([double]$row.ExplicitPV+[double]$row.TerminalPV+[double]$assumptions.ExcessAssets)*1000/[double]$assumptions.SharesMM) "$key per share"
}
"Verified 60 annual schedules, six terminal values, seven probabilities and a weighted value of $($assumptions.WeightedPerShare)."
