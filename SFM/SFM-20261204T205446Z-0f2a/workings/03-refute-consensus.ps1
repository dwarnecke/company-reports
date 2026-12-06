param([switch]$WriteFiles)

$ErrorActionPreference = 'Stop'

# MarketScreener SFM Calendar, Annual and Quarterly results, retrieved 2026-12-04.
# USD millions except per-share values. Annual FY28 is used only to recover missing Q4.
$fy26Q4 = @{ Revenue=[decimal]2387; NetIncome=[decimal]56.9 }
$fy27 = @{
    Revenue=[decimal[]]@(2457,2470,2465,2352)
    NetIncome=[decimal[]]@(130,103,93.9,46.9)
}
$fy28 = @{
    AnnualRevenue=[decimal]10578; AnnualNetIncome=[decimal]395
    FirstThreeRevenue=[decimal[]]@(2660,2669,2651)
    FirstThreeIncome=[decimal[]]@(135,121,96.9)
}
$extraSales=[decimal]190
$extraEps=[decimal]0.16
$basicShares=[decimal]92.232635
$dilution=[decimal]0.538
$reportedHeadline=[decimal]78.68
$valueDate=[datetime]'2026-12-04'
$p1End=$valueDate.AddYears(1)
$p2End=$valueDate.AddYears(2)
$fy26RegularEnd=[datetime]'2026-12-27'
$fy27Q3End=[datetime]'2027-10-03'
$fy27End=[datetime]'2028-01-02'
$fy28Q3End=[datetime]'2028-10-01'
$normalQuarter=[decimal]91

# Natural Grocers FY2026 results, Exhibit 99.1, financial statements.
$peerEbit=[decimal]62.929
$peerTax=[decimal]13.068
$peerEbt=[decimal]60.2
$peerCapital=[decimal[]]@(527.298,536.370)
$peerAverageOperatingLeases=[decimal]278.203
$peerFiledFy25LeaseRate=[decimal]0.042
$vendorBasicShares=[decimal]92.23
$vendorValues=[decimal[]]@(93.13,111.32)

function Get-Total([decimal[]]$amounts) {
    [decimal]$total=0
    foreach ($amount in $amounts) { $total+=$amount }
    return $total
}

if ((Get-Total @([decimal]0.1,[decimal]0.2)) -ne [decimal]0.3) { throw 'Decimal check failed' }
$shares=$basicShares+$dilution
$annual=Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$reconciliation=Import-Csv (Join-Path $PSScriptRoot '03-refute-reconciliation.csv')
$names=@('name','probability','fair_value')
$published=@()
[decimal]$oldPrintedTotal=0
[decimal]$totalWeight=0
[decimal]$newPrintedTotal=0
$weights=@{}
foreach ($row in $reconciliation) {
    $p=[decimal]$row.Probability
    if ($p -lt 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05) -or $p % [decimal]0.01) {
        throw "Invalid probability on $($row.ID)"
    }
    $weights[$row.ID]=$p
    $totalWeight+=$p
    $oldPrintedTotal+=$p*[decimal]$row.Published
    $rounded=[decimal]::Round([decimal]$row.After,2)
    if ($rounded -lt 0) { throw "Unfloored public value on $($row.ID)" }
    $newPrintedTotal+=$p*$rounded
    $published+=[pscustomobject][ordered]@{name=$row.Name; probability=$p; fair_value=$rounded}
}
if ($totalWeight -ne 1 -or $published.Count -ne 5) { throw 'Invalid outcome count or probability total' }
$culture=[Globalization.CultureInfo]::InvariantCulture
$jsonRows=foreach ($row in $published) {
    '  {"name": '+(ConvertTo-Json $row.name -Compress)+', "probability": '+$row.probability.ToString('0.00',$culture)+', "fair_value": '+$row.fair_value.ToString('0.00',$culture)+'}'
}
$json="[`n"+($jsonRows -join ",`n")+"`n]"
$roundTrip=$json | ConvertFrom-Json
for ($i=0;$i -lt $published.Count;$i++) {
    $actual=$roundTrip[$i]
    $expected=$published[$i]
    if (($actual.PSObject.Properties.Name -join ',') -ne ($names -join ',') -or $actual.name -ne $expected.name -or
        [decimal]$actual.probability -ne $expected.probability -or [decimal]$actual.fair_value -ne $expected.fair_value) {
        throw "Outcome JSON did not match row $i"
    }
}

$regular26=[decimal]($fy26RegularEnd-$valueDate).Days/$normalQuarter
$part27=[decimal]($p1End-$fy27Q3End).Days/$normalQuarter
$remaining27=[decimal]($fy27End-$p1End).Days/$normalQuarter
$part28=[decimal]($p2End-$fy28Q3End).Days/$normalQuarter
if ($part27+$remaining27 -ne 1) { throw 'FY27 quarter split does not add up' }
$sales28Ytd=Get-Total $fy28.FirstThreeRevenue
$income28Ytd=Get-Total $fy28.FirstThreeIncome
$consensus=@{
    1=@{
        Revenue=($fy26Q4.Revenue-$extraSales)*$regular26+$extraSales+(Get-Total $fy27.Revenue[0..2])+$fy27.Revenue[3]*$part27
        NetIncome=($fy26Q4.NetIncome-$extraEps*$shares)*$regular26+$extraEps*$shares+(Get-Total $fy27.NetIncome[0..2])+$fy27.NetIncome[3]*$part27
    }
    2=@{
        Revenue=$fy27.Revenue[3]*$remaining27+$sales28Ytd+($fy28.AnnualRevenue-$sales28Ytd)*$part28
        NetIncome=$fy27.NetIncome[3]*$remaining27+$income28Ytd+($fy28.AnnualNetIncome-$income28Ytd)*$part28
    }
}
$diagnostics=foreach ($period in 1,2) {
    $periodRows=$annual | Where-Object { [int]$_.Period -eq $period }
    $base=$periodRows | Where-Object ID -eq 'B'
    [decimal]$weightedIncome=0
    [decimal]$weightedRevenue=0
    foreach ($row in $periodRows) {
        $weightedRevenue+=$weights[$row.ID]*[decimal]$row.Sales
        $weightedIncome+=$weights[$row.ID]*[decimal]$row.NI
    }
    $external=$consensus[$period]
    $netGap=$external.NetIncome-[decimal]$base.NI
    $scale=($external.Revenue-[decimal]$base.Sales)*[decimal]$base.NI/[decimal]$base.Sales
    [pscustomobject]@{
        Period=$period; ConsensusRevenue=$external.Revenue; ConsensusNI=$external.NetIncome; ConsensusEPS=$external.NetIncome/$shares
        BaseRevenue=[decimal]$base.Sales; BaseNI=[decimal]$base.NI; BaseEPS=[decimal]$base.NI/$shares
        Weighted98Revenue=$weightedRevenue; Weighted98NI=$weightedIncome; Weighted98EPS=$weightedIncome/$shares
        Gap=$netGap; Scale=$scale; BasisAndMargin=$netGap-$scale
    }
}

$moatBenchmark=($peerEbit+$peerAverageOperatingLeases*$peerFiledFy25LeaseRate)*(1-$peerTax/$peerEbt)/((Get-Total $peerCapital)/2)
$vendorValuesSameShares=foreach ($vendorValue in $vendorValues) { $vendorValue*$vendorBasicShares/$shares }

if ($WriteFiles) {
    $diagnostics | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes-verified.json') -Value $json -Encoding utf8
}
[pscustomobject]@{
    ProbabilityTotal=$totalWeight; PriorPrintedTable=$oldPrintedTotal; PriorHeadline=$reportedHeadline
    CorrectedPrintedTable=$newPrintedTotal; PeerReturn=$moatBenchmark
    Regular26Days=$regular26*$normalQuarter; First27Q4Days=$part27*$normalQuarter
    Last27Q4Days=$remaining27*$normalQuarter; First28Q4Days=$part28*$normalQuarter
    Q428Revenue=$fy28.AnnualRevenue-$sales28Ytd; Q428NI=$fy28.AnnualNetIncome-$income28Ytd
    VendorValuesOnModelShares=$vendorValuesSameShares
} | Format-List
$diagnostics | Format-List
$json
