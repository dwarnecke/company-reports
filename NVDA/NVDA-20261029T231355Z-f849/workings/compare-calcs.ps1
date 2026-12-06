$ErrorActionPreference = 'Stop'
$null = . .\refute-calcs.ps1

# All figures are USD millions except EPS/per-share and ratios.
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
Write-Output ("KNOWN_TEST`t{0}" -f $known)

$baseRate = [decimal]0.0918
$baseShares = [decimal]24242
$outsideShares = [decimal]24300

function Invoke-DiagnosticValuation {
    param(
        $o,
        [decimal]$discountRate,
        [int]$horizon,
        [decimal]$terminalGrowthOverride,
        [decimal]$terminalRonicOverride,
        [decimal]$shareCount
    )
    $terminalGrowth = [decimal]$o.G
    if ($terminalGrowthOverride -ge 0) { $terminalGrowth = $terminalGrowthOverride }
    $previousNwc = [decimal]56024
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    $lastNwc = [decimal]0

    for ($i=0; $i -lt $horizon; $i++) {
        $revenue = [decimal]$o.Revenue[$i]
        $ebit = $revenue * ([decimal]$o.Gm[$i] - [decimal]$o.Opex[$i]) - [decimal]$o.Charge[$i]
        $ni = ($ebit - $filedInterest) * ([decimal]1 - [decimal]$o.Tax[$i])
        $capex = $revenue * [decimal]$o.Capex[$i]
        $da = $revenue * [decimal]$o.Da[$i]
        $nwc = $revenue * [decimal]$o.Nwc[$i]
        $wcInvestment = $nwc - $previousNwc
        $other = $revenue * [decimal]$o.Other[$i]
        $ownerCash = $ni + $da - $capex - $wcInvestment - $other
        $factor = $factor * ([decimal]1 + $discountRate)
        $pvExplicit = $pvExplicit + $ownerCash / $factor
        $previousNwc = $nwc
        $lastNwc = $nwc
    }

    $j = $horizon - 1
    $terminalRevenue = [decimal]$o.Revenue[$j] * ([decimal]1 + $terminalGrowth)
    $terminalEbit = $terminalRevenue * ([decimal]$o.Gm[$j] - [decimal]$o.Opex[$j])
    $terminalTaxRate = [decimal]$o.Tax[$j]
    $terminalNi = ($terminalEbit - $filedInterest) * ([decimal]1 - $terminalTaxRate)
    $terminalNopat = $terminalEbit * ([decimal]1 - $terminalTaxRate)
    $terminalCapex = $terminalRevenue * [decimal]$o.Capex[$j]
    $terminalDa = $terminalRevenue * [decimal]$o.Da[$j]
    $terminalNwc = $terminalRevenue * [decimal]$o.Nwc[$j]
    $terminalWcInvestment = $terminalNwc - $lastNwc
    $terminalOther = $terminalRevenue * [decimal]$o.Other[$j]
    $terminalReinvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    if ($terminalRonicOverride -gt 0) {
        $terminalReinvestment = $terminalNopat * $terminalGrowth / $terminalRonicOverride
    }
    $terminalOwnerCash = $terminalNi - $terminalReinvestment
    $terminalValue = $terminalOwnerCash / ($discountRate - $terminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $equity = $pvExplicit + $pvTerminal + [decimal]96892
    return @{
        Equity=$equity; PerShare=($equity/$shareCount); PvExplicit=$pvExplicit; PvTerminal=$pvTerminal
        TerminalOwnerCash=$terminalOwnerCash; TerminalReinvestment=$terminalReinvestment
    }
}

$oldProbability = @{O1=[decimal]0.37;O2=[decimal]0.31;O3=[decimal]0.16;O4=[decimal]0.15;O5=[decimal]0.01}
$newProbability = @{O1=[decimal]0.35;O2=[decimal]0.33;O3=[decimal]0.16;O4=[decimal]0.15;O5=[decimal]0.01}
$baseResults = @{}
$oldWeighted = [decimal]0
$newWeighted = [decimal]0
foreach ($o in $outcomes) {
    $v = Invoke-DiagnosticValuation $o $baseRate 10 ([decimal]-1) ([decimal]-1) $baseShares
    $baseResults[$o.Id] = $v
    $oldWeighted = $oldWeighted + $oldProbability[$o.Id] * $v.PerShare
    $newWeighted = $newWeighted + $newProbability[$o.Id] * $v.PerShare
    Write-Output ("BASE`t{0}`tPS={1}`tOldContribution={2}`tNewContribution={3}" -f $o.Id,$v.PerShare,($oldProbability[$o.Id]*$v.PerShare),($newProbability[$o.Id]*$v.PerShare))
}
Write-Output ("PROBABILITY_CHANGE`tOldWeighted={0}`tNewWeighted={1}`tEffect={2}`tOldSum=1.00`tNewSum=1.00" -f $oldWeighted,$newWeighted,($newWeighted-$oldWeighted))

function Get-WeightedDiagnostic {
    param([decimal]$discountRate,[int]$horizon,[decimal]$terminalGrowthOverride,[decimal]$terminalRonicOverride,[decimal]$shareCount)
    $weighted = [decimal]0
    foreach ($o in $outcomes) {
        $v = Invoke-DiagnosticValuation $o $discountRate $horizon $terminalGrowthOverride $terminalRonicOverride $shareCount
        $weighted = $weighted + $newProbability[$o.Id] * $v.PerShare
    }
    return $weighted
}

$bridge1267 = Get-WeightedDiagnostic ([decimal]0.1267) 10 ([decimal]-1) ([decimal]-1) $baseShares
$bridge10 = Get-WeightedDiagnostic ([decimal]0.10) 10 ([decimal]-1) ([decimal]-1) $baseShares
$bridgeH9 = Get-WeightedDiagnostic $baseRate 9 ([decimal]-1) ([decimal]-1) $baseShares
$bridgeH5 = Get-WeightedDiagnostic $baseRate 5 ([decimal]-1) ([decimal]-1) $baseShares
$bridgeRonic2792 = Get-WeightedDiagnostic $baseRate 10 ([decimal]-1) ([decimal]2.792) $baseShares
$bridgeShares243 = Get-WeightedDiagnostic $baseRate 10 ([decimal]-1) ([decimal]-1) $outsideShares
$bridgeG3 = Get-WeightedDiagnostic $baseRate 10 ([decimal]0.03) ([decimal]-1) $baseShares
Write-Output ("BRIDGE`tBase={0}`tRate12.67={1}`tRateEffect={2}`tRate10={3}`tRate10Effect={4}`tHorizon9={5}`tHorizon9Effect={6}`tHorizon5={7}`tHorizon5Effect={8}`tRONIC279.2={9}`tRONICEffect={10}`tShares24.3={11}`tSharesEffect={12}`tG3All={13}`tG3Effect={14}" -f $newWeighted,$bridge1267,($bridge1267-$newWeighted),$bridge10,($bridge10-$newWeighted),$bridgeH9,($bridgeH9-$newWeighted),$bridgeH5,($bridgeH5-$newWeighted),$bridgeRonic2792,($bridgeRonic2792-$newWeighted),$bridgeShares243,($bridgeShares243-$newWeighted),$bridgeG3,($bridgeG3-$newWeighted))

# P1 and P2 model GAAP and approximate NVIDIA-style adjusted values.
# The only adjustment reproducible from the model is the after-tax SBC add-back;
# therefore this is explicitly a proxy, not a full non-GAAP reconciliation.
$sbcRatios = @{
    O1=@([decimal]0.022,[decimal]0.020)
    O2=@([decimal]0.023,[decimal]0.022)
    O3=@([decimal]0.024,[decimal]0.024)
    O4=@([decimal]0.025,[decimal]0.028)
}
foreach ($o in $outcomes) {
    for ($i=0; $i -lt 2; $i++) {
        $revenue = [decimal]$o.Revenue[$i]
        $ebit = $revenue * ([decimal]$o.Gm[$i] - [decimal]$o.Opex[$i]) - [decimal]$o.Charge[$i]
        $taxRate = [decimal]$o.Tax[$i]
        $gaapNi = ($ebit - $filedInterest) * ([decimal]1 - $taxRate)
        $sbc = $revenue * $sbcRatios[$o.Id][$i]
        $adjustedProxyNi = $gaapNi + $sbc * ([decimal]1 - $taxRate)
        Write-Output ("EARNINGS`t{0}`tP{1}`tRevenue={2}`tGAAP_NI={3}`tGAAP_EPS={4}`tAdjustedProxyNI={5}`tAdjustedProxyEPS={6}`tSBC={7}" -f $o.Id,($i+1),$revenue,$gaapNi,($gaapNi/$baseShares),$adjustedProxyNi,($adjustedProxyNi/$baseShares),$sbc)
    }
}

# Calendar-matched Street-basis proxies:
# P1 ~= Q4 FY27 + Q1-Q3 FY28; P2 ~= Q4 FY28 + Q1-Q3 FY29.
$consensusP1Ni = [decimal]2.74 * [decimal]24280 + [decimal]0.75 * [decimal]380000
$consensusP2Ni = [decimal]0.25 * [decimal]380000 + [decimal]0.75 * [decimal]499600
$consensusP1Revenue = ([decimal]409900 - [decimal]177837 - [decimal]108800) + [decimal]0.75 * [decimal]695200
$consensusP2Revenue = [decimal]0.25 * [decimal]695200 + [decimal]0.75 * [decimal]925200
$consensusP1EpsRebased = $consensusP1Ni / $baseShares
$consensusP2EpsRebased = $consensusP2Ni / $baseShares
Write-Output ("CONSENSUS_PROXY`tP1Revenue={0}`tP1NI={1}`tP1EPSRebased={2}`tP2Revenue={3}`tP2NI={4}`tP2EPSRebased={5}" -f $consensusP1Revenue,$consensusP1Ni,$consensusP1EpsRebased,$consensusP2Revenue,$consensusP2Ni,$consensusP2EpsRebased)
