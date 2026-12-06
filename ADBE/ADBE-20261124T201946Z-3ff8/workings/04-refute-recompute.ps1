# Independent refutation-stage reconstruction of Adobe's baseline and outcome DCFs.
# Does not load or call the model-stage script. USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Filing inputs: FY2025 Form 10-K and Q3 FY2026 Form 10-Q.
[decimal]$fy25Revenue = 23769; [decimal]$ytd26Revenue = 19776; [decimal]$ytd25Revenue = 17575
[decimal]$fy25OperatingIncome = 8706; [decimal]$ytd26OperatingIncome = 7010; [decimal]$ytd25OperatingIncome = 6445
[decimal]$fy25NetIncome = 7130; [decimal]$ytd26NetIncome = 5428; [decimal]$ytd25NetIncome = 5274
[decimal]$fy25DandA = 818; [decimal]$ytd26DandA = 582; [decimal]$ytd25DandA = 634
[decimal]$fy25Capex = 179; [decimal]$ytd26Capex = 180; [decimal]$ytd25Capex = 145
[decimal]$fy25Sbc = 1942; [decimal]$ytd26Sbc = 1584; [decimal]$ytd25Sbc = 1453
[decimal]$fy25Cfo = 10031; [decimal]$ytd26Cfo = 7646; [decimal]$ytd25Cfo = 6871
[decimal]$fy25WcSource = -275-90+64+180+771
[decimal]$ytd26WcSource = 278-497+67-196+71
[decimal]$ytd25WcSource = -25-157-23-195+275
[decimal]$fy25OtherReinvestment = 17+134
[decimal]$ytd26OtherReinvestment = 1560+80
[decimal]$ytd25OtherReinvestment = 17+216

# Model constants re-derived from the cited sources.
[decimal]$treasury = 0.0492
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$g = 0.0350
[decimal]$shares = 389.0
[decimal]$cashAndShortInvestments = 5639.0
[decimal]$topaz = 340.0
[decimal]$launchRevenue = 26601.0
[decimal]$minimumCashOpening = $launchRevenue * 0.0200
[decimal]$excessAssets = $cashAndShortInvestments - $topaz - $minimumCashOpening
[decimal]$debtOpening = 6363.0
[decimal]$equityBook = 11764.0
[decimal]$investedCapitalOpening = $debtOpening + $equityBook - $excessAssets
[decimal]$L = $debtOpening / $investedCapitalOpening
[decimal]$debtRate = 0.0420
[decimal]$baseCM = 18257.0
[decimal]$baseBPC = 7480.0
[decimal]$baseOther = $launchRevenue - $baseCM - $baseBPC

# Opening operating balance sheet.
[decimal]$owcOpening = (2081.0 + 1438.0) - (529.0 + 2516.0 + 7094.0 + 110.0)
[decimal]$ltNoaOpening = (1870.0 + 286.0 + 14037.0 + 956.0 + 1928.0 + 1746.0) - (630.0 + 399.0 + 576.0) + $topaz
[decimal]$wcAssetRatio = (2081.0 + 1438.0) / 25970.0

function Get-Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

function Get-AbsDecimal([decimal]$value) {
    if ($value -lt 0.0) { return -$value }
    return $value
}

# Required small known check and baseline reconstruction.
[decimal]$known = Get-Ttm 100.0 30.0 20.0
if ($known -ne 110.0) { throw 'Known bridge check failed' }
$baseline = [ordered]@{
    Revenue = Get-Ttm $fy25Revenue $ytd26Revenue $ytd25Revenue
    OperatingIncome = Get-Ttm $fy25OperatingIncome $ytd26OperatingIncome $ytd25OperatingIncome
    NetIncome = Get-Ttm $fy25NetIncome $ytd26NetIncome $ytd25NetIncome
    DandA = Get-Ttm $fy25DandA $ytd26DandA $ytd25DandA
    Capex = Get-Ttm $fy25Capex $ytd26Capex $ytd25Capex
    SBC = Get-Ttm $fy25Sbc $ytd26Sbc $ytd25Sbc
    CFO = Get-Ttm $fy25Cfo $ytd26Cfo $ytd25Cfo
    WorkingCapitalInvestment = -(Get-Ttm $fy25WcSource $ytd26WcSource $ytd25WcSource)
    OtherReinvestment = Get-Ttm $fy25OtherReinvestment $ytd26OtherReinvestment $ytd25OtherReinvestment
    NormalizedOperatingIncome = (Get-Ttm $fy25OperatingIncome $ytd26OperatingIncome $ytd25OperatingIncome) + 92+70+25
}

function New-DArray([string]$values) {
    [decimal[]]$out = @()
    foreach ($value in $values.Split(',')) {
        $out += [decimal]::Parse($value.Trim(), [Globalization.CultureInfo]::InvariantCulture)
    }
    return $out
}

$cases = [ordered]@{
    A = @{ Name='Content Platform'; P=[decimal]0.30; R=[decimal]0.2295; Moat=$true
        CM=New-DArray '0.13,0.14,0.14,0.13,0.12,0.10,0.08,0.07,0.06,0.05'; BPC=New-DArray '0.16,0.16,0.15,0.14,0.12,0.10,0.08,0.07,0.06,0.05'; Other=New-DArray '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
        Margin=New-DArray '0.365,0.375,0.385,0.395,0.400,0.398,0.394,0.390,0.385,0.380'; DA=New-DArray '0.030,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022'; Capex=New-DArray '0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.015,0.015,0.015'; OWC=New-DArray '-0.255,-0.250,-0.245,-0.240,-0.235,-0.230,-0.225,-0.220,-0.215,-0.210'; OtherReinv=New-DArray '0.030,0.030,0.025,0.022,0.020,0.018,0.016,0.014,0.012,0.010' }
    B = @{ Name='Professional Stronghold'; P=[decimal]0.35; R=[decimal]0.1500; Moat=$true
        CM=New-DArray '0.08,0.07,0.07,0.06,0.06,0.05,0.05,0.045,0.042,0.040'; BPC=New-DArray '0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.042,0.040'; Other=New-DArray '0,0,0,0,0,0,0,0,0,0'
        Margin=New-DArray '0.360,0.360,0.355,0.350,0.345,0.342,0.340,0.340,0.340,0.340'; DA=New-DArray '0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022,0.021,0.020'; Capex=New-DArray '0.009,0.009,0.010,0.010,0.011,0.011,0.012,0.012,0.012,0.012'; OWC=New-DArray '-0.255,-0.250,-0.245,-0.240,-0.235,-0.230,-0.225,-0.220,-0.220,-0.220'; OtherReinv=New-DArray '0.008,0.008,0.007,0.007,0.006,0.006,0.005,0.005,0.005,0.005' }
    C = @{ Name='Enterprise Pivot'; P=[decimal]0.15; R=[decimal]0.1200; Moat=$true
        CM=New-DArray '0.08,0.07,0.08,0.09,0.10,0.09,0.08,0.07,0.06,0.045'; BPC=New-DArray '0.04,0.02,0.01,0,0,0.01,0.02,0.03,0.035,0.035'; Other=New-DArray '0,0,0,0,0,0,0,0,0,0'
        Margin=New-DArray '0.320,0.300,0.280,0.270,0.270,0.275,0.280,0.280,0.280,0.280'; DA=New-DArray '0.035,0.038,0.040,0.040,0.038,0.036,0.034,0.032,0.030,0.028'; Capex=New-DArray '0.012,0.013,0.014,0.015,0.016,0.017,0.018,0.018,0.018,0.018'; OWC=New-DArray '-0.250,-0.240,-0.230,-0.220,-0.210,-0.200,-0.195,-0.190,-0.185,-0.180'; OtherReinv=New-DArray '0.050,0.050,0.045,0.040,0.035,0.030,0.025,0.022,0.018,0.015' }
    D = @{ Name='Workflow Unbundling'; P=[decimal]0.20; R=$r; Moat=$false
        CM=New-DArray '-0.05,-0.08,-0.08,-0.06,-0.04,-0.02,0,0.01,0.015,0.020'; BPC=New-DArray '0.02,0,-0.02,-0.02,-0.01,0,0.01,0.015,0.020,0.020'; Other=New-DArray '-0.05,-0.05,-0.05,-0.04,-0.04,-0.03,-0.03,-0.02,-0.02,-0.02'
        Margin=New-DArray '0.300,0.250,0.200,0.160,0.140,0.150,0.160,0.170,0.175,0.180'; DA=New-DArray '0.030,0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.022,0.020'; Capex=New-DArray '0.008,0.008,0.007,0.006,0.006,0.007,0.008,0.009,0.010,0.010'; OWC=New-DArray '-0.250,-0.230,-0.210,-0.190,-0.170,-0.160,-0.150,-0.140,-0.130,-0.120'; OtherReinv=New-DArray '0.025,0.025,0.020,0.015,0.010,0.008,0.007,0.006,0.005,0.005' }
}

function Copy-Case([hashtable]$case) {
    $copy = @{}
    foreach ($key in $case.Keys) {
        if ($case[$key] -is [array]) { $copy[$key] = [decimal[]]$case[$key].Clone() }
        else { $copy[$key] = $case[$key] }
    }
    return $copy
}

function Invoke-IndependentDcf {
    param([string]$Id, [hashtable]$Case, [decimal]$Rate=$r, [bool]$NoBorrow=$false, [bool]$HoldRatios=$false)
    [decimal]$cm=$baseCM; [decimal]$bpc=$baseBPC; [decimal]$other=$baseOther
    [decimal]$priorRevenue=$launchRevenue; [decimal]$priorOwc=$owcOpening; [decimal]$priorMinCash=$minimumCashOpening
    [decimal]$debt=$debtOpening; [decimal]$ltNoa=$ltNoaOpening; [decimal]$df=1.0; [decimal]$pv=0.0
    [decimal]$priorEquity=($minimumCashOpening+$owcOpening+$ltNoaOpening)-$debtOpening
    $rows=@()
    for($i=0;$i -lt 10;$i++) {
        [decimal]$margin=$Case.Margin[$i]; [decimal]$daRatio=$Case.DA[$i]; [decimal]$capexRatio=$Case.Capex[$i]; [decimal]$owcRatio=$Case.OWC[$i]
        if($HoldRatios -and $i -ge 5) { $margin=$Case.Margin[4]; $daRatio=$Case.DA[4]; $capexRatio=$Case.Capex[4]; $owcRatio=$Case.OWC[4] }
        $cm *= 1.0+$Case.CM[$i]; $bpc *= 1.0+$Case.BPC[$i]; $other *= 1.0+$Case.Other[$i]
        [decimal]$revenue=$cm+$bpc+$other; [decimal]$growth=$revenue/$priorRevenue-1.0
        [decimal]$opIncome=$revenue*$margin; [decimal]$interest=$debt*$debtRate; [decimal]$taxRate=if($i -eq 0){0.225}else{0.220}
        [decimal]$pretax=$opIncome-$interest; [decimal]$tax=if($pretax -gt 0){$pretax*$taxRate}else{0.0}; [decimal]$ni=$pretax-$tax
        [decimal]$da=$revenue*$daRatio; [decimal]$capex=$revenue*$capexRatio; [decimal]$owc=$revenue*$owcRatio; [decimal]$minCash=$revenue*0.0200
        [decimal]$wcInv=($owc-$priorOwc)+($minCash-$priorMinCash); [decimal]$otherReinv=$revenue*$Case.OtherReinv[$i]
        [decimal]$netInv=$capex-$da+$wcInv+$otherReinv; [decimal]$borrowing=if($NoBorrow){0.0}else{$L*$netInv}; [decimal]$endDebt=$debt+$borrowing
        [decimal]$ocf=$ni+$da-$capex-$wcInv-$otherReinv+$borrowing
        $ltNoa += $capex-$da+$otherReinv; [decimal]$noa=$minCash+$owc+$ltNoa; [decimal]$modeledEquity=$noa-$endDebt
        [decimal]$check=$noa-$endDebt-$modeledEquity
        [decimal]$equityRollCheck=$modeledEquity-($priorEquity+$ni-$ocf)
        $df /= 1.0+$Rate; $pv += $ocf*$df
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;Growth=$growth;Margin=$margin;OpIncome=$opIncome;NI=$ni;DA=$da;Capex=$capex;WCInv=$wcInv;OtherReinv=$otherReinv;NetInv=$netInv;Borrow=$borrowing;OCF=$ocf;Debt=$endDebt;NOA=$noa;Equity=$modeledEquity;Check=$check;EquityRollCheck=$equityRollCheck}
        $priorRevenue=$revenue; $priorOwc=$owc; $priorMinCash=$minCash; $debt=$endDebt; $priorEquity=$modeledEquity
    }
    $p10=$rows[9]; [decimal]$r11=$p10.Revenue*(1.0+$g); [decimal]$op11=$r11*$p10.Margin; [decimal]$nopat11=$op11*(1.0-0.220)
    [decimal]$return=if($Case.Moat){$Case.R}else{$Rate}; [decimal]$netInv11=($g/$return)*$nopat11
    [decimal]$interest11=$p10.Debt*$debtRate; [decimal]$ni11=($op11-$interest11)*(1.0-0.220); [decimal]$borrow11=if($NoBorrow){0.0}else{$L*$netInv11}
    [decimal]$ocf11=$ni11-$netInv11+$borrow11; [decimal]$tv=$ocf11/($Rate-$g); [decimal]$pvTv=$tv*$df
    [decimal]$unfloored=$pv+$pvTv+$excessAssets; [decimal]$equity=if($unfloored -gt 0){$unfloored}else{0.0}; [decimal]$perShare=$equity/$shares
    return [pscustomobject]@{Id=$Id;Rows=$rows;PV10=$pv;PVTV=$pvTv;TV=$tv;PerShare=$perShare;Unfloored=$unfloored/$shares;P11Nopat=$nopat11;P11NetInv=$netInv11;P11OCF=$ocf11;R=$return}
}

function Get-TerminalFadeCase([hashtable]$case) {
    # Reconstruct the period-10 operating result without using debt or owner-cash-flow outputs.
    [decimal]$cm=$baseCM; [decimal]$bpc=$baseBPC; [decimal]$other=$baseOther; [decimal]$priorOwc=$owcOpening; [decimal]$priorMinCash=$minimumCashOpening
    [decimal]$revenue=0; [decimal]$wcInv=0
    for($i=0;$i -lt 10;$i++) {
        $cm*=1.0+$case.CM[$i]; $bpc*=1.0+$case.BPC[$i]; $other*=1.0+$case.Other[$i]; $revenue=$cm+$bpc+$other
        [decimal]$owc=$revenue*$case.OWC[$i]; [decimal]$minCash=$revenue*0.0200; $wcInv=($owc-$priorOwc)+($minCash-$priorMinCash)
        $priorOwc=$owc; $priorMinCash=$minCash
    }
    [decimal]$nopat10=$revenue*$case.Margin[9]*(1.0-0.220); [decimal]$return=if($case.Moat){$case.R}else{$r}
    [decimal]$targetNetInv10=($g/$return)*$nopat10; [decimal]$da10=$revenue*$case.DA[9]; [decimal]$capex10=$revenue*$case.Capex[9]
    [decimal]$requiredOther10=$targetNetInv10-$capex10+$da10-$wcInv; [decimal]$requiredOtherRatio10=$requiredOther10/$revenue
    $corrected=Copy-Case $case; [decimal]$start=$case.OtherReinv[4]; [decimal]$step=($requiredOtherRatio10-$start)/5.0
    for($i=5;$i -lt 10;$i++) { $corrected.OtherReinv[$i]=$start+$step*([decimal]($i-4)) }
    return [pscustomobject]@{Case=$corrected;RequiredP10Ratio=$requiredOtherRatio10;TargetP10NetInv=$targetNetInv10}
}

$statedValues=@{A=[decimal]601.84;B=[decimal]375.07;C=[decimal]297.21;D=[decimal]104.61}
$statedSens=@{
    A=@{Minus=[decimal]728.73;Plus=[decimal]512.13;NoBorrow=[decimal]575.43;Held=[decimal]626.70}
    B=@{Minus=[decimal]447.49;Plus=[decimal]323.65;NoBorrow=[decimal]351.99;Held=[decimal]380.50}
    C=@{Minus=[decimal]355.60;Plus=[decimal]255.82;NoBorrow=[decimal]268.41;Held=[decimal]292.42}
    D=@{Minus=[decimal]118.22;Plus=[decimal]94.45;NoBorrow=[decimal]92.87;Held=[decimal]93.28}
}
[decimal]$probSum=0; [decimal]$weightedOriginal=0; [decimal]$weightedCorrected=0
$originals=[ordered]@{}; $corrected=[ordered]@{}; $sens=[ordered]@{}; $fade=[ordered]@{}
foreach($id in $cases.Keys) {
    $case=$cases[$id]; $probSum+=$case.P
    $orig=Invoke-IndependentDcf $id $case; $originals[$id]=$orig; $weightedOriginal+=$case.P*$orig.PerShare
    if((Get-AbsDecimal ($orig.PerShare-$statedValues[$id])) -gt 0.01) { throw "Independent value mismatch for $id" }
    $origSensitivity=@{
        Minus=(Invoke-IndependentDcf $id $case ($r-0.0100)).PerShare
        Plus=(Invoke-IndependentDcf $id $case ($r+0.0100)).PerShare
        NoBorrow=(Invoke-IndependentDcf $id $case $r $true).PerShare
        Held=(Invoke-IndependentDcf $id $case $r $false $true).PerShare
    }
    foreach($key in $origSensitivity.Keys) {
        if((Get-AbsDecimal ($origSensitivity[$key]-$statedSens[$id][$key])) -gt 0.01){throw "Original sensitivity mismatch for $id $key"}
    }
    foreach($row in $orig.Rows) {
        if($row.Check -ne 0.0){throw "Balance failure for original $id period $($row.P)"}
        if((Get-AbsDecimal $row.EquityRollCheck) -gt 0.01){throw "Equity roll failure for original $id period $($row.P)"}
    }
    $fadeInfo=Get-TerminalFadeCase $case; $fade[$id]=$fadeInfo; $newCase=$fadeInfo.Case
    $new=Invoke-IndependentDcf $id $newCase; $corrected[$id]=$new; $weightedCorrected+=$case.P*$new.PerShare
    foreach($row in $new.Rows) {
        if($row.Check -ne 0.0){throw "Balance failure for corrected $id period $($row.P)"}
        if((Get-AbsDecimal $row.EquityRollCheck) -gt 0.01){throw "Equity roll failure for corrected $id period $($row.P)"}
    }
    if((Get-AbsDecimal ($new.Rows[9].NetInv-$fadeInfo.TargetP10NetInv)) -gt 0.01){throw "P10 fade correction failure for $id"}
    $sens[$id]=[pscustomobject]@{
        Minus=(Invoke-IndependentDcf $id $newCase ($r-0.0100)).PerShare
        Plus=(Invoke-IndependentDcf $id $newCase ($r+0.0100)).PerShare
        NoBorrow=(Invoke-IndependentDcf $id $newCase $r $true).PerShare
        Held=(Invoke-IndependentDcf $id $newCase $r $false $true).PerShare
    }
}
if($probSum -ne 1.0){throw 'Probability sum failed'}

Write-Output ("Baseline: revenue={0}; opIncome={1}; normalizedOpIncome={2}; netIncome={3}; D&A={4}; capex={5}; WCinvestment={6}; otherReinvestment={7}; SBC={8}; CFO={9}" -f $baseline.Revenue,$baseline.OperatingIncome,$baseline.NormalizedOperatingIncome,$baseline.NetIncome,$baseline.DandA,$baseline.Capex,$baseline.WorkingCapitalInvestment,$baseline.OtherReinvestment,$baseline.SBC,$baseline.CFO)
[decimal]$ttmNetInvestment=$baseline.Capex-$baseline.DandA+$baseline.WorkingCapitalInvestment+$baseline.OtherReinvestment
[decimal]$ttmOwnerCfBeforeBorrowing=$baseline.NetIncome+$baseline.DandA-$baseline.Capex-$baseline.WorkingCapitalInvestment-$baseline.OtherReinvestment
[decimal]$ttmConventionBorrowing=$L*$ttmNetInvestment
[decimal]$ttmConventionOwnerCf=$ttmOwnerCfBeforeBorrowing+$ttmConventionBorrowing
Write-Output ("TTM owner cash flow check: netInvestment={0}; beforeBorrowing={1}; conventionBorrowing={2}; withConventionBorrowing={3}" -f $ttmNetInvestment,$ttmOwnerCfBeforeBorrowing,$ttmConventionBorrowing,$ttmConventionOwnerCf)
Write-Output ("Checks: r={0}; probability={1}; excessAssets={2}; L={3}; originalWeighted={4:N2}; correctedWeighted={5:N2}; effect={6:N2}" -f $r,$probSum,$excessAssets,$L,$weightedOriginal,$weightedCorrected,($weightedCorrected-$weightedOriginal))
Write-Output ("Unrounded weighted check: original={0:N6}; corrected={1:N6}; effect={2:N6}" -f $weightedOriginal,$weightedCorrected,($weightedCorrected-$weightedOriginal))
[decimal]$digitalExperienceShare=5864.0/23769.0
[decimal]$enterpriseReturnNeeded=(0.1200-(1.0-$digitalExperienceShare)*$r)/$digitalExperienceShare
Write-Output ("Moat-size check C: FY25 Digital Experience share={0:P4}; return needed within that share to produce blended R=12% if all other capital earns r={1:P4}" -f $digitalExperienceShare,$enterpriseReturnNeeded)
Write-Output 'ID|Stated|IndependentOriginal|P10NetInvOriginal|P10Required|P10OtherRatioBefore|P10OtherRatioAfter|Corrected|Minus100|Plus100|NoBorrow|HeldRatios'
foreach($id in $cases.Keys) {
    $o=$originals[$id]; $n=$corrected[$id]; $f=$fade[$id]; $s=$sens[$id]
    Write-Output ("{0}|{1:N2}|{2:N2}|{3:N1}|{4:N1}|{5:P4}|{6:P4}|{7:N2}|{8:N2}|{9:N2}|{10:N2}|{11:N2}" -f $id,$statedValues[$id],$o.PerShare,$o.Rows[9].NetInv,$f.TargetP10NetInv,$cases[$id].OtherReinv[9],$f.RequiredP10Ratio,$n.PerShare,$s.Minus,$s.Plus,$s.NoBorrow,$s.Held)
}
Write-Output 'ID|P1Revenue|P1Growth|P1OwnerCF|P10Growth|P10Margin|P10OtherReinvCorrected|P10NetInvCorrected|P11NetInv|P11OwnerCF|TerminalValue|PV1to10|PVTerminal|UnflooredPerShare'
foreach($id in $cases.Keys) {
    $n=$corrected[$id]
    Write-Output ("{0}|{1:N1}|{2:P4}|{3:N1}|{4:P4}|{5:P2}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N2}" -f $id,$n.Rows[0].Revenue,$n.Rows[0].Growth,$n.Rows[0].OCF,$n.Rows[9].Growth,$n.Rows[9].Margin,$n.Rows[9].OtherReinv,$n.Rows[9].NetInv,$n.P11NetInv,$n.P11OCF,$n.TV,$n.PV10,$n.PVTV,$n.Unfloored)
}
