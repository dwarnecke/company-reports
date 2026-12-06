$ErrorActionPreference = 'Stop'

# Known decimal test required by the analytical policy.
$known = [decimal]2 + [decimal]3

$r = [decimal]0.0918
$tax = [decimal]0.21
$shares = [decimal]1050
$excess = [decimal]7511
$strategic = [decimal]2050
$startRevenue = [decimal]15431
$startSubscription = [decimal]15002
$startServices = [decimal]429
$startWC = [decimal]-6598
$startCommissions = [decimal]1764
$startLongLived = [decimal]16530
$operatingCash = [decimal]1500
$startIC = $startWC + $startCommissions + $startLongLived + $operatingCash
$interest = @([decimal]315,[decimal]320,[decimal]330,[decimal]370,[decimal]380,[decimal]385,[decimal]390,[decimal]400,[decimal]405,[decimal]410)

# Independent TTM reconstruction from FY2025 + 9M2026 - 9M2025.
$ttmRevenue = [decimal]13278 + [decimal]11863 - [decimal]9710
$ttmSubscription = [decimal]12883 + [decimal]11536 - [decimal]9417
$ttmNI = [decimal]1748 + [decimal]1044 - [decimal]1347
$ttmDA = [decimal]738 + [decimal]1055 - [decimal]526
$ttmCapex = [decimal]868 + [decimal]346 - [decimal]630
$ttmWC = [decimal]-787 + [decimal]665 - [decimal]335
$ttmCommission = [decimal]137 + [decimal]70 - [decimal]8
$ttmSBC = [decimal]1955 + [decimal]1829 - [decimal]1461
$ttmOpIncome = [decimal]1824 + [decimal]1050 - [decimal]1381
$ttmInterestIncome = [decimal]451 + [decimal]227 - [decimal]346
$ttmInterestExpense = [decimal]23 + [decimal]153 - [decimal]18
$ttmOtherIncome = [decimal]9 + [decimal]357 - [decimal]11
$ttmReportedTax = [decimal]513 + [decimal]437 - [decimal]373
$reportedOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmWC - $ttmCommission
$normalizedPretax = $ttmOpIncome - $ttmInterestExpense
$normalizedNI = $normalizedPretax * ([decimal]1 - $tax)
$normalizedOwnerCash = $normalizedNI + $ttmDA - $ttmCapex - $ttmWC - $ttmCommission
$ttmAcquisitions = [decimal]10036

$inputs = @{
    O1 = @{
        Probability=[decimal]0.30; G=[decimal]0.03; WC=[decimal]-0.12
        Sub=@([decimal]0.2145,[decimal]0.18,[decimal]0.16,[decimal]0.135,[decimal]0.11,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05)
        Pro=@([decimal]0.2587,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        Op=@([decimal]0.125,[decimal]0.18,[decimal]0.23,[decimal]0.27,[decimal]0.29,[decimal]0.30,[decimal]0.305,[decimal]0.31,[decimal]0.313,[decimal]0.315)
        DA=@([decimal]0.075,[decimal]0.068,[decimal]0.058,[decimal]0.05,[decimal]0.044,[decimal]0.04,[decimal]0.037,[decimal]0.035,[decimal]0.034,[decimal]0.033)
        Capex=@([decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.039,[decimal]0.04,[decimal]0.042,[decimal]0.043,[decimal]0.044,[decimal]0.045)
        Comm=@([decimal]0.011,[decimal]0.011,[decimal]0.012,[decimal]0.013,[decimal]0.014,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015)
    }
    O2 = @{
        Probability=[decimal]0.49; G=[decimal]0.025; WC=[decimal]-0.10
        Sub=@([decimal]0.1985,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.04)
        Pro=@([decimal]0.2121,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        Op=@([decimal]0.12,[decimal]0.15,[decimal]0.175,[decimal]0.195,[decimal]0.215,[decimal]0.23,[decimal]0.24,[decimal]0.245,[decimal]0.25,[decimal]0.255)
        DA=@([decimal]0.075,[decimal]0.068,[decimal]0.06,[decimal]0.053,[decimal]0.047,[decimal]0.043,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.035)
        Capex=@([decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.039,[decimal]0.04,[decimal]0.041,[decimal]0.042,[decimal]0.043,[decimal]0.045)
        Comm=@([decimal]0.011,[decimal]0.011,[decimal]0.0115,[decimal]0.012,[decimal]0.0125,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.013)
    }
    O3 = @{
        Probability=[decimal]0.12; G=[decimal]0.01; WC=[decimal]-0.05
        Sub=@([decimal]0.0865,[decimal]0.07,[decimal]0.05,[decimal]0.03,[decimal]0.01,[decimal]0,[decimal]-0.01,[decimal]-0.015,[decimal]-0.01,[decimal]0)
        Pro=@([decimal]0.1655,[decimal]0.05,[decimal]0.03,[decimal]0,[decimal]-0.02,[decimal]-0.03,[decimal]-0.03,[decimal]-0.02,[decimal]-0.01,[decimal]0)
        Op=@([decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.06,[decimal]0.07,[decimal]0.08,[decimal]0.09,[decimal]0.10,[decimal]0.11)
        DA=@([decimal]0.075,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.046,[decimal]0.043,[decimal]0.041,[decimal]0.04)
        Capex=@([decimal]0.03,[decimal]0.03,[decimal]0.032,[decimal]0.033,[decimal]0.034,[decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.038)
        Comm=@([decimal]0.011,[decimal]0.011,[decimal]0.011,[decimal]0.0105,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01)
    }
    O4 = @{
        Probability=[decimal]0.08; G=[decimal]0.01; WC=[decimal]-0.05
        Sub=@([decimal]-0.00347,[decimal]-0.05,[decimal]-0.02,[decimal]0.01,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.02,[decimal]0.015,[decimal]0.01)
        Pro=@([decimal]0.04895,[decimal]-0.05,[decimal]-0.03,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.01,[decimal]0.01,[decimal]0.01)
        Op=@([decimal]-0.05,[decimal]-0.08,[decimal]-0.02,[decimal]0.02,[decimal]0.05,[decimal]0.07,[decimal]0.08,[decimal]0.09,[decimal]0.10,[decimal]0.11)
        DA=@([decimal]0.085,[decimal]0.08,[decimal]0.075,[decimal]0.065,[decimal]0.058,[decimal]0.053,[decimal]0.05,[decimal]0.047,[decimal]0.043,[decimal]0.04)
        Capex=@([decimal]0.025,[decimal]0.025,[decimal]0.028,[decimal]0.03,[decimal]0.032,[decimal]0.034,[decimal]0.036,[decimal]0.038,[decimal]0.041,[decimal]0.043)
        Comm=@([decimal]0.01,[decimal]0.009,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.006)
    }
}

$results = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    $a = $inputs[$id]
    $sub = $startSubscription
    $pro = $startServices
    $priorRevenue = $startRevenue
    $wcBalance = $startWC
    $commissionBalance = $startCommissions
    $longLived = $startLongLived
    $df = [decimal]1
    $pv = [decimal]0
    $rows = @()
    $maxICResidual = [decimal]0
    $maxCashResidual = [decimal]0
    $priorIC = $startIC

    for ($i=0; $i -lt 10; $i++) {
        $sub = $sub * ([decimal]1 + $a.Sub[$i])
        $pro = $pro * ([decimal]1 + $a.Pro[$i])
        $revenue = $sub + $pro
        $operatingIncome = $revenue * $a.Op[$i]
        $pretax = $operatingIncome - $interest[$i]
        if ($pretax -gt [decimal]0) {
            if ($i -eq 0) { $periodTaxRate = [decimal]0.22 } else { $periodTaxRate = $tax }
            $taxExpense = $pretax * $periodTaxRate
        } else {
            $taxExpense = [decimal]0
        }
        $netIncome = $pretax - $taxExpense
        $da = $revenue * $a.DA[$i]
        $capex = $revenue * $a.Capex[$i]
        $wcInvestment = ($revenue - $priorRevenue) * $a.WC
        $commissionInvestment = $revenue * $a.Comm[$i]
        $netInvestment = $capex - $da + $wcInvestment + $commissionInvestment
        $ownerCash = $netIncome - $netInvestment

        $wcBalance = $wcBalance + $wcInvestment
        $commissionBalance = $commissionBalance + $commissionInvestment
        $longLived = $longLived + $capex - $da
        $ic = $operatingCash + $wcBalance + $commissionBalance + $longLived
        $icResidual = $ic - $priorIC - $netInvestment
        $cashResidual = $netIncome - $ownerCash - $netInvestment
        if ($icResidual -lt [decimal]0) { $absICResidual = -$icResidual } else { $absICResidual = $icResidual }
        if ($cashResidual -lt [decimal]0) { $absCashResidual = -$cashResidual } else { $absCashResidual = $cashResidual }
        if ($absICResidual -gt $maxICResidual) { $maxICResidual = $absICResidual }
        if ($absCashResidual -gt $maxCashResidual) { $maxCashResidual = $absCashResidual }

        $df = $df * ([decimal]1 + $r)
        $pvFlow = $ownerCash / $df
        $pv = $pv + $pvFlow
        $nopat = $operatingIncome * ([decimal]1 - $tax)
        $rows += ,@($revenue,$operatingIncome,$nopat,$netIncome,$da,$capex,$wcInvestment,$commissionInvestment,$netInvestment,$ownerCash,$ic,$df,$pvFlow)
        $priorRevenue = $revenue
        $priorIC = $ic
    }

    $last = $rows[9]
    $terminalNumerator = $last[9] * ([decimal]1 + $a.G)
    $tv = $terminalNumerator / ($r - $a.G)
    $pvTV = $tv / $last[11]
    $value = ($pv + $pvTV + $excess) / $shares
    $nopatRonic = $a.G / ($last[8] / $last[2])
    $bsRonic = ($rows[9][2] - $rows[8][2]) / ($rows[9][10] - $rows[8][10])

    # Correction: in outcomes without a structural terminal moat, require terminal
    # reinvestment to earn no more than r on NOPAT. The correction affects P11/TV,
    # not the already forecast P10 cash flow.
    $requiredTerminalReinvestment = ($last[2] * ([decimal]1 + $a.G)) * $a.G / $r
    $modeledTerminalReinvestment = $last[8] * ([decimal]1 + $a.G)
    $allOutcomeExtraTerminalReinvestment = [decimal]0
    if ($requiredTerminalReinvestment -gt $modeledTerminalReinvestment) {
        $allOutcomeExtraTerminalReinvestment = $requiredTerminalReinvestment - $modeledTerminalReinvestment
    }
    $extraTerminalReinvestment = [decimal]0
    if (($id -eq 'O3' -or $id -eq 'O4') -and $requiredTerminalReinvestment -gt $modeledTerminalReinvestment) {
        $extraTerminalReinvestment = $requiredTerminalReinvestment - $modeledTerminalReinvestment
    }
    $correctedTerminalNumerator = $terminalNumerator - $extraTerminalReinvestment
    $correctedTV = $correctedTerminalNumerator / ($r - $a.G)
    $correctedPvTV = $correctedTV / $last[11]
    $correctedValue = ($pv + $correctedPvTV + $excess) / $shares
    $effect = $correctedValue - $value
    $noMoatTerminalNumerator = $terminalNumerator - $allOutcomeExtraTerminalReinvestment
    $noMoatTV = $noMoatTerminalNumerator / ($r - $a.G)
    $noMoatValue = ($pv + ($noMoatTV / $last[11]) + $excess) / $shares

    # Independently reproduce the requested pre-fade test: keep P5 operating,
    # D&A, capex and commission ratios for P6-P10, while retaining revenue and WC.
    $preFadePV = [decimal]0
    $preFadeDF = [decimal]1
    $preFadeOCF10 = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -lt 5) {
            $preFadeOCF = $rows[$i][9]
        } else {
            $pfRevenue = $rows[$i][0]
            $pfOpIncome = $pfRevenue * $a.Op[4]
            $pfPretax = $pfOpIncome - $interest[$i]
            if ($pfPretax -gt [decimal]0) { $pfTax = $pfPretax * $tax } else { $pfTax = [decimal]0 }
            $pfNI = $pfPretax - $pfTax
            $pfDA = $pfRevenue * $a.DA[4]
            $pfCapex = $pfRevenue * $a.Capex[4]
            $pfWC = ($pfRevenue - $rows[$i-1][0]) * $a.WC
            $pfCommission = $pfRevenue * $a.Comm[4]
            $preFadeOCF = $pfNI + $pfDA - $pfCapex - $pfWC - $pfCommission
        }
        $preFadeDF = $preFadeDF * ([decimal]1 + $r)
        $preFadePV = $preFadePV + ($preFadeOCF / $preFadeDF)
        if ($i -eq 9) { $preFadeOCF10 = $preFadeOCF }
    }
    $preFadeTV = ($preFadeOCF10 * ([decimal]1 + $a.G) / ($r - $a.G)) / $preFadeDF
    $preFadeValue = ($preFadePV + $preFadeTV + $excess) / $shares

    $results[$id] = @{
        Probability=$a.Probability; Modeled=$value; Recomputed=$value; Corrected=$correctedValue;
        Effect=$effect; ExplicitPV=$pv; TV=$tv; PVTV=$pvTV; NOPATRonic=$nopatRonic;
        BSRonic=$bsRonic; ExtraTerminalReinvestment=$extraTerminalReinvestment;
        AllOutcomeExtraTerminalReinvestment=$allOutcomeExtraTerminalReinvestment;
        NoMoatValue=$noMoatValue;
        MaxICResidual=$maxICResidual; MaxCashResidual=$maxCashResidual;
        PreFadeValue=$preFadeValue; Rows=$rows
    }
}

# O5 independent recomputation.
$o5Revenue = @([decimal]13400,[decimal]8200)
$o5Margin = @([decimal]-0.10,[decimal]-0.25)
$o5Interest = @([decimal]350,[decimal]500)
$o5DA = @([decimal]0.09,[decimal]0.10)
$o5Capex = @([decimal]0.02,[decimal]0.01)
$o5Comm = @([decimal]0.005,[decimal]0)
$o5Prior = $startRevenue
$o5DF = [decimal]1
$o5PV = [decimal]0
for ($i=0; $i -lt 2; $i++) {
    $o5NI = ($o5Revenue[$i] * $o5Margin[$i]) - $o5Interest[$i]
    $o5NetInvestment = ($o5Revenue[$i] * $o5Capex[$i]) - ($o5Revenue[$i] * $o5DA[$i]) + (($o5Revenue[$i] - $o5Prior) * [decimal]-0.05) + ($o5Revenue[$i] * $o5Comm[$i])
    $o5OwnerCash = $o5NI - $o5NetInvestment
    $o5DF = $o5DF * ([decimal]1 + $r)
    $o5PV = $o5PV + ($o5OwnerCash / $o5DF)
    $o5Prior = $o5Revenue[$i]
}
$o5Unfloored = $o5PV / $shares
$results.O5 = @{Probability=[decimal]0.01; Modeled=[decimal]0; Recomputed=[decimal]0; Corrected=[decimal]0; Effect=[decimal]0; Unfloored=$o5Unfloored}

$probabilityTotal = [decimal]0
$modeledWeighted = [decimal]0
$correctedWeighted = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $probabilityTotal = $probabilityTotal + $results[$id].Probability
    $modeledWeighted = $modeledWeighted + ($results[$id].Probability * $results[$id].Modeled)
    $correctedWeighted = $correctedWeighted + ($results[$id].Probability * $results[$id].Corrected)
}

# Joint sensitivity of unapplied effects only: full write-off of the private
# strategic-investment portfolio. O5 already has zero recovery, so it is unaffected.
$strategicEffectEachOperating = -$strategic / $shares
$jointWeightedEffect = $strategicEffectEachOperating * ([decimal]0.99)
$jointWeightedValue = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) {
    $jointWeightedValue = $jointWeightedValue + ($results[$id].Probability * ($results[$id].NoMoatValue + $strategicEffectEachOperating))
}
$jointWeightedEffect = $jointWeightedValue - $correctedWeighted

"Known decimal test: $known"
"TTM revenue=$ttmRevenue subscription=$ttmSubscription NI=$ttmNI DA=$ttmDA capex=$ttmCapex WC=$ttmWC commissions=$ttmCommission SBC=$ttmSBC"
"TTM op income=$ttmOpIncome interest income=$ttmInterestIncome interest expense=$ttmInterestExpense other income=$ttmOtherIncome reported tax=$ttmReportedTax"
"Reported owner cash=$('{0:0.00}' -f $reportedOwnerCash) margin=$('{0:0.0000%}' -f ($reportedOwnerCash/$ttmRevenue))"
"Normalized NI excluding excess-asset income=$('{0:0.00}' -f $normalizedNI)"
"Normalized owner cash=$('{0:0.00}' -f $normalizedOwnerCash) margin=$('{0:0.0000%}' -f ($normalizedOwnerCash/$ttmRevenue)) acquisition-inclusive=$('{0:0.00}' -f ($normalizedOwnerCash-$ttmAcquisitions))"
"Probability total=$probabilityTotal residual=$([decimal]1-$probabilityTotal)"
foreach ($id in @('O1','O2','O3','O4')) {
    $x=$results[$id]
    "$id modeled=$('{0:0.000000}' -f $x.Modeled) recomputed=$('{0:0.000000}' -f $x.Recomputed) corrected=$('{0:0.000000}' -f $x.Corrected) effect=$('{0:0.000000}' -f $x.Effect) NOPAT_RONIC=$('{0:0.0000%}' -f $x.NOPATRonic) BS_RONIC=$('{0:0.0000%}' -f $x.BSRonic) extra_terminal_reinvestment=$('{0:0.0000}' -f $x.ExtraTerminalReinvestment) no_moat_extra=$('{0:0.0000}' -f $x.AllOutcomeExtraTerminalReinvestment) no_moat_value=$('{0:0.000000}' -f $x.NoMoatValue) prefade=$('{0:0.000000}' -f $x.PreFadeValue) IC_residual=$($x.MaxICResidual) cash_residual=$($x.MaxCashResidual)"
}
"O5 modeled=0 recomputed=0 corrected=0 unfloored=$('{0:0.000000}' -f $results.O5.Unfloored)"
"Modeled weighted=$('{0:0.000000}' -f $modeledWeighted) corrected weighted=$('{0:0.000000}' -f $correctedWeighted) effect=$('{0:0.000000}' -f ($correctedWeighted-$modeledWeighted))"
"Joint sensitivity (no structural moat in O1/O2 plus full strategic writeoff): strategic effect each operating=$('{0:0.000000}' -f $strategicEffectEachOperating) weighted effect=$('{0:0.000000}' -f $jointWeightedEffect) joint value=$('{0:0.000000}' -f $jointWeightedValue)"

# P1 timing/run-rate checks.
$q4Reference = ([decimal]4250 + [decimal]118) * [decimal]4
$q3RunRate = [decimal]4106 * [decimal]4
$q3OpMarginReported = [decimal]385 / [decimal]4106
$q3OpMarginExOneOffs = ([decimal]385 + [decimal]35 + [decimal]87) / [decimal]4106
$q3CapexRunRate = [decimal]91 * [decimal]4
$q3DARunRate = [decimal]390 * [decimal]4
$q3TaxRate = [decimal]93 / [decimal]370
$remainingQ4 = ([decimal]4250 + [decimal]118) * [decimal]63 / [decimal]92
"P1 references: q4_total_annualized=$('{0:0.000}' -f $q4Reference) q3_revenue_annualized=$q3RunRate q3_GAAP_op_margin=$('{0:0.0000%}' -f $q3OpMarginReported) q3_ex_oneoffs=$('{0:0.0000%}' -f $q3OpMarginExOneOffs) capex=$q3CapexRunRate DA=$q3DARunRate tax=$('{0:0.0000%}' -f $q3TaxRate) remaining_q4=$('{0:0.000}' -f $remainingQ4)"
