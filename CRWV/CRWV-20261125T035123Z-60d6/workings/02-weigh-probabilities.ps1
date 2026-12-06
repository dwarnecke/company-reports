# Inputs: outcome probabilities. These are judgments from the weigh stage,
# stated as decimals and intentionally limited to 0.05 increments.
[decimal]$DurablePlatform = 0.15
[decimal]$ContractedUtility = 0.40
[decimal]$CapacityGlut = 0.20
[decimal]$DeliveryStall = 0.15
[decimal]$CapitalRestructuring = 0.10

# Small known calculation before the stage calculation.
[decimal]$Known = [decimal]0.20 + [decimal]0.30 + [decimal]0.50
if ($Known -ne [decimal]1.00) {
    throw "Decimal arithmetic check failed: expected 1.00, got $Known"
}

[decimal]$Total = $DurablePlatform + $ContractedUtility + $CapacityGlut + $DeliveryStall + $CapitalRestructuring
if ($Total -ne [decimal]1.00) {
    throw "Outcome probabilities must sum to 1.00; got $Total"
}

$Probabilities = [ordered]@{
    O1_DurablePlatform = $DurablePlatform
    O2_ContractedUtility = $ContractedUtility
    O3_CapacityGlut = $CapacityGlut
    O4_DeliveryStall = $DeliveryStall
    O5_CapitalRestructuring = $CapitalRestructuring
}

Write-Output "Known decimal check: $($Known.ToString('0.00'))"
$Probabilities.GetEnumerator() | ForEach-Object {
    Write-Output ("{0}: {1}" -f $_.Key, $_.Value.ToString('0.00'))
}
Write-Output "Probability total: $($Total.ToString('0.00'))"
