$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$allRows = Import-Csv -LiteralPath (Join-Path $dir '02-model-Final-schedules.csv')
$tests = Import-Csv -LiteralPath (Join-Path $dir '02-model-Final-assumption-tests.csv')

function Get-Cell([string]$Value) { ([decimal]$Value).ToString('F1') }
function Get-Percent([string]$Value) { ([decimal]$Value).ToString('P2') }

$lines = [System.Collections.Generic.List[string]]::new()
foreach ($id in @('A','B','C','E')) {
    $rows = @($allRows | Where-Object ID -eq $id)
    if ($rows.Count -ne 10) { throw "Missing rows for $id" }
    $lines.Add("### $id")
    $lines.Add('')
    $lines.Add('| P | Strategic | Tactical | Space | Maritime | Sales | Labor / materials / plant | G&A + integration | SBC | D&A | EBIT / margin | Interest | Cash tax | Common NI |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---|---:|---:|---:|')
    foreach ($row in $rows) {
        $plant = "$(Get-Cell $row.Labor) / $(Get-Cell $row.Materials) / $(Get-Cell $row.Direct)"
        $central = Get-Cell ([decimal]$row.Central + [decimal]$row.Integration)
        $profit = "$(Get-Cell $row.EBIT) / $(Get-Percent $row.Margin)"
        $lines.Add("| $($row.Period) | $(Get-Cell $row.Strategic) | $(Get-Cell $row.Tactical) | $(Get-Cell $row.Space) | $(Get-Cell $row.Maritime) | $(Get-Cell $row.Revenue) | $plant | $central | $(Get-Cell $row.SBC) | $(Get-Cell $row.DA) | $profit | $(Get-Cell $row.Interest) | $(Get-Cell $row.Tax) | $(Get-Cell $row.NetIncome) |")
    }
    $lines.Add('')
    $lines.Add('| P | Capex | WC investment | Net borrowing | Owner CF | PV | NWC + cash | PP&E | Intangibles | Net op. assets | Debt | Common equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        if ([math]::Abs([decimal]$row.BalanceCheck) -gt 0.000001d) { throw "Unbalanced $id $($row.Period)" }
        $wcCash = Get-Cell ([decimal]$row.NWC + [decimal]$row.MinCash)
        $lines.Add("| $($row.Period) | $(Get-Cell $row.Capex) | $(Get-Cell $row.WCInvestment) | $(Get-Cell $row.NetBorrowing) | $(Get-Cell $row.OwnerCF) | $(Get-Cell $row.PV) | $wcCash | $(Get-Cell $row.NetPPE) | $(Get-Cell $row.Intangibles) | $(Get-Cell $row.Capital) | $(Get-Cell $row.CloseDebt) | $(Get-Cell $row.CommonEquity) |")
    }
    $lines.Add('')
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $dir '02-model-schedules.md')

$cases = @('A','B','C','E')
$researchP5 = [decimal[]]@(1400d,2050d,950d,1020d)
$researchP10 = [decimal[]]@(2200d,4100d,1200d,1350d)
$woodwardAssets = (2576.330d+2110.805d)/2d
$woodwardEbit = 666.442d
$armyUnit26 = 154.728d
$armyUnit27 = 166.307d
$armyAll26 = 1155.071d / 5490d
$armyAll27 = 1058.093d / 4824d
$fy25CashTax = 16.920d
$fy25Pretax = 32.522d
$ltmCashTax = 16.920d + 12.115d - 12.747d
$ltmPretax = 32.522d + 41.202d - 18.962d
$fy26Revenue = 757.5d
$q4Ebit = 44.625d
$q4Stub = 20d/92d
$fy27Stub = 345d/365d
$fy27Revenue = [decimal[]]@(935d,998d,896d,906d)

Write-Output ('Woodward aerospace after-tax EBIT/average segment assets {0:P2}, 2025/26 gross capex {1:P2}/{2:P2}' -f ($woodwardEbit*0.74d/$woodwardAssets),(62.892d/2312.806d),(230.788d/2827.527d))
Write-Output ('Army standard GMLRS unit cost change {0:P2}; aggregate funded units change {1:P2}; mixed unit cost change {2:P2}' -f ($armyUnit27/$armyUnit26-1d),(4824d/5490d-1d),($armyAll27/$armyAll26-1d))
Write-Output ('FY25 cash taxes / pretax {0:P2}; LTM {1:P2}' -f ($fy25CashTax/$fy25Pretax),($ltmCashTax/$ltmPretax))
Write-Output ('LTM normalized after-tax EBIT over September operating capital {0:P2}' -f (109.097d*0.74d/1408.170d))
for ($i=0; $i -lt $cases.Count; $i++) {
    $id = $cases[$i]
    $rows = @($allRows | Where-Object ID -eq $id)
    $r5 = $rows[4]
    $r7 = $rows[6]
    $r10 = $rows[9]
    $dev1 = [decimal]$rows[0].Development
    $dev10 = [decimal]$r10.Development
    $offset5 = [decimal]$r5.Revenue/$researchP5[$i]-1d
    $offset10 = [decimal]$r10.Revenue/$researchP10[$i]-1d
    if ([math]::Abs($offset5) -gt 0.25d -or [math]::Abs($offset10) -gt 0.25d) { throw "$id breaks research size range" }
    $cycleRevenue = [decimal]$r7.Revenue/[decimal]$r5.Revenue-1d
    $cycleDepth = [decimal]$r5.Margin - [decimal]$r7.Margin
    $capex = [decimal]$r10.Capex/[decimal]$r10.Revenue
    $depreciation = [decimal]$r10.DA/[decimal]$r10.Revenue
    $wc = ([decimal]$r10.NWC+[decimal]$r10.MinCash)/[decimal]$r10.Revenue
    Write-Output ('{0} size offsets {1:P2}/{2:P2}; cycle sales {3:P2}, margin draw {4:P2}; P10 capex {5:P2}, DA {6:P2}, combined WC {7:P2}; dev {8:F1} to {9:F1}; P10 interest DTA {10:F2}' -f $id,$offset5,$offset10,$cycleRevenue,$cycleDepth,$capex,$depreciation,$wc,$dev1,$dev10,[decimal]$r10.TaxAsset)
    $impliedFy27Ebit = ([decimal]$rows[0].Ebit-$q4Ebit*$q4Stub)/$fy27Stub
    Write-Output ('{0} FY27 sales growth {1:P2}; implied FY27 EBIT {2:F2} at {3:P2}' -f $id,($fy27Revenue[$i]/$fy26Revenue-1d),$impliedFy27Ebit,($impliedFy27Ebit/$fy27Revenue[$i]))
    Write-Output ('{0} mature cycle drag {1:P2}, five-year average gross capex {2:P2}' -f $id,[decimal]$r10.NormalizedCycleDrag,(
        (([decimal]$rows[4].Capex/[decimal]$rows[4].Revenue) + ([decimal]$rows[5].Capex/[decimal]$rows[5].Revenue) +
        ([decimal]$rows[6].Capex/[decimal]$rows[6].Revenue) + ([decimal]$rows[7].Capex/[decimal]$rows[7].Revenue) +
        ([decimal]$rows[8].Capex/[decimal]$rows[8].Revenue))/5d))
}
Write-Output ''
foreach ($test in $tests) {
    Write-Output ('{0}: {1:F2} / {2:F2}' -f $test.Assumption,[decimal]$test.LowValue,[decimal]$test.HighValue)
}
