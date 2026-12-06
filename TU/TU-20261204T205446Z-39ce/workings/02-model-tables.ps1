param([string]$Directory = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$schedules = Import-Csv (Join-Path $Directory '02-model-schedules.csv')
$sensitivities = Import-Csv (Join-Path $Directory '02-model-sensitivities.csv')
$terminal = Import-Csv (Join-Path $Directory '02-model-terminal.csv')
$evidence = Import-Csv (Join-Path $Directory '02-model-assumption-ranges.csv')
$format = [cultureinfo]::InvariantCulture
function Format-Decimal($value, [string]$pattern = 'F2') {
    if ($value -eq '' -or $null -eq $value) { return '-' }
    ([decimal]$value).ToString($pattern,$format)
}
function Format-Group($row, $fields) {
    ($fields | ForEach-Object { Format-Decimal $row.$_ }) -join '/'
}
$weighted = 0d
$groups = $schedules | Group-Object ID
if ($schedules.Count -ne 60 -or $groups.Count -ne 6) { throw 'Expected sixty annual schedules.' }
foreach ($group in $groups) {
    if ($group.Count -ne 10) { throw "Expected ten rows for $($group.Name)." }
    '### ' + $group.Name
    ''
    '| P | Mobile/fixed/other TTech | Health/Digital/AI | Revenue | EBIT % | EBIT/interest/tax/NCI/NI | D&A/capex/WC/other | Sale/borrowing | Owner CF | Net operating capital/debt/equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $group.Group) {
        if ([math]::Abs([decimal]$row.BalanceCheck) -gt .000000001d) { throw 'Balance failed.' }
        $otherTech = [decimal]$row.Equipment + [decimal]$row.IoT + [decimal]$row.OtherCore + [decimal]$row.Agriculture
        $core = (Format-Group $row @('Phone','Broadband')) + '/' + (Format-Decimal $otherTech)
        $segments = Format-Group $row @('Health','Digital','AI')
        $income = Format-Group $row @('EBIT','Interest','Tax','MinorityIncome','NI')
        $reinvest = Format-Group $row @('DA','Capex','WCInvestment','OtherInvestment')
        $saleAndLoan = Format-Group $row @('Sale','Borrowing')
        $capital = (Format-Group $row @('InvestedCapital','Debt')) + '/' +
            (Format-Decimal ([decimal]$row.CommonBook + [decimal]$row.NciBook))
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} |' -f $row.P,$core,$segments,
            (Format-Decimal $row.Revenue),(Format-Decimal $row.Margin 'P1'),$income,$reinvest,$saleAndLoan,
            (Format-Decimal $row.OwnerCF),$capital
    }
    ''
}
'### Terminal and valuation'
''
'| ID | Value | Raw | PV interim | PV terminal | PV deal cash | T11 EBIT | T11 NOPAT | T11 NI | T11 investment | T11 borrowing | T11 owner cash | Growth P10 | Margin P10 |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $terminal) {
    $s = $sensitivities | Where-Object ID -eq $row.ID
    $weighted += [decimal]$s.Probability * [decimal]$row.Value
    $fields = @('Value','Raw','PvYears','PvTerminal','TransactionPv','TerminalEBIT','TerminalNOPAT','TerminalNI','TerminalInvestment','TerminalBorrowing','TerminalOwner')
    $results = $fields | ForEach-Object { Format-Decimal $row.$_ }
    '| ' + $row.ID + ' | ' + ($results -join ' | ') + ' | ' + (Format-Decimal $s.LastGrowth 'P2') +
        ' | ' + (Format-Decimal $s.LastMargin 'P2') + ' |'
}
''
'Weighted value: ' + (Format-Decimal $weighted 'F6')
$distressed = $terminal | Where-Object ID -eq 'F'
'F assets / claims: ' + (Format-Group $distressed @('RecoveryAssets','RecoveryClaims'))
'Québecor share: ' + (Format-Decimal ($terminal | Where-Object ID -eq 'E').TransferFraction 'P3')
''
'### Sensitivities'
''
'| ID | Minus 100 bp | Plus 100 bp | No new organic borrowing | P5 ratios | P5 revenue | P10 revenue |'
'|---|---:|---:|---:|---:|---:|---:|'
foreach ($row in $sensitivities) {
    $fields = @('Minus100','Plus100','NoBorrow','Frozen','P5','P10')
    '| ' + $row.ID + ' | ' + (($fields | ForEach-Object { Format-Decimal $row.$_ }) -join ' | ') + ' |'
}
''
$evidence | Select-Object Assumption,Base,Low,High,ValueLow,ValueHigh,Span | Format-Table |
    Out-String -Width 180
