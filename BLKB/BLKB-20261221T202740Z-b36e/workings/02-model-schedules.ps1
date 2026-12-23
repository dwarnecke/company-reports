$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-dcf.ps1')

# Output convention. All dollar amounts in USD millions except per share, shown to 1 and 2 places.
$displayCulture=[Globalization.CultureInfo]::InvariantCulture
function Amount($value) { ([double]$value).ToString('0.0',$displayCulture) }
function Value($value) { ([double]$value).ToString('0.00',$displayCulture) }
function Percent($value) { ([double](100*$value)).ToString('0.0',$displayCulture)+'%' }
function Format-ModelGroup([object[]]$items) { (($items | ForEach-Object { Amount $_ }) -join ' / ') }
$scenarios | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$allYears=foreach ($id in $cases.Keys) { if ($id -ne 'F') { $analysis[$id].Rows } }
$allYears | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
function MarkdownTable([string[]]$headers,[object[]]$data) {
    '| '+($headers -join ' | ')+' |'
    '| '+(($headers|ForEach-Object {'---'}) -join ' | ')+' |'
    foreach ($row in $data) { '| '+($row -join ' | ')+' |' }
}
$schedules=foreach ($id in $cases.Keys) {
    $case=$cases[$id]; $o=$analysis[$id]
    '### '+$id+' - '+$case.Name; ''
    if ($id -eq 'F') {
        MarkdownTable @('Resolution date','Enterprise proceeds','Minority investments','Debt claims','Other priority claims and costs','Unfloored equity','PV of unfloored equity','Unfloored per share','Common recovery per share') @(,@('April 30, 2029',(Amount $o.EnterpriseProceeds),(Amount $o.InvestmentRecovery),(Amount $o.FinancingClaims),(Amount $o.OtherSeniorClaimsAndCosts),(Amount $o.Unfloored),(Amount $o.PVUnfloored),(Value $o.UnflooredPerShare),(Value $o.PerShare)))
        ''; continue
    }
    $rows=foreach ($row in $o.Rows) {
        ,@($row.Period,(Format-ModelGroup @($row.Contract,$row.Transaction,$row.Services)),(Amount $row.Revenue),(Percent $row.Growth),
            (Format-ModelGroup @($row.Network,$row.Delivery,$row.Selling,$row.Research,$row.Admin)),(Amount $row.DA),(Amount $row.EBIT),(Percent $row.Margin),
            (Format-ModelGroup @($row.Float,$row.Interest,$row.RefiFee,$row.CashTax)),(Format-ModelGroup @($row.BookNI,$row.NI)))
    }
    MarkdownTable @('P','Contract / Tx / services','Revenue','Growth','Network / delivery / sales / R&D / G&A','D&A','EBIT','Margin','Float / interest / fee / cash tax','Book NI / owner NI') $rows
    ''
    $rows=foreach ($row in $o.Rows) {
        ,@($row.Period,(Format-ModelGroup @($row.PPCapex,$row.SoftwareCapex,$row.WCInvestment,$row.OtherInvestment)),(Amount $row.NetInvestment),(Amount $row.NetBorrow),
            (Amount $row.OwnerCF),(Amount $row.PV),(Format-ModelGroup @($row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.Equity)))
    }
    MarkdownTable @('P','PP&E / software / change WC / other investment','Net investment','Net debt issued','Owner CF','PV','Op. assets / op. liabilities / debt / book equity') $rows
    ''
    'P11 revenue '+(Amount $o.TerminalRevenue)+', EBIT '+(Amount $o.TerminalEbit)+', NOPAT '+(Amount $o.TerminalNopat)+', interest '+(Amount $o.TerminalInterest)+', owner NI '+(Amount $o.TerminalNI)+', net investment '+(Amount $o.TerminalNet)+', net borrowing '+(Amount $o.TerminalBorrow)+', owner cash flow '+(Amount $o.TerminalCF)+'. P11 closing invested capital / debt / equity '+(Format-ModelGroup @($o.TerminalCapital,$o.TerminalDebt,$o.TerminalEquity))+'. PV of annual cash flows '+(Amount $o.PVInterim)+' and PV of terminal value '+(Amount $o.PVTerminal)+'. **$'+(Value $o.PerShare)+' per share** including excess assets.'
    ''
}
$schedules | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$resultTables = @(
    '### Sensitivities'; ''
    $data=foreach($s in $scenarios) { ,@($s.ID,(Value $s.Minus100),(Value $s.Plus100),(Value $s.NoBorrow),(Value $s.Peak)) }
    MarkdownTable @('ID','Base minus 100 bp','Base plus 100 bp','Without new borrowing','Ratios held at peak margin') $data
    ''; '### Outcome table'; ''
    $data=foreach($s in $scenarios) { ,@($s.ID,$s.Name,(Value $s.Probability),(Value $s.Value)) }
    MarkdownTable @('ID','Name','Probability','USD per share') $data
    ''; 'Probability-weighted value **$'+(Value $weighted)+' per share**.'
)
$resultTables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.md') -Encoding utf8
$schedules
$resultTables
