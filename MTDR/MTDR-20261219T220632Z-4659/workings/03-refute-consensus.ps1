$ErrorActionPreference = 'Stop'

# MarketScreener Projected Income Statement, December 18, 2026 snapshot. USD millions.
[decimal[]]$sales = @(1283,1243,1175,1197,1231,1243,1183,1215,(4776-1243-1183-1215))
[decimal[]]$commonIncome = @(296.7,333.2,298.6,280.7,278.8,261,230.5,242.5,([decimal]957.5-261-230.5-242.5))
[decimal]$tail = [decimal]12/92
$model = & (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Stage Corrected -Mode Data
$a = $model.Outcomes | Where-Object ID -eq A
$b = $model.Outcomes | Where-Object ID -eq B
if ($model.Shares -ne [decimal]123.827774) { throw 'Common share basis does not match.' }

foreach ($p in 1,2) {
    $offset = ($p-1)*4
    [decimal]$consSales = $sales[$offset]*$tail+$sales[$offset+4]*(1-$tail)
    [decimal]$consNI = $commonIncome[$offset]*$tail+$commonIncome[$offset+4]*(1-$tail)
    foreach ($q in 1,2,3) {
        $consSales += $sales[$offset+$q]
        $consNI += $commonIncome[$offset+$q]
    }
    [decimal]$weightedSales = 0
    [decimal]$weightedNI = 0
    foreach ($case in $model.Outcomes) {
        # Diagnostic only. The restructuring DCF uses recovery. Before the assumed P3
        # failure, use common P1 and the B operating path as the explicit P2 proxy.
        $row = if ($case.ID -eq 'G') { $b.Rows[$p-1] } else { $case.Rows[$p-1] }
        $weightedSales += $row.Sales*$case.Prob
        $weightedNI += $row.NI*$case.Prob
    }
    $base = $a.Rows[$p-1]
    $gap = $consNI-$base.NI
    $bookTaxProxy = $base.CommonPretax*[decimal]0.25
    $taxBasis = $base.ParentCashTax-$bookTaxProxy
    $scale = ($consSales-$base.Sales)*$base.NI/$base.Sales
    $unallocated = $gap-$taxBasis-$scale
    [pscustomobject]@{
        Period=$p; ConsensusSales=$consSales; ConsensusIncome=$consNI; ConsensusEPS=$consNI/$model.Shares
        WeightedSales=$weightedSales; WeightedIncome=$weightedNI; WeightedEPS=$weightedNI/$model.Shares
        BaseSales=$base.Sales; BaseIncome=$base.NI; BaseEPS=$base.NI/$model.Shares
        Gap=$gap; TaxBasis=$taxBasis; Scale=$scale; Unallocated=$unallocated; ModelCashTax=$base.ParentCashTax; ModelBookTaxProxy=$bookTaxProxy
    }
}
