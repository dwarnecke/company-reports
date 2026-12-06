# Independent refutation calculations for PulteGroup (PHM), November 10, 2026.
# Money is USD millions except ASP (USD thousands) and per-share values.
# The prior model file is used only as the input register. This script ignores
# its $Models output and independently rebuilds revenue, statements, owner cash,
# the operating balance sheet, discounting, terminal value, and partition checks.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$priorOutput = . .\03-model-dcf.ps1
if (([decimal]2 + [decimal]2) -ne [decimal]4) { throw 'Decimal test failed.' }
$modeledR = $R
$correctedTreasury10Y = [decimal]'0.0498'
$correctedR = $correctedTreasury10Y + $ImpliedERP

# Reported TTM inputs and financing classifications.
$ttmNI = [decimal]'1796.341'
$ttmDA = [decimal]'113.584'
$ttmCapex = [decimal]'109.536'
$reportedWCI = [decimal]'727.079'
$ttmOther = [decimal]'12.708'
$homeNetBorrow = ([decimal]'-24.508') + ([decimal]'794.784' - [decimal]'612.691') - ([decimal]'-9.163')
$warehouseNetBorrow = [decimal]'5.432' + ([decimal]'-149.093') - ([decimal]'-122.683')
$inventoryNotOwnedNetFunding = ([decimal]'44.095' - [decimal]'46.733') + ([decimal]'26.558' - [decimal]'31.633') - ([decimal]'25.643' - [decimal]'32.981')
$correctedWCI = $reportedWCI - $warehouseNetBorrow - $inventoryNotOwnedNetFunding
$correctedOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $correctedWCI - $ttmOther + $homeNetBorrow
$reportedOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $reportedWCI - $ttmOther + $homeNetBorrow + $warehouseNetBorrow

# Comparable operating-NWC ratios, with warehouse debt netted against loans.
$nwc2024 = [decimal]'12692.820' + ([decimal]'629.582' - [decimal]'526.906') + [decimal]'215.416' - [decimal]'727.995' - [decimal]'512.580'
$nwc2025 = [decimal]'12925.413' + ([decimal]'613.665' - [decimal]'532.338') + [decimal]'167.342' - [decimal]'724.885' - [decimal]'387.837'
$nwc2026q3 = $OpeningNWC
$nwcRatios = @(
    [pscustomobject]@{Period='2024'; NWC=$nwc2024; Revenue=[decimal]'17946.950'; Ratio=$nwc2024/[decimal]'17946.950'},
    [pscustomobject]@{Period='2025'; NWC=$nwc2025; Revenue=[decimal]'17311.953'; Ratio=$nwc2025/[decimal]'17311.953'},
    [pscustomobject]@{Period='2026-09-30 / TTM'; NWC=$nwc2026q3; Revenue=[decimal]'15976.123'; Ratio=$nwc2026q3/[decimal]'15976.123'}
)

function Audit-Outcome([pscustomobject]$config, [decimal]$auditRate) {
    $stateUnits = @{}
    $stateASP = @{}
    foreach ($region in $Regions) {
        $stateUnits[$region] = [decimal]$BaseUnits[$region]
        $stateASP[$region] = [decimal]$BaseRevenue[$region] / [decimal]$BaseUnits[$region] * [decimal]1000
    }

    $rows = @()
    $priorNWC = $OpeningNWC
    $priorFixedOther = $OpeningFixedOther
    $priorDebt = $OpeningDebt
    $priorIC = $OpeningInvestedCapital
    $priorEquityCapital = $priorIC - $priorDebt
    $maxBalanceError = [decimal]0

    foreach ($t in 1..10) {
        $i = $t - 1
        if ($config.Id -eq 'O5' -and $t -ge 3) {
            $rows += [pscustomobject]@{Period=$t; Revenue=[decimal]0; HomeRevenue=[decimal]0; Closings=[decimal]0; Active=[decimal]0; NonActive=[decimal]0; HomeGM=[decimal]0; LandCharges=[decimal]0; Claims=[decimal]0; LandSpend=[decimal]0; NI=[decimal]0; DA=[decimal]0; Capex=[decimal]0; WCI=[decimal]0; Other=[decimal]0; Borrow=[decimal]0; OCF=[decimal]0; NWC=[decimal]0; Debt=$priorDebt; IC=$priorIC; Restructuring=[decimal]1}
            continue
        }

        $fade = if ($t -le 5) { [decimal]1 } else { [decimal](10-$t) / [decimal]5 }
        if ($fade -lt 0) { $fade = [decimal]0 }
        $closings = [decimal]0
        $homeRevenue = [decimal]0
        foreach ($region in $Regions) {
            $oldUnits = [decimal]$stateUnits[$region]
            $oldASP = [decimal]$stateASP[$region]
            $newUnits = $oldUnits * ([decimal]1 + [decimal]$config.UnitGrowth[$i] + [decimal]$config.RegionAdjust[$region] * $fade)
            $newASP = $oldASP * ([decimal]1 + [decimal]$config.AspGrowth[$i])
            if ($t -eq 1) {
                $q4Units = $Q4GuideClosings * ([decimal]$BaseUnits[$region] / $BaseTotalUnits) * $Q4DaysRemaining / $Q4Days
                $q4ASP = $oldASP * $Q4GuideASP / $BaseASP
                $periodUnits = $q4Units + $newUnits * $NextCalendarDays / $CalendarDays
                $periodRevenue = ($q4Units * $q4ASP + $newUnits * $NextCalendarDays / $CalendarDays * $newASP) / [decimal]1000
            } else {
                $oldWeight = ($CalendarDays - $NextCalendarDays) / $CalendarDays
                $newWeight = $NextCalendarDays / $CalendarDays
                $periodUnits = $oldUnits * $oldWeight + $newUnits * $newWeight
                $periodRevenue = ($oldUnits * $oldWeight * $oldASP + $newUnits * $newWeight * $newASP) / [decimal]1000
            }
            $closings += $periodUnits
            $homeRevenue += $periodRevenue
            $stateUnits[$region] = $newUnits
            $stateASP[$region] = $newASP
        }

        $landRevenue = $homeRevenue * [decimal]'0.005'
        $fsPerClosing = [decimal]'0.015565' * ([decimal]1 + [decimal]'0.02' * [decimal]($t-1))
        if ($config.Id -eq 'O2') { $fsPerClosing *= [decimal]'0.95' }
        $fsRevenue = $closings * $fsPerClosing
        $revenue = $homeRevenue + $landRevenue + $fsRevenue
        $interest = $priorDebt * [decimal]$InterestRatePath[$i]
        $coreGP = $homeRevenue * [decimal]$config.CoreGM[$i]
        $sga = $homeRevenue * [decimal]$config.SGA[$i]
        $landCharges = [decimal]$config.LandCharges[$i]
        $claims = [decimal]$config.Claims[$i]
        $pretax = $coreGP + $landRevenue * [decimal]'0.25' - $sga + $fsRevenue * [decimal]$config.FSMargin[$i] + [decimal]25 * ([decimal]1 + [decimal]'0.02' * [decimal]($t-1)) - $landCharges - $claims - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]$TaxRatePath[$i] } else { [decimal]0 }
        $ni = $pretax - $tax
        $da = $revenue * [decimal]$config.DARatio[$i]
        $capex = $revenue * [decimal]$config.CapexRatio[$i]
        $nwc = $revenue * [decimal]$config.NWCRatio[$i]
        $wci = $nwc - $priorNWC
        $other = $revenue * [decimal]$config.OtherRatio[$i]
        $netInvestment = $capex - $da + $wci + $other
        $borrow = [decimal]$config.LenderShare[$i] * $netInvestment
        $ocf = $ni + $da - $capex - $wci - $other + $borrow
        $fixedOther = $priorFixedOther + $capex - $da + $other
        $ic = $nwc + $fixedOther
        $debt = $priorDebt + $borrow
        $equityCapital = $ic - $debt
        $balanceError = ($equityCapital - $priorEquityCapital) - ($ni - $ocf)
        $absoluteBalanceError = if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($absoluteBalanceError -gt $maxBalanceError) { $maxBalanceError = $absoluteBalanceError }
        $homeGM = ($coreGP - $landCharges - $interest) / $homeRevenue

        $active = $closings * [decimal]$config.ActiveAdultShare[$i]
        $rows += [pscustomobject]@{Period=$t; Revenue=$revenue; HomeRevenue=$homeRevenue; Closings=$closings; Active=$active; NonActive=($closings-$active); HomeGM=$homeGM; LandCharges=$landCharges; Claims=$claims; LandSpend=[decimal]$config.LandSpend[$i]; NI=$ni; DA=$da; Capex=$capex; WCI=$wci; Other=$other; Borrow=$borrow; OCF=$ocf; NWC=$nwc; Debt=$debt; IC=$ic; Restructuring=[decimal]$config.RestructuringFlag[$i]}
        $priorNWC = $nwc
        $priorFixedOther = $fixedOther
        $priorDebt = $debt
        $priorIC = $ic
        $priorEquityCapital = $equityCapital
    }

    if ($config.Id -eq 'O5') {
        $factor = [decimal]1
        $unfloored = [decimal]0
        foreach ($row in $rows | Select-Object -First 2) {
            $factor *= ([decimal]1 + $auditRate)
            if ($row.OCF -lt 0) { $unfloored += $row.OCF / $factor }
        }
        return [pscustomobject]@{Id=$config.Id; Rows=$rows; PVExplicit=$unfloored; PVTerminal=[decimal]0; EquityUnfloored=$unfloored; PerShare=[decimal]0; MaxBalanceError=$maxBalanceError; TerminalOCF=[decimal]0; TerminalIC=[decimal]0; TerminalNOPAT=[decimal]0}
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $G)
    $terminalHome = $last.HomeRevenue * ([decimal]1 + $G)
    $terminalLand = $terminalHome * [decimal]'0.005'
    $terminalFS = $terminalRevenue - $terminalHome - $terminalLand
    $terminalInterest = $last.Debt * [decimal]'0.060'
    $terminalLandCharges = $last.LandCharges * ([decimal]1 + $G)
    $terminalPretax = $terminalHome * [decimal]$config.CoreGM[9] + $terminalLand * [decimal]'0.25' - $terminalHome * [decimal]$config.SGA[9] + $terminalFS * [decimal]'0.30' + [decimal]30 - $terminalLandCharges - $terminalInterest
    $terminalNI = $terminalPretax * ([decimal]1 - [decimal]'0.245')
    $terminalNOPAT = ($terminalPretax + $terminalInterest) * ([decimal]1 - [decimal]'0.245')
    $terminalDA = $terminalRevenue * [decimal]$config.DARatio[9]
    $terminalCapex = $terminalRevenue * [decimal]$config.CapexRatio[9]
    $terminalNWC = $terminalRevenue * [decimal]$config.NWCRatio[9]
    $terminalWCI = $terminalNWC - $last.NWC
    $requiredInvestment = $terminalNOPAT * $G / $auditRate
    $balanceSheetInvestment = [decimal]2 * $terminalNOPAT / $auditRate - [decimal]2 * $last.IC
    if ($balanceSheetInvestment -gt $requiredInvestment) { $requiredInvestment = $balanceSheetInvestment }
    $terminalOtherBase = $terminalRevenue * [decimal]$config.OtherRatio[9]
    $terminalOtherNeeded = $requiredInvestment - ($terminalCapex - $terminalDA + $terminalWCI)
    $terminalOther = if ($terminalOtherNeeded -gt $terminalOtherBase) { $terminalOtherNeeded } else { $terminalOtherBase }
    $terminalInvestment = $terminalCapex - $terminalDA + $terminalWCI + $terminalOther
    $terminalBorrow = $L * $terminalInvestment
    $terminalOCF = $terminalNI + $terminalDA - $terminalCapex - $terminalWCI - $terminalOther + $terminalBorrow
    $terminalIC = $last.IC + $terminalInvestment

    $factor = [decimal]1
    $pvExplicit = [decimal]0
    foreach ($row in $rows) {
        $factor *= ([decimal]1 + $auditRate)
        $pvExplicit += $row.OCF / $factor
    }
    $pvTerminal = ($terminalOCF / ($auditRate-$G)) / $factor
    $equity = $pvExplicit + $pvTerminal + $ExcessAssets
    $flooredEquity = if ($equity -gt 0) { $equity } else { [decimal]0 }
    return [pscustomobject]@{Id=$config.Id; Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityUnfloored=$equity; PerShare=($flooredEquity/$Shares); MaxBalanceError=$maxBalanceError; TerminalOCF=$terminalOCF; TerminalIC=$terminalIC; TerminalNOPAT=$terminalNOPAT}
}

$modeledRateModels = @($Configs | ForEach-Object { Audit-Outcome $_ $modeledR })
$auditModels = @($Configs | ForEach-Object { Audit-Outcome $_ $correctedR })
$savedR = $R
$R = $correctedR
$correctedPreFade = @($Configs | Where-Object Id -ne 'O5' | ForEach-Object { Get-OutcomeModel -Config $_ -HoldPreFade })
$R = $savedR
$probabilityTotal = [decimal]0
$weighted = [decimal]0
$modeledWeighted = [decimal]0
foreach ($m in $auditModels) {
    $config = $Configs | Where-Object Id -eq $m.Id
    $old = $modeledRateModels | Where-Object Id -eq $m.Id
    $probabilityTotal += [decimal]$config.Probability
    $weighted += [decimal]$config.Probability * $m.PerShare
    $modeledWeighted += [decimal]$config.Probability * $old.PerShare
}

Write-Output 'DECIMAL TEST: 2 + 2 = 4'
Write-Output ("MODELED RATE: {0} + {1} = {2}" -f $Treasury10Y,$ImpliedERP,$modeledR)
Write-Output ("CORRECTED RATE: {0} + {1} = {2}" -f $correctedTreasury10Y,$ImpliedERP,$correctedR)
Write-Output ("TTM CLASSIFICATION: home net borrowing={0:N3}; warehouse operating funding={1:N3}; inventory-not-owned operating funding={2:N3}; corrected WCI={3:N3}; corrected owner cash={4:N3}; originally stated owner cash={5:N3}" -f $homeNetBorrow,$warehouseNetBorrow,$inventoryNotOwnedNetFunding,$correctedWCI,$correctedOwnerCash,$reportedOwnerCash)
Write-Output 'HISTORICAL OPERATING NWC: Period|NWC|Revenue|Ratio'
foreach ($x in $nwcRatios) { Write-Output ("{0}|{1:N3}|{2:N3}|{3:P4}" -f $x.Period,$x.NWC,$x.Revenue,$x.Ratio) }
Write-Output 'INDEPENDENT VALUES: Outcome|Modeled-rate per share|Corrected PV explicit|Corrected PV terminal|Corrected equity unfloored|Corrected per share|Signed effect|Terminal OCF|Terminal IC|Terminal NOPAT|Max BS error'
foreach ($m in $auditModels) {
    $old = $modeledRateModels | Where-Object Id -eq $m.Id
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N6}|{9:N6}|{10:N12}" -f $m.Id,$old.PerShare,$m.PVExplicit,$m.PVTerminal,$m.EquityUnfloored,$m.PerShare,($m.PerShare-$old.PerShare),$m.TerminalOCF,$m.TerminalIC,$m.TerminalNOPAT,$m.MaxBalanceError)
}
Write-Output ("PROBABILITY TOTAL={0}; MODELED WEIGHTED PER SHARE={1:N6}; CORRECTED WEIGHTED PER SHARE={2:N6}; SIGNED EFFECT={3:N6}" -f $probabilityTotal,$modeledWeighted,$weighted,($weighted-$modeledWeighted))
Write-Output 'PERIOD-1 OWNER-CASH BRIDGES: Outcome|NI|DA|Capex|WCI|Other reinvestment|Net borrowing|Owner cash'
foreach ($m in $auditModels) {
    $x = $m.Rows[0]
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}" -f $m.Id,$x.NI,$x.DA,$x.Capex,$x.WCI,$x.Other,$x.Borrow,$x.OCF)
}
Write-Output 'TERMINAL RETURN AND FADE CHECK: Outcome|BS return|Reinvestment rate|RONIC|Supported value|P5-ratios-held value'
foreach ($m in $auditModels | Where-Object Id -ne 'O5') {
    $last = $m.Rows[9]
    $terminalInvestment = $m.TerminalIC - $last.IC
    $reinvestmentRate = $terminalInvestment / $m.TerminalNOPAT
    $ronic = $G / $reinvestmentRate
    $bsReturn = $m.TerminalNOPAT / (($last.IC + $m.TerminalIC) / [decimal]2)
    $preFade = $correctedPreFade | Where-Object { $_.Config.Id -eq $m.Id }
    Write-Output ("{0}|{1:P6}|{2:P6}|{3:P6}|{4:N6}|{5:N6}" -f $m.Id,$bsReturn,$reinvestmentRate,$ronic,$m.PerShare,$preFade.PerShare)
}

$o2 = $auditModels | Where-Object Id -eq 'O2'
Write-Output 'O2 RELATIVE-GROWTH RECONSTRUCTION: Period|AA closings|Other closings|AA growth|Other growth|Pass'
foreach ($t in 2..10) {
    $now = $o2.Rows[$t-1]
    $before = $o2.Rows[$t-2]
    $aaGrowth = $now.Active/$before.Active-[decimal]1
    $otherGrowth = $now.NonActive/$before.NonActive-[decimal]1
    Write-Output ("{0}|{1:N3}|{2:N3}|{3:P4}|{4:P4}|{5}" -f $t,$now.Active,$now.NonActive,$aaGrowth,$otherGrowth,[int]($aaGrowth -gt $otherGrowth))
}
