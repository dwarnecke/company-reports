param([switch]$Raw)
# Evidence ranges in model units. Direction is input value, independent of effect on equity.
$ranges = @(
    ,@('PriceMultiplier',.94d,1.04d,'Net realized BCA prices')
    ,@('UnitCostChange',-.015d,.03d,'Recurring BCA direct cost change')
    ,@('DeliveryMultiplier',.91d,1.06d,'Mature BCA throughput')
    ,@('AdvanceShift',-7d,5d,'Customer advance balance')
    ,@('DefenseCostChange',-.02d,.02d,'Recurring BDS costs')
    ,@('ServiceCostChange',-.015d,.02d,'Recurring BGS costs')
    ,@('CapexChange',-.010d,.007d,'Recurring capex as sales fraction')
    ,@('G',.025d,.04d,'Terminal growth')
    ,@('RPremiumCase',.105d,.14d,'A terminal return on new capital')
    ,@('CouponChange',-.004d,.008d,'Coupon on opening funded debt')
    ,@('TaxPool',.6d,3.5d,'Beginning realizable cash tax shield')
    ,@('NormalizedTaxRate',.21d,.28d,'Mature combined income-tax rate')
    ,@('Depth',.25d,.51d,'Commercial manufacturing downturn depth')
    ,@('BorrowingMultiplier',0d,1d,'Debt-funded share of investment relative to L')
    ,@('MinimumCash',10d,15d,'Operating cash floor')
    ,@('ArcherValue',.25d,.80d,'Archer gross mark proxy')
    ,@('DistressAssetUplift',-8d,15d,'Change in distress asset recovery')
)
$standard = [ordered]@{
    Minus100=@{RateShift=-.01d}
    Plus100=@{RateShift=.01d}
    NoBorrow=@{BorrowingMultiplier=0d}
    Prefade=@{HoldRatios=$true}
}
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$base = & $model -Mode Raw
$tested = foreach ($row in $ranges) {
    $key,$lo,$hi,$definition = $row
    $lower = & $model -Mode Raw -Override @{ $key = $lo }
    $upperArgs = @{ $key = $hi }
    if ($key -eq 'BorrowingMultiplier') { $upperArgs.ApplyCreditLimit = $false }
    $upper = & $model -Mode Raw -Override $upperArgs
    [pscustomobject]@{
        Key=$key; Assumption=$definition; Low=$lo; High=$hi
        WeightedLow=[decimal]::Round($lower.Weighted,4)
        WeightedHigh=[decimal]::Round($upper.Weighted,4)
        MaxMovement=[decimal]::Round([Math]::Max([Math]::Abs($lower.Weighted-$base.Weighted),[Math]::Abs($upper.Weighted-$base.Weighted)),4)
        Span=[decimal]::Round([Math]::Abs($upper.Weighted-$lower.Weighted),4)
    }
}
$tested = @($tested | Sort-Object -Property Span -Descending)
$changed = @{}
foreach ($standardName in $standard.Keys) {
    $changed[$standardName] = & $model -Mode Raw -Override $standard[$standardName]
}
$sensitivities = foreach ($idx in 0..3) {
    [pscustomobject]@{
        ID=$base.Cases[$idx].ID
        Minus100=[decimal]::Round($changed.Minus100.Cases[$idx].Value,4)
        Plus100=[decimal]::Round($changed.Plus100.Cases[$idx].Value,4)
        NoNewBorrow=[decimal]::Round($changed.NoBorrow.Cases[$idx].Value,4)
        Prefade=[decimal]::Round($changed.Prefade.Cases[$idx].Value,4)
    }
}
$sensitivities += [pscustomobject]@{
    ID='Weighted'
    Minus100=[decimal]::Round($changed.Minus100.Weighted,4)
    Plus100=[decimal]::Round($changed.Plus100.Weighted,4)
    NoNewBorrow=[decimal]::Round($changed.NoBorrow.Weighted,4)
    Prefade=[decimal]::Round($changed.Prefade.Weighted,4)
}
if ($Raw) { return @{Base=$base; Ranges=$tested; Sensitivities=$sensitivities} }
'Base weighted value = {0:F4}' -f $base.Weighted
$tested | Format-Table -AutoSize | Out-String -Width 190
$sensitivities | Format-Table -AutoSize | Out-String -Width 190

