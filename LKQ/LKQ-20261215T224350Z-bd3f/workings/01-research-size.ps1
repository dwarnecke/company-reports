$ErrorActionPreference = 'Stop'
# Third-party segment revenues, USD billions, FY25 plus Sep YTD26 less Sep YTD25 (LKQ Notes 26 and 18).
$northAmerica = [decimal]5.680
$europe = [decimal]6.091
$specialty = [decimal]1.737
$usRevenue = [decimal]6.258
$baseRevenue = $northAmerica + $europe + $specialty
# Market denominators: MEMA FY26 estimate; BCG FY25 and FY35 at ECB 2026-12-15 FX.
$usMarketToday = [decimal]467
$usMarketGrowth = [decimal]0.028
$eurMarket2025 = [decimal]99
$eurMarket2035 = [decimal]116
$europeMarketGrowth = [decimal]0.017
$usdPerEur = [decimal]1.0733
$usShareNorthAmerica = [decimal]0.83
$usShareSpecialty = [decimal]0.89
# Judgment: downturn in period 3. Precedent-based one-year decline from period 2,
# then recovery to 98.5% of trend in period 5 and 99% in period 10.
$coreDownturn = [decimal]0.07
$specialtyDownturn = [decimal]0.26
$recoveryPeriod5 = [decimal]0.985
$recoveryPeriod10 = [decimal]0.99
# Each segment takes early and late nominal trend growth and retention after disposal.
$paths = [ordered]@{
    A = @{ Probability=0.40; NA=@(0.025,0.025,1); EU=@(0.032,0.017,1); SP=@(0.015,0.02,1) }
    B = @{ Probability=0.20; NA=@(0.025,0.025,1); EU=@(-0.02,0.01,1); SP=@(0.015,0.02,1) }
    C = @{ Probability=0.10; NA=@(-0.015,0.005,1); EU=@(0.032,0.017,1); SP=@(0.015,0.02,1) }
    D = @{ Probability=0.15; NA=@(0.025,0.025,1); EU=@(0.032,0.017,1); SP=@(0.015,0.02,0) }
    E = @{ Probability=0.05; NA=@(0.05,0.04,1); EU=@(0.032,0.017,1); SP=@(0.015,0.02,1) }
    F = @{ Probability=0.03; NA=@(0.025,0.025,1); EU=@(0.032,0.017,1); SP=@(0.015,0.02,1) }
    G = @{ Probability=0.02 }
    H = @{ Probability=0.05; NA=@(0.025,0.025,1); EU=@(0.032,0.017,0); SP=@(0.015,0.02,1) }
}

function Get-CompoundFactor([decimal]$rate, [int]$periods) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $periods; $i++) { $factor *= 1 + $rate }
    $factor
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$periods) {
    $targetFactor = $end / $start
    $lowerRate = [decimal](-0.5)
    $upperRate = [decimal]1
    for ($i = 0; $i -lt 45; $i++) {
        $midRate = ($lowerRate + $upperRate) / 2
        if ((Get-CompoundFactor $midRate $periods) -lt $targetFactor) { $lowerRate = $midRate }
        else { $upperRate = $midRate }
    }
    ($lowerRate + $upperRate) / 2
}

function Get-SegmentSize([decimal]$start, $rates, [decimal]$downturn) {
    $earlyRate = [decimal]$rates[0]
    $lateRate = [decimal]$rates[1]
    $retainedStart = $start * [decimal]$rates[2]
    $preShock = $retainedStart * (Get-CompoundFactor $earlyRate 2)
    $period5Trend = $retainedStart * (Get-CompoundFactor $earlyRate 5)
    @(
        ($preShock * (1 - $downturn)),
        ($period5Trend * $recoveryPeriod5),
        ($period5Trend * (Get-CompoundFactor $lateRate 5) * $recoveryPeriod10)
    )
}

if ((Get-CompoundFactor 0.10 2) -ne 1.21) { throw 'Compounding check failed.' }
if ([decimal]::Round((Get-AnnualGrowth 100 121 2), 8) -ne 0.10) { throw 'Growth check failed.' }
$probabilitySum = [decimal]0
foreach ($path in $paths.Values) { $probabilitySum += [decimal]$path.Probability }
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to one.' }

$usMarketPeriod10 = $usMarketToday * (Get-CompoundFactor $usMarketGrowth 10)
$europeMarketToday = $eurMarket2025 * $usdPerEur * (1 + $europeMarketGrowth)
$europeMarketPeriod10 = $eurMarket2035 * $usdPerEur * (1 + $europeMarketGrowth)
'Markets today and period 10 USD bn | US {0:F1}/{1:F1} | EU {2:F1}/{3:F1}' -f $usMarketToday,$usMarketPeriod10,$europeMarketToday,$europeMarketPeriod10
'Baseline revenue USD bn {0:F3} | US share proxy {1:P2} | Europe share proxy {2:P2}' -f $baseRevenue,($usRevenue/$usMarketToday),($europe/$europeMarketToday)
'FY23 to FY25 LKQ growth {0:P2} | O Reilly FY2019 to FY2025 {1:P2}' -f (Get-AnnualGrowth 13269 13651 2),(Get-AnnualGrowth 10149.985 17781.992 6)
'ID | P | P3 total | P5 total (NA/EU/SP) | P10 total (NA/EU/SP) | CAGR 0-5/0-10/5-10 | P10 US/EU reported-revenue-to-market ratios'
foreach ($id in $paths.Keys) {
    $path = $paths[$id]
    if (!$path.ContainsKey('NA')) { "$id | $($path.Probability) | distressed creditor process"; continue }
    $na = Get-SegmentSize $northAmerica $path.NA $coreDownturn
    $eu = Get-SegmentSize $europe $path.EU $coreDownturn
    $sp = Get-SegmentSize $specialty $path.SP $specialtyDownturn
    $period3 = $na[0]+$eu[0]+$sp[0]
    $period5 = $na[1]+$eu[1]+$sp[1]
    $period10 = $na[2]+$eu[2]+$sp[2]
    $cagr5 = Get-AnnualGrowth $baseRevenue $period5 5
    $cagr10 = Get-AnnualGrowth $baseRevenue $period10 10
    $cagrAfter5 = Get-AnnualGrowth $period5 $period10 5
    $usShare = ($na[2]*$usShareNorthAmerica + $sp[2]*$usShareSpecialty) / $usMarketPeriod10
    $euShare = $eu[2] / $europeMarketPeriod10
    '{0} | {1:F2} | {2:F2} | {3:F2} ({4:F2}/{5:F2}/{6:F2}) | {7:F2} ({8:F2}/{9:F2}/{10:F2}) | {11:P1}/{12:P1}/{13:P1} | {14:P2}/{15:P2}' -f $id,$path.Probability,$period3,$period5,$na[1],$eu[1],$sp[1],$period10,$na[2],$eu[2],$sp[2],$cagr5,$cagr10,$cagrAfter5,$usShare,$euShare
}
