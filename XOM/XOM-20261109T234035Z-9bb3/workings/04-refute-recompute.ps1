# ExxonMobil Holdings Corporation (XOM) refute-stage independent recomputation
# Valuation date: 2026-11-09
# Units: USD millions except per-share values, physical drivers, rates and ratios.
#
# The model-stage script is dot-sourced only to obtain the stated scenario input
# arrays and opening-balance inputs. None of its schedule or valuation functions
# is used in the independent recomputation below.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]$Value }
function AbsD([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }
function Pct([decimal]$Value, [int]$Digits = 4) {
    return ('{0:N' + $Digits + '}%') -f ($Value * [decimal]100)
}

# Required known decimal test.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Re-derived TTM baseline inputs from the 2025 Form 10-K and September 2026
# Form 10-Q. Working-capital amounts are investments (the negative of the cash-
# flow statement effect). Net borrowing contains debt additions less repayments.
$baseline = @(
    [pscustomobject]@{Line='Revenue'; FY=D '323905'; CYTD=D '308193'; PYTD=D '243866'},
    [pscustomobject]@{Line='NI common'; FY=D '28844'; CYTD=D '34121'; PYTD=D '22343'},
    [pscustomobject]@{Line='D&A'; FY=D '25993'; CYTD=D '22263'; PYTD=D '18278'},
    [pscustomobject]@{Line='Cash PP&E additions'; FY=D '28358'; CYTD=D '20175'; PYTD=D '20908'},
    [pscustomobject]@{Line='WC investment'; FY=D '7728'; CYTD=D '1641'; PYTD=D '5000'},
    [pscustomobject]@{Line='Company cash capex'; FY=D '28997'; CYTD=D '19976'; PYTD=D '21134'}
)

$netBorrowFY = (D '2311') - (D '1108') + (D '2359') - (D '5404') + (D '1895')
$netBorrowCYTD = (D '1078') - (D '1893') + (D '0') - (D '6537') - (D '974')
$netBorrowPYTD = (D '1145') - (D '13') + (D '758') - (D '4815') + (D '1212')
$netBorrowTTM = $netBorrowFY + $netBorrowCYTD - $netBorrowPYTD

$b = @{}
foreach ($row in $baseline) { $b[$row.Line] = $row.FY + $row.CYTD - $row.PYTD }
$otherFY = (D '28997') - (D '28358')
$otherCYTD = (D '19976') - (D '20175')
$otherPYTD = (D '21134') - (D '20908')
$otherTTM = $otherFY + $otherCYTD - $otherPYTD
$ownerCashTTM = $b['NI common'] + $b['D&A'] - $b['Cash PP&E additions'] - $b['WC investment'] - $otherTTM + $netBorrowTTM

Write-Output "Decimal test: 10 / 4 = $known"
Write-Output 'TTM baseline: Line | FY2025 | 9M2026 | 9M2025 | TTM'
foreach ($row in $baseline) {
    $ttm = $row.FY + $row.CYTD - $row.PYTD
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $row.Line,$row.FY,$row.CYTD,$row.PYTD,$ttm)
}
Write-Output ("Net borrowing | {0} | {1} | {2} | {3}" -f $netBorrowFY,$netBorrowCYTD,$netBorrowPYTD,$netBorrowTTM)
Write-Output ("Other reinvestment | {0} | {1} | {2} | {3}" -f $otherFY,$otherCYTD,$otherPYTD,$otherTTM)
Write-Output "TTM owner cash = $ownerCashTTM"

# Correct rate. Treasury's 2026-11-09 10-year par yield was 4.88%; the latest
# monthly Damodaran adjusted-payout ERP available on the valuation date was the
# 2026-11-01 observation of 4.41%, not October's 4.20%.
$treasury10Y = D '0.0488'
$novemberERP = D '0.0441'
$correctRate = $treasury10Y + $novemberERP
$modelRate = D '0.0908'
Write-Output "Correct rate = $treasury10Y + $novemberERP = $correctRate"

# Capture stated model inputs. Discard the model script's printed output.
$discardedModelOutput = . .\03-model-dcf.ps1

function Get-AuditScenario($Scenario, [decimal]$DiscountRate) {
    $rows = @()
    $openingDebt = $startDebt
    $openingPPE = $startPPE
    $openingNWC = $startNWC
    $openingOther = $startOtherNOA
    $openingIC = $startInvestedCapital
    $pv = [decimal]0
    $discountFactor = [decimal]1
    $maxIncomeResidual = [decimal]0
    $maxOwnerResidual = [decimal]0
    $maxICResidual = [decimal]0
    $maxDebtResidual = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $discountFactor = $discountFactor / ([decimal]1 + $DiscountRate)
        if ($p -gt $Scenario.ActivePeriods) {
            $rows += [pscustomobject]@{Period=$p;Revenue=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;NetInvestment=[decimal]0;Borrow=[decimal]0;OwnerCash=[decimal]0;Debt=[decimal]0;IC=[decimal]0;PV=[decimal]0;EBIT=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NCI=[decimal]0}
            continue
        }

        # Segment revenue is recalculated directly from the physical and price/
        # mix drivers, without calling the model's revenue function.
        $upstream = $baseUpstreamRevenue * ($Scenario.Production[$i] / $baseProduction) * $Scenario.UpPrice[$i]
        $energy = $baseEnergyRevenue * ($Scenario.EnergySales[$i] / $baseEnergySales) * $Scenario.EnergyPrice[$i]
        $chemical = $baseChemicalRevenue * ($Scenario.ChemicalSales[$i] / $baseChemicalSales) * $Scenario.ChemicalPrice[$i]
        $specialty = $baseSpecialtyRevenue * ($Scenario.SpecialtySales[$i] / $baseSpecialtySales) * $Scenario.SpecialtyPrice[$i]
        $revenue = $upstream + $energy + $chemical + $specialty

        $ni = $revenue * $Scenario.NIMargin[$i]
        $netIncludingNCI = if ($Scenario.NCIShare -eq 0) { $ni } else { $ni / ([decimal]1 - $Scenario.NCIShare) }
        $pbt = if ($Scenario.TaxRate[$i] -eq 1) { $netIncludingNCI } else { $netIncludingNCI / ([decimal]1 - $Scenario.TaxRate[$i]) }
        $tax = $pbt * $Scenario.TaxRate[$i]
        $nci = $netIncludingNCI * $Scenario.NCIShare
        $interest = $openingDebt * $interestRates[$i]
        $ebit = $pbt + $interest
        $incomeResidual = $ebit - $interest - $tax - $nci - $ni

        $da = $revenue * $Scenario.DARatio[$i]
        $endingNWC = $revenue * $Scenario.NWCRatio[$i]
        $wc = $endingNWC - $openingNWC
        $other = $revenue * $Scenario.OtherRatio[$i]
        if ($p -lt 10) {
            $capex = $revenue * $Scenario.CapexRatio[$i]
        } else {
            $requiredNetInvestment = $Scenario.TerminalGrowth * $openingIC
            $capex = $da + $requiredNetInvestment - $wc - $other
        }
        $netInvestment = $capex - $da + $wc + $other
        $borrow = $Scenario.LenderShare * $netInvestment
        $ownerCash = $ni + $da - $capex - $wc - $other + $borrow
        $ownerResidual = $ownerCash - ($ni - $netInvestment + $borrow)

        $endingDebt = $openingDebt + $borrow
        $endingPPE = $openingPPE + $capex - $da
        $endingOther = $openingOther + $other
        $endingICComponents = $minimumOperatingCash + $endingPPE + $endingNWC + $endingOther
        $endingICDirect = $openingIC + $netInvestment
        $icResidual = $endingICComponents - $endingICDirect
        $debtResidual = $endingDebt - ($openingDebt + $borrow)
        $periodPV = $ownerCash * $discountFactor
        $pv += $periodPV

        foreach ($residual in @($incomeResidual,$ownerResidual,$icResidual,$debtResidual)) {
            $absolute = AbsD $residual
            if ($residual -eq $incomeResidual -and $absolute -gt $maxIncomeResidual) { $maxIncomeResidual = $absolute }
            if ($residual -eq $ownerResidual -and $absolute -gt $maxOwnerResidual) { $maxOwnerResidual = $absolute }
            if ($residual -eq $icResidual -and $absolute -gt $maxICResidual) { $maxICResidual = $absolute }
            if ($residual -eq $debtResidual -and $absolute -gt $maxDebtResidual) { $maxDebtResidual = $absolute }
        }

        $rows += [pscustomobject]@{Period=$p;Revenue=$revenue;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;Borrow=$borrow;OwnerCash=$ownerCash;Debt=$endingDebt;IC=$endingICComponents;PV=$periodPV;EBIT=$ebit;Interest=$interest;Tax=$tax;NCI=$nci}
        $openingDebt = $endingDebt
        $openingPPE = $endingPPE
        $openingNWC = $endingNWC
        $openingOther = $endingOther
        $openingIC = $endingICComponents
    }

    $terminalPV = [decimal]0
    $terminalValue = [decimal]0
    $terminalOwnerCash = [decimal]0
    $terminalNOPAT = [decimal]0
    $reinvestmentRate = [decimal]0
    $ronic = [decimal]0
    if ($Scenario.ActivePeriods -eq 10) {
        $r10 = $rows[9]
        $terminalRevenue = $r10.Revenue * ([decimal]1 + $Scenario.TerminalGrowth)
        $terminalNI = $terminalRevenue * $Scenario.NIMargin[9]
        $terminalDA = $terminalRevenue * $Scenario.DARatio[9]
        $terminalNWC = $terminalRevenue * $Scenario.NWCRatio[9]
        $terminalWC = $terminalNWC - ($r10.Revenue * $Scenario.NWCRatio[9])
        $terminalOther = $terminalRevenue * $Scenario.OtherRatio[9]
        $terminalNetInvestment = $Scenario.TerminalGrowth * $r10.IC
        $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWC - $terminalOther
        $terminalBorrow = $Scenario.LenderShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrow
        $terminalValue = $terminalOwnerCash / ($DiscountRate - $Scenario.TerminalGrowth)
        $terminalPV = $terminalValue * $discountFactor
        $terminalInterest = $r10.Debt * $interestRates[9]
        $terminalNOPAT = $terminalNI + ($terminalInterest * ([decimal]1 - $Scenario.TaxRate[9]))
        $reinvestmentRate = if ($terminalNOPAT -eq 0) {[decimal]0} else {$terminalNetInvestment / $terminalNOPAT}
        $ronic = if ($reinvestmentRate -eq 0) {[decimal]0} else {$Scenario.TerminalGrowth / $reinvestmentRate}
    }
    $equity = $pv + $terminalPV + $excessAssets
    $unfloored = $equity / $shares
    $perShare = if ($unfloored -lt 0) {[decimal]0} else {$unfloored}
    return [pscustomobject]@{Rows=$rows;ExplicitPV=$pv;TerminalPV=$terminalPV;TerminalValue=$terminalValue;TerminalOwnerCash=$terminalOwnerCash;TerminalNOPAT=$terminalNOPAT;ReinvestmentRate=$reinvestmentRate;RONIC=$ronic;Equity=$equity;Unfloored=$unfloored;PerShare=$perShare;MaxIncomeResidual=$maxIncomeResidual;MaxOwnerResidual=$maxOwnerResidual;MaxICResidual=$maxICResidual;MaxDebtResidual=$maxDebtResidual}
}

function Get-AuditPreFade([object]$Scenario, [decimal]$DiscountRate) {
    if ($Scenario.ActivePeriods -lt 10) { return [decimal]0 }
    $base = Get-AuditScenario $Scenario $DiscountRate
    $pv = [decimal]0
    for ($i=0; $i -lt 6; $i++) { $pv += $base.Rows[$i].PV }
    $growth = ($base.Rows[5].Revenue / $base.Rows[4].Revenue) - [decimal]1
    $niRatio = $Scenario.NIMargin[5]
    $daRatio = $Scenario.DARatio[5]
    $capexRatio = $base.Rows[5].Capex / $base.Rows[5].Revenue
    $nwcRatio = $Scenario.NWCRatio[5]
    $otherRatio = $Scenario.OtherRatio[5]
    $openingNWC = $base.Rows[5].Revenue * $nwcRatio
    $revenue = $base.Rows[5].Revenue
    $discountFactor = [decimal]1
    for ($p=1; $p -le 6; $p++) { $discountFactor /= ([decimal]1 + $DiscountRate) }
    for ($p=7; $p -le 10; $p++) {
        $discountFactor /= ([decimal]1 + $DiscountRate)
        $revenue *= ([decimal]1 + $growth)
        $ni = $revenue * $niRatio
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $endingNWC = $revenue * $nwcRatio
        $wc = $endingNWC - $openingNWC
        $other = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wc + $other
        $borrow = $Scenario.LenderShare * $netInvestment
        $ownerCash = $ni - $netInvestment + $borrow
        $pv += $ownerCash * $discountFactor
        $openingNWC = $endingNWC
    }
    $terminalRevenue = $revenue * ([decimal]1 + $Scenario.TerminalGrowth)
    $terminalNI = $terminalRevenue * $niRatio
    $terminalDA = $terminalRevenue * $daRatio
    $terminalCapex = $terminalRevenue * $capexRatio
    $terminalNWC = $terminalRevenue * $nwcRatio
    $terminalWC = $terminalNWC - $openingNWC
    $terminalOther = $terminalRevenue * $otherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalBorrow = $Scenario.LenderShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNI - $terminalNetInvestment + $terminalBorrow
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $Scenario.TerminalGrowth)
    return ($pv + ($terminalValue * $discountFactor) + $excessAssets) / $shares
}

$probabilitySum = [decimal]0
$weightedOriginalAudit = [decimal]0
$weightedCorrected = [decimal]0
$weightedFade = [decimal]0
$maxModelDifference = [decimal]0
$maxScheduleDifference = [decimal]0
Write-Output 'DCF audit: ID | model reported | independent at 9.08% | corrected at 9.29% | delta | unfloored | P6 ratios held at 9.29% | RONIC'
foreach ($s in $scenarios) {
    $originalAudit = Get-AuditScenario $s $modelRate
    $corrected = Get-AuditScenario $s $correctRate
    $fade = Get-AuditPreFade $s $correctRate
    $reported = $models[$s.ID].PerShare
    $difference = $originalAudit.PerShare - $reported
    if ((AbsD $difference) -gt $maxModelDifference) { $maxModelDifference = AbsD $difference }
    for ($i=0; $i -lt 10; $i++) {
        $auditRow = $originalAudit.Rows[$i]
        $modelRow = $models[$s.ID].Rows[$i]
        foreach ($pair in @(
            @($auditRow.Revenue,$modelRow.Revenue),@($auditRow.EBIT,$modelRow.EBIT),
            @($auditRow.Interest,$modelRow.Interest),@($auditRow.Tax,$modelRow.Tax),
            @($auditRow.NCI,$modelRow.NCI),@($auditRow.NI,$modelRow.NI),
            @($auditRow.DA,$modelRow.DA),@($auditRow.Capex,$modelRow.Capex),
            @($auditRow.WC,$modelRow.WC),@($auditRow.Other,$modelRow.Other),
            @($auditRow.Borrow,$modelRow.NetBorrowing),@($auditRow.OwnerCash,$modelRow.OwnerCash),
            @($auditRow.Debt,$modelRow.Debt),@($auditRow.IC,$modelRow.InvestedCapital),
            @($auditRow.PV,$modelRow.PV))) {
            $rowDifference = AbsD ($pair[0] - $pair[1])
            if ($rowDifference -gt $maxScheduleDifference) { $maxScheduleDifference = $rowDifference }
        }
    }
    $probabilitySum += $s.Probability
    $weightedOriginalAudit += $s.Probability * $originalAudit.PerShare
    $weightedCorrected += $s.Probability * $corrected.PerShare
    $weightedFade += $s.Probability * $fade
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7}" -f $s.ID,$reported,$originalAudit.PerShare,$corrected.PerShare,($corrected.PerShare-$reported),$corrected.Unfloored,$fade,(Pct $corrected.RONIC 4))
    Write-Output ("  residuals income={0}; owner={1}; IC={2}; debt={3}" -f $corrected.MaxIncomeResidual,$corrected.MaxOwnerResidual,$corrected.MaxICResidual,$corrected.MaxDebtResidual)
}
Write-Output ("Max independent difference at model rate = {0}" -f $maxModelDifference)
Write-Output ("Max schedule-figure difference at model rate = {0}" -f $maxScheduleDifference)
Write-Output ("Probability sum = {0}" -f $probabilitySum)
Write-Output ("Weighted independent at 9.08% = {0:N9}" -f $weightedOriginalAudit)
Write-Output ("Weighted corrected at 9.29% = {0:N9}" -f $weightedCorrected)
Write-Output ("Weighted rate correction = {0:N9}" -f ($weightedCorrected-$weightedOriginalAudit))
Write-Output ("Weighted P6-ratios-held at 9.29% = {0:N9}" -f $weightedFade)

# Apples-to-apples P1 capex checks. The model's schedule Capex line is PP&E-like
# because it rolls PP&E; its Other line is the additional reinvestment. Compare
# PP&E to Q3 annualized PP&E additions and the sum to company Cash Capex.
$q3PPEAnnualized = (D '7178') * (D '4')
$q3CashCapexAnnualized = (D '7002') * (D '4')
Write-Output "P1 capex audit: ID | schedule PP&E | other | total cash-investment proxy | Q3 PP&E run rate $q3PPEAnnualized | Q3 cash capex run rate $q3CashCapexAnnualized"
foreach ($s in $scenarios) {
    $a = Get-AuditScenario $s $correctRate
    $r1 = $a.Rows[0]
    Write-Output ("{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0}" -f $s.ID,$r1.Capex,$r1.Other,($r1.Capex+$r1.Other),$q3PPEAnnualized,$q3CashCapexAnnualized)
}

Write-Output 'Independent refute-stage recomputation completed.'
