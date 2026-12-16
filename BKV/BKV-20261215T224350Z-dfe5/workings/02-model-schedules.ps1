param([string] $Folder = $PSScriptRoot)
$ErrorActionPreference = 'Stop'

# Recast balance sheet inputs. All values in USD millions.
$operatingCashFloor = 100d
$cash24 = 81.223d
$cash25 = 248.427d
$jointCash24 = 66.355d
$jointCash25 = 49.015d + 1.331d + 3.744d
$debt24 = 861.365d
$debt25 = 1152.883d
$capital24 = $debt24 + 1552.520d - (8.884d - 40.093d - 47.586d) - [math]::Max(0d, $cash24 - $jointCash24 - $operatingCashFloor)
$capital25 = $debt25 + 2053.790d + 12.951d - (63.900d + 26.432d - 8.469d - 5.767d) - [math]::Max(0d, $cash25 - $jointCash25 - $operatingCashFloor)
$capital26 = 3930.913d
$normalizedEbit24 = -64.238d + 82.617d
$normalizedEbit25 = 303.710d - 117.974d
$normalizedEbit26 = 378.234d - 119.540d
$taxRate = 0.23d
$historical = @(
    ($normalizedEbit24 * (1d - $taxRate) / $capital24),
    ($normalizedEbit25 * (1d - $taxRate) / (($capital24 + $capital25) / 2d)),
    ($normalizedEbit26 * (1d - $taxRate) / (($capital25 + $capital26) / 2d))
)
$researchSizes = @{A=@(1900d,2100d); B=@(2450d,2850d); C=@(1300d,1350d); D=@(1750d,2000d)}

$report = @(
    ('Invested capital FY24, FY25, Sept 26 {0:F3}, {1:F3}, {2:F3}' -f $capital24,$capital25,$capital26),
    ('Historical mark-normalized ROIC FY24, FY25, TTM {0:P2}, {1:P2}, {2:P2}' -f $historical),
    '',
    '| ID | P5 physical vs research | P10 physical vs research | P10 revenue growth | P6–P10 average margin | P6–P10 capex/revenue |',
    '|---|---:|---:|---:|---:|---:|'
)
$cases = @('A','B','C','D')
$rowsByCase = @{}
foreach ($id in $cases) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $Folder "02-model-schedule-$id.csv"))
    $rowsByCase[$id] = $rows
    $marginSum = 0d
    $capexSum = 0d
    $revenueSum = 0d
    foreach ($row in $rows[5..9]) { $marginSum += [decimal]$row.Margin; $capexSum += [decimal]$row.Capex; $revenueSum += [decimal]$row.Revenue }
    $report += '| {0} | {1:F0} / {2:F0} | {3:F0} / {4:F0} | {5:P1} | {6:P1} | {7:P1} |' -f $id,([decimal]$rows[4].Phys),$researchSizes[$id][0],([decimal]$rows[9].Phys),$researchSizes[$id][1],([decimal]$rows[9].Revenue / [decimal]$rows[8].Revenue - 1d),($marginSum/5d),($capexSum/$revenueSum)
}
foreach ($id in $cases) {
    $report += @('',"### $id",'', '| P | Up/Mid | Power | CCUS | Total | EBIT % | Common NI | DD&A | Capex | ΔWC | Other net | Net debt | FCFE |', '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rowsByCase[$id]) {
        $report += '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:P1} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} |' -f $row.P,([decimal]$row.Up),([decimal]$row.Power),([decimal]$row.CC),([decimal]$row.Revenue),([decimal]$row.Margin),([decimal]$row.OwnerNI),([decimal]$row.DDA),([decimal]$row.Capex),([decimal]$row.WCInv),([decimal]$row.Other-[decimal]$row.PartnerFunding),([decimal]$row.Borrow),([decimal]$row.OwnerCF)
    }
}
$report += @('','### Year-end operating balance sheets','','Each cell is total operating assets / liabilities including face debt / total equity including minority interest.','', '| P | A | B | C | D |', '|---:|---:|---:|---:|---:|')
for ($p=0; $p -lt 10; $p++) {
    $cells = foreach ($id in $cases) {
        $row = $rowsByCase[$id][$p]
        if ([math]::Abs([decimal]$row.Gap) -gt 0.00001d) { throw "Unbalanced $id year $($p+1)." }
        '{0:F0} / {1:F0} / {2:F0}' -f ([decimal]$row.Assets),([decimal]$row.Liabilities),([decimal]$row.CommonBook + [decimal]$row.NciCapital)
    }
    $report += '| {0} | {1} | {2} | {3} | {4} |' -f ($p+1),$cells[0],$cells[1],$cells[2],$cells[3]
}
$report += @('','### Income to common and cash tax bridge','','Each cell is interest / normalized common income with book provision / current cash tax.','', '| P | A | B | C | D |', '|---:|---:|---:|---:|---:|')
for ($p=0; $p -lt 10; $p++) {
    $cells = foreach ($id in $cases) {
        $row = $rowsByCase[$id][$p]
        '{0:F0} / {1:F0} / {2:F0}' -f ([decimal]$row.Interest),([decimal]$row.NI),([decimal]$row.CashTax)
    }
    $report += '| {0} | {1} | {2} | {3} | {4} |' -f ($p+1),$cells[0],$cells[1],$cells[2],$cells[3]
}
$report += @('', '| ID | P10 volume Bcfe | P10 old/new gas Bcf | P10 debt | Terminal P11 revenue | EBIT | Interest | NOPAT | Common NI | Reinvestment | Owner cash | Undiscounted TV | PV forecast | PV TV | Raw/share | Floored/share |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$valuation = Import-Csv -LiteralPath (Join-Path $Folder '02-model-valuation.csv')
foreach ($row in $valuation | Where-Object { $_.ID -ne 'E' }) {
    $last = $rowsByCase[$row.ID][-1]
    $report += '| {0} | {1:F0} | {2:F0} / {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F2} | {16:F2} |' -f $row.ID,([decimal]$last.GasBcfe),([decimal]$last.PDPGas),([decimal]$last.Gas-[decimal]$last.PDPGas),([decimal]$last.ClosingDebt),([decimal]$row.TermRevenue),([decimal]$row.TermEBIT),([decimal]$row.TermInterest),([decimal]$row.NOPAT),([decimal]$row.TermNI),([decimal]$row.TermInv),([decimal]$row.TermOwner),([decimal]$row.TV),([decimal]$row.Explicit),([decimal]$row.TermPV),([decimal]$row.Raw),([decimal]$row.Value)
}
$report += @('','| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Pre-fade ratios |', '|---|---:|---:|---:|---:|')
foreach ($row in $valuation) {
    $report += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.ID,([decimal]$row.Minus),([decimal]$row.Plus),([decimal]$row.NoBorrow),([decimal]$row.PreFade)
}
$report += @('','| Key | Low | High | Weighted low | Weighted high |', '|---|---:|---:|---:|---:|')
foreach ($row in Import-Csv -LiteralPath (Join-Path $Folder '02-model-evidence-values.csv')) {
    $report += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.Key,([decimal]$row.Low),([decimal]$row.High),([decimal]$row.LowValue),([decimal]$row.HighValue)
}
$report | Set-Content -LiteralPath (Join-Path $Folder '02-model-schedules.md') -Encoding utf8
$report
