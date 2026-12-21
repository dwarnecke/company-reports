$ErrorActionPreference = 'Stop'
$shares = [decimal]'164.769090'
$parentShares = [decimal]'114.454220' + [decimal]'1.217542'
$calendar = @{
    2027 = @{ Rev=[decimal]'64.567'; NI=[decimal]'5.721'; EPS=[decimal]'47.2'; Q4R=[decimal]'16.215'; Q4N=[decimal]'1.534'; Q4E=[decimal]'12.9' }
    2028 = @{ Rev=[decimal]'63.845'; NI=[decimal]'6.279'; EPS=[decimal]'61.8' }
}
$calendar[2028].Q4R = $calendar[2028].Rev-[decimal]'16.099'-[decimal]'16.069'-[decimal]'16.047'
$calendar[2028].Q4N = $calendar[2028].NI-[decimal]'1.743'-[decimal]'1.712'-[decimal]'1.622'
# FY and quarterly consensus EPS have separate samples. Approximate the missing FY28 fourth quarter at its annual daily rate.
$calendar[2028].Q4E = $calendar[2028].EPS*[decimal]92/366
$stub = [decimal]15/92
$calendar[2026] = @{ Q4R=[decimal]'16.491'; Q4N=[decimal]'1.305'; Q4E=[decimal]'10.5' }
$weights = @{A=[decimal]'.20'; B=[decimal]'.50'; C=[decimal]'.25'}
$schedules = @{}
foreach ($id in 'A','B','C') { $schedules[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-rechecked.csv")) }

$result = foreach ($p in 1..2) {
    $year = 2026+$p
    $a = $calendar[$year]
    $b = $calendar[$year-1]
    $rev = $a.Rev+$stub*($b.Q4R-$a.Q4R)
    $native = $a.NI+$stub*($b.Q4N-$a.Q4N)
    $vendorEPS = $a.EPS+$stub*($b.Q4E-$a.Q4E)
    $basisNI = $native*$shares/$parentShares
    $central = $schedules.B[$p-1]
    $wRevenue = [decimal]0
    $wNI = [decimal]0
    foreach ($id in 'A','B','C') {
        $wRevenue += $weights[$id]*[decimal]$schedules[$id][$p-1].Revenue
        $wNI += $weights[$id]*[decimal]$schedules[$id][$p-1].CommonIncome
    }
    $scale = ($rev-[decimal]$central.Revenue)*[decimal]$central.CommonIncome/[decimal]$central.Revenue
    $basis = $native-$basisNI
    $marginAndUnknownBasis = $basisNI-[decimal]$central.CommonIncome-$scale
    if ([math]::Abs(($native-[decimal]$central.CommonIncome)-($basis+$scale+$marginAndUnknownBasis)) -gt [decimal]'1e-15') { throw "Gap does not add for P$p." }
    [pscustomobject]@{
        Period=$p; ConsensusR=$rev; ParentNI=$native; VendorEPS=$vendorEPS; EquivalentNI=$basisNI; EquivalentEPS=$basisNI*1000/$shares
        BRevenue=[decimal]$central.Revenue; BNI=[decimal]$central.CommonIncome; BEPS=[decimal]$central.CommonIncome*1000/$shares
        WRevenue=$wRevenue/[decimal]'.95'; WNI=$wNI/[decimal]'.95'; WEPS=$wNI/[decimal]'.95'*1000/$shares
        RawGap=$native-[decimal]$central.CommonIncome; KnownBasis=$basis; Scale=$scale; Residual=$marginAndUnknownBasis
    }
}
$result | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
foreach ($row in $result) {
    'P{0} consensus revenue {1:F3}, parent NI {2:F3}, vendor EPS {3:F2}, common-equivalent NI {4:F3}, constant-share EPS {5:F2}; B {6:F3}, {7:F3}, {8:F2}; weighted survive {9:F3}, {10:F3}, {11:F2}; bridge {12:F3} {13:F3} {14:F3} {15:F3}' -f $row.Period,$row.ConsensusR,$row.ParentNI,$row.VendorEPS,$row.EquivalentNI,$row.EquivalentEPS,$row.BRevenue,$row.BNI,$row.BEPS,$row.WRevenue,$row.WNI,$row.WEPS,$row.RawGap,$row.KnownBasis,$row.Scale,$row.Residual
}
