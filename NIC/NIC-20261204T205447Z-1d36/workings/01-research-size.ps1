$ErrorActionPreference = 'Stop'

# Dollar amounts are in billions. Sector inputs from Fed H.8 Table 2,
# NCUA Q2 2026 system release and ICI weekly money market release.
$bankDeposits = [decimal]19.9
$creditUnionInsuredShares = [decimal]1.91
$retailMoneyFunds = [decimal]3.11
$marketGrowth = [decimal]0.03
$currentNicoletDeposits = [decimal]12.596635
$q3NetInterest = [decimal]142.230
$q3Noninterest = [decimal]32.200
$q3LoanAccretion = [decimal]7.876
$q3NetAssetLoss = [decimal]0.586
$q3DeferredCompValuationLoss = [decimal]0.424
$paths = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.55; Deposits5=[decimal]15; Deposits10=[decimal]18; RevenuePerDeposit=[decimal]0.053 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.25; Deposits5=[decimal]19; Deposits10=[decimal]27; RevenuePerDeposit=[decimal]0.050 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.15; Deposits5=[decimal]13.5; Deposits10=[decimal]15; RevenuePerDeposit=[decimal]0.0415 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.05; Deposits5=$null; Deposits10=$null; RevenuePerDeposit=$null }
)

$probability = [decimal]0
$market = $bankDeposits + $creditUnionInsuredShares + $retailMoneyFunds
$market10 = $market
for ($year = 1; $year -le 10; $year++) { $market10 *= (1 + $marketGrowth) }
$annualRevenue = 4 * ($q3NetInterest + $q3Noninterest - $q3LoanAccretion + $q3NetAssetLoss + $q3DeferredCompValuationLoss) / 1000
Write-Output ('Q3 annualized net revenue bridge: ${0:F3}bn' -f $annualRevenue)
Write-Output ('Deposit market proxy: ${0:F2}T today, ${1:F2}T in period 10' -f $market, $market10)
Write-Output ('Starting Nicolet net revenue / deposits: {0:P2}' -f ($annualRevenue / $currentNicoletDeposits))
foreach ($path in $paths) {
    $probability += $path.Probability
    if ($null -eq $path.Deposits5) { continue }
    '{0} | ${1:F3}bn | ${2:F3}bn | {3:P3}' -f $path.ID,($path.Deposits5 * $path.RevenuePerDeposit),($path.Deposits10 * $path.RevenuePerDeposit),($path.Deposits10 / ($market10 * 1000))
}
if ($probability -ne [decimal]1) { throw 'Outcome probabilities must add to one.' }
Write-Output ('Probability sum: {0:F2}' -f $probability)
