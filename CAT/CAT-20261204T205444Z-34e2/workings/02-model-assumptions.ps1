param([switch]$AsObject)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$dcf = Join-Path $PSScriptRoot '02-model-dcf.ps1'
# Evidence bounds for screening. Unit scale is relative to each scenario's central volume at P10.
$ranges = @(
    @('Growth',0.020,0.038),
    @('DurableReturn',0.105,0.165),
    @('PriceCostRetained',-0.022,0.016),
    @('ServiceGrossPremium',0.065,0.190),
    @('ServiceCaptureScale',0.82,1.12),
    @('ConstructionVolumeScale',0.86,1.14),
    @('ResourceVolumeScale',0.79,1.16),
    @('PowerVolumeScale',0.76,1.24),
    @('DedicatedVolumeScale',0.75,1.20),
    @('PowerPrice',0.60,0.96),
    @('UnitPriceGrowth',0.014,0.030),
    @('GrowthCapexScale',0.72,1.45),
    @('StableCapex',0.032,0.044),
    @('IndustrialDaRate',0.018,0.026),
    @('InventoryToCogs',0.335,0.415),
    @('AdvanceToPg',0.060,0.175),
    @('OtherReinvestment',0.00045,0.0034),
    @('FinanceCreditCost',0.003,0.012),
    @('FinanceFundingShare',0.77,0.91),
    @('FinanceInterest',0.038,0.054),
    @('FinanceYield',0.076,0.089),
    @('DebtInterest',0.047,0.059),
    @('Tax',0.214,0.256),
    @('CycleDecline',0.20,0.415),
    @('CorporateVariable',0.016,0.024),
    @('BaseSbc',0.0030,0.0045),
    @('StubCfo',2.75,4.65),
    @('StubRepurchases',0,1.2),
    @('FabickIncrementalSales',0.1,0.45),
    @('CashMinimum',2.5,4.1),
    @('TrappedCash',0.7,1.8)
)
$base = & $dcf -AsObject
$ranked = @(foreach ($item in $ranges) {
    $atLow = & $dcf -Override @{ $item[0] = [decimal]$item[1] } -AsObject
    $atHigh = & $dcf -Override @{ $item[0] = [decimal]$item[2] } -AsObject
    [decimal]$width = $atHigh.Weighted - $atLow.Weighted
    if ($width -lt 0) { $width = -$width }
    [pscustomobject]@{
        Assumption=$item[0]; Base=$base.Inputs[$item[0]]; Low=$item[1]; High=$item[2]
        WeightedAtLow=$atLow.Weighted; WeightedAtHigh=$atHigh.Weighted; Spread=$width
    }
})
$ranked = @($ranked | Sort-Object Spread -Descending)
$down = & $dcf -RateChange -0.01 -AsObject
$up = & $dcf -RateChange 0.01 -AsObject
$noDebt = & $dcf -NoNewBorrowing -AsObject
$preFade = & $dcf -HoldPreFade -AsObject
$sensitivities = @(for ($k=0; $k -lt $base.Outcomes.Count; $k++) {
    [pscustomobject]@{
        ID=$base.Outcomes[$k].ID; Base=$base.Outcomes[$k].Value
        Minus100=$down.Outcomes[$k].Value; Plus100=$up.Outcomes[$k].Value
        NoBorrowing=$noDebt.Outcomes[$k].Value; PreFade=$preFade.Outcomes[$k].Value
    }
})
$sensitivities += [pscustomobject]@{
    ID='Weighted'; Base=$base.Weighted; Minus100=$down.Weighted; Plus100=$up.Weighted
    NoBorrowing=$noDebt.Weighted; PreFade=$preFade.Weighted
}
if ($AsObject) { [pscustomobject]@{ Base=$base; Ranked=$ranked; Sensitivities=$sensitivities }; return }
$ranked | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize


