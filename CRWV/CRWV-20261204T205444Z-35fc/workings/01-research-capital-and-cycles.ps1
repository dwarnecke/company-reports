$ErrorActionPreference = 'Stop'

# CoreWeave Q3 2026 10-Q cover, balance sheet, and Notes 2, 10, 12 and 14.
$classA = [decimal]465847732
$classB = [decimal]90277992
$stockOptionsMillions = [decimal]23
$unvestedRSUMillions = [decimal]30
$combinedRestrictedAwardsMillions = [decimal]31
$warrantsMillions = [decimal]4
$convertiblesMillions = [decimal]100
$cashAndMarketableMillions = [decimal]4122 + [decimal]62
$grossPrincipalMillions = [decimal]47505
$availableRevolverMillions = [decimal]754
$availableFacilitiesMillions = [decimal]5653
$maturitiesMillions = [decimal[]]@(2433, 10974, 5479, 4727, 4247, 19645)
$rpoBillions = [decimal]132.3
$rpoFirstTwoYears = [decimal]0.36
$rpoNextTwoYears = [decimal]0.38
$crwvQ2_2024Revenue = [decimal]395.371
$crwvQ2_2024EBIT = [decimal]77.721
$crwvH1_2024Revenue = [decimal]584.055
$crwvH1_2024EBIT = [decimal]94.568
$crwvFY24Revenue = [decimal]1915
$crwvFY24EBIT = [decimal]324
$crwvFY25Revenue = [decimal]5131
$crwvFY25EBIT = [decimal]-46
$crwvQ1_2026Revenue = [decimal]2078
$crwvQ1_2026EBIT = [decimal]-144

# NVIDIA FY20 and FY23 10-K statements of operations and revenue by end market.
$cycleInputs = @(
    @{ Peak = 'FY19'; Trough = 'FY20'; GamingPeak = [decimal]6246; GamingTrough = [decimal]5518; RevenuePeak = [decimal]11716; RevenueTrough = [decimal]10918; EBITPeak = [decimal]3804; EBITTrough = [decimal]2846 },
    @{ Peak = 'FY22'; Trough = 'FY23'; GamingPeak = [decimal]12462; GamingTrough = [decimal]9067; RevenuePeak = [decimal]26914; RevenueTrough = [decimal]26974; EBITPeak = [decimal]10041; EBITTrough = [decimal]4224 }
)
if (([decimal]6 / [decimal]4) -ne [decimal]1.5) { throw 'Decimal division check failed.' }
$principalCheck = [decimal]0
foreach ($amount in $maturitiesMillions) { $principalCheck += $amount }
if ($principalCheck -ne $grossPrincipalMillions) { throw 'Debt maturity totals differ.' }
$basicMillions = ($classA + $classB) / [decimal]1000000
$grossAwardsMillions = $basicMillions + $stockOptionsMillions + $unvestedRSUMillions + $warrantsMillions
"Basic Oct 30 shares (millions): $basicMillions"
"Gross shares with options, RSUs and warrants (millions): $grossAwardsMillions"
"Gross shares including all RSUs and RSAs before any overlap (millions): $($grossAwardsMillions + $combinedRestrictedAwardsMillions - $unvestedRSUMillions)"
"Gross shares with awards and converts (millions): $($grossAwardsMillions + $convertiblesMillions)"
"Unrestricted cash and bills plus general-purpose revolver (millions): $($cashAndMarketableMillions + $availableRevolverMillions)"
"Remaining availability on project facilities (millions): $($availableFacilitiesMillions - $availableRevolverMillions)"
"Principal net of unrestricted cash and marketables (millions): $($grossPrincipalMillions - $cashAndMarketableMillions)"
"RPO annual average first/next 2 yr (billions): $($rpoBillions * $rpoFirstTwoYears / 2) / $($rpoBillions * $rpoNextTwoYears / 2)"
$crwvCycleRevenue = $crwvFY24Revenue - ($crwvH1_2024Revenue - $crwvQ2_2024Revenue) + $crwvFY25Revenue + $crwvQ1_2026Revenue
$crwvCycleEBIT = $crwvFY24EBIT - ($crwvH1_2024EBIT - $crwvQ2_2024EBIT) + $crwvFY25EBIT + $crwvQ1_2026EBIT
"CoreWeave Q2 2024 through Q1 2026 margins, peak/trough/aggregate: $([decimal]100 * $crwvQ2_2024EBIT / $crwvQ2_2024Revenue)% / $([decimal]100 * $crwvQ1_2026EBIT / $crwvQ1_2026Revenue)% / $([decimal]100 * $crwvCycleEBIT / $crwvCycleRevenue)%"
foreach ($cycle in $cycleInputs) {
    [pscustomobject]@{
        Peak = $cycle.Peak
        Trough = $cycle.Trough
        NvidiaGamingDeclinePct = [decimal]100 * (1 - $cycle.GamingTrough / $cycle.GamingPeak)
        NvidiaOperatingMarginPeakPct = [decimal]100 * $cycle.EBITPeak / $cycle.RevenuePeak
        NvidiaOperatingMarginTroughPct = [decimal]100 * $cycle.EBITTrough / $cycle.RevenueTrough
    }
}
