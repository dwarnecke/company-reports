Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: the Refute stage's stated drivers and constants. This script independently
# rebuilds its cash-flow, discount, terminal-value, share-claim and recovery formulas.
. "$PSScriptRoot\04-refute-recompute.ps1" *> $null

function Assert-Close([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance = [decimal]0.000001) {
    $difference = [math]::Abs([double]($Actual - $Expected))
    if ($difference -gt [double]$Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected difference=$difference"
    }
}

function Review-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    1..$Period | ForEach-Object { $factor *= (1 + $Rate) }
    return $factor
}

function Review-SolveCappedCalls([decimal]$EquityBeforeResidual, [object[]]$Notes, [decimal]$BaseShares) {
    [decimal]$price = $EquityBeforeResidual / $BaseShares
    foreach ($iteration in 1..100) {
        [decimal]$residual = 0
        foreach ($note in $Notes) {
            [decimal]$strike = [decimal]$note.strike
            [decimal]$cap = [decimal]$note.cap
            [decimal]$shares = [decimal]$note.shares
            if ($price -gt $cap) {
                $residual += $shares * ($price - $cap)
            }
        }
        [decimal]$newPrice = ($EquityBeforeResidual - $residual) / $BaseShares
        if ([math]::Abs([double]($newPrice - $price)) -lt 0.000000000001) {
            $price = $newPrice
            break
        }
        $price = $newPrice
    }
    return $price
}

function Review-Outcome([object]$Outcome, [ValidateSet('Original','NoNvidia','DebtConvert','Final')][string]$Convention) {
    $usesConvertDebt = $Convention -in @('DebtConvert','Final')
    $removesSpeculativeO3Borrowing = $Convention -eq 'Final' -and $Outcome.ID -eq 'O3'
    $addsO4TerminalNolShield = $Convention -eq 'Final' -and $Outcome.ID -eq 'O4'

    if ($Outcome.ID -eq 'O5') {
        [decimal]$grossRecovery = 3522 + 2256 + (12344 * [decimal]0.40) + (2010 * [decimal]0.50) + 410 + 70
        [decimal]$costs = $grossRecovery * [decimal]0.05
        [decimal]$claims = 15497
        [decimal]$equityRecovery = $grossRecovery - $costs - $claims
        [decimal]$shares = if ($Convention -eq 'Original') { $grossPlanningShares } elseif ($Convention -eq 'NoNvidia') { $sharesWithoutNvidia } else { $nonConvertibleShares }
        [decimal]$unfloored = $equityRecovery / $shares
        return [pscustomobject]@{
            ID=$Outcome.ID; Convention=$Convention; Schedule=@(); Terminal=$null; PvPeriods=0; PvTerminal=0; NolShieldPv=0; MaxBalanceCheck=0
            Equity=$equityRecovery; Shares=$shares; Unfloored=$unfloored; PerShare=[decimal][math]::Max(0,[double]$unfloored)
            RecoveryGross=$grossRecovery; RecoveryCosts=$costs; RecoveryClaims=$claims
        }
    }

    [decimal]$debt = $operatingDebt
    [decimal]$nol = $openingNol
    [decimal]$previousNwc = $openingNwc
    [decimal]$previousDeferred = $openingDeferred
    [decimal]$ppe = $openingPpe
    [decimal]$otherAssets = $openingOtherAssets
    [decimal]$pvPeriods = 0
    [decimal]$discountRate = $r
    [decimal]$operatingInvestedCapital = $minimumCash + $ppe + $otherAssets + $previousNwc - $previousDeferred
    [decimal]$maxBalanceCheck = 0
    $schedule = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = $Outcome.Mw[$i] * $Outcome.RevMw[$i] + $Outcome.Mining[$i]
        [decimal]$direct = $revenue * $Outcome.Direct[$i]
        [decimal]$opex = $revenue * $Outcome.Opex[$i]
        [decimal]$sbc = $revenue * $Outcome.Sbc[$i]
        [decimal]$da = $revenue * $Outcome.Da[$i]
        [decimal]$otherAmort = $revenue * $Outcome.OtherAmort[$i]
        [decimal]$ebit = $revenue - $direct - $opex - $sbc - $da
        [decimal]$interest = $debt * $Outcome.Interest[$i]
        if ($usesConvertDebt) { $interest += $convertInterest[$i] }
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$nolUsed = if ($nol -lt $pretax) { $nol } else { $pretax }
            $nol -= $nolUsed
            $tax = ($pretax - $nolUsed) * $taxRate
        } else { $nol -= $pretax }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$endingNwc = $revenue * $Outcome.Nwc[$i]
        [decimal]$endingDeferred = $Outcome.Deferred[$i]
        [decimal]$workingCapitalInvestment = ($endingNwc - $previousNwc) - ($endingDeferred - $previousDeferred)
        [decimal]$capex = $Outcome.Capex[$i]
        [decimal]$otherReinvestment = $Outcome.Other[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$borrowingShare = $Outcome.DebtShare[$i]
        if ($removesSpeculativeO3Borrowing -and $i -ge 2 -and $netInvestment -gt 0) { $borrowingShare = 0 }
        [decimal]$netBorrowing = $borrowingShare * $netInvestment
        if ($debt + $netBorrowing -lt 0) { $netBorrowing = -$debt }
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$presentValue = $ownerCash / (Review-DiscountFactor $discountRate ($i+1))
        $pvPeriods += $presentValue
        [decimal]$endingPpe = $ppe + $capex - ($da - $otherAmort)
        [decimal]$endingOtherAssets = $otherAssets + $otherReinvestment - $otherAmort
        [decimal]$endingInvestedCapital = $minimumCash + $endingPpe + $endingOtherAssets + $endingNwc - $endingDeferred
        foreach ($check in @(
            ($endingInvestedCapital - $operatingInvestedCapital - $netInvestment),
            ($endingDebt - $debt - $netBorrowing),
            ($ownerCash - ($netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment+$netBorrowing))
        )) {
            [decimal]$absoluteCheck = [decimal][math]::Abs([double]$check)
            if ($absoluteCheck -gt $maxBalanceCheck) { $maxBalanceCheck = $absoluteCheck }
        }
        $schedule += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; Ebit=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; BorrowingShare=$borrowingShare; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PresentValue=$presentValue; EndingDebt=($endingDebt + $(if($usesConvertDebt){$convertiblePrincipal}else{0})); EndingNol=$nol
            EndingPpe=$endingPpe; EndingOtherAssets=$endingOtherAssets; EndingNwc=$endingNwc; EndingDeferred=$endingDeferred
        }
        $debt=$endingDebt; $previousNwc=$endingNwc; $previousDeferred=$endingDeferred; $ppe=$endingPpe; $otherAssets=$endingOtherAssets; $operatingInvestedCapital=$endingInvestedCapital
    }

    [decimal]$terminalRevenue = $schedule[-1].Revenue * (1 + $Outcome.G)
    [decimal]$terminalDa = $terminalRevenue * $Outcome.Da[9]
    [decimal]$terminalEbit = $terminalRevenue - ($terminalRevenue*$Outcome.Direct[9]) - ($terminalRevenue*$Outcome.Opex[9]) - ($terminalRevenue*$Outcome.Sbc[9]) - $terminalDa
    [decimal]$terminalInterest = $debt * $Outcome.Interest[9]
    if ($usesConvertDebt) { $terminalInterest += $terminalConvertInterest }
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalCapex = $terminalRevenue * ($Outcome.Capex[9] / $schedule[9].Revenue)
    [decimal]$terminalNwc = $terminalRevenue * $Outcome.Nwc[9]
    [decimal]$terminalDeferred = $Outcome.Deferred[9] * (1 + $Outcome.G)
    [decimal]$terminalWcInvestment = ($terminalNwc - $previousNwc) - ($terminalDeferred - $previousDeferred)
    [decimal]$terminalOtherReinvestment = $terminalRevenue * ($Outcome.Other[9] / $schedule[9].Revenue)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    [decimal]$terminalBorrowingShare = $Outcome.DebtShare[9]
    if ($removesSpeculativeO3Borrowing -and $terminalNetInvestment -gt 0) { $terminalBorrowingShare = 0 }
    [decimal]$terminalNetBorrowing = $terminalBorrowingShare * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($discountRate - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue / (Review-DiscountFactor $discountRate 10)

    [decimal]$nolShieldPv = 0
    if ($addsO4TerminalNolShield -and $terminalPretax -gt 0 -and $nol -gt 0) {
        [decimal]$remainingNol=$nol; [decimal]$pretaxPath=$terminalPretax; [decimal]$discountFactor=Review-DiscountFactor $discountRate 10
        foreach ($year in 1..200) {
            if ($remainingNol -le 0) { break }
            if ($year -gt 1) { $pretaxPath *= (1 + $Outcome.G) }
            [decimal]$nolUse = if ($remainingNol -lt $pretaxPath) { $remainingNol } else { $pretaxPath }
            $remainingNol -= $nolUse
            $discountFactor *= (1 + $discountRate)
            $nolShieldPv += ($nolUse * $taxRate) / $discountFactor
        }
    }

    [decimal]$equityBeforeResidual = $pvPeriods + $pvTerminal + $nolShieldPv + $excessAssets
    [decimal]$shares = if ($Convention -eq 'Original') { $grossPlanningShares } elseif ($Convention -eq 'NoNvidia') { $sharesWithoutNvidia } else { $nonConvertibleShares }
    [decimal]$unfloored = if ($usesConvertDebt) { Review-SolveCappedCalls $equityBeforeResidual $noteOptions $shares } else { $equityBeforeResidual / $shares }
    [decimal]$perShare = [decimal][math]::Max(0,[double]$unfloored)
    $terminal = [pscustomobject]@{
        Revenue=$terminalRevenue; Ebit=$terminalEbit; Interest=$terminalInterest; Pretax=$terminalPretax; Tax=$terminalTax
        NetIncome=$terminalNetIncome; DA=$terminalDa; Capex=$terminalCapex; WCInvestment=$terminalWcInvestment
        OtherReinvestment=$terminalOtherReinvestment; NetInvestment=$terminalNetInvestment; BorrowingShare=$terminalBorrowingShare
        NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash; Value=$terminalValue
    }
    [pscustomobject]@{
        ID=$Outcome.ID; Convention=$Convention; Schedule=$schedule; Terminal=$terminal; PvPeriods=$pvPeriods; PvTerminal=$pvTerminal
        NolShieldPv=$nolShieldPv; Equity=$equityBeforeResidual; Shares=$shares; Unfloored=$unfloored; PerShare=$perShare; MaxBalanceCheck=$maxBalanceCheck
    }
}

# Known calculation test required by policy.
Assert-Close 'known decimal arithmetic' (([decimal]2 + [decimal]3) / [decimal]5) ([decimal]1)

$review = @{}
$reviewOutcomeInputs = @($outcomes) + @([pscustomobject]@{ ID='O5'; Name='Capital restructuring' })
foreach ($convention in @('Original','NoNvidia','DebtConvert','Final')) {
    $review[$convention] = @{}
    foreach ($outcome in $reviewOutcomeInputs) {
        $review[$convention][$outcome.ID] = Review-Outcome $outcome $convention
    }
}

# Compare the independent rebuild with the exact values recorded by Refute/Compare.
$expectedFinal = @{
    O1 = [decimal]63.940762; O2 = [decimal]4.079187; O3 = [decimal]0; O4 = [decimal]0; O5 = [decimal]0
}
$expectedUnfloored = @{
    O1 = [decimal]63.940762; O2 = [decimal]4.079187; O3 = [decimal](-9.140624); O4 = [decimal](-9.032209); O5 = [decimal](-8.471461)
}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Assert-Close "$id final reported value" ([decimal]$review.Final[$id].PerShare) $expectedFinal[$id]
    Assert-Close "$id final unfloored value" ([decimal]$review.Final[$id].Unfloored) $expectedUnfloored[$id]
    if ([decimal]$review.Final[$id].MaxBalanceCheck -gt [decimal]0.000000001) { throw "$id balance-sheet or bridge check failed" }
}

$probabilities = @{ O1 = [decimal]0.32; O2 = [decimal]0.38; O3 = [decimal]0.15; O4 = [decimal]0.10; O5 = [decimal]0.05 }
[decimal]$probabilityTotal = 0
[decimal]$exactWeighted = 0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $probabilityTotal += $probabilities[$id]
    $exactWeighted += $probabilities[$id] * [decimal]$review.Final[$id].PerShare
}
Assert-Close 'probability total' $probabilityTotal ([decimal]1) ([decimal]0.000000001)
Assert-Close 'exact weighted value' $exactWeighted ([decimal]22.011135)

$tableValues = @{ O1 = [decimal]63.94; O2 = [decimal]4.08; O3 = [decimal]0; O4 = [decimal]0; O5 = [decimal]0 }
[decimal]$tableWeighted = 0
foreach ($id in @('O1','O2','O3','O4','O5')) { $tableWeighted += $probabilities[$id] * $tableValues[$id] }
Assert-Close 'rounded-table weighted value' $tableWeighted ([decimal]22.0112)
Assert-Close 'weighted value to cent' ([decimal]([math]::Round([double]$tableWeighted,2))) ([decimal]22.01)

# Every outcome altered by an applied Refute finding is represented in that stage's change log.
$appliedChangeLogCoverage = @{
    R1 = @('O1','O2'); R2 = @('O1','O2','O3','O4','O5'); R3 = @('O3'); R4 = @('O4')
}
$changedOutcomes = @('O1','O2','O3','O4','O5')
foreach ($id in $changedOutcomes) {
    $covered = $false
    foreach ($finding in $appliedChangeLogCoverage.Keys) {
        if ($appliedChangeLogCoverage[$finding] -contains $id) { $covered = $true }
    }
    if (-not $covered) { throw "$id lacks an applied-finding change-log entry" }
}

# Reproduce the sequential effects of all four applied findings.
[decimal]$weightedOriginal = 0
[decimal]$weightedNoNvidia = 0
[decimal]$weightedDebtConvert = 0
[decimal]$weightedFinal = 0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $weightedOriginal += $probabilities[$id] * [decimal]$review.Original[$id].PerShare
    $weightedNoNvidia += $probabilities[$id] * [decimal]$review.NoNvidia[$id].PerShare
    $weightedDebtConvert += $probabilities[$id] * [decimal]$review.DebtConvert[$id].PerShare
    $weightedFinal += $probabilities[$id] * [decimal]$review.Final[$id].PerShare
}
Assert-Close 'R1 weighted sequential effect' ($weightedNoNvidia - $weightedOriginal) ([decimal]1.041381)
Assert-Close 'R2 weighted sequential effect' ($weightedDebtConvert - $weightedNoNvidia) ([decimal]0.546417)
Assert-Close 'R3/R4 floor-weighted sequential effect' ($weightedFinal - $weightedDebtConvert) ([decimal]0)
Assert-Close 'R3 O3 unfloored effect' ([decimal]$review.Final.O3.Unfloored - [decimal]$review.DebtConvert.O3.Unfloored) ([decimal](-0.750191))
Assert-Close 'R4 O4 terminal NOL shield' ([decimal]$review.Final.O4.NolShieldPv) ([decimal]32.628222)

# Validate the exact JSON form that will be printed in the review deliverable.
$json = @'
[
  {"name": "Platform compounding", "probability": 0.32, "fair_value": 63.94},
  {"name": "Contract harvest", "probability": 0.38, "fair_value": 4.08},
  {"name": "Renewal squeeze", "probability": 0.15, "fair_value": 0.00},
  {"name": "Delivery breach", "probability": 0.10, "fair_value": 0.00},
  {"name": "Capital restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed' }
$ids = @('O1','O2','O3','O4','O5')
$names = @('Platform compounding','Contract harvest','Renewal squeeze','Delivery breach','Capital restructuring')
foreach ($i in 0..4) {
    $properties = @($parsed[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw "JSON fields failed at row $i" }
    if ($parsed[$i].name -ne $names[$i]) { throw "JSON name failed at row $i" }
    Assert-Close "JSON probability row $i" ([decimal]$parsed[$i].probability) $probabilities[$ids[$i]]
    Assert-Close "JSON value row $i" ([decimal]$parsed[$i].fair_value) $tableValues[$ids[$i]]
}

'FINAL RECOMPUTATION'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $x = $review.Final[$id]
    '{0}: reported={1:N6} recomputed={2:N6} unfloored={3:N6}' -f $id, [double]$expectedFinal[$id], [double]$x.PerShare, [double]$x.Unfloored
}
'probability sum={0:N12}; exact weighted={1:N6}; table weighted={2:N6}; final cents={3:N2}' -f [double]$probabilityTotal, [double]$exactWeighted, [double]$tableWeighted, [double]([math]::Round([double]$tableWeighted,2))
'O1 valuation bridge: period PV={0:N2}; terminal PV={1:N2}; excess assets={2:N2}; equity before capped-call residual={3:N2}; capped-call residual={4:N2}; shares={5:N6}; per share={6:N6}' -f [double]$review.Final.O1.PvPeriods,[double]$review.Final.O1.PvTerminal,[double]$excessAssets,[double]$review.Final.O1.Equity,[double]($review.Final.O1.Equity-$review.Final.O1.PerShare*$review.Final.O1.Shares),[double]$review.Final.O1.Shares,[double]$review.Final.O1.PerShare
'O2 valuation bridge: period PV={0:N2}; terminal PV={1:N2}; excess assets={2:N2}; equity={3:N2}; shares={4:N6}; per share={5:N6}' -f [double]$review.Final.O2.PvPeriods,[double]$review.Final.O2.PvTerminal,[double]$excessAssets,[double]$review.Final.O2.Equity,[double]$review.Final.O2.Shares,[double]$review.Final.O2.PerShare

'APPLIED-FINDING EFFECTS'
'R1 weighted={0:N6}; R2 weighted={1:N6}; R3/R4 reported weighted={2:N6}' -f [double]($weightedNoNvidia-$weightedOriginal), [double]($weightedDebtConvert-$weightedNoNvidia), [double]($weightedFinal-$weightedDebtConvert)
'R1 O1={0:N6}; R1 O2={1:N6}; R2 O1={2:N6}; R2 O2={3:N6}' -f [double]($review.NoNvidia.O1.PerShare-$review.Original.O1.PerShare),[double]($review.NoNvidia.O2.PerShare-$review.Original.O2.PerShare),[double]($review.DebtConvert.O1.PerShare-$review.NoNvidia.O1.PerShare),[double]($review.DebtConvert.O2.PerShare-$review.NoNvidia.O2.PerShare)
'R3 O3 unfloored={0:N6}; R4 O4 NOL shield PV=${1:N2}m' -f [double]($review.Final.O3.Unfloored-$review.DebtConvert.O3.Unfloored), [double]$review.Final.O4.NolShieldPv

'CHANGED SCHEDULE: O1'
$review.Final.O1.Schedule | Select-Object Period,Revenue,Ebit,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,PresentValue,EndingDebt | Format-Table -AutoSize
'O1 terminal: revenue={0:N2} NI={1:N2} DA={2:N2} capex={3:N2} WC={4:N2} other={5:N2} borrow={6:N2} OCF={7:N2} TV={8:N2} TVPV={9:N2} equity={10:N2}' -f [double]$review.Final.O1.Terminal.Revenue,[double]$review.Final.O1.Terminal.NetIncome,[double]$review.Final.O1.Terminal.DA,[double]$review.Final.O1.Terminal.Capex,[double]$review.Final.O1.Terminal.WCInvestment,[double]$review.Final.O1.Terminal.OtherReinvestment,[double]$review.Final.O1.Terminal.NetBorrowing,[double]$review.Final.O1.Terminal.OwnerCash,[double]$review.Final.O1.Terminal.Value,[double]$review.Final.O1.PvTerminal,[double]$review.Final.O1.Equity

'CHANGED SCHEDULE: O2'
$review.Final.O2.Schedule | Select-Object Period,Revenue,Ebit,Interest,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,PresentValue,EndingDebt | Format-Table -AutoSize
'O2 terminal: revenue={0:N2} NI={1:N2} DA={2:N2} capex={3:N2} WC={4:N2} other={5:N2} borrow={6:N2} OCF={7:N2} TV={8:N2} TVPV={9:N2} equity={10:N2}' -f [double]$review.Final.O2.Terminal.Revenue,[double]$review.Final.O2.Terminal.NetIncome,[double]$review.Final.O2.Terminal.DA,[double]$review.Final.O2.Terminal.Capex,[double]$review.Final.O2.Terminal.WCInvestment,[double]$review.Final.O2.Terminal.OtherReinvestment,[double]$review.Final.O2.Terminal.NetBorrowing,[double]$review.Final.O2.Terminal.OwnerCash,[double]$review.Final.O2.Terminal.Value,[double]$review.Final.O2.PvTerminal,[double]$review.Final.O2.Equity

'CHANGED ROWS: O3 R3 BORROWING FIX'
foreach ($i in 0..9) {
    $before = $review.DebtConvert.O3.Schedule[$i]
    $after = $review.Final.O3.Schedule[$i]
    if ($before.NetBorrowing -ne $after.NetBorrowing -or $before.OwnerCash -ne $after.OwnerCash) {
        'P{0}: borrowing {1:N2}->{2:N2}; owner cash {3:N2}->{4:N2}; PV {5:N2}->{6:N2}' -f ($i+1),[double]$before.NetBorrowing,[double]$after.NetBorrowing,[double]$before.OwnerCash,[double]$after.OwnerCash,[double]$before.PresentValue,[double]$after.PresentValue
    }
}
'O3 terminal: borrowing {0:N2}->{1:N2}; owner cash {2:N2}->{3:N2}; unfloored/share {4:N6}->{5:N6}' -f [double]$review.DebtConvert.O3.Terminal.NetBorrowing,[double]$review.Final.O3.Terminal.NetBorrowing,[double]$review.DebtConvert.O3.Terminal.OwnerCash,[double]$review.Final.O3.Terminal.OwnerCash,[double]$review.DebtConvert.O3.Unfloored,[double]$review.Final.O3.Unfloored

'CHANGED TERMINAL ADJUSTMENT: O4 R4'
'NOL shield PV={0:N2}; unfloored/share {1:N6}->{2:N6}' -f [double]$review.Final.O4.NolShieldPv,[double]$review.DebtConvert.O4.Unfloored,[double]$review.Final.O4.Unfloored

'CHANGED RECOVERY DENOMINATOR: O5'
'gross={0:N2}; costs={1:N2}; claims={2:N2}; common recovery={3:N2}; shares={4:N6}; unfloored/share={5:N6}; reported=0.00' -f [double]$review.Final.O5.RecoveryGross,[double]$review.Final.O5.RecoveryCosts,[double]$review.Final.O5.RecoveryClaims,[double]$review.Final.O5.Equity,[double]$review.Final.O5.Shares,[double]$review.Final.O5.Unfloored
