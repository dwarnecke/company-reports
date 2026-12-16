$ErrorActionPreference = 'Stop'
$legacyNetIncome = @(0.475056d, 0.641865d)
$legacyPretaxIncome = @(0.581209d, 0.779878d)
$legacyParentInterest = @(0.026899d, 0.031912d)
$legacyYearEndEquity = @(6.035788d, 6.431881d, 7.043715d)
$legacyYearEndFinancingDebt = @(0.424938d, 0.425821d, 0.426704d)

for ($year = 0; $year -lt 2; $year++) {
    $afterTaxFactor = $legacyNetIncome[$year] / $legacyPretaxIncome[$year]
    $operatingIncome = ($legacyPretaxIncome[$year] + $legacyParentInterest[$year]) * $afterTaxFactor
    $investedCapital = ($legacyYearEndEquity[$year] + $legacyYearEndFinancingDebt[$year] +
        $legacyYearEndEquity[$year + 1] + $legacyYearEndFinancingDebt[$year + 1]) / 2d
    'Legacy {0} ROIC proxy: NOPAT {1:F6}, avg capital {2:F6}, return {3:P2}' -f
        (2024 + $year),$operatingIncome,$investedCapital,($operatingIncome / $investedCapital)
}

function Format-Cells($row, [string[]]$columns) {
    $cells = foreach ($column in $columns) { '{0:F2}' -f [decimal]$row.$column }
    $cells -join ' | '
}

$allTables = @()
foreach ($id in @('A','B','C')) {
    $rows = Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedules.csv")
    $tables = @(
        "### $id income"
        ''
        '| P | Banking | Wealth | Corp | NII | Revenue | Pay | Other cost | Provision | BHG loss | Parent interest | Tax | Common NI | Op margin |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) {
            $numbers = Format-Cells $row @('Banking','Wealth','Corporate','Nii','Revenue','Salaries','OtherExpense',
                'Provision','BhgLoss','Interest','Tax','CommonIncome')
            '| {0} | {1} | {2:P1} |' -f $row.Period,$numbers,[decimal]$row.Margin
        }
        ''
        "### $id balance sheet"
        ''
        '| P | Net loans | Securities + cash | Other assets | Assets | Deposits | Op wholesale | Other liabilities | Parent debt | Common equity | CET1 |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) {
            $netLoans = [decimal]$row.Loans - [decimal]$row.Allowance
            $securitiesAndCash = [decimal]$row.Securities + [decimal]$row.Cash
            $otherAssets = [decimal]$row.Assets - $netLoans - $securitiesAndCash
            $numbers = Format-Cells $row @('Assets','Deposits','Wholesale','OtherLiabilities','Debt','CommonEquity')
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4} | {5:P2} |' -f
                $row.Period,$netLoans,$securitiesAndCash,$otherAssets,$numbers,[decimal]$row.Cet1
        }
        ''
        "### $id owner cash flow"
        ''
        '| P | SBC in pay | D&A | Capex | Working capital | Other reinvestment | Net borrowing | Owner cash | PV |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $rows) {
            $numbers = Format-Cells $row @('Sbc','Da','Capex','WorkingCapital','OtherInvestment','NetBorrow','OwnerCash','PvCash')
            '| {0} | {1} |' -f $row.Period,$numbers
        }
        ''
    )
    $allTables += $tables
    $revenue = 0d
    $operatingProfit = 0d
    $capitalSpending = 0d
    foreach ($row in $rows) {
        $revenue += [decimal]$row.Revenue
        $operatingProfit += [decimal]$row.Revenue * [decimal]$row.Margin
        $capitalSpending += [decimal]$row.Capex
    }
    '{0}: ten-year weighted margin {1:P2}, capital spending / sales {2:P2}, P10 growth {3:P2}, P10 gross loans {4:F2}' -f
        $id,($operatingProfit / $revenue),($capitalSpending / $revenue),[decimal]$rows[-1].Growth,[decimal]$rows[-1].Loans
    '{0}: P3 revenue growth {1:P2}; P1 expenses ex. known conversion {2:F3}; P10 capex/revenue {3:P2}' -f
        $id,[decimal]$rows[2].Growth,([decimal]$rows[0].NoninterestExpense - 0.085d),
        ([decimal]$rows[-1].Capex / [decimal]$rows[-1].Revenue)
}
$allTables | Set-Content (Join-Path $PSScriptRoot '02-model-annual-tables.md') -Encoding UTF8
$allTables
