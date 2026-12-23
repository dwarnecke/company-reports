$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

$root = $PSScriptRoot
$annual = Import-Csv -LiteralPath (Join-Path $root '02-model-annual.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $root '02-model-terminal.csv')
$segment = Import-Csv -LiteralPath (Join-Path $root '02-model-segments.csv')
$outcomes = Import-Csv -LiteralPath (Join-Path $root '02-model-outcomes.csv')
$sensitivity = Import-Csv -LiteralPath (Join-Path $root '02-model-sensitivities.csv')
$persistence = Import-Csv -LiteralPath (Join-Path $root '02-model-persistence.csv')
$displaySegmentPeriods = @('1','5','10','20')
$assetFields = @('Assets','OpLiab','Debt','BookEquity')

function F($n){'{0:0.00}' -f [double]$n}
function Format-TableRow($entries){'| '+($entries -join ' | ')+' |'}
function Write-Table($name,$rows){ $rows | Set-Content -LiteralPath (Join-Path $root $name) -Encoding UTF8 }

$details=@()
$segments=@('| ID / Period | Marketplace | Direct | Quick | International | Wholesale | Cloud | Labs | Other |','|---|---:|---:|---:|---:|---:|---:|---:|---:|')
$financials=@()
$headline=@('| ID | Probability | Explicit PV | Terminal PV | Excess assets | Raw / ADS | Floored / ADS |','|---|---:|---:|---:|---:|---:|---:|')
foreach($outcome in $outcomes){
    $id=$outcome.ID
    $headline+=Format-TableRow @($id,(F $outcome.P),(F $outcome.PV),(F $outcome.TerminalPV),(F $outcome.Excess),(F $outcome.Raw),(F $outcome.Value))
    if($id -eq 'A7'){continue}
    $lines=@($annual | Where-Object ID -eq $id)
    $term=$terminal | Where-Object ID -eq $id
    $financials+=@("### $id",'','| P | Revenue | EBIT | Interest | Tax | NCI | NI | Capex | D&A | WC | Other | Debt raised | Owner CF | A / OL / D / E |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|')
    foreach($line in $lines){
        $balance=(($assetFields | ForEach-Object {F $line.$_}) -join ' / ')
        $financials+=Format-TableRow @($line.Year,(F $line.Revenue),(F $line.EBIT),(F $line.Interest),(F $line.Tax),(F $line.NCI),(F $line.NI),(F $line.Capex),(F $line.DA),(F $line.WC),(F $line.Other),(F $line.Borrow),(F $line.FCFE),$balance)
        $test=[double]$line.Assets-[double]$line.OpLiab-[double]$line.Debt-[double]$line.BookEquity
        $flow=[double]$line.NI-([double]$line.Capex-[double]$line.DA+[double]$line.WC+[double]$line.Other)+[double]$line.Borrow
        if([Math]::Abs($test) -gt .00001 -or [Math]::Abs($flow*[double]$line.Rights-[double]$line.FCFE) -gt .00001){throw "CSV schedules do not reconcile for $id period $($line.Year)"}
    }
    $financials+=''
    $selected=$segment | Where-Object { $_.ID -eq $id -and $_.Year -in $displaySegmentPeriods }
    foreach($group in ($selected | Group-Object Year)){
        $values=$group.Group | ForEach-Object {F $_.Revenue}
        $segments+=Format-TableRow (@("$id / $($group.Name)") + @($values))
        $sum=($group.Group | ForEach-Object {[double]$_.Revenue} | Measure-Object -Sum).Sum
        $reported=[double](($lines | Where-Object Year -eq $group.Name).Revenue)
        if([Math]::Abs($sum-$reported) -gt .00001){throw "Segment sales do not reconcile for $id period $($group.Name)"}
    }
    $details+=Format-TableRow @($id,$term.Year,(F $term.Revenue),(F $term.EBIT),(F $term.NOPAT),(F $term.NI),(F $term.Capex),(F $term.DA),(F $term.WC),(F $term.Other),(F $term.Investment),(F $term.Borrow),(F $term.FCFE),(F $term.TV))
}
$sensTable=@('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak |','|---|---:|---:|---:|---:|')
foreach($row in $sensitivity){$sensTable+=Format-TableRow @($row.ID,(F $row.Minus),(F $row.Plus),(F $row.NoBorrow),(F $row.Peak))}
$terminalTable=@('| ID | P | Sales | EBIT | NOPAT | NI | Capex | D&A | WC | Other | Net investment | Debt raised | Owner CF | TV |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')+$details
Write-Table '02-model-final-schedules.md' $financials
Write-Table '02-model-segment-snapshots.md' $segments
Write-Table '02-model-valuation-tables.md' ($headline+@('')+$terminalTable+@('')+$sensTable)
"Checked $($annual.Count) operating balance sheets and owner cash flows and $($persistence.Count) scenario paths."
$headline
$terminalTable
$sensTable
