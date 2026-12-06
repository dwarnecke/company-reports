$ErrorActionPreference = 'Stop'

# Compare-stage inputs. USD millions except per-share amounts and ratios.
[decimal]$compareShares = 392.682064
[decimal]$daysOldFiscalYear = 37
[decimal]$daysNewFiscalYear = 328
[decimal]$daysInYear = 365

# QDD Research annual consensus sales; FindBillion annual consensus net income.
[decimal[]]$consensusRevenue = @(14611, 19390, 23542)
[decimal[]]$consensusNetIncome = @(2650, 3600, 4600)

# Published outside-method conventions.
[decimal]$stockHubRate = 0.1100
[decimal]$stockHubGrowth = 0.0250
[decimal]$mchRate = 0.0900
[int]$mchHorizon = 5
[decimal]$mchTerminalMultiple = 30.0
[decimal]$pitchRate = 0.1104
[decimal]$pitchGrowth = 0.0250
[int]$pitchHorizon = 8
[decimal]$pitchShares = 380.78
[decimal]$jlPascualNtmEps = 9.40
[decimal]$jlPascualMultiple = 27.0

# Known repeated-multiplication check: $100 discounted twice at 10%.
[decimal]$knownFactor = 1
$knownFactor *= [decimal]1.10
$knownFactor *= [decimal]1.10
[decimal]$knownPv = [decimal]100 / $knownFactor
if ($knownPv -lt [decimal]82.64462 -or $knownPv -gt [decimal]82.64464) {
    throw 'Known repeated-multiplication discount check failed.'
}

# Reuse the independently checked forecast rows and inputs from the refute stage.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-RebasedAnnual {
    param([decimal]$FirstYear, [decimal]$SecondYear)
    return (($FirstYear * $daysOldFiscalYear) + ($SecondYear * $daysNewFiscalYear)) / $daysInYear
}

[decimal]$consensusP1Revenue = Get-RebasedAnnual $consensusRevenue[0] $consensusRevenue[1]
[decimal]$consensusP2Revenue = Get-RebasedAnnual $consensusRevenue[1] $consensusRevenue[2]
[decimal]$consensusP1NetIncome = Get-RebasedAnnual $consensusNetIncome[0] $consensusNetIncome[1]
[decimal]$consensusP2NetIncome = Get-RebasedAnnual $consensusNetIncome[1] $consensusNetIncome[2]
[decimal]$consensusP1Eps = $consensusP1NetIncome / $compareShares
[decimal]$consensusP2Eps = $consensusP2NetIncome / $compareShares

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NetIncome = 0
foreach ($o in $outcomes) {
    $weightedP1Revenue += $o.P * $corrected[$o.Id].Rows[0].Revenue
    $weightedP1NetIncome += $o.P * $corrected[$o.Id].Rows[0].NI
    $weightedP2Revenue += $o.P * $corrected[$o.Id].Rows[1].Revenue
    $weightedP2NetIncome += $o.P * $corrected[$o.Id].Rows[1].NI
}

$mostLikely = $corrected['O1']
[decimal]$p1Gap = $consensusP1NetIncome - $mostLikely.Rows[0].NI
[decimal]$p2Gap = $consensusP2NetIncome - $mostLikely.Rows[1].NI
[decimal]$p1Scale = ($consensusP1Revenue - $mostLikely.Rows[0].Revenue) * ($mostLikely.Rows[0].NI / $mostLikely.Rows[0].Revenue)
[decimal]$p2Scale = ($consensusP2Revenue - $mostLikely.Rows[1].Revenue) * ($mostLikely.Rows[1].NI / $mostLikely.Rows[1].Revenue)
# The outside net-income aggregator does not disclose basis adjustments. Zero is
# a placeholder so the displayed scale and residual-margin bridge still adds.
[decimal]$p1BasisPlaceholder = 0
[decimal]$p2BasisPlaceholder = 0
[decimal]$p1MarginResidual = $p1Gap - $p1BasisPlaceholder - $p1Scale
[decimal]$p2MarginResidual = $p2Gap - $p2BasisPlaceholder - $p2Scale

function Get-PerpetuityValue {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [decimal]$TerminalGrowth,
        [int]$Horizon,
        [decimal]$ShareCount
    )
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    $forecast = $corrected[$Outcome.Id]
    for ($i = 0; $i -lt $Horizon; $i++) {
        $discountFactor *= (1 + $Rate)
        $pvFlows += $forecast.Rows[$i].OCF / $discountFactor
    }
    [decimal]$nextRevenue = $forecast.Rows[$Horizon - 1].Revenue * (1 + $TerminalGrowth)
    [decimal]$nextOperatingIncome = $nextRevenue * $Outcome.M[$Horizon - 1]
    [decimal]$nextNopat = $nextOperatingIncome * (1 - $tax)
    [decimal]$nextNetIncome = ($nextOperatingIncome - ($forecast.Rows[$Horizon - 1].Debt * $interestRate)) * (1 - $tax)
    [decimal]$returnOnNewCapital = if ($Outcome.Moat) { $Outcome.R } else { $Rate }
    [decimal]$nextInvestment = ($TerminalGrowth / $returnOnNewCapital) * $nextNopat
    [decimal]$nextBorrowing = $L * $nextInvestment
    [decimal]$nextOwnerCashFlow = $nextNetIncome - $nextInvestment + $nextBorrowing
    [decimal]$terminalValue = $nextOwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$equityValue = $pvFlows + ($terminalValue / $discountFactor) + $correctedExcessAssets
    [decimal]$perShare = $equityValue / $ShareCount
    if ($perShare -lt 0) { return [decimal]0 }
    return $perShare
}

function Get-ExitMultipleValue {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [int]$Horizon,
        [decimal]$TerminalMultiple,
        [decimal]$ShareCount
    )
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    $forecast = $corrected[$Outcome.Id]
    for ($i = 0; $i -lt $Horizon; $i++) {
        $discountFactor *= (1 + $Rate)
        $pvFlows += $forecast.Rows[$i].OCF / $discountFactor
    }
    [decimal]$terminalValue = $forecast.Rows[$Horizon - 1].OCF * $TerminalMultiple
    [decimal]$equityValue = $pvFlows + ($terminalValue / $discountFactor) + $correctedExcessAssets
    [decimal]$perShare = $equityValue / $ShareCount
    if ($perShare -lt 0) { return [decimal]0 }
    return $perShare
}

function Get-WeightedPerpetuityValue {
    param([decimal]$Rate, [decimal]$TerminalGrowth, [int]$Horizon, [decimal]$ShareCount)
    [decimal]$value = 0
    foreach ($o in $outcomes) {
        $value += $o.P * (Get-PerpetuityValue $o $Rate $TerminalGrowth $Horizon $ShareCount)
    }
    return $value
}

function Get-WeightedExitMultipleValue {
    param([decimal]$Rate, [int]$Horizon, [decimal]$TerminalMultiple, [decimal]$ShareCount)
    [decimal]$value = 0
    foreach ($o in $outcomes) {
        $value += $o.P * (Get-ExitMultipleValue $o $Rate $Horizon $TerminalMultiple $ShareCount)
    }
    return $value
}

[decimal]$baseWeighted = $correctedWeighted

# StockHub: sequentially change the disclosed 11% rate and 2.5% perpetual growth.
[decimal]$stockHubRateStep = Get-WeightedPerpetuityValue $stockHubRate $g 10 $compareShares
[decimal]$stockHubGrowthStep = Get-WeightedPerpetuityValue $stockHubRate $stockHubGrowth 10 $compareShares

# MCH Analysis: sequentially change the rate, then use its 5-year/30x terminal convention.
[decimal]$mchRateStep = Get-WeightedPerpetuityValue $mchRate $g 10 $compareShares
[decimal]$mchTerminalStep = Get-WeightedExitMultipleValue $mchRate $mchHorizon $mchTerminalMultiple $compareShares

# Stale investor pitch: rate, perpetual growth, eight-year horizon, then share count.
[decimal]$pitchRateStep = Get-WeightedPerpetuityValue $pitchRate $g 10 $compareShares
[decimal]$pitchGrowthStep = Get-WeightedPerpetuityValue $pitchRate $pitchGrowth 10 $compareShares
[decimal]$pitchHorizonStep = Get-WeightedPerpetuityValue $pitchRate $pitchGrowth $pitchHorizon $compareShares
[decimal]$pitchShareStep = Get-WeightedPerpetuityValue $pitchRate $pitchGrowth $pitchHorizon $pitchShares
[decimal]$jlPascualMultipleValue = $jlPascualNtmEps * $jlPascualMultiple

Write-Output ('Known PV check: {0:N8}' -f $knownPv)
Write-Output ('Consensus P1: revenue {0:N1}; net income {1:N1}; EPS {2:N2}' -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ('Consensus P2: revenue {0:N1}; net income {1:N1}; EPS {2:N2}' -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ('Model weighted P1: revenue {0:N1}; net income {1:N1}; EPS {2:N2}' -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$compareShares))
Write-Output ('Model weighted P2: revenue {0:N1}; net income {1:N1}; EPS {2:N2}' -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$compareShares))
Write-Output ('O1 P1: revenue {0:N1}; net income {1:N1}; EPS {2:N2}' -f $mostLikely.Rows[0].Revenue,$mostLikely.Rows[0].NI,($mostLikely.Rows[0].NI/$compareShares))
Write-Output ('O1 P2: revenue {0:N1}; net income {1:N1}; EPS {2:N2}' -f $mostLikely.Rows[1].Revenue,$mostLikely.Rows[1].NI,($mostLikely.Rows[1].NI/$compareShares))
Write-Output ('Gap P1: total {0:N1}; basis placeholder {1:N1}; scale {2:N1}; margin residual {3:N1}; sum {4:N1}' -f $p1Gap,$p1BasisPlaceholder,$p1Scale,$p1MarginResidual,($p1BasisPlaceholder+$p1Scale+$p1MarginResidual))
Write-Output ('Gap P2: total {0:N1}; basis placeholder {1:N1}; scale {2:N1}; margin residual {3:N1}; sum {4:N1}' -f $p2Gap,$p2BasisPlaceholder,$p2Scale,$p2MarginResidual,($p2BasisPlaceholder+$p2Scale+$p2MarginResidual))
Write-Output ('StockHub bridge: base {0:N2}; 11% rate {1:N2} ({2:+0.00;-0.00;0.00}); 2.5% g {3:N2} ({4:+0.00;-0.00;0.00})' -f $baseWeighted,$stockHubRateStep,($stockHubRateStep-$baseWeighted),$stockHubGrowthStep,($stockHubGrowthStep-$stockHubRateStep))
Write-Output ('MCH bridge: base {0:N2}; 9% rate {1:N2} ({2:+0.00;-0.00;0.00}); 5Y/30x terminal {3:N2} ({4:+0.00;-0.00;0.00})' -f $baseWeighted,$mchRateStep,($mchRateStep-$baseWeighted),$mchTerminalStep,($mchTerminalStep-$mchRateStep))
Write-Output ('Pitch bridge: base {0:N2}; 11.04% rate {1:N2} ({2:+0.00;-0.00;0.00}); 2.5% g {3:N2} ({4:+0.00;-0.00;0.00}); 8Y {5:N2} ({6:+0.00;-0.00;0.00}); 380.78 shares {7:N2} ({8:+0.00;-0.00;0.00})' -f $baseWeighted,$pitchRateStep,($pitchRateStep-$baseWeighted),$pitchGrowthStep,($pitchGrowthStep-$pitchRateStep),$pitchHorizonStep,($pitchHorizonStep-$pitchGrowthStep),$pitchShareStep,($pitchShareStep-$pitchHorizonStep))
Write-Output ('JLPascual bridge: 27x on $9.40 NTM EPS gives {0:N2}; effect versus base {1:+0.00;-0.00;0.00}' -f $jlPascualMultipleValue,($jlPascualMultipleValue-$baseWeighted))
