# Reconcile the approved gross credit yields and provisions to illustrative product/vintage exposures.
# Independent realized product and vintage pricing is not disclosed. The scaling pools reconcile to the DCF.
$ProductShares = @{
    All = @([decimal]'.473',[decimal]'.339',[decimal]'.163',[decimal]'.025')
    A = @([decimal]'.46',[decimal]'.25',[decimal]'.20',[decimal]'.09')
    B = @([decimal]'.46',[decimal]'.25',[decimal]'.15',[decimal]'.14')
    C = @([decimal]'.44',[decimal]'.30',[decimal]'.19',[decimal]'.07')
    D = @([decimal]'.25',[decimal]'.18',[decimal]'.41',[decimal]'.16')
}
$ProductNames = 'Card','Unsecured consumer','Merchant','Asset-backed'
$RelativeInterest = @([decimal]'1.00',[decimal]'1.25',[decimal]'.83',[decimal]'.54')
$RelativeLoss = @([decimal]'1.00',[decimal]'1.32',[decimal]'.77',[decimal]'.34')
$YoungShare = @{
    All = [decimal]'.40'; A = [decimal]'.29'; B = [decimal]'.34'; C = [decimal]'.30'; D = [decimal]'.21'
}
$YoungRevenueRatio = [decimal]'.81'
$YoungLossRatio = [decimal]'1.32'
$Tolerance = [decimal]'.00000001'
$test = [decimal]'1.1' * [decimal]'1.1'
if ($test -ne [decimal]'1.21') { throw 'Decimal check failed.' }

$annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$detail = foreach ($row in $annual) {
    $vintageWeight = [decimal]([Math]::Min([int]$row.Period-1,9)) / [decimal]9
    $young = $YoungShare.All + ($YoungShare[$row.ID]-$YoungShare.All) * $vintageWeight
    $products = for ($i=0; $i -lt $ProductNames.Count; $i++) {
        $portion = $ProductShares.All[$i] + ($ProductShares[$row.ID][$i]-$ProductShares.All[$i]) * $vintageWeight
        [pscustomobject]@{ Product=$ProductNames[$i]; Gross=$portion*[decimal]$row.AvgGrossLoans; InterestWeight=$RelativeInterest[$i]; LossWeight=$RelativeLoss[$i] }
    }
    $interestPool = [decimal]0; $lossPool = [decimal]0
    foreach ($product in $products) {
        $interestPool += $product.Gross * $product.InterestWeight * (1-$young+$young*$YoungRevenueRatio)
        $lossPool += $product.Gross * $product.LossWeight * (1-$young+$young*$YoungLossRatio)
    }
    $interestCheck = [decimal]0; $lossCheck = [decimal]0
    foreach ($product in $products) {
        foreach ($stage in 'Young','Seasoned') {
            $fraction = if ($stage -eq 'Young') { $young } else { 1-$young }
            $yieldRatio = if ($stage -eq 'Young') { $YoungRevenueRatio } else { [decimal]1 }
            $lossRatio = if ($stage -eq 'Young') { $YoungLossRatio } else { [decimal]1 }
            $gross = $product.Gross*$fraction
            $interest = [decimal]$row.Credit*$gross*$product.InterestWeight*$yieldRatio/$interestPool
            $provision = [decimal]$row.Provision*$gross*$product.LossWeight*$lossRatio/$lossPool
            $interestCheck += $interest; $lossCheck += $provision
            [pscustomobject][ordered]@{
                ID=$row.ID; Period=$row.Period; Product=$product.Product; Vintage=$stage; AverageGrossLoans=$gross
                GrossCreditRevenue=$interest; Provision=$provision; ImpliedInterestRate=$interest/$gross; ImpliedProvisionRate=$provision/$gross
            }
        }
    }
    if ([Math]::Abs($interestCheck-[decimal]$row.Credit) -gt $Tolerance -or [Math]::Abs($lossCheck-[decimal]$row.Provision) -gt $Tolerance) {
        throw "Failed to reconcile $($row.ID) during period $($row.Period)."
    }
}
$detail | Export-Csv (Join-Path $PSScriptRoot '02-model-credit.csv') -Encoding UTF8 -NoTypeInformation
Write-Output "Credit product and vintage rows reconciled: $($detail.Count)."
