$ErrorActionPreference = 'Stop'

# USD millions, except share counts expressed in millions.
$augustDebt = @(2350,2150,1590,450,82.390,99.215)
$noteCoupons = @(@(2350,0.0925),@(2150,0.0675),@(1590,0.07),@(450,0.0275),@(1490,0.085))
[decimal]$decemberNote = 1490
[decimal]$noteIssuePrice = 0.95607
[decimal]$escrow = 989
[decimal]$unrestricted = 2949.909
[decimal]$topCoUnrestricted = 2909.372
[decimal]$restricted = 728.0
[decimal]$revolver = 430
[decimal]$drawn = 82.390
[decimal]$lettersOfCredit = 241
[decimal]$commonNovember = 321.551578
[decimal]$commonFY25 = 224.909669
[decimal]$commonFY26 = 287.883603
[decimal]$commonAugust = 297.066995
[decimal]$rsu = 7.767668
[decimal]$psu = 7.475
[decimal]$warrants = 28.1
[decimal]$preferredG = 14.75
[decimal]$illustrativeConversionPrice = 34
[decimal]$convertibleShares = 46.1
[decimal]$buybackCost = 31.342
[decimal]$sharesRepurchased = 4.258397
[decimal]$cashInterest = 497.215
[decimal]$trailingEbit = -289.079
[decimal]$quarterInterestExpense = 77.383
[decimal]$quarterSiteNoi = 58.829
[decimal]$quarterAdjustedEbit = 37.816
[decimal]$legacyRevenue = 154.403
[decimal]$legacyProfit = 48.337
[decimal]$legacyNameplate = 286
[decimal]$siteNoi = 2300
[decimal]$signedMW = 1560
[decimal]$lowBuildCostPerMW = 11
[decimal]$highBuildCostPerMW = 13
$leaseTerms = @(@(10710,15),@(4820,15),@(7500,15),@(7500,15),@(5200,15),@(5400,18))

if ([decimal]200 * [decimal]0.05 -ne [decimal]10) { throw 'Known coupon calculation failed.' }
[decimal]$principal = 0
foreach ($amount in $augustDebt) { $principal += [decimal]$amount }
[decimal]$coupons = 0
foreach ($note in $noteCoupons) { $coupons += [decimal]$note[0] * [decimal]$note[1] }
[decimal]$averageRent = 0
foreach ($lease in $leaseTerms) { $averageRent += [decimal]$lease[0] / [decimal]$lease[1] }
$grossShareCount = $commonNovember + $rsu + $psu + $warrants
'August principal {0:N3}; August carrying {1:N3}; December partial principal bridge {2:N3}; annual bonds coupon {3:N3}' -f $principal,($principal-[decimal]345.013),($principal+$decemberNote),$coupons
'Cash and restricted {0:N3}; unused revolver {1:N3}; note proceeds pre-fees {2:N3}; non-escrow pre-fees/repayment {3:N3}' -f ($unrestricted+$restricted),($revolver-$drawn-$lettersOfCredit),($decemberNote*$noteIssuePrice),($decemberNote*$noteIssuePrice-$escrow)
'Consolidated cash outside TopCo 2, before other restrictions {0:N3}' -f ($unrestricted-$topCoUnrestricted)
'Shares gross {0:N3}; illustrative if G converts {1:N3}; also fully converting notes {2:N3}' -f $grossShareCount,($grossShareCount+$preferredG/$illustrativeConversionPrice),($grossShareCount+$preferredG/$illustrativeConversionPrice+$convertibleShares)
'Buyback price {0:N3}; change FY25 to FY26 {1:P2}; FY26 to November {2:P2}; August to November {3:P2}' -f ($buybackCost/$sharesRepurchased),($commonFY26/$commonFY25-1),($commonNovember/$commonFY26-1),($commonNovember/$commonAugust-1)
'EBIT/cash interest {0:N2}; quarter adjusted EBIT/expense {1:N2}; quarter site NOI/expense {2:N2}' -f ($trailingEbit/$cashInterest),($quarterAdjustedEbit/$quarterInterestExpense),($quarterSiteNoi/$quarterInterestExpense)
'Legacy revenue/MW {0:N3}; profit/MW {1:N3}; margin {2:P2}' -f ($legacyRevenue/$legacyNameplate),($legacyProfit/$legacyNameplate),($legacyProfit/$legacyRevenue)
'Annual average portfolio rent {0:N3}; rent per MW {1:N3}; NOI/build cost range {2:P2} to {3:P2}' -f $averageRent,($averageRent/$signedMW),($siteNoi/($signedMW*$highBuildCostPerMW)),($siteNoi/($signedMW*$lowBuildCostPerMW))
