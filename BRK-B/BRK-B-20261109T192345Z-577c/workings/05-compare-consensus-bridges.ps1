# Berkshire Hathaway (BRK.B) compare-stage calculations.
# Currency inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import the corrected refute-stage model and its disclosed driver inputs.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function CDec([string]$Value) { return [decimal]$Value }
Set-Alias -Name CD -Value CDec -Option AllScope -Force

# Exact-decimal sanity test required by the analytical policy.
[decimal]$compareSanity = (CD '100') * ((CD '1') + (CD '0.10'))
if ($compareSanity -ne (CD '110')) { throw "Decimal sanity check failed: $compareSanity" }

# Consensus annual inputs. These are outside estimates, not model inputs.
# MarketScreener displays an aggregator consensus series; the page does not
# identify which of its listed data providers supplied this particular table.
# Simply Wall St mirrors an S&P Global Market Intelligence series updated 2026-11-03.
$consensusAnnual = @(
    [pscustomobject]@{Series='MarketScreener aggregator';Year=2026;Revenue=CD '403513';NetIncome=CD '55243'},
    [pscustomobject]@{Series='MarketScreener aggregator';Year=2027;Revenue=CD '409888';NetIncome=CD '47746'},
    [pscustomobject]@{Series='MarketScreener aggregator';Year=2028;Revenue=CD '421634';NetIncome=CD '48050'},
    [pscustomobject]@{Series='S&P GMI mirror (Simply Wall St)';Year=2026;Revenue=CD '390271';NetIncome=CD '50096'},
    [pscustomobject]@{Series='S&P GMI mirror (Simply Wall St)';Year=2027;Revenue=CD '415344';NetIncome=CD '46262'},
    [pscustomobject]@{Series='S&P GMI mirror (Simply Wall St)';Year=2028;Revenue=CD '436931';NetIncome=CD '44782'}
)

function Get-AnnualRow([string]$Series, [int]$Year) {
    return $consensusAnnual | Where-Object { $_.Series -eq $Series -and $_.Year -eq $Year }
}

function Get-RebasedConsensus([string]$Series, [int]$Period) {
    if ($Period -eq 1) {
        $a = Get-AnnualRow $Series 2026
        $b = Get-AnnualRow $Series 2027
        [decimal]$aWeight = (CD '53') / (CD '365')
        [decimal]$bWeight = (CD '312') / (CD '365')
    } elseif ($Period -eq 2) {
        $a = Get-AnnualRow $Series 2027
        $b = Get-AnnualRow $Series 2028
        [decimal]$aWeight = (CD '53') / (CD '365')
        # P2 spans leap day 2028 and therefore contains 313 days of FY2028.
        [decimal]$bWeight = (CD '313') / (CD '366')
    } else {
        throw "Only P1 and P2 are supported."
    }
    [decimal]$revenue = ([decimal]$a.Revenue * $aWeight) + ([decimal]$b.Revenue * $bWeight)
    [decimal]$netIncome = ([decimal]$a.NetIncome * $aWeight) + ([decimal]$b.NetIncome * $bWeight)
    return [pscustomobject]@{Period="P$Period";Series=$Series;Revenue=$revenue;NetIncome=$netIncome;EPS=($netIncome/$shares)}
}

$consensusRows = @()
foreach ($series in ($consensusAnnual.Series | Select-Object -Unique)) {
    $consensusRows += Get-RebasedConsensus $series 1
    $consensusRows += Get-RebasedConsensus $series 2
}

# Corrected model comparison: probability-weighted schedules and O8, the
# highest-probability representative path. O0 remains in the weighted schedule.
$modelRows = @()
for ($period = 1; $period -le 2; $period++) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    foreach ($item in $corrected.Items) {
        $row = $item.Result.Rows[$period - 1]
        $weightedRevenue += [decimal]$item.Probability * [decimal]$row.Revenue
        $weightedNetIncome += [decimal]$item.Probability * [decimal]$row.NetIncome
    }
    $modelRows += [pscustomobject]@{Period="P$period";Series='Probability-weighted model';Revenue=$weightedRevenue;NetIncome=$weightedNetIncome;EPS=($weightedNetIncome/$shares)}
    $o8 = $corrected.Items | Where-Object ID -eq 'O8'
    $o8Row = $o8.Result.Rows[$period - 1]
    $modelRows += [pscustomobject]@{Period="P$period";Series='O8 Decentralized continuity';Revenue=[decimal]$o8Row.Revenue;NetIncome=[decimal]$o8Row.NetIncome;EPS=([decimal]$o8Row.NetIncome/$shares)}
}

# Net-income gap decomposition versus O8. The quantifiable basis item is the
# after-tax income on excess liquid assets that the DCF removes to avoid counting
# both the asset and its income. Future equity-security gains are not forecastable.
[decimal]$annualExcessAssetIncome = $excessAfterTaxIncome
$gapRows = @()
foreach ($consensusRow in $consensusRows) {
    [int]$period = [int]$consensusRow.Period.Substring(1)
    $o8 = $modelRows | Where-Object { $_.Period -eq $consensusRow.Period -and $_.Series -eq 'O8 Decentralized continuity' }
    $o8Result = ($corrected.Items | Where-Object ID -eq 'O8').Result.Rows[$period - 1]
    [decimal]$o8NetMargin = [decimal]$o8Result.NetIncome / [decimal]$o8Result.Revenue
    [decimal]$gap = [decimal]$consensusRow.NetIncome - [decimal]$o8.NetIncome
    [decimal]$basis = if ($period -eq 1) {
        $annualExcessAssetIncome * ((CD '53')/(CD '365') + (CD '312')/(CD '365'))
    } else {
        $annualExcessAssetIncome * ((CD '53')/(CD '365') + (CD '313')/(CD '366'))
    }
    [decimal]$scale = ([decimal]$consensusRow.Revenue - [decimal]$o8.Revenue) * $o8NetMargin
    [decimal]$marginResidual = $gap - $basis - $scale
    [decimal]$decompositionError = ($basis + $scale + $marginResidual) - $gap
    if ($decompositionError -lt 0) { $decompositionError = -$decompositionError }
    if ($decompositionError -gt (CD '0.000001')) { throw "Gap decomposition failed for $($consensusRow.Series) $($consensusRow.Period)." }
    $gapRows += [pscustomobject]@{Period=$consensusRow.Period;Series=$consensusRow.Series;Gap=$gap;Basis=$basis;Scale=$scale;MarginResidual=$marginResidual;O8NetMargin=$o8NetMargin}
}

# Morningstar explicitly uses a 9% cost of equity. Recompute the corrected model
# at that rate only; this is a diagnostic and is not applied.
$morningstarRateSet = Invoke-Set (CD '0.09') $true $true $true $false
$morningstarRateEffects = foreach ($item in $corrected.Items) {
    $outside = $morningstarRateSet.Items | Where-Object ID -eq $item.ID
    [pscustomobject]@{ID=$item.ID;Effect=([decimal]$outside.PerShare-[decimal]$item.PerShare)}
}
[decimal]$morningstarWeightedRateEffect = [decimal]$morningstarRateSet.Weighted - [decimal]$corrected.Weighted

# PSG's base case uses 3% perpetual growth for non-listed operations. Hold all
# explicit corrected schedules and terminal operating ratios fixed, changing only
# terminal growth and the reinvestment required by that growth.
function Get-ThreePercentTerminalValue($Outcome, $CorrectedItem) {
    if ($Outcome.ID -eq 'O0') { return (CD '0') }
    $last = $CorrectedItem.Result.Rows[-1]
    [decimal]$g = CD '0.03'
    [decimal]$terminalRevenue = [decimal]$last.Revenue * (1 + $g)
    [decimal]$terminalEBIT = $terminalRevenue * [decimal]$Outcome.Margin[9] + $bhfcInterestAddback
    [decimal]$terminalMarginCeiling = Get-RefuteMargin $Outcome 9 $true
    if (($terminalEBIT / $terminalRevenue) -gt $terminalMarginCeiling) { $terminalEBIT = $terminalRevenue * $terminalMarginCeiling }
    [decimal]$terminalInterest = [decimal]$last.Debt * [decimal]$correctedInterestRates[9]
    [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$Outcome.Tax[9] } else { CD '0' }
    [decimal]$terminalNI = $terminalPretax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * [decimal]$Outcome.DA[9]
    [decimal]$terminalCapex = $terminalRevenue * [decimal]$Outcome.Capex[9]
    [decimal]$terminalWC = ($terminalRevenue - [decimal]$last.Revenue) * $workingCapitalPerRevenueGrowth
    [decimal]$terminalOther = ($terminalRevenue - [decimal]$last.Revenue) * $correctedAssetReinvestmentPerRevenueGrowth
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalBorrowing = $correctedL * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($correctedR - $g)
    [decimal]$equityValue = [decimal]$CorrectedItem.Result.PVExplicit + ($terminalValue / (RDiscount $correctedR 10)) + $excessAssets
    if ($equityValue -lt 0) { $equityValue = 0 }
    return $equityValue / $shares
}

$psgGrowthEffects = @()
[decimal]$psgGrowthWeightedValue = 0
foreach ($outcome in $outcomes) {
    $item = $corrected.Items | Where-Object ID -eq $outcome.ID
    [decimal]$outsideValue = Get-ThreePercentTerminalValue $outcome $item
    $psgGrowthWeightedValue += [decimal]$outcome.Probability * $outsideValue
    $psgGrowthEffects += [pscustomobject]@{ID=$outcome.ID;Effect=($outsideValue-[decimal]$item.PerShare);DiagnosticValue=$outsideValue}
}
[decimal]$psgGrowthWeightedEffect = $psgGrowthWeightedValue - [decimal]$corrected.Weighted
[decimal]$morningstarFairValue = CD '510'
[decimal]$psgFairValue = CD '510'
[decimal]$morningstarFullGap = $morningstarFairValue - [decimal]$corrected.Weighted
[decimal]$morningstarUnrecomputedResidual = $morningstarFairValue - [decimal]$morningstarRateSet.Weighted
[decimal]$psgFullGap = $psgFairValue - [decimal]$corrected.Weighted
[decimal]$psgUnrecomputedResidual = $psgFairValue - $psgGrowthWeightedValue

Write-Output ("Sanity: 100*(1+10%)={0:N2}" -f $compareSanity)
Write-Output "`nAnnual outside consensus inputs"
$consensusAnnual | Format-Table -AutoSize
Write-Output "`nRebased consensus and model comparison"
($consensusRows + $modelRows | Sort-Object Period,Series) | Format-Table -AutoSize
Write-Output "`nConsensus net-income gaps versus O8"
$gapRows | Format-Table -AutoSize
Write-Output ("`nMorningstar 9% rate diagnostic: corrected={0:N8}; diagnostic={1:N8}; effect={2:N8}" -f $corrected.Weighted,$morningstarRateSet.Weighted,$morningstarWeightedRateEffect)
$morningstarRateEffects | Format-Table -AutoSize
Write-Output ("Morningstar stated FV gap={0:N8}; residual after rate convention={1:N8}" -f $morningstarFullGap,$morningstarUnrecomputedResidual)
Write-Output ("PSG 3% terminal-growth diagnostic: corrected={0:N8}; diagnostic={1:N8}; effect={2:N8}" -f $corrected.Weighted,$psgGrowthWeightedValue,$psgGrowthWeightedEffect)
$psgGrowthEffects | Format-Table -AutoSize
Write-Output ("PSG stated FV gap={0:N8}; residual after 3% growth convention={1:N8}" -f $psgFullGap,$psgUnrecomputedResidual)
