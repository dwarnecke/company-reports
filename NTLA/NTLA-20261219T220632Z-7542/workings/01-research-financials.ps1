$ErrorActionPreference = 'Stop'

# Inputs are as filed, in USD thousands except for shares. Cash-flow changes
# use the filed signs. Source: FY2025 10-K F-4/F-6 and Q3 2026 10-Q pp. 3-6.
$periods = @(
    @{ Period = 'FY2025'; Revenue = 67671; Rd = 388861; Ga = 119800; Op = -440990; Net = -412694; Da = 9767; Capex = 1129; Sbc = 80219; Cfo = -394736; Ar = -951; Prepaid = -26352; Ap = 5987; Accrued = -5271; Deferred = -28111; OtherAsset = 2811; Rou = 33086; Lease = -54951 },
    @{ Period = 'FY2024'; Revenue = 57877; Rd = 466311; Ga = 125829; Op = -534263; Net = -519021; Da = 10285; Capex = 5778; Sbc = 154273; Cfo = -348880; Ar = 27939; Prepaid = 5184; Ap = 6800; Accrued = -10383; Deferred = -22076; OtherAsset = 917; Rou = 21466; Lease = -17969 },
    @{ Period = 'FY2023'; Revenue = 36275; Rd = 435069; Ga = 116497; Op = -515291; Net = -481192; Da = 8976; Capex = 13985; Sbc = 134050; Cfo = -394086; Ar = -32688; Prepaid = -27168; Ap = 2522; Accrued = 6024; Deferred = -2778; OtherAsset = -707; Rou = 19011; Lease = -16668 },
    @{ Period = '9M2026'; Revenue = 29870; Rd = 246678; Ga = 118809; Op = -335617; Net = -330350; Da = 6207; Capex = 2776; Sbc = 45950; Cfo = -285889; Ar = 1969; Prepaid = -11188; Ap = -9167; Accrued = -3093; Deferred = -7290; OtherAsset = 494; Rou = 28251; Lease = -16896 },
    @{ Period = '9M2025'; Revenue = 44654; Rd = 300209; Ga = 86725; Op = -342280; Net = -316908; Da = 7387; Capex = 1003; Sbc = 63480; Cfo = -325451; Ar = -2533; Prepaid = -17662; Ap = -972; Accrued = -14298; Deferred = -14131; OtherAsset = 873; Rou = 24792; Lease = -50315 }
)
$cash = [decimal]156098
$shortSecurities = [decimal]318012
$longSecurities = [decimal]140697
$debtPrincipal = [decimal]75000
$interestExpense = [decimal]611
$septemberBasicShares = [decimal]140253812
$basicShares = [decimal]140358512
$optionShares = [decimal]5700490
$unvestedUnits = [decimal]6298156
$octoberInducementRsus = [decimal]44450
$novemberInducementRsus = [decimal]12900
$decemberInducementRsus = [decimal]29250
$fy2024Shares = [decimal]102029594
$fy2025Shares = [decimal]116317060

if (([decimal]'4.20' + [decimal]'1.30' - [decimal]'0.50') -ne [decimal]'5.00') {
    throw 'Decimal bridge self-check failed.'
}
'Decimal bridge test passed (4.20 + 1.30 - 0.50 = 5.00).'

$ttm = @{ Period = 'TTM Sep 2026' }
foreach ($line in $periods[0].Keys) {
    if ($line -eq 'Period') { continue }
    $ttm[$line] = [decimal]$periods[0][$line] + [decimal]$periods[3][$line] - [decimal]$periods[4][$line]
}

$results = foreach ($p in @($ttm) + $periods) {
    $coreWorkingCapital = -([decimal]$p.Ar + [decimal]$p.Prepaid + [decimal]$p.Ap + [decimal]$p.Accrued)
    $workingCapital = $coreWorkingCapital - [decimal]$p.Deferred
    $allOperatingChanges = $workingCapital - [decimal]$p.OtherAsset - [decimal]$p.Rou - [decimal]$p.Lease
    [pscustomobject]@{
        Period = $p.Period
        Revenue = $p.Revenue
        ProductRevenue = 0
        Rd = $p.Rd
        Ga = $p.Ga
        Op = $p.Op
        Net = $p.Net
        Da = $p.Da
        Capex = $p.Capex
        CoreWorkingCapital = $coreWorkingCapital
        DeferredRevenueInvestment = -[decimal]$p.Deferred
        WorkingCapital = $workingCapital
        AllOperatingChanges = $allOperatingChanges
        Sbc = $p.Sbc
        Cfo = $p.Cfo
        CfoLessCapex = [decimal]$p.Cfo - [decimal]$p.Capex
    }
}
$results | ConvertTo-Csv -NoTypeInformation
$liquidity = $cash + $shortSecurities + $longSecurities
"Liquidity (USD thousands): $liquidity"
"Liquidity less debt principal (USD thousands): $($liquidity - $debtPrincipal)"
"TTM EBIT / reported interest: $([decimal]::Round([decimal]$ttm.Op / $interestExpense, 1))"
"Static liquidity divided by trailing cash use after capex (years): $([decimal]::Round($liquidity / (-[decimal]$ttm.Cfo + [decimal]$ttm.Capex), 2))"
"Point-in-time basic shares: $basicShares"
"September basic plus September RSUs: $($septemberBasicShares + $unvestedUnits)"
$knownNewAwards = $octoberInducementRsus + $novemberInducementRsus + $decemberInducementRsus
$valuationShareProxy = $septemberBasicShares + $unvestedUnits + $knownNewAwards
"Post-quarter disclosed inducement RSUs: $knownNewAwards"
"Valuation date share proxy with known awards (before options): $valuationShareProxy"
"Gross as-converted proxy (before strike and vesting): $($valuationShareProxy + $optionShares)"
"Share growth vs. FY2024 and FY2025: $([decimal]::Round(($basicShares / $fy2024Shares - 1) * 100, 2))%, $([decimal]::Round(($basicShares / $fy2025Shares - 1) * 100, 2))%"
