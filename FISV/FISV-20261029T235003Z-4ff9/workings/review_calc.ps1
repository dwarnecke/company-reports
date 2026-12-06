$ErrorActionPreference = 'Stop'

# Load only the original model's driver objects and constants. Its report is suppressed;
# all valuation arithmetic below is independently implemented for Review.
$null = . .\model_calc.ps1

function RDec([string]$s) { return [decimal]$s }
function RF2([decimal]$x) { return ('{0:N2}' -f $x) }
function RF4([decimal]$x) { return ('{0:N4}' -f $x) }
function RF8([decimal]$x) { return ('{0:N8}' -f $x) }
function RF1([decimal]$x) { return ('{0:N1}' -f $x) }

$ReviewRate=RDec '0.0925'
$RefuteRate=RDec '0.0918'
$ReviewShares=RDec '532.866721'
$ReviewInterest=RDec '1492'
$ReviewOther=RDec '60'
$ReviewDebt=RDec '27839'
$ValuationDate=[datetime]'2026-10-29'

function Review-Value {
    param(
        $Outcome,
        [decimal]$Rate,
        [decimal]$Interest,
        [bool]$ComponentTerminal,
        [bool]$CapO1Ronic
    )

    $merchant=RDec '10105'; $financial=RDec '9352'; $corporate=RDec '1409'
    $previousRevenue=RDec '20866'; $discountFactor=RDec '1'; $pvFlows=RDec '0'
    $rows=@()

    for ($i=0; $i -lt 10; $i++) {
        $period=$i+1
        if (($Outcome.Event -gt 0) -and ($period -gt $Outcome.Event)) {
            $merchant=RDec '0'; $financial=RDec '0'; $corporate=RDec '0'; $revenue=RDec '0'
            $growth=RDec '-1'; $ebit=RDec '0'; $taxRate=RDec '0'; $tax=RDec '0'; $ni=RDec '0'
            $da=RDec '0'; $capex=RDec '0'; $wc=RDec '0'; $other=RDec '0'; $ownerCash=RDec '0'; $reinvest=RDec '0'
        } else {
            $merchant=$merchant*((RDec '1')+$Outcome.MV[$i])*((RDec '1')+$Outcome.MY[$i])
            $financial=$financial*((RDec '1')+$Outcome.FA[$i])*((RDec '1')+$Outcome.FP[$i])
            $corporate=$corporate*((RDec '1')+$Outcome.CG[$i])
            $revenue=$merchant+$financial+$corporate
            $growth=($revenue/$previousRevenue)-(RDec '1')
            $ebit=$revenue*$Outcome.OM[$i]
            $pretax=$ebit-$Interest-$ReviewOther
            $taxRate=$Outcome.Tax[$i]
            if ($pretax -gt 0) {$tax=$pretax*$taxRate; $nci=RDec '10'} else {$tax=RDec '0'; $nci=RDec '0'}
            $ni=$pretax-$tax-$nci
            $da=$revenue*$Outcome.DA[$i]
            $capex=$revenue*$Outcome.Capex[$i]
            $wc=$revenue*$Outcome.WC[$i]
            $other=$revenue*$Outcome.Oth[$i]
            $ownerCash=$ni+$da-$capex-$wc-$other
            $reinvest=$capex-$da+$wc+$other
        }
        $discountFactor=$discountFactor*((RDec '1')+$Rate)
        $pv=$ownerCash/$discountFactor
        $pvFlows += $pv
        $end=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{P=$period; End=$end; Revenue=$revenue; Growth=$growth; EBIT=$ebit; TaxRate=$taxRate; NI=$ni; DA=$da; Capex=$capex; WC=$wc; Other=$other; Reinvest=$reinvest; OwnerCash=$ownerCash; DF=$discountFactor; PV=$pv}
        $previousRevenue=$revenue
    }

    $g=$Outcome.G; $terminalOCF=RDec '0'; $terminal=RDec '0'; $pvTerminal=RDec '0'
    if ($Outcome.Event -eq 0) {
        $p10=$rows[9]
        if ($CapO1Ronic -and ($Outcome.Id -eq 'O1')) {
            $nopat=$p10.EBIT*((RDec '1')-$p10.TaxRate)
            $reinvestmentRate=$p10.Reinvest/$nopat
            $g=$Rate*$reinvestmentRate
        }
        if ($ComponentTerminal) {
            $revenue11=$p10.Revenue*((RDec '1')+$g)
            $ebit11=$revenue11*$Outcome.OM[9]
            $pretax11=$ebit11-$Interest-$ReviewOther
            if ($pretax11 -gt 0) {$tax11=$pretax11*$Outcome.Tax[9]; $nci11=RDec '10'} else {$tax11=RDec '0'; $nci11=RDec '0'}
            $ni11=$pretax11-$tax11-$nci11
            $da11=$revenue11*$Outcome.DA[9]
            $capex11=$revenue11*$Outcome.Capex[9]
            $wc11=$revenue11*$Outcome.WC[9]
            $other11=$revenue11*$Outcome.Oth[9]
            $terminalOCF=$ni11+$da11-$capex11-$wc11-$other11
            $terminal=$terminalOCF/($Rate-$g)
        } else {
            $terminalOCF=$p10.OwnerCash*((RDec '1')+$g)
            $terminal=$terminalOCF/($Rate-$g)
        }
        $pvTerminal=$terminal/$p10.DF
    }
    $unfloored=$pvFlows+$pvTerminal
    $value=if ($unfloored -gt 0) {$unfloored} else {RDec '0'}
    return [pscustomobject]@{Rows=$rows; PVFlows=$pvFlows; G=$g; TerminalOCF=$terminalOCF; Terminal=$terminal; PVTerminal=$pvTerminal; Unfloored=$unfloored; Value=$value; PerShare=$value/$ReviewShares; UnflooredPS=$unfloored/$ReviewShares}
}

Write-Output ('KNOWN_TEST|2+3=' + ((RDec '2')+(RDec '3')))

# Baseline checks touched by Refute/Compare.
$ttmRevenue=(RDec '21193')+(RDec '10319')-(RDec '10646')
$ttmNI=(RDec '3480')+(RDec '1198')-(RDec '1877')
$ttmDA=(RDec '3207')+(RDec '1701')-(RDec '1592')
$ttmCapex=(RDec '1763')+(RDec '956')-(RDec '814')
$ttmWC=(RDec '9')+(RDec '685')-(RDec '1245')
$ttmOther=RDec '-203'
$ttmOwner=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$ttmOther
$normalizedInterest=(RDec '1514')-(RDec '22')
$rateCheck=(RDec '0.0505')+(RDec '0.0420')
$probability=($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
Write-Output ('BASELINE|Revenue='+(RF2 $ttmRevenue)+'|NI='+(RF2 $ttmNI)+'|DA='+(RF2 $ttmDA)+'|Capex='+(RF2 $ttmCapex)+'|WC='+(RF2 $ttmWC)+'|Other='+(RF2 $ttmOther)+'|OwnerCash='+(RF2 $ttmOwner)+'|Interest='+(RF2 $normalizedInterest)+'|Rate='+(RF4 $rateCheck)+'|Shares='+(RF4 $ReviewShares)+'|Probability='+(RF4 $probability))

$compareTable=@{O1=RDec '143.76'; O2=RDec '99.04'; O3=RDec '64.74'; O4=RDec '20.25'; O5=RDec '0'}
$modelTable=@{O1=RDec '149.20'; O2=RDec '99.27'; O3=RDec '64.65'; O4=RDec '19.95'; O5=RDec '0'}
$final=@{}; $weightedExact=RDec '0'; $weightedRounded=RDec '0'
$weightedOriginal=RDec '0'; $weightedF1=RDec '0'; $weightedF2=RDec '0'; $weightedF3=RDec '0'

foreach ($o in $Outcomes) {
    $original=Review-Value $o $RefuteRate (RDec '1514') $false $false
    $f1=Review-Value $o $RefuteRate $ReviewInterest $false $false
    $f2=Review-Value $o $RefuteRate $ReviewInterest $true $false
    $f3=Review-Value $o $RefuteRate $ReviewInterest $true $true
    $review=Review-Value $o $ReviewRate $ReviewInterest $true $true
    $final[$o.Id]=$review
    $weightedOriginal += $o.Probability*$original.PerShare
    $weightedF1 += $o.Probability*$f1.PerShare
    $weightedF2 += $o.Probability*$f2.PerShare
    $weightedF3 += $o.Probability*$f3.PerShare
    $weightedExact += $o.Probability*$review.PerShare
    $weightedRounded += $o.Probability*$compareTable[$o.Id]
    Write-Output ('REPLAY|'+$o.Id+'|model='+(RF2 $original.PerShare)+'|modelTable='+(RF2 $modelTable[$o.Id])+'|F1='+(RF2 $f1.PerShare)+'|F1delta='+(RF2 ($f1.PerShare-$original.PerShare))+'|F2='+(RF2 $f2.PerShare)+'|F2delta='+(RF2 ($f2.PerShare-$f1.PerShare))+'|F3='+(RF2 $f3.PerShare)+'|F3delta='+(RF2 ($f3.PerShare-$f2.PerShare))+'|review='+(RF2 $review.PerShare)+'|rateDelta='+(RF2 ($review.PerShare-$f3.PerShare))+'|compare='+(RF2 $compareTable[$o.Id])+'|difference='+(RF4 ($review.PerShare-$compareTable[$o.Id])))
    Write-Output ('VALUATION|'+$o.Id+'|PVflows='+(RF2 $review.PVFlows)+'|g='+(RF8 $review.G)+'|P11OCF='+(RF2 $review.TerminalOCF)+'|TV='+(RF2 $review.Terminal)+'|PVTV='+(RF2 $review.PVTerminal)+'|unflooredPS='+(RF2 $review.UnflooredPS)+'|valuePS='+(RF2 $review.PerShare))
    foreach ($row in $review.Rows) {
        if (($o.Event -eq 0) -or ($row.P -le $o.Event)) {
            Write-Output ('DISCOUNT|'+$o.Id+'|P'+$row.P+'|End='+$row.End+'|OCF='+(RF2 $row.OwnerCash)+'|DF='+(RF4 $row.DF)+'|PV='+(RF2 $row.PV))
        }
    }
}

Write-Output ('WEIGHTED|exact='+(RF4 $weightedExact)+'|cent='+(RF2 $weightedExact)+'|fromRounded='+(RF4 $weightedRounded)+'|fromRoundedCent='+(RF2 $weightedRounded)+'|difference='+(RF4 ($weightedExact-$weightedRounded)))
Write-Output ('WEIGHTED_REPLAY|model='+(RF4 $weightedOriginal)+'|F1='+(RF4 $weightedF1)+'|F1delta='+(RF4 ($weightedF1-$weightedOriginal))+'|F2='+(RF4 $weightedF2)+'|F2delta='+(RF4 ($weightedF2-$weightedF1))+'|F3='+(RF4 $weightedF3)+'|F3delta='+(RF4 ($weightedF3-$weightedF2))+'|review='+(RF4 $weightedExact)+'|rateDelta='+(RF4 ($weightedExact-$weightedF3)))

# Partition end-state checks from unchanged P1-P10 operating schedules.
foreach ($o in $Outcomes) {
    $calc=$final[$o.Id]
    if ($o.Event -eq 0) {
        $sumRev=RDec '0'; $sumCash=RDec '0'; $g6=0; $g2=0
        for ($i=7; $i -le 9; $i++) {
            $sumRev += $calc.Rows[$i].Revenue; $sumCash += $calc.Rows[$i].OwnerCash
            if ($calc.Rows[$i].Growth -ge (RDec '0.06')) {$g6++}
            if ($calc.Rows[$i].Growth -gt (RDec '0.02')) {$g2++}
        }
        Write-Output ('PARTITION|'+$o.Id+'|M3='+(RF4 ($sumCash/$sumRev))+'|G6='+$g6+'|G2='+$g2)
    } else {
        Write-Output ('PARTITION|'+$o.Id+'|D=P'+$o.Event)
    }
}

