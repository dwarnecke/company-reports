param(
    [hashtable]$Overrides,
    [switch]$Markdown,
    [switch]$ResultObjects
)
$ErrorActionPreference = 'Stop'

# Use -Overrides @{} to reproduce the Model stage. Percentage-point
# overrides are expressed as numbers like 1.25.
$adopted = @{
    SellingCostRetention = [decimal]'0.75' # N2: A and D
    NetworkRefresh = [decimal]1           # N4: A, B and D
}
if (-not $PSBoundParameters.ContainsKey('Overrides')) { $Overrides = $adopted }

$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$model = [IO.File]::ReadAllText($modelPath)
$anchor = 'function Sum-Decimal([decimal[]]$Values) {'
if ([regex]::Matches($model, [regex]::Escape($anchor)).Count -ne 1) {
    throw 'Model input boundary changed. Review these overrides before running.'
}

$overrideInputs = {
    $restructureProbability = [decimal]'0.01'
    $foregoneExcess = [decimal]0
    $periodOneRefinanceFraction = [decimal]0
    $marginColumns = @{
        NetworkGross=1; CortexGross=2; IdiraGross=3; CorporateGross=4; ComputeGross=5
        SalesEfficiency=6; RDIntensity=7; AdminIntensity=8; EquityPay=9
        CoreCapex=10; CoreDepreciation=11; WorkingCapital=12; RoutineGrowthSpend=13
    }
    $growthColumns = @{ NetworkGrowth=0; CortexGrowth=1; IdiraGrowth=2; OtherGrowth=3 }
    foreach ($name in $Overrides.Keys) {
        $amount = [decimal]$Overrides[$name]
        if ($marginColumns.ContainsKey($name)) {
            foreach ($path in $paths) {
                foreach ($knot in $path.Knots) {
                    $weight = switch ([int]$knot[0]) {
                        1 { [decimal]0 }
                        5 { [decimal]'0.55' }
                        10 { if ($path.Years -eq 20) { [decimal]'0.80' } else { [decimal]1 } }
                        20 { [decimal]1 }
                    }
                    $knot[$marginColumns[$name]] += $amount * $weight
                }
            }
            continue
        }
        if ($growthColumns.ContainsKey($name)) {
            foreach ($path in $paths) {
                $row = $path.RevenueGrowth[$growthColumns[$name]]
                for ($i=0; $i -lt $row.Count; $i++) {
                    $floor = if ($path.Years -eq 20) { [decimal]'0.65' } else { [decimal]'0.35' }
                    $weight = 1 - (1 - $floor) * [decimal]$i / [decimal]($row.Count - 1)
                    $row[$i] += $amount * $weight
                }
            }
            continue
        }
        switch ($name) {
            TerminalGrowth { $terminalGrowth = $amount }
            MoatReturn {
                $deltas = if ($amount -lt 0) { @(3.5,2.0,2.5) } else { @(3.0,3.0,3.0) }
                $paths[0].R += $amount * [decimal]$deltas[0] / 100
                $paths[1].R += $amount * [decimal]$deltas[1] / 100
                $paths[3].R += $amount * [decimal]$deltas[2] / 100
            }
            NormalTax { $taxRate = $amount }
            TaxAssetUsage { for ($i=0; $i -lt $taxAssetUse.Count; $i++) { $taxAssetUse[$i] *= $amount } }
            P1CoreRevenue {
                foreach ($path in $paths) {
                    for ($i=0; $i -lt $path.FY27.Count; $i++) { $path.FY27[$i] *= $amount }
                }
            }
            P1Gross {
                foreach ($path in $paths) {
                    for ($i=1; $i -le 4; $i++) { $path.Knots[0][$i] += $amount }
                }
            }
            P1CoreExpense { foreach ($path in $paths) { $path.Knots[0][6] += $amount } }
            SellingCostRetention {
                foreach ($path in $paths[0,3]) {
                    $path.Knots[1][6] += $amount * [decimal]'0.55'
                    $path.Knots[2][6] += $amount * [decimal]'0.80'
                    $path.Knots[3][6] += $amount
                }
            }
            NetworkRefresh {
                foreach ($path in $paths[0,1,3]) {
                    $path.RevenueGrowth[0][0] += $amount
                    $path.RevenueGrowth[0][1] += $amount / 2
                }
            }
            ConsolidationOdds { $paths[1].P -= $amount - $paths[0].P; $paths[0].P=$amount }
            MigrationOdds { $paths[1].P -= $amount - $paths[2].P; $paths[2].P=$amount }
            ComputeOdds { $paths[1].P -= $amount - $paths[3].P; $paths[3].P=$amount }
            RestructureOdds { $paths[2].P -= $amount - $restructureProbability; $restructureProbability=$amount }
            ComputeDVolume {
                for ($i=1; $i -lt $paths[3].Compute.Count; $i++) {
                    $paths[3].Compute[$i] *= 1 + ($amount - 1) * [decimal]$i / 9
                }
            }
            ComputeCoreVolume {
                foreach ($path in $paths[0..2]) {
                    for ($i=1; $i -lt $path.Compute.Count; $i++) { $path.Compute[$i] *= $amount }
                }
            }
            ComputeCapital {
                $paths[3].ComputeCapex1 *= $amount
                for ($i=1; $i -lt $computeCapexRates.Count; $i++) { $computeCapexRates[$i] *= $amount }
            }
            ComputeAssetLife {
                $computeDepOpeningRate = [decimal]1 / $amount
                $computeDepCurrentRate = $computeDepOpeningRate / 2
            }
            ComputeWorkingCapital { $computeWC = $amount }
            MigrationPrepayments { for ($i=1; $i -lt $leakageC.Count; $i++) { $leakageC[$i] *= $amount } }
            CashFloor { $minimumCash = $amount }
            UnavailableCash { $foregoneExcess = $amount }
            NovemberCash { $cashAndInvestments += $amount; $openingBookEquity += $amount }
            IncrementalCash { $cashRatio = $amount }
            RefinanceYield { foreach ($path in $paths) { $path.Rate += $amount } }
            RefinanceTiming { $periodOneRefinanceFraction = $amount }
            AppliedCost { $appliedCost = $amount }
            PurchaseAllocation { $appliedIntangible = $amount }
            PurchaseAssetLife { $appliedLife = [int]$amount }
            IntegrationSpend { for ($i=0; $i -lt $dealOpCosts.Count; $i++) { $dealOpCosts[$i] *= $amount } }
            SettlementTiming {
                $claimsPay = [decimal[]]::new([int]$amount)
                $claimsPay[-1] = $openingClaims
            }
            TerminalTransition { $lastFadeYears = [int]$amount }
            EstateCash { $recoveryAssets[0] = $amount }
            EstateAssetSale { $recoveryAssets[4] = $amount }
            EstateCustomerClaims { $recoveryClaims[4] = $amount }
            EstateCloudClaims { $recoveryClaims[2] = $amount }
            default { throw "Unknown input: $name" }
        }
    }
    $excessAssets = $cashAndInvestments - $minimumCash + $capHedge
    $filedCapital = $openingBookEquity + $openingDebt - $excessAssets
    $leverage = $openingDebt / $filedCapital
}

$model = $model.Replace($anchor, ('. $overrideInputs' + [Environment]::NewLine + $anchor))
$model = $model.Replace('$pv+$pvTerminal+$excessAssets', '$pv+$pvTerminal+$excessAssets-$foregoneExcess')
$model = $model.Replace('if ($period -eq 1) { [decimal]0 } else { $debt*$Path.Rate }', 'if ($period -eq 1) { $debt*$Path.Rate*$periodOneRefinanceFraction } else { $debt*$Path.Rate }')
$model = $model.Replace(')*[decimal]''0.01''', ')*$restructureProbability')
$model = $model.Replace('$probability=[decimal]''0.01''', '$probability=$restructureProbability')

if ($ResultObjects) {
    $rowOutput = @'
    [pscustomobject]@{
        Id=$path.Id; Name=$path.Name; Probability=$path.P
        Result=$base; Down=$down.Value; Up=$up.Value
        NoBorrow=$noDebt.Value; Frozen=$frozen.Value; PreFade=$path.PreFade
    }
    continue
'@
    $model = $model.Replace('    if (!$Markdown) { continue }', $rowOutput)
    $model += @'

[pscustomobject]@{
    Id='E'; Name='Financial restructuring'; Probability=$restructureProbability
    Result=[pscustomobject]@{ Value=(Nonnegative $recoveryUnfloored); Unfloored=$recoveryUnfloored }
}
[pscustomobject]@{ Id='Weighted'; Value=$weighted }
'@
}

& ([scriptblock]::Create($model)) -Markdown:$Markdown
