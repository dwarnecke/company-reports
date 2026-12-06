$ErrorActionPreference = 'Stop'

# MarketScreener, Boeing Finances, read 2026-11-30. USD billions.
# Keep this forecast data in the consensus diagnostic only.
$consensusQ4 = @{ Revenue=[decimal]25.577; Income=[decimal]-0.5919; EBIT=[decimal]-0.02061
                 Pretax=[decimal]-0.4884; Interest=[decimal]0.588 }
$consensus2027 = @{ Revenue=[decimal]109.274; Income=[decimal]1.776; EBIT=[decimal]3.478
                   Pretax=[decimal]2.255; Interest=[decimal]2.190; FCF=[decimal]3.646; Capex=[decimal]4.995 }
$consensus2028 = @{ Revenue=[decimal]121.812; Income=[decimal]5.196; EBIT=[decimal]7.498
                   Pretax=[decimal]5.836; Interest=[decimal]2.029; FCF=[decimal]6.685; Capex=[decimal]4.047 }
$consensus2026FCF = [decimal]2.109
$consensus2026Capex = [decimal]4.009

# Public outside valuation conventions. Assumption-only bridge inputs are
# labeled separately. The diagnostic calculations never modify stage 04.
$swsRate = [decimal]0.0895
$swsFinalYearFCF = [decimal]23.0
$swsTerminalValue = [decimal]474.1
$swsGrowth = [decimal]::Round(($swsRate*$swsTerminalValue-$swsFinalYearFCF)/($swsTerminalValue+$swsFinalYearFCF),4)
$swsBasicShareProxy = [decimal]0.792449940
$morningstarFadeYears = 10
$stockRoverYears = 5
$moschovakisRate = [decimal]0.07
$moschovakisExitMultiple = [decimal]24
$moschovakisShares = [decimal]0.780
$jefferiesCashYield = [decimal]0.036

# Reuse the refute calculations and their authoritative operating drivers.
$refuteOutput = . "$PSScriptRoot\04-refute-recompute.ps1"
$discountCheck = ([decimal]1 + [decimal]0.10) * ([decimal]1 + [decimal]0.10)
Check-Equal ([decimal]::Round([decimal]100 / $discountCheck, 4)) ([decimal]82.6446) 'Compare decimal check'

$consensusQ4.FCF = $consensus2026FCF - ($filingFlows.CFO[1]-$filingFlows.Capex[1])
$consensusQ4.Capex = $consensus2026Capex - $filingFlows.Capex[1]
$p1 = @{}
$p2 = @{}
foreach ($variable in $consensusQ4.Keys) {
    $p1[$variable] = ([decimal]1-$stubCashFlowFraction)*$consensusQ4[$variable] +
                     [decimal]11*$consensus2027[$variable]/[decimal]12
    $p2[$variable] = ($consensus2027[$variable] + [decimal]11*$consensus2028[$variable])/[decimal]12
}
$rebasedConsensus = @($p1,$p2)
$goingConcernWeight = [decimal]1 - $distressProbability
$distressContribution = $distressProbability * [math]::Max([decimal]0,$newDistress)

for ($period=0; $period -lt $rebasedConsensus.Count; $period++) {
    $consensus = $rebasedConsensus[$period]
    $likely = $result.A.Rows[$period]
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in $driverSets.Keys) {
        $p = $driverSets[$id].p / $goingConcernWeight
        $weightedRevenue += $p * $result[$id].Rows[$period].Revenue
        $weightedIncome += $p * $result[$id].Rows[$period].NetIncome
    }
    $incomeGap = $consensus.Income - $likely.NetIncome
    $scale = ($consensus.Revenue-$likely.Revenue)*($likely.NetIncome/$likely.Revenue)
    $aggregateOtherIncome = $consensus.Pretax - $consensus.EBIT + $consensus.Interest
    $aFreeCashFlow = $likely.OwnerCash - $likely.Borrow + $likely.OtherInv +
                     $likely.Revenue*$stockCostRate + $annualMinorityEarnings
    if ($period -eq 0) { $aFreeCashFlow += $annualPreferredDividend }
    Write-Output ('P{0} consensus {1:F6} {2:F6} {3:F6}; weighted going concern {4:F6} {5:F6} {6:F6}; A {7:F6} {8:F6} {9:F6}' -f ($period+1),$consensus.Revenue,$consensus.Income,($consensus.Income/$shares),$weightedRevenue,$weightedIncome,($weightedIncome/$shares),$likely.Revenue,$likely.NetIncome,($likely.NetIncome/$shares))
    Write-Output ('P{0} income gap {1:F6}; scale {2:F6}; unidentified basis plus margin {3:F6}' -f ($period+1),$incomeGap,$scale,($incomeGap-$scale))
    Write-Output ('P{0} consensus EBIT {1:F6}, A EBIT {2:F6}; aggregate-implied other pretax income {3:F6}; CFO-capex proxy consensus {4:F6} A {5:F6}; capex consensus {6:F6} A {7:F6}' -f ($period+1),$consensus.EBIT,$likely.EBIT,$aggregateOtherIncome,$consensus.FCF,$aFreeCashFlow,$consensus.Capex,$likely.Capex)
}

function Get-OwnerDiagnostic {
    param([decimal]$Discount, [decimal]$TerminalGrowth=-1, [switch]$LastYearCash,
          [switch]$RemoveExcess, [decimal]$Denominator=$shares,
          [decimal]$ExitMultiple=0, [switch]$ExitOnly,
          [decimal]$CashYield=0, [switch]$ReportedCash, [int]$Horizon=10)

    $weighted = $distressContribution
    foreach ($id in $driverSets.Keys) {
        $case = $result[$id]
        $drivers = $driverSets[$id]
        $growth = $TerminalGrowth
        if ($growth -lt 0) { $growth = $drivers.g }
        $cashPV = [decimal]0
        $factor = [decimal]1
        for ($i=0; $i -lt $Horizon; $i++) {
            $row = $case.Rows[$i]
            $factor *= [decimal]1 + $Discount
            $cashPV += $row.OwnerCash / $factor
        }
        $last = $case.Rows[$Horizon-1]
        $increase = [decimal]1 + $growth
        $nopat = $last.EBIT * $increase * ([decimal]1-$taxRate)
        $netInvestment = $growth/$drivers.R*$nopat
        $debtAdvance = $leverage*$netInvestment
        $cashBeforeInterest = $nopat - $annualMinorityEarnings*$increase - $netInvestment + $debtAdvance
        $afterTaxDebtCost = $drivers.dr[9] * ([decimal]1-$taxRate)
        $interestPV = $afterTaxDebtCost * ($last.Debt/$Discount + $debtAdvance/($Discount*($Discount-$growth)))
        $terminal = $cashBeforeInterest/($Discount-$growth) - $interestPV
        if ($LastYearCash) { $terminal = $last.OwnerCash*$increase/($Discount-$growth) }
        if ($ExitMultiple -gt 0) { $terminal = $last.NetIncome*$ExitMultiple }
        if ($CashYield -gt 0) {
            $measure = $last.OwnerCash
            if ($ReportedCash) {
                $measure += -$last.Borrow + $last.OtherInv + $last.Revenue*$stockCostRate + $annualMinorityEarnings
            }
            $terminal = $measure/$CashYield
        }
        if ($ExitOnly) { $cashPV = [decimal]0 }
        $equity = $cashPV + $terminal/$factor
        if (-not $RemoveExcess) { $equity += $excess }
        $weighted += $drivers.p * [math]::Max([decimal]0,$equity/$Denominator)
    }
    $weighted
}

function Get-FirmDiagnostic {
    param([int]$Horizon=10, [int]$RonicFade=0)

    $weighted = $distressContribution
    foreach ($id in $driverSets.Keys) {
        $case = $result[$id]
        $drivers = $driverSets[$id]
        $growth = $drivers.g
        $factor = [decimal]1
        $cashPV = [decimal]0
        $minorityPV = [decimal]0
        $remaining = $creditBudget
        for ($i=0; $i -lt $Horizon; $i++) {
            $row = $case.Rows[$i]
            $grossTax = [math]::Max($taxFloor,$row.EBIT*$taxRate)
            $annualLimit = [math]::Min($creditLimits[$i],[math]::Max([decimal]0,$row.EBIT*[decimal]0.16))
            $shield = [math]::Min($remaining,[math]::Min($annualLimit,$grossTax-$taxFloor))
            $remaining -= $shield
            $factor *= [decimal]1 + $rate
            $cashPV += ($row.EBIT-$grossTax+$shield-$row.NetInv)/$factor
            $minorityPV += $annualMinorityEarnings/$factor
        }
        $nopat = $case.Rows[$Horizon-1].EBIT * ([decimal]1-$taxRate)
        $minority = $annualMinorityEarnings
        $investmentReturn = $drivers.R
        if ($RonicFade -gt 0) {
            # Ten years with a linear fade is a diagnostic midpoint path.
            # Preserve the published requirement of zero excess returns in perpetuity.
            for ($j=1; $j -le $RonicFade; $j++) {
                $investmentReturn = $drivers.R + ($rate-$drivers.R)*[decimal]$j/[decimal]$RonicFade
                $nopat *= [decimal]1 + $growth
                $minority *= [decimal]1 + $growth
                $factor *= [decimal]1 + $rate
                $cashPV += ($nopat - ($growth/$investmentReturn)*$nopat)/$factor
                $minorityPV += $minority/$factor
            }
        }
        $cashPV += $nopat*([decimal]1+$growth)*([decimal]1-$growth/$investmentReturn)/(($rate-$growth)*$factor)
        $minorityPV += $minority*([decimal]1+$growth)/(($rate-$growth)*$factor)
        # Deduct booked funding debt, plus the modeled cash claim of minority
        # holders and the remaining preferred dividend. The common denominator
        # already includes assumed preferred conversion.
        $preferredPV = $annualPreferredDividend/([decimal]1+$rate)
        $equity = $cashPV + $excess - $debtAtDate - $minorityPV - $preferredPV
        $weighted += $drivers.p * [math]::Max([decimal]0,$equity/$shares)
    }
    $weighted
}

function Write-BridgeStep {
    param([string]$Label,[decimal]$Before,[decimal]$After)
    Write-Output ('{0}: {1:F6} to {2:F6}, delta {3:F6}' -f $Label,$Before,$After,($After-$Before))
}

$control = Get-OwnerDiagnostic -Discount $rate
Check-Equal $control $weightedNew 'Refuted base bridge control' ([decimal]0.00000001)
Write-Output ('Base {0:F8}' -f $control)

$firm = Get-FirmDiagnostic
$firmWithFade = Get-FirmDiagnostic -RonicFade $morningstarFadeYears
Write-BridgeStep 'Morningstar firm cash flows at the same numeric rate' $control $firm
Write-BridgeStep 'Morningstar fade to the same numeric rate' $firm $firmWithFade

$firmFiveYears = Get-FirmDiagnostic -Horizon $stockRoverYears
Write-BridgeStep 'Stock Rover firm cash flow convention at the same numeric rate' $control $firm
Write-BridgeStep 'Stock Rover five projected flows proxy' $firm $firmFiveYears

$rateStep = Get-OwnerDiagnostic -Discount $swsRate
$growthStep = Get-OwnerDiagnostic -Discount $swsRate -TerminalGrowth $swsGrowth
$terminalStep = Get-OwnerDiagnostic -Discount $swsRate -TerminalGrowth $swsGrowth -LastYearCash
$excessStep = Get-OwnerDiagnostic -Discount $swsRate -TerminalGrowth $swsGrowth -LastYearCash -RemoveExcess
$shareStep = Get-OwnerDiagnostic -Discount $swsRate -TerminalGrowth $swsGrowth -LastYearCash -RemoveExcess -Denominator $swsBasicShareProxy
Write-BridgeStep 'Simply Wall St discount rate' $control $rateStep
Write-BridgeStep 'Simply Wall St perpetual growth proxy' $rateStep $growthStep
Write-BridgeStep 'Simply Wall St terminal cash convention' $growthStep $terminalStep
Write-BridgeStep 'Simply Wall St standalone excess assets' $terminalStep $excessStep
Write-BridgeStep 'Simply Wall St near-basic common share proxy' $excessStep $shareStep

$rateStep = Get-OwnerDiagnostic -Discount $moschovakisRate
$exitStep = Get-OwnerDiagnostic -Discount $moschovakisRate -ExitMultiple $moschovakisExitMultiple
$noInterimStep = Get-OwnerDiagnostic -Discount $moschovakisRate -ExitMultiple $moschovakisExitMultiple -ExitOnly
$noExcessStep = Get-OwnerDiagnostic -Discount $moschovakisRate -ExitMultiple $moschovakisExitMultiple -ExitOnly -RemoveExcess
$shareStep = Get-OwnerDiagnostic -Discount $moschovakisRate -ExitMultiple $moschovakisExitMultiple -ExitOnly -RemoveExcess -Denominator $moschovakisShares
Write-BridgeStep 'Moschovakis discount rate' $control $rateStep
Write-BridgeStep 'Moschovakis terminal earnings multiple' $rateStep $exitStep
Write-BridgeStep 'Moschovakis disposition proceeds only' $exitStep $noInterimStep
Write-BridgeStep 'Moschovakis standalone excess assets' $noInterimStep $noExcessStep
Write-BridgeStep 'Moschovakis base-case share count applied to all going concerns' $noExcessStep $shareStep

$cashYieldStep = Get-OwnerDiagnostic -Discount $rate -CashYield $jefferiesCashYield
$reportedCashStep = Get-OwnerDiagnostic -Discount $rate -CashYield $jefferiesCashYield -ReportedCash
$cashYieldHorizonStep = Get-OwnerDiagnostic -Discount $rate -CashYield $jefferiesCashYield -ReportedCash -Horizon 2
Write-BridgeStep 'Jefferies exit cash-flow yield on P10 owner cash' $control $cashYieldStep
Write-BridgeStep 'Jefferies CFO less capex proxy for exit cash measure' $cashYieldStep $reportedCashStep
Write-BridgeStep 'Jefferies move exit reference to P2' $reportedCashStep $cashYieldHorizonStep
