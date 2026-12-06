$ErrorActionPreference = 'Stop'

# USD and common shares, both in millions, except rates and per-share values.
$cash = [decimal]2393
$shortInvestments = [decimal]2214
$longInvestments = [decimal]2354
$commercialPaper = [decimal]2100
$commercialPaperRate = [decimal]0.0405
$revolver = [decimal]3000
$notes = @(
    @{ Face = 750;  Coupon = [decimal]0.0425 },
    @{ Face = 1500; Coupon = [decimal]0.014 },
    @{ Face = 600;  Coupon = [decimal]0.047 },
    @{ Face = 650;  Coupon = [decimal]0.0505 },
    @{ Face = 1250; Coupon = [decimal]0.054 },
    @{ Face = 750;  Coupon = [decimal]0.063 }
)
$ebit = [decimal]1493
$fy25Interest = [decimal]23
$nineMonth26Interest = [decimal]153
$nineMonth25Interest = [decimal]18
$shares = [decimal]1037.917
$quarterlyIncrementalDilution = [decimal]8.069
$priorShares = @([decimal]1023.621, [decimal]1032.437, [decimal]1047.278)
$buybacks = @(
    @{ Period = 'FY23'; Cash = 538; Shares = [decimal]4.500 },
    @{ Period = 'FY24'; Cash = 696; Shares = [decimal]3.955 },
    @{ Period = 'FY25'; Cash = 1840; Shares = [decimal]10.297 },
    @{ Period = '9M26'; Cash = 2225; Shares = [decimal]20.1 }
)
$equityDebtCashStrategicDTA = @(
    @{ FY = 'FY24'; Equity = 9609; Debt = 1489; Liquid = 9873; Strategic = 472; DTA = 1385 },
    @{ FY = 'FY25'; Equity = 12964; Debt = 1491; Liquid = 10055; Strategic = 1542; DTA = 1056 }
)
$armisConsideration = [decimal]7637
$armisAnnouncementARR = [decimal]340
$moveworksConsideration = [decimal]2407

if (([decimal]100 * [decimal]0.05) -ne [decimal]5) { throw 'Decimal check failed' }
$notesFace = [decimal]0
$annualCoupon = [decimal]0
foreach ($note in $notes) {
    $notesFace += [decimal]$note.Face
    $annualCoupon += [decimal]$note.Face * $note.Coupon
}
$liquidAssets = $cash + $shortInvestments + $longInvestments
$annualInterestProxy = $annualCoupon + $commercialPaper * $commercialPaperRate
$ttmInterest = $fy25Interest + $nineMonth26Interest - $nineMonth25Interest
'Gross principal: {0}; Liquid assets: {1}; Net principal: {2}' -f ($notesFace + $commercialPaper),$liquidAssets,($notesFace + $commercialPaper - $liquidAssets)
'Undrawn revolver: {0}; Remaining if replacing all CP: {1}' -f $revolver,($revolver - $commercialPaper)
'TTM interest: {0}; TTM EBIT coverage: {1:F2}; Annualized interest proxy: {2:F2}; EBIT/annualized interest: {3:F2}' -f $ttmInterest,($ebit / $ttmInterest),$annualInterestProxy,($ebit / $annualInterestProxy)
'Current diluted proxy: {0}; FY25-to-Q3 basic change: {1:P2}; FY23-to-Q3 basic change: {2:P2}' -f ($shares + $quarterlyIncrementalDilution),($shares / $priorShares[2] - 1),($shares / $priorShares[0] - 1)
foreach ($buyback in $buybacks) {
    '{0} average buyback price: {1:F2}' -f $buyback.Period,([decimal]$buyback.Cash / $buyback.Shares)
}
foreach ($snapshot in $equityDebtCashStrategicDTA) {
    $operatingCapital = [decimal]$snapshot.Equity + $snapshot.Debt - $snapshot.Liquid - $snapshot.Strategic - $snapshot.DTA
    '{0} net operating capital proxy: {1}' -f $snapshot.FY,$operatingCapital
}
'Armis price to disclosed ARR floor: {0:F2}; Armis and Moveworks price: {1}' -f ($armisConsideration / $armisAnnouncementARR),($armisConsideration + $moveworksConsideration)
