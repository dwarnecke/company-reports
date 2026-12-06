$ErrorActionPreference = 'Stop'
$annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-outcome-values.csv')
$ranges = Import-Csv (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv')
function F($number) { '{0:0.0}' -f [decimal]$number }
function F2($number) { '{0:0.00}' -f [decimal]$number }
function Pct($number) { '{0:0.0}%' -f (100 * [decimal]$number) }
function Join-Fields($row, $names) { (($names | ForEach-Object { F $row.$_ }) -join '/') }
$groupFields = @('Pharma','Devices','Ortho','DePuyStandalone')
$costFields = @('COGS','SGA','RD','Corporate')
$earningsFields = @('Interest','Tax','NI')
$investmentFields = @('DA','Capex','WCInv','Other','Borrow')
$specialFields = @('Legal','OtherSpecial','OCF','DePuyOCF')
$balanceFields = @('IC','Debt','CapitalEquity')
$doc = foreach ($value in $values) {
    "### $($value.ID) — $($value.Name): $(F2 $value.Value) per share (unfloored $(F2 $value.Unfloored))"
    ''
    if ($value.ID -eq 'H') { continue }
    '| P | Parent sales | Pharma/MedTech ex DePuy/DePuy all/DePuy outside | COGS/SG&A/R&D/corporate | EBIT (margin) | Interest/tax/net income | D&A/capex/WC/rights/net borrowing | Legal/other special/owner cash/DePuy share | Capital/debt/equity |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in ($annual | Where-Object ID -eq $value.ID)) {
        "| $($row.Year) | $(F $row.ParentRevenue) | $(Join-Fields $row $groupFields) | $(Join-Fields $row $costFields) | $(F $row.EBIT) ($(Pct $row.EBITMargin)) | $(Join-Fields $row $earningsFields) | $(Join-Fields $row $investmentFields) | $(Join-Fields $row $specialFields) | $(Join-Fields $row $balanceFields) |"
    }
    ''
    "P10 parent margin $(Pct $value.ParentMargin), growth $(Pct $value.P10Growth). P11 sales/EBIT/interest/tax/net income = $(Join-Fields $value @('TermRevenue','TermEBIT','TermInterest','TermTax','TermNI')). P11 NOPAT/net investment/new borrowing/owner cash = $(Join-Fields $value @('NOPAT','TermInv','TermBorrow','TermOCF')). Terminal value $(F $value.TermValue); explicit PV $(F $value.PeriodPV); terminal PV $(F $value.TerminalPV); DePuy value included $(F $value.SpinPV)."
    ''
}
$doc | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$doc
$ranges | Select-Object -First 5 | Format-Table

