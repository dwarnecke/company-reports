# USD millions. FIS FY2025 Form 10-K pp. 51-52, 55 and Note 22.
$errorActionPreference = 'Stop'
$debt24 = [decimal]636 + [decimal]968 + [decimal]9686
$debt25 = [decimal]2729 + [decimal]1284 + [decimal]9069
$equity24 = [decimal]15700
$equity25 = [decimal]13902
$worldpay24 = [decimal]3858
$worldpay25 = [decimal]3681
$otherInvestments24 = [decimal]191
$otherInvestments25 = [decimal]193
$ebit24 = [decimal]1709
$ebit25 = [decimal]1741
$ppa25 = [decimal]668
$normalizedTax = [decimal]'.25'
$cashTaxYtd = [decimal]571
$dealCashTaxYtd = [decimal]477
$pretaxYtd = [decimal]1002
# Jack Henry FY2026 Form 10-K, pp. 41-42. Values converted from $ thousands.
$peerEbit = [decimal]'635.033'
$peerEquityEnd = [decimal]'2051.949'
$peerEquityPrior = [decimal]'2130.832'
$peerDebtEnd = [decimal]40
$peerCashEnd = [decimal]'12.056'
$peerCashPrior = [decimal]'101.953'

$cap24 = $debt24 + $equity24 - $worldpay24 - $otherInvestments24
$cap25 = $debt25 + $equity25 - $worldpay25 - $otherInvestments25
$average = ($cap24 + $cap25) / [decimal]2
if (([decimal]'1.05' * [decimal]'1.05') -ne [decimal]'1.1025') { throw 'Decimal check failed.' }
'Reported operating invested capital FY24 {0:N0}, FY25 {1:N0}, average {2:N1}' -f $cap24,$cap25,$average
'FY24 end-capital GAAP EBIT tax-effected {0:P2}; FY25 average-capital GAAP EBIT tax-effected {1:P2}' -f ($ebit24*(1-$normalizedTax)/$cap24),($ebit25*(1-$normalizedTax)/$average)
'FY25 before acquired-intangible amortization only {0:P2}' -f (($ebit25+$ppa25)*(1-$normalizedTax)/$average)
'9M26 taxes paid after identified disposition taxes: {0:N0}; on filed pretax, {1:P2}' -f ($cashTaxYtd-$dealCashTaxYtd),(($cashTaxYtd-$dealCashTaxYtd)/$pretaxYtd)
$peerAverage = ($peerEquityEnd+$peerDebtEnd-$peerCashEnd+$peerEquityPrior-$peerCashPrior)/[decimal]2
'Jack Henry FY26 average net cash-adjusted capital {0:N3}, EBIT tax-effected return {1:P2}' -f $peerAverage,($peerEbit*(1-$normalizedTax)/$peerAverage)
