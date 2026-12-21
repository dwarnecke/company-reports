param([string[]]$IDs=@('A','B','C','D','E','F'))
$ErrorActionPreference = 'Stop'
function Show-Numbers([object[]]$values,[string]$format) {
  $rounded = foreach($value in $values) {
    ([decimal]$value).ToString($format,[cultureinfo]::InvariantCulture)
  }
  return ($rounded -join '/')
}
$out = foreach($id in $IDs) {
  "### $id"
  ''
  '| P | WY/TX/CA/trade/conversion | U3O8 price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/dWC/other | FCFE/PV | PPE/WC/ARO/equity |'
  '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
  $records = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
  foreach($row in $records) {
    $quantity=Show-Numbers @($row.WY,$row.TX,$row.CA,$row.Bought,$row.CV) '0.00'
    $price=Show-Numbers @($row.Price) '0.0'
    $revenue=Show-Numbers @($row.Revenue) '0.0'
    $cost=Show-Numbers @($row.Cost,$row.SBC,$row.DA,$row.Accretion) '0.0'
    $margin=Show-Numbers @(([decimal]$row.Margin*100)) '0.0'
    $ni=Show-Numbers @($row.Net,$row.Tax) '0.0'
    $inv=Show-Numbers @($row.Capex,$row.ChangeWC,$row.OtherReinvestment) '0.0'
    $fc=Show-Numbers @($row.FCFE,$row.PV) '0.0'
    $bs=Show-Numbers @($row.PPE,$row.WC,$row.ARO,$row.Equity) '0.0'
    "| $($row.Year) | $quantity | $price | $revenue | $cost | $margin | $ni | $inv | $fc | $bs |"
  }
  ''
}
$out | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$out


