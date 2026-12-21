$ErrorActionPreference = 'Stop'

# Alphabet 2025 Form 10-K, Items 7 and 8, and Q3 2026 Form 10-Q, Items 1 and 2.
# USD millions. Positive capex and acquisitions are cash uses.
$fy23 = @{ Revenue=307394; EBIT=84293; NetIncome=73795; Depreciation=11946; Capex=32251; SBC=22460; Acquisitions=495; RnD=45427; OCF=101746; OtherInvesting=1051; AR=-7833; Inventory=0; OtherAssets=-2143; AP=664; Accruals=3937; RevenueShare=482; DeferredRevenue=525; Interest=308; CapitalizedInterest=181; Buybacks=62184; Repurchased=528 }
$fy24 = @{ Revenue=350018; EBIT=112390; NetIncome=100118; Depreciation=15311; Capex=52535; SBC=22785; Acquisitions=2931; RnD=49326; OCF=125299; OtherInvesting=2667; AR=-5891; Inventory=0; OtherAssets=-1397; AP=359; Accruals=-1161; RevenueShare=1059; DeferredRevenue=1043; Interest=268; CapitalizedInterest=194; Buybacks=62047; Repurchased=379 }
$fy25 = @{ Revenue=402836; EBIT=129039; NetIncome=132170; Depreciation=21136; Capex=91447; SBC=24953; Acquisitions=1592; RnD=61087; OCF=164713; OtherInvesting=2370; AR=-8779; Inventory=0; OtherAssets=-4542; AP=907; Accruals=12939; RevenueShare=899; DeferredRevenue=2420; Interest=736; CapitalizedInterest=447; Buybacks=45398; Repurchased=240 }
# Inventory and revenue share are grouped where the source does not display them separately.
$nine25 = @{ Revenue=289007; EBIT=93105; NetIncome=97715; Depreciation=15096; Capex=63596; SBC=17882; Acquisitions=1425; RnD=42515; OCF=112311; OtherInvesting=1845; AR=-3582; Inventory=-1154; OtherAssets=-2906; AP=-771; Accruals=6299; RevenueShare=0; DeferredRevenue=1317; Interest=438; CapitalizedInterest=301 }
$nine26 = @{ Revenue=357269; EBIT=121042; NetIncome=201239; Depreciation=21955; Capex=131953; SBC=23338; Acquisitions=34103; RnD=55891; OCF=127149; OtherInvesting=879; AR=-10821; Inventory=-10959; OtherAssets=-17757; AP=1925; Accruals=-860; RevenueShare=0; DeferredRevenue=3340; Interest=2778; CapitalizedInterest=1000 }
$fy25Sales = [ordered]@{ Search=224532; YouTubeAds=40367; Network=29792; SubscriptionsPlatformsDevices=48030; Cloud=58705; OtherBets=1537; Hedges=-127 }
$nine25Sales = @{ Search=161459; YouTubeAds=28984; Network=21964; SubscriptionsPlatformsDevices=34452; Cloud=41041; OtherBets=1167; Hedges=-60 }
$nine26Sales = @{ Search=187020; YouTubeAds=32145; Network=21729; SubscriptionsPlatformsDevices=39585; Cloud=75505; OtherBets=1165; Hedges=120 }
$fy25Op = [ordered]@{ Services=139404; Cloud=13910; OtherBets=-7515; Unallocated=-16760 }
$nine25Op = @{ Services=99272; Cloud=8597; OtherBets=-3898; Unallocated=-10866 }
$nine26Op = @{ Services=119290; Cloud=26533; OtherBets=-5946; Unallocated=-18835 }
$shareOct = 5888, 827, 5579
$rsuProxy = [decimal]112
$preferredPerSeries = [decimal]9.625
$preferredMin = [decimal]2.2520 + [decimal]2.2740
$preferredMax = [decimal]2.8160 + [decimal]2.8420
$fy25EquityGain = [decimal]24080
$nine25EquityGain = [decimal]21778
$nine26EquityGain = [decimal]127282
$fy25OCFWorkingCapitalKeys = 'AR','Inventory','OtherAssets','AP','Accruals','RevenueShare','DeferredRevenue'

if (([decimal]100 + [decimal]40 - [decimal]30) / [decimal]10 -ne 11) { throw 'Decimal calculation failed.' }

function Get-OperatingWorkingCapitalUse($period) {
    $total = [decimal]0
    foreach ($key in $fy25OCFWorkingCapitalKeys) { $total -= [decimal]$period[$key] }
    return $total
}

$ttm = @{}
foreach ($key in $nine26.Keys) { $ttm[$key] = [decimal]$fy25[$key] + [decimal]$nine26[$key] - [decimal]$nine25[$key] }
foreach ($key in @('Revenue','EBIT','NetIncome','Depreciation','Capex','SBC','Acquisitions','RnD','OCF','OtherInvesting')) {
    '{0}: {1} | {2} | {3} | {4}' -f $key,$ttm[$key],$fy25[$key],$fy24[$key],$fy23[$key]
}
'WorkingCapitalUse: {0} | {1} | {2} | {3}' -f (Get-OperatingWorkingCapitalUse $ttm),(Get-OperatingWorkingCapitalUse $fy25),(Get-OperatingWorkingCapitalUse $fy24),(Get-OperatingWorkingCapitalUse $fy23)
'TTM additionally disclosed acquired-intangible amortization vs FY: FY plus 545, FY total unavailable in annual cash flow statement.'
$salesTtm = [decimal]0
foreach ($key in $fy25Sales.Keys) {
    $ttmValue = [decimal]$fy25Sales[$key] + [decimal]$nine26Sales[$key] - [decimal]$nine25Sales[$key]
    $salesTtm += $ttmValue
    'Sales {0}: {1}' -f $key,$ttmValue
}
$opTtm = [decimal]0
foreach ($key in $fy25Op.Keys) {
    $ttmValue = [decimal]$fy25Op[$key] + [decimal]$nine26Op[$key] - [decimal]$nine25Op[$key]
    $opTtm += $ttmValue
    'EBIT {0}: {1}' -f $key,$ttmValue
}
if ($salesTtm -ne $ttm.Revenue -or $opTtm -ne $ttm.EBIT) { throw 'Segment reconciliation failed.' }
foreach ($period in @($ttm,$fy25,$fy24,$fy23)) {
    'EBIT margin: {0:F2}%; OCF less cash capex {1}' -f ([decimal]100 * $period.EBIT / $period.Revenue),($period.OCF - $period.Capex)
}
foreach ($year in @($fy23,$fy24,$fy25)) {
    'Repurchase average: {0:F2}' -f ([decimal]$year.Buybacks / $year.Repurchased)
}
$basic = [decimal]($shareOct[0] + $shareOct[1] + $shareOct[2])
'October basic: {0}; operating diluted before preferred {1}; preferred gross share equivalents {2:F3}-{3:F3}; gross diluted including preferred {4:F3}-{5:F3}' -f $basic,($basic+$rsuProxy),($preferredPerSeries*$preferredMin),($preferredPerSeries*$preferredMax),($basic+$rsuProxy+$preferredPerSeries*$preferredMin),($basic+$rsuProxy+$preferredPerSeries*$preferredMax)
'Gross TTM interest coverage: {0:F2}x; reported net of capitalized interest coverage: {1:F2}x' -f ($ttm.EBIT / ($ttm.Interest + $ttm.CapitalizedInterest)),($ttm.EBIT / $ttm.Interest)
'TTM equity gains: {0}' -f ($fy25EquityGain+$nine26EquityGain-$nine25EquityGain)
