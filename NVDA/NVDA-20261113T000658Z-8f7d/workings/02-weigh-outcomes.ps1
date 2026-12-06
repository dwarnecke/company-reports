# NVIDIA Stage 02 (Weigh): reproducible outcome sizing and probability checks
# Currency: USD millions. Rates and margins are decimals.

$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test.
$test = ([decimal]100 * ([decimal]1 + [decimal]0.10)) - [decimal]100
if ($test -ne [decimal]10) { throw "Decimal arithmetic test failed: $test" }

# Baseline from Stage 01: TTM through July 26, 2026.
[decimal]$ttmRevenue = 302970
[decimal]$reportedNetIncome = 192880
[decimal]$reportedOwnerCash = 156264
[decimal]$equitySecurityGains = 30552
[decimal]$acquisitionCosts = 733
[decimal]$normalizationTaxRate = 0.17

# Normalize only the clearly identified volatile equity gains and acquisition costs.
# Inventory/purchase-obligation provisions remain because they recur across product cycles.
[decimal]$afterTaxEquityGains = $equitySecurityGains * ([decimal]1 - $normalizationTaxRate)
[decimal]$afterTaxAcquisitionCosts = $acquisitionCosts * ([decimal]1 - $normalizationTaxRate)
[decimal]$normalizedNetIncome = $reportedNetIncome - $afterTaxEquityGains + $afterTaxAcquisitionCosts
[decimal]$normalizedOwnerCash = $reportedOwnerCash - $afterTaxEquityGains + $afterTaxAcquisitionCosts
[decimal]$normalizedOwnerCashMargin = $normalizedOwnerCash / $ttmRevenue

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform Expansion'; Probability=[decimal]0.28
        Growth=@([decimal]0.45,[decimal]0.45,[decimal]0.25,[decimal]0.15,[decimal]0.15,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08)
        Year5OwnerCashMargin=[decimal]0.42; Year10OwnerCashMargin=[decimal]0.38
        NI=[decimal]0.44; DA=[decimal]0.015; Capex=[decimal]0.030; WC=[decimal]0.020; Other=[decimal]0.025; NetBorrowing=[decimal]0.000
    },
    [pscustomobject]@{
        ID='O2'; Name='Merchant Leadership'; Probability=[decimal]0.35
        Growth=@([decimal]0.35,[decimal]0.25,[decimal]0.15,[decimal]0.08,[decimal]0.08,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04)
        Year5OwnerCashMargin=[decimal]0.33; Year10OwnerCashMargin=[decimal]0.29
        NI=[decimal]0.35; DA=[decimal]0.015; Capex=[decimal]0.030; WC=[decimal]0.020; Other=[decimal]0.025; NetBorrowing=[decimal]0.000
    },
    [pscustomobject]@{
        ID='O3'; Name='Custom Migration'; Probability=[decimal]0.22
        Growth=@([decimal]0.30,[decimal]0.15,[decimal]0.00,[decimal]0.00,[decimal]0.00,[decimal]0.02,[decimal]0.02,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        Year5OwnerCashMargin=[decimal]0.20; Year10OwnerCashMargin=[decimal]0.16
        NI=[decimal]0.24; DA=[decimal]0.020; Capex=[decimal]0.040; WC=[decimal]0.020; Other=[decimal]0.040; NetBorrowing=[decimal]0.000
    },
    [pscustomobject]@{
        ID='O4'; Name='Capital Unwind'; Probability=[decimal]0.10
        Growth=@([decimal]0.15,[decimal]-0.25,[decimal]-0.20,[decimal]0.00,[decimal]0.00,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03)
        Year5OwnerCashMargin=[decimal]-0.05; Year10OwnerCashMargin=[decimal]0.08
        NI=[decimal]0.14; DA=[decimal]0.025; Capex=[decimal]0.030; WC=[decimal]0.010; Other=[decimal]0.045; NetBorrowing=[decimal]0.000
    },
    [pscustomobject]@{
        ID='O5'; Name='Succession Breakdown'; Probability=[decimal]0.05
        Growth=@([decimal]0.20,[decimal]0.00,[decimal]-0.08,[decimal]-0.08,[decimal]-0.08,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03)
        Year5OwnerCashMargin=[decimal]0.12; Year10OwnerCashMargin=[decimal]0.18
        NI=[decimal]0.23; DA=[decimal]0.020; Capex=[decimal]0.040; WC=[decimal]0.015; Other=[decimal]0.015; NetBorrowing=[decimal]0.000
    }
)

[decimal]$probabilitySum = 0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1.00) { throw "Probabilities sum to $probabilitySum, not 1.00" }

Write-Output "Known-value decimal test: 100 x 1.10 - 100 = $test"
Write-Output ""
Write-Output "Normalized TTM owner-cash starting point"
Write-Output ("After-tax equity-security gains removed: {0:N2}" -f $afterTaxEquityGains)
Write-Output ("After-tax acquisition costs added back: {0:N2}" -f $afterTaxAcquisitionCosts)
Write-Output ("Normalized net income: {0:N2}" -f $normalizedNetIncome)
Write-Output ("Normalized owner cash: {0:N2}" -f $normalizedOwnerCash)
Write-Output ("Normalized owner-cash margin: {0:P4}" -f $normalizedOwnerCashMargin)
Write-Output ""
Write-Output ("Probability sum: {0:N10}" -f $probabilitySum)
Write-Output ""
Write-Output "Outcome sizing (not a DCF)"

foreach ($outcome in $outcomes) {
    [decimal]$revenue = $ttmRevenue
    $revenues = @()
    foreach ($rate in $outcome.Growth) {
        $revenue = $revenue * ([decimal]1 + $rate)
        $revenues += $revenue
    }

    [decimal]$bridgeMargin = $outcome.NI + $outcome.DA - $outcome.Capex - $outcome.WC - $outcome.Other + $outcome.NetBorrowing
    if ($bridgeMargin -ne $outcome.Year10OwnerCashMargin) {
        throw "$($outcome.ID) year-10 owner-cash bridge does not reconcile: $bridgeMargin"
    }

    [decimal]$year5OwnerCash = $revenues[4] * $outcome.Year5OwnerCashMargin
    [decimal]$year10OwnerCash = $revenues[9] * $outcome.Year10OwnerCashMargin
    Write-Output ("{0} {1}: p={2:P2}; revenue Y1={3:N0}, Y3={4:N0}, Y5={5:N0}, Y10={6:N0}; owner cash Y5={7:N0} ({8:P1}), Y10={9:N0} ({10:P1})" -f $outcome.ID,$outcome.Name,$outcome.Probability,$revenues[0],$revenues[2],$revenues[4],$revenues[9],$year5OwnerCash,$outcome.Year5OwnerCashMargin,$year10OwnerCash,$outcome.Year10OwnerCashMargin)
    Write-Output ("  Y10 bridge as % revenue: NI {0:P1} + D&A {1:P1} - capex {2:P1} - WC investment {3:P1} - other reinvestment {4:P1} + net borrowing {5:P1} = owner cash {6:P1}" -f $outcome.NI,$outcome.DA,$outcome.Capex,$outcome.WC,$outcome.Other,$outcome.NetBorrowing,$bridgeMargin)
}
