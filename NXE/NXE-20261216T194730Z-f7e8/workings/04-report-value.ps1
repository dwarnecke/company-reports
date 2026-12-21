[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$treasury = 0.0484d
$equityPremium = 0.0462d
# Judgment on the public equity's exposure to economy-wide financing and commodity-pricing changes.
# Cash mostly arrives after construction; contracted utility fuel demand tempers this exposure.
$systematicExposure = 1.2d
$unroundedMarketReturn = $treasury + $systematicExposure * $equityPremium
$marketReturn = [decimal]::Round($unroundedMarketReturn / 0.005d, 0, [MidpointRounding]::AwayFromZero) * 0.005d
$outcomes = @(
    @{Weight=0.30d; Value=4.03d}
    @{Weight=0.15d; Value=1.96d}
    @{Weight=0.15d; Value=5.98d}
    @{Weight=0.15d; Value=1.08d}
    @{Weight=0.10d; Value=5.01d}
    @{Weight=0.06d; Value=0.00d}
    @{Weight=0.04d; Value=0.62d}
    @{Weight=0.05d; Value=2.91d}
)
if (0.25d*4d -ne 1d) { throw 'Decimal check failed' }
$weightedValue = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Weight * $outcome.Value
    $probability += $outcome.Weight
}
if ($probability -ne 1d) { throw 'Outcome probabilities must sum to one' }
[pscustomobject]@{
    AsOf = Get-Date -Format o
    WeightedValue = $weightedValue
    DisplayValue = [decimal]::Round($weightedValue,2,[MidpointRounding]::AwayFromZero)
    MarketReturn = $marketReturn
} | Format-List
