# Historical comparison, USD billions. Boeing FY2025 and HEICO FY2025 financial statements.
[decimal]$minimumBoeingCash = 5
$boeing = [ordered]@{ FY24=@(53.864,-3.914,13.801,12.481); FY25=@(54.098,5.457,10.921,18.479) }
[decimal]$boeingEbit = 4.281
[decimal]$digitalGain = 9.566
$heico = [ordered]@{ FY24=@(2.229374,3.697406,.366156,.162103); FY25=@(2.167945,4.379175,.467358,.217781) }
[decimal]$heicoEbit = 1.019
[decimal]$normalTax = .24
if ((100d*1.1d*1.1d) -ne 121d) { throw 'Decimal check failed' }
[decimal]$boeingSum = 0
foreach ($year in $boeing.Keys) {
    $debt,$equity,$cash,$short = $boeing[$year]
    [decimal]$capital = [decimal]$debt+[decimal]$equity-[decimal]$cash-[decimal]$short+$minimumBoeingCash
    $boeingSum += $capital
    "Boeing $year capital = $capital"
}
[decimal]$heicoSum = 0
foreach ($year in $heico.Keys) {
    $debt,$equity,$nci,$cash = $heico[$year]
    [decimal]$capital = [decimal]$debt+[decimal]$equity+[decimal]$nci-[decimal]$cash
    $heicoSum += $capital
    "HEICO $year capital = $capital"
}
'Boeing FY25 ROIC before excluding sale gain: {0:P2}' -f ($boeingEbit*(1-$normalTax)/($boeingSum/2))
'Boeing FY25 ROIC after excluding sale gain: {0:P2}' -f (($boeingEbit-$digitalGain)*(1-$normalTax)/($boeingSum/2))
'Heico FY25 ROIC: {0:P2}' -f ($heicoEbit*(1-$normalTax)/($heicoSum/2))

