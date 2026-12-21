$ErrorActionPreference = 'Stop'
# MarketScreener, Projected Income Statement, retrieved December 19, 2026.
# Full calendar fiscal years and quarter stubs, CNY millions. Separately pooled rows.
$annualRevenue = @([decimal]817911,[decimal]889275,[decimal]971928)
$annualNet = @([decimal]226081,[decimal]221852,[decimal]242029)
$annualEBIT = @([decimal]255898,[decimal]253471,[decimal]276476)
$annualEBT = @([decimal]280190,[decimal]275885,[decimal]301341)
$annualInterest = @([decimal]13186,[decimal]11879,[decimal]11347)
$knownQuarterRevenue = @([decimal]209081,[decimal]232698)
$knownQuarterNet = [decimal]48783
$quarter2026EBT = [decimal]60450
$quarter2026EBIT = [decimal]57767
$quarter2026Interest = [decimal]3668

# UOB Kay Hian, 19 November 2026, P&L table p. 3 (reported and separately adjusted profit).
$brokerRevenue = @([decimal]821925.6,[decimal]902998.7,[decimal]987415.6)
$brokerNet = @([decimal]209302.1,[decimal]227734.7,[decimal]251372.8)
$brokerAdjusted = @([decimal]242947.9,[decimal]266183.6,[decimal]293198.4)
$brokerOther = @([decimal]17003,[decimal]18703.3,[decimal]20573.6)
$brokerAssoc = @([decimal]2309,[decimal]6917,[decimal]6917)
$brokerPretax = @([decimal]260637.7,[decimal]284249,[decimal]320192.3)
$brokerTaxes = @([decimal]46554.6,[decimal]51733.3,[decimal]64038.5)
$brokerTargetHKD = [decimal]500
$morningstarFairHKD = [decimal]780
$tigerTargetHKD = [decimal]560

# Run's spot and independent model adjustments. Owner EPS uses the same ADS count for all rows.
$fx = [decimal]6.70269
$hkdCny = [decimal]0.85591
$shares = [decimal]9.122952544
$stub = [decimal]12/92
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-periods.csv')
function Usd([decimal]$million) { $million/1000/$fx }
function Rolling([decimal[]]$annual,[decimal[]]$quarters,[int]$period) {
    Usd ($annual[$period]+$stub*($quarters[$period-1]-$quarters[$period]))
}
function QuarterByShare([decimal[]]$annual,[decimal]$weight) {
    foreach ($amount in $annual) { $amount*$weight }
}

if ((Usd 6702.69) -ne [decimal]1) { throw 'Known FX conversion failed.' }
$revenueQ4 = @($knownQuarterRevenue[0],$knownQuarterRevenue[1],($annualRevenue[2]*$knownQuarterRevenue[1]/$annualRevenue[1]))
$netQ4 = @(QuarterByShare $annualNet ($knownQuarterNet/$annualNet[0]))
$marketResidual = @(foreach ($i in 0..2) { $annualEBT[$i]-$annualEBIT[$i]+$annualInterest[$i] })
$residualQuarter = $quarter2026EBT-$quarter2026EBIT+$quarter2026Interest
$residualQ4 = @(QuarterByShare $marketResidual ($residualQuarter/$marketResidual[0]))
$brokerBasis = @(foreach ($i in 0..2) {
    ($brokerOther[$i]+$brokerAssoc[$i])*(1-$brokerTaxes[$i]/$brokerPretax[$i])
})

$comparison = foreach ($period in 1..2) {
    $base = $model[$period-1]
    $consensusRevenue = Rolling $annualRevenue $revenueQ4 $period
    $consensusNI = Rolling $annualNet $netQ4 $period
    $delta = $consensusNI-[decimal]$base.ANI
    $scale = ($consensusRevenue-[decimal]$base.ASales)*[decimal]$base.ANI/[decimal]$base.ASales
    $affiliateAndOther = Rolling $marketResidual $residualQ4 $period
    $q4SalesWeight = $knownQuarterRevenue[1]/$annualRevenue[1]
    $q4NetWeight = $knownQuarterNet/$annualNet[0]
    $uobRevenue = Rolling $brokerRevenue @(QuarterByShare $brokerRevenue $q4SalesWeight) $period
    $uobNI = Rolling $brokerNet @(QuarterByShare $brokerNet $q4NetWeight) $period
    $uobAdjNI = Rolling $brokerAdjusted @(QuarterByShare $brokerAdjusted $q4NetWeight) $period
    $basis = Rolling $brokerBasis @(QuarterByShare $brokerBasis $q4NetWeight) $period
    $uobGap = $uobNI-[decimal]$base.ANI
    $uobScale = ($uobRevenue-[decimal]$base.ASales)*[decimal]$base.ANI/[decimal]$base.ASales
    [pscustomobject]@{Period=$period; Sales=$consensusRevenue; NetIncome=$consensusNI; EPS=$consensusNI/$shares
        ConsensusGap=$delta; ConsensusScale=$scale; ConsensusUnallocated=$delta-$scale; PretaxBasisProxy=$affiliateAndOther
        UOBSales=$uobRevenue; UOBReported=$uobNI; UOBReportedEPS=$uobNI/$shares; UOBAdjusted=$uobAdjNI
        UOBGap=$uobGap; UOBBasis=$basis; UOBScale=$uobScale; UOBMargin=$uobGap-$basis-$uobScale}
}
$comparison | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
$comparison | Format-List | Out-String
"UOB USD per ordinary $($brokerTargetHKD*$hkdCny/$fx); Morningstar USD per ordinary $($morningstarFairHKD*$hkdCny/$fx)."
"US Tiger USD per ordinary $($tigerTargetHKD*$hkdCny/$fx)."
