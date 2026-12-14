$ErrorActionPreference = 'Stop'
# MarketScreener projected income statement, observed December 11, 2026. USD millions.
# Column labels 2027 / 2028 / 2029 are Lululemon's FY2026 / FY2027 / FY2028.
$asOf = [datetime]'2026-12-11'
$quarterEnd = @([datetime]'2027-01-31',[datetime]'2028-01-30',[datetime]'2029-02-04')
$quarterLengths = @(91,91,98)
$revenue = @([decimal]10352,[decimal]9940,[decimal]10284)
$ni = @([decimal]1082,[decimal]785.8,[decimal]863.8)
$ebit = @([decimal]1484,[decimal]1091,[decimal]1171)
$ebt = @([decimal]1548,[decimal]1126,[decimal]1249)
$quotedEps = @([decimal]9.65,[decimal]7.262,[decimal]8.368)
$marketShares = [decimal]107.918
$shares = [decimal]102.801615+[decimal]5.115961+[decimal]0.025
$q4Fy26 = @{Revenue=[decimal]3120; NetIncome=[decimal]369.3; EBIT=[decimal]519.9; EBT=[decimal]524.6}
$fy27RevenueByQuarter = @(2213,2242,2265,3048)
$fy27NIByQuarter = @(98.9,168.8,103.8,324.6)
$knownSeasonalTail = [decimal]0.54
$weights = @{A=[decimal]0.35;B=[decimal]0.40;C=[decimal]0.20;D=[decimal]0.04}
$estimateFile = Join-Path $PSScriptRoot '03-refute-schedules.csv'

function Total($values) {
    [decimal]$sum = 0
    foreach ($item in $values) { $sum += [decimal]$item }
    $sum
}

if (([decimal]120*.4 + [decimal]80*.6) -ne [decimal]96) { throw 'Calendar splice known check failed.' }
$seasonOffset = $knownSeasonalTail-([decimal]($quarterEnd[0]-$asOf).Days/$quarterLengths[0])
$tailFraction = for ($i=0; $i -le 2; $i++) {
    [decimal]($quarterEnd[$i]-$asOf.AddYears($i)).Days/$quarterLengths[$i]+$seasonOffset
}
# The Dec-to-Jan revenue and earnings allocation within a holiday quarter is a shared timing proxy.
# Use annual consensus as the control and quarterly consensus only for the Q4 share.
# FY2028 Q4 public figures are missing, so carry the preceding year's quarterly shares.
$q4ShareRev = [decimal]$fy27RevenueByQuarter[3]/(Total $fy27RevenueByQuarter)
$q4ShareNI = [decimal]$fy27NIByQuarter[3]/(Total $fy27NIByQuarter)
$postDecemberRevenue = @(($q4Fy26.Revenue*$tailFraction[0]),($revenue[1]*$q4ShareRev*$tailFraction[1]),($revenue[2]*$q4ShareRev*$tailFraction[2]))
$postDecemberNI = @(($q4Fy26.NetIncome*$tailFraction[0]),($ni[1]*$q4ShareNI*$tailFraction[1]),($ni[2]*$q4ShareNI*$tailFraction[2]))
# EBT minus EBIT after implied tax is a diagnostic for aggregate nonoperating income.
# Source does not say what makes up this difference, or what footwear basis is embedded.
$afterTaxNonOp = @(
    (($q4Fy26.EBT-$q4Fy26.EBIT)*$q4Fy26.NetIncome/$q4Fy26.EBT*$tailFraction[0]),
    (($ebt[1]-$ebit[1])*$ni[1]/$ebt[1]),(($ebt[2]-$ebit[2])*$ni[2]/$ebt[2])
)
$forecasts = @(Import-Csv -LiteralPath $estimateFile)
$details = for ($i=1; $i -le 2; $i++) {
    $paths = @($forecasts | Where-Object { [int]$_.Period -eq $i })
    $core = $paths | Where-Object { $_.ID -eq 'B' }
    $startYear = $i-1
    $consRev = $postDecemberRevenue[$startYear]+$revenue[$i]-$postDecemberRevenue[$i]
    $consNi = $postDecemberNI[$startYear]+$ni[$i]-$postDecemberNI[$i]
    $wRev = Total @($paths | ForEach-Object { $weights[$_.ID]*[decimal]$_.Sales })
    $wNi = Total @($paths | ForEach-Object { $weights[$_.ID]*[decimal]$_.IncomeCommon })
    $probability = Total $weights.Values
    $nonOp = $afterTaxNonOp[0]+$afterTaxNonOp[1]*(1-$q4ShareNI*$tailFraction[1])
    if ($i -eq 2) { $nonOp = $afterTaxNonOp[1]*$q4ShareNI*$tailFraction[1]+$afterTaxNonOp[2]*(1-$q4ShareNI*$tailFraction[2]) }
    $gap = $consNi-[decimal]$core.IncomeCommon
    $scale = ($consRev-[decimal]$core.Sales)*[decimal]$core.IncomeCommon/[decimal]$core.Sales
    [pscustomobject]@{
        Period=$i; ConsRevenue=$consRev; ConsNetIncome=$consNi; ConsEPS=$consNi/$shares
        CoreRevenue=[decimal]$core.Sales; CoreNetIncome=[decimal]$core.IncomeCommon; CoreEPS=[decimal]$core.IncomeCommon/$shares
        WeightedRevenueContribution=$wRev; WeightedNIContribution=$wNi
        CondWeightedRevenue=$wRev/$probability; CondWeightedNetIncome=$wNi/$probability; CondWeightedEps=$wNi/$probability/$shares
        NetIncomeGap=$gap; Scale=$scale; CombinedBasisAndMargin=$gap-$scale
        IllustrativeNonOpBasis=$nonOp; ResidualAfterIllustrativeBasis=$gap-$scale-$nonOp
    }
}
'Holiday tails 2026-28: {0:P4}, {1:P4}, {2:P4}; 2027 Q4 weights: revenue {3:P4}, NI {4:P4}.' -f $tailFraction[0],$tailFraction[1],$tailFraction[2],$q4ShareRev,$q4ShareNI
'EPS after a constant denominator recast by full fiscal year: {0:N4}, {1:N4}, {2:N4}. Source EPS: {3}; source shares field {4:N3}m.' -f ($ni[0]/$shares),($ni[1]/$shares),($ni[2]/$shares),($quotedEps -join ', '),$marketShares
$details | Format-List | Out-String -Width 175
$details | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8

# Share and cash basis normalization of the outside reports is diagnostic only.
$outsideEnterprise = [decimal]15137
$runExcess = [decimal]679.607
$levinFcfPerShare = [decimal]6.50
$levinShares = [decimal]103
'Vantedge equity per fixed share with run cash basis, retaining their EV and date: {0:N2}. Levin cash flow on fixed shares: {1:N2}.' -f (($outsideEnterprise+$runExcess)/$shares),($levinFcfPerShare*$levinShares/$shares)
'Outside FY26 Q3 normalized margin using both reported absolute amounts: {0:P2}.' -f (([decimal]266.183-[decimal]85.5)/[decimal]2343.394)
'Company Q3 refund ceiling at nominal principal before entitlement and offset claims: {0:N1}m.' -f ([decimal]230-[decimal]219.9)

