$ErrorActionPreference = 'Stop'

# USD millions, flows as disclosed, except costs and investment outlays are positive.
# QXO FY25 10-K pp. 41, 44 and Sep26 10-Q pp. 5, 10.
$fy25 = [ordered]@{
    Sales = [decimal]6842.2; EBIT = [decimal]-245.2; NetIncome = [decimal]-279.4
    DandA = [decimal]108.4 + [decimal]314.7; SBC = [decimal]144.5
    Capex = [decimal]78.2; Acquisitions = [decimal]10556.5; CFO = [decimal]261.4
    NewFinanceLeaseAssets = [decimal]34.5; NewOperatingLeaseAssets = [decimal]29.2
    WC = -([decimal]159.8 + [decimal]287.8 - [decimal]186.8 + [decimal]19.9 - [decimal]326.4)
}
$nine25 = @{
    Sales = [decimal]4648; EBIT = [decimal]-176; NetIncome = [decimal]-189
    DandA = [decimal]67 + [decimal]198; SBC = [decimal]116
    Capex = [decimal]50; Acquisitions = [decimal]10557; CFO = [decimal]75
    NewFinanceLeaseAssets = [decimal]22; NewOperatingLeaseAssets = [decimal]21
    WC = -([decimal]-229 + [decimal]162 - [decimal]257 + [decimal]13 + [decimal]177)
}
$nine26 = @{
    Sales = [decimal]9871; EBIT = [decimal]-292; NetIncome = [decimal]-405
    DandA = [decimal]188 + [decimal]545; SBC = [decimal]147
    Capex = [decimal]111; Acquisitions = [decimal]10933; CFO = [decimal]-145
    NewFinanceLeaseAssets = [decimal]16; NewOperatingLeaseAssets = [decimal]122
    WC = -([decimal]-503 - [decimal]317 - [decimal]151 - [decimal]29 + [decimal]473)
}
# QXO FY24 10-K cash flow details, expressed in USD millions.
$fy24WC = -([decimal]0.183 - [decimal]12.155 + [decimal]1.631 + [decimal]33.011 - [decimal]0.261)
$fy23WC = -([decimal]0.103 - [decimal]0.179 + [decimal]1.291 + [decimal]0.222 - [decimal]0.618)
# Beacon FY24 10-K consolidated cash flow, with rebates in prepaids.
$beaconFY24WC = -([decimal]15.4 - [decimal]114.5 - [decimal]56.0 - [decimal]43.2)
$beaconFY23WC = -([decimal]-104.7 + [decimal]129.1 - [decimal]27.5 + [decimal]141.6)
$beaconFY22WC = -([decimal]-111.4 - [decimal]117.7 - [decimal]36.3 - [decimal]15.2)
$annualFactor = [decimal]1.10
$known = [decimal]100 / ($annualFactor * $annualFactor)
if ($known -lt [decimal]82.64462 -or $known -gt [decimal]82.64463) { throw 'Decimal check failed' }

foreach ($line in $fy25.Keys) {
    $ltm = $fy25[$line] + $nine26[$line] - $nine25[$line]
    '{0}: FY25 {1:n1}; LTM {2:n1}' -f $line, $fy25[$line], $ltm
}
'FY24 WC {0:n3}; FY23 WC {1:n3}' -f $fy24WC, $fy23WC
'Legacy Beacon FY24, FY23, FY22 WC: {0:n1}, {1:n1}, {2:n1}' -f $beaconFY24WC, $beaconFY23WC, $beaconFY22WC
