param([ValidateSet('Screen','Revised','One')][string]$Mode='Screen',[string]$Item,[decimal]$Value)
$ErrorActionPreference='Stop'

$revisedInputs=[ordered]@{DaFee=[decimal]0.90}
$carrierDriverCost=[decimal]1.028
$annualCompensationGrowth=[decimal]0.02
$compensationGrowthYears=11
$paidMilesPerTruck=[decimal[]]@(185000,230000)
$paidFleetMiles=[decimal[]]@(11300000000,3200000000,23111460000)

# Tests specified before follow-up research.
# N1: Raise fee with retained carrier savings or signed higher highway fees.
# Lower it with smaller realized savings, expensive handoffs or committed lower fees.
# For long-run fee growth, look for actual escalators or persistent cost pass-through
# on the high side and competitive renewal concessions or falling prices on the low side.
# N2: Raise cost with component, supplier or field-support expense that persists at scale.
# Lower it with contracted component productivity, kit reuse or support leverage.
# N3: Raise miles with serial output, paid utilization and repeat order conversion.
# Lower them with platform-specific bottlenecks, lower utilization or small firm orders.
# N4: Raise R&D with repeated platform-specific qualification and software work.
# Lower it with measured reuse, shared validation and fixed-cost leverage.

# Endpoints use the evidence available before follow-up research.
$screen = @(
    @('DaFee',.95,.70,1.10,'P10 A USD/mile. Competitive B fee to labor savings ceiling with inflation.'),
    @('DaCost',.445,.34,.62,'P10 A USD/mile. Scale cost floor to persistent hardware/support intensity.'),
    @('DaMiles',11300,6500,16500,'P10 A million miles. Slower share capture to substantial share of Steer acceleration.'),
    @('EarlyDaMiles',2650,1600,4050,'P5 A million miles. Narrow OEM rollout to weigh truck-equivalent ramp.'),
    @('LateDaGrowth',.14,.10,.18,'P11 A paid-mile growth; fade to existing P20 rate. Mature regional rollout to continuing industry adoption.'),
    @('LateDaPrice',.01,0,.02,'A P11-P20 nominal fee growth. Flat competitive renewals to the Fed inflation objective.'),
    @('FirstDaTrucks',260,100,480,'P1 A customer trucks. Small order cohorts to fast customer/OEM activation.'),
    @('FirstDaUse',185000,135000,225000,'P1 A annual paid miles per active truck. Staged operations to weigh full serviceability.'),
    @('FirstTaTrucks',260,140,400,'P1 A TaaS trucks. Delayed deployment to year-end target achieved materially ahead of plan.'),
    @('TaMiles',269,175,350,'P10 C million miles. One thousand equivalents to two thousand in weigh.'),
    @('TaFee',2.29,2,2.55,'P10 C USD/mile. Issuer freight example to full-service conventional cost with inflation.'),
    @('TaCost',1.72,1.60,2.05,'P10 C USD/mile. Dense corridor savings to retained tractor/terminal/support burden.'),
    @('FixedService',.013,.010,.026,'Mature A service overhead/revenue. Dense network to field support rework.'),
    @('Research',.126,.085,.18,'Mature A R&D/revenue. Reusable verification to continuing engineering burden.'),
    @('Sales',.089,.07,.13,'Mature A SG&A/revenue. Issuer framework to broader support.'),
    @('EarlyResearch',830,745,1000,'P1 A R&D USDm. FY25 expense to scaling from Q3 run rate.'),
    @('CorridorEngineering',34,25,65,'P10 C R&D USDm. Small lane-validation team to the P3 post-cut spending level.'),
    @('Capex',140,100,185,'P1 A capex USDm. TTM spend to initial build and issuer 2027 framework.'),
    @('MatureCapex',.020,.010,.042,'A physical capex share. Issuer footprint to Mobileye capital intensity.'),
    @('MatureDa',.018,.012,.040,'A/B mature D&A ratios. Third-party kit financing to owned equipment.'),
    @('EarlyExpansionCapex',.053,.03,.08,'A pre-fade P11-P16 capex/revenue. A P10 asset intensity to larger factory and operating footprint.'),
    @('Nwc',.08,.04,.12,'A ending NWC/revenue. Net invoicing to hardware advances and trade exposure.'),
    @('Growth',.0325,.02,.035,'Terminal g. Inflation-only to inflation and high FHWA road-mile growth.'),
    @('CashUse',166.6667,137,200,'Pre-date cash use USDm. Q3 comparable months to front-loaded Q4 kits.'),
    @('CashFloor',100,50,200,'Operating cash USDm. Limited reserve to about a quarter of cash use.'),
    @('StateTax',.04,.02,.06,'State overlay. Lower-apportionment cases to mixed-state exposure.'),
    @('Nol',.75,.30,1,'Opening usable federal NOL fraction. Ownership limits to full eligibility.'),
    @('FutureLoss',.75,.30,1,'Future loss use. Tax/book and financing constraints to full use.'),
    @('Credit',.25,0,1,'Usable filed credit fraction. Unavailable to full within tax limits.'),
    @('TechnologyRunoff',9,7,9,'Last amortization period. Earlier useful-life revision to filed estimate.'),
    @('CExit',85,40,120,'Cash resize USDm. Staged cuts to accelerated terminations.'),
    @('DBurn',780,650,860,'Distress burn USDm. Early sale to near cash exhaustion.'),
    @('DRecovery',120,45,240,'Gross PP&E/IP/other proceeds USDm. Weak auction to strategic buyer.'),
    @('DClaims',240,175,300,'Gross liabilities/exit costs USDm. Prior claims and leases to longer wind-down.'),
    @('DDate',2,1,3,'Liquidation date. Earlier strategic stop to extended wind-down.')
)

$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$injection = @'
$resizeCost=[decimal]85
$cases[0].LongTaasGrowth=$cases[0].LongPriceGrowth
foreach ($change in $revisions.GetEnumerator()) {
    $key=$change.Key; $v=[decimal]$change.Value
    $a=$cases[0]; $b=$cases[1]; $c=$cases[2]
    switch ($key) {
        'DaFee' {
            $delta=$v-[decimal]0.95; $oldFee=$a.DP[9]
            foreach ($case in @($a,$b)) {
                for ($i=0; $i -lt 10; $i++) { $case.DP[$i] += $delta*[decimal]$i/9 }
            }
            for ($i=0; $i -lt 10; $i++) { $a.LongDirectRatio[$i] *= $oldFee/$a.DP[9] }
        }
        'DaCost' {
            $delta=$v-[decimal]0.445
            foreach ($case in @($a,$b)) {
                for ($i=0; $i -lt 10; $i++) { $case.DC[$i] += $delta*[decimal]$i/9 }
            }
            for ($i=0; $i -lt 10; $i++) { $a.LongDirectRatio[$i] += $delta/$a.DP[9] }
        }
        'DaMiles' {
            $delta=$v/[decimal]11300-1
            foreach ($case in @($a,$b)) {
                for ($i=5; $i -lt 10; $i++) { $case.DM[$i] *= 1+$delta*[decimal]($i-4)/5 }
            }
        }
        'EarlyDaMiles' {
            $delta=$v/[decimal]2650-1
            foreach ($case in @($a,$b)) {
                for ($i=1; $i -lt 8; $i++) {
                    $weight=[decimal](4-[Math]::Abs(4-$i))/4
                    $case.DM[$i] *= 1+$delta*$weight
                }
            }
        }
        'FirstDaTrucks' { $a.P1DTrucks=$v; $b.P1DTrucks=$v*[decimal]140/260 }
        'FirstDaUse' { $a.P1DMiles=$v; $b.P1DMiles=$v*[decimal]165/185 }
        'FirstTaTrucks' {
            $a.P1TTrucks=$v; $b.P1TTrucks=$v*[decimal]230/260; $c.P1TTrucks=$v*[decimal]200/260
        }
        'LateDaGrowth' {
            for ($i=0; $i -lt 10; $i++) {
                $a.LongMilesGrowth[$i] += ($v-[decimal]0.14)*[decimal](9-$i)/9
            }
        }
        'LateDaPrice' {
            $originalGrowth=$a.LongPriceGrowth
            $a.LongPriceGrowth=$v
            $compensation=[decimal]1
            for ($i=0; $i -lt 10; $i++) {
                $compensation*=([decimal]1+$originalGrowth)/([decimal]1+$v)
                $a.LongDirectRatio[$i]*=$compensation
            }
        }
        'TaMiles' {
            foreach ($case in $cases) {
                for ($i=1; $i -lt 10; $i++) { $case.TM[$i] *= 1+($v/269-1)*[decimal]$i/9 }
            }
        }
        'TaFee' {
            foreach ($case in $cases) {
                for ($i=1; $i -lt 10; $i++) { $case.TP[$i] += ($v-[decimal]2.29)*[decimal]$i/9 }
            }
        }
        'TaCost' {
            foreach ($case in $cases) {
                for ($i=1; $i -lt 10; $i++) { $case.TC[$i] += ($v-[decimal]1.72)*[decimal]$i/9 }
            }
        }
        'FixedService' {
            $a.LongServiceRatio=$v
            foreach ($case in $cases) {
                for ($i=3; $i -lt 10; $i++) { $case.Service[$i] *= 1+($v/[decimal]0.013-1)*[decimal]($i-2)/7 }
            }
        }
        'Research' {
            $factor=$v/[decimal]0.126
            foreach ($case in @($a,$b)) {
                for ($i=3; $i -lt 10; $i++) { $case.RD[$i] *= 1+($factor-1)*[decimal]($i-2)/7 }
            }
            $a.LongDRatio=[decimal[]]@($a.LongDRatio | ForEach-Object { $_*$factor })
        }
        'Sales' {
            $factor=$v/[decimal]0.089
            foreach ($case in @($a,$b)) {
                for ($i=3; $i -lt 10; $i++) { $case.SGA[$i] *= 1+($factor-1)*[decimal]($i-2)/7 }
            }
            $a.LongSgaRatio=[decimal[]]@($a.LongSgaRatio | ForEach-Object { $_*$factor })
        }
        'EarlyResearch' {
            foreach ($case in @($a,$b)) {
                $case.P1JanNov[1] += $v-830
                $case.RD[1] += ($v-830)*[decimal]0.66
                $case.RD[2] += ($v-830)*[decimal]0.33
            }
        }
        'CorridorEngineering' {
            for ($i=3; $i -lt 10; $i++) {
                $c.RD[$i] += ($v-[decimal]34)*[decimal]($i-2)/7
            }
        }
        'Capex' {
            foreach ($case in $cases) {
                $case.P1JanNov[4] += $v-140
                $case.Capex[1] += ($v-140)*[decimal]0.67
                $case.Capex[2] += ($v-140)*[decimal]0.33
            }
        }
        'MatureCapex' { $a.StablePhysicalCapexRatio=$v; $a.LongCapexRatio += $v-[decimal]0.02 }
        'MatureDa' { $a.LongDARatio=$v; $b.DA[9] *= $v/[decimal]0.018 }
        'EarlyExpansionCapex' { $a.LongCapexRatio=$v }
        'Nwc' { foreach ($case in $cases) { $case.WcRatio *= $v/[decimal]0.08 } }
        'Growth' { $growth=$v }
        'CashUse' { $preDateQuarterShare=$v/$q4CashUseGuide }
        'CashFloor' { $minimumCash=$v }
        'StateTax' { $stateRate=$v }
        'Nol' { $usableFederalNolShare=$v }
        'FutureLoss' { $futureTaxLossShare=$v }
        'Credit' { $usableFederalCreditShare=$v }
        'TechnologyRunoff' { $technologyEndPeriod=[int]$v }
        'CExit' { $resizeCost=$v }
        'DBurn' { $distressBurnAfterValuation=$v }
        'DRecovery' {
            $distressPpeRecovery *= $v/120
            $distressIpRecovery *= $v/120
            $distressOtherRecovery *= $v/120
        }
        'DClaims' { $distressLeaseAndSupplierClaims *= $v/240; $distressExitCosts *= $v/240 }
        'DDate' { $recoveryPeriod=[int]$v }
        default { throw "Unknown assumption $key" }
    }
}
'@
$source=$source.Replace('$exitCost=[decimal]85','$exitCost=$resizeCost')
$source=$source.Replace('$previous.TaasFee * ([decimal]1 + $case.LongPriceGrowth)',
    '$previous.TaasFee * ([decimal]1 + $case.LongTaasGrowth)')
$source=$source.Replace('$previous.TaasCost * ([decimal]1 + $case.LongPriceGrowth)',
    '$previous.TaasCost * ([decimal]1 + $case.LongTaasGrowth)')
$source=$source.Replace('if ([decimal]121', ($injection+[char]10+'if ([decimal]121'))
$model=[scriptblock]::Create($source)

function Get-Value($changes) {
    $revisions=$changes
    $output = @(& $model)
    $line = $output | Where-Object { $_ -is [string] -and $_ -like 'Probability-weighted value per share:*' }
    if ($line.Count -ne 1) { throw 'Missing weighted result.' }
    [decimal]($line.Split(':')[1].Trim())
}

if ($Mode -eq 'Screen') {
    if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) {
        throw 'Known two-period discount check failed.'
    }
    $base=Get-Value @{}
    if ([Math]::Abs($base-[decimal]'1.7570292102863358743669416071') -gt [decimal]0.0000001) {
        throw "Baseline mismatch: $base"
    }
    $results=foreach ($row in $screen) {
        $low=Get-Value @{$row[0]=[decimal]$row[2]}
        $high=Get-Value @{$row[0]=[decimal]$row[3]}
        [pscustomobject]@{Assumption=$row[0]; Base=$row[1]; Low=$row[2]; High=$row[3];
            LowWeighted=[Math]::Round($low,5); HighWeighted=[Math]::Round($high,5);
            Spread=[Math]::Round([Math]::Abs($high-$low),5); Anchor=$row[4]}
    }
    $projectedCompensation=$carrierDriverCost
    for ($year=0; $year -lt $compensationGrowthYears; $year++) {
        $projectedCompensation *= ([decimal]1+$annualCompensationGrowth)
    }
    "Base weighted value $base"
    "Illustrative 2036 driver compensation per legacy mile: $projectedCompensation"
    "Original and revised A fee as fractions of illustrative compensation: $([decimal]0.95/$projectedCompensation), $($revisedInputs.DaFee/$projectedCompensation)"
    foreach ($fleetMiles in $paidFleetMiles) {
        "Truck equivalents for $fleetMiles paid miles: $($fleetMiles/$paidMilesPerTruck[1]) to $($fleetMiles/$paidMilesPerTruck[0])"
    }
    $results | Sort-Object Spread -Descending | Format-Table -AutoSize
} else {
    $revisions=$revisedInputs
    if ($Mode -eq 'One') { $revisions=[ordered]@{$Item=$Value} }
    & $model
}

