[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
# Published figures from Penmark research and Upside Brief, retrieved 2026-12-21.
$valueDate = [datetime]'2026-12-21'
$penmarkDate = [datetime]'2026-11-30'
$penmarkShares = 0.7916
$penmarkCostOfEquity = 0.1061
$recordedDividend = 0.44
$penmarkValues = [ordered]@{ Bear=150.10; Base=243.15; Bull=313.31; Weighted=229.27 }
$upsideTerminalMonth = [datetime]'2031-11-30'
$upsideValues = [ordered]@{ Disaster=136.00; Bear=252.00; Base=374.00; Bull=478.00; SuperBull=607.00; Weighted=370.00 }
$reportedNineMonthsCfoFiscal27 = 9.604
$reportedNineMonthsCfoFiscal26 = 9.553
$reportedAnnualCfoFiscal26 = 14.996
$ttmCapex = 0.604
$ttmOperatingSbc = 3.836

$run = & {
    . (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') | Out-Null
    @{ Rate=$r; Shares=$dilutedShares }
}
$rolledPenmark = [math]::Pow(1+$penmarkCostOfEquity,($valueDate-$penmarkDate).Days/365)
$upsideDiscount = [math]::Pow(1+$run.Rate,($upsideTerminalMonth-$valueDate).Days/365)
'| Source and scenario | Published | Diagnostic on December 21 |'
'|---|---:|---:|'
foreach ($name in $penmarkValues.Keys) {
    $a = $penmarkValues[$name]
    $sameShares = ($a*$rolledPenmark-$recordedDividend)*$penmarkShares/$run.Shares
    '| Penmark {0} | {1:N2} | {2:N2} |' -f $name,$a,$sameShares
}
foreach ($name in $upsideValues.Keys) {
    $a = $upsideValues[$name]
    '| Upside Brief {0} | {1:N2} | {2:N2} |' -f $name,$a,($a/$upsideDiscount)
}
$cfo = $reportedAnnualCfoFiscal26+$reportedNineMonthsCfoFiscal27-$reportedNineMonthsCfoFiscal26
'CRM TTM operations/capex cash proxy {0:N3}B before and {1:N3}B after operating SBC.' -f ($cfo-$ttmCapex),($cfo-$ttmCapex-$ttmOperatingSbc)
