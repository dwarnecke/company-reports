$ErrorActionPreference = 'Stop'

# Load the original model inputs without emitting its report.
$null = . .\model_calc.ps1

function Refute-Outcome {
    param(
        $Outcome,
        [decimal]$Rate,
        [bool]$CorrectInterest = $true,
        [bool]$CorrectTerminal = $true,
        [bool]$CorrectO4Solvency = $true,
        [decimal]$FinancedCapexRate = [decimal]0,
        [bool]$UseTargetTax = $false,
        [bool]$UsePrefadeTerminal = $false,
        [bool]$CapUnsupportedRonic = $false
    )

    $merchant = $BaseMerchant
    $financial = $BaseFinancial
    $corporate = $BaseCorporate
    $previousRevenue = $BaseRevenue
    $factor = [decimal]1
    $sumPV = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        if (($Outcome.Event -gt 0) -and ($period -gt $Outcome.Event)) {
            $merchant=[decimal]0; $financial=[decimal]0; $corporate=[decimal]0; $revenue=[decimal]0
            $growth=[decimal]-1; $ebit=[decimal]0; $preTax=[decimal]0; $tax=[decimal]0; $ni=[decimal]0
            $da=[decimal]0; $capex=[decimal]0; $wc=[decimal]0; $other=[decimal]0; $sbc=[decimal]0
            $ownerCash=[decimal]0; $reinvest=[decimal]0; $ocm=[decimal]0; $debtProxy=[decimal]0
            $interest=[decimal]0; $taxRate=[decimal]0
        } else {
            $merchant = $merchant * ((D '1') + $Outcome.MV[$i]) * ((D '1') + $Outcome.MY[$i])
            $financial = $financial * ((D '1') + $Outcome.FA[$i]) * ((D '1') + $Outcome.FP[$i])
            $corporate = $corporate * ((D '1') + $Outcome.CG[$i])
            $revenue = $merchant + $financial + $corporate
            $growth = ($revenue / $previousRevenue) - (D '1')
            $da = $revenue * $Outcome.DA[$i]
            $sbc = $revenue * $Outcome.SBC[$i]
            $ebit = $revenue * $Outcome.OM[$i]

            # O4 is explicitly the solvent/no-D residual. Keep the stated declining revenue
            # path but require a conservative EBIT+D&A+SBC proxy to stay below 3.70x.
            if ($CorrectO4Solvency -and ($Outcome.Id -eq 'O4')) {
                $minimumEbit = ($Debt / (D '3.70')) - $da - $sbc
                if ($ebit -lt $minimumEbit) { $ebit = $minimumEbit }
            }

            if ($CorrectInterest) {
                # TTM $1,514m includes the $22m early-extinguishment recognition.
                # Removing it leaves $1,492m; that base already contains routine hedge
                # amortization, while the disclosed next-12-month $12m confirms it continues.
                $interest = D '1492'
            } else {
                $interest = $Interest
            }
            $preTax = $ebit - $interest - $OtherExpense
            if ($UseTargetTax -and ($period -ge 3)) { $taxRate = D '0.215' } else { $taxRate = $Outcome.Tax[$i] }
            if ($preTax -gt 0) { $tax = $preTax * $taxRate; $nci = D '10' } else { $tax=[decimal]0; $nci=[decimal]0 }
            $ni = $preTax - $tax - $nci
            $capex = $revenue * ($Outcome.Capex[$i] + $FinancedCapexRate)
            $wc = $revenue * $Outcome.WC[$i]
            $other = $revenue * $Outcome.Oth[$i]
            $ownerCash = $ni + $da - $capex - $wc - $other
            $reinvest = $capex - $da + $wc + $other
            $ocm = $ownerCash / $revenue
            $debtProxy = $Debt / ($ebit + $da + $sbc)
        }
        $factor = $factor * ((D '1') + $Rate)
        $pv = $ownerCash / $factor
        $sumPV += $pv
        $rows += [pscustomobject]@{
            P=$period; Revenue=$revenue; Growth=$growth; EBIT=$ebit; Interest=$interest; TaxRate=$taxRate; Tax=$tax; NI=$ni
            DA=$da; Capex=$capex; WC=$wc; Other=$other; SBC=$sbc; OCF=$ownerCash; OCM=$ocm; Reinvest=$reinvest
            DebtProxy=$debtProxy; PV=$pv; Factor=$factor
        }
        $previousRevenue = $revenue
    }

    $terminal=[decimal]0; $pvTerminal=[decimal]0; $terminalG=$Outcome.G
    if ($Outcome.Event -eq 0) {
        $row=$rows[9]
        $ratioIndex = if ($UsePrefadeTerminal) {8} else {9}
        if ($CapUnsupportedRonic -and ($Outcome.Id -eq 'O1')) {
            # Cap g at r times P10 reinvestment/NOPAT, eliminating an unsupported excess RONIC.
            $p10Nopat = $row.EBIT * ((D '1')-$row.TaxRate)
            $p10ReinvestRate = $row.Reinvest / $p10Nopat
            $terminalG = $Rate * $p10ReinvestRate
        }
        if ($CorrectTerminal) {
            $revenue11 = $row.Revenue * ((D '1') + $terminalG)
            $da11 = $revenue11 * $Outcome.DA[$ratioIndex]
            $sbc11 = $revenue11 * $Outcome.SBC[$ratioIndex]
            $ebit11 = $revenue11 * $Outcome.OM[$ratioIndex]
            if ($CorrectO4Solvency -and ($Outcome.Id -eq 'O4')) {
                $minimumEbit11 = ($Debt / (D '3.70')) - $da11 - $sbc11
                if ($ebit11 -lt $minimumEbit11) { $ebit11 = $minimumEbit11 }
            }
            $interest11 = if ($CorrectInterest) {D '1492'} else {$Interest}
            $pretax11 = $ebit11 - $interest11 - $OtherExpense
            $taxRate11 = if ($UseTargetTax) {D '0.215'} else {$Outcome.Tax[9]}
            if ($pretax11 -gt 0) {$tax11=$pretax11*$taxRate11; $nci11=D '10'} else {$tax11=[decimal]0; $nci11=[decimal]0}
            $ni11 = $pretax11 - $tax11 - $nci11
            $capex11 = $revenue11 * ($Outcome.Capex[$ratioIndex] + $FinancedCapexRate)
            $wc11 = $revenue11 * $Outcome.WC[$ratioIndex]
            $other11 = $revenue11 * $Outcome.Oth[$ratioIndex]
            $ocf11 = $ni11 + $da11 - $capex11 - $wc11 - $other11
            $terminal = $ocf11 / ($Rate - $terminalG)
        } else {
            $terminal = $row.OCF * ((D '1') + $terminalG) / ($Rate - $terminalG)
        }
        $pvTerminal = $terminal / $row.Factor
    }
    $unfloored = $sumPV + $pvTerminal
    $value = if ($unfloored -gt 0) {$unfloored} else {[decimal]0}
    [pscustomobject]@{Rows=$rows; PVFlows=$sumPV; Terminal=$terminal; PVTerminal=$pvTerminal; Unfloored=$unfloored; Value=$value; TerminalG=$terminalG}
}

# Independent baseline bridge and rate checks from the disclosed source inputs.
$ttmRevenue=(D '21193')+(D '10319')-(D '10646')
$ttmNI=(D '3480')+(D '1198')-(D '1877')
$ttmDA=(D '3207')+(D '1701')-(D '1592')
$ttmCapex=(D '1763')+(D '956')-(D '814')
$ttmWC=(D '9')+(D '685')-(D '1245')
$ttmOther=(D '-203')
$ttmOwner=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$ttmOther
$financed=(D '780')+(D '145')-(D '747')
$rateCheck=(D '0.0498')+(D '0.0420')
$probCheck=($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
Write-Output ('CHECK|TTM revenue='+(F0 $ttmRevenue)+'|NI='+(F0 $ttmNI)+'|DA='+(F0 $ttmDA)+'|cash capex='+(F0 $ttmCapex)+'|WC='+(F0 $ttmWC)+'|other='+(F0 $ttmOther)+'|owner cash='+(F0 $ttmOwner)+'|financed additions='+(F0 $financed))
Write-Output ('CHECK|rate='+(P1 $rateCheck)+'|probability=' + $probCheck)

$modeled=@{O1=(D '149.20'); O2=(D '99.27'); O3=(D '64.65'); O4=(D '19.95'); O5=(D '0')}
$core=@{}; $solventO4Cases=@{}; $financedCases=@{}; $taxCases=@{}; $prefadeCases=@{}; $ronicCases=@{}; $jointCases=@{}
$weightedModeled=[decimal]0; $weightedCore=[decimal]0; $weightedFinanced=[decimal]0; $weightedTax=[decimal]0; $weightedPrefade=[decimal]0; $weightedRonic=[decimal]0; $weightedJoint=[decimal]0
$weightedFinancedFinal=[decimal]0; $weightedTaxFinal=[decimal]0; $weightedPrefadeFinal=[decimal]0; $weightedJointFinal=[decimal]0

foreach ($o in $Outcomes) {
    # Core applies only reproduced calculation errors. The O4 solvency floor is an
    # assumption sensitivity because disclosed covenant EBITDA cannot be forecast exactly.
    $c=Refute-Outcome $o $R $true $true $false
    $s=Refute-Outcome $o $R $true $true $true
    $f=Refute-Outcome $o $R $true $true $false (D '0.00853')
    $t=Refute-Outcome $o $R $true $true $false (D '0') $true
    $p=Refute-Outcome $o $R $true $true $false (D '0') $false $true
    $u=Refute-Outcome $o $R $true $true $false (D '0') $false $false $true
    $j=Refute-Outcome $o $R $true $true $false (D '0.00853') $true
    $fFinal=Refute-Outcome $o $R $true $true $false (D '0.00853') $false $false $true
    $tFinal=Refute-Outcome $o $R $true $true $false (D '0') $true $false $true
    $pFinal=Refute-Outcome $o $R $true $true $false (D '0') $false $true $true
    $jFinal=Refute-Outcome $o $R $true $true $false (D '0.00853') $true $false $true
    $interestOnly=Refute-Outcome $o $R $true $false $false
    $terminalOnly=Refute-Outcome $o $R $false $true $false
    $core[$o.Id]=$c; $solventO4Cases[$o.Id]=$s; $financedCases[$o.Id]=$f; $taxCases[$o.Id]=$t; $prefadeCases[$o.Id]=$p; $ronicCases[$o.Id]=$u; $jointCases[$o.Id]=$j
    $corePS=$c.Value/$Shares; $fPS=$f.Value/$Shares; $tPS=$t.Value/$Shares; $pPS=$p.Value/$Shares; $uPS=$u.Value/$Shares; $jPS=$j.Value/$Shares
    $weightedModeled += $o.Probability*$modeled[$o.Id]
    $weightedCore += $o.Probability*$corePS
    $weightedFinanced += $o.Probability*$fPS
    $weightedTax += $o.Probability*$tPS
    $weightedPrefade += $o.Probability*$pPS
    $weightedRonic += $o.Probability*$uPS
    $weightedJoint += $o.Probability*$jPS
    $weightedFinancedFinal += $o.Probability*($fFinal.Value/$Shares)
    $weightedTaxFinal += $o.Probability*($tFinal.Value/$Shares)
    $weightedPrefadeFinal += $o.Probability*($pFinal.Value/$Shares)
    $weightedJointFinal += $o.Probability*($jFinal.Value/$Shares)
    $last=$c.Rows[9]
    $balancing=(D '1950')
    $balanceDiff=($last.Reinvest + $OpeningIC + $balancing) - ($Debt + $OpeningEquity + $last.Reinvest)
    $terminalOCF=if ($o.Event -eq 0) {$c.Terminal*($R-$c.TerminalG)} else {[decimal]0}
    Write-Output ('OUTCOME|'+$o.Id+'|modeled='+(F2 $modeled[$o.Id])+'|core='+(F2 $corePS)+'|delta='+(F2 ($corePS-$modeled[$o.Id]))+'|unfloored='+(F2 ($c.Unfloored/$Shares))+'|PVflows='+(F1 $c.PVFlows)+'|terminalOCF='+(F1 $terminalOCF)+'|TV='+(F1 $c.Terminal)+'|PVTV='+(F1 $c.PVTerminal)+'|interestOnly='+(F2 ($interestOnly.Value/$Shares))+'|terminalOnly='+(F2 ($terminalOnly.Value/$Shares))+'|solventO4='+(F2 ($s.Value/$Shares))+'|financed='+(F2 $fPS)+'|tax='+(F2 $tPS)+'|prefade='+(F2 $pPS)+'|roniccap='+(F2 $uPS)+'|ronicG='+(P1 $u.TerminalG)+'|joint='+(F2 $jPS)+'|balanceDiff='+(F2 $balanceDiff))
    $uTerminalOCF=if ($o.Event -eq 0) {$u.Terminal*($R-$u.TerminalG)} else {[decimal]0}
    Write-Output ('FINAL_SENS|'+$o.Id+'|final='+(F2 $uPS)+'|PVflows='+(F1 $u.PVFlows)+'|terminalOCF='+(F1 $uTerminalOCF)+'|TV='+(F1 $u.Terminal)+'|PVTV='+(F1 $u.PVTerminal)+'|financed='+(F2 ($fFinal.Value/$Shares))+'|tax='+(F2 ($tFinal.Value/$Shares))+'|prefade='+(F2 ($pFinal.Value/$Shares))+'|joint='+(F2 ($jFinal.Value/$Shares)))
    if ($o.Event -eq 0) {
        $sumRevFinal=[decimal]0; $sumCashFinal=[decimal]0; $sumCashFinanced=[decimal]0; $g6=0; $g2=0
        for ($k=7; $k -le 9; $k++) {
            $sumRevFinal += $u.Rows[$k].Revenue
            $sumCashFinal += $u.Rows[$k].OCF
            $sumCashFinanced += $fFinal.Rows[$k].OCF
            if ($u.Rows[$k].Growth -ge (D '0.06')) {$g6++}
            if ($u.Rows[$k].Growth -gt (D '0.02')) {$g2++}
        }
        Write-Output ('PARTITION_FINAL|'+$o.Id+'|M3='+(P1 ($sumCashFinal/$sumRevFinal))+'|M3financed='+(P1 ($sumCashFinanced/$sumRevFinal))+'|G6count='+$g6+'|G2count='+$g2)
    }
    if ($o.Id -eq 'O4') {
        foreach ($x in $c.Rows) { Write-Output ('O4ORIGINALPATH|P'+$x.P+'|Revenue='+(F0 $x.Revenue)+'|EBIT='+(F0 $x.EBIT)+'|OCM='+(P1 $x.OCM)+'|proxy='+(F2 $x.DebtProxy)+'x') }
        foreach ($x in $s.Rows) { Write-Output ('O4SOLVENCYSENS|P'+$x.P+'|Revenue='+(F0 $x.Revenue)+'|EBIT='+(F0 $x.EBIT)+'|OCM='+(P1 $x.OCM)+'|proxy='+(F2 $x.DebtProxy)+'x') }
    }
    if ($o.Event -eq 0) {
        $p9=$c.Rows[8]; $p10=$c.Rows[9]
        $nopat9=$p9.EBIT*((D '1')-$p9.TaxRate); $nopat10=$p10.EBIT*((D '1')-$p10.TaxRate)
        $icChange=$p10.Reinvest
        if (($icChange -gt (D '0.000001')) -or ($icChange -lt (D '-0.000001'))) {
            $incremental=($nopat10-$nopat9)/$icChange
            $incrementalText=P1 $incremental
        } else {
            $incrementalText='undefined'
        }
        Write-Output ('RONICCHECK|'+$o.Id+'|NOPAT9='+(F1 $nopat9)+'|NOPAT10='+(F1 $nopat10)+'|P10reinvest='+(F1 $icChange)+'|incremental='+$incrementalText+'|terminalG='+(P1 $c.TerminalG))
    }
}
Write-Output ('WEIGHTED|modeled='+(F2 $weightedModeled)+'|core='+(F2 $weightedCore)+'|delta='+(F2 ($weightedCore-$weightedModeled))+'|financed='+(F2 $weightedFinanced)+'|financedDelta='+(F2 ($weightedFinanced-$weightedCore))+'|tax='+(F2 $weightedTax)+'|taxDelta='+(F2 ($weightedTax-$weightedCore))+'|prefade='+(F2 $weightedPrefade)+'|prefadeDelta='+(F2 ($weightedPrefade-$weightedCore))+'|roniccap='+(F2 $weightedRonic)+'|ronicDelta='+(F2 ($weightedRonic-$weightedCore))+'|joint='+(F2 $weightedJoint)+'|jointDelta='+(F2 ($weightedJoint-$weightedCore)))
Write-Output ('FINAL_WEIGHTED|final='+(F2 $weightedRonic)+'|financed='+(F2 $weightedFinancedFinal)+'|financedDelta='+(F2 ($weightedFinancedFinal-$weightedRonic))+'|tax='+(F2 $weightedTaxFinal)+'|taxDelta='+(F2 ($weightedTaxFinal-$weightedRonic))+'|prefade='+(F2 $weightedPrefadeFinal)+'|prefadeDelta='+(F2 ($weightedPrefadeFinal-$weightedRonic))+'|joint='+(F2 $weightedJointFinal)+'|jointDelta='+(F2 ($weightedJointFinal-$weightedRonic)))
