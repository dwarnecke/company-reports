$ErrorActionPreference='Stop'
# Anthropic final prospectus F-6 to F-8, F-34 to F-41 and MD&A nine-month comparisons.
# Units USD billions, except source rates as decimal ratios.
$fy24 = @{AR=[decimal]0.095; CurrentPrepaid=[decimal]2.076; LongPrepaid=[decimal]2.364; PPE=[decimal]0.019; Goodwill=[decimal]0; Intangibles=[decimal]0.005; ROU=[decimal]0.035; LeaseLiab=[decimal]0.052; AP=[decimal]0.333; Legal=[decimal]0.002; Taxes=[decimal]0.014; Matching=[decimal]0; Deferred=[decimal]0.028}
$fy25 = @{AR=[decimal]0.909; CurrentPrepaid=[decimal]2.560; LongPrepaid=[decimal]0.104; PPE=[decimal]0.146; Goodwill=[decimal]0.154; Intangibles=[decimal]0.020; ROU=[decimal]0.126; LeaseLiab=[decimal]0.117; AP=[decimal]2.511; Legal=[decimal]0.775; Taxes=[decimal]0.082; Matching=[decimal]0.541; Deferred=[decimal]0.269}
$ebitBeforeSettlement = [decimal]-6.560
$ttmEbit = [decimal]-4.096
$septModelIC = [decimal]11.304
$oldChannelRevenues = [decimal]2.545*[decimal]0.48
$newChannelRevenues = [decimal]33.242*[decimal]0.44
$feeIncrease = [decimal]4.8
$oldMaxFee = [decimal]0.322
$earlyTaxPaid = [decimal]0.046
$sales = [decimal]33.242
function Get-IC($period) {
    $period.AR+$period.CurrentPrepaid+$period.LongPrepaid+$period.PPE+$period.Goodwill+$period.Intangibles+
    $period.ROU-$period.LeaseLiab-$period.AP+$period.Legal+$period.Taxes+$period.Matching-$period.Deferred
}
if (([decimal]1+[decimal]2)/[decimal]2 -ne [decimal]1.5) {throw 'Arithmetic test failed'}
$begin = Get-IC $fy24
$end = Get-IC $fy25
$average = ($begin+$end)/[decimal]2
[pscustomobject]@{
    FY24CoreIC = $begin; FY25CoreIC = $end; AverageCoreIC=$average
    FY25NormalizedROIC = $ebitBeforeSettlement/$average
    TTMEBITToPointIC = $ttmEbit/$septModelIC
    PriorChannelRevenue = $oldChannelRevenues; NewChannelRevenue = $newChannelRevenues
    ChannelFeeRateLow = $feeIncrease/$newChannelRevenues
    ChannelFeeRateHigh = ($feeIncrease+$oldMaxFee)/$newChannelRevenues
    CashTaxToRevenue = $earlyTaxPaid/$sales
} | Format-List
