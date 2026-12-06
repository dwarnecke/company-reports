# Walmart Inc. (WMT) refute-stage independent audit
# Valuation date: 2026-11-09. Monetary amounts are USD millions unless noted.
# The model-stage assumption arrays are imported from 03-model-wmt.ps1, but all
# baseline, forecast, discount, terminal, balance-sheet and correction formulas
# below are reimplemented independently with [decimal] arithmetic.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Audit-Abs([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function Audit-Growth([decimal]$transaction, [decimal]$ticket, [decimal]$footprintFx) {
    return (([decimal]1 + $transaction) * ([decimal]1 + $ticket) * ([decimal]1 + $footprintFx)) - [decimal]1
}
function Audit-DiscountFactors([decimal]$rate) {
    $answer = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor *= ([decimal]1 + $rate)
        $answer += ([decimal]1 / $factor)
    }
    return ,$answer
}
function Audit-Ttm([decimal]$fy, [decimal]$cytd, [decimal]$pytd) {
    return $fy + $cytd - $pytd
}

# Required known decimal test.
[decimal]$known = [decimal]1.50 + [decimal]2.25
if ($known -ne [decimal]3.75) { throw 'Decimal arithmetic test failed.' }

# Independently keyed source inputs from FY2026 Form 10-K and Q2 FY2027 10-Q.
$ttm = [ordered]@{}
$ttm.Revenue = Audit-Ttm 713163 365688 343011
$ttm.NetSales = Audit-Ttm 706413 361784 339731
$ttm.NetIncome = Audit-Ttm 21893 11696 11513
$ttm.DA = Audit-Ttm 14203 7746 6856
$ttm.Capex = Audit-Ttm 26642 14181 11409
$ttm.OperatingIncome = Audit-Ttm 29825 16876 14421

[decimal]$wcFyCash = -1136 - 1443 + 1611 + 1607 + 113
[decimal]$wcCytdCash = 9 - 2660 + 1648 - 1449 - 211
[decimal]$wcPytdCash = -405 - 659 + 1302 - 1453 + 66
[decimal]$wcFyInvestment = -$wcFyCash
[decimal]$wcCytdInvestment = -$wcCytdCash
[decimal]$wcPytdInvestment = -$wcPytdCash
$ttm.WCInvestment = Audit-Ttm $wcFyInvestment $wcCytdInvestment $wcPytdInvestment

[decimal]$borrowingFy = 3523 + 3983 - 2625
[decimal]$borrowingCytd = 3923 + 4230 - 2303
[decimal]$borrowingPytd = 759 + 3983 - 875
$ttm.NetBorrowing = Audit-Ttm $borrowingFy $borrowingCytd $borrowingPytd
$ttm.OwnerCashPreBorrow = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment
$ttm.OwnerCash = $ttm.OwnerCashPreBorrow + $ttm.NetBorrowing

# Import the disclosed model-stage assumption arrays and modeled results. Output
# is captured, so only this audit's reproducible checks print.
$modelStageOutput = . (Join-Path $PSScriptRoot '03-model-wmt.ps1')

function Build-AuditModel($a, [bool]$correctPeriodOne, [bool]$holdPreFade, [bool]$zeroBorrowing, [decimal]$auditExcessAssets) {
    $rows = @()
    [decimal]$usSales = $openingSegmentSales.US
    [decimal]$intlSales = $openingSegmentSales.Intl
    [decimal]$samSales = $openingSegmentSales.Sam
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$netPpe = $openingNetPpe
    [decimal]$otherNoa = $openingOtherNetOperatingAssets
    [decimal]$priorSales = $openingSales
    [decimal]$priorOi = $openingNormalizedOi
    [decimal]$pvExplicit = 0
    $dfs = Audit-DiscountFactors $r

    for ($i = 0; $i -lt 10; $i++) {
        $j = $i
        if ($holdPreFade -and $i -ge 5) { $j = 4 }

        [decimal]$usGrowth = Audit-Growth $a.USTxn[$j] $a.USTicket[$j] $a.USFoot[$j]
        [decimal]$intlGrowth = Audit-Growth $a.IntlTxn[$j] $a.IntlTicket[$j] $a.IntlFoot[$j]
        [decimal]$samGrowth = Audit-Growth $a.SamTxn[$j] $a.SamTicket[$j] $a.SamFoot[$j]

        [decimal]$nextUs = $usSales * ([decimal]1 + $usGrowth)
        [decimal]$nextIntl = $intlSales * ([decimal]1 + $intlGrowth)
        [decimal]$nextSam = $samSales * ([decimal]1 + $samGrowth)

        if ($correctPeriodOne -and $i -eq 0) {
            # The 365-day period is 83 days of current Q4, FY2028 Q1-Q3, and
            # nine days of the next Q4. The outcome's first-year driver factor
            # is applied prospectively to the next-year component base, not
            # solved backward to force the annual driver total.
            [decimal]$rawTotal = $nextUs + $nextIntl + $nextSam
            [decimal]$outcomeFactor = $rawTotal / $openingSales
            [decimal]$currentQ4Future = $impliedFy27Q4Sales * ([decimal]83 / [decimal]92)
            [decimal]$futureYearBase = [decimal]175684 + [decimal]186100 + $q3GuideSalesMid + ($impliedFy27Q4Sales * ([decimal]9 / [decimal]92))
            [decimal]$componentTotal = $currentQ4Future + ($futureYearBase * $outcomeFactor)
            [decimal]$scale = $componentTotal / $rawTotal
            $nextUs *= $scale
            $nextIntl *= $scale
            $nextSam *= $scale
        }

        $usSales = $nextUs
        $intlSales = $nextIntl
        $samSales = $nextSam
        [decimal]$sales = $usSales + $intlSales + $samSales
        [decimal]$salesGrowth = ($sales / $priorSales) - 1
        [decimal]$usOi = $usSales * $a.USMargin[$j]
        [decimal]$intlOi = $intlSales * $a.IntlMargin[$j]
        [decimal]$samOi = $samSales * $a.SamMargin[$j]
        [decimal]$oi = $usOi + $intlOi + $samOi - ($sales * $a.CorpDrag[$j])
        [decimal]$oiGrowth = ($oi / $priorOi) - 1
        [decimal]$interest = $debt * $debtRate[$i]
        [decimal]$pretax = $oi - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $a.TaxPct[$j] } else { 0 }
        [decimal]$nci = $sales * $a.NCIPct[$j]
        [decimal]$ni = $pretax - $tax - $nci
        [decimal]$da = $sales * $a.DAPct[$j]
        [decimal]$capex = $sales * $a.CapexPct[$j]
        [decimal]$wcInvestment = $sales * $a.WCPct[$j]
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($zeroBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCashPreBorrow = $ni + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$ownerCash = $ownerCashPreBorrow + $netBorrowing
        [decimal]$pv = $ownerCash * $dfs[$i]
        $pvExplicit += $pv

        $nwc += $wcInvestment
        $netPpe += ($capex - $da)
        $otherNoa += $otherReinvestment
        [decimal]$investedCapital = $openingOperatingCash + $nwc + $netPpe + $otherNoa
        $debt += $netBorrowing
        [decimal]$commonCapital = $investedCapital - $debt

        $rows += [pscustomobject]@{
            P = $i + 1; Sales = $sales; SalesGrowth = $salesGrowth; OI = $oi; OIGrowth = $oiGrowth
            OIMargin = $oi / $sales; OILeverage = ($oiGrowth -gt $salesGrowth)
            Interest = $interest; Pretax = $pretax; Tax = $tax; TaxRate = $a.TaxPct[$j]; NCI = $nci; NI = $ni
            DA = $da; Capex = $capex; WC = $wcInvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCashPreBorrow = $ownerCashPreBorrow
            OwnerCashPreBorrowMargin = $ownerCashPreBorrow / $sales; OwnerCash = $ownerCash; DF = $dfs[$i]; PV = $pv
            OperatingCash = $openingOperatingCash; NWC = $nwc; NetPPE = $netPpe; OtherNOA = $otherNoa
            IC = $investedCapital; Debt = $debt; CommonCapital = $commonCapital
            PlatformGapBps = $a.PlatformGapBps[$j]; PlatformContributionPct = $a.PlatformContributionPct[$j]
            AutomationNetSavingsPct = $a.AutomationNetSavingsPct[$j]
        }
        $priorSales = $sales
        $priorOi = $oi
    }

    $last = $rows[9]
    [decimal]$terminalSales = $last.Sales * (1 + $a.G)
    [decimal]$terminalOi = $terminalSales * $last.OIMargin
    [decimal]$terminalInterest = $last.Debt * $debtRate[9]
    [decimal]$terminalPretax = $terminalOi - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $last.TaxRate } else { 0 }
    [decimal]$terminalNci = $terminalSales * ($last.NCI / $last.Sales)
    [decimal]$terminalNi = $terminalPretax - $terminalTax - $terminalNci
    [decimal]$terminalDa = $terminalSales * ($last.DA / $last.Sales)
    [decimal]$terminalCapex = $terminalSales * ($last.Capex / $last.Sales)
    [decimal]$terminalWc = $terminalSales * ($last.WC / $last.Sales)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc
    [decimal]$terminalBorrowing = if ($zeroBorrowing) { 0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWc + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $a.G)
    [decimal]$pvTerminal = $terminalValue * $dfs[9]
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $auditExcessAssets
    [decimal]$terminalNopat = $terminalOi * (1 - $last.TaxRate)
    [decimal]$p10Nopat = $last.OI * (1 - $last.TaxRate)

    return [pscustomobject]@{
        Rows = $rows; PVExplicit = $pvExplicit; TerminalSales = $terminalSales; TerminalOI = $terminalOi
        TerminalNI = $terminalNi; TerminalDA = $terminalDa; TerminalCapex = $terminalCapex
        TerminalWC = $terminalWc; TerminalNetInvestment = $terminalNetInvestment
        TerminalBorrowing = $terminalBorrowing; TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue; PVTerminal = $pvTerminal; EquityValue = $equityValue
        PerShare = $equityValue / $shares; TerminalNopat = $terminalNopat; P10Nopat = $p10Nopat
        ReinvestmentRate = $terminalNetInvestment / $p10Nopat
        Ronic = ($terminalNopat - $p10Nopat) / $terminalNetInvestment
    }
}

function Test-AuditPartition($auditModel) {
    $platformRaw = @()
    $platformConfirmed = @()
    $autoRaw = @()
    $autoConfirmed = @()
    $impairRaw = @()
    $impairConfirmed = @()
    foreach ($row in $auditModel.Rows) {
        $platformRaw += (($row.PlatformGapBps -ge 0) -and ($row.PlatformContributionPct -gt 0) -and $row.OILeverage -and ($row.OwnerCashPreBorrowMargin -ge [decimal]0.016))
        $autoRaw += (($row.AutomationNetSavingsPct -gt 0) -and $row.OILeverage -and ($row.OwnerCashPreBorrowMargin -ge [decimal]0.015))
        $impairRaw += (($row.OwnerCashPreBorrowMargin -le [decimal]0.007) -and ($row.OIMargin -le [decimal]0.035))
    }
    for ($i = 0; $i -lt 10; $i++) {
        $platformConfirmed += (($i -ge 1) -and $platformRaw[$i] -and $platformRaw[$i-1])
        $autoConfirmed += (($i -ge 6) -and $autoRaw[$i] -and $autoRaw[$i-1] -and -not $platformConfirmed[$i])
        $impairConfirmed += (($i -ge 5) -and $impairRaw[$i] -and $impairRaw[$i-1] -and -not $platformConfirmed[$i] -and -not $autoConfirmed[$i])
    }
    return [pscustomobject]@{
        O1PassPeriods = @($platformConfirmed | Where-Object { $_ }).Count
        O2PassPeriods = @($autoConfirmed | Where-Object { $_ }).Count
        O4PassPeriods = @($impairConfirmed | Where-Object { $_ }).Count
        O1Last = $platformConfirmed[9]; O2Last = $autoConfirmed[9]; O4Last = $impairConfirmed[9]
    }
}

$independent = [ordered]@{}
$timingCorrected = [ordered]@{}
$fullyCorrected = [ordered]@{}
$preFadeAudit = [ordered]@{}
$zeroBorrowAudit = [ordered]@{}

foreach ($a in $operatingOutcomes) {
    $independent[$a.ID] = Build-AuditModel $a $false $false $false 0
    $timingCorrected[$a.ID] = Build-AuditModel $a $true $false $false 0
    $fullyCorrected[$a.ID] = Build-AuditModel $a $true $false $false 4867
    $preFadeAudit[$a.ID] = Build-AuditModel $a $false $true $false 0
    $zeroBorrowAudit[$a.ID] = Build-AuditModel $a $false $false $true 0
}

# O5 correction: the exact modeled contributions had no evidence. Removing them
# changes the unfloored value from a negative amount to zero, while the policy's
# limited-liability floor leaves reported common value at zero.
[decimal]$o5AuditUnfloored = 0
[decimal]$o5AuditPerShare = 0

[decimal]$probabilityAudit = 0
[decimal]$modeledWeighted = 0
[decimal]$independentWeighted = 0
[decimal]$timingWeighted = 0
[decimal]$fullyCorrectedWeighted = 0
foreach ($a in $operatingOutcomes) {
    $probabilityAudit += $a.Probability
    $modeledWeighted += $a.Probability * $models[$a.ID].PerShare
    $independentWeighted += $a.Probability * $independent[$a.ID].PerShare
    $timingWeighted += $a.Probability * $timingCorrected[$a.ID].PerShare
    $fullyCorrectedWeighted += $a.Probability * $fullyCorrected[$a.ID].PerShare
}
$probabilityAudit += $o5Probability
$modeledWeighted += $o5Probability * $o5PerShare
$independentWeighted += $o5Probability * $o5PerShare
$timingWeighted += $o5Probability * $o5PerShare
$fullyCorrectedWeighted += $o5Probability * $o5AuditPerShare

if ((Audit-Abs ($probabilityAudit - 1)) -gt [decimal]0.000000001) { throw 'Probability audit failed.' }

'DECIMAL TEST'
'1.50 + 2.25 = {0:N2}' -f $known
''
'TTM BASELINE RECOMPUTATION'
'Revenue {0:N0}; net sales {1:N0}; NI common {2:N0}; D&A {3:N0}; capex {4:N0}; OI {5:N0}' -f $ttm.Revenue,$ttm.NetSales,$ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.OperatingIncome
'WC investment: FY {0:N0}; CYTD {1:N0}; PYTD {2:N0}; TTM {3:N0}' -f $wcFyInvestment,$wcCytdInvestment,$wcPytdInvestment,$ttm.WCInvestment
'Net borrowing: FY {0:N0}; CYTD {1:N0}; PYTD {2:N0}; TTM {3:N0}' -f $borrowingFy,$borrowingCytd,$borrowingPytd,$ttm.NetBorrowing
'Owner cash pre-borrow {0:N0}; owner cash {1:N0}' -f $ttm.OwnerCashPreBorrow,$ttm.OwnerCash
''
'RATE AND PROBABILITY'
'Treasury {0:P4} + ERP {1:P4} = r {2:P4}; probability sum {3:N12}' -f $treasury10y,$impliedErp,$r,$probabilityAudit
''
'PERIOD-1 COMPONENT CORRECTION'
[decimal]$q4Current82 = $impliedFy27Q4Sales * ([decimal]82 / [decimal]92)
[decimal]$q4Current83 = $impliedFy27Q4Sales * ([decimal]83 / [decimal]92)
'Implied FY2027 Q4 {0:N6}; old 82/92 {1:N6}; correct 83/92 {2:N6}; display difference {3:N6}' -f $impliedFy27Q4Sales,$q4Current82,$q4Current83,($q4Current83-$q4Current82)
'Outcome | modeled P1 | component-built P1 | delta | modeled/share | timing-corrected/share | delta/share'
foreach ($a in $operatingOutcomes) {
    $old = $independent[$a.ID]
    $new = $timingCorrected[$a.ID]
    '{0} | {1:N6} | {2:N6} | {3:N6} | {4:N8} | {5:N8} | {6:N8}' -f $a.ID,$old.Rows[0].Sales,$new.Rows[0].Sales,($new.Rows[0].Sales-$old.Rows[0].Sales),$old.PerShare,$new.PerShare,($new.PerShare-$old.PerShare)
}
''
'INDEPENDENT DCF AND CORRECTIONS'
'Outcome | model | independent | residual | timing corrected | + gross FV investments | final delta'
foreach ($a in $operatingOutcomes) {
    $m = $models[$a.ID]
    $i = $independent[$a.ID]
    $t = $timingCorrected[$a.ID]
    $f = $fullyCorrected[$a.ID]
    '{0} | {1:N10} | {2:N10} | {3:N12} | {4:N10} | {5:N10} | {6:N10}' -f $a.ID,$m.PerShare,$i.PerShare,($i.PerShare-$m.PerShare),$t.PerShare,$f.PerShare,($f.PerShare-$m.PerShare)
}
'O5 | modeled {0:N10} | independent {1:N10} | corrected {2:N10}; modeled unfloored {3:N10}; corrected unfloored {4:N10}' -f $o5PerShare,$o5PerShare,$o5AuditPerShare,$o5UnflooredPerShare,$o5AuditUnfloored
'Weighted | modeled {0:N10} | independent {1:N10} | timing corrected {2:N10} | fully corrected {3:N10} | final delta {4:N10}' -f $modeledWeighted,$independentWeighted,$timingWeighted,$fullyCorrectedWeighted,($fullyCorrectedWeighted-$modeledWeighted)
''
'OTHER RECOMPUTATIONS'
'Outcome | terminal OCF residual | pre-fade residual | zero-borrow residual | max BS residual | partition pass counts O1/O2/O4 | last flags'
foreach ($a in $operatingOutcomes) {
    $m = $models[$a.ID]
    $i = $independent[$a.ID]
    [decimal]$maxBsResidual = 0
    foreach ($row in $i.Rows) {
        [decimal]$assetResidual = $row.IC - ($row.OperatingCash + $row.NWC + $row.NetPPE + $row.OtherNOA)
        [decimal]$fundResidual = $row.IC - ($row.Debt + $row.CommonCapital)
        if ((Audit-Abs $assetResidual) -gt $maxBsResidual) { $maxBsResidual = Audit-Abs $assetResidual }
        if ((Audit-Abs $fundResidual) -gt $maxBsResidual) { $maxBsResidual = Audit-Abs $fundResidual }
    }
    $p = Test-AuditPartition $timingCorrected[$a.ID]
    '{0} | {1:N12} | {2:N12} | {3:N12} | {4:N12} | {5}/{6}/{7} | {8}/{9}/{10}' -f $a.ID,($i.TerminalOwnerCash-$m.TerminalOwnerCash),($preFadeAudit[$a.ID].PerShare-$preFadeModels[$a.ID].PerShare),($zeroBorrowAudit[$a.ID].PerShare-$zeroBorrowModels[$a.ID].PerShare),$maxBsResidual,$p.O1PassPeriods,$p.O2PassPeriods,$p.O4PassPeriods,[int]$p.O1Last,[int]$p.O2Last,[int]$p.O4Last
}
''
'TERMINAL CHECKS'
'Outcome | P10 NOPAT | terminal NOPAT | reinvestment | reinvestment rate | incremental RONIC'
foreach ($a in $operatingOutcomes) {
    $f = $fullyCorrected[$a.ID]
    '{0} | {1:N6} | {2:N6} | {3:N6} | {4:P6} | {5:P6}' -f $a.ID,$f.P10Nopat,$f.TerminalNopat,$f.TerminalNetInvestment,$f.ReinvestmentRate,$f.Ronic
}

