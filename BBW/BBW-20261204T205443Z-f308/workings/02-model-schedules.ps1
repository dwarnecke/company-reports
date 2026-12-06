$ErrorActionPreference = 'Stop'
$digits = 2
$fmt = "{0:F$digits}"
function Get-Numbers($row, [string[]]$fields, [string]$numberFormat = $fmt) {
    $values = foreach ($field in $fields) { $numberFormat -f [decimal]$row.$field }
    return ($values -join '/')
}
$valuation = Import-Csv -LiteralPath 02-model-valuations.csv
$output = [System.Collections.Generic.List[string]]::new()
$output.Add('# Outcome schedules, USD millions except as specified')
foreach ($row in $valuation | Where-Object ID -ne 'D') {
    $id = $row.ID
    $schedule = Import-Csv -LiteralPath "02-model-outcome-$id.csv"
    $output.Add('')
    $output.Add("## $id $($row.Name)")
    $output.Add('')
    $output.Add('| P | DTC/Com/Fran | Total | Landed/fulfillment | Occupancy/labor | Direct/Com/Fran costs | HQ incl SBC | EBIT | EBIT % | Tax | Net income |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $schedule) {
        $output.Add("| $($x.P) | $(Get-Numbers $x @('Retail','Commercial','Franchise')) | $(Get-Numbers $x @('Revenue')) | $(Get-Numbers $x @('Landed','Fulfill')) | $(Get-Numbers $x @('Rent','Labor')) | $(Get-Numbers $x @('Direct','CommercialCost','FranchiseCost')) | $(Get-Numbers $x @('HQ')) | $(Get-Numbers $x @('EBIT')) | $('{0:P2}' -f [decimal]$x.Margin) | $(Get-Numbers $x @('Tax')) | $(Get-Numbers $x @('NetIncome')) |")
    }
    $output.Add('')
    $output.Add('| P | D&A | Capex | WC investment incl cash | Net film reinvestment | Owner flow | PV of owner flow | Cash | NWC excl cash | PPE | Net film assets | ROU | Lease liability | Assets | Liabilities | Equity |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $schedule) {
        $a = Get-Numbers $x @('DA','Capex','DeltaWC','Film','Owner','PV','Cash','NWC','PPE','FilmAssets','ROU','Lease','Assets','Liabilities','Equity')
        $output.Add("| $($x.P) | $($a.Replace('/',' | ')) |")
    }
}
$output | Set-Content -LiteralPath 02-model-schedules.md -Encoding utf8
$valuation | Select-Object ID,Value,Unfloored,PVExplicit,PVTerminal,Terminal,Minus100,Plus100,NoBorrow,Freeze | Format-List
Get-Content -LiteralPath 02-model-schedules.md

