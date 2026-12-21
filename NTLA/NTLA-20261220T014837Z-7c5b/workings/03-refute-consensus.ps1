$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-drivers.ps1')

# S&P Global estimates displayed by Simply Wall St (December 17, 2026) and
# MarketScreener Projected Income Statement (December 18 snapshot), USDm.
$c = @{ Rev26Q4=13.73; Net26Q4=-111.90; Rev27=81.50; Net27=-451.50; Rev27Q4=33.23; Net27Q4=-107.10; Rev28=208.50; Net28=-365.90 }
$tailQ4=([datetime]'2026-12-31'-$ValuationDate).Days/92
$front28=($ValuationDate.AddYears(2)-[datetime]'2027-12-31').Days/366

# F has a recovery waterfall and no income statement. For this diagnostic only, approximate
# normalized P1 reporting before valuation/disposal marks from its actual modeled burn.
# FY2027-style capex $7m, SBC $59m, D&A $2m, prepaid rent runoff $5m, and zero WC build.
# Include the $42m modeled winddown expense. No operating business remains in P2.
$reportedQ3Revenue=7.163
$fP1 = @{ Revenue=$reportedQ3Revenue*4; Income=(-$Liquidation.OperationsAndInvestment+7-59-2-5-$Liquidation.WinddownAndPatientCosts) }
$ids=@('A','B','C','D','E')
$projection=@{}
foreach ($id in $ids) { $projection[$id]=@(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv")) }
$output=[Collections.Generic.List[object]]::new()
for ($period=1;$period -le 2;$period++) {
    $i=$period-1
    if ($period -eq 1) {
        $rev=$c.Rev26Q4*$tailQ4+$c.Rev27-$c.Rev27Q4*$tailQ4
        $net=$c.Net26Q4*$tailQ4+$c.Net27-$c.Net27Q4*$tailQ4
        $weightRev=$fP1.Revenue*$Liquidation.Probability
        $weightNet=$fP1.Income*$Liquidation.Probability
    } else {
        $rev=$c.Rev27Q4*$tailQ4+$c.Rev28*$front28
        $net=$c.Net27Q4*$tailQ4+$c.Net28*$front28
        $weightRev=0.0; $weightNet=0.0
    }
    foreach ($id in $ids) {
        $weightRev+=[double]$projection[$id][$i].Revenue*$DcfInputs[$id].Probability
        $weightNet+=[double]$projection[$id][$i].Income*$DcfInputs[$id].Probability
    }
    $mostLikelyRevenue=[double]$projection.A[$i].Revenue
    $mostLikelyIncome=[double]$projection.A[$i].Income
    $output.Add([pscustomobject]@{Period=$period; Series='Rebased consensus'; Revenue=$rev; Income=$net; EPS=$net/$Shares})
    $output.Add([pscustomobject]@{Period=$period; Series='Weighted model'; Revenue=$weightRev; Income=$weightNet; EPS=$weightNet/$Shares})
    $output.Add([pscustomobject]@{Period=$period; Series='A Dual Launch'; Revenue=$mostLikelyRevenue; Income=$mostLikelyIncome; EPS=$mostLikelyIncome/$Shares})
}
$md=[Collections.Generic.List[string]]::new()
$md.Add('| Period | Series | Revenue | Net income | EPS |'); $md.Add('|---|---|---:|---:|---:|')
foreach ($row in $output) {
    $line='| {0} | {1} | {2:F2} | {3:F2} | {4:F2} |' -f $row.Period,$row.Series,$row.Revenue,$row.Income,$row.EPS
    $md.Add($line); $line
}
[IO.File]::WriteAllLines((Join-Path $PSScriptRoot '03-refute-consensus.md'),$md)
'P1 distress diagnostic proxy revenue {0:F3}; net income {1:F3}.' -f $fP1.Revenue,$fP1.Income
