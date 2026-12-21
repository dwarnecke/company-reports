$ErrorActionPreference='Stop'
function F([object[]]$xs,[string]$digits='F2') {
  $pretty=foreach($x in $xs){ ([decimal]$x).ToString($digits,[cultureinfo]::InvariantCulture) }
  $pretty -join '/'
}
$out=foreach($id in 'C','E','F'){
  "### $id"
  ''
  if($id -eq 'F') {
    '| P | Rev | Advance/credit/balance | EBIT/tax/NI | Capex/dWC/other | Owner CF/PV | PPE/WC/ARO/equity |'
    '|---:|---:|---:|---:|---:|---:|---:|'
  } else {
    '| P | Rev | Profit royalty | EBIT/tax/NI | Capex/dWC/other | Owner CF/PV | PPE/WC/ARO/equity |'
    '|---:|---:|---:|---:|---:|---:|---:|'
  }
  $prior=Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
  $current=Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
  foreach($rec in $current) {
    $prev=$prior[[int]$rec.P-1]
    $changes=foreach($x in 'Tax','Capex','FCFE','PPE','WC','ARO','Equity') {
      [math]::Abs([decimal]$rec.$x-[decimal]$prev.$x)
    }
    if (($changes | Measure-Object -Maximum).Maximum -le 0.00000001) { continue }
    $revenue=F @($rec.Revenue)
    $core=F @($rec.EBIT,$rec.Tax,$rec.NI)
    $invest=F @($rec.Capex,$rec.ChangeWC,$rec.Other)
    $fcf=F @($rec.FCFE,$rec.PV)
    $balance=F @($rec.PPE,$rec.WC,$rec.ARO,$rec.Equity)
    $royalty=F @($rec.Royalty)
    $funding=F @($rec.Advance,$rec.Credits,$rec.ContractLiability)
    $new=if($id -eq 'F'){$funding}else{$royalty}
    "| $($rec.P) | $revenue | $new | $core | $invest | $fcf | $balance |"
  }
  ''
}
$out | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
$out
foreach($id in 'A','B','D'){
  $rows=Import-Csv (Join-Path $PSScriptRoot "03-refute-tax-shield-$id.csv")
  $savings=[decimal]0; $pv=[decimal]0
  foreach($row in $rows){$savings+=[decimal]$row.TaxSavings;$pv+=[decimal]$row.PV}
  "$id first $($rows[0].Year) last $($rows[-1].Year) total tax savings $savings PV $pv"
  $rows | Select-Object -First 3 | Format-Table Year,TaxableIncome,Deduction,TaxSavings,PV
}
$f=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedule-F.csv')
$advanced=[decimal]0; $credits=[decimal]0
foreach($l in $f){$advanced+=[decimal]$l.Advance;$credits+=[decimal]$l.Credits}
if ([math]::Abs($advanced-$credits) -gt [decimal]0.000000001) { throw 'Conversion credits balance failed' }
"F cash advanced $advanced, used credits $credits"

