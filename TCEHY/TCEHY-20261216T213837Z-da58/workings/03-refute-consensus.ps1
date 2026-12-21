$ErrorActionPreference = 'Stop'

# All source annual earnings and revenue inputs below are CNY billions.
$fx = [decimal]6.7061
$shares = [decimal]9.120279911
$populationShare = [decimal]0.977
$annualTax = [decimal]0.1875
$fy26YtdRevenue = [decimal]608.579
$fy26YtdCommon = [decimal]177.727
$fy26YtdAdjustedCommon = [decimal]202.839
$fy26YtdNonop = [decimal]23.169 + [decimal]12.219
$fy26YtdAssociates = [decimal]-1.891
$stub = [decimal]15
$sourceSales = @([decimal]817.9,[decimal]889.3,[decimal]971.9)
$sourceIncome = @([decimal]226.1,[decimal]221.9,[decimal]242.0)
$sourceEPS = @([decimal]24.63,[decimal]24.21,[decimal]26.93)
$brokerSales = @([decimal]821.9256,[decimal]902.9987,[decimal]987.4156)
$brokerIncome = @([decimal]209.3021,[decimal]227.7347,[decimal]251.3728)
$brokerNonop = @([decimal]17.0030,[decimal]18.7033,[decimal]20.5736)
$brokerAssociates = @([decimal]2.309,[decimal]6.917,[decimal]6.917)
$brokerConsensusAdjusted = @([decimal]262.8623,[decimal]273.3927,[decimal]299.014)
$brokerHKDTarget = [decimal]500
$yuanPerHKD = [decimal]0.85603

function Aligned($annual,[decimal]$actualNine,[int]$p) {
    if ($p -eq 1) { return ($annual[0]-$actualNine)*$stub/92 + $annual[1]*(1-$stub/365) }
    return $annual[1]*$stub/365 + $annual[2]*(1-$stub/366)
}
function F([decimal]$x) { $x.ToString('F2',[cultureinfo]::InvariantCulture) }
if (([decimal]670.61/$fx) -ne 100) { throw 'Conversion check' }
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit.json') -Raw | ConvertFrom-Json
$a = $source | Where-Object ID -eq 'A'
$buffer = [System.Collections.Generic.List[string]]::new()
foreach ($p in 1..2) {
    $base = $a.Base.Rows[$p-1]
    [decimal]$probSales=0; [decimal]$probIncome=0
    foreach ($row in $source) {
        if ($row.ID -eq 'H') { continue } # Restructuring has no continuing earnings or revenue model.
        $q = $row.Base.Rows[$p-1]
        $probSales += [decimal]$q.Sales*[decimal]$row.Probability
        $probIncome += [decimal]$q.NI*[decimal]$row.Probability
    }
    [decimal]$consensusSales = (Aligned $sourceSales $fy26YtdRevenue $p)/$fx
    [decimal]$consensusIncome = (Aligned $sourceIncome $fy26YtdCommon $p)/$fx
    [decimal]$netMargin = [decimal]$base.NI/[decimal]$base.Sales
    [decimal]$gap = $consensusIncome-[decimal]$base.NI
    [decimal]$scale = ($consensusSales-[decimal]$base.Sales)*$netMargin
    [decimal]$brokerAlignedSales = (Aligned $brokerSales $fy26YtdRevenue $p)/$fx
    [decimal]$brokerAlignedIncome = (Aligned $brokerIncome $fy26YtdCommon $p)/$fx
    [decimal]$brokerGap = $brokerAlignedIncome-[decimal]$base.NI
    [decimal]$brokerScale = ($brokerAlignedSales-[decimal]$base.Sales)*$netMargin
    [decimal]$nonopNetTax = (Aligned $brokerNonop $fy26YtdNonop $p)/$fx*(1-$annualTax)*$populationShare
    [decimal]$associateAfterTax = (Aligned $brokerAssociates $fy26YtdAssociates $p)/$fx*$populationShare
    [decimal]$brokerBasis = $nonopNetTax+$associateAfterTax
    [decimal]$brokerMargin = $brokerGap-$brokerScale-$brokerBasis
    [decimal]$adjustedIncome = (Aligned $brokerConsensusAdjusted $fy26YtdAdjustedCommon $p)/$fx
    $buffer.Add("P$p S&P reported-style $(F $consensusSales) | $(F $consensusIncome) | $(F ($consensusIncome/$shares))")
    $buffer.Add("P$p probability-weighted $(F $probSales) | $(F $probIncome) | $(F ($probIncome/$shares))")
    $buffer.Add("P$p case A $(F $base.Sales) | $(F $base.NI) | $(F ([decimal]$base.NI/$shares))")
    $buffer.Add("P$p consensus gap $(F $gap), scale $(F $scale), basis and margin together $(F ($gap-$scale))")
    $buffer.Add("P$p broker own $(F $brokerAlignedSales) | $(F $brokerAlignedIncome) | $(F ($brokerAlignedIncome/$shares))")
    $buffer.Add("P$p broker gap $(F $brokerGap), scale $(F $brokerScale), basis $(F $brokerBasis) = $(F $nonopNetTax) other and $(F $associateAfterTax) associates, margin $(F $brokerMargin)")
    $buffer.Add("P$p Bloomberg adjusted earnings via broker $(F $adjustedIncome) and EPS $(F ($adjustedIncome/$shares))")
}
$buffer.Add("Broker HKD500 denomination only: USD $(F ($brokerHKDTarget*$yuanPerHKD/$fx)).")
$buffer | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
$buffer
