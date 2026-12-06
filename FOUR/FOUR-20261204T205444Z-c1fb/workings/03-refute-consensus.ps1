$ErrorActionPreference = 'Stop'
$invariant = [System.Globalization.CultureInfo]::InvariantCulture
$shares = [decimal]88.178732
$asOf = [datetime]'2026-12-04'
# MarketScreener projected income statement, December 4 retrieval, USD millions.
# Annual and quarterly pools are separate estimates. A missing Q4 2028 cell is implied.
$market = @{
    annualRevenue = [decimal[]](5037,5486,6028)
    annualCommon = [decimal[]](106.7,164.7,206.1)
    q4Revenue = [decimal[]](1296,1434,0)
    q4Common = [decimal[]](29.91,55.74,0)
    firstThree28Revenue = [decimal[]](1347,1528,1577)
    firstThree28Common = [decimal[]](14.80,43.63,71.47)
}
$caseProbability = [ordered]@{A=[decimal]0.45; B=[decimal]0.25; C=[decimal]0.15; D=[decimal]0.07}
$defaultProbability = [decimal]0.08
$mchShareCount = [decimal]96
$mchGordon = [decimal]60.25
$mchExit = [decimal]22.07

if ([decimal]12/([decimal]2*[decimal]3) -ne [decimal]2) { throw 'Decimal calculation check' }
$market.q4Revenue[2] = $market.annualRevenue[2]
$market.q4Common[2] = $market.annualCommon[2]
foreach ($number in $market.firstThree28Revenue) { $market.q4Revenue[2] -= $number }
foreach ($number in $market.firstThree28Common) { $market.q4Common[2] -= $number }
$partialQuarter = [decimal]([datetime]'2026-12-31' - $asOf).Days / [decimal]92
$schedules = @{}
foreach ($id in $caseProbability.Keys) { $schedules[$id] = Import-Csv -LiteralPath "${PSScriptRoot}\03-refute-$id.csv" }

$results = for ($p=1; $p -le 2; $p++) {
    $consRevenue = $market.annualRevenue[$p]+$partialQuarter*($market.q4Revenue[$p-1]-$market.q4Revenue[$p])
    $consCommon = $market.annualCommon[$p]+$partialQuarter*($market.q4Common[$p-1]-$market.q4Common[$p])
    $aRevenue = [decimal]$schedules['A'][$p-1].Gross
    $aCommon = [decimal]$schedules['A'][$p-1].Common
    $weightedRevenue = [decimal]0
    $weightedCommon = [decimal]0
    foreach ($id in $caseProbability.Keys) {
        $weightedRevenue += $caseProbability[$id]*[decimal]$schedules[$id][$p-1].Gross
        $weightedCommon += $caseProbability[$id]*[decimal]$schedules[$id][$p-1].Common
    }
    $weightedRevenue /= ([decimal]1-$defaultProbability)
    $weightedCommon /= ([decimal]1-$defaultProbability)
    $gap = $consCommon-$aCommon
    $scale = ($consRevenue-$aRevenue)*$aCommon/$aRevenue
    [pscustomobject]@{Period=$p; ConsensusRevenue=$consRevenue; ConsensusCommon=$consCommon; ConsensusEPS=$consCommon/$shares;
        GoingConcernRevenue=$weightedRevenue; GoingConcernCommon=$weightedCommon; GoingConcernEPS=$weightedCommon/$shares;
        ARevenue=$aRevenue; ACommon=$aCommon; AEPS=$aCommon/$shares; NetGap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$gap-$scale}
}
$results | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "${PSScriptRoot}\03-refute-consensus.csv"
'Implied 2028 Q4 sales {0:F2}, common {1:F2} | outside DCF denominator-only adjustments {2:F2}, {3:F2}' -f $market.q4Revenue[2],$market.q4Common[2],($mchExit*$mchShareCount/$shares),($mchGordon*$mchShareCount/$shares)
$results
