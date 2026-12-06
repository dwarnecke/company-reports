$ErrorActionPreference = 'Stop'

# Vertiv Stage 02 (Weigh) calculations.
# Monetary inputs are USD millions; rates are decimals.

# Known-value test: 100 grown 10% for two periods must equal 121.
$test = [decimal]100
1..2 | ForEach-Object { $test = $test * ([decimal]1 + [decimal]0.10) }
if ($test -ne [decimal]121) { throw "Decimal arithmetic test failed: $test" }

$fy2025Revenue = [decimal]10229.9
$fy2026RevenueGuidanceMidpoint = [decimal]14650.0
$ttmRevenue = [decimal]13116.6
$ttmOwnerCashBeforeOtherReinvestment = [decimal]3045.7
$ttmOwnerCashAfterOtherReinvestment = [decimal]1778.5
$uigUpfrontPurchasePrice = [decimal]1450.0
$uigExpected2027EbitdaMultiple = [decimal]13.0
$fy2026AdjustedOperatingProfitGuidanceMidpoint = [decimal]3515.0

# Management's May 2026 five-year organic revenue target, applied mechanically
# to the FY2025 revenue base only to reproduce the implied FY2030 endpoints.
$managementLowGrowth = [decimal]0.20
$managementHighGrowth = [decimal]0.22

function Grow-Revenue {
    param(
        [decimal]$StartingRevenue,
        [decimal[]]$AnnualGrowthRates
    )
    $revenue = $StartingRevenue
    foreach ($growth in $AnnualGrowthRates) {
        $revenue = $revenue * ([decimal]1 + $growth)
    }
    return $revenue
}

function OwnerCashMargin {
    param(
        [decimal]$NetIncomeMargin,
        [decimal]$DAMargin,
        [decimal]$CapexMargin,
        [decimal]$WorkingCapitalInvestmentMargin,
        [decimal]$OtherReinvestmentMargin,
        [decimal]$NetBorrowingMargin
    )
    return $NetIncomeMargin + $DAMargin - $CapexMargin - $WorkingCapitalInvestmentMargin - $OtherReinvestmentMargin + $NetBorrowingMargin
}

$management2030Low = Grow-Revenue $fy2025Revenue @($managementLowGrowth, $managementLowGrowth, $managementLowGrowth, $managementLowGrowth, $managementLowGrowth)
$management2030High = Grow-Revenue $fy2025Revenue @($managementHighGrowth, $managementHighGrowth, $managementHighGrowth, $managementHighGrowth, $managementHighGrowth)

# The revenue paths are consequences of different causal mechanisms, not the
# definition of the outcomes. Growth rates run from FY2026 guidance midpoint.
$outcomes = @(
    [pscustomobject]@{
        ID = 'O1'; Name = 'Systems leader'; Probability = [decimal]0.31
        Growth = [decimal[]]@([decimal]0.20, [decimal]0.17, [decimal]0.14, [decimal]0.12)
        NIMargin = [decimal]0.190; DAMargin = [decimal]0.025; CapexMargin = [decimal]0.035
        WCMargin = [decimal]0.015; OtherMargin = [decimal]0.020; BorrowMargin = [decimal]0.000
    },
    [pscustomobject]@{
        ID = 'O2'; Name = 'Competitive parity'; Probability = [decimal]0.38
        Growth = [decimal[]]@([decimal]0.14, [decimal]0.12, [decimal]0.10, [decimal]0.08)
        NIMargin = [decimal]0.170; DAMargin = [decimal]0.027; CapexMargin = [decimal]0.035
        WCMargin = [decimal]0.020; OtherMargin = [decimal]0.010; BorrowMargin = [decimal]0.000
    },
    [pscustomobject]@{
        ID = 'O3'; Name = 'Power bottleneck'; Probability = [decimal]0.11
        Growth = [decimal[]]@([decimal]-0.08, [decimal]0.02, [decimal]0.18, [decimal]0.15)
        NIMargin = [decimal]0.140; DAMargin = [decimal]0.030; CapexMargin = [decimal]0.035
        WCMargin = [decimal]0.025; OtherMargin = [decimal]0.010; BorrowMargin = [decimal]0.000
    },
    [pscustomobject]@{
        ID = 'O4'; Name = 'Buyer control'; Probability = [decimal]0.08
        Growth = [decimal[]]@([decimal]0.08, [decimal]0.06, [decimal]0.03, [decimal]0.01)
        NIMargin = [decimal]0.125; DAMargin = [decimal]0.030; CapexMargin = [decimal]0.030
        WCMargin = [decimal]0.020; OtherMargin = [decimal]0.005; BorrowMargin = [decimal]0.000
    },
    [pscustomobject]@{
        ID = 'O5'; Name = 'Demand reset'; Probability = [decimal]0.06
        Growth = [decimal[]]@([decimal]0.05, [decimal]-0.10, [decimal]-0.03, [decimal]0.05)
        NIMargin = [decimal]0.100; DAMargin = [decimal]0.035; CapexMargin = [decimal]0.025
        WCMargin = [decimal]0.020; OtherMargin = [decimal]0.005; BorrowMargin = [decimal]0.000
    },
    [pscustomobject]@{
        ID = 'O6'; Name = 'Execution fracture'; Probability = [decimal]0.06
        Growth = [decimal[]]@([decimal]-0.15, [decimal]-0.10, [decimal]0.08, [decimal]0.08)
        NIMargin = [decimal]0.080; DAMargin = [decimal]0.040; CapexMargin = [decimal]0.030
        WCMargin = [decimal]0.020; OtherMargin = [decimal]0.010; BorrowMargin = [decimal]0.000
    }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities do not sum to one: $probabilitySum" }

Write-Output ("Decimal test: {0:N2}" -f $test)
Write-Output (('FY2026 revenue guidance midpoint: $' + ('{0:N1}' -f $fy2026RevenueGuidanceMidpoint) + 'm'))
Write-Output (('Management-implied FY2030 revenue at 20%-22% FY2025-30 CAGR: $' + ('{0:N1}' -f $management2030Low) + 'm to $' + ('{0:N1}' -f $management2030High) + 'm'))
Write-Output ("Unnormalized TTM owner-cash margin before other reinvestment: {0:P2}" -f ($ttmOwnerCashBeforeOtherReinvestment / $ttmRevenue))
Write-Output ("Unnormalized TTM owner-cash margin after other reinvestment: {0:P2}" -f ($ttmOwnerCashAfterOtherReinvestment / $ttmRevenue))
Write-Output (('UIG expected FY2027 EBITDA implied by $1,450m / 13.0x: $' + ('{0:N1}' -f ($uigUpfrontPurchasePrice / $uigExpected2027EbitdaMultiple)) + 'm; ' + ('{0:P2}' -f (($uigUpfrontPurchasePrice / $uigExpected2027EbitdaMultiple) / $fy2026AdjustedOperatingProfitGuidanceMidpoint)) + ' of FY2026 adjusted operating-profit guidance midpoint'))
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
Write-Output ''
Write-Output 'Outcome paths and normalized FY2030 owner-cash margins:'
foreach ($outcome in $outcomes) {
    $revenue = $fy2026RevenueGuidanceMidpoint
    $years = @()
    $year = 2027
    foreach ($growth in $outcome.Growth) {
        $revenue = $revenue * ([decimal]1 + $growth)
        $years += (('FY{0}=$' -f $year) + ('{0:N1}' -f $revenue) + 'm')
        $year++
    }
    $ownerCashMargin = OwnerCashMargin $outcome.NIMargin $outcome.DAMargin $outcome.CapexMargin $outcome.WCMargin $outcome.OtherMargin $outcome.BorrowMargin
    Write-Output ("{0} {1}: P={2:P0}; {3}; FY2030 owner-cash margin={4:P1} ({5:P1}+{6:P1}-{7:P1}-{8:P1}-{9:P1}+{10:P1})" -f `
        $outcome.ID, $outcome.Name, $outcome.Probability, ($years -join ', '), $ownerCashMargin, `
        $outcome.NIMargin, $outcome.DAMargin, $outcome.CapexMargin, $outcome.WCMargin, $outcome.OtherMargin, $outcome.BorrowMargin)
}

# Stress-year owner cash bridges for the timing, demand, and execution outcomes. These
# include net borrowing because the governing policy includes it in owner cash.
$o3Trough = OwnerCashMargin ([decimal]0.080) ([decimal]0.035) ([decimal]0.045) ([decimal]0.070) ([decimal]0.010) ([decimal]0.050)
$o5Trough = OwnerCashMargin ([decimal]0.040) ([decimal]0.035) ([decimal]0.025) ([decimal]0.080) ([decimal]0.005) ([decimal]0.060)
$o6Trough = OwnerCashMargin ([decimal]0.020) ([decimal]0.040) ([decimal]0.050) ([decimal]0.080) ([decimal]0.020) ([decimal]0.080)
Write-Output ''
Write-Output ("O3 stress-year owner-cash margin incl. net borrowing: {0:P1} (8.0%+3.5%-4.5%-7.0%-1.0%+5.0%)" -f $o3Trough)
Write-Output ("O5 stress-year owner-cash margin incl. net borrowing: {0:P1} (4.0%+3.5%-2.5%-8.0%-0.5%+6.0%)" -f $o5Trough)
Write-Output ("O6 stress-year owner-cash margin incl. net borrowing: {0:P1} (2.0%+4.0%-5.0%-8.0%-2.0%+8.0%)" -f $o6Trough)
