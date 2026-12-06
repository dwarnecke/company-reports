[decimal]$OperatingLeaseRights = 267
[decimal]$DeferredTaxAssets = 250
[decimal]$DistressCash = 400
[decimal]$Receivables = 1975
[decimal]$Inventory = 690
[decimal]$Property = 1401
[decimal]$Affiliates = 267
[decimal]$OtherAssets = 495 + 986
[decimal]$ReceivablesRecovery = 0.75
[decimal]$InventoryRecovery = 0.40
[decimal]$PropertyRecovery = 0.45
[decimal]$AffiliateRecovery = 0.65
[decimal]$GenericRecovery = 0.20
[decimal]$Debt = 2383 - 25
[decimal]$TradePayables = 2654
[decimal]$TradeClaimShare = 0.65
[decimal]$OtherClaims = 150
[decimal]$Shares = 76.090776
[decimal]$PublishedWeighted = 18.07

$Outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-checked-outcomes.csv')
$SaleProceeds = $DistressCash + $Receivables * $ReceivablesRecovery + $Inventory * $InventoryRecovery +
    $Property * $PropertyRecovery + $Affiliates * $AffiliateRecovery
$AdjustedProceeds = $SaleProceeds + ($OtherAssets - $OperatingLeaseRights - $DeferredTaxAssets) * $GenericRecovery
$PriorClaims = $Debt + $TradePayables * $TradeClaimShare + $OtherClaims
$Deficit = $AdjustedProceeds - $PriorClaims
$RawRecovery = $Deficit / $Shares
if ($RawRecovery -ge 0) { throw 'Update the floored scenario value and sensitivities.' }

[decimal]$ProbabilityTotal = 0
[decimal]$Weighted = 0
$JsonRows = foreach ($Outcome in $Outcomes) {
    [decimal]$Probability = $Outcome.Probability
    [decimal]$Value = $Outcome.Value
    if ($Probability -ge 0.10 -and ($Probability % 0.05) -ne 0) { throw 'Invalid probability step.' }
    if (($Probability % 0.01) -ne 0) { throw 'Invalid probability precision.' }
    if (!$Outcome.ID -or !$Outcome.Name -or $Value -lt 0) { throw 'Invalid outcome row.' }
    $ProbabilityTotal += $Probability
    $Weighted += $Probability * $Value
    $ProbabilityText = $Probability.ToString('0.00', [cultureinfo]::InvariantCulture)
    $ValueText = $Value.ToString('0.00', [cultureinfo]::InvariantCulture)
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $Outcome.Name, $ProbabilityText, $ValueText
}
if ([math]::Abs($ProbabilityTotal - 1) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }
$Json = "[`n$($JsonRows -join ",`n")`n]"
$Parsed = ConvertFrom-Json -InputObject $Json
if ($Parsed.Count -ne $Outcomes.Count) { throw 'Unexpected JSON row count.' }
for ($Index = 0; $Index -lt $Outcomes.Count; $Index++) {
    $Item = $Parsed[$Index]
    $Expected = $Outcomes[$Index]
    if (($Item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $Item.name -cne $Expected.Name -or [decimal]$Item.probability -ne [decimal]$Expected.Probability -or
        [decimal]$Item.fair_value -ne [decimal]$Expected.Value) { throw 'JSON differs from printed outcome.' }
}
$Headline = [math]::Round($Weighted, 2, 'AwayFromZero')
[pscustomobject]@{
    AdjustedProceeds = $AdjustedProceeds
    Claims = $PriorClaims
    Deficit = $Deficit
    RawRecoveryPerShare = $RawRecovery
    ProbabilityTotal = $ProbabilityTotal
    WeightedFromPrinted = $Weighted
    Headline = $Headline
    ChangeInHeadline = $Headline - $PublishedWeighted
} | Format-List
$Json
