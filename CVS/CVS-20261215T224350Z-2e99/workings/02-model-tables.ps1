$ErrorActionPreference = 'Stop'

function Format-Number([decimal]$number, [int]$digits = 2) {
    $number.ToString("F$digits", [cultureinfo]::InvariantCulture)
}

function Format-Row([object[]]$fields) {
    '| ' + ($fields -join ' | ') + ' |'
}

$schedules = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules-Final.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values-Final.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal-Final.csv')
$sensitivities = Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities-Final.csv')
$scan = Import-Csv (Join-Path $PSScriptRoot '02-model-scan-Final.csv')

$table = foreach ($group in $schedules | Group-Object ID) {
    "### $($group.Name)"
    ''
    '| P | Segment revenue B / S / P / C-E | Revenue | EBIT / margin | Cash NI | D&A | Capex | WC inv. | Other inv. | Net debt draw | Owner CF | Net assets / debt / book equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $group.Group) {
        if ([math]::Abs([decimal]$row.BalanceResidual) -gt [decimal]'0.000001') { throw 'Balance sheet residual' }
        if ([math]::Abs([decimal]$row.CashNICommon + [decimal]$row.DA - [decimal]$row.Capex -
            [decimal]$row.WCInvestment - [decimal]$row.OtherInvestment + [decimal]$row.Borrowing -
            [decimal]$row.OwnerCF) -gt [decimal]'0.000001') { throw 'Owner cash flow residual' }
        $segment = @($row.Benefits, $row.Services, $row.Retail, ([decimal]$row.Corp - [decimal]$row.Eliminations))
        $capital = @($row.NetOperatingAssets, $row.Debt, $row.TotalBookEquity)
        $operating = (Format-Number $row.EBIT) + ' / ' + (Format-Number ([decimal]$row.Margin * 100)) + '%'
        $cash = foreach ($column in @('CashNICommon','DA','Capex','WCInvestment','OtherInvestment','Borrowing','OwnerCF')) {
            Format-Number $row.$column
        }
        Format-Row (@($row.Year, (($segment | ForEach-Object { Format-Number $_ 1 }) -join ' / '), (Format-Number $row.Revenue 1),
            $operating) + $cash + @(($capital | ForEach-Object { Format-Number $_ 1 }) -join ' / '))
    }
    ''
}

$table += @('| ID | P | MA / PBM / retail units | MBR | PBM / retail unit gross | EBIT B / S / P / C | Interest | Accrual tax | Accrual NI |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|')
$table += foreach ($row in $schedules | Where-Object Year -in @('1','5','10')) {
    $units = @($row.MA,$row.PBMScripts,$row.Fills) | ForEach-Object { Format-Number $_ }
    $unitGross = @($row.PBMUnitContribution,$row.RxUnitContribution) | ForEach-Object { Format-Number $_ }
    $segment = @($row.BenefitEBIT,$row.ServicesEBIT,$row.RetailEBIT,$row.CorpEBIT) | ForEach-Object { Format-Number $_ }
    Format-Row @($row.ID,$row.Year,($units -join ' / '),((Format-Number ([decimal]$row.MBR * 100)) + '%'),
        ($unitGross -join ' / '),($segment -join ' / '),(Format-Number $row.Interest),(Format-Number $row.Tax),(Format-Number $row.NICommon))
}

$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$table

$summary = @('| ID | P5 | P10 | G10 | P10 margin | PV years | PV terminal | Value unfloored |', '|---|---:|---:|---:|---:|---:|---:|---:|')
$summary += foreach ($row in $values) {
    Format-Row @($row.ID,(Format-Number $row.P5),(Format-Number $row.P10),((Format-Number ([decimal]$row.Growth10 * 100))+'%'),
        ((Format-Number ([decimal]$row.Margin10 * 100))+'%'),(Format-Number $row.PVExplicit),(Format-Number $row.PVTerminal),(Format-Number $row.Raw))
}
$summary += @('', '| ID | Revenue | EBIT | NOPAT | Interest | Net income | Net investment | Borrowing | Owner CF | TV | PV TV |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$summary += foreach ($row in $terminal) {
    $fields = foreach ($column in @('Revenue','EBIT','NOPAT','Interest','Income','Reinvestment','Borrow','OwnerCF','Value','PV')) {
        Format-Number $row.$column
    }
    Format-Row (@($row.ID) + $fields)
}
$summary += @('', '| ID | Rate -100 bp | Rate +100 bp | No incremental borrowing | Pre-fade ratios |', '|---|---:|---:|---:|---:|')
$summary += foreach ($row in $sensitivities) {
    Format-Row @($row.ID,(Format-Number $row.Minus100),(Format-Number $row.Plus100),(Format-Number $row.NoBorrow),(Format-Number $row.PreFade))
}
$summary += @('', '| Assumption | Low | High | Weighted low | Weighted high |', '|---|---:|---:|---:|---:|')
$summary += foreach ($row in $scan) {
    Format-Row @($row.Assumption,$row.Low,$row.High,(Format-Number $row.LowValue),(Format-Number $row.HighValue))
}
$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.md') -Encoding UTF8
$summary
