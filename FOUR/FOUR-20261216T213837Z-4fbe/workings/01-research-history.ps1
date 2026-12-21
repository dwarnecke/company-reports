# Historical USD million period inputs, except the Global Blue source values in EUR
# thousands and EUR billions used only in like-currency ratios.
$years = @(2019,2020,2021,2022)
$revenue = @([decimal]731.4,[decimal]766.9,[decimal]1367.5,[decimal]1993.6)
$ebit = @([decimal]-4.4,[decimal]-57.6,[decimal]-49.2,[decimal]94.7)
$property = @([decimal]8.2,[decimal]4.8,[decimal]8.2,[decimal]8.0)
$leased = @([decimal]0,[decimal]14.5,[decimal]45.9,[decimal]53.8)
$receivables = @([decimal]-18.6,[decimal]-19.3,[decimal]-120.7,[decimal]4.1)
$contractAssets = @([decimal]-2.4,[decimal]-0.6,[decimal]-0.3,[decimal]0)
$prepaids = @([decimal]-2.7,[decimal]-1.2,[decimal]-0.4,[decimal]-1.5)
$inventory = @([decimal]-1.7,[decimal]1.2,[decimal]1.8,[decimal]2.8)
$payables = @([decimal]12.3,[decimal]-2.0,[decimal]56.5,[decimal]37.3)
$accrued = @([decimal]6.0,[decimal]-5.3,[decimal]5.1,[decimal]8.1)
$deferred = @([decimal]1.1,[decimal]1.2,[decimal]0.7,[decimal]-2.2)
$firstDataPeak = [decimal]3277.2
$firstDataTrough = [decimal]3062.8
$firstDataPhysicalPeak = [decimal]283.9
$firstDataPhysicalTrough = [decimal]199.1
$tourismPeak = [decimal]1499
$tourismTrough = [decimal]563
$globalBlueRefundPeak = [decimal]359557
$globalBlueRefundTrough = [decimal]30826
$globalBlueGroupPeak = [decimal]420400
$globalBlueGroupTrough = [decimal]44696
$globalBlueTfsNetRevenueFY25Millions = [decimal]384.5
$globalBlueTfsSpendFY25Billions = [decimal]24.1
$toastRevenue2025 = [decimal]5037
$toastCost2025 = [decimal]3891
$toastVolume2025Billions = [decimal]195.1
if ([decimal]0.30 + [decimal]0.60 -ne [decimal]0.90) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal arithmetic check: 0.30 + 0.60 = 0.90'
$margin = @(0..3 | ForEach-Object { $ebit[$_] / $revenue[$_] * 100 })
0..3 | ForEach-Object {
    $wc = -($receivables[$_]+$contractAssets[$_]+$prepaids[$_]+$inventory[$_]+$payables[$_]+$accrued[$_]+$deferred[$_])
    [pscustomobject]@{ Year = $years[$_]; OperatingMarginPct = [decimal]::Round($margin[$_],2);
        PhysicalCapex = $property[$_]+$leased[$_]; OrdinaryWorkingCapitalInvestment = $wc }
} | Format-Table -AutoSize
[pscustomobject]@{
    Shift4AverageOperatingMargin2019To2021 = ($margin[0]+$margin[1]+$margin[2])/3
    Shift4AverageOperatingMargin2019To2022 = ($margin[0]+$margin[1]+$margin[2]+$margin[3])/4
    FirstDataRetailAlliancesRevenueFallPct = (1-$firstDataTrough/$firstDataPeak)*100
    FirstDataPhysicalCapexFallPct = (1-$firstDataPhysicalTrough/$firstDataPhysicalPeak)*100
    InternationalTouristReceiptsNominalFallPct = (1-$tourismTrough/$tourismPeak)*100
    GlobalBlueTfsRevenueFallPct = (1-$globalBlueRefundTrough/$globalBlueRefundPeak)*100
    GlobalBlueGroupRevenueFallPct = (1-$globalBlueGroupTrough/$globalBlueGroupPeak)*100
    GlobalBlueTfsNetYieldPct = $globalBlueTfsNetRevenueFY25Millions/($globalBlueTfsSpendFY25Billions*1000)*100
    ToastFintechGrossProfitBps = ($toastRevenue2025-$toastCost2025)/$toastVolume2025Billions*10
} | Format-List
