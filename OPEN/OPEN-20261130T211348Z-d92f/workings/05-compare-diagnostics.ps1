$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0

# Input figures. Revenue and net income are USD millions.
$consensusAnnual = @{
    Y2026 = @([decimal]3682,[decimal]-725.3)
    Y2027 = @([decimal]6772,[decimal]-539.0)
    Y2028 = @([decimal]9015,[decimal]-457.4)
}
$consensusQuarter = @{
    Q426 = @([decimal]1057,[decimal]-210.3)
    Q127 = @([decimal]1284,[decimal]-179.9)
    Q227 = @([decimal]1545,[decimal]-135.8)
    Q327 = @([decimal]1591,[decimal]-148.2)
    Q427 = @([decimal]1552,[decimal]-146.3)
    Q128 = @([decimal]1706,[decimal]-97.59)
    Q228 = @([decimal]1966,[decimal]-60.8)
    Q328 = @([decimal]2217,[decimal]-73.59)
}
$latestBasic = [decimal]930.238919
$aardvarkBaseShares = [decimal]950
$factorsJulyShares = [decimal]963
$valueInvestingSeptemberShares = [decimal]964.74
$valueInvestingSeptemberCostOfEquity = [decimal]0.0975
$valueInvestingSeptemberWacc = [decimal]0.086
$valueInvestingDetailWacc = [decimal]0.085
$valueInvestingDetailGrowth = [decimal]0.04
$valueInvestingDetailHorizon = 5
$baselineHorizon = 10

$unitTestDivisor = [decimal]1
foreach ($year in 1..2) { $unitTestDivisor *= [decimal]1.10 }
if (([decimal]121/$unitTestDivisor) -ne 100) { throw 'Decimal check failed.' }

# Reuse audited drivers and engine, without re-running the Refute printout.
$engineSource = Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-dcf.ps1') -Raw
$engineEnd = $engineSource.IndexOf('for ($fix=0; $fix -le 3; $fix++)')
if ($engineEnd -lt 0) { throw 'Could not locate audited engine definitions.' }
$engineSource = $engineSource.Substring(0,$engineEnd).Replace(
    "Join-Path `$PSScriptRoot '03-model-dcf.ps1'",
    "Join-Path `$compareWorkspace '03-model-dcf.ps1'"
).Replace('$i -lt 10; $i++','$i -lt $compareHorizon; $i++').Replace(
    '$return = $discount', '$return = $compareReturn'
)
$compareWorkspace = $PSScriptRoot
$compareHorizon = $baselineHorizon
. ([scriptblock]::Create($engineSource))
$compareReturn = $rate
$baseShares = $shares
$baseGrowth = $growth

function Get-BenchmarkValue([decimal]$discount, [decimal]$shareCount, [int]$horizon,
    [decimal]$perpGrowth, [bool]$enterprise, [bool]$keepFeeHorizon) {
    $shares = $shareCount
    $growth = $perpGrowth
    $originalDebt = $companyDebtFace
    $originalAccrual = $companyAccrual
    $originalDebtShare = $debtShare
    $originalExcess = $excess
    $originalEquity = $openingEquity
    $weightedValue = [decimal]0
    foreach ($id in 'A','B','C','D','E') {
        if ($id -in 'D','E') {
            $absValue = Get-Exit $id $rate
        } else {
            $compareHorizon = $horizon
            if ($keepFeeHorizon -and $id -eq 'C') { $compareHorizon = $baselineHorizon }
            if ($enterprise) {
                # Corporate-unlevered NOPAT and net investment, with property warehouse
                # still treated as matched operating funding. Pay off parent claims at t0.
                $companyDebtFace = [decimal]0
                $companyAccrual = [decimal]0
                $debtShare = [decimal]0
                $openingEquity = $originalEquity + $originalDebt + $originalAccrual
                $excess = $originalExcess - $originalDebt - $originalAccrual
            }
            $absValue = Get-AuditCase $id $discount 3 $false $false
            $companyDebtFace = $originalDebt
            $companyAccrual = $originalAccrual
            $debtShare = $originalDebtShare
            $openingEquity = $originalEquity
            $excess = $originalExcess
        }
        $weightedValue += $weights[$id] * $absValue.Floor
    }
    return $weightedValue
}

$refs = @{}
$knownWeight = [decimal]0
foreach ($id in 'A','B','C') {
    $refs[$id] = Get-AuditCase $id $rate 3 $false $false
    $knownWeight += $weights[$id]
}
# Normalize within-year slices by the months they cover. Q4 2028 is residual,
# since only Q1-Q3 2028 are disclosed in the quarterly consensus table.
$q428 = @()
for ($field=0; $field -lt 2; $field++) {
    $q428 += $consensusAnnual.Y2028[$field]-$consensusQuarter.Q128[$field]-
        $consensusQuarter.Q228[$field]-$consensusQuarter.Q328[$field]
}
foreach ($period in 1,2) {
    $knownRevenue = [decimal]0
    $knownIncome = [decimal]0
    foreach ($id in 'A','B','C') {
        $row = $refs[$id].Series[$period-1]
        $knownRevenue += $weights[$id]*$row.Revenue
        $knownIncome += $weights[$id]*$row.NI
        'P{0} {1} revenue {2:0.000} NI {3:0.000} EPS {4:0.00000}' -f
            $period,$id,$row.Revenue,$row.NI,($row.NI/$baseShares)
    }
    'P{0} contribution from 0.75 weight: {1:0.000} {2:0.000} {3:0.00000}' -f
        $period,$knownRevenue,$knownIncome,($knownIncome/$baseShares)
    'P{0} conditional: {1:0.000} {2:0.000} {3:0.00000}' -f
        $period,($knownRevenue/$knownWeight),($knownIncome/$knownWeight),($knownIncome/$knownWeight/$baseShares)
    if ($period -eq 1) {
        $prior = 'Y2026'; $current = 'Y2027'
        $startQuarter = $consensusQuarter.Q426; $endQuarter = $consensusQuarter.Q427
        $firstThree = @('Q127','Q227','Q327')
    } else {
        $prior = 'Y2027'; $current = 'Y2028'
        $startQuarter = $consensusQuarter.Q427; $endQuarter = $q428
        $firstThree = @('Q128','Q228','Q328')
    }
    $periodConsensus = @()
    $annualNormalized = @()
    for ($field=0; $field -lt 2; $field++) {
        $build = ($startQuarter[$field]+2*$endQuarter[$field])/3
        foreach ($quarter in $firstThree) { $build += $consensusQuarter[$quarter][$field] }
        $periodConsensus += $build
        $annualNormalized += ($consensusAnnual[$prior][$field]+11*$consensusAnnual[$current][$field])/12
    }
    'P{0} quarterly basis consensus {1:0.000} {2:0.000} {3:0.00000}' -f
        $period,$periodConsensus[0],$periodConsensus[1],($periodConsensus[1]/$baseShares)
    'P{0} annual basis consensus {1:0.000} {2:0.000} {3:0.00000}' -f
        $period,$annualNormalized[0],$annualNormalized[1],($annualNormalized[1]/$baseShares)
    foreach ($series in @($periodConsensus,$annualNormalized)) {
        $a = $refs.A.Series[$period-1]
        $scale = ($series[0]-$a.Revenue)*$a.NI/$a.Revenue
        $gap = $series[1]-$a.NI
        'P{0} gap {1:0.000}; scale {2:0.000}; basis and margin jointly {3:0.000}' -f
            $period,$gap,$scale,($gap-$scale)
    }
}
'Q4 2028 residual: revenue {0}, net {1}' -f $q428[0],$q428[1]
'FY2025 cash from operations less reported purchases of property and equipment: {0}' -f ([decimal]1049-12)
'2025 CFO ex inventory less capex: {0}' -f ([decimal]1049-1172-12)
'Q3 funded debt: carrying {0}, face {1}' -f ([decimal]2364+698),([decimal]2367+712)

$base = Get-BenchmarkValue $rate $baseShares $baselineHorizon $baseGrowth $false $false
if ([math]::Abs($base-[decimal]0.47178361) -gt [decimal]0.00000001) { throw 'Refute baseline did not reconcile.' }
'Bridge baseline {0:0.00000000}' -f $base
$issued = Get-BenchmarkValue $rate $latestBasic $baselineHorizon $baseGrowth $false $false
$aardvark = Get-BenchmarkValue $rate $aardvarkBaseShares $baselineHorizon $baseGrowth $false $false
$factors = Get-BenchmarkValue $rate $factorsJulyShares $baselineHorizon $baseGrowth $false $false
$sepShares = Get-BenchmarkValue $rate $valueInvestingSeptemberShares $baselineHorizon $baseGrowth $false $false
$sepCost = Get-BenchmarkValue $valueInvestingSeptemberCostOfEquity $valueInvestingSeptemberShares $baselineHorizon $baseGrowth $false $false
$sepEnterprise = Get-BenchmarkValue $rate $valueInvestingSeptemberShares $baselineHorizon $baseGrowth $true $false
$sepWacc = Get-BenchmarkValue $valueInvestingSeptemberWacc $valueInvestingSeptemberShares $baselineHorizon $baseGrowth $true $false
$sepHorizon = Get-BenchmarkValue $valueInvestingSeptemberWacc $valueInvestingSeptemberShares $valueInvestingDetailHorizon $baseGrowth $true $true
'Simply Wall St share basis proxy {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $issued,($issued-$base)
'Aardvark base share basis {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $aardvark,($aardvark-$base)
'FactorsToday July share basis {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $factors,($factors-$base)
'ValueInvesting September share basis {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $sepShares,($sepShares-$base)
'ValueInvesting September equity-only rate diagnostic {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $sepCost,($sepCost-$sepShares)
'ValueInvesting September corporate enterprise basis {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $sepEnterprise,($sepEnterprise-$sepShares)
'ValueInvesting September WACC {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $sepWacc,($sepWacc-$sepEnterprise)
'ValueInvesting September five-year horizon A/B {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $sepHorizon,($sepHorizon-$sepWacc)
$enterprise = Get-BenchmarkValue $rate $baseShares $baselineHorizon $baseGrowth $true $false
$waccValue = Get-BenchmarkValue $valueInvestingDetailWacc $baseShares $baselineHorizon $baseGrowth $true $false
$growthValue = Get-BenchmarkValue $valueInvestingDetailWacc $baseShares $baselineHorizon $valueInvestingDetailGrowth $true $false
$horizonValue = Get-BenchmarkValue $valueInvestingDetailWacc $baseShares $valueInvestingDetailHorizon $valueInvestingDetailGrowth $true $true
'ValueInvesting detail 1 corporate enterprise basis {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $enterprise,($enterprise-$base)
'ValueInvesting detail 2 WACC {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $waccValue,($waccValue-$enterprise)
'ValueInvesting detail 3 perpetual growth {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $growthValue,($growthValue-$waccValue)
'ValueInvesting detail 4 five-year horizon A/B {0:0.00000000}; step {1:+0.00000000;-0.00000000;0}' -f $horizonValue,($horizonValue-$growthValue)

