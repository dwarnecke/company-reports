$ErrorActionPreference = 'Stop'
$run = & (Join-Path $PSScriptRoot '03-refute-reconcile.ps1') -Export
$base = $run.Corrected
$culture = [Globalization.CultureInfo]::InvariantCulture
function DecimalText([decimal]$Amount) { $Amount.ToString('0.000',$culture) }

$output = @(
    '## Revised annual schedules'
    ''
    'USD billions. Working-capital and other investment are uses of cash. Borrowing and owner cash are signed.'
    ''
    '| ID | P | Interest | NI | D&A | WC inv. | Other inv. | Net borrowing | Owner cash | PV owner cash | Assets | Liabilities | Debt in liabilities | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($scenario in $base.Cases) {
        foreach ($row in $scenario.Annual) {
            $cells = @($row.ID,$row.P)
            foreach ($field in @('Interest','NI','DA','WCInvestment','OtherInvestment','NetDebtRaised','OwnerCash','PV','OpAssets','Liab','Debt','Equity')) {
                $cells += DecimalText $row.$field
            }
            '| ' + ($cells -join ' | ') + ' |'
        }
    }
    ''
    '| ID | P11 NOPAT | P11 NI | P11 net inv. | P11 borrowing | P11 owner cash | Terminal value | PV terminal | PV P1 to P10 |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($scenario in $base.Cases) {
        if (!$scenario.Annual) { continue }
        $cells = @($scenario.ID)
        foreach ($field in @('P11Nopat','P11Ni','P11Investment','P11Debt','P11Cash','Terminal','TerminalPV','ExplicitPV')) {
            $cells += DecimalText $scenario.$field
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
)
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding utf8
$output
