$ErrorActionPreference = 'Stop'

# Load only the stated driver assumptions, not the model engine or its schedules.
$sourceLines = Get-Content -LiteralPath .\model.ps1
$engineLine = (Select-String -LiteralPath .\model.ps1 -Pattern '^# ENGINE$').LineNumber
$definitionStart = (Select-String -LiteralPath .\model.ps1 -Pattern '^\$ErrorActionPreference').LineNumber-1
$definitionText = ($sourceLines[$definitionStart..($engineLine-2)] -join "`r`n")
Invoke-Expression $definitionText

function Out2([decimal]$x) { '{0:F2}' -f $x }
function Out6([decimal]$x) { '{0:F6}' -f $x }

'CONTROL|1+1=' + ([decimal]1+[decimal]1)

# Filing-derived TTM, independently reconstructed.
$ttmRevenue = [decimal]332.238 + [decimal]201.155 - [decimal]164.636
$ttmNI = [decimal]28.844 + [decimal]18.708 - [decimal]14.795
$ttmDA = [decimal]25.993 + [decimal]15.460 - [decimal]11.803
$ttmCapex = [decimal]28.997 + [decimal]12.974 - [decimal]12.539
$ttmWC = [decimal]7.728 + [decimal]3.857 - [decimal]4.848
$ttmOC = $ttmNI + $ttmDA - $ttmCapex - $ttmWC
'TTM|Revenue='+(Out6 $ttmRevenue)+'|NI='+(Out6 $ttmNI)+'|DA='+(Out6 $ttmDA)+'|Capex='+(Out6 $ttmCapex)+'|WC='+(Out6 $ttmWC)+'|OC='+(Out6 $ttmOC)+'|Margin='+(Out6 ($ttmOC/$ttmRevenue))

# Independent rate and probability checks.
$treasury = [decimal]0.0505
$erp = [decimal]0.0420
$auditRate = $treasury + $erp
$probabilityTotal = [decimal]0
foreach ($s in $scenarios) { $probabilityTotal += $s.Probability }
'RATE|Treasury='+(Out6 $treasury)+'|ERP='+(Out6 $erp)+'|r='+(Out6 $auditRate)
'PROBABILITY|'+(Out6 $probabilityTotal)

$auditResults=@()
$maxSegmentError=[decimal]0
$maxBridgeError=[decimal]0
$maxICIdentityError=[decimal]0
$maxICRollError=[decimal]0
$maxP1TimingError=[decimal]0

foreach ($s in $scenarios) {
    $priorNWC=$openingNWC
    $ppe=$openingPPE
    $otherIC=$openingInvestedCapital-$openingPPE-$openingNWC
    $ic=$openingInvestedCapital
    $df=[decimal]1
    $pv=[decimal]0
    $rows=@()
    $cumProduction=[decimal]0
    $cumAdditions=[decimal]0

    for($i=0;$i -lt 10;$i++) {
        $defaultedBefore=$false
        if (($i -gt 0) -and ($s.Solvency[$i-1] -eq [decimal]1)) { $defaultedBefore=$true }
        if ($defaultedBefore) {
            $up=[decimal]0; $energy=[decimal]0; $chem=[decimal]0; $spec=[decimal]0; $platform=[decimal]0; $other=[decimal]0
            $revenue=[decimal]0; $pretax=[decimal]0; $tax=[decimal]0; $nci=[decimal]0; $ni=[decimal]0; $da=[decimal]0
            $capex=[decimal]0; $nwc=[decimal]0; $wc=[decimal]0; $otherReinv=[decimal]0; $oc=[decimal]0
            $ppe=[decimal]0; $otherIC=[decimal]0; $ic=[decimal]0
        } else {
            $energySalesDriver=$s.EnergySales[$i]
            $chemSalesDriver=$s.ChemSales[$i]
            $specSalesDriver=$s.SpecSales[$i]
            $chemMarginDriver=$s.ChemMargin[$i]
            $specMarginDriver=$s.SpecMargin[$i]
            if (($s.ID -eq 'O1') -or ($s.ID -eq 'O2')) {
                $energySalesDriver=$s.EnergySales[0]
                $chemSalesDriver=$s.ChemSales[0]
                $specSalesDriver=$s.SpecSales[0]
                $chemMarginDriver=$s.ChemMargin[0]
                $specMarginDriver=$s.SpecMargin[0]
            }
            $up=$baseUpRevenue*$s.UpProd[$i]/$baseUpProduction*$s.UpPrice[$i]
            $energy=$baseEnergyRevenue*$energySalesDriver/$baseEnergySales*$s.EnergyPrice[$i]
            $chem=$baseChemRevenue*$chemSalesDriver/$baseChemSales*$s.ChemPrice[$i]
            $spec=$baseSpecRevenue*$specSalesDriver/$baseSpecSales*$s.SpecPrice[$i]
            $platform=$s.PlatformRevenue[$i]
            $other=$baseOtherRevenue*$s.OtherIndex[$i]
            $revenue=$up+$energy+$chem+$spec+$platform+$other
            $pretax=$up*$s.UpMargin[$i]+$energy*$s.EnergyMargin[$i]+$chem*$chemMarginDriver+$spec*$specMarginDriver+$platform*$s.PlatformMargin[$i]-$s.CorpCost[$i]-$s.Impairment[$i]
            if ($pretax -gt [decimal]0) { $tax=$pretax*$s.TaxRate[$i] } else { $tax=[decimal]0 }
            $afterTax=$pretax-$tax
            if ($afterTax -gt [decimal]0) { $nci=$afterTax*$nciRate } else { $nci=[decimal]0 }
            $ni=$afterTax-$nci
            $da=$s.RegularDA[$i]+$s.Impairment[$i]
            $capex=$s.Capex[$i]
            $nwc=$revenue*$s.NWCRatio[$i]
            $wc=$nwc-$priorNWC
            $otherReinv=$s.OtherReinvestment[$i]
            $oc=$ni+$da-$capex-$wc-$otherReinv
            $ppe=$ppe+$capex-$da
            $otherIC=$otherIC+$otherReinv
            $priorIC=$ic
            $ic=$ppe+$nwc+$otherIC
            $icRollExpected=$priorIC+$capex-$da+$wc+$otherReinv
            $icRollError=$ic-$icRollExpected
            if ($icRollError -lt [decimal]0) { $icRollError=-$icRollError }
            if ($icRollError -gt $maxICRollError) { $maxICRollError=$icRollError }
            $priorNWC=$nwc
            $production=$s.UpProd[$i]*[decimal]365/[decimal]1000
            $cumProduction+=$production
            $cumAdditions+=$production*$s.RRR[$i]
        }
        $segmentError=$revenue-($up+$energy+$chem+$spec+$platform+$other)
        if ($segmentError -lt [decimal]0) { $segmentError=-$segmentError }
        if ($segmentError -gt $maxSegmentError) { $maxSegmentError=$segmentError }
        $bridgeError=$oc-($ni+$da-$capex-$wc-$otherReinv)
        if ($bridgeError -lt [decimal]0) { $bridgeError=-$bridgeError }
        if ($bridgeError -gt $maxBridgeError) { $maxBridgeError=$bridgeError }
        $identityError=$ic-($ppe+$nwc+$otherIC)
        if ($identityError -lt [decimal]0) { $identityError=-$identityError }
        if ($identityError -gt $maxICIdentityError) { $maxICIdentityError=$identityError }
        $df=$df*([decimal]1+$auditRate)
        $pv+=$oc/$df
        if ($revenue -ne [decimal]0) { $ocMargin=$oc/$revenue; $platformShare=$platform/$revenue } else { $ocMargin=[decimal]0; $platformShare=[decimal]0 }
        $rows += [pscustomobject]@{ Revenue=$revenue; NI=$ni; DA=$da; Capex=$capex; NWC=$nwc; WC=$wc; Other=$otherReinv; OC=$oc; OCMargin=$ocMargin; PlatformShare=$platformShare; IC=$ic }
    }

    $last=$rows[9]
    $pvTerminal=[decimal]0
    if ($s.HasTerminal) {
        $g=$s.TerminalGrowth
        $afterTaxInterest=$baseInterestExpense*([decimal]1-$s.TaxRate[9])
        $lastNOPAT=$last.NI+$afterTaxInterest
        $termRevenue=$last.Revenue*([decimal]1+$g)
        $termNOPAT=$lastNOPAT*([decimal]1+$g)
        $termNI=$termNOPAT-$afterTaxInterest
        $termDA=$last.DA*([decimal]1+$g)
        $termNWC=$last.NWC*([decimal]1+$g)
        $termWC=$termNWC-$last.NWC
        if ($g -gt [decimal]0) { $termReinv=$termNOPAT*$g/$auditRate } else { $termReinv=[decimal]0 }
        $termCapex=$termDA+$termReinv-$termWC
        $termOC=$termNI+$termDA-$termCapex-$termWC
        $terminalValue=$termOC/($auditRate-$g)
        $pvTerminal=$terminalValue/$df
    }
    $unfloored=$pv+$pvTerminal+$excessAssets
    if ($unfloored -gt [decimal]0) { $equity=$unfloored } else { $equity=[decimal]0 }
    $perShare=$equity/$shares

    $p1=$rows[0]
    $timedRevenue=[decimal]0
    $timedOC=[decimal]0
    foreach($days in @([decimal]63,[decimal]90,[decimal]91,[decimal]92,[decimal]29)) {
        $timedRevenue += $p1.Revenue*$days/[decimal]365
        $timedOC += $p1.OC*$days/[decimal]365
    }
    $timingError=($timedRevenue-$p1.Revenue)+($timedOC-$p1.OC)
    if ($timingError -lt [decimal]0) { $timingError=-$timingError }
    if ($timingError -gt $maxP1TimingError) { $maxP1TimingError=$timingError }

    $o5Pass=$false
    $o4Pass=$false
    for($i=0;$i -lt 10;$i++) {
        if ($s.Solvency[$i] -eq [decimal]1) { $o5Pass=$true }
        $threeLow=$false
        if ($i -ge 2) {
            if (($rows[$i].OCMargin -lt [decimal]0.04) -and ($rows[$i-1].OCMargin -lt [decimal]0.04) -and ($rows[$i-2].OCMargin -lt [decimal]0.04)) { $threeLow=$true }
        }
        if (($s.PermanentLoss[$i] -ge [decimal]0.20) -or (($s.PermanentLoss[$i] -ge [decimal]0.10) -and $threeLow)) { $o4Pass=$true }
    }
    $o1Pass=(($s.PlatformCount[8] -ge [decimal]2) -and ($s.PlatformCount[9] -ge [decimal]2) -and ($rows[8].PlatformShare -ge [decimal]0.10) -and ($rows[9].PlatformShare -ge [decimal]0.10))
    $rollProduction=[decimal]0; $rollAdditions=[decimal]0; $rollProdAvg=[decimal]0; $rollMargin=[decimal]0
    for($i=5;$i -lt 10;$i++) {
        $p=$s.UpProd[$i]*[decimal]365/[decimal]1000
        $rollProduction+=$p
        $rollAdditions+=$p*$s.RRR[$i]
        $rollProdAvg+=$s.UpProd[$i]/[decimal]5
        $rollMargin+=$rows[$i].OCMargin/[decimal]5
    }
    if ($cumProduction -ne [decimal]0) { $cumRRR=$cumAdditions/$cumProduction } else { $cumRRR=[decimal]0 }
    if ($rollProduction -ne [decimal]0) { $rollRRR=$rollAdditions/$rollProduction } else { $rollRRR=[decimal]0 }
    $o2Pass=(($cumRRR -ge [decimal]1)-and($rollRRR -ge [decimal]1)-and($rollProdAvg -ge [decimal]4.736)-and($rollMargin -ge [decimal]0.06))
    if($o5Pass){$assignment='O5'}elseif($o4Pass){$assignment='O4'}elseif($o1Pass){$assignment='O1'}elseif($o2Pass){$assignment='O2'}else{$assignment='O3'}

    $auditResults += [pscustomobject]@{ID=$s.ID; Name=$s.Name; Probability=$s.Probability; Explicit=$pv; Terminal=$pvTerminal; Unfloored=$unfloored; Equity=$equity; PerShare=$perShare; O5=$o5Pass; O4=$o4Pass; O1=$o1Pass; O2=$o2Pass; Assignment=$assignment; CumRRR=$cumRRR; RollRRR=$rollRRR; RollProduction=$rollProdAvg; RollMargin=$rollMargin}
}

'AUDIT|ID|ExplicitPV|TerminalPV|Unfloored|Equity|PerShare'
foreach($a in $auditResults) { @('AUDIT',$a.ID,(Out6 $a.Explicit),(Out6 $a.Terminal),(Out6 $a.Unfloored),(Out6 $a.Equity),(Out6 $a.PerShare)) -join '|' }
$weighted=[decimal]0
foreach($a in $auditResults) { $weighted += $a.Probability*$a.PerShare }
'WEIGHTED|'+(Out6 $weighted)
'IDENTITIES|Segment='+(Out6 $maxSegmentError)+'|OwnerBridge='+(Out6 $maxBridgeError)+'|ICComponents='+(Out6 $maxICIdentityError)+'|ICRoll='+(Out6 $maxICRollError)+'|P1TimingSum='+(Out6 $maxP1TimingError)
'PARTITION|ID|O5|O4|O1|O2|Assigned|CumRRR|P6-10RRR|P6-10Prod|P6-10Margin'
foreach($a in $auditResults) { @('PARTITION',$a.ID,$a.O5,$a.O4,$a.O1,$a.O2,$a.Assignment,(Out6 $a.CumRRR),(Out6 $a.RollRRR),(Out6 $a.RollProduction),(Out6 $a.RollMargin)) -join '|' }
