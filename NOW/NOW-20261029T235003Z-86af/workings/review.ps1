$ErrorActionPreference = 'Stop'

# Decimal arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3

$r = [decimal]0.0918
$terminalTax = [decimal]0.21
$shares = [decimal]1050
$excessAssets = [decimal]7511
$startRevenue = [decimal]15431
$startSubscription = [decimal]15002
$startServices = [decimal]429
$interest = @([decimal]315,[decimal]320,[decimal]330,[decimal]370,[decimal]380,[decimal]385,[decimal]390,[decimal]400,[decimal]405,[decimal]410)
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

# Recheck the baseline changed in Refute: FY2025 + 9M2026 - 9M2025.
$ttmRevenue = [decimal]13278 + [decimal]11863 - [decimal]9710
$ttmNetIncome = [decimal]1748 + [decimal]1044 - [decimal]1347
$ttmDA = [decimal]738 + [decimal]1055 - [decimal]526
$ttmCapex = [decimal]868 + [decimal]346 - [decimal]630
$ttmWCInvestment = [decimal]-787 + [decimal]665 - [decimal]335
$ttmCommissionInvestment = [decimal]137 + [decimal]70 - [decimal]8
$ttmOperatingIncome = [decimal]1824 + [decimal]1050 - [decimal]1381
$ttmInterestExpense = [decimal]23 + [decimal]153 - [decimal]18
$reportedOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmCommissionInvestment
$normalizedNetIncome = ($ttmOperatingIncome - $ttmInterestExpense) * ([decimal]1 - $terminalTax)
$normalizedOwnerCash = $normalizedNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmCommissionInvestment

$inputs = @{
    O1 = @{
        Name='AI execution standard'; Probability=[decimal]0.30; G=[decimal]0.03; WC=[decimal]-0.12; ApplyRonicCap=$false
        Sub=@([decimal]0.2145,[decimal]0.18,[decimal]0.16,[decimal]0.135,[decimal]0.11,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05)
        Services=@([decimal]0.2587,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        Op=@([decimal]0.125,[decimal]0.18,[decimal]0.23,[decimal]0.27,[decimal]0.29,[decimal]0.30,[decimal]0.305,[decimal]0.31,[decimal]0.313,[decimal]0.315)
        DA=@([decimal]0.075,[decimal]0.068,[decimal]0.058,[decimal]0.05,[decimal]0.044,[decimal]0.04,[decimal]0.037,[decimal]0.035,[decimal]0.034,[decimal]0.033)
        Capex=@([decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.039,[decimal]0.04,[decimal]0.042,[decimal]0.043,[decimal]0.044,[decimal]0.045)
        Commission=@([decimal]0.011,[decimal]0.011,[decimal]0.012,[decimal]0.013,[decimal]0.014,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015)
        PriorValue=[decimal]110.856510
    }
    O2 = @{
        Name='Workflow compounder'; Probability=[decimal]0.49; G=[decimal]0.025; WC=[decimal]-0.10; ApplyRonicCap=$false
        Sub=@([decimal]0.1985,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.04)
        Services=@([decimal]0.2121,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        Op=@([decimal]0.12,[decimal]0.15,[decimal]0.175,[decimal]0.195,[decimal]0.215,[decimal]0.23,[decimal]0.24,[decimal]0.245,[decimal]0.25,[decimal]0.255)
        DA=@([decimal]0.075,[decimal]0.068,[decimal]0.06,[decimal]0.053,[decimal]0.047,[decimal]0.043,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.035)
        Capex=@([decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.039,[decimal]0.04,[decimal]0.041,[decimal]0.042,[decimal]0.043,[decimal]0.045)
        Commission=@([decimal]0.011,[decimal]0.011,[decimal]0.0115,[decimal]0.012,[decimal]0.0125,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.013)
        PriorValue=[decimal]70.914895
    }
    O3 = @{
        Name='Open-agent squeeze'; Probability=[decimal]0.12; G=[decimal]0.01; WC=[decimal]-0.05; ApplyRonicCap=$true
        Sub=@([decimal]0.0865,[decimal]0.07,[decimal]0.05,[decimal]0.03,[decimal]0.01,[decimal]0,[decimal]-0.01,[decimal]-0.015,[decimal]-0.01,[decimal]0)
        Services=@([decimal]0.1655,[decimal]0.05,[decimal]0.03,[decimal]0,[decimal]-0.02,[decimal]-0.03,[decimal]-0.03,[decimal]-0.02,[decimal]-0.01,[decimal]0)
        Op=@([decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.06,[decimal]0.07,[decimal]0.08,[decimal]0.09,[decimal]0.10,[decimal]0.11)
        DA=@([decimal]0.075,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.046,[decimal]0.043,[decimal]0.041,[decimal]0.04)
        Capex=@([decimal]0.03,[decimal]0.03,[decimal]0.032,[decimal]0.033,[decimal]0.034,[decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.038)
        Commission=@([decimal]0.011,[decimal]0.011,[decimal]0.011,[decimal]0.0105,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01)
        PriorValue=[decimal]19.686446
    }
    O4 = @{
        Name='Integration fracture'; Probability=[decimal]0.08; G=[decimal]0.01; WC=[decimal]-0.05; ApplyRonicCap=$true
        Sub=@([decimal]-0.00347,[decimal]-0.05,[decimal]-0.02,[decimal]0.01,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.02,[decimal]0.015,[decimal]0.01)
        Services=@([decimal]0.04895,[decimal]-0.05,[decimal]-0.03,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.01,[decimal]0.01,[decimal]0.01)
        Op=@([decimal]-0.05,[decimal]-0.08,[decimal]-0.02,[decimal]0.02,[decimal]0.05,[decimal]0.07,[decimal]0.08,[decimal]0.09,[decimal]0.10,[decimal]0.11)
        DA=@([decimal]0.085,[decimal]0.08,[decimal]0.075,[decimal]0.065,[decimal]0.058,[decimal]0.053,[decimal]0.05,[decimal]0.047,[decimal]0.043,[decimal]0.04)
        Capex=@([decimal]0.025,[decimal]0.025,[decimal]0.028,[decimal]0.03,[decimal]0.032,[decimal]0.034,[decimal]0.036,[decimal]0.038,[decimal]0.041,[decimal]0.043)
        Commission=@([decimal]0.01,[decimal]0.009,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.006)
        PriorValue=[decimal]13.420896
    }
}

$results = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    $a = $inputs[$id]
    $sub = $startSubscription
    $services = $startServices
    $priorRevenue = $startRevenue
    $discountFactor = [decimal]1
    $explicitPV = [decimal]0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $sub = $sub * ([decimal]1 + $a.Sub[$i])
        $services = $services * ([decimal]1 + $a.Services[$i])
        $revenue = $sub + $services
        $operatingIncome = $revenue * $a.Op[$i]
        $pretaxIncome = $operatingIncome - $interest[$i]
        if ($pretaxIncome -gt [decimal]0) {
            if ($i -eq 0) { $taxRate = [decimal]0.22 } else { $taxRate = [decimal]0.21 }
            $tax = $pretaxIncome * $taxRate
        } else {
            $taxRate = [decimal]0
            $tax = [decimal]0
        }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $a.DA[$i]
        $capex = $revenue * $a.Capex[$i]
        $wcInvestment = ($revenue - $priorRevenue) * $a.WC
        $commissionInvestment = $revenue * $a.Commission[$i]
        $netReinvestment = $capex - $da + $wcInvestment + $commissionInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $commissionInvestment
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pv = $ownerCash / $discountFactor
        $explicitPV = $explicitPV + $pv
        $rows += ,@(($i+1),$dates[$i],$revenue,$operatingIncome,$netIncome,$da,$capex,$wcInvestment,$commissionInvestment,$netReinvestment,$ownerCash,$discountFactor,$pv)
        $priorRevenue = $revenue
    }

    $last = $rows[9]
    $nopat10 = $last[3] * ([decimal]1 - $terminalTax)
    $modeledTerminalOwnerCash = $last[10] * ([decimal]1 + $a.G)
    $modeledTerminalReinvestment = $last[9] * ([decimal]1 + $a.G)
    $requiredTerminalReinvestment = $nopat10 * ([decimal]1 + $a.G) * $a.G / $r
    $extraReinvestment = [decimal]0
    if ($a.ApplyRonicCap -and ($requiredTerminalReinvestment -gt $modeledTerminalReinvestment)) {
        $extraReinvestment = $requiredTerminalReinvestment - $modeledTerminalReinvestment
    }
    $correctedTerminalOwnerCash = $modeledTerminalOwnerCash - $extraReinvestment
    $uncorrectedTerminalValue = $modeledTerminalOwnerCash / ($r - $a.G)
    $correctedTerminalValue = $correctedTerminalOwnerCash / ($r - $a.G)
    $uncorrectedPVTerminal = $uncorrectedTerminalValue / $last[11]
    $correctedPVTerminal = $correctedTerminalValue / $last[11]
    $uncorrectedPerShare = ($explicitPV + $uncorrectedPVTerminal + $excessAssets) / $shares
    $correctedPerShare = ($explicitPV + $correctedPVTerminal + $excessAssets) / $shares

    $results[$id] = @{
        Rows=$rows; ExplicitPV=$explicitPV; NOPAT10=$nopat10
        ModeledTerminalReinvestment=$modeledTerminalReinvestment
        RequiredTerminalReinvestment=$requiredTerminalReinvestment
        ExtraReinvestment=$extraReinvestment
        TerminalOwnerCash=$correctedTerminalOwnerCash
        TerminalValue=$correctedTerminalValue; PVTerminal=$correctedPVTerminal
        UncorrectedValue=$uncorrectedPerShare; CorrectedValue=$correctedPerShare
    }
}

$probabilityTotal = [decimal]0.30 + [decimal]0.49 + [decimal]0.12 + [decimal]0.08 + [decimal]0.01
$weightedBefore = ($inputs.O1.Probability * $results.O1.UncorrectedValue) + ($inputs.O2.Probability * $results.O2.UncorrectedValue) + ($inputs.O3.Probability * $results.O3.UncorrectedValue) + ($inputs.O4.Probability * $results.O4.UncorrectedValue)
$weightedAfter = ($inputs.O1.Probability * $results.O1.CorrectedValue) + ($inputs.O2.Probability * $results.O2.CorrectedValue) + ($inputs.O3.Probability * $results.O3.CorrectedValue) + ($inputs.O4.Probability * $results.O4.CorrectedValue)
$weightedFromRoundedTable = ([decimal]0.30 * [decimal]110.86) + ([decimal]0.49 * [decimal]70.91) + ([decimal]0.12 * [decimal]19.55) + ([decimal]0.08 * [decimal]13.34)
$o3P3Growth = $inputs.O3.Sub[2]
$o3P4Growth = $inputs.O3.Sub[3]
$o3P10Growth = $inputs.O3.Sub[9]
$o3NumericPass = (($o3P3Growth -lt [decimal]0.07) -and ($o3P4Growth -lt [decimal]0.07) -and ($o3P10Growth -lt [decimal]0.05))
$o4P1OwnerCashMargin = $results.O4.Rows[0][10] / $results.O4.Rows[0][2]
$o4P2OwnerCashMargin = $results.O4.Rows[1][10] / $results.O4.Rows[1][2]
$o4NumericPass = (($o4P1OwnerCashMargin -lt [decimal]0.08) -and ($o4P2OwnerCashMargin -lt [decimal]0.08))

"Known decimal test=$known"
"TTM revenue=$ttmRevenue reportedNI=$ttmNetIncome reportedOwnerCash=$reportedOwnerCash reportedMargin=$($reportedOwnerCash/$ttmRevenue)"
"TTM normalizedNI=$normalizedNetIncome normalizedOwnerCash=$normalizedOwnerCash normalizedMargin=$($normalizedOwnerCash/$ttmRevenue)"
foreach ($id in @('O1','O2')) {
    $a = $inputs[$id]
    $x = $results[$id]
    "$id control recomputation: value=$($x.CorrectedValue) recorded=$($a.PriorValue) delta=$($x.CorrectedValue-$a.PriorValue)"
}
foreach ($id in @('O3','O4')) {
    $a = $inputs[$id]
    $x = $results[$id]
    "### $id $($a.Name)"
    '| P | End | Revenue | Operating income | Net income | D&A | Capex | WC inv. | Commission inv. | Owner cash | Discount factor | PV owner cash |'
    '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $x.Rows) {
        '| {0} | {1} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} | {7:0.00} | {8:0.00} | {9:0.00} | {10:0.000000} | {11:0.00} |' -f $row[0],$row[1],$row[2],$row[3],$row[4],$row[5],$row[6],$row[7],$row[8],$row[10],$row[11],$row[12]
    }
    "ExplicitPV=$($x.ExplicitPV) NOPAT10=$($x.NOPAT10) modeledP11Reinvestment=$($x.ModeledTerminalReinvestment) requiredP11Reinvestment=$($x.RequiredTerminalReinvestment) extraP11Reinvestment=$($x.ExtraReinvestment) correctedP11OwnerCash=$($x.TerminalOwnerCash) terminalValueP10=$($x.TerminalValue) pvTerminal=$($x.PVTerminal) uncorrectedValue=$($x.UncorrectedValue) correctedValue=$($x.CorrectedValue) recordedCorrectedDelta=$($x.CorrectedValue-$a.PriorValue)"
}
"ProbabilityTotal=$probabilityTotal residual=$([decimal]1-$probabilityTotal)"
"WeightedBefore=$weightedBefore WeightedAfter=$weightedAfter Delta=$($weightedAfter-$weightedBefore) WeightedFromRoundedTable=$weightedFromRoundedTable"
"O3 partition numeric test: P3SubGrowth=$o3P3Growth P4SubGrowth=$o3P4Growth P10SubGrowth=$o3P10Growth pass=$o3NumericPass; external displacement is the outcome's defining nonnumeric condition"
"O4 partition numeric test: P1OwnerCashMargin=$o4P1OwnerCashMargin P2OwnerCashMargin=$o4P2OwnerCashMargin pass=$o4NumericPass; named fracture is the outcome's defining nonnumeric condition"
