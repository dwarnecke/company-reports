$ErrorActionPreference = 'Stop'

# Load only the model's disclosed driver arrays. All audit equations below are
# independently restated; original model output is suppressed.
$null = . .\model_calc.ps1

function DD([object]$x) { return [decimal]$x }
function N3([decimal]$x) { return $x.ToString('0.000') }
function N6([decimal]$x) { return $x.ToString('0.000000') }

$auditRate = DD '0.0918'
$auditGrowth = DD '0.03'
$auditShares = DD '830.550'
$correctExcess = DD '12584'
$originalExcess = DD '12601'

function Build-AuditScenario([string]$id, [hashtable]$s, [bool]$correctRonic, [bool]$removeRelapseOverride, [decimal]$excess) {
    $rows = @()
    $priceIndex = DD '1'
    $bds = $bds0
    $bgs = $bgs0
    $nwc = $openingNwc
    $ppe = $openingPpe
    $previousRevenue = $bca0 + $bds0 + $bgs0
    $pvFlows = DD '0'
    $discount = DD '1'
    $balanceError = DD '0'
    for ($i=0; $i -lt 10; $i++) {
        $priceIndex = $priceIndex * (DD '1.025')
        $bca = $bca0 * $s.Delivery[$i] / (DD '100') * $priceIndex
        $bds = $bds * ((DD '1') + $s.BdsGrowth[$i])
        $bgs = $bgs * ((DD '1') + $s.BgsGrowth[$i])
        $revenue = $bca + $bds + $bgs
        $opIncome = $bca*$s.BcaMargin[$i] + $bds*$s.BdsMargin[$i] + $bgs*$s.BgsMargin[$i] + $revenue*$s.CorpMargin[$i]
        $pretax = $opIncome - $s.Interest
        if ($pretax -gt 0) { $tax = $pretax*$s.TaxRate[$i] } else { $tax = DD '0' }
        if ($opIncome -gt 0) { $nopat = $opIncome*((DD '1')-$s.TaxRate[$i]) } else { $nopat = $opIncome }
        if ($i -eq 0) { $preferred = DD '333' } else { $preferred = DD '0' }
        $commonNi = $pretax - $tax - $preferred
        $da = $revenue*$s.DaRatio[$i]
        $capex = $revenue*$s.CapexRatio[$i]
        if ($i -lt 7) {
            $wc = $s.WcEarly[$i]
        } else {
            if ($correctRonic) { $profitBase = $nopat } else { $profitBase = $commonNi }
            if ($profitBase -gt 0) { $netReinvestmentTarget = $profitBase*$auditGrowth/$s.TargetRonic } else { $netReinvestmentTarget = DD '0' }
            $wc = $netReinvestmentTarget - $capex + $da
            if (-not $removeRelapseOverride -and $id -eq 'R' -and $i -eq 7) { $wc = $commonNi+$da-$capex+(DD '1500') }
            if (-not $removeRelapseOverride -and $id -eq 'R' -and $i -eq 8) { $wc = $commonNi+$da-$capex+(DD '800') }
        }
        $netReinvestment = $capex-$da+$wc
        $ownerCash = $commonNi+$da-$capex-$wc
        $priorIc = $openingOperatingCash+$nwc+$ppe+$openingOtherOperating
        $nwc += $wc
        $ppe += $capex-$da
        $investedCapital = $openingOperatingCash+$nwc+$ppe+$openingOtherOperating
        $rollError = ($investedCapital-$priorIc)-$netReinvestment
        if ($rollError -lt 0) { $absError=-$rollError } else { $absError=$rollError }
        if ($absError -gt $balanceError) { $balanceError=$absError }
        $discount *= ((DD '1')+$auditRate)
        $pv = $ownerCash/$discount
        $pvFlows += $pv
        $rows += @{T=$i+1; End=$periodEnds[$i]; Revenue=$revenue; OpIncome=$opIncome; Nopat=$nopat; CommonNi=$commonNi; DA=$da; Capex=$capex; WC=$wc; NetReinvestment=$netReinvestment; OwnerCash=$ownerCash; NWC=$nwc; PPE=$ppe; IC=$investedCapital; Discount=$discount; PV=$pv; BCA=$bca; BDS=$bds; BGS=$bgs; BCAm=$s.BcaMargin[$i]; BDSm=$s.BdsMargin[$i]; BGSm=$s.BgsMargin[$i]; CorpOp=$revenue*$s.CorpMargin[$i]; Reach=$s.Reach[$i]; Catchup=$s.Catchup[$i]; Ground=$s.Ground[$i]; Cert=$s.Cert[$i]; Tax=$tax; Growth=($revenue/$previousRevenue)-(DD '1')}
        $previousRevenue=$revenue
    }
    $last=$rows[9]
    $terminalValue=$last.OwnerCash*((DD '1')+$auditGrowth)/($auditRate-$auditGrowth)
    $pvTerminal=$terminalValue/$last.Discount
    $equity=$pvFlows+$pvTerminal+$excess
    $unfloored=$equity/$auditShares
    if ($unfloored -gt 0) { $reported=$unfloored } else { $reported=DD '0' }
    $terminalReinvestRate=$last.NetReinvestment/$last.Nopat
    $formulaRonic=$auditGrowth/$terminalReinvestRate
    $deltaNopat=$rows[9].Nopat-$rows[8].Nopat
    $deltaIc=$rows[9].IC-$rows[8].IC
    if ($deltaIc -ne 0) { $bsRonic=$deltaNopat/$deltaIc } else { $bsRonic=DD '0' }
    return @{Rows=$rows; PVFlows=$pvFlows; TV=$terminalValue; PVTV=$pvTerminal; Equity=$equity; Unfloored=$unfloored; Reported=$reported; ReinvestRate=$terminalReinvestRate; FormulaRonic=$formulaRonic; BSRonic=$bsRonic; BalanceError=$balanceError}
}

function Value-AtRate([object[]]$rows, [decimal]$r, [decimal]$excess) {
    $pv=DD '0'; $df=DD '1'
    foreach($row in $rows){$df*=((DD '1')+$r);$pv+=$row.OwnerCash/$df}
    $tv=$rows[9].OwnerCash*((DD '1')+$auditGrowth)/($r-$auditGrowth)
    $v=($pv+$tv/$df+$excess)/$auditShares
    if($v -lt 0){return DD '0'}else{return $v}
}

function PreFade-Audit([object[]]$rows,[hashtable]$s,[decimal]$excess){
    $pv=DD '0';$df=DD '1'
    for($i=0;$i -lt 7;$i++){$df*=((DD '1')+$auditRate);$pv+=$rows[$i].OwnerCash/$df}
    $bca=$rows[6].BCA;$bds=$rows[6].BDS;$bgs=$rows[6].BGS
    $bcaGrowth=$rows[6].BCA/$rows[5].BCA-(DD '1');$bdsGrowth=$rows[6].BDS/$rows[5].BDS-(DD '1');$bgsGrowth=$rows[6].BGS/$rows[5].BGS-(DD '1')
    $revDelta=$rows[6].Revenue-$rows[5].Revenue
    if($revDelta-ne 0){$wcIntensity=$rows[6].WC/$revDelta}else{$wcIntensity=DD '0'}
    $previousRevenue=$rows[6].Revenue;$lastOwner=DD '0'
    for($i=7;$i -lt 10;$i++){
        $bca*=((DD '1')+$bcaGrowth);$bds*=((DD '1')+$bdsGrowth);$bgs*=((DD '1')+$bgsGrowth)
        $revenue=$bca+$bds+$bgs
        $opIncome=$bca*$s.BcaMargin[6]+$bds*$s.BdsMargin[6]+$bgs*$s.BgsMargin[6]+$revenue*$s.CorpMargin[6]
        $pretax=$opIncome-$s.Interest;if($pretax-gt 0){$tax=$pretax*$s.TaxRate[6]}else{$tax=DD '0'}
        $commonNi=$pretax-$tax;$da=$revenue*$s.DaRatio[6];$capex=$revenue*$s.CapexRatio[6];$wc=($revenue-$previousRevenue)*$wcIntensity
        $lastOwner=$commonNi+$da-$capex-$wc;$df*=((DD '1')+$auditRate);$pv+=$lastOwner/$df;$previousRevenue=$revenue
    }
    $tv=$lastOwner*((DD '1')+$auditGrowth)/($auditRate-$auditGrowth)
    $v=($pv+$tv/$df+$excess)/$auditShares;if($v-lt 0){return DD '0'}else{return $v}
}

$modelAudit=@{};$corrected=@{}
foreach($id in @('I','C','D','R')){
    $modelAudit[$id]=Build-AuditScenario $id $scenarios[$id] $false $false $originalExcess
    $corrected[$id]=Build-AuditScenario $id $scenarios[$id] $true $true $correctExcess
}

Write-Output ('KNOWN_TEST|100/4='+(N6 ((DD '100')/(DD '4'))))
Write-Output ('RATE|0.0498+0.0420='+(N6 ((DD '0.0498')+(DD '0.0420'))))
Write-Output ('PROBABILITY|sum='+(N6 ($scenarios.I.Probability+$scenarios.C.Probability+$scenarios.D.Probability+$scenarios.R.Probability+(DD '0.04'))))
Write-Output ('TTM|Revenue='+[string](89463+70965-65515)+'|CommonNI='+[string](1890-823+6244)+'|DA='+[string](1953+1753-1417)+'|Capex='+[string](2942+3040-1986))
Write-Output ('TTM_WC|776+42-2356='+[string](776+42-2356)+'|AdjustedOwner=-2196+2289-3996-(-1538)='+[string](-2196+2289-3996+1538))
Write-Output ('EXCESS|9498+11216-43-8000-87='+[string](9498+11216-43-8000-87))
Write-Output ('SHARES|cover+excluded='+(N6 ((DD '792.449940')+(DD '36.9')+(DD '0.2')+(DD '0.3')+(DD '0.7'))))

$weightedModel=DD '0';$weightedCorrected=DD '0'
foreach($id in @('I','C','D','R')){
    $m=$modelAudit[$id];$c=$corrected[$id];$p=$scenarios[$id].Probability
    $weightedModel+=$p*$m.Reported;$weightedCorrected+=$p*$c.Reported
    $p810=DD '0';$positive=0;$ds=DD '0';$burden=DD '0'
    for($i=7;$i-lt 10;$i++){$z=$c.Rows[$i];$p810+=$z.OwnerCash;if($z.OwnerCash-gt 0){$positive++};$ds+=$z.BDS*$z.BDSm+$z.BGS*$z.BGSm;$bcaLoss=DD '0';if($z.BCA*$z.BCAm-lt 0){$bcaLoss=-($z.BCA*$z.BCAm)};$burden+=$bcaLoss-$z.CorpOp+$scenarios[$id].Interest}
    Write-Output ('RESULT|'+$id+'|ModelRecompute='+(N3 $m.Reported)+'|Corrected='+(N3 $c.Reported)+'|Unfloored='+(N3 $c.Unfloored)+'|PV='+(N3 $c.PVFlows)+'|TV='+(N3 $c.TV)+'|PVTV='+(N3 $c.PVTV)+'|Equity='+(N3 $c.Equity)+'|BalanceError='+(N6 $c.BalanceError))
    Write-Output ('TERMINAL|'+$id+'|Revenue='+(N3 $c.Rows[9].Revenue)+'|NOPAT='+(N3 $c.Rows[9].Nopat)+'|CommonNI='+(N3 $c.Rows[9].CommonNi)+'|DA='+(N3 $c.Rows[9].DA)+'|Capex='+(N3 $c.Rows[9].Capex)+'|WC='+(N3 $c.Rows[9].WC)+'|NetReinv='+(N3 $c.Rows[9].NetReinvestment)+'|Owner='+(N3 $c.Rows[9].OwnerCash)+'|ReinvRate='+(N3 $c.ReinvestRate)+'|FormulaRONIC='+(N3 $c.FormulaRonic)+'|BSRONIC='+(N3 $c.BSRonic))
    Write-Output ('PARTITION|'+$id+'|OwnerP8P10='+(N3 $p810)+'|PositiveYears='+$positive+'|DSEarnings='+(N3 $ds)+'|Burden='+(N3 $burden))
    Write-Output ('RATE_SENS|'+$id+'|8.18='+(N3 (Value-AtRate $c.Rows (DD '0.0818') $correctExcess))+'|9.18='+(N3 (Value-AtRate $c.Rows (DD '0.0918') $correctExcess))+'|10.18='+(N3 (Value-AtRate $c.Rows (DD '0.1018') $correctExcess))+'|P7Held='+(N3 (PreFade-Audit $c.Rows $scenarios[$id] $correctExcess)))
    Write-Output ('BRIDGE|'+$id+'|P1NI='+(N3 $c.Rows[0].CommonNi)+'|P1DA='+(N3 $c.Rows[0].DA)+'|P1Capex='+(N3 $c.Rows[0].Capex)+'|P1WC='+(N3 $c.Rows[0].WC)+'|P1Owner='+(N3 $c.Rows[0].OwnerCash))
}

$bOwner=@((DD '-5500'),(DD '-7000'),(DD '0'),(DD '0'),(DD '0'),(DD '0'),(DD '0'),(DD '0'),(DD '0'),(DD '0'));$df=DD '1';$bPv=DD '0'
foreach($x in $bOwner){$df*=((DD '1')+$auditRate);$bPv+=$x/$df}
Write-Output ('RESULT|B|ModelRecompute=0.000|Corrected=0.000|Unfloored='+(N3 ($bPv/$auditShares))+'|PV='+(N3 $bPv))
Write-Output ('WEIGHTED|ModelRecompute='+(N3 $weightedModel)+'|Corrected='+(N3 $weightedCorrected)+'|Change='+(N3 ($weightedCorrected-$weightedModel)))
