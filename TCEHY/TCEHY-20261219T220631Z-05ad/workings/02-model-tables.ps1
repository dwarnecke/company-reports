# Run after 02-model-dcf.ps1 -WriteSchedules. Display is rounded, calculation is decimal.
$ErrorActionPreference = 'Stop'
$annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$display = [System.Collections.Generic.List[string]]::new()
function Add-Line([string]$line) { $display.Add($line) }
function Amount($value,[int]$places = 1) {
    if ($null -eq $value -or [string]::IsNullOrWhiteSpace($value)) { throw 'Missing schedule input.' }
    ([decimal]$value).ToString("F$places",[cultureinfo]::InvariantCulture)
}
function Rate($value,[int]$places = 1) { Amount (([decimal]$value)*100) $places }
function Series($row,[string[]]$names,[int]$places = 1) {
    ($names | ForEach-Object { Amount $row.$_ $places }) -join '/'
}
if ($annual.Count -ne 100) { throw 'Expected 100 going-concern observations.' }
Add-Line '# Annual outcome schedules'
Add-Line ''
Add-Line 'All amounts are USD billion. Each P-year ends December 19. Revenue split is VAS / Marketing / FinTech and Business Services / other. Group sheet is assets / operating liabilities / debt / equity. Cash inputs are common-proportionate D&A / capex / working-capital investment / other reinvestment / borrowing. Cash flow includes the separate G proceeds or I cash restriction where applicable.'
Add-Line ''
Add-Line '| ID/P | Revenue | Segment revenue split | EBIT margin % | Interest / tax / common NI | Cash inputs | Owner cash | Group sheet |'
Add-Line '|---|---:|---|---:|---|---|---:|---|'
foreach ($row in $annual) {
    $vas = [decimal]$row.DomesticGames + [decimal]$row.InternationalGames + [decimal]$row.Social
    $fbs = [decimal]$row.Payments + [decimal]$row.Finance + [decimal]$row.Cloud + [decimal]$row.Enterprise
    $sales = (Amount $vas),(Amount $row.Marketing),(Amount $fbs),(Amount $row.Others) -join '/'
    $income = Series $row @('Interest','Tax','CommonIncome')
    $cash = Series $row @('OwnerDA','OwnerCapex','OwnerWC','OwnerOther','OwnerBorrow')
    $sheet = Series $row @('Assets','OperatingLiab','Debt','Equity')
    Add-Line ('| {0}{1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $row.ID,$row.Period, (Amount $row.Revenue), $sales,
        (Rate $row.Margin), $income, $cash, (Amount $row.OwnerFlow), $sheet)
}
Add-Line ''
Add-Line '## Valuation bridge and terminal metrics'
Add-Line ''
Add-Line '| ID | PV explicit | PV terminal | Excess | Raw / floor per ADS | Terminal sales / EBIT / NOPAT / common NI | Terminal investment / group borrowing / owner cash | R % / reinvested % |'
Add-Line '|---|---:|---:|---:|---|---|---|---|'
foreach ($row in $values) {
    $cash = '-'
    $earnings = '-'
    $rates = '-'
    if ($row.ID -ne 'J') {
        $earnings = Series $row @('TerminalSales','TerminalEBIT','TerminalNOPAT','TerminalNI') 2
        $cash = Series $row @('TerminalInvestment','TerminalBorrow','TerminalFlow') 2
        $rates = (Rate $row.TerminalR 3),(Rate $row.TerminalReinvestmentRate 2) -join '/'
    }
    Add-Line ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $row.ID,(Amount $row.Explicit 2),
        (Amount $row.PVTV 2),(Amount $row.Excess 2),(Series $row @('Raw','Floors') 2),$earnings,$cash,$rates)
}
Add-Line ''
Add-Line '## Sensitivities and outcome values'
Add-Line ''
Add-Line '| ID | Minus 100 bp | Plus 100 bp | No new debt | Pre-fade ratios | Probability | Base |'
Add-Line '|---|---:|---:|---:|---:|---:|---:|'
foreach ($row in $values) {
    Add-Line ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} |' -f $row.ID,(Amount $row.Minus100 2),
        (Amount $row.Plus100 2),(Amount $row.NoNewDebt 2),(Amount $row.HoldRatios 2),(Rate $row.Probability 0),(Amount $row.Floors 2))
}
$display | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$display
