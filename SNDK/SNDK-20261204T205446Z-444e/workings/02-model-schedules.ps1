$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
function F([object]$x) { ([decimal]$x).ToString('0.00',[CultureInfo]::InvariantCulture) }
function Pct([object]$x) { "$(F (100*[decimal]$x))%" }
function Line([string[]]$cells) { '| ' + ($cells -join ' | ') + ' |' }
$sections = @()
foreach ($id in @('A','B','C','D')) {
    $rows = Import-Csv (Join-Path $root "02-model-$id.csv")
    $sections += "### $id - operations"
    $sections += ''
    $sections += '| P | Datacenter / Edge / Consumer | Revenue | Wafer / product / fixed fab | R&D / SG&A / SBC | EBIT / margin | Tax | Net income |'
    $sections += '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $rows) {
        $sections += Line @($s.P,"$(F $s.Dc) / $(F $s.Edge) / $(F $s.Cons)",(F $s.Rev),"$(F $s.Wafer) / $(F $s.Product) / $(F $s.Fixed)","$(F $s.RD) / $(F $s.SG) / $(F $s.SBC)","$(F $s.EBIT) / $(Pct $s.Margin)",(F $s.Tax),(F $s.NI))
    }
    $sections += ''
    $sections += "| P | D&A | Capex | Working-capital investment | Other reinvestment | Owner CF | PV of owner CF | Ending NWC | Ending operating assets | Ending operating liabilities | Ending operating equity |"
    $sections += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $rows) {
        $sections += Line @($s.P,(F $s.DA),(F $s.Capex),(F $s.DeltaWC),(F $s.Other),(F $s.FCFE),(F $s.PV),(F $s.WC),(F $s.Assets),(F $s.Liabilities),(F $s.Equity))
    }
    $sections += ''
    $sections += '| P | Datacenter EB / $/TB | Edge EB / $/TB | Consumer EB / $/TB |'
    $sections += '|---:|---:|---:|---:|'
    foreach ($s in $rows) {
        $sections += Line @($s.P,"$(F $s.DcEB) / $(F $s.DcPrice)","$(F $s.EdgeEB) / $(F $s.EdgePrice)","$(F $s.ConsEB) / $(F $s.ConsPrice)")
    }
    $sections += ''
}
$sections | Set-Content -LiteralPath (Join-Path $root '02-model-schedules.md') -Encoding UTF8
$sections
