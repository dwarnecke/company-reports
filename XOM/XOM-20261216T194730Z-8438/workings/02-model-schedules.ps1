$ErrorActionPreference = 'Stop'
$detail = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Detail
$csv = @($detail | Where-Object { $_.StartsWith([string][char]34) })
$header = $csv[0]
$rows = @($header) + @($csv | Where-Object { $_ -ne $header }) | ConvertFrom-Csv
$culture = [System.Globalization.CultureInfo]::InvariantCulture
function Show([string]$number) { [decimal]::Parse($number,$culture).ToString('0.0',$culture) }
function Show-Pair([string]$x,[string]$y) { "$(Show $x)/$(Show $y)" }
function Add-Row($cells) { '| ' + ($cells -join ' | ') + ' |' }

foreach ($outcome in $rows | Group-Object ID) {
    "### $($outcome.Name)"
    ''
    '| P | Brent / boe/d | Upstream | Energy | Chemical | Specialty | Power | Corporate EBIT | Sales | EBIT / margin % | Interest / tax / NCI | Common NI |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($m in $outcome.Group) {
        $margin = ([decimal]::Parse($m.Margin,$culture)*100).ToString('0.0',$culture)
        Add-Row @($m.P,"$(Show $m.Oil)/$(([decimal]::Parse($m.Boe,$culture)).ToString('0.00',$culture))",
          (Show-Pair $m.UpRev $m.UpEbit),(Show-Pair $m.FuelRev $m.FuelEbit),(Show-Pair $m.ChemRev $m.ChemEbit),
          (Show-Pair $m.SpecRev $m.SpecEbit),(Show-Pair $m.PowerRev $m.PowerEbit),(Show $m.CorpEbit),(Show $m.Revenue),
          "$(Show $m.EBIT)/$margin","$(Show $m.Interest)/$(Show $m.Tax)/$(Show $m.NCI)",(Show $m.NI))
    }
    ''
    '| P | D&A | Capex | WC inv. | Other inv. | Borrow | Owner CF | PV | End PP&E / NWC / other | End capital | End debt | End equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($m in $outcome.Group) {
        Add-Row @($m.P,(Show $m.DD),(Show $m.Capex),(Show $m.WCInv),(Show $m.OtherInv),(Show $m.Borrow),
          (Show $m.OCF),(Show $m.PV),"$(Show $m.PPE)/$(Show $m.WC)/$(Show $m.Other)",(Show $m.Capital),(Show $m.Debt),(Show $m.Equity))
    }
    ''
}
