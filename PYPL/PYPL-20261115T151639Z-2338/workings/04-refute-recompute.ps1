$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation of PayPal's model. Dollar amounts are
# USD millions, shares are millions, and rates are decimals. The forecast
# inputs below are transcribed from the Model-stage assumption register rather
# than read from the Model-stage schedule or script.

function D([string]$Value) { [decimal]$Value }
function A([string]$Values) { @($Values.Split(',') | ForEach-Object { D $_ }) }
function R2([decimal]$Value) { [math]::Round($Value, 2) }
function Pct([decimal]$Value) { [math]::Round((D '100') * $Value, 3) }

# Required decimal arithmetic check.
$knownAdd = (D '2') + (D '3')
$knownDivide = (D '12') / (D '4')
if ($knownAdd -ne (D '5') -or $knownDivide -ne (D '3')) {
    throw 'Decimal arithmetic sanity check failed.'
}

# Independently entered constants.
$treasury10Y = D '0.0515'
$impliedErp = D '0.0441'
$r = $treasury10Y + $impliedErp
$shares = D '839.658298'
$excessAssets = D '8815'
$baseRevenue = D '34295'
$baseTpv = D '1912677'
$taxRate = D '0.20'
$openingDebt = (D '13472') - (D '1250')
$openingOperatingEquity = (D '19483') - $excessAssets
$openingInvestedCapital = $openingDebt + $openingOperatingEquity
$L = $openingDebt / $openingInvestedCapital
$minimumOperatingLiquidity = D '5000'
$operatingCashYield = D '0.035'
$fixedOperatingInterestIncome = $minimumOperatingLiquidity * $operatingCashYield
$scaledOperatingInterestMargin = $fixedOperatingInterestIncome / $baseRevenue

# TTM source inputs: FY2025 + 9M2026 - 9M2025. Working-capital cash-flow
# components use the filed signs; investment is the negative of the cash-flow
# subtotal, plus the separately identified allowance investment/release.
$ttm = [ordered]@{}
$ttm.Revenue = (D '33172') + (D '25619') - (D '24496')
$ttm.NetIncome = (D '5233') + (D '3290') - (D '3796')
$ttm.DA = (D '963') + (D '735') - (D '729')
$ttm.Capex = (D '852') + (D '600') - (D '658')
$fy25CoreWcCash = (D '144') - (D '493') + (D '4') + (D '599')
$m9y26CoreWcCash = (D '124') + (D '178') - (D '53') - (D '37')
$m9y25CoreWcCash = (D '11') - (D '371') - (D '6') - (D '119')
$fy25WcInvestment = -$fy25CoreWcCash - (D '2')
$m9y26WcInvestment = -$m9y26CoreWcCash + (D '35')
$m9y25WcInvestment = -$m9y25CoreWcCash - (D '77')
$ttm.WcInvestment = $fy25WcInvestment + $m9y26WcInvestment - $m9y25WcInvestment
$ttm.NetBorrowing = (D '482') + (D '1824') - (D '283')

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Checkout Recovery'; Probability=D '0.15'; G=D '0.03'
        Rev=A '0.04,0.07,0.07,0.07,0.07,0.045,0.045,0.040,0.035,0.032'
        Tpv=A '0.065,0.080,0.080,0.080,0.080,0.060,0.055,0.050,0.045,0.040'
        NetMargin=A '0.147,0.154,0.160,0.165,0.170,0.170,0.168,0.166,0.164,0.162'
        Da=A '0.028,0.027,0.026,0.0255,0.025,0.0245,0.024,0.0235,0.023,0.023'
        Capex=A '0.020,0.0215,0.023,0.023,0.023,0.023,0.023,0.023,0.023,0.023'
        Wc=A '0.002,0.003,0.004,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        Other=A '0.003,0.004,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
    },
    [pscustomobject]@{
        ID='O2'; Name='Finance Flywheel'; Probability=D '0.20'; G=D '0.03'
        Rev=A '0.05,0.065,0.065,0.065,0.065,0.040,0.040,0.038,0.034,0.030'
        Tpv=A '0.070,0.080,0.080,0.080,0.080,0.065,0.060,0.055,0.050,0.045'
        NetMargin=A '0.150,0.154,0.158,0.162,0.165,0.165,0.162,0.160,0.158,0.156'
        Da=A '0.028,0.027,0.026,0.0255,0.025,0.025,0.025,0.025,0.025,0.025'
        Capex=A '0.0205,0.023,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025'
        Wc=A '0.003,0.004,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        Other=A '0.012,0.013,0.014,0.015,0.015,0.015,0.015,0.015,0.015,0.015'
        DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
    },
    [pscustomobject]@{
        ID='O3'; Name='Managed Rebalance'; Probability=D '0.45'; G=D '0.025'
        Rev=A '0.035,0.040,0.040,0.040,0.040,0.025,0.025,0.025,0.025,0.025'
        Tpv=A '0.065,0.065,0.065,0.060,0.060,0.050,0.050,0.045,0.045,0.040'
        NetMargin=A '0.137,0.138,0.139,0.140,0.140,0.140,0.139,0.138,0.137,0.136'
        Da=A '0.028,0.027,0.026,0.0255,0.025,0.025,0.025,0.025,0.025,0.025'
        Capex=A '0.020,0.022,0.024,0.024,0.024,0.024,0.024,0.024,0.024,0.024'
        Wc=A '0.002,0.0025,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003'
        Other=A '0.006,0.007,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
        DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
    },
    [pscustomobject]@{
        ID='O4'; Name='Margin Erosion'; Probability=D '0.19'; G=D '0.015'
        Rev=A '-0.01,0.005,0.005,0.005,0.005,0.015,0.015,0.015,0.015,0.015'
        Tpv=A '0.045,0.045,0.045,0.045,0.045,0.040,0.040,0.040,0.040,0.040'
        NetMargin=A '0.118,0.112,0.106,0.100,0.095,0.092,0.090,0.088,0.087,0.085'
        Da=A '0.028,0.027,0.026,0.0255,0.025,0.025,0.025,0.025,0.025,0.025'
        Capex=A '0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022'
        Wc=A '0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        Other=A '0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
        DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
    }
)

function Copy-Outcome([pscustomobject]$Source) {
    $Copy = [pscustomobject]@{}
    foreach ($Property in $Source.PSObject.Properties) {
        $Value = if ($Property.Value -is [array]) { @($Property.Value) } else { $Property.Value }
        $Copy | Add-Member -NotePropertyName $Property.Name -NotePropertyValue $Value
    }
    $Copy
}

function Build-Outcome {
    param(
        [pscustomobject]$Outcome,
        [ValidateSet('Scaled','Fixed')][string]$InterestMethod = 'Scaled'
    )
    $revenue = $baseRevenue
    $tpv = $baseTpv
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $rows = @()
    $operatingMargins = @()
    $factor = D '1'
    $pvFlows = D '0'
    $maxBridgeResidual = D '0'
    $maxBalanceResidual = D '0'

    for ($i=0; $i -lt 10; $i++) {
        $revenue *= ((D '1') + $Outcome.Rev[$i])
        $tpv *= ((D '1') + $Outcome.Tpv[$i])
        $interestIncome = if ($InterestMethod -eq 'Fixed') {
            $fixedOperatingInterestIncome
        } else {
            $revenue * $scaledOperatingInterestMargin
        }
        $interestExpense = $debt * $Outcome.DebtRate[$i]
        $netIncome = $revenue * $Outcome.NetMargin[$i]
        $pretax = $netIncome / ((D '1') - $taxRate)
        $operatingIncome = $pretax - $interestIncome + $interestExpense
        $operatingMargin = $operatingIncome / $revenue
        $operatingMargins += $operatingMargin
        $da = $revenue * $Outcome.Da[$i]
        $capex = $revenue * $Outcome.Capex[$i]
        $wc = $revenue * $Outcome.Wc[$i]
        $other = $revenue * $Outcome.Other[$i]
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wc - $other + $netBorrowing
        $bridgeCheck = $netIncome - ($netInvestment - $netBorrowing)
        $bridgeResidual = [decimal][math]::Abs([double]($ownerCash-$bridgeCheck))
        if ($bridgeResidual -gt $maxBridgeResidual) { $maxBridgeResidual = $bridgeResidual }
        $openingIc = $investedCapital
        $investedCapital += $netInvestment
        $debt += $netBorrowing
        $operatingEquity = $investedCapital - $debt
        $balanceResidual = [decimal][math]::Abs([double]($investedCapital-$debt-$operatingEquity))
        if ($balanceResidual -gt $maxBalanceResidual) { $maxBalanceResidual = $balanceResidual }
        $factor *= ((D '1') + $r)
        $pvFlows += $ownerCash / $factor
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; TPV=$tpv; OperatingIncome=$operatingIncome
            OperatingMargin=$operatingMargin; NetIncome=$netIncome; DA=$da
            Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$debt
            OperatingEquity=$operatingEquity; InvestedCapital=$investedCapital
            OpeningInvestedCapital=$openingIc
        }
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((D '1') + $Outcome.G)
    $terminalInterestIncome = if ($InterestMethod -eq 'Fixed') {
        $fixedOperatingInterestIncome
    } else {
        $terminalRevenue * $scaledOperatingInterestMargin
    }
    $terminalInterestExpense = $last.Debt * $Outcome.DebtRate[-1]
    $terminalOperatingIncome = $terminalRevenue * $operatingMargins[-1]
    $terminalPretax = $terminalOperatingIncome + $terminalInterestIncome - $terminalInterestExpense
    $terminalNetIncome = $terminalPretax * ((D '1') - $taxRate)
    $terminalDa = $terminalRevenue * $Outcome.Da[-1]
    $terminalCapex = $terminalRevenue * $Outcome.Capex[-1]
    $terminalWc = $terminalRevenue * $Outcome.Wc[-1]
    $terminalOther = $terminalRevenue * $Outcome.Other[-1]
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome - ($terminalNetInvestment - $terminalNetBorrowing)
    $terminalValue = $terminalOwnerCash / ($r - $Outcome.G)
    $pvTerminal = $terminalValue / $factor
    $equityValue = $pvFlows + $pvTerminal + $excessAssets

    # NOPAT-based return checks required by Refute. Total reinvestment, rather
    # than equity reinvestment, is used in both tests.
    $period10Nopat = $last.OperatingIncome * ((D '1') - $taxRate)
    $terminalNopat = $terminalOperatingIncome * ((D '1') - $taxRate)
    $terminalReinvestmentRate = $last.NetInvestment / $period10Nopat
    $nopatReturnFromG = $Outcome.G / $terminalReinvestmentRate
    $nopatIncrementalReturn = ($terminalNopat - $period10Nopat) / $terminalNetInvestment

    [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability
        Rows=$rows; PvFlows=$pvFlows; PvTerminal=$pvTerminal
        TerminalOwnerCash=$terminalOwnerCash; PerShare=$equityValue/$shares
        TerminalReinvestmentRate=$terminalReinvestmentRate
        NopatReturnFromG=$nopatReturnFromG
        NopatIncrementalReturn=$nopatIncrementalReturn
        MaxBridgeResidual=$maxBridgeResidual; MaxBalanceResidual=$maxBalanceResidual
    }
}

$recomputed = @()
$interestCorrected = @()
$corrected = @()
$preFade = @()
foreach ($outcome in $outcomes) {
    $recomputed += Build-Outcome -Outcome $outcome -InterestMethod Scaled
    $interestCorrected += Build-Outcome -Outcome $outcome -InterestMethod Fixed
    $sustainable = Copy-Outcome $outcome
    if ($outcome.ID -eq 'O3') {
        # Fade capex from 2.4% in period 5 to the 2.5% terminal D&A ratio.
        $sustainable.Capex = A '0.020,0.022,0.024,0.024,0.024,0.0242,0.0244,0.0246,0.0248,0.0250'
    }
    if ($outcome.ID -eq 'O4') {
        # Fade capex from 2.2% in period 5 to the 2.5% terminal D&A ratio.
        $sustainable.Capex = A '0.020,0.021,0.022,0.022,0.022,0.0226,0.0232,0.0238,0.0244,0.0250'
    }
    $corrected += Build-Outcome -Outcome $sustainable -InterestMethod Fixed
    $held = Copy-Outcome $outcome
    foreach ($property in @('Rev','Tpv','NetMargin','Da','Capex','Wc','Other')) {
        for ($i=5; $i -lt 10; $i++) { $held.$property[$i] = $held.$property[4] }
    }
    $preFade += Build-Outcome -Outcome $held -InterestMethod Scaled
}

# O5 independent two-period calculation. The corrected version adds the
# separately valued assets once; explicit negative owner cash already charges
# owners for all pre-event shortfalls, so consuming those assets as well would
# count the same shortfall twice.
$failureRevenue = $baseRevenue
$failureDebt = $openingDebt
$failureGrowth = A '-0.15,-0.05'
$failureNetMargin = A '-0.10,-0.12'
$failureDaMargin = A '0.028,0.025'
$failureCapexMargin = A '0.015,0.010'
$failureWcMargin = A '0.020,0.020'
$failureOtherMargin = A '0.020,0.020'
$failureRows = @()
$failurePv = D '0'
$failureFactor = D '1'
for ($i=0; $i -lt 2; $i++) {
    $failureRevenue *= ((D '1') + $failureGrowth[$i])
    $ni = $failureRevenue * $failureNetMargin[$i]
    $da = $failureRevenue * $failureDaMargin[$i]
    $capex = $failureRevenue * $failureCapexMargin[$i]
    $wc = $failureRevenue * $failureWcMargin[$i]
    $other = $failureRevenue * $failureOtherMargin[$i]
    $netBorrowing = -(D '0.01') * $failureRevenue
    $ownerCash = $ni + $da - $capex - $wc - $other + $netBorrowing
    $failureDebt += $netBorrowing
    $failureFactor *= ((D '1') + $r)
    $failurePv += $ownerCash / $failureFactor
    $failureRows += [pscustomobject]@{Period=$i+1; Revenue=$failureRevenue; NetIncome=$ni; OwnerCash=$ownerCash; Debt=$failureDebt}
}
$failureOriginalUnfloored = $failurePv / $shares
$failureOriginalReported = if ($failureOriginalUnfloored -gt 0) { $failureOriginalUnfloored } else { D '0' }
$failureCorrectedUnfloored = ($failurePv + $excessAssets) / $shares
$failureCorrectedReported = if ($failureCorrectedUnfloored -gt 0) { $failureCorrectedUnfloored } else { D '0' }

$probabilitySum = (($outcomes | Measure-Object -Property Probability -Sum).Sum + (D '0.01'))
$originalWeighted = D '0'
$recomputedWeighted = D '0'
$correctedWeighted = D '0'
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $originalWeighted += $outcomes[$i].Probability * @((D '131.18'),(D '121.81'),(D '94.20'),(D '53.42'))[$i]
    $recomputedWeighted += $outcomes[$i].Probability * $recomputed[$i].PerShare
    $correctedWeighted += $outcomes[$i].Probability * $corrected[$i].PerShare
}
$originalWeighted += (D '0.01') * (D '0')
$recomputedWeighted += (D '0.01') * $failureOriginalReported
$correctedWeighted += (D '0.01') * $failureCorrectedReported

Write-Output "DECIMAL CHECK: 2 + 3 = $knownAdd; 12 / 4 = $knownDivide"
Write-Output "RATE: $treasury10Y + $impliedErp = $r"
Write-Output "PROBABILITY SUM: $probabilitySum"
Write-Output "TTM RECOMPUTATION"
[pscustomobject]$ttm | Format-List | Out-String | Write-Output
Write-Output "VALUE RECOMPUTATION AND CORRECTION"
$valueRows = @()
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $valueRows += [pscustomobject]@{
        ID=$outcomes[$i].ID
        ModelReported=@((D '131.18'),(D '121.81'),(D '94.20'),(D '53.42'))[$i]
        Recomputed=R2 $recomputed[$i].PerShare
        InterestCorrected=R2 $interestCorrected[$i].PerShare
        InterestFormulaEffect=R2 ($interestCorrected[$i].PerShare-$recomputed[$i].PerShare)
        FinalCorrected=R2 $corrected[$i].PerShare
        SustainableCapitalEffect=R2 ($corrected[$i].PerShare-$interestCorrected[$i].PerShare)
        PreFadeRatiosHeld=R2 $preFade[$i].PerShare
        MaxOwnerCashBridgeResidual=$recomputed[$i].MaxBridgeResidual
        MaxBalanceResidual=$recomputed[$i].MaxBalanceResidual
    }
}
$valueRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output "NOPAT RETURN TESTS (corrected fixed operating-cash interest)"
$corrected | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID
        ReinvestmentRatePct=Pct $_.TerminalReinvestmentRate
        ReturnFromGrowthPct=Pct $_.NopatReturnFromG
        BalanceSheetIncrementalReturnPct=Pct $_.NopatIncrementalReturn
    }
} | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
Write-Output "FAILURE CORRECTION"
[pscustomobject]@{
    PvExplicit=R2 $failurePv
    OriginalUnflooredPerShare=R2 $failureOriginalUnfloored
    OriginalReportedPerShare=R2 $failureOriginalReported
    CorrectedUnflooredPerShare=R2 $failureCorrectedUnfloored
    CorrectedReportedPerShare=R2 $failureCorrectedReported
    ExcessAssetEffectPerShare=R2 ($failureCorrectedReported-$failureOriginalReported)
} | Format-List | Out-String | Write-Output
Write-Output "WEIGHTED VALUES"
[pscustomobject]@{
    WeightedFromRoundedModelValues=R2 $originalWeighted
    WeightedIndependentRecomputation=R2 $recomputedWeighted
    WeightedCorrected=R2 $correctedWeighted
    CorrectedMinusRecomputed=R2 ($correctedWeighted-$recomputedWeighted)
    RecomputedExact=$recomputedWeighted
    CorrectedExact=$correctedWeighted
} | Format-List | Out-String | Write-Output

Write-Output "INDIVIDUAL CORRECTION EFFECTS (exact per share)"
$weightedInterestEffect = D '0'
$weightedCapitalEffect = D '0'
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $interestEffect = $interestCorrected[$i].PerShare-$recomputed[$i].PerShare
    $capitalEffect = $corrected[$i].PerShare-$interestCorrected[$i].PerShare
    $weightedInterestEffect += $outcomes[$i].Probability * $interestEffect
    $weightedCapitalEffect += $outcomes[$i].Probability * $capitalEffect
    Write-Output ("{0}: interest={1}; sustainable-capital={2}; total={3}" -f $outcomes[$i].ID,
        $interestEffect,
        $capitalEffect,
        ($corrected[$i].PerShare-$recomputed[$i].PerShare))
}
Write-Output ("O5: excess-assets={0}" -f ($failureCorrectedReported-$failureOriginalReported))
Write-Output ("Weighted: interest={0}; sustainable-capital={1}; excess-assets={2}; total={3}" -f
    $weightedInterestEffect,
    $weightedCapitalEffect,
    ((D '0.01')*($failureCorrectedReported-$failureOriginalReported)),
    ($correctedWeighted-$recomputedWeighted))
