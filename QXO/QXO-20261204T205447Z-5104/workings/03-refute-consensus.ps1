
$ErrorActionPreference = 'Stop'
# Tradytics, QXO quarterly estimates, retrieval December 4, 2026, USD billions.
$q4prior = [decimal]4.20
$fy27quarters = [decimal[]]@(3.77,4.87,5.14,4.47)
$fy27NetQuarters = [decimal[]]@(-0.00476,0.14839,0.18879,0.10153)
$q4netprior = [decimal]0.04510
# Undervaluable, fiscal year estimate table read December 4, 2026, USD billions.
$annualSales = [decimal[]]@(18.28,21.71)
$annualNet = [decimal[]]@(0.24397,0.43288)
$annualEps = [decimal[]]@(0.42,0.82)
$stub = [decimal]27/92
$shares = [decimal]1.146958653
$weights = @{A=[decimal]0.30;B=[decimal]0.50;C=[decimal]0.15}
$survivingWeight = [decimal]0.95
if ([Math]::Round([decimal]100 / ([decimal]1.1 * [decimal]1.1),4) -ne [decimal]82.6446) { throw 'Decimal check' }
$yearSales = [decimal]0
$yearNet = [decimal]0
foreach ($i in 0..3) { $yearSales += $fy27quarters[$i]; $yearNet += $fy27NetQuarters[$i] }
$seasonalShare = $fy27quarters[3] / $yearSales
$netShare = $fy27NetQuarters[3] / $yearNet
$consensus = @(
    @{Sales=$yearSales+$stub*($q4prior-$fy27quarters[3]); NI=$yearNet+$stub*($q4netprior-$fy27NetQuarters[3])}
    @{Sales=$annualSales[1]+$stub*$seasonalShare*($annualSales[0]-$annualSales[1])
      NI=$annualNet[1]+$stub*$netShare*($annualNet[0]-$annualNet[1])}
)
$schedules = @{}
foreach ($id in $weights.Keys) {
    $schedules[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
}
$rows = foreach ($i in 0..1) {
    $x = $consensus[$i]
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($id in $weights.Keys) {
        $weightedSales += [decimal]$schedules[$id][$i].Revenue * $weights[$id] / $survivingWeight
        $weightedNI += [decimal]$schedules[$id][$i].NetIncome * $weights[$id] / $survivingWeight
    }
    $bSales = [decimal]$schedules.B[$i].Revenue
    $bNI = [decimal]$schedules.B[$i].NetIncome
    $scale = ($x.Sales-$bSales)*$bNI/$bSales
    [pscustomobject]@{Period=$i+1;ConsensusRevenue=$x.Sales;ConsensusVendorNI=$x.NI;RebasedEPS=$x.NI/$shares
        WeightedRevenue=$weightedSales;WeightedNI=$weightedNI;WeightedEPS=$weightedNI/$shares
        BRevenue=$bSales;BNI=$bNI;BEPS=$bNI/$shares;RawGap=$x.NI-$bNI;Scale=$scale;UnallocatedGap=$x.NI-$bNI-$scale}
}
$rows | Format-List
$rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$rows = foreach ($id in 'A','B','C') {
    $case = $schedules[$id]
    $p2 = $case[1]
    $p4 = $case[3]
    $p8 = $case[7]
    $p10 = $case[9]
    $shortfall = [decimal]0
    foreach ($row in $case) { if ([decimal]$row.OwnerCF -lt 0) { $shortfall -= [decimal]$row.OwnerCF } }
    [pscustomobject]@{ID=$id; P2Preferred=$p2.Preferences; P2CF=$p2.OwnerCF; P2PV=$p2.PV
        P2Discount=$p2.Discount; P2Retained=$p2.ResidualEquity; P4AdjProxy=([decimal]$p4.EBITDA+[decimal]$p4.SBC+[decimal]$p4.Integration)
        P4DebtToEBITDA=[decimal]$p4.Debt/[decimal]$p4.EBITDA; GrossShortfall=$shortfall
        P8EBITMargin=$p8.Margin; P8CapexRatio=[decimal]$p8.Capex/[decimal]$p8.Revenue
        P8DARatio=[decimal]$p8.DA/[decimal]$p8.Revenue; P8WCRatio=[decimal]$p8.WC/[decimal]$p8.Revenue
        P10EBITMargin=$p10.Margin; P10CapexRatio=[decimal]$p10.Capex/[decimal]$p10.Revenue
        P10DARatio=[decimal]$p10.DA/[decimal]$p10.Revenue; P10WCRatio=[decimal]$p10.WC/[decimal]$p10.Revenue
        P10InterestCarry=$p10.InterestCarry; P10NOL=$p10.NOL; P10TaxCredit=$p10.Credit}
}
$rows | Format-List

