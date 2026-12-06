$ErrorActionPreference='Stop'
# Inputs in USD bn except same-currency Adyen amounts and Visa ticket.
$maEbit=18.897d
$maDebt=18.226d,19.000d
$maEquity=6.485d,7.737d
$commonTax=0.205d
$adyenNetInEurMillions=738.1d
$adyenGrossInEurMillions=451100d
$adyenNetGrowth=0.23d
$adyenGrossGrowth=0.30d
$visaTicket=100d
$visaExemptPercent=0.0165d
$visaExemptFixed=0.15d
$visaRegPercent=0.0005d
$visaRegFixed=0.21d

if (100d*1.05d*1.05d -ne 110.25d) { throw 'Decimal test failed.' }
$maAverageGrossCapital=($maDebt[0]+$maDebt[1]+$maEquity[0]+$maEquity[1])/2d
'Mastercard FY25 after-tax EBIT / mean gross debt plus equity: {0:P2}' -f ($maEbit*(1d-$commonTax)/$maAverageGrossCapital)
'Mastercard average gross capital USD bn: {0:N3}' -f $maAverageGrossCapital
$yield=$adyenNetInEurMillions/$adyenGrossInEurMillions*10000d
'Adyen Q3 2026 and prior-year (approximate) net spread in bp: {0:N2} and {1:N2}' -f $yield,($yield*(1d+$adyenGrossGrowth)/(1d+$adyenNetGrowth))
'Visa USD 100 e-commerce basic debit interchange, exempt vs regulated in USD: {0:N2} vs {1:N2}' -f ($visaTicket*$visaExemptPercent+$visaExemptFixed),($visaTicket*$visaRegPercent+$visaRegFixed)
