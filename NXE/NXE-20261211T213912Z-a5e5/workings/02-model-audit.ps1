$ErrorActionPreference = 'Stop'
$fxCadPerUsd = [decimal]1.4371
$shares = [decimal]734.504012
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$statutoryRate = [decimal]0.27
$researchScale = @{ A=@(1800,1120); B=@(1800,1750); C=@(600,980); D=@(0,1680); E=@(0,0) }
if ([decimal]0.10 + [decimal]0.20 -ne [decimal]0.30) { throw 'Decimal check failed.' }
'Conversions, effective historical tax and project reference amounts'
'FY25 effective tax {0:P2}' -f ([decimal]14.108/[decimal]-295.568)
'FY24 effective tax {0:P2}' -f ([decimal]-4.567/[decimal]-82.126)
'FY23 effective tax {0:P2}' -f ([decimal]-1.412/[decimal]68.756)
'Historical gross losses, USD millions {0:F3}' -f ([decimal]743.952/$fxCadPerUsd)
'Tax credit, USD millions {0:F3}' -f ([decimal]0.427/$fxCadPerUsd)
'Current rate {0:P2}' -f $statutoryRate
'Cigar Lake 2024 technical cost USD/lb {0:F2}' -f ([decimal]20.58/$fxCadPerUsd)
'McArthur 2018/2026 technical operating cost USD/lb {0:F2}/{1:F2}' -f ([decimal]14.97/$fxCadPerUsd),([decimal]24.03/$fxCadPerUsd)
'Denison nine-month 2026 corporate expense USD millions {0:F2}' -f ([decimal]19.22/$fxCadPerUsd)
'Stockpile net value USD millions {0:F3}' -f ([decimal]2.702411 * [decimal]80 * [decimal]0.95)
foreach ($id in @('A','B','C','D','E')) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-case-{0}.csv' -f $id.ToLowerInvariant())))
    $expected = 20
    if ($id -eq 'E') { $expected = 10 }
    if ($rows.Count -ne $expected) { throw "Incorrect schedule length for $id." }
    $discount = [decimal]1
    $periodPv = [decimal]0
    $produced = [decimal]0
    $delivered = [decimal]0
    foreach ($row in $rows) {
        $discount *= [decimal]1+$treasury+$erp
        $periodPv += [decimal]$row.OwnerCF/$discount
        $produced += [decimal]$row.Produced
        $delivered += [decimal]$row.Delivered
        $balanceDiff = [decimal]$row.OpAssets - [decimal]$row.OpLiabilities - [decimal]$row.ClosingDebt - [decimal]$row.ClosingEquity
        $cashFlow = [decimal]$row.NormalizedNetIncome + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.ChangeWC - [decimal]$row.OtherReinvestment + [decimal]$row.NetBorrowing
        if ($balanceDiff -gt [decimal]0.000001 -or $balanceDiff -lt [decimal]-0.000001 -or $cashFlow -ne [decimal]$row.OwnerCF) { throw "Ledger fails for $id period $($row.Period)." }
    }
    if (($produced-$delivered) -gt [decimal]0.000001 -or ($delivered-$produced) -gt [decimal]0.000001) { throw "Nonzero inventory in $id after last shipment." }
    if ([decimal]$rows[-1].ClosingDebt -ne 0 -or [decimal]$rows[-1].OpAssets -ne 0) { throw "Open terminal balance for $id." }
    $p5 = $rows[4]; $p10 = $rows[9]
    foreach ($index in 0..1) {
        $p = @($p5,$p10)[$index]
        $anchor = [decimal]$researchScale[$id][$index]
        $reported = [decimal]$p.Revenue2026Usd
        if ($anchor -eq 0 -and $reported -ne 0) { throw "$id unexpected sales before licensing." }
        if ($anchor -gt 0 -and ($reported/$anchor -lt [decimal]0.75 -or $reported/$anchor -gt [decimal]1.25)) { throw "$id size beyond tolerance." }
    }
    '{0} | {1} years | total produced/delivered {2:F2}/{3:F2} | audited PV {4:F3} | real P5/P10 {5:F1}/{6:F1} | nominal P5/P10 {7:F1}/{8:F1}' -f $id,$rows.Count,$produced,$delivered,$periodPv,([decimal]$p5.Revenue2026Usd),([decimal]$p10.Revenue2026Usd),([decimal]$p5.Revenue),([decimal]$p10.Revenue)
}
