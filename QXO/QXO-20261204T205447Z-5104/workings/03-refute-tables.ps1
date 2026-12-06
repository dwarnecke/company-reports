
$ErrorActionPreference = 'Stop'
if ([Math]::Round([decimal]100 / ([decimal]1.1 * [decimal]1.1),4) -ne [decimal]82.6446) { throw 'Decimal check' }
function Format-TableRow([object[]]$Cells) { '| ' + ($Cells -join ' | ') + ' |' }
function Format-Amount($Amount,[int]$Decimals=3) { ([decimal]$Amount).ToString("F$Decimals",[Globalization.CultureInfo]::InvariantCulture) }
$cases = @('A','B','C')
$valuations = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv')
$terminal = @($valuations | Where-Object { $_.Revision -eq 5 -and $_.ID -ne 'D' })
$fields = @('Interest','Tax','Preferences','NetIncome','NewDebt','OwnerCF','PV','Capital','Debt','ResidualEquity')
$header = @('P','Interest','Cash tax','Preferred cash','Net income','Net borrowing','Owner cash','PV','Operating assets net','Debt','Common capital')
$rows = foreach ($id in $cases) {
    "### $id"
    ''
    Format-TableRow $header
    Format-TableRow @($header | ForEach-Object { '---:' })
    foreach ($record in Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")) {
        Format-TableRow (@($record.Period) + @($fields | ForEach-Object { Format-Amount $record.$_ }))
    }
    ''
}
$rows += '### Terminal and equity bridge'
$rows += ''
$header = @('ID','P11 NOPAT','P11 Interest','P11 Cash Tax','P11 NI','P11 Reinvestment','P11 Borrowing','P11 Cash','Gordon anchor','Fixed dividends','Debt/tax contour','Carryforward','Terminal value','PV terminal','PV explicit cash flows','Optional claims')
$fields = @('Year11NOPAT','Year11Interest','Year11Tax','Year11NI','Year11Invest','Year11Borrow','Year11FCFE','Gordon',
    'FixedCorrection','DebtCorrection','CarryCorrection','Terminal','TerminalPV','OwnerPV','ClaimCost')
$rows += Format-TableRow $header
$rows += Format-TableRow @($header | ForEach-Object { '---:' })
foreach ($record in $terminal) {
    $rows += Format-TableRow (@($record.ID) + @($fields | ForEach-Object { Format-Amount $record.$_ }))
}
$rows += ''
$rows += '### Sensitivities'
$rows += ''
$header = @('ID','Minus 100 bp','Plus 100 bp','Without new borrowing','Hold P8')
$fields = @('Minus','Plus','NoBorrow','Hold')
$rows += Format-TableRow $header
$rows += Format-TableRow @($header | ForEach-Object { '---:' })
foreach ($record in Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') | Where-Object ID -ne 'D') {
    $rows += Format-TableRow (@($record.ID) + @($fields | ForEach-Object { Format-Amount $record.$_ 2 }))
}
$rows += ''
$rows += '### Applied valuation changes'
$rows += ''
$rows += '| Finding | ID | Probability before -> after | Value before -> after |'
$rows += '| --- | --- | ---: | ---: |'
foreach ($stage in 1..5) {
    foreach ($id in $cases) {
        $before = $valuations | Where-Object { $_.Revision -eq ($stage-1) -and $_.ID -eq $id }
        $after = $valuations | Where-Object { $_.Revision -eq $stage -and $_.ID -eq $id }
        if ([decimal]$before.Value -eq [decimal]$after.Value) { continue }
        $rows += Format-TableRow @("F0$stage",$id,("$($before.Probability) -> $($after.Probability)"),
            ("$(Format-Amount $before.Value 2) -> $(Format-Amount $after.Value 2)"))
    }
}
$rows | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
$rows

