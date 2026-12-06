$known = [decimal]1 / [decimal]4
Write-Output ("DECIMAL_TEST|1/4|{0}" -f $known)

function N2($v) { return ("{0:N2}" -f $v) }
function N4($v) { return ("{0:N4}" -f $v) }

[decimal]$baseGMV = 77326
[decimal]$baseTPV = 343056
[decimal]$shares = 50.696925
[decimal]$excessAssets = 3751
[decimal]$r = 0.0499 + 0.0420
[decimal]$g = 0.03
[decimal]$rr = $g / $r
[decimal]$noteCoupon = 58.5
[decimal]$noteGrossBeforeExpenses = 973.64

$specs = @(
    @{
        ID="EC"; Probability=[decimal]0.28
        GMVG=@([decimal]0.30,.25,.22,.19,.17,.15,.14,.14,.12,.05)
        CMon=@([decimal]0.255,.254,.254,.255,.257,.259,.260,.260,.259,.258)
        TPVG=@([decimal]0.35,.30,.26,.22,.19,.17,.15,.14,.12,.055)
        FMon=@([decimal]0.0400,.0395,.0395,.0400,.0410,.0420,.0430,.0435,.0435,.0430)
        OpM=@([decimal]0.085,.100,.115,.130,.140,.150,.160,.170,.175,.175)
        OtherM=@([decimal]-0.0135,-.0130,-.0125,-.0120,-.0115,-.0110,-.0105,-.0100,-.0100,-.0100)
        TaxR=@([decimal]0.27,.28,.28,.28,.28,.28,.28,.28,.28,.28)
        DAR=@([decimal]0.030,.030,.030,.030,.030,.030,.030,.030,.030,.030)
        CapexR=@([decimal]0.050,.048,.046,.044,.042,.040,.038,.037,.036,.035)
        WCR=@([decimal]0.020,.018,.016,.014,.012,.010,.009,.008,.007,.005)
        CreditR=@([decimal]0.100,.080,.060,.040,.030,.020,.015,.010,.008,0)
    },
    @{
        ID="BA"; Probability=[decimal]0.40
        GMVG=@([decimal]0.25,.20,.17,.14,.12,.10,.09,.08,.07,.045)
        CMon=@([decimal]0.255,.253,.251,.250,.250,.250,.249,.248,.247,.246)
        TPVG=@([decimal]0.30,.25,.21,.17,.14,.12,.10,.09,.08,.05)
        FMon=@([decimal]0.0407,.0402,.0400,.0400,.0402,.0404,.0404,.0403,.0400,.0398)
        OpM=@([decimal]0.070,.080,.090,.100,.110,.120,.125,.130,.130,.130)
        OtherM=@([decimal]-0.0140,-.0135,-.0130,-.0125,-.0120,-.0115,-.0110,-.0110,-.0110,-.0110)
        TaxR=@([decimal]0.28,.29,.29,.29,.29,.29,.29,.29,.29,.29)
        DAR=@([decimal]0.029,.029,.029,.029,.030,.030,.030,.030,.030,.030)
        CapexR=@([decimal]0.048,.046,.044,.042,.040,.038,.037,.036,.035,.035)
        WCR=@([decimal]0.020,.018,.016,.014,.012,.010,.009,.008,.007,.005)
        CreditR=@([decimal]0.080,.060,.045,.030,.025,.020,.015,.013,.012,0)
    },
    @{
        ID="PS"; Probability=[decimal]0.19
        GMVG=@([decimal]0.15,.12,.10,.08,.07,.06,.055,.05,.045,.04)
        CMon=@([decimal]0.248,.240,.235,.232,.230,.228,.226,.224,.222,.220)
        TPVG=@([decimal]0.20,.16,.13,.10,.08,.07,.06,.055,.05,.04)
        FMon=@([decimal]0.0430,.0415,.0400,.0390,.0385,.0380,.0375,.0370,.0365,.0360)
        OpM=@([decimal]0.045,.040,.040,.045,.050,.055,.060,.060,.065,.070)
        OtherM=@([decimal]-0.0150,-.0145,-.0140,-.0135,-.0130,-.0125,-.0120,-.0120,-.0120,-.0120)
        TaxR=@([decimal]0.28,.29,.29,.29,.29,.29,.29,.29,.29,.29)
        DAR=@([decimal]0.028,.028,.028,.028,.029,.029,.029,.029,.029,.029)
        CapexR=@([decimal]0.040,.038,.037,.036,.035,.035,.034,.033,.032,.032)
        WCR=@([decimal]0.015,.013,.011,.010,.009,.008,.007,.006,.005,.003)
        CreditR=@([decimal]0.070,.050,.035,.025,.020,.015,.013,.011,.010,0)
    },
    @{
        ID="CR"; Probability=[decimal]0.11
        GMVG=@([decimal]0.10,.08,.08,.08,.08,.07,.06,.055,.05,.04)
        CMon=@([decimal]0.250,.247,.245,.244,.244,.244,.243,.242,.241,.240)
        TPVG=@([decimal]0.05,-.05,.05,.08,.10,.10,.09,.08,.07,.04)
        FMon=@([decimal]0.0350,.0320,.0325,.0330,.0340,.0350,.0355,.0360,.0360,.0360)
        OpM=@([decimal]-0.020,.010,.040,.060,.070,.080,.085,.090,.090,.090)
        OtherM=@([decimal]-0.0200,-.0180,-.0160,-.0140,-.0135,-.0130,-.0130,-.0130,-.0130,-.0130)
        TaxR=@([decimal]0,.29,.29,.29,.29,.29,.29,.29,.29,.29)
        DAR=@([decimal]0.028,.028,.028,.028,.029,.029,.029,.029,.029,.029)
        CapexR=@([decimal]0.030,.025,.028,.030,.031,.032,.032,.032,.032,.032)
        WCR=@([decimal]0,-.005,0,.005,.007,.008,.008,.007,.006,.004)
        CreditR=@([decimal]-0.060,-.015,0,.005,.010,.012,.012,.012,.012,0)
    }
)

function Calculate($sp) {
    [decimal]$gmv = $baseGMV
    [decimal]$tpv = $baseTPV
    [decimal]$df = 1
    [decimal]$pvModel = 0
    [decimal]$pvNopat = 0
    [decimal]$pvCorrected = 0
    [decimal]$openingIC = 3000 - 6169 + 2725 + 2781 + 2049
    [decimal]$ic = $openingIC
    [decimal]$claim = $openingIC
    [decimal]$maxImbalance = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $gmv = $gmv * (1 + $sp.GMVG[$i])
        $tpv = $tpv * (1 + $sp.TPVG[$i])
        [decimal]$revenue = $gmv * $sp.CMon[$i] + $tpv * $sp.FMon[$i]
        [decimal]$opIncome = $revenue * $sp.OpM[$i]
        [decimal]$other = $revenue * $sp.OtherM[$i]
        [decimal]$pretaxModel = $opIncome + $other
        [decimal]$taxModel = 0
        if ($pretaxModel -gt 0) { $taxModel = $pretaxModel * $sp.TaxR[$i] }
        [decimal]$niModel = $pretaxModel - $taxModel
        [decimal]$pretaxCorrected = $pretaxModel - $noteCoupon
        [decimal]$taxCorrected = 0
        if ($pretaxCorrected -gt 0) { $taxCorrected = $pretaxCorrected * $sp.TaxR[$i] }
        [decimal]$niCorrected = $pretaxCorrected - $taxCorrected
        [decimal]$nopat = $opIncome * (1 - $sp.TaxR[$i])
        [decimal]$da = $revenue * $sp.DAR[$i]
        [decimal]$capex = $revenue * $sp.CapexR[$i]
        [decimal]$wc = $revenue * $sp.WCR[$i]
        [decimal]$netReinvestModel = 0
        [decimal]$netReinvestCorrected = 0
        if ($i -eq 9) {
            $netReinvestModel = $niModel * $rr
            $netReinvestCorrected = $nopat * $rr
        } else {
            [decimal]$credit = $revenue * $sp.CreditR[$i]
            $netReinvestModel = ($capex - $da) + $wc + $credit
            $netReinvestCorrected = $netReinvestModel
        }
        [decimal]$ocModel = $niModel - $netReinvestModel
        [decimal]$ocNopat = $niModel - $netReinvestCorrected
        [decimal]$ocCorrected = $niCorrected - $netReinvestCorrected
        $df = $df * (1 + $r)
        $pvModel = $pvModel + $ocModel / $df
        $pvNopat = $pvNopat + $ocNopat / $df
        $pvCorrected = $pvCorrected + $ocCorrected / $df

        $ic = $ic + $netReinvestCorrected
        [decimal]$ownerFunding = 0
        [decimal]$distribution = 0
        if ($ocCorrected -lt 0) { $ownerFunding = -$ocCorrected } else { $distribution = $ocCorrected }
        $claim = $claim + $niCorrected + $ownerFunding - $distribution
        [decimal]$imbalance = $ic - $claim
        if ($imbalance -lt 0) { $imbalance = -$imbalance }
        if ($imbalance -gt $maxImbalance) { $maxImbalance = $imbalance }
        [decimal]$ocMargin = 0
        if ($revenue -ne 0) { $ocMargin = $ocCorrected / $revenue }
        $rows += @{P=$i+1; Revenue=$revenue; NOPAT=$nopat; NIModel=$niModel; NICorrected=$niCorrected; NetReinvest=$netReinvestCorrected; OCModel=$ocModel; OCNopat=$ocNopat; OCCorrected=$ocCorrected; OCMargin=$ocMargin; IC=$ic; Claim=$claim; OwnerFunding=$ownerFunding; Distribution=$distribution}
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalOpIncome = $terminalRevenue * $sp.OpM[9]
    [decimal]$terminalOther = $terminalRevenue * $sp.OtherM[9]
    [decimal]$terminalPretaxModel = $terminalOpIncome + $terminalOther
    [decimal]$terminalTaxModel = $terminalPretaxModel * $sp.TaxR[9]
    [decimal]$terminalNIModel = $terminalPretaxModel - $terminalTaxModel
    [decimal]$terminalPretaxCorrected = $terminalPretaxModel - $noteCoupon
    [decimal]$terminalTaxCorrected = $terminalPretaxCorrected * $sp.TaxR[9]
    [decimal]$terminalNICorrected = $terminalPretaxCorrected - $terminalTaxCorrected
    [decimal]$terminalNOPAT = $terminalOpIncome * (1 - $sp.TaxR[9])
    [decimal]$terminalReinvestModel = $terminalNIModel * $rr
    [decimal]$terminalReinvestCorrected = $terminalNOPAT * $rr
    [decimal]$terminalOCModel = $terminalNIModel - $terminalReinvestModel
    [decimal]$terminalOCNopat = $terminalNIModel - $terminalReinvestCorrected
    [decimal]$terminalOCCorrected = $terminalNICorrected - $terminalReinvestCorrected
    [decimal]$tvModel = $terminalOCModel / ($r - $g)
    [decimal]$tvNopat = $terminalOCNopat / ($r - $g)
    [decimal]$tvCorrected = $terminalOCCorrected / ($r - $g)
    [decimal]$modelValue = ($pvModel + $tvModel / $df + $excessAssets) / $shares
    [decimal]$nopatValue = ($pvNopat + $tvNopat / $df + $excessAssets) / $shares
    [decimal]$correctedValue = ($pvCorrected + $tvCorrected / $df + $excessAssets) / $shares

    # Hold P7 net-income and reinvestment margins for the P11 cash flow, as the model's fade check specifies.
    $p7 = $rows[6]
    [decimal]$p7NIMargin = $p7.NIModel / $p7.Revenue
    [decimal]$p7ReinvestMargin = $p7.NetReinvest / $p7.Revenue
    [decimal]$p7HeldOC = $terminalRevenue * ($p7NIMargin - $p7ReinvestMargin)
    [decimal]$p7HeldValue = ($pvModel + ($p7HeldOC / ($r - $g)) / $df + $excessAssets) / $shares

    return @{
        ID=$sp.ID; Probability=$sp.Probability; Rows=$rows; PVModel=$pvModel; PVNopat=$pvNopat; PVCorrected=$pvCorrected
        TerminalRevenue=$terminalRevenue; TerminalNIModel=$terminalNIModel; TerminalNICorrected=$terminalNICorrected; TerminalNOPAT=$terminalNOPAT
        TerminalReinvestModel=$terminalReinvestModel; TerminalReinvestCorrected=$terminalReinvestCorrected
        TerminalOCModel=$terminalOCModel; TerminalOCNopat=$terminalOCNopat; TerminalOCCorrected=$terminalOCCorrected
        TVModel=$tvModel; TVNopat=$tvNopat; TVCorrected=$tvCorrected; ModelValue=$modelValue; NopatValue=$nopatValue
        CorrectedValue=$correctedValue; P7HeldValue=$p7HeldValue; MaxImbalance=$maxImbalance
    }
}

$results = @()
foreach ($sp in $specs) { $results += Calculate $sp }

# Funding Failure is a one-period pre-event receipt and a zero common recovery.
[decimal]$ffRevenue = 38000
[decimal]$ffOpIncome = $ffRevenue * .01
[decimal]$ffOtherModel = $ffRevenue * -.03
[decimal]$ffNIModel = $ffOpIncome + $ffOtherModel
[decimal]$ffNICorrected = $ffNIModel - $noteCoupon
[decimal]$ffNetReinvest = ($ffRevenue*.04-$ffRevenue*.028)+($ffRevenue*.01)+($ffRevenue*.08)
[decimal]$ffOCModel = $ffNIModel - $ffNetReinvest
[decimal]$ffOCCorrected = $ffNICorrected - $ffNetReinvest
[decimal]$ffModelUnfloored = ($ffOCModel/(1+$r)+$excessAssets)/$shares
[decimal]$ffCorrectedUnfloored = ($ffOCCorrected/(1+$r)+$excessAssets)/$shares
[decimal]$ffModelValue = 0
if ($ffModelUnfloored -gt 0) { $ffModelValue = $ffModelUnfloored }
[decimal]$ffCorrectedValue = 0
if ($ffCorrectedUnfloored -gt 0) { $ffCorrectedValue = $ffCorrectedUnfloored }

[decimal]$weightedModel = 0
[decimal]$weightedNopat = 0
[decimal]$weightedCorrected = 0
foreach ($result in $results) {
    $weightedModel += $result.Probability * $result.ModelValue
    $weightedNopat += $result.Probability * $result.NopatValue
    $weightedCorrected += $result.Probability * $result.CorrectedValue
}
$weightedModel += [decimal].02 * $ffModelValue
$weightedNopat += [decimal].02 * $ffModelValue
$weightedCorrected += [decimal].02 * $ffCorrectedValue

Write-Output ("RATE|Treasury|0.0499|ERP|0.0420|r|{0}|RR|{1}" -f (N4 $r),(N4 $rr))
foreach ($row in $results[0].Rows) {
    Write-Output ("EC_CHECK|P{0}|Revenue|{1}|NI|{2}|Reinvest|{3}|OC|{4}" -f $row.P,(N2 $row.Revenue),(N2 $row.NIModel),(N2 $row.NetReinvest),(N2 $row.OCModel))
}
Write-Output ("EC_TERMINAL_CHECK|Revenue|{0}|NI|{1}|ReinvestModel|{2}|OCModel|{3}|TVModel|{4}|PVExplicit|{5}" -f (N2 $results[0].TerminalRevenue),(N2 $results[0].TerminalNIModel),(N2 $results[0].TerminalReinvestModel),(N2 $results[0].TerminalOCModel),(N2 $results[0].TVModel),(N2 $results[0].PVModel))
foreach ($result in $results) { Write-Output ("NOPAT_TERMINAL|{0}|NOPAT|{1}|Reinvest|{2}|OwnerCashBeforeNote|{3}" -f $result.ID,(N2 $result.TerminalNOPAT),(N2 $result.TerminalReinvestCorrected),(N2 $result.TerminalOCNopat)) }
foreach ($result in $results) { Write-Output ("NOPAT_P10|{0}|OwnerCash|{1}|Margin|{2}" -f $result.ID,(N2 $result.Rows[9].OCNopat),(N4 ($result.Rows[9].OCNopat/$result.Rows[9].Revenue))) }
Write-Output "OUTCOME|Model|NOPAT_only|Corrected|NOPAT_effect|Coupon_effect|TerminalNOPAT|TerminalReinvest|TerminalOC|P10_OCM|P7Held|P10_IC|P10_Claim|MaxBSImbalance"
foreach ($result in $results) {
    Write-Output ("OUTCOME|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}" -f $result.ID,(N2 $result.ModelValue),(N2 $result.NopatValue),(N2 $result.CorrectedValue),(N2 ($result.NopatValue-$result.ModelValue)),(N2 ($result.CorrectedValue-$result.NopatValue)),(N2 $result.TerminalNOPAT),(N2 $result.TerminalReinvestCorrected),(N2 $result.TerminalOCCorrected),(N4 $result.Rows[9].OCMargin),(N2 $result.P7HeldValue),(N2 $result.Rows[9].IC),(N2 $result.Rows[9].Claim),(N4 $result.MaxImbalance))
}
Write-Output ("OUTCOME|FF|{0}|{0}|{1}|0.00|{2}|n/a|n/a|n/a|n/a|n/a|n/a|n/a|n/a" -f (N2 $ffModelValue),(N2 $ffCorrectedValue),(N2 ($ffCorrectedValue-$ffModelValue)))
Write-Output ("WEIGHTED|Model|{0}|NOPAT_only|{1}|Corrected|{2}|NOPAT_effect|{3}|Coupon_effect|{4}" -f (N2 $weightedModel),(N2 $weightedNopat),(N2 $weightedCorrected),(N2 ($weightedNopat-$weightedModel)),(N2 ($weightedCorrected-$weightedNopat)))
Write-Output ("FF_UNFLOORED|Model|{0}|Corrected|{1}" -f (N2 $ffModelUnfloored),(N2 $ffCorrectedUnfloored))
Write-Output "DCF_CORRECTED|ID|PVExplicit|PVTerminal|ExcessAssets|EquityValue|PerShare"
foreach ($result in $results) {
    [decimal]$pvTerminalCorrected = $result.TVCorrected / ((1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r))
    [decimal]$equityCorrected = $result.PVCorrected + $pvTerminalCorrected + $excessAssets
    Write-Output ("DCF_CORRECTED|{0}|{1}|{2}|{3}|{4}|{5}" -f $result.ID,(N2 $result.PVCorrected),(N2 $pvTerminalCorrected),(N2 $excessAssets),(N2 $equityCorrected),(N2 $result.CorrectedValue))
}
Write-Output "DCF_NOPAT_ONLY|ID|PVExplicit|PVTerminal|ExcessAssets|EquityValue|PerShare"
foreach ($result in $results) {
    [decimal]$pvTerminalNopat = $result.TVNopat / ((1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r)*(1+$r))
    [decimal]$equityNopat = $result.PVNopat + $pvTerminalNopat + $excessAssets
    Write-Output ("DCF_NOPAT_ONLY|{0}|{1}|{2}|{3}|{4}|{5}" -f $result.ID,(N2 $result.PVNopat),(N2 $pvTerminalNopat),(N2 $excessAssets),(N2 $equityNopat),(N2 $result.NopatValue))
}

# One joint, unapplied upper-bound sensitivity: all underwriter purchase proceeds remain distributable at valuation.
Write-Output "SENSITIVITY|Outcome|Corrected|CashRetainedValue|Effect"
foreach ($result in $results) {
    [decimal]$sens = $result.CorrectedValue + $noteGrossBeforeExpenses/$shares
    Write-Output ("SENSITIVITY|{0}|{1}|{2}|{3}" -f $result.ID,(N2 $result.CorrectedValue),(N2 $sens),(N2 ($sens-$result.CorrectedValue)))
}
[decimal]$ffSensUnfloored = $ffCorrectedUnfloored + $noteGrossBeforeExpenses/$shares
[decimal]$ffSens = 0
if ($ffSensUnfloored -gt 0) { $ffSens = $ffSensUnfloored }
Write-Output ("SENSITIVITY|FF|{0}|{1}|{2}" -f (N2 $ffCorrectedValue),(N2 $ffSens),(N2 ($ffSens-$ffCorrectedValue)))
[decimal]$weightedSens = 0
foreach ($result in $results) { $weightedSens += $result.Probability * ($result.CorrectedValue + $noteGrossBeforeExpenses/$shares) }
$weightedSens += [decimal].02 * $ffSens
Write-Output ("SENSITIVITY|Weighted|{0}|{1}|{2}" -f (N2 $weightedCorrected),(N2 $weightedSens),(N2 ($weightedSens-$weightedCorrected)))
Write-Output "JOINT_RANGE|Outcome|NOPATBase|CouponOnlyLow|CouponPlusCashHigh|LowEffect|HighEffect"
foreach ($result in $results) {
    [decimal]$jointHigh = $result.CorrectedValue + $noteGrossBeforeExpenses/$shares
    Write-Output ("JOINT_RANGE|{0}|{1}|{2}|{3}|{4}|{5}" -f $result.ID,(N2 $result.NopatValue),(N2 $result.CorrectedValue),(N2 $jointHigh),(N2 ($result.CorrectedValue-$result.NopatValue)),(N2 ($jointHigh-$result.NopatValue)))
}
Write-Output ("JOINT_RANGE|FF|{0}|{1}|{2}|{3}|{4}" -f (N2 $ffModelValue),(N2 $ffCorrectedValue),(N2 $ffSens),(N2 ($ffCorrectedValue-$ffModelValue)),(N2 ($ffSens-$ffModelValue)))
Write-Output ("JOINT_RANGE|Weighted|{0}|{1}|{2}|{3}|{4}" -f (N2 $weightedNopat),(N2 $weightedCorrected),(N2 $weightedSens),(N2 ($weightedCorrected-$weightedNopat)),(N2 ($weightedSens-$weightedNopat)))

# Independently recheck research's TTM arithmetic and the probability partition.
[decimal]$ttmRevenue = 28893 + 19014 - 12725
[decimal]$ttmNI = 1997 + 883 - 1017
[decimal]$ttmDA = 818 + 538 - 371
[decimal]$ttmCapex = 1327 + 712 - 543
[decimal]$ttmWC = 602 + 896 - 882
[decimal]$ttmCredit = 4307 + 2851 - 1586
[decimal]$ttmOC = $ttmNI + $ttmDA - $ttmCapex - $ttmWC - $ttmCredit
[decimal]$probability = .28 + .40 + .19 + .11 + .02
Write-Output ("TTM|Revenue|{0}|NI|{1}|DA|{2}|Capex|{3}|WC|{4}|Credit|{5}|OwnerCash|{6}" -f $ttmRevenue,$ttmNI,$ttmDA,$ttmCapex,$ttmWC,$ttmCredit,$ttmOC)
Write-Output ("PROBABILITY|{0}" -f (N4 $probability))

[decimal]$q2RevenueRunRate = 10169 * 4
[decimal]$q2OpMargin = 683 / 10169
[decimal]$q2CapexRunRate = (712 - 271) * 4
[decimal]$q2DARunRate = (538 - 246) * 4
Write-Output ("P1_RUNRATE|Revenue|{0}|OpMargin|{1}|Capex|{2}|DA|{3}" -f $q2RevenueRunRate,(N4 $q2OpMargin),$q2CapexRunRate,$q2DARunRate)
Write-Output "P1_TEST|ID|Revenue|RevenueDev|OpMargin|OpMarginDev|Capex|CapexDev|DA|DADev"
for ($k = 0; $k -lt $results.Count; $k++) {
    $result = $results[$k]
    $sp = $specs[$k]
    $row = $result.Rows[0]
    [decimal]$p1Capex = $row.Revenue * $sp.CapexR[0]
    [decimal]$p1DA = $row.Revenue * $sp.DAR[0]
    Write-Output ("P1_TEST|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $result.ID,(N2 $row.Revenue),(N4 ($row.Revenue/$q2RevenueRunRate-1)),(N4 $sp.OpM[0]),(N4 ($sp.OpM[0]/$q2OpMargin-1)),(N2 $p1Capex),(N4 ($p1Capex/$q2CapexRunRate-1)),(N2 $p1DA),(N4 ($p1DA/$q2DARunRate-1)))
}
[decimal]$ffOpMargin = .01
[decimal]$ffCapex = $ffRevenue*.04
[decimal]$ffDA = $ffRevenue*.028
Write-Output ("P1_TEST|FF|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f (N2 $ffRevenue),(N4 ($ffRevenue/$q2RevenueRunRate-1)),(N4 $ffOpMargin),(N4 ($ffOpMargin/$q2OpMargin-1)),(N2 $ffCapex),(N4 ($ffCapex/$q2CapexRunRate-1)),(N2 $ffDA),(N4 ($ffDA/$q2DARunRate-1)))
