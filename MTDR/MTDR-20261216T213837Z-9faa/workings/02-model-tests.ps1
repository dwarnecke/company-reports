param([switch]$Markdown)
$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tests = @(
    @{Key='WtiCentral'; Covers='A,D,E,F'; Low=60d; High=75d; Higher='repeated sanctioned replacement at higher WTI and constrained conventional spare'; Lower='repeatable shale at lower costs or large unconstrained cheaper supply'},
    @{Key='WtiSupply'; Covers='B'; Low=46d; High=59d; Higher='low-price shale attrition outpaces alternative supply'; Lower='low-cost conventional projects can sustain flow despite slower fuel use'},
    @{Key='WtiScarcity'; Covers='C'; Low=75d; High=93d; Higher='broad conventional sanction hurdles and depleted core drilling'; Lower='large offshore or OPEC additions can be sanctioned below the stressed hurdle'},
    @{Key='BaseDecline'; Covers='A–F'; Low=0.25d; High=0.36d; Higher='local operating disclosure shows a larger base decline from wells concentrated in early life'; Lower='regional vintage data indicate older oil-heavy production declines more slowly'},
    @{Key='FirstYearOil'; Covers='A–F'; Low=0.34d; High=0.46d; Higher='analog pads achieve repeatable first-year oil per net turned-in-line well'; Lower='multi-pad data show lower net oil conversion, interference or more gas'},
    @{Key='CostFoot'; Covers='A–F'; Low=760d; High=900d; Higher='nearby operators have higher absolute D&C per foot under comparable designs'; Lower='longer laterals and shared facilities reduce repeatable cost per foot'},
    @{Key='LandBudget'; Covers='A–F'; Low=100d; High=380d; Higher='comparable undeveloped acquisitions require more recurring spend per location'; Lower='organic extensions or low-cost bolt-ons replenish proved undeveloped inventory'},
    @{Key='GasRealized'; Covers='A–F'; Low=2.15d; High=3.55d; Higher='realized basis materially improves with takeaway and LNG demand'; Lower='associated-gas supply widens net discounts or transport uses lower-valued volumes'},
    @{Key='OilDifferential'; Covers='A–F'; Low=0.4d; High=3d; Higher='underlying Permian realized discount persists after hedges'; Lower='physical Midland or Gulf Coast sold barrels clear near WTI'},
    @{Key='LeaseCost'; Covers='A–F'; Low=4.75d; High=6.50d; Higher='water, lease and maintenance costs rise with a mature field or tighter disposal'; Lower='experience from nearby reported LOE and recycling supports durable savings'},
    @{Key='Fee'; Covers='A–F'; Low=0.48d; High=0.69d; Higher='contracted tariff and third-party fee income demonstrate strong flow economics'; Lower='new plant competition reprices recontracting'},
    @{Key='Growth'; Covers='A–F'; Low=0.01d; High=0.025d; Higher='long-run nominal price inflation and paid replacement support stable or rising real output'; Lower='secular decline lowers physical replacement even at full-cycle prices'},
    @{Key='Tax'; Covers='A–F'; Low=0.22d; High=0.28d; Higher='cash state tax plus federal tax on mature operations increases'; Lower='durable deductions or lower blended state burden'},
    @{Key='WorkingRatio'; Covers='A–F'; Low=-0.06d; High=0d; Higher='reported receivables outgrow royalties and payable funding'; Lower='stable payable terms fund more working capital'},
    @{Key='RateParent'; Covers='A–F'; Low=0.060d; High=0.081d; Higher='RBL margins or refinancing coupons reset upward after the capital expansion'; Lower='lower cost term-out and debt claim mix'},
    @{Key='RateJoint'; Covers='A–F'; Low=0.063d; High=0.082d; Higher='incremental funding prices above the November issue'; Lower='secured revolver reprices below notes yield'},
    @{Key='TaxPool'; Covers='A–F'; Low=0d; High=43d; Higher='tax footnotes confirm remaining carryforward or credits after 2026'; Lower='carryforward used on 2026 taxable earnings or credits unavailable'},
    @{Key='Inflation'; Covers='A–F'; Low=0.015d; High=0.025d; Higher='forward long-run input and commodity inflation above goal'; Lower='durable lower industry pricing and cost inflation'}
)
$baseline = & $model -Objects
$rank = foreach ($test in $tests) {
    $lo = & $model -Overrides @{$test.Key=$test.Low} -Objects
    $hi = & $model -Overrides @{$test.Key=$test.High} -Objects
    [pscustomobject]@{
        Key=$test.Key; Covers=$test.Covers; Low=$test.Low; High=$test.High
        ValueLow=$lo.Weighted; ValueHigh=$hi.Weighted; Width=[math]::Abs($hi.Weighted-$lo.Weighted)
        Higher=$test.Higher; Lower=$test.Lower
    }
}
$rank = $rank | Sort-Object Width -Descending
if (!$Markdown) {
    'Base: {0:F4}' -f $baseline.Weighted
    $rank | Format-Table Key,Covers,Low,High,@{n='ValueLow';e={'{0:F3}' -f $_.ValueLow}},@{n='ValueHigh';e={'{0:F3}' -f $_.ValueHigh}},@{n='Width';e={'{0:F3}' -f $_.Width}} -AutoSize
    return
}
'Base: {0:F4}' -f $baseline.Weighted
'| Assumption | Covers | Low | High | Weighted value at low | Weighted value at high | Evidence that would raise it | Evidence that would lower it |'
'|---|---|---:|---:|---:|---:|---|---|'
foreach ($x in $rank) {
    '| {0} | {1} | {2} | {3} | {4:F4} | {5:F4} | {6} | {7} |' -f $x.Key,$x.Covers,$x.Low,$x.High,$x.ValueLow,$x.ValueHigh,$x.Higher,$x.Lower
}

