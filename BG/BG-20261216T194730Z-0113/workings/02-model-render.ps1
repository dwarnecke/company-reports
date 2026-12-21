$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
function Read-Output([string]$Name) { Import-Csv (Join-Path $dir ("02-model-$Name.csv")) }
function Integer($Number) { '{0:N0}' -f [decimal]$Number }
function Price($Number) { '{0:N2}' -f [decimal]$Number }
function Percent($Number) { '{0:P2}' -f [decimal]$Number }
function Markdown-Row($Fields) { '| ' + ($Fields -join ' | ') + ' |' }

$main = foreach ($id in 'A','B','C','D') {
    $schedule = Read-Output "schedule-$id"
    "### $id"
    ''
    '| P | Sales | EBIT | Margin | Interest | Tax | Common NI | D&A | Capex | ΔWC | Other net | Net debt raised | Owner CF | PV |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) {
        $cells = @($row.P,(Integer $row.Sales),(Integer $row.Ebit),(Percent $row.Margin),(Integer $row.Interest),(Integer $row.Tax),(Integer $row.CommonNI),(Integer $row.DA),(Integer $row.Capex),(Integer $row.WCInvestment),(Integer ([decimal]$row.OtherInvestment-[decimal]$row.SaleProceeds)),(Integer $row.Borrowing),(Integer $row.OwnerCF),(Integer $row.PV))
        Markdown-Row $cells
    }
    ''
    '| P | Soy revenue / EBIT | Softseed revenue / EBIT | Tropical revenue / EBIT | Grain revenue / EBIT | Corporate EBIT | WC | PP&E and amortizing intangibles | Other net operating assets | Debt | Common operating equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) {
        $segments = foreach ($segment in 'Soy','Soft','Tropical','Grain') { '{0} / {1}' -f (Integer $row."${segment}Revenue"),(Integer $row."${segment}Ebit") }
        $cells = @($row.P) + $segments + @((Integer $row.CorporateEbit),(Integer $row.WC),(Integer $row.PPENet),(Integer ([decimal]$row.OtherOpAssets-[decimal]$row.OtherOpLiab)),(Integer $row.Debt),(Integer $row.CommonOpEquity))
        Markdown-Row $cells
    }
    ''
}
$valuation = @(
    '| ID | P11 sales | P11 EBIT | P11 NOPAT | P11 common NI | P11 D&A | P11 capex | P11 ΔWC | P11 other | P11 net investment | P11 net borrowing | P11 owner CF | Terminal value | PV of terminal | PV of P1–10 | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in (Read-Output 'terminal')) {
        $cells = @($row.ID) + $(foreach ($name in 'TermSales','TermEbit','NOPAT','TermNI','TermDA','TermCapex','TermWC','TermOther','TermNetInvest','TermBorrowing','TermOwner','Terminal','TermPV','InterimPV','Equity') { Integer $row.$name })
        Markdown-Row $cells
    }
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P5 |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in (Read-Output 'sensitivities')) { Markdown-Row @($row.ID,(Price $row.LowerRate),(Price $row.HigherRate),(Price $row.NoBorrowing),(Price $row.PreFade)) }
    ''
    '| ID | Name | Probability | Per-share value | Unfloored |'
    '|---|---|---:|---:|---:|'
    foreach ($row in (Read-Output 'outcomes')) { Markdown-Row @($row.ID,$row.Name,(Percent $row.P),(Price $row.Value),(Price $row.Raw)) }
    ''
    '| Assumption | Middle | Low | High | Value at low | Value at high |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($row in (Read-Output 'initial-ranges')) { Markdown-Row @($row.ID,$row.Base,$row.Low,$row.High,(Price $row.ValueAtLow),(Price $row.ValueAtHigh)) }
)
$main | Set-Content (Join-Path $dir '02-model-annual-tables.md') -Encoding UTF8
$valuation | Set-Content (Join-Path $dir '02-model-valuation-tables.md') -Encoding UTF8
$valuation
