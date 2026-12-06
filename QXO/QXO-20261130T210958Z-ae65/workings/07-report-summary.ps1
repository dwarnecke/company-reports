$outcomes = @(
    @{ Name = 'Integrated Platform'; Probability = [decimal]0.30; FairValue = [decimal]9.33 }
    @{ Name = 'Local Operators'; Probability = [decimal]0.45; FairValue = [decimal]4.84 }
    @{ Name = 'Local Share Loss'; Probability = [decimal]0.20; FairValue = [decimal]0.00 }
    @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)
$treasuryYield = [decimal]4.93
$equityRiskPremium = [decimal]4.41
$securedNoteCoupon = [decimal]6.75
$commonEquityPremium = [decimal]4.75
$financingDebt = [decimal]9292
$investedCapital = [decimal]27726

$testFactor = [decimal]1.10 * [decimal]1.10
if ([decimal]121 / $testFactor -ne [decimal]100) {
    throw 'Decimal calculation check failed.'
}

$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
}
if ($probabilitySum -ne [decimal]1) {
    throw 'Outcome probabilities must sum to one.'
}

$discountRate = $treasuryYield + $equityRiskPremium
$marketRate = [decimal]::Round(($securedNoteCoupon + $commonEquityPremium) * 2, 0) / 2
$debtShare = 100 * $financingDebt / $investedCapital

Write-Output "Probability sum: $probabilitySum"
Write-Output "Weighted fair value before rounding: $weightedFairValue"
Write-Output ('Weighted fair value per share: {0:F2} USD' -f $weightedFairValue)
Write-Output ('Discount rate: {0:F2}%' -f $discountRate)
Write-Output ('Market rate: {0:F1}%' -f $marketRate)
Write-Output ('Financing debt as a share of invested capital: {0:F1}%' -f $debtShare)
