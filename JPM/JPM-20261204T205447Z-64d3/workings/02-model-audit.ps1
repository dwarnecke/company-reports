$ErrorActionPreference = 'Stop'

# Filed FY24/FY25 common equity, preferred equity and eligible parent LTD, USD billions.
$common24 = [decimal]324.708
$common25 = [decimal]342.393
$preferred24 = [decimal]20.050
$preferred25 = [decimal]20.045
$ltd24 = [decimal]236.8
$ltd25 = [decimal]246.0
$pretax25 = [decimal]72.595
$effectiveTax25 = [decimal]0.214
$modifiedDebtRate25 = [decimal]0.0475
$pretaxCurrent = [decimal]68.129
$cashTaxesCurrent = [decimal]9.872
$cashTaxes = [decimal[]](5.309,11.715,9.908)
$pretax = [decimal[]](72.595,75.081,61.612)

$debtAverage = ($ltd24+$ltd25)/2
$averageInvested = ($common24+$common25+$preferred24+$preferred25)/2 + $debtAverage
$afterOperatingTax = ($pretax25+$debtAverage*$modifiedDebtRate25)*(1-$effectiveTax25)
'FY25 invested capital proxy: average {0:F3}; operating profit after tax {1:F3}; return {2:P2}' -f $averageInvested,$afterOperatingTax,($afterOperatingTax/$averageInvested)
for ($i=0; $i -lt 3; $i++) { 'FY{0} cash tax / pretax = {1:P2}' -f (25-$i),($cashTaxes[$i]/$pretax[$i]) }
'9M26 cash tax / pretax = {0:P2}' -f ($cashTaxesCurrent/$pretaxCurrent)
foreach ($id in @('A','B','C','D')) {
    $rows = @(Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv"))
    if ($rows.Count -ne 10) { throw "Incorrect schedule length, $id" }
    $minLTD = [decimal]1
    foreach ($row in $rows) {
        $assets = [decimal]$row.Assets
        if ([math]::Abs($assets-[decimal]$row.Liabilities-[decimal]$row.CommonBook-[decimal]$row.Preferred) -gt [decimal]0.00001) { throw "Balance error, $id period $($row.P)" }
        $owner = [decimal]$row.CommonIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCDelta-[decimal]$row.OtherReinvestment+[decimal]$row.Borrowing
        if ([math]::Abs($owner-[decimal]$row.Owner) -gt [decimal]0.00001) { throw "Owner cash error, $id period $($row.P)" }
        $minLTD = [math]::Min($minLTD,[decimal]$row.EligibleDebtToRWA)
    }
    'ID {0}: all 10 owner cash flows and balance sheets reconcile; minimum eligible debt / RWA {1:P3}; P5 revenue change {2:P2}' -f $id,$minLTD,([decimal]$rows[4].Revenue/[decimal]$rows[3].Revenue-1)
}

