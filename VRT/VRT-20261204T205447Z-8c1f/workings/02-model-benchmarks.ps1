$ErrorActionPreference = 'Stop'
# Vertiv FY2025 Form 10-K and Trane FY2025 Form 10-K, consolidated results and year-end capital tables.
[decimal]$tranePretax = 3678.6
[decimal]$traneTax = 705.9
[decimal]$traneEBIT = 3967.4
[decimal]$traneIC25 = 8600.9 + 693.0 + 3922.1 - 1763.3
[decimal]$traneIC24 = 7486.9 + 452.2 + 4318.1 - 1590.1
[decimal]$vrtPretax = 1741.9
[decimal]$vrtCashTax = 428.2
[decimal]$vrtGAAPTax = 409.1
[decimal]$currentPreTax = 2053.1
[decimal]$currentTax = 400.7
[decimal]$g = 0.035
[decimal]$r = 0.097
[decimal]$returnA = 0.12
[pscustomobject]@{
    TraneIC25 = $traneIC25; TraneIC24 = $traneIC24
    TraneAfterTaxOperatingReturn = $traneEBIT * (1 - $traneTax / $tranePretax) / (($traneIC25 + $traneIC24) / 2)
    VertivFY25CashTaxShare = $vrtCashTax / $vrtPretax
    VertivFY25EffectiveTaxRate = $vrtGAAPTax / $vrtPretax
    Vertiv9M26EffectiveTaxRate = $currentTax / $currentPreTax
    TerminalReinvestmentA = $g / $returnA
    TerminalReinvestmentOtherGoingConcerns = $g / $r
} | Format-List
