$ErrorActionPreference = 'Stop'
# MarketScreener US snapshot retrieved December 16, 2026. All monetary inputs are USD billions.
$fy27 = @{Revenue=[decimal]28.033; NI=[decimal]7.934}
$fy28 = @{Revenue=[decimal]29.433; NI=[decimal]8.428}
$q127 = @{Revenue=[decimal]7.323; NI=[decimal]2.188}
$q128 = @{Revenue=[decimal]7.179; NI=[decimal]2.066}
$shareBillions = [decimal]0.385
$guideShareBillions = [decimal]0.365
$guideGAAPEPS = [decimal]21.35
$guideAdjustedEPS = [decimal]28.10
$guideAcquisitionEPSAdjustment = [decimal]0.20
$weights = @{A=[decimal]0.50;B=[decimal]0.25;C=[decimal]0.25}
$model = Import-Csv -LiteralPath '03-refute-schedules-Corrected.csv'
$laterStub = @{}
foreach ($measure in @('Revenue','NI')) {
    $laterStub[$measure] = $q128[$measure]*$fy28[$measure]/$fy27[$measure]
}

$comparison = [System.Collections.Generic.List[object]]::new()
$gaps = [System.Collections.Generic.List[object]]::new()
for ($period = 1; $period -le 2; $period++) {
    $cases = @($model | Where-Object { [int]$_.Period -eq $period })
    $a = $cases | Where-Object ID -eq 'A'
    $consensus = @{}
    $weighted = @{}
    foreach ($measure in @('Revenue','NI')) {
        if ($period -eq 1) {
            $consensus[$measure] = $fy27[$measure]-$q127[$measure]*19/98+$q128[$measure]*13/91
        } else {
            $consensus[$measure] = $fy28[$measure]-$q128[$measure]*13/91+$laterStub[$measure]*15/91
        }
        $weighted[$measure] = [decimal]0
        foreach ($case in $cases) { $weighted[$measure] += $weights[$case.ID]*[decimal]$case.$measure }
    }
    $comparison.Add([pscustomobject]@{Period=$period; Series='Rebased consensus'; Revenue=$consensus.Revenue; NI=$consensus.NI; EPS=$consensus.NI/$shareBillions})
    $comparison.Add([pscustomobject]@{Period=$period; Series='Weighted model'; Revenue=$weighted.Revenue; NI=$weighted.NI; EPS=$weighted.NI/$shareBillions})
    $comparison.Add([pscustomobject]@{Period=$period; Series='A'; Revenue=[decimal]$a.Revenue; NI=[decimal]$a.NI; EPS=([decimal]$a.NI/$shareBillions)})
    $gap = $consensus.NI-[decimal]$a.NI
    $scale = ($consensus.Revenue-[decimal]$a.Revenue)*([decimal]$a.NI/[decimal]$a.Revenue)
    $gaps.Add([pscustomobject]@{Period=$period; Gap=$gap; Scale=$scale; CombinedBasisMargin=$gap-$scale})
}

"FY29 Q1 stub proxies revenue $($laterStub.Revenue) and GAAP net income $($laterStub.NI)"
"Penmark share normalization on stated equity value: $([decimal]107.847/$shareBillions)"
"Issuer FY27 guide implied GAAP NI $($guideGAAPEPS*$guideShareBillions) adjusted NI $($guideAdjustedEPS*$guideShareBillions) GAAP EPS at 385m $($guideGAAPEPS*$guideShareBillions/$shareBillions) acquisition add-back before pooled tax effect $($guideAcquisitionEPSAdjustment*$guideShareBillions)"
$comparison | Format-Table
$gaps | Format-Table
$comparison | Export-Csv -NoTypeInformation -LiteralPath '03-refute-consensus.csv'
$gaps | Export-Csv -NoTypeInformation -LiteralPath '03-refute-consensus-gaps.csv'

