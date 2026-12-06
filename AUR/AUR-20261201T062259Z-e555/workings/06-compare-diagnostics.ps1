param([ValidateSet('All','Consensus','Bridge','Basis')][string]$Mode='All')
$ErrorActionPreference = 'Stop'

# MarketScreener, November 25, 2026 snapshot, annual "Projected P&L".
# Revenue, EBIT and net income are USD millions. Vendor EPS is USD per share.
$calendar = @(
    [pscustomobject]@{Year=2026; Revenue=9.115d; Ebit=-1004d; NetIncome=-976.9d; VendorEps=-.4883d}
    [pscustomobject]@{Year=2027; Revenue=150d; Ebit=-1024d; NetIncome=-1018d; VendorEps=-.4825d}
    [pscustomobject]@{Year=2028; Revenue=803.5d; Ebit=-771.1d; NetIncome=-772.9d; VendorEps=-.3482d}
)
$previousCalendarWeight = 1d/12
$nextCalendarWeight = 1d-$previousCalendarWeight
$shareCount = 2206.447857d
$runRate = .0955d
$runExcess = 754d
$runDebt = 0d
$distressPeriod = 2
$terminalTax = .2416d
$verifiedRunValue = 1.0948910889670771892331036329d

# Outside method inputs for diagnostic use only.
$morningstarTranscribedWacc = .125d
$ccHorizon = 9
$ccRate = .145d
$ccGrowth = .025d
$ccShares = 3370d
$ccBullRate = .125d
$ccBullGrowth = .03d
$ccBearRate = .175d
$ccBearYear = 1
$runWorkoutIpSale = 60d
$narrativeDiscount = .086d
$issuerAdjustedGross = .60d
$issuerAdjustedSga = .07d
$issuerSalesPerAdjustedRd = 7d

function Get-DiscountFactor([decimal]$rate,[int]$period) {
    $denominator = 1d
    for ($i=1; $i -le $period; $i++) { $denominator *= 1+$rate }
    1d/$denominator
}

function Get-Rebased([decimal]$older,[decimal]$newer) {
    $older*$previousCalendarWeight+$newer*$nextCalendarWeight
}

if ([math]::Abs((Get-DiscountFactor .1d 2)*121d-100d) -gt .00000001d -or
    (Get-Rebased 0d 12d) -ne 11d) { throw 'Diagnostic arithmetic self-test failed.' }

$sourceModel = Join-Path $PSScriptRoot '05-refute-rebuild.ps1'
$run = @(& $sourceModel -Mode Corrected)
$going = @($run | Where-Object { $_.ID -in 'A','B','C' })
$workout = $run | Where-Object ID -eq 'D'
$bestOdds = $going | Sort-Object Probability -Descending | Select-Object -First 1
$ongoingProbability = 0d
foreach ($case in $going) { $ongoingProbability += $case.Probability }
if ($ongoingProbability+$workout.Probability -ne 1d -or
    [math]::Abs($run[-1].Value-$verifiedRunValue) -gt .00000001d) {
    throw 'Stage 05 weights or base value failed to reconcile.'
}

function Write-Consensus {
    foreach ($year in $calendar) {
        [pscustomobject]@{
            Period=$year.Year; Series='Original consensus'; Revenue=$year.Revenue
            Ebit=$year.Ebit; NetIncome=$year.NetIncome; VendorEps=$year.VendorEps
            ImpliedVendorShares=$year.NetIncome/$year.VendorEps
        }
    }
    foreach ($p in 1,2) {
        $priorYear = $calendar[$p-1]
        $nextYear = $calendar[$p]
        $revenue = Get-Rebased $priorYear.Revenue $nextYear.Revenue
        $net = Get-Rebased $priorYear.NetIncome $nextYear.NetIncome
        $ebit = Get-Rebased $priorYear.Ebit $nextYear.Ebit
        $caseYear = $bestOdds.Rows[$p-1]
        $weightedSales = 0d
        $weightedNet = 0d
        foreach ($case in $going) {
            $weightedSales += $case.Probability*$case.Rows[$p-1].Sales
            $weightedNet += $case.Probability*$case.Rows[$p-1].NI
        }
        [pscustomobject]@{
            Period=$p; Series='Consensus on run dates and share count'; Revenue=$revenue
            Ebit=$ebit; NetIncome=$net; Eps=$net/$shareCount
        }
        [pscustomobject]@{
            Period=$p; Series="Most likely outcome $($bestOdds.ID)"; Revenue=$caseYear.Sales
            Ebit=$caseYear.Ebit; NetIncome=$caseYear.NI; Eps=$caseYear.NI/$shareCount
        }
        [pscustomobject]@{
            Period=$p; Series='Probability-weighted conditional on A-C'
            Revenue=$weightedSales/$ongoingProbability; NetIncome=$weightedNet/$ongoingProbability
            Eps=$weightedNet/$ongoingProbability/$shareCount
        }
        [pscustomobject]@{
            Period=$p; Series='Unconditional contribution of A-C to total'
            Revenue=$weightedSales; NetIncome=$weightedNet; Eps=$weightedNet/$shareCount
        }
        $gap = $net-$caseYear.NI
        $basis = ($net-$ebit)-($caseYear.NI-$caseYear.Ebit)
        $scale = ($revenue-$caseYear.Sales)*($caseYear.NI/$caseYear.Sales)
        $margin = $gap-$basis-$scale
        if ([math]::Abs($basis+$scale+$margin-$gap) -gt .00000001d) { throw 'Gap does not reconcile.' }
        [pscustomobject]@{
            Period=$p; Series='Gap, consensus less most likely'; Gap=$gap; BasisProxy=$basis
            Scale=$scale; MarginResidual=$margin; CaseNetMargin=$caseYear.NI/$caseYear.Sales
        }
    }
}

function Get-BridgeValue($convention) {
    $value = 0d
    foreach ($case in $going) {
        $p = [int]$convention.Horizon
        $operatingPv = 0d
        for ($i=0; $i -lt $p; $i++) {
            $operatingPv += $case.Rows[$i].CF*(Get-DiscountFactor $convention.Rate ($i+1))
        }
        $ending = $case.Rows[$p-1]
        $g = $case.Sales11/$case.P10-1
        if ($null -ne $convention.Growth) { $g = $convention.Growth }
        $return = $case.R
        if ($convention.LinkReturnToRate) { $return = $convention.Rate }
        if ($convention.Rate -le $g -or $return -le 0) { throw 'Invalid bridge perpetuity.' }

        # Known acquired-IP runoff ends in P9. Use recurring earnings when
        # P9 is chosen as the last explicit period. P10 has no legacy charge.
        $terminalNopat = ($ending.Ebit+$ending.LegacyAmort)*(1+$g)*(1-$terminalTax)
        $terminalCash = $terminalNopat*(1-$g/$return)
        $terminalPv = $terminalCash/($convention.Rate-$g)*(Get-DiscountFactor $convention.Rate $p)
        $equity = $operatingPv+$terminalPv+$runExcess-$runDebt
        $value += $case.Probability*[math]::Max(0d,$equity/$convention.Shares)
    }
    $distressRate = $convention.Rate
    if ($null -ne $convention.WorkoutRate) { $distressRate = $convention.WorkoutRate }
    $payout = ($workout.Proceeds-$workout.Claims+$convention.WorkoutIpAdjustment)*
        (Get-DiscountFactor $distressRate $convention.WorkoutPeriod)
    $value+$workout.Probability*[math]::Max(0d,$payout/$convention.Shares)
}

function Write-Bridge {
    $base = @{
        Horizon=10; Rate=$runRate; Growth=$null; Shares=$shareCount; LinkReturnToRate=$false
        WorkoutIpAdjustment=0d; WorkoutRate=$null; WorkoutPeriod=$distressPeriod
    }
    $reference = Get-BridgeValue $base
    if ([math]::Abs($reference-$verifiedRunValue) -gt .00000001d) { throw 'Bridge failed to reproduce the stage valuation.' }
    $steps = @(
        @{Method='Morningstar'; Label='FCFF on zero-funded-debt path'; Key=$null; New=$null}
        @{Method='Morningstar'; Label='12.5% WACC mirror-only numerical stress'; Key='Rate'; New=$morningstarTranscribedWacc}
        @{Method='Morningstar'; Label='Return on new capital equals WACC'; Key='LinkReturnToRate'; New=$true}
        @{Method='Capital & Conviction base'; Label='FCFF on zero-funded-debt path'; Key=$null; New=$null}
        @{Method='Capital & Conviction base'; Label='Nine explicit periods'; Key='Horizon'; New=$ccHorizon}
        @{Method='Capital & Conviction base'; Label='14.5% discount rate only'; Key='Rate'; New=$ccRate}
        @{Method='Capital & Conviction base'; Label='2.5% terminal growth'; Key='Growth'; New=$ccGrowth}
        @{Method='Capital & Conviction base'; Label='Mechanical 3,370m share denominator'; Key='Shares'; New=$ccShares}
        @{Method='Capital & Conviction bull'; Label='FCFF on zero-funded-debt path'; Key=$null; New=$null}
        @{Method='Capital & Conviction bull'; Label='Nine explicit periods'; Key='Horizon'; New=$ccHorizon}
        @{Method='Capital & Conviction bull'; Label='12.5% discount rate only'; Key='Rate'; New=$ccBullRate}
        @{Method='Capital & Conviction bull'; Label='3.0% terminal growth'; Key='Growth'; New=$ccBullGrowth}
        @{Method='Capital & Conviction bear'; Label='D recovery at end of P1'; Key='WorkoutPeriod'; New=$ccBearYear}
        @{Method='Capital & Conviction bear'; Label='17.5% discount rate only for D'; Key='WorkoutRate'; New=$ccBearRate}
        @{Method='Capital & Conviction bear'; Label='Remove IP and business sale proceeds in D'; Key='WorkoutIpAdjustment'; New=(-$runWorkoutIpSale)}
        @{Method='Simply Wall St Narrative'; Label='8.6% discount rate only'; Key='Rate'; New=$narrativeDiscount}
    )
    $previousMethod = $null
    foreach ($step in $steps) {
        if ($step.Method -ne $previousMethod) {
            $current = $base.Clone()
            $before = $reference
            $previousMethod = $step.Method
        }
        if ($null -ne $step.Key) { $current[$step.Key] = $step.New }
        $after = Get-BridgeValue $current
        [pscustomobject]@{Method=$step.Method; Convention=$step.Label; Before=$before; After=$after; Effect=$after-$before}
        $before = $after
    }
}

function Write-ComparisonBasis {
    $a = $going | Where-Object ID -eq 'A'
    $row = $a.Rows[-1]
    $guideAdjustedEbitMargin = $issuerAdjustedGross-$issuerAdjustedSga-1d/$issuerSalesPerAdjustedRd
    [pscustomobject]@{
        P10Revenue=$row.Sales; P10Ebit=$row.Ebit; P10Sbc=$row.Sbc; P10EbitMargin=$row.Margin
        P10SbcShare=$row.Sbc/$row.Sales; P10ExSbcEbitMargin=($row.Ebit+$row.Sbc)/$row.Sales
        IssuerImpliedAdjustedEbitMargin=$guideAdjustedEbitMargin
        IssuerMarginAtModelSbcShare=$guideAdjustedEbitMargin-$row.Sbc/$row.Sales
    }
    foreach ($case in $going) {
        $twoPeriodOwnerDeficit = -($case.Rows[0].CF+$case.Rows[1].CF)
        $twoPeriodSbc = $case.Rows[0].Sbc+$case.Rows[1].Sbc
        [pscustomobject]@{
            ID=$case.ID; TwoPeriodOwnerDeficit=$twoPeriodOwnerDeficit; TwoPeriodSbc=$twoPeriodSbc
            TwoPeriodCashProxy=$twoPeriodOwnerDeficit-$twoPeriodSbc
            TwoPeriodCashProxyAboveExcess=$twoPeriodOwnerDeficit-$twoPeriodSbc-$runExcess
        }
    }
}

if ($Mode -in 'All','Consensus') { Write-Consensus }
if ($Mode -in 'All','Bridge') { Write-Bridge }
if ($Mode -in 'All','Basis') { Write-ComparisonBasis }

