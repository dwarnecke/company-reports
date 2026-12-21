param([switch]$Export)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# MarketScreener, market snapshot 17 Dec 2026, projected income statement.
# Annual and quarter means can come from different panels. All totals in USD billions.
$fyRevenue = @{2026=[decimal]34.525; 2027=[decimal]35.911; 2028=[decimal]37.551}
$fyIncome = @{2026=[decimal]4.440; 2027=[decimal]4.612; 2028=[decimal]4.630}
$q4Revenue = @{2026=[decimal]8.908; 2027=[decimal]9.325; 2028=$fyRevenue[2028]-[decimal]9.050-[decimal]9.467-[decimal]9.425}
$q4Income = @{2026=[decimal]1.141; 2027=[decimal]1.130; 2028=$fyIncome[2028]-[decimal]1.139-[decimal]1.134-[decimal]1.152}
$stub = [decimal]12/92
$model = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') | ConvertFrom-Json
$shares = [decimal]$model.Constants.Shares
$table = [collections.generic.list[object]]::new()
$gaps = [collections.generic.list[object]]::new()

foreach ($i in 0,1) {
    $year = 2027+$i
    $marketRevenue = $fyRevenue[$year] + $stub*($q4Revenue[$year-1]-$q4Revenue[$year])
    $marketIncome = $fyIncome[$year] + $stub*($q4Income[$year-1]-$q4Income[$year])
    $main = $model.Final[0].Rows[$i]
    [decimal]$weightedRevenue = 0; [decimal]$weightedIncome = 0
    for ($j=0; $j -lt 4; $j++) {
        $probability = [decimal]$model.Comparison[$j].Probability
        $weightedRevenue += $probability * [decimal]$model.Final[$j].Rows[$i].Revenue
        $weightedIncome += $probability * [decimal]$model.Final[$j].Rows[$i].NI
    }
    $table.Add([pscustomobject]@{Period=$i+1; Series='MarketScreener rebased'; Revenue=$marketRevenue; NetIncome=$marketIncome; EPS=$marketIncome/$shares})
    $table.Add([pscustomobject]@{Period=$i+1; Series='Probability-weighted A-D contribution'; Revenue=$weightedRevenue; NetIncome=$weightedIncome; EPS=$weightedIncome/$shares})
    $table.Add([pscustomobject]@{Period=$i+1; Series='A Wallet Holds'; Revenue=$main.Revenue; NetIncome=$main.NI; EPS=[decimal]$main.NI/$shares})
    $gap = $marketIncome - [decimal]$main.NI
    $scale = ($marketRevenue-[decimal]$main.Revenue) * [decimal]$main.NI / [decimal]$main.Revenue
    $gaps.Add([pscustomobject]@{Period=$i+1; NetIncomeGap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale})
}
$q4Revenue.GetEnumerator() | Sort-Object Name | Format-Table -AutoSize
$q4Income.GetEnumerator() | Sort-Object Name | Format-Table -AutoSize
$table | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
if ($Export) {
    [pscustomobject]@{Consensus=$table.ToArray(); Gaps=$gaps.ToArray()} | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.json')
}
