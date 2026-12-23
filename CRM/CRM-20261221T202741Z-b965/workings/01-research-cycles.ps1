[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Fiscal-year GAAP snapshots, using each filing's historical basis, USD millions.
$early = @(
    @(2010, 1305.583, 115.272), @(2011, 1657.139, 97.497),
    @(2012, 2266.539, -35.085), @(2013, 3050.195, -110.710), @(2014, 4071.003, -286.074)
)
$recent = @(
    @(2018, 10540, 454), @(2019, 13282, 535), @(2020, 17098, 297),
    @(2021, 21252, 455), @(2022, 26492, 548), @(2023, 31352, 1030), @(2024, 34857, 5011)
)
$earlierRecoveryYears = @(@(2015, 5373.586, -145.633), @(2016, 6667.216, 114.923), @(2017, 8437, 218))
$industryEarly = @(193.055, 264.312)
$industryRecent = @(382.945, 466.526)
$siebelRevenue = @(2084.6, 1354.2)
$siebelLicense = @(1065.618, 482.274)
$siebelCostOfRevenue = @(642.884, 508.363)
$firstSaasYears = @(@(2002, 22.4, -29.5), @(2003, 51.0, -10.5))
$recoveryFiscalYear = 2024

foreach ($series in @($early, $recent, $firstSaasYears)) {
    $margins = foreach ($year in $series) { $year[2]/$year[1] }
    for ($i = 0; $i -lt $series.Count; $i++) {
        'FY{0}: revenue {1:N1}, EBIT {2:N1}, margin {3:P2}' -f $series[$i][0], $series[$i][1], $series[$i][2], $margins[$i]
    }
    'Mean of listed annual margins: {0:P2}' -f (($margins | Measure-Object -Average).Average)
}
$earlyFullCycle = $early + $earlierRecoveryYears + $recent
$fullCycleMargins = foreach ($year in $earlyFullCycle) { $year[2]/$year[1] }
'Early complete peak-to-recovery mean: {0:P2}' -f (($fullCycleMargins | Measure-Object -Average).Average)
$recentTroughIndex = 2
$recentPeakMargin = $recent[0][2]/$recent[0][1]
$recentTroughMargin = $recent[$recentTroughIndex][2]/$recent[$recentTroughIndex][1]
$earlyPeakMargin = $early[0][2]/$early[0][1]
$earlyTroughMargin = $early[-1][2]/$early[-1][1]
'Recent margin drop: {0:P2}; years from trough to recovery: {1}' -f ($recentPeakMargin-$recentTroughMargin), ($recoveryFiscalYear-$recent[$recentTroughIndex][0])
'Early margin drop: {0:P2}; years from trough to recovery: {1}' -f ($earlyPeakMargin-$earlyTroughMargin), ($recoveryFiscalYear-$early[-1][0])
'US real software investment proxy growth, early and recent fiscal-calendar alignment: {0:P1}, {1:P1}' -f ($industryEarly[1]/$industryEarly[0]-1), ($industryRecent[1]/$industryRecent[0]-1)
'Siebel revenue change: {0:P1}; license sales change: {1:P1}; gross margins: {2:P1}, {3:P1}' -f ($siebelRevenue[1]/$siebelRevenue[0]-1), ($siebelLicense[1]/$siebelLicense[0]-1), (1-$siebelCostOfRevenue[0]/$siebelRevenue[0]), (1-$siebelCostOfRevenue[1]/$siebelRevenue[1])
