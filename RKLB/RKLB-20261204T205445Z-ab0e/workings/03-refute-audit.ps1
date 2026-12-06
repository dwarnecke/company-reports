[CmdletBinding()]
param([switch]$Schedules)

$ErrorActionPreference = 'Stop'
$inputText = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
# Load the frozen driver declarations only. The original valuation code never executes.
$start = $inputText.IndexOf('$inputs = ')
$end = $inputText.IndexOf('if ($Assumption)', $start)
if ($start -lt 0 -or $end -lt 0) { throw 'Unable to identify the original driver declarations.' }
. ([scriptblock]::Create($inputText.Substring($start, $end - $start)))
$cfg = $inputs
$checks = [ordered]@{ Treasury = [decimal]0.0508; ERP = [decimal]0.0462; DaysInFY27 = 365; DaysInFY28 = 366; StubDays = 27; VestedTargetAwards = [decimal]0.612 }
$knownDiscount = [decimal]1 / [decimal]1.10
if ([math]::Abs(121 * $knownDiscount * $knownDiscount - 100) -gt [decimal]0.000000001) { throw 'Discount test failed.' }
if ($cfg.Treasury -ne $checks.Treasury -or $cfg.ERP -ne $checks.ERP) { throw 'Filed discount inputs disagree.' }

function Measure-Tax([decimal]$Ebt, [decimal[]]$Balances, [decimal]$Limit, [decimal]$Minimum) {
    $income = [math]::Max([decimal]0, $Ebt)
    $deduction = [math]::Min($Limit, [math]::Min($Balances[0], [decimal]0.8 * $income))
    $federal = ($income - $deduction) * $cfg.FederalTax
    $credit = [math]::Min($Balances[1], $federal / [decimal]2)
    $Balances[0] -= $deduction
    $Balances[0] += $income - $Ebt
    $Balances[1] -= $credit
    [math]::Max($Minimum, $federal + $cfg.OtherTax * $income - $credit)
}

function Measure-Scenario($Scenario, [int]$Version, [decimal]$RateDelta = 0, [switch]$Unlevered, [switch]$Freeze) {
    $rate = $checks.Treasury + $checks.ERP + $RateDelta
    $g = $cfg.Growth
    $debtShare = $cfg.DebtReported / ($cfg.EquityReported + $cfg.DebtReported - $cfg.CashAndSecurities + $cfg.CashFloor)
    if ($Unlevered) { $debtShare = [decimal]0 }
    $taxRate = $cfg.FederalTax + $cfg.OtherTax
    $cash = $cfg.CashFloor
    $excess = $cfg.CashAndSecurities - $cash + $cfg.PreStub * ($cfg.Q4CashBeforeInterestAndCapex + $cfg.Q4CashInterest - $cfg.Q4Capex)
    $coreDebt = $cfg.DebtReported
    $networkDebt = [decimal]0
    $coreWC = $cfg.StartingNWC + 15 * $cfg.PreStub
    $networkWC = [decimal]0
    $corePlant = $cfg.StartingPPE + $cfg.PreStub * ($cfg.Q4Capex - 12)
    $networkPlant = [decimal]0
    $coreIntangibles = $cfg.StartingIntangibles - 8 * $cfg.PreStub
    $networkIntangibles = [decimal]0
    $netOther = $cfg.EquityReported + $coreDebt - $cfg.CashAndSecurities - $cfg.StartingNWC - $cfg.StartingPPE - $cfg.StartingIntangibles
    $book = $cash + $coreWC + $corePlant + $coreIntangibles + $netOther - $coreDebt
    $coreTaxPool = [decimal[]]@($cfg.CoreNOL, $cfg.CoreCredits)
    $networkTaxPool = [decimal[]]@($cfg.TargetUsableNOL, $cfg.TargetCredits)
    $shares = $cfg.Shares
    $factor = [decimal]1
    $step = [decimal]1 / (1 + $rate)
    $flows = [decimal]0
    $mode = if ($Scenario.Scale) { 'Scale' } else { 'NoScale' }
    $networkMode = if ($Scenario.Protect) { 'Protected' } else { 'Eroded' }
    $networkExposure = if ($Scenario.Protect) { [decimal]1 } else { [decimal]0.68 }
    $networkMaintenance = if ($Scenario.Protect) { [decimal]112 } else { [decimal]103 }
    $lastRevenue = [decimal]0

    $schedule = foreach ($year in 1..10) {
        $i = $year - 1
        $factor *= $step
        $smallLaunch = [decimal]8.5 * $paths.Electron[$i] + 11 * $paths.Haste[$i]
        $smallLaunchCost = [decimal]3.5 * $paths.Electron[$i] + [decimal]5.6 * $paths.Haste[$i] + $paths.LegacyOH[$i]
        $mediumLaunch = $mediumLaunchCost = [decimal]0
        $programDevelopment = [decimal]$paths.FailedDevelopment[$i]
        $programCapex = [decimal]$paths.FailedCapex[$i]
        if ($Scenario.Scale) {
            $ramp = [math]::Max([decimal]0, ([decimal]$i - 3) / 6)
            $flights = $paths.Neutron[$i] + ($cfg.NeutronFlights - 17) * $ramp
            $mediumLaunch = $flights * ($paths.NeutronASP[$i] + ($cfg.NeutronPrice - 59) * $ramp)
            $mediumLaunchCost = $flights * ($paths.NeutronVariable[$i] + ($cfg.NeutronUnit - 34) * $ramp) + $paths.NeutronOH[$i]
            $programCapex = [decimal]$paths.NeutronCapex[$i]
            $programDevelopment = [decimal]$paths.NeutronDevelopment[$i]
            if ($year -eq 1) {
                if ($Version -eq 0) { $programDevelopment -= $mediumLaunchCost }
                $mediumLaunchCost = [decimal]0
            }
        }
        $primeSales = [decimal]$paths[$mode+'Buses'][$i] * $paths[$mode+'BusPrice'][$i]
        $componentSales = [decimal]$paths[$mode+'Merchant'][$i]
        $systems = $primeSales + $componentSales
        $systemsCost = $primeSales * ($cfg.SystemsBuildCost + $paths.PrimeCostPremium[$i]) + $componentSales * ($cfg.SystemsMerchantCost + $paths.MerchantCostPremium[$i]) + $systems * $paths.FactoryOH[$i]
        $coreSales = $smallLaunch + $mediumLaunch + $systems
        $rd = [decimal]$paths.CoreEngineering[$i] + $programDevelopment
        $sga = $coreSales * $paths.Corporate[$i]
        $sbc = $coreSales * ($cfg.CoreSBC + $paths.SBCRate[$i] - [decimal]0.036)
        $coreCapex = $cfg.CoreCapex * ($systems * $paths.CoreCapexRate[$i] + [decimal]0.082 * $smallLaunch + 9 + $programCapex)
        $coreDep = [decimal]0.128 * $corePlant + [decimal]0.06 * $coreCapex
        $coreAmort = [decimal]$paths.CoreAmortization[$i]
        $closingCoreWC = $coreSales * ($cfg.CoreNWC + $paths.WorkingRate[$i] - [decimal]0.08)
        if ($year -eq 1) {
            $stub = [decimal]$checks.StubDays / 92
            $fy27 = [decimal]338 / $checks.DaysInFY27
            $stubCost = (1 - $cfg.Q4GrossMargin) * $stub
            $smallLaunch = $fy27 * $smallLaunch + $cfg.Q4Legacy * $stub
            $systems = $fy27 * $systems + $cfg.Q4Systems * $stub
            $smallLaunchCost = $fy27 * $smallLaunchCost + $cfg.Q4Legacy * $stubCost
            $systemsCost = $fy27 * $systemsCost + $cfg.Q4Systems * $stubCost
            $coreSales = $smallLaunch + $systems
            $rd = $fy27 * $rd + 94 * $stub
            $sga = $fy27 * $sga + ($cfg.Q4Opex - 94 - $cfg.Q4SBC) * $stub
            $sbc = $fy27 * $sbc + $cfg.Q4SBC * $stub
            $coreCapex = $fy27 * $coreCapex + $cfg.Q4Capex * $stub
            $coreDep = $fy27 * $coreDep + ($cfg.Q4DA - 8) * $stub
            $coreAmort = $fy27 * $coreAmort + 8 * $stub
        }
        $coreOperating = $coreSales - ($smallLaunchCost + $mediumLaunchCost + $systemsCost + $rd + $sga + $sbc)
        $networkSales = $networkOperating = $networkDA = $networkAmort = $networkCapex = $closingNetworkWC = [decimal]0
        $dealFlow = $takeOnEquity = $mandatoryPaydown = [decimal]0
        $networkInterest = $networkDebt * $cfg.TargetDebtRate
        if ($Scenario.Merge) {
            $users = $paths[$networkMode+'IoT'][$i] * $paths[$networkMode+'ARPU'][$i] + $paths[$networkMode+'Voice'][$i] * (48 - [decimal]0.15 * $i) + $paths[$networkMode+'Broadband'][$i] * (243 - [decimal]2.5 * $i)
            $networkSales = (12 * $users + $paths[$networkMode+'Other'][$i]) * (1 + ($cfg.NetworkRetention - 1) * ([decimal]$i / 9)) + $paths[$networkMode+'Government'][$i]
            $networkDA = $paths[$networkMode+'DA'][$i] + ($cfg.NetworkFleet - 2350) * $networkExposure * [math]::Max([decimal]0, ([decimal]$i - 4) / 5) / [decimal]17.5
            $networkAmort = [decimal]24
            $networkCapex = $networkMaintenance + $paths.NetworkFleetSpend[$i] * $cfg.NetworkFleet * $networkExposure
            if ($year -eq 10) { $networkCapex = $networkDA + [decimal]0.008 * $networkSales }
            $networkOperating = $networkSales * (1 - [decimal]0.255 - $cfg.NetworkOpex - [decimal]0.044) - 59 - $networkDA
            $closingNetworkWC = [decimal]0.085 * $networkSales
            if ($year -eq 1) {
                $portion = $cfg.CloseFraction
                $shares += $cfg.Collar * $cfg.TargetShares
                $paid = $cfg.CashPrice * $cfg.TargetShares
                $dealFlow = $cfg.TargetExcess - $cfg.ClosingFees - $paid
                $takeOnEquity = $paid + ($shares - $cfg.Shares) * $cfg.CashPrice
                if ($Version -ge 3) {
                    # In the floating collar, the ordinary stock leg has the same dollar value as the cash leg.
                    $takeOnEquity = $paid * 2
                }
                if ($Version -ge 4) {
                    # Vested deferred director units receive the equity award ratio. The floating-collar
                    # cash equivalent doubles the ordinary exchange ratio; no forecast quote is needed.
                    $shares += 2 * $cfg.Collar * $checks.VestedTargetAwards
                    $takeOnEquity += 2 * $cfg.CashPrice * $checks.VestedTargetAwards
                }
                $cash += $cfg.TargetCashFloor
                $networkDebt += $cfg.TargetDebt
                $networkPlant += $cfg.TargetPPE
                $networkIntangibles += $cfg.TargetIntangibles
                $networkWC += $cfg.TargetNWC
                $netOther += $takeOnEquity + $cfg.TargetDebt - ($cfg.TargetCashFloor + $cfg.TargetPPE + $cfg.TargetIntangibles + $cfg.TargetNWC)
                $mandatoryPaydown = -$cfg.SellerNote
                $networkInterest = ($networkDebt - $cfg.SellerNote) * $cfg.TargetDebtRate * $portion
                $networkSales *= $portion
                $networkOperating *= $portion
                $networkDA *= $portion
                $networkAmort *= $portion
                $networkCapex *= $portion
            }
            if ($year -eq 2) { $dealFlow -= 15 }
        }
        $revenue = $coreSales + $networkSales
        $operating = $coreOperating + $networkOperating
        $capex = $coreCapex + $networkCapex
        $da = $coreDep + $coreAmort + $networkDA
        if ($Freeze -and $year -ge 9) {
            $operating = $revenue * $frozen.Margin
            $coreOperating = $operating - $networkOperating
            $capex = $revenue * $frozen.Capex
            $coreCapex = $capex - $networkCapex
            $da = $revenue * $frozen.DA
            $coreDep = $da - $networkDA - $coreAmort
            $closingCoreWC = $revenue * $frozen.WC - $closingNetworkWC
        }
        $closingWC = $closingCoreWC + $closingNetworkWC
        $changeWC = $closingWC - $coreWC - $networkWC
        $coreInterest = $coreDebt * $cfg.CoreDebtRate
        $tax = (Measure-Tax ($coreOperating - $coreInterest) $coreTaxPool 100000 ([decimal]1.5)) + (Measure-Tax ($networkOperating - $networkInterest) $networkTaxPool $cfg.TargetNOLLimit 0)
        $net = $operating - $coreInterest - $networkInterest - $tax
        $other = if ($year -eq 2) { [decimal]11.23 } else { [decimal]0 }
        $investment = $capex + $changeWC + $other - $da
        $coreBorrow = [math]::Max(-$coreDebt, $debtShare * $investment)
        $borrow = $coreBorrow + $mandatoryPaydown
        $ordinaryFlow = $net - $investment + $borrow
        $ownerFlow = $ordinaryFlow + $dealFlow
        $flows += $factor * $ownerFlow
        $coreDebt += $coreBorrow
        $networkDebt += $mandatoryPaydown
        $coreWC = $closingCoreWC
        $networkWC = $closingNetworkWC
        $corePlant += $coreCapex - $coreDep
        $networkPlant += $networkCapex - $networkDA + $networkAmort
        $coreIntangibles -= $coreAmort
        $networkIntangibles -= $networkAmort
        $netOther += $other
        $book += $net - $ordinaryFlow + $takeOnEquity
        $capital = $cash + $closingWC + $corePlant + $networkPlant + $coreIntangibles + $networkIntangibles + $netOther
        $debt = $coreDebt + $networkDebt
        if ([math]::Abs($capital - $debt - $book) -gt [decimal]0.000000001) { throw "Unbalanced $($Scenario.ID) period $year" }
        if ($year -eq 8) { $frozen = @{ Margin=$operating/$revenue; Capex=$capex/$revenue; DA=$da/$revenue; WC=$closingWC/$revenue } }
        $out = [pscustomobject]@{ Year=$year; Revenue=$revenue; EBIT=$operating; Interest=$coreInterest+$networkInterest; Tax=$tax; NI=$net; DA=$da; Capex=$capex; WC=$changeWC; Other=$other; Borrow=$borrow; Deal=$dealFlow; FCFE=$ownerFlow; PV=$factor*$ownerFlow; Capital=$capital; Debt=$debt; Equity=$book; RD=$rd; Growth=$(if($lastRevenue){$revenue/$lastRevenue-1}else{0}); NWC=$closingWC; CoreNOL=$coreTaxPool[0]; TargetNOL=$networkTaxPool[0] }
        $lastRevenue = $revenue
        $out
    }
    $economicReturn = if ($Scenario.Protect) { [math]::Max($cfg.MoatR, $rate) } else { $rate }
    $terminalCoreInterest = $coreDebt * $cfg.CoreDebtRate
    $terminalNetworkInterest = $networkDebt * $cfg.TargetDebtRate
    $terminalOperating = ($coreOperating + $networkOperating) * (1 + $g)
    $terminalNOPAT = $terminalOperating * (1 - $taxRate)
    $terminalNet = ($terminalOperating - $terminalCoreInterest - $terminalNetworkInterest) * (1 - $taxRate)
    $terminalInvestment = $g * $terminalNOPAT / $economicReturn
    $terminalFCFE = $terminalNet - (1 - $debtShare) * $terminalInvestment
    $terminalPV = $factor * $terminalFCFE / ($rate - $g)
    $shield = [decimal]0
    $coreEBT = ($coreOperating - $terminalCoreInterest) * (1 + $g)
    $networkEBT = ($networkOperating - $terminalNetworkInterest) * (1 + $g)
    if ($Version -ge 2) {
        $coreEBT += $g * $terminalCoreInterest
        $networkEBT += $g * $terminalNetworkInterest
    }
    foreach ($unused in 1..40) {
        if (($coreTaxPool[0]+$coreTaxPool[1]) + [int]$Scenario.Merge * ($networkTaxPool[0]+$networkTaxPool[1]) -le 0) { break }
        $factor *= $step
        $coreCashTax = Measure-Tax $coreEBT $coreTaxPool 100000 ([decimal]1.5)
        $shield += $factor * ($coreEBT * $taxRate - $coreCashTax)
        if ($Scenario.Merge) {
            $networkCashTax = Measure-Tax $networkEBT $networkTaxPool $cfg.TargetNOLLimit 0
            $shield += $factor * ($networkEBT * $taxRate - $networkCashTax)
        }
        $coreEBT *= 1 + $g
        $networkEBT *= 1 + $g
    }
    $raw = ($excess + $flows + $terminalPV + $shield) / $shares
    [pscustomobject]@{ ID=$Scenario.ID; P=$Scenario.P; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Rows=$schedule; FlowPV=$flows; EndPV=$terminalPV; Shield=$shield; NOPAT=$terminalNOPAT; Invest=$terminalInvestment; TerminalNI=$terminalNet; TerminalFCFE=$terminalFCFE; R=$economicReturn }
}

$all = @{}
foreach ($version in 0..4) {
    $all[$version] = @($cases | ForEach-Object { Measure-Scenario $_ $version })
}
$recoveryDiscount = [decimal]1
foreach ($year in (1..$cfg.RecoveryYear)) { $recoveryDiscount /= 1 + $checks.Treasury + $checks.ERP }
$recoveryRaw = $recoveryDiscount * ($cfg.RecoveryCash + $cfg.RecoveryAssets - $cfg.RecoveryClaims) / $cfg.Shares
$probability = $defaultP
$weighted = [decimal[]]@(0,0,0,0,0)
$printedWeighted = [decimal]0
$comparison = for ($j=0; $j -lt $cases.Count; $j++) {
    $case = $cases[$j]
    $probability += $case.P
    foreach ($v in 0..4) { $weighted[$v] += $case.P * $all[$v][$j].Value }
    $printedWeighted += $case.P * [math]::Round($all[4][$j].Value, 2)
    [pscustomobject]@{ ID=$case.ID; P=$case.P; Original=$all[0][$j].Value; CorrectRD=$all[1][$j].Value; CorrectShield=$all[2][$j].Value; CorrectPurchase=$all[3][$j].Value; Final=$all[4][$j].Value; Minus100=(Measure-Scenario $case 4 -RateDelta ([decimal]-0.01)).Value; Plus100=(Measure-Scenario $case 4 -RateDelta ([decimal]0.01)).Value; NoBorrow=(Measure-Scenario $case 4 -Unlevered).Value; NoFade=(Measure-Scenario $case 4 -Freeze).Value }
}
if ([math]::Abs($probability - 1) -gt [decimal]0.000000001) { throw 'Invalid total probability.' }
$comparison | ForEach-Object {
    '{0}: base {1:F9}; R&D {2:F9}; tax {3:F9}; PPA {4:F9}; final {5:F9}; sensitivities {6:F6}, {7:F6}, {8:F6}, {9:F6}' -f $_.ID,$_.Original,$_.CorrectRD,$_.CorrectShield,$_.CorrectPurchase,$_.Final,$_.Minus100,$_.Plus100,$_.NoBorrow,$_.NoFade
}
'Default raw: {0:F8}; floored: {1:F2}; probability: {2:F2}' -f $recoveryRaw, [math]::Max([decimal]0, $recoveryRaw), $defaultP
'Weighted versions: {0:F12} / {1:F12} / {2:F12} / {3:F12} / {4:F12}; printed weighted: {5:F8}' -f $weighted[0],$weighted[1],$weighted[2],$weighted[3],$weighted[4],$printedWeighted
'Weighted deltas: {0:+0.000000000000;-0.000000000000} / {1:+0.000000000000;-0.000000000000} / {2:+0.000000000000;-0.000000000000} / {3:+0.000000000000;-0.000000000000}' -f ($weighted[1]-$weighted[0]),($weighted[2]-$weighted[1]),($weighted[3]-$weighted[2]),($weighted[4]-$weighted[3])
$all[4] | ForEach-Object {
    '{0}: explicit PV {1:F5}; terminal PV {2:F5}; finite tax {3:F5}; terminal NOPAT {4:F5}, investment {5:F5}, NI {6:F5}, FCFE {7:F5}, R {8:F4}' -f $_.ID,$_.FlowPV,$_.EndPV,$_.Shield,$_.NOPAT,$_.Invest,$_.TerminalNI,$_.TerminalFCFE,$_.R
    $p1 = $_.Rows[0]
    $p10 = $_.Rows[9]
    '    P1 revenue {0:F5}; EBIT {1:F5}; R&D {2:F5}; NI {3:F5}; FCFE {4:F5}; capital {5:F5}; debt {6:F5}; equity {7:F5}; P5 sales {8:F5}; P10 sales {9:F5}; P10 growth {10:F5}' -f $p1.Revenue,$p1.EBIT,$p1.RD,$p1.NI,$p1.FCFE,$p1.Capital,$p1.Debt,$p1.Equity,$_.Rows[4].Revenue,$p10.Revenue,$p10.Growth
}
foreach ($year in 1..2) {
    $wr=$wn=[decimal]0
    foreach ($case in $all[4]) { $wr += $case.P*$case.Rows[$year-1].Revenue; $wn += $case.P*$case.Rows[$year-1].NI }
    $top = $all[4][0].Rows[$year-1]
    'Period {0}: weighted revenue {1:F8}, NI {2:F8}, EPS {3:F8}; A revenue {4:F8}, NI {5:F8}, EPS {6:F8}' -f $year,$wr,$wn,($wn/$cfg.Shares),$top.Revenue,$top.NI,($top.NI/$cfg.Shares)
}
if ($Schedules) {
    foreach ($outcome in $all[4]) {
        'Outcome ' + $outcome.ID
        $outcome.Rows | ConvertTo-Csv -NoTypeInformation
    }
}
