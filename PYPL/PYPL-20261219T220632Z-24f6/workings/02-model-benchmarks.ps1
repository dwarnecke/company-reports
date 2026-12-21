$ErrorActionPreference = 'Stop'

# Reported amounts in USD billions unless otherwise indicated.
# Visa FY2026 10-K: Income Statement, Consolidated Balance Sheets and Note 11.
$visaEbit = [decimal]28.110
$visaTaxRate = [decimal]0.163
$visaDebt2026 = [decimal]22.586
$visaDebt2025 = [decimal]25.392
$visaEquity2026 = [decimal]36.111
$visaEquity2025 = [decimal]37.909
# PayPal FY2025 10-K and Q3 2026 10-Q: tax, income, debt, equity and liquidity.
$paypalEbit = [decimal]6.065
$paypalNormalizedTax = [decimal]0.22
$paypalDebt2025 = [decimal]11.583
$paypalDebt2024 = [decimal]11.070
$paypalEquity2025 = [decimal]20.256
$paypalEquity2024 = [decimal]20.417
$paypalLiquid2025 = [decimal]12.848
$paypalLiquid2024 = [decimal]13.947
$pretax = @([decimal]5.411,[decimal]5.329,[decimal]6.292,[decimal]4.077)
$cashTaxes = @([decimal]2.1,[decimal]1.0,[decimal]1.1,[decimal]0.420)
# Adyen FY2025 release. Take rate divides like currency by like currency.
$adyenNetRevenueEurBn = [decimal]2.3642
$adyenProcessedEurBn = [decimal]1394.3
# Toast FY2025 10-K and earnings release.
$toastPaymentGrossProfit = [decimal]0.950
$toastPaymentVolume = [decimal]195.1
# Visa card-not-present public schedule and Fed Regulation II. Prices in dollars.
$ticket = [decimal]80
$visaExemptFixed = [decimal]0.15
$visaExemptVariable = [decimal]0.0165
$visaRegulatedFixed = [decimal]0.22
$visaRegulatedVariable = [decimal]0.0005

if (([decimal]100 / [decimal]2) -ne 50) { throw 'Arithmetic check failed.' }
$visaReturn = $visaEbit * (1 - $visaTaxRate) / (($visaDebt2026+$visaEquity2026+$visaDebt2025+$visaEquity2025)/2)
$paypalReturn = $paypalEbit * (1 - $paypalNormalizedTax) / (($paypalDebt2025+$paypalEquity2025+$paypalDebt2024+$paypalEquity2024)/2)
$paypalExLiquid = $paypalEbit * (1 - $paypalNormalizedTax) / (($paypalDebt2025+$paypalEquity2025+$paypalDebt2024+$paypalEquity2024-$paypalLiquid2025-$paypalLiquid2024)/2)
$exemptBp = 10000 * ($visaExemptFixed / $ticket + $visaExemptVariable)
$regulatedBp = 10000 * ($visaRegulatedFixed / $ticket + $visaRegulatedVariable)
[pscustomobject]@{
    VisaGrossCapitalReturn=$visaReturn
    PayPalGrossCapitalReturn=$paypalReturn
    PayPalAllQuotedLiquidAssetsExcludedReturn=$paypalExLiquid
    AdyenNetRevenueBpsOfVolume=10000*$adyenNetRevenueEurBn/$adyenProcessedEurBn
    ToastPaymentGrossProfitBpsOfVolume=10000*$toastPaymentGrossProfit/$toastPaymentVolume
    VisaExemptCnpBpAt80=$exemptBp
    VisaCoveredCnpBpAt80=$regulatedBp
    FivePointFundingMixShiftBp=($exemptBp-$regulatedBp)*[decimal]0.05
    EffectiveCashTaxProxies=@(for ($i=0; $i -lt $pretax.Length; $i++) { $cashTaxes[$i] / $pretax[$i] })
} | ConvertTo-Json
