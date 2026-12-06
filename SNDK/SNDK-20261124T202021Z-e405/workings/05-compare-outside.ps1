# SNDK compare-stage consensus rebasing and outside-method bridges
# Units: USD millions except per-share values, multiples and percentages.
# Valuation date: 2026-11-24. All arithmetic uses [decimal].
# Discount factors are built by repeated multiplication/division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known calculation.
[decimal]$known = [decimal]'1.1' + [decimal]'2.2'
if ($known -ne [decimal]'3.3') { throw 'Decimal arithmetic check failed.' }
function D([string]$Value) { return [decimal]$Value }

# -----------------------------
# Compare-stage inputs
# -----------------------------
[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$runShares = D '1208'                 # post-split millions; held constant by model policy
[decimal]$runRate = D '.0933'
[decimal]$terminalGrowthCompare = D '.03'

# Current consensus, as of 2026-11-24. Revenue and EPS are Street/adjusted estimates.
# FY27/FY28: Meqiri daily consensus. FY29: DeltaScreener (pre-split EPS divided by eight).
[decimal]$fy27Revenue = D '49760'
[decimal]$fy28Revenue = D '61310'
[decimal]$fy29Revenue = D '62640'
[decimal]$fy27EPS = D '28.36'
[decimal]$fy28EPS = D '36.23'
[decimal]$fy29EPS = (D '300.04') / (D '8')

# Rebase fiscal years to annual periods ending 2027-11-24 and 2028-11-24.
# FY27 ends 2027-07-02; applying the same Friday-nearest-June-30 policy gives 2028-06-30.
[decimal]$p1FY27Days = D '220'
[decimal]$p1FY28Days = D '145'
[decimal]$p1Days = D '365'
[decimal]$p2FY28Days = D '219'
[decimal]$p2FY29Days = D '147'
[decimal]$p2Days = D '366'

# Outside-method inputs.
[decimal]$morningstarRate = D '.107'
[int]$morningstarHorizon = 15
[decimal]$morningstarStage2InvestmentRate = D '.50'
[decimal]$morningstarProjectedSharesPostSplit = (D '141') * (D '8')
[decimal]$morningstarCash = D '4762'
[decimal]$morningstarFairValuePostSplit = (D '870') / (D '8')

[decimal]$equityPulseRate = D '.139'
[int]$equityPulseHorizon = 5
[decimal]$equityPulseSharesPostSplit = (D '146.42') * (D '8')
[decimal]$equityPulseNetCash = D '4560'
[decimal]$equityPulseFairValuePostSplit = (D '1229') / (D '8')

[decimal]$beatingBullFairValuePostSplit = (D '1106.25') / (D '8')

# Reuse the independently checked refute engine and its scenario inputs without emitting its report.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Get-FirstTwoPeriods($Scenario) {
    $rows = @()
    [decimal]$dc = $Scenario.P1[0]
    [decimal]$edge = $Scenario.P1[1]
    [decimal]$consumer = $Scenario.P1[2]
    for ($period = 1; $period -le 2; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $dc *= ((D '1') + $Scenario.DCGrowth[$i])
            $edge *= ((D '1') + $Scenario.EdgeGrowth[$i])
            $consumer *= ((D '1') + $Scenario.ConsumerGrowth[$i])
        }
        [decimal]$revenue = $dc + $edge + $consumer
        [decimal]$margin = $Scenario.GrossMargin[$i] - $Scenario.CoreOpEx[$i] - $Scenario.SBC[$i]
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$netIncome = $operatingIncome * ((D '1') - $taxPath[$i])
        [decimal]$sbc = $revenue * $Scenario.SBC[$i]
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$runShares
            Margin=$netIncome/$revenue; SBC=$sbc; TaxRate=$taxPath[$i]
        }
    }
    return $rows
}

$forecast = @{}
foreach ($scenario in $scenarios) { $forecast[$scenario.Id] = @(Get-FirstTwoPeriods $scenario) }

[decimal]$weightedP1Revenue = D '0'
[decimal]$weightedP1NI = D '0'
[decimal]$weightedP2Revenue = D '0'
[decimal]$weightedP2NI = D '0'
foreach ($scenario in $scenarios) {
    $weightedP1Revenue += $scenario.Probability * $forecast[$scenario.Id][0].Revenue
    $weightedP1NI += $scenario.Probability * $forecast[$scenario.Id][0].NetIncome
    $weightedP2Revenue += $scenario.Probability * $forecast[$scenario.Id][1].Revenue
    $weightedP2NI += $scenario.Probability * $forecast[$scenario.Id][1].NetIncome
}
# W5 contributes zero revenue and net income in the probability-weighted operating diagnostic.

# Rebase consensus EPS to the run's fixed share count, then date-weight annual revenue and net income.
[decimal]$fy27NIRebased = $fy27EPS * $runShares
[decimal]$fy28NIRebased = $fy28EPS * $runShares
[decimal]$fy29NIRebased = $fy29EPS * $runShares
[decimal]$consensusP1Revenue = (($fy27Revenue*$p1FY27Days)+($fy28Revenue*$p1FY28Days))/$p1Days
[decimal]$consensusP1NI = (($fy27NIRebased*$p1FY27Days)+($fy28NIRebased*$p1FY28Days))/$p1Days
[decimal]$consensusP2Revenue = (($fy28Revenue*$p2FY28Days)+($fy29Revenue*$p2FY29Days))/$p2Days
[decimal]$consensusP2NI = (($fy28NIRebased*$p2FY28Days)+($fy29NIRebased*$p2FY29Days))/$p2Days

# Gap decomposition versus W2. Basis is the minimum identifiable after-tax SBC exclusion only;
# other Street exclusions cannot be supported from aggregator data and stay in the margin residual.
$w2p1 = $forecast['W2'][0]
$w2p2 = $forecast['W2'][1]
[decimal]$gapP1 = $consensusP1NI - $w2p1.NetIncome
[decimal]$basisP1 = $w2p1.SBC * ((D '1') - $w2p1.TaxRate)
[decimal]$scaleP1 = ($consensusP1Revenue - $w2p1.Revenue) * $w2p1.Margin
[decimal]$marginP1 = $gapP1 - $basisP1 - $scaleP1
[decimal]$gapP2 = $consensusP2NI - $w2p2.NetIncome
[decimal]$basisP2 = $w2p2.SBC * ((D '1') - $w2p2.TaxRate)
[decimal]$scaleP2 = ($consensusP2Revenue - $w2p2.Revenue) * $w2p2.Margin
[decimal]$marginP2 = $gapP2 - $basisP2 - $scaleP2

function Copy-NoMoatScenario($Scenario) {
    $copy = $Scenario.PSObject.Copy()
    $copy.CorrectedTerminalMoat = $false
    return $copy
}

function Get-BridgeScenarioValue {
    param(
        $Scenario,
        [decimal]$Rate,
        [int]$Horizon,
        [decimal]$ShareCount,
        [decimal]$ExcessAssets,
        [bool]$NoMoatAll,
        [object]$Stage2InvestmentRate
    )
    if ($Horizon -lt 1 -or $Horizon -gt 15) { throw 'Bridge horizon must be 1 to 15.' }
    $useScenario = if ($NoMoatAll) { Copy-NoMoatScenario $Scenario } else { $Scenario }
    [decimal]$dc = $useScenario.P1[0]
    [decimal]$edge = $useScenario.P1[1]
    [decimal]$consumer = $useScenario.P1[2]
    [decimal]$priorNWC = $openingNWC
    [decimal]$discountFactor = D '1'
    [decimal]$pv = D '0'
    [decimal]$lastRevenue = D '0'
    [decimal]$lastMargin = D '0'
    [decimal]$lastTax = D '0'
    [decimal]$lastNOPAT = D '0'
    [int]$explicitFromModel = if ($Horizon -lt 10) { $Horizon } else { 10 }

    for ($period=1; $period -le $explicitFromModel; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $dc *= ((D '1') + $useScenario.DCGrowth[$i])
            $edge *= ((D '1') + $useScenario.EdgeGrowth[$i])
            $consumer *= ((D '1') + $useScenario.ConsumerGrowth[$i])
        }
        [decimal]$revenue = $dc + $edge + $consumer
        [decimal]$margin = $useScenario.GrossMargin[$i] - $useScenario.CoreOpEx[$i] - $useScenario.SBC[$i]
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$netIncome = $operatingIncome * ((D '1') - $taxPath[$i])
        [decimal]$da = $revenue * $useScenario.DA[$i]
        [decimal]$capex = $revenue * $useScenario.Capex[$i]
        [decimal]$nwc = $revenue * $useScenario.NWC[$i]
        [decimal]$wcInvestment = $nwc - $priorNWC
        [decimal]$other = $revenue * $useScenario.OtherReinvestment[$i]
        [decimal]$ownerCF = $netIncome + $da - $capex - $wcInvestment - $other
        $discountFactor = $discountFactor / ((D '1') + $Rate)
        $pv += $ownerCF * $discountFactor
        $priorNWC = $nwc
        $lastRevenue = $revenue
        $lastMargin = $margin
        $lastTax = $taxPath[$i]
        $lastNOPAT = $operatingIncome * ((D '1') - $lastTax)
    }

    # Years 11-15, if requested, grow NOPAT at g and use either the run's terminal
    # reinvestment ratio or the outside Stage II rate.
    if ($Horizon -gt 10) {
        for ($period=11; $period -le $Horizon; $period++) {
            $lastRevenue *= ((D '1') + $terminalGrowthCompare)
            $lastNOPAT = $lastRevenue * $lastMargin * ((D '1') - $lastTax)
            [decimal]$investmentRate = if ($null -ne $Stage2InvestmentRate) { [decimal]$Stage2InvestmentRate } else { $terminalGrowthCompare/$Rate }
            [decimal]$ownerCF = $lastNOPAT * ((D '1') - $investmentRate)
            $discountFactor = $discountFactor / ((D '1') + $Rate)
            $pv += $ownerCF * $discountFactor
        }
    }

    [decimal]$nextRevenue = $lastRevenue * ((D '1') + $terminalGrowthCompare)
    [decimal]$nextNOPAT = $nextRevenue * $lastMargin * ((D '1') - $lastTax)
    [decimal]$R = if ($NoMoatAll -or -not $useScenario.CorrectedTerminalMoat) { $Rate } else { $useScenario.MoatReturn }
    [decimal]$terminalInvestment = ($terminalGrowthCompare/$R) * $nextNOPAT
    [decimal]$terminalOCF = $nextNOPAT - $terminalInvestment
    [decimal]$terminalValue = $terminalOCF / ($Rate - $terminalGrowthCompare)
    [decimal]$equity = $pv + ($terminalValue*$discountFactor) + $ExcessAssets
    return $equity/$ShareCount
}

function Get-WeightedBridgeValue {
    param(
        [decimal]$Rate,
        [int]$Horizon,
        [decimal]$ShareCount,
        [decimal]$ExcessAssets,
        [bool]$NoMoatAll,
        [object]$Stage2InvestmentRate
    )
    [decimal]$weighted = D '0'
    foreach ($scenario in $scenarios) {
        $v = Get-BridgeScenarioValue -Scenario $scenario -Rate $Rate -Horizon $Horizon -ShareCount $ShareCount -ExcessAssets $ExcessAssets -NoMoatAll $NoMoatAll -Stage2InvestmentRate $Stage2InvestmentRate
        $weighted += $scenario.Probability * $v
    }
    # W5 is floored at zero and has probability 5%.
    return $weighted
}

[decimal]$baseExcess = Get-ExcessAssets -Rate $runRate -Corrected $true -RevalueAtScenarioRate $true
[decimal]$baseWeighted = Get-WeightedBridgeValue -Rate $runRate -Horizon 10 -ShareCount $runShares -ExcessAssets $baseExcess -NoMoatAll $false -Stage2InvestmentRate $null

# Morningstar cumulative bridge.
[decimal]$msNoMoat = Get-WeightedBridgeValue -Rate $runRate -Horizon 10 -ShareCount $runShares -ExcessAssets $baseExcess -NoMoatAll $true -Stage2InvestmentRate $null
[decimal]$msRateExcess = Get-ExcessAssets -Rate $morningstarRate -Corrected $true -RevalueAtScenarioRate $true
[decimal]$msRate = Get-WeightedBridgeValue -Rate $morningstarRate -Horizon 10 -ShareCount $runShares -ExcessAssets $msRateExcess -NoMoatAll $true -Stage2InvestmentRate $null
[decimal]$msHorizon = Get-WeightedBridgeValue -Rate $morningstarRate -Horizon $morningstarHorizon -ShareCount $runShares -ExcessAssets $msRateExcess -NoMoatAll $true -Stage2InvestmentRate $null
[decimal]$msInvestment = Get-WeightedBridgeValue -Rate $morningstarRate -Horizon $morningstarHorizon -ShareCount $runShares -ExcessAssets $msRateExcess -NoMoatAll $true -Stage2InvestmentRate $morningstarStage2InvestmentRate
[decimal]$msShares = Get-WeightedBridgeValue -Rate $morningstarRate -Horizon $morningstarHorizon -ShareCount $morningstarProjectedSharesPostSplit -ExcessAssets $msRateExcess -NoMoatAll $true -Stage2InvestmentRate $morningstarStage2InvestmentRate
[decimal]$msCash = Get-WeightedBridgeValue -Rate $morningstarRate -Horizon $morningstarHorizon -ShareCount $morningstarProjectedSharesPostSplit -ExcessAssets $morningstarCash -NoMoatAll $true -Stage2InvestmentRate $morningstarStage2InvestmentRate

# Equity Pulse cumulative bridge using the run's operating drivers.
[decimal]$epRateExcess = Get-ExcessAssets -Rate $equityPulseRate -Corrected $true -RevalueAtScenarioRate $true
[decimal]$epRate = Get-WeightedBridgeValue -Rate $equityPulseRate -Horizon 10 -ShareCount $runShares -ExcessAssets $epRateExcess -NoMoatAll $false -Stage2InvestmentRate $null
[decimal]$epHorizon = Get-WeightedBridgeValue -Rate $equityPulseRate -Horizon $equityPulseHorizon -ShareCount $runShares -ExcessAssets $epRateExcess -NoMoatAll $false -Stage2InvestmentRate $null
[decimal]$epShares = Get-WeightedBridgeValue -Rate $equityPulseRate -Horizon $equityPulseHorizon -ShareCount $equityPulseSharesPostSplit -ExcessAssets $epRateExcess -NoMoatAll $false -Stage2InvestmentRate $null
[decimal]$epCash = Get-WeightedBridgeValue -Rate $equityPulseRate -Horizon $equityPulseHorizon -ShareCount $equityPulseSharesPostSplit -ExcessAssets $equityPulseNetCash -NoMoatAll $false -Stage2InvestmentRate $null

# Apply Beating The Bull's P/E convention to the run's period-2 GAAP outcomes while
# retaining the run's probabilities: W1/W3 use bull 6.5x, W2 base 5.0x, W4 bear 5.5x.
[decimal]$bbMapped = D '0'
foreach ($scenario in $scenarios) {
    [decimal]$multiple = switch ($scenario.Id) {
        'W1' { D '6.5' }
        'W2' { D '5.0' }
        'W3' { D '6.5' }
        'W4' { D '5.5' }
        default { D '0' }
    }
    $bbMapped += $scenario.Probability * $forecast[$scenario.Id][1].EPS * $multiple
}

[decimal]$baseDifference = $baseWeighted-(D '145.1065')
if ($baseDifference -lt (D '0')) { $baseDifference = -$baseDifference }
if ($baseDifference -gt (D '.001')) { throw "Bridge base $baseWeighted does not reproduce refute within one-tenth cent." }
if ([decimal]::Round($gapP1,6) -ne [decimal]::Round(($basisP1+$scaleP1+$marginP1),6)) { throw 'P1 gap does not add.' }
if ([decimal]::Round($gapP2,6) -ne [decimal]::Round(($basisP2+$scaleP2+$marginP2),6)) { throw 'P2 gap does not add.' }

Write-Output 'Decimal test: 1.1 + 2.2 = 3.3 (passed)'
Write-Output ('DATES | P1 FY27/FY28={0}/{1} days | P2 FY28/FY29={2}/{3} days' -f $p1FY27Days,$p1FY28Days,$p2FY28Days,$p2FY29Days)
Write-Output ('CONSENSUS_ANNUAL | FY27 revenue={0:N2} NI(rebased)={1:N2} EPS={2:N4} | FY28 revenue={3:N2} NI(rebased)={4:N2} EPS={5:N4} | FY29 revenue={6:N2} NI(rebased)={7:N2} EPS={8:N4}' -f $fy27Revenue,$fy27NIRebased,$fy27EPS,$fy28Revenue,$fy28NIRebased,$fy28EPS,$fy29Revenue,$fy29NIRebased,$fy29EPS)
Write-Output ('P1 | weighted revenue={0:N2} NI={1:N2} EPS={2:N4} | W2 revenue={3:N2} NI={4:N2} EPS={5:N4} | consensus revenue={6:N2} NI={7:N2} EPS={8:N4}' -f $weightedP1Revenue,$weightedP1NI,($weightedP1NI/$runShares),$w2p1.Revenue,$w2p1.NetIncome,$w2p1.EPS,$consensusP1Revenue,$consensusP1NI,($consensusP1NI/$runShares))
Write-Output ('P2 | weighted revenue={0:N2} NI={1:N2} EPS={2:N4} | W2 revenue={3:N2} NI={4:N2} EPS={5:N4} | consensus revenue={6:N2} NI={7:N2} EPS={8:N4}' -f $weightedP2Revenue,$weightedP2NI,($weightedP2NI/$runShares),$w2p2.Revenue,$w2p2.NetIncome,$w2p2.EPS,$consensusP2Revenue,$consensusP2NI,($consensusP2NI/$runShares))
Write-Output ('GAP_P1 | total={0:N2} | minimum identified basis={1:N2} | scale={2:N2} | margin/residual={3:N2} | sum={4:N2}' -f $gapP1,$basisP1,$scaleP1,$marginP1,($basisP1+$scaleP1+$marginP1))
Write-Output ('GAP_P2 | total={0:N2} | minimum identified basis={1:N2} | scale={2:N2} | margin/residual={3:N2} | sum={4:N2}' -f $gapP2,$basisP2,$scaleP2,$marginP2,($basisP2+$scaleP2+$marginP2))
Write-Output ('MORNINGSTAR | outside={0:N4} | base={1:N4} | no moat={2:N4} ({3:N4}) | r=10.7={4:N4} ({5:N4}) | horizon15={6:N4} ({7:N4}) | stage2 invest50={8:N4} ({9:N4}) | shares1128={10:N4} ({11:N4}) | cash4762={12:N4} ({13:N4})' -f $morningstarFairValuePostSplit,$baseWeighted,$msNoMoat,($msNoMoat-$baseWeighted),$msRate,($msRate-$msNoMoat),$msHorizon,($msHorizon-$msRate),$msInvestment,($msInvestment-$msHorizon),$msShares,($msShares-$msInvestment),$msCash,($msCash-$msShares))
Write-Output ('EQUITY_PULSE | outside={0:N4} | base={1:N4} | r=13.9={2:N4} ({3:N4}) | horizon5={4:N4} ({5:N4}) | shares1171.36={6:N4} ({7:N4}) | netcash4560={8:N4} ({9:N4})' -f $equityPulseFairValuePostSplit,$baseWeighted,$epRate,($epRate-$baseWeighted),$epHorizon,($epHorizon-$epRate),$epShares,($epShares-$epHorizon),$epCash,($epCash-$epShares))
Write-Output ('BEATING_BULL | outside={0:N4} | run EPS with mapped multiples={1:N4} | effect vs base={2:N4}' -f $beatingBullFairValuePostSplit,$bbMapped,($bbMapped-$baseWeighted))
Write-Output ('MORNINGSTAR_RECONCILIATION | reported equity=118763 / (141*8)={0:N4}; stated FVE/8={1:N4}; implied pre-split shares at stated FVE={2:N4}' -f ((D '118763')/$morningstarProjectedSharesPostSplit),$morningstarFairValuePostSplit,((D '118763')/(D '870')))
