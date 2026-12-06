# AMD comparison-stage consensus rebasing and valuation bridges
# Valuation date: 2026-11-24
# Units: USD millions except rates, multiples, EPS and per-share values

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- Comparison inputs --------------------
# QDD Research consensus report dated 2026-11-23. EPS is an adjusted/normalized
# series. Rebase convention: one twelfth of the first fiscal year plus eleven
# twelfths of the next fiscal year for each forward valuation period.
[decimal]$ConsensusFY26Revenue = 52180d
[decimal]$ConsensusFY27Revenue = 96184d
[decimal]$ConsensusFY28Revenue = 136902d
[decimal]$ConsensusFY26EPS = 8.07d
[decimal]$ConsensusFY27EPS = 17.76d
[decimal]$ConsensusFY28EPS = 26.45d
[decimal]$FirstStubWeight = 1d / 12d
[decimal]$SecondStubWeight = 11d / 12d

# Outside-method inputs, used only for diagnostic bridges.
[decimal]$TrefisRate = 0.0850d
[decimal]$TrefisGrowth = 0.0300d
[decimal]$TrefisReturnOnNewCapital = 0.2500d
[decimal]$MoschovakisMultiple = 20d
[decimal]$BeatingBullShares = 1777d
$BeatingBullMultiples = @{ O1=34d; O2=30d; O3=22d; O4=22d }

# Reuse the independently checked refute-stage DCF. Its printed report is
# suppressed; its inputs, scenario arrays and decimal functions remain live.
. .\04-refute-recompute.ps1 | Out-Null

function F2([decimal]$Value) { return $Value.ToString('0.00') }
function F3([decimal]$Value) { return $Value.ToString('0.000') }

# Required known calculation: two end-year discounts at 10%.
[decimal]$knownDiscount = 1d
$knownDiscount = $knownDiscount / 1.10d
$knownDiscount = $knownDiscount / 1.10d
[decimal]$knownAnswer = 0.8264462809917355371900826446d
[decimal]$knownDifference = $knownDiscount - $knownAnswer
if ($knownDifference -lt 0d) { $knownDifference = -$knownDifference }
if ($knownDifference -gt 0.000000000000000000000000001d) { throw 'Known discount check failed.' }

function Get-WeightedOwnerDCF {
    param(
        [decimal]$Rate,
        [bool]$UseROverride,
        [decimal]$ROverride,
        [bool]$UseGOverride,
        [decimal]$GOverride,
        [bool]$TieNoMoatRToRate
    )
    [decimal]$weighted = 0d
    foreach ($scenario in $Scenarios) {
        [decimal]$oldR = [decimal]$scenario.R
        [decimal]$oldG = [decimal]$scenario.G
        try {
            if ($UseROverride) { $scenario.R = $ROverride }
            if ($UseGOverride) { $scenario.G = $GOverride }
            $value = Get-IndependentValue $scenario $Rate $ValuationDateNwc $false $false $TieNoMoatRToRate
            $weighted += [decimal]$scenario.Probability * [decimal]$value.PerShare
        }
        finally {
            $scenario.R = $oldR
            $scenario.G = $oldG
        }
    }
    return $weighted # O5 remains zero after the refute-stage floor.
}

function Get-ScenarioFCFFValue {
    param(
        [System.Collections.IDictionary]$Scenario,
        [decimal]$Rate,
        [decimal]$TerminalR,
        [decimal]$TerminalG
    )
    [decimal]$previousNwc = $ValuationDateNwc
    [decimal]$discountFactor = 1d
    [decimal]$pvForecast = 0d
    [decimal]$lastRevenue = 0d
    [decimal]$lastMargin = 0d
    [decimal]$lastTax = 0d

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = [decimal]$Scenario.DC[$i] + [decimal]$Scenario.CG[$i] + [decimal]$Scenario.Embedded[$i]
        [decimal]$margin = [decimal]$Scenario.Margin[$i]
        [decimal]$tax = [decimal]$Scenario.Tax[$i]
        [decimal]$da = $revenue * [decimal]$Scenario.DA[$i]
        [decimal]$capex = $revenue * [decimal]$Scenario.Capex[$i]
        [decimal]$endingNwc = $revenue * [decimal]$Scenario.NWC[$i]
        [decimal]$wcInvestment = $endingNwc - $previousNwc
        [decimal]$other = $revenue * [decimal]$Scenario.Other[$i]
        [decimal]$nopat = ($revenue * $margin) * (1d - $tax)
        [decimal]$fcff = $nopat + $da - $capex - $wcInvestment - $other
        $discountFactor = $discountFactor / (1d + $Rate)
        $pvForecast += $fcff * $discountFactor
        $previousNwc = $endingNwc
        $lastRevenue = $revenue
        $lastMargin = $margin
        $lastTax = $tax
    }

    [decimal]$period11Revenue = $lastRevenue * (1d + $TerminalG)
    [decimal]$period11Nopat = ($period11Revenue * $lastMargin) * (1d - $lastTax)
    [decimal]$period11NetInvestment = ($TerminalG / $TerminalR) * $period11Nopat
    [decimal]$period11FCFF = $period11Nopat - $period11NetInvestment
    [decimal]$terminalValue = $period11FCFF / ($Rate - $TerminalG)
    [decimal]$enterpriseValue = $pvForecast + ($terminalValue * $discountFactor)
    [decimal]$equityValue = $enterpriseValue + $ExcessAssets - $Debt
    return $equityValue / $Shares
}

function Get-WeightedFCFFValue {
    param([decimal]$Rate, [decimal]$TerminalR, [decimal]$TerminalG)
    [decimal]$weighted = 0d
    foreach ($scenario in $Scenarios) {
        [decimal]$value = Get-ScenarioFCFFValue $scenario $Rate $TerminalR $TerminalG
        $weighted += [decimal]$scenario.Probability * $value
    }
    return $weighted
}

# Rebased consensus.
$consensus = @(
    [pscustomobject]@{
        Period=1
        Revenue=($ConsensusFY26Revenue*$FirstStubWeight)+($ConsensusFY27Revenue*$SecondStubWeight)
        EPS=($ConsensusFY26EPS*$FirstStubWeight)+($ConsensusFY27EPS*$SecondStubWeight)
    },
    [pscustomobject]@{
        Period=2
        Revenue=($ConsensusFY27Revenue*$FirstStubWeight)+($ConsensusFY28Revenue*$SecondStubWeight)
        EPS=($ConsensusFY27EPS*$FirstStubWeight)+($ConsensusFY28EPS*$SecondStubWeight)
    }
)
foreach ($item in $consensus) { $item | Add-Member -NotePropertyName NetIncome -NotePropertyValue ([decimal]$item.EPS*$Shares) }

# Model period 1 and 2: probability-weighted and modal O2.
$model = @()
for ($i = 0; $i -lt 2; $i++) {
    [decimal]$weightedRevenue = 0d
    [decimal]$weightedNetIncome = 0d
    foreach ($scenario in $Scenarios) {
        $value = Get-IndependentValue $scenario $DiscountRate $ValuationDateNwc $false $false $true
        $weightedRevenue += [decimal]$scenario.Probability * [decimal]$value.Rows[$i].Revenue
        $weightedNetIncome += [decimal]$scenario.Probability * [decimal]$value.Rows[$i].NetIncome
    }
    $o2 = $Scenarios | Where-Object { $_.ID -eq 'O2' }
    $o2Value = Get-IndependentValue $o2 $DiscountRate $ValuationDateNwc $false $false $true
    $model += [pscustomobject]@{
        Period=($i+1)
        WeightedRevenue=$weightedRevenue
        WeightedNetIncome=$weightedNetIncome
        WeightedEPS=($weightedNetIncome/$Shares)
        ModalRevenue=[decimal]$o2Value.Rows[$i].Revenue
        ModalNetIncome=[decimal]$o2Value.Rows[$i].NetIncome
        ModalEPS=([decimal]$o2Value.Rows[$i].NetIncome/$Shares)
    }
}

# Gap decomposition. Future adjusted-to-GAAP basis B cannot be estimated from
# company guidance; margin is therefore the exact residual after B and scale.
$gaps = @()
for ($i = 0; $i -lt 2; $i++) {
    [decimal]$netIncomeGap = [decimal]$consensus[$i].NetIncome - [decimal]$model[$i].ModalNetIncome
    [decimal]$modalNetMargin = [decimal]$model[$i].ModalNetIncome / [decimal]$model[$i].ModalRevenue
    [decimal]$scale = ([decimal]$consensus[$i].Revenue - [decimal]$model[$i].ModalRevenue) * $modalNetMargin
    [decimal]$marginBeforeUnknownBasis = $netIncomeGap - $scale
    $gaps += [pscustomobject]@{ Period=($i+1); Gap=$netIncomeGap; Scale=$scale; MarginBeforeBasis=$marginBeforeUnknownBasis }
}

# Trefis convention bridge, changed cumulatively one convention at a time.
[decimal]$bridgeBase = Get-WeightedOwnerDCF $DiscountRate $false 0d $false 0d $true
[decimal]$bridgeTrefisRate = Get-WeightedOwnerDCF $TrefisRate $false 0d $false 0d $false
[decimal]$bridgeTrefisGrowth = Get-WeightedOwnerDCF $TrefisRate $false 0d $true $TrefisGrowth $false
[decimal]$bridgeTrefisReturn = Get-WeightedOwnerDCF $TrefisRate $true $TrefisReturnOnNewCapital $true $TrefisGrowth $false
[decimal]$bridgeTrefisFCFF = Get-WeightedFCFFValue $TrefisRate $TrefisReturnOnNewCapital $TrefisGrowth

# One-year multiple bridges. These are diagnostics and never feed the DCF.
[decimal]$moschovakisValue = [decimal]$model[0].WeightedEPS * $MoschovakisMultiple
[decimal]$beatingBullModelSharesValue = 0d
foreach ($scenario in $Scenarios) {
    $value = Get-IndependentValue $scenario $DiscountRate $ValuationDateNwc $false $false $true
    [decimal]$multiple = [decimal]$BeatingBullMultiples[$scenario.ID]
    $beatingBullModelSharesValue += [decimal]$scenario.Probability * (([decimal]$value.Rows[0].NetIncome/$Shares) * $multiple)
}
[decimal]$beatingBullOutsideSharesValue = $beatingBullModelSharesValue * ($Shares/$BeatingBullShares)

Write-Output ('CHECK|knownDiscount=' + $knownDiscount.ToString('0.0000000000000000000000000000') + '|PASS')
foreach ($item in $consensus) {
    Write-Output ('CONSENSUS|P' + $item.Period + '|revenue=' + (F2 $item.Revenue) + '|netIncome=' + (F2 $item.NetIncome) + '|eps=' + (F3 $item.EPS))
}
foreach ($item in $model) {
    Write-Output ('MODEL|P' + $item.Period + '|weightedRevenue=' + (F2 $item.WeightedRevenue) + '|weightedNetIncome=' + (F2 $item.WeightedNetIncome) + '|weightedEPS=' + (F3 $item.WeightedEPS) + '|modalRevenue=' + (F2 $item.ModalRevenue) + '|modalNetIncome=' + (F2 $item.ModalNetIncome) + '|modalEPS=' + (F3 $item.ModalEPS))
}
foreach ($item in $gaps) {
    Write-Output ('GAP|P' + $item.Period + '|netIncomeGap=' + (F2 $item.Gap) + '|scale=' + (F2 $item.Scale) + '|marginBeforeUnknownBasis=' + (F2 $item.MarginBeforeBasis))
}
Write-Output ('BRIDGE|base=' + (F2 $bridgeBase) + '|trefisRate=' + (F2 $bridgeTrefisRate) + '|rateEffect=' + (F2 ($bridgeTrefisRate-$bridgeBase)))
Write-Output ('BRIDGE|trefisGrowth=' + (F2 $bridgeTrefisGrowth) + '|growthEffect=' + (F2 ($bridgeTrefisGrowth-$bridgeTrefisRate)))
Write-Output ('BRIDGE|trefisReturn=' + (F2 $bridgeTrefisReturn) + '|returnEffect=' + (F2 ($bridgeTrefisReturn-$bridgeTrefisGrowth)))
Write-Output ('BRIDGE|trefisFCFF=' + (F2 $bridgeTrefisFCFF) + '|fcffEffect=' + (F2 ($bridgeTrefisFCFF-$bridgeTrefisReturn)))
Write-Output ('BRIDGE|moschovakis20x=' + (F2 $moschovakisValue) + '|effect=' + (F2 ($moschovakisValue-$bridgeBase)))
Write-Output ('BRIDGE|beatingBullMultiplesModelShares=' + (F2 $beatingBullModelSharesValue) + '|effect=' + (F2 ($beatingBullModelSharesValue-$bridgeBase)))
Write-Output ('BRIDGE|beatingBull1777Shares=' + (F2 $beatingBullOutsideSharesValue) + '|shareEffect=' + (F2 ($beatingBullOutsideSharesValue-$beatingBullModelSharesValue)))
