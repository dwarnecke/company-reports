$ErrorActionPreference = 'Stop'
[decimal]$r = 0.0955
[decimal]$growth = 0.0275
[decimal]$leverage = [decimal]6.092/[decimal]13.556
[decimal]$shares = 0.385
[decimal]$tax = [decimal]2.100/[decimal]9.393
[decimal]$book25 = 11.623 + [decimal]6.210 - 5.431 - 1.164
[decimal]$book26 = 12.161 + [decimal]6.092 - 4.726 - 1.221
[decimal]$normEBIT = 9.428 + [decimal]0.070 + 0.092 + 0.044 + 0.047
[decimal]$bookReturn = $normEBIT*(1-$tax)/(($book25+$book26)/2)
[decimal]$rdAsset25 = 4.294 + [decimal]3.944*2/3 + [decimal]3.473/3
[decimal]$rdAsset26 = 4.829 + [decimal]4.294*2/3 + [decimal]3.944/3
[decimal]$rdAmort = ([decimal]3.473+3.944+4.294)/3
[decimal]$adjustedReturn = ($normEBIT+4.829-$rdAmort)*(1-$tax)/(($book25+$book26+$rdAsset25+$rdAsset26)/2)
'Historical return {0:P3}, R&D adjusted {1:P3}' -f $bookReturn,$adjustedReturn

$valuation = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-corrected-valuation.csv"
[decimal]$premium = 0
foreach ($v in $valuation) {
    $count = if ($v.ID -eq 'B') {20} else {10}
    [decimal]$discount = 1
    for ($i=1; $i -le $count; $i++) { $discount *= 1+$r }
    [decimal]$atRate = $growth*[decimal]$v.TermNOPAT/$r
    [decimal]$uplift = ($atRate-[decimal]$v.TermNetInvestment)*(1-$leverage)/($r-$growth)/$discount/$shares
    $premium += [decimal]$v.Probability*$uplift
    '{0} capital-return premium ${1:F4} per share' -f $v.ID,$uplift
}
'Weighted capital-return premium ${0:F4} per share' -f $premium

# GuruFocus article, December 9, 2026, stated earnings-based two-stage calculation.
[decimal]$outsideEPS = 18.25
[decimal]$outsideDiscount = 1
[decimal]$firstStage = 0
[decimal]$secondStage = 0
for ($i=1; $i -le 20; $i++) {
    $outsideDiscount *= 1+[decimal]0.11
    if ($i -le 10) {
        $outsideEPS *= 1+[decimal]0.262
        $firstStage += $outsideEPS/$outsideDiscount
    } else {
        $outsideEPS *= 1+[decimal]0.04
        $secondStage += $outsideEPS/$outsideDiscount
    }
}
'Outside literal stages ${0:F4} and ${1:F4} with reported-to-literal factors {2:P2} and {3:P2}' -f $firstStage,$secondStage,([decimal]261.01/$firstStage),([decimal]309.27/$secondStage)

[decimal]$oldDelivery = 2.955
[decimal]$oldSeparateAmort = 0.150
[decimal]$newSeparateAmort = 0.202
[decimal]$newDelivery = $oldDelivery-($newSeparateAmort-$oldSeparateAmort)
if ($oldDelivery+$oldSeparateAmort -ne $newDelivery+$newSeparateAmort) { throw 'Amortization reclassification did not reconcile' }
'FY26 delivery and separate acquired amortization on comparable basis {0:F3}/{1:F3}, {2:P2}/{3:P2}' -f $newDelivery,$newSeparateAmort,($newDelivery/[decimal]26.642),($newSeparateAmort/[decimal]26.642)
