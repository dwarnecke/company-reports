# IREN refute-stage independent recomputation and corrections
# Valuation date: 2026-11-15. Units: USD millions except per-share data and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal arithmetic test.
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic test failed' }

function D([string]$x) { [decimal]$x }
function A([string]$x) { @($x.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function DF([decimal]$rate,[int]$period) {
    $f = [decimal]1
    1..$period | ForEach-Object { $f *= ([decimal]1 + $rate) }
    $f
}
function R2([decimal]$x) { [math]::Round($x,2) }
function R6([decimal]$x) { [math]::Round($x,6) }

# Common sourced inputs and rechecks.
$treasury10Y = D '0.0515'
$erp = D '0.0441'
$r = $treasury10Y + $erp
$probabilities = A '0.32,0.38,0.15,0.10,0.05'
$probabilitySum = [decimal](($probabilities | Measure-Object -Sum).Sum)

$fy26 = @{ Revenue=D '707.007'; NetIncome=D '-702.621'; DA=D '417.729'; Capex=D '4333.087'; WC=D '-1824.701' }
$q1fy27 = @{ Revenue=D '228'; NetIncome=D '-263'; DA=D '148'; Capex=D '4824'; WC=D '-486' }
$q1fy26 = @{ Revenue=D '240'; NetIncome=D '385'; DA=D '85'; Capex=D '280'; WC=D '-240' }
$ttm = @{}
foreach ($line in @('Revenue','NetIncome','DA','Capex','WC')) {
    $ttm[$line] = $fy26[$line] + $q1fy27[$line] - $q1fy26[$line]
}
# Additional owner-cash inputs from the investing and financing cash-flow lines.
# Q1 FY2026 had no debt proceeds/repayments. Induced conversion cash and lease
# repayments are debt repayments under the policy.
$ttmOtherReinvestment = (D '107.6') + (D '65') + (D '203.4') + (D '337') - (D '0.266') +
    (D '10.2') + (D '92.5') - (D '13')
$fy26NetBorrowing = (D '6299.555') + (D '938') - (D '1623.5') - (D '9.213') - (D '48.876')
$q1fy27NetBorrowing = (D '2360') - (D '25') - (D '30')
$ttmNetBorrowing = $fy26NetBorrowing + $q1fy27NetBorrowing
$ttmReportedOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WC -
    $ttmOtherReinvestment + $ttmNetBorrowing
$ttmOneOffNormalization = (D '624.805')+(D '16.908')+(D '131.622')+(D '134.5')+
    (D '111.799')+(D '19.157')+(D '3.5')
$ttmMechanicalNormalizedNi = $ttm.NetIncome + $ttmOneOffNormalization
$ttmMechanicalNormalizedOwnerCash = $ttmMechanicalNormalizedNi + $ttm.DA - $ttm.Capex -
    $ttm.WC - $ttmOtherReinvestment + $ttmNetBorrowing

$valuationDate = [datetime]'2026-11-15'
$taxRate = D '0.21'
$excessAssets = D '2522'
$minimumCash = D '1000'
$openingPpe = D '12344'
$openingOtherAssets = D '1818'
$openingDeferred = D '2544'
$openingNwc = D '-297'
$openingNol = D '1731.7'
$openingInvestedCapital = D '12321'

# Cap table. The model used GrossPlanningShares. The first correction removes the
# out-of-the-money $70 NVIDIA rights. The debt-convert basis also removes note shares.
$ordinaryShares = D '424.357381'
$options = D '5.050763'
$rsus = D '31.720097'
$nvidiaRights = D '30'
$convertibleShares = D '127.225107'
$grossPlanningShares = $ordinaryShares + $options + $rsus + $nvidiaRights + $convertibleShares
$sharesWithoutNvidia = $grossPlanningShares - $nvidiaRights
$nonConvertibleShares = $ordinaryShares + $options + $rsus

# Debt. Model mode reproduces the original if-converted convention. DebtConvert
# treats the notes as cash-settled/refinanced claims and handles capped-call residuals.
$reportedDebtAndLeases = D '10208'
$convertiblePrincipal = D '6745'
$operatingDebt = $reportedDebtAndLeases - $convertiblePrincipal
$L = $reportedDebtAndLeases / $openingInvestedCapital

# Approximate annual effective interest on the six notes through maturity, followed
# by refinancing at the model's supported 7% terminal debt rate. Inputs come from
# the September 2026 principal/effective-rate table; maturity dates from Note 23.
$convertInterest = A '75.882,75.882,75.882,89.044,155.344,230.669,297.599,472.15,472.15,472.15'
$terminalConvertInterest = D '472.15'

# Note option quantities derived from principal / filed conversion price. Capped-call
# caps are the filed initial caps. This is used only for the scenario-specific correction.
$noteOptions = @(
    [pscustomobject]@{Name='2030'; Shares=(D '212')/(D '16.81'); Strike=D '16.81'; Cap=D '25.86'},
    [pscustomobject]@{Name='2029'; Shares=(D '233')/(D '13.64'); Strike=D '13.64'; Cap=D '20.98'},
    [pscustomobject]@{Name='2031'; Shares=(D '1000')/(D '85.63'); Strike=D '85.63'; Cap=D '120.18'},
    [pscustomobject]@{Name='2032'; Shares=(D '1150')/(D '51.40'); Strike=D '51.40'; Cap=D '82.24'},
    [pscustomobject]@{Name='2033-Jun'; Shares=(D '1150')/(D '51.40'); Strike=D '51.40'; Cap=D '82.24'},
    [pscustomobject]@{Name='2033-Dec'; Shares=(D '3000')/(D '73.07'); Strike=D '73.07'; Cap=D '110.30'}
)

function New-O {
    param([string]$Id,[string]$Name,[decimal]$P,[decimal]$G,[int]$PreFade,
        [string]$Mw,[string]$RevMw,[string]$Mining,[string]$Direct,[string]$Opex,
        [string]$Sbc,[string]$Da,[string]$Capex,[string]$Nwc,[string]$Deferred,
        [string]$Other,[string]$OtherAmort,[string]$DebtShare,[string]$Interest)
    [pscustomobject]@{Id=$Id;Name=$Name;P=$P;G=$G;PreFade=$PreFade;
        Mw=A $Mw;RevMw=A $RevMw;Mining=A $Mining;Direct=A $Direct;Opex=A $Opex;
        Sbc=A $Sbc;Da=A $Da;Capex=A $Capex;Nwc=A $Nwc;Deferred=A $Deferred;
        Other=A $Other;OtherAmort=A $OtherAmort;DebtShare=A $DebtShare;Interest=A $Interest}
}

$outcomes = @(
    (New-O 'O1' 'Platform compounding' (D '0.32') (D '0.025') 5 `
      '250,620,850,1000,1100,1180,1240,1280,1310,1335' `
      '18.5,19.3,19.5,19.2,18.8,18.4,18.0,17.7,17.5,17.4' `
      '20,0,0,0,0,0,0,0,0,0' `
      '0.14,0.14,0.145,0.15,0.155,0.16,0.165,0.17,0.175,0.18' `
      '0.14,0.11,0.10,0.09,0.085,0.085,0.09,0.095,0.10,0.10' `
      '0.075,0.05,0.04,0.035,0.03,0.028,0.027,0.026,0.025,0.025' `
      '0.40,0.42,0.43,0.43,0.425,0.42,0.415,0.41,0.405,0.40' `
      '14000,11000,10000,10000,10000,10200,10400,10600,10800,11000' `
      '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05' `
      '3500,4300,4800,5000,5100,5200,5300,5400,5500,5600' `
      '46.45,119.66,165.75,192,206.8,217.12,223.2,226.56,229.25,232.29' `
      '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
      '0.60,0.60,0.60,0.60,0.60,0.60,0.60,0.60,0.60,0.60' `
      '0.085,0.08,0.075,0.07,0.07,0.07,0.07,0.07,0.07,0.07'),
    (New-O 'O2' 'Contract harvest' (D '0.38') (D '0.015') 5 `
      '210,300,300,295,290,285,280,278,278,280' `
      '18.2,17.5,16.5,15.5,14.8,14.3,14.0,13.8,13.7,13.7' `
      '20,0,0,0,0,0,0,0,0,0' `
      '0.14,0.145,0.15,0.16,0.17,0.18,0.19,0.20,0.20,0.20' `
      '0.16,0.13,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12' `
      '0.09,0.06,0.05,0.045,0.04,0.035,0.03,0.03,0.03,0.03' `
      '0.42,0.46,0.48,0.48,0.46,0.44,0.42,0.40,0.38,0.37' `
      '9000,3000,1500,1000,800,800,1000,1200,1400,1550' `
      '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05' `
      '3200,2800,2200,1600,1100,800,650,600,600,600' `
      '19.21,26.25,24.75,22.8625,21.46,20.3775,19.6,19.182,19.043,19.18' `
      '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
      '0.60,0.60,0.60,0.60,0.60,0.60,0.60,0.60,0.60,0.60' `
      '0.085,0.08,0.075,0.07,0.07,0.07,0.07,0.07,0.07,0.07'),
    (New-O 'O3' 'Renewal squeeze' (D '0.15') (D '0.01') 5 `
      '210,300,300,285,250,210,180,165,160,160' `
      '18.2,17.5,15.0,12.0,10.0,9.0,8.5,8.0,8.0,8.1' `
      '20,0,0,0,0,0,0,0,0,0' `
      '0.14,0.145,0.16,0.18,0.22,0.25,0.28,0.30,0.30,0.29' `
      '0.17,0.14,0.14,0.15,0.16,0.17,0.18,0.18,0.175,0.17' `
      '0.09,0.06,0.05,0.04,0.035,0.03,0.03,0.03,0.03,0.03' `
      '0.42,0.48,0.52,0.54,0.52,0.48,0.43,0.38,0.34,0.32' `
      '8000,2500,1000,600,500,500,500,500,500,500' `
      '0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05' `
      '3200,2500,1800,1100,600,300,200,150,130,130' `
      '19.21,26.25,-400,-400,-300,-200,0,0,0,0' `
      '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
      "0.60,0.60,$L,$L,$L,$L,$L,$L,$L,$L" `
      '0.085,0.08,0.075,0.07,0.07,0.07,0.07,0.07,0.07,0.07'),
    (New-O 'O4' 'Delivery breach' (D '0.10') (D '0.01') 5 `
      '100,160,200,210,205,200,195,190,188,188' `
      '15.0,14.0,14.0,13.5,13.0,12.5,12.0,11.8,11.8,11.9' `
      '20,0,0,0,0,0,0,0,0,0' `
      '0.25,0.22,0.20,0.20,0.21,0.22,0.23,0.24,0.24,0.24' `
      '0.30,0.22,0.18,0.16,0.15,0.15,0.15,0.15,0.15,0.15' `
      '0.10,0.07,0.05,0.04,0.035,0.03,0.03,0.03,0.03,0.03' `
      '0.90,0.70,0.55,0.48,0.44,0.40,0.37,0.35,0.33,0.32' `
      '5000,1000,600,500,500,600,700,800,900,1000' `
      '0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06' `
      '2000,1000,600,400,300,250,220,200,200,200' `
      '0,-800,-600,-200,0,0,0,0,0,0' `
      '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
      '0,1,1,1,0,0,0,0,0,0' `
      '0.105,0.10,0.09,0.08,0.08,0.075,0.07,0.07,0.07,0.07')
)

function Solve-CappedCallPerShare([decimal]$equity,[decimal]$baseShares) {
    # Cash-settlement/refinancing convention: principal remains debt. Capped calls
    # offset conversion premium up to cap; only value above cap burdens common.
    $s = $equity / $baseShares
    for($iteration=1;$iteration -le 20;$iteration++) {
        $active = @($noteOptions | Where-Object { $s -gt $_.Cap })
        $q = [decimal]0; $qc = [decimal]0
        foreach ($n in $active) { $q += $n.Shares; $qc += $n.Shares * $n.Cap }
        $next = ($equity + $qc) / ($baseShares + $q)
        if ([math]::Abs([double]($next-$s)) -lt 0.0000000001) { return $next }
        $s=$next
    }
    return $s
}

function Calc-O {
    param([pscustomobject]$O,[ValidateSet('Model','NoNvidia','DebtConvert')]$Mode,
          [bool]$NoSpecBorrowO3=$false,[bool]$UseTerminalNol=$false,
          [bool]$PreFadeTerminal=$false,[decimal]$DiscountRate=$r)
    $isDebtConvert = $Mode -eq 'DebtConvert'
    $shares = switch($Mode) { 'Model' {$grossPlanningShares}; 'NoNvidia' {$sharesWithoutNvidia}; 'DebtConvert' {$nonConvertibleShares} }
    $debt = if ($isDebtConvert) {$operatingDebt} else {$operatingDebt}
    $ppe=$openingPpe; $otherAssets=$openingOtherAssets; $nwc=$openingNwc; $deferred=$openingDeferred; $nol=$openingNol
    $pv=[decimal]0; $rows=@(); $maxChecks=[decimal]0
    for($i=0;$i -lt 10;$i++) {
        $revenue=$O.Mw[$i]*$O.RevMw[$i]+$O.Mining[$i]
        $direct=$revenue*$O.Direct[$i]; $opex=$revenue*$O.Opex[$i]; $sbc=$revenue*$O.Sbc[$i]
        $da=$revenue*$O.Da[$i]; $otherAmort=$revenue*$O.OtherAmort[$i]
        $ebit=$revenue-$direct-$opex-$sbc-$da
        $interest=$debt*$O.Interest[$i]
        if($isDebtConvert){$interest += $convertInterest[$i]}
        $pretax=$ebit-$interest
        if($pretax -gt 0){$used=if($nol -lt $pretax){$nol}else{$pretax};$nol-=$used;$tax=($pretax-$used)*$taxRate}
        else{$nol-=$pretax;$tax=[decimal]0}
        $ni=$pretax-$tax
        $endNwc=$revenue*$O.Nwc[$i];$endDeferred=$O.Deferred[$i]
        $wc=($endNwc-$nwc)-($endDeferred-$deferred)
        $netInvestment=$O.Capex[$i]-$da+$wc+$O.Other[$i]
        $share=$O.DebtShare[$i]
        if($NoSpecBorrowO3 -and $O.Id -eq 'O3' -and $i -ge 2 -and $netInvestment -gt 0){$share=[decimal]0}
        $borrow=$share*$netInvestment
        if($debt+$borrow -lt 0){$borrow=-$debt}
        $endDebt=$debt+$borrow
        $owner=$ni+$da-$O.Capex[$i]-$wc-$O.Other[$i]+$borrow
        $endPpe=$ppe+$O.Capex[$i]-($da-$otherAmort)
        $endOther=$otherAssets+$O.Other[$i]-$otherAmort
        $endIc=$minimumCash+$endPpe+$endOther+$endNwc-$endDeferred
        $icCheck=$endIc-($minimumCash+$endPpe+$endOther+$endNwc-$endDeferred)
        $rollCheck=($endIc-($minimumCash+$ppe+$otherAssets+$nwc-$deferred))-$netInvestment
        $debtCheck=$endDebt-$debt-$borrow
        $bridgeCheck=$owner-($ni+$da-$O.Capex[$i]-$wc-$O.Other[$i]+$borrow)
        foreach($check in @($icCheck,$rollCheck,$debtCheck,$bridgeCheck)){if([math]::Abs([double]$check)-gt [double]$maxChecks){$maxChecks=[decimal][math]::Abs([double]$check)}}
        $thisPv=$owner/(DF $DiscountRate ($i+1));$pv+=$thisPv
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;EBIT=$ebit;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$O.Capex[$i];WC=$wc;Other=$O.Other[$i];NetInvestment=$netInvestment;DebtShare=$share;Borrow=$borrow;Owner=$owner;Debt=($endDebt+$(if($isDebtConvert){$convertiblePrincipal}else{0}));IC=$endIc;NOL=$nol;PV=$thisPv}
        $debt=$endDebt;$ppe=$endPpe;$otherAssets=$endOther;$nwc=$endNwc;$deferred=$endDeferred
    }
    $last=$rows[-1];$ti=if($PreFadeTerminal){$O.PreFade-1}else{9}
    $tr=$last.Revenue*(1+$O.G);$td=$tr*$O.Direct[$ti];$to=$tr*$O.Opex[$ti];$ts=$tr*$O.Sbc[$ti];$tda=$tr*$O.Da[$ti]
    $tebit=$tr-$td-$to-$ts-$tda
    $tinterest=$debt*$O.Interest[$ti];if($isDebtConvert){$tinterest+=$terminalConvertInterest}
    $tpretax=$tebit-$tinterest;$ttax=if($tpretax-gt 0){$tpretax*$taxRate}else{[decimal]0};$tni=$tpretax-$ttax
    $tcap=$tr*($O.Capex[$ti]/$rows[$ti].Revenue);$tnwc=$tr*$O.Nwc[$ti];$tdef=$last.Debt*0 # placeholder overwritten next line
    $tdef=$O.Deferred[9]*(1+$O.G)
    $twc=($tnwc-($last.Revenue*$O.Nwc[9]))-($tdef-$O.Deferred[9])
    $tother=$tr*($O.Other[$ti]/$rows[$ti].Revenue);$tinv=$tcap-$tda+$twc+$tother
    $tshare=$O.DebtShare[$ti];if($NoSpecBorrowO3 -and $O.Id -eq 'O3' -and $tinv -gt 0){$tshare=[decimal]0}
    $tborrow=$tshare*$tinv;$towner=$tni+$tda-$tcap-$twc-$tother+$tborrow
    $tv=$towner/($DiscountRate-$O.G);$tvpv=$tv/(DF $DiscountRate 10);$equity=$pv+$tvpv+$excessAssets
    $nolShield=[decimal]0
    if($UseTerminalNol -and $tpretax -gt 0 -and $last.NOL -gt 0){
        $remaining=$last.NOL;$pretaxY=$tpretax;$growth=[decimal]1;$disc=DF $DiscountRate 10
        for($y=1;$y -le 200 -and $remaining -gt 0;$y++){
            if($y -gt 1){$pretaxY*=(1+$O.G)};$used=if($remaining -lt $pretaxY){$remaining}else{$pretaxY};$remaining-=$used
            $disc*=(1+$DiscountRate);$nolShield+=($used*$taxRate)/$disc
        }
        $equity+=$nolShield
    }
    $unfloored=if($isDebtConvert){Solve-CappedCallPerShare $equity $shares}else{$equity/$shares}
    $reported=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    [pscustomobject]@{ID=$O.Id;Mode=$Mode;PV=$pv;TVPV=$tvpv;Equity=$equity;Unfloored=$unfloored;Reported=$reported;Rows=$rows;TerminalOwner=$towner;TerminalPretax=$tpretax;TerminalNolShield=$nolShield;MaxCheck=$maxChecks}
}

$model=@{};$noNvidia=@{};$debtConvert=@{};$corrected=@{};$preFadeModel=@{};$lowRateModel=@{};$highRateModel=@{}
foreach($o in $outcomes){
    $model[$o.Id]=Calc-O $o 'Model' $false $false
    $noNvidia[$o.Id]=Calc-O $o 'NoNvidia' $false $false
    $debtConvert[$o.Id]=Calc-O $o 'DebtConvert' $false $false
    $corrected[$o.Id]=Calc-O $o 'DebtConvert' $true $true
    $preFadeModel[$o.Id]=Calc-O $o 'Model' $false $false $true
    $lowRateModel[$o.Id]=Calc-O $o 'Model' $false $false $false ($r-(D '0.01'))
    $highRateModel[$o.Id]=Calc-O $o 'Model' $false $false $false ($r+(D '0.01'))
}

# O5 recovery is independently recomputed from the stated waterfall.
$o5Gross=(D '3522')+(D '2256')+$openingPpe*(D '0.40')+(D '2010')*(D '0.50')+(D '410')+(D '70')
$o5Costs=$o5Gross*(D '0.05');$o5Claims=D '15497';$o5Equity=$o5Gross-$o5Costs-$o5Claims
$o5ModelUnfloored=$o5Equity/$grossPlanningShares;$o5CorrectedUnfloored=$o5Equity/$nonConvertibleShares

$weightedModel=[decimal]0;$weightedNoNvidia=[decimal]0;$weightedDebtConvert=[decimal]0;$weightedCorrected=[decimal]0
foreach($o in $outcomes){$weightedModel+=$o.P*$model[$o.Id].Reported;$weightedNoNvidia+=$o.P*$noNvidia[$o.Id].Reported;$weightedDebtConvert+=$o.P*$debtConvert[$o.Id].Reported;$weightedCorrected+=$o.P*$corrected[$o.Id].Reported}

"Decimal test=$test"
"r=$r probabilitySum=$probabilitySum L=$L"
"TTM Revenue=$($ttm.Revenue) NetIncome=$($ttm.NetIncome) DA=$($ttm.DA) Capex=$($ttm.Capex) WC=$($ttm.WC)"
"TTM otherReinvestment=$ttmOtherReinvestment netBorrowing=$ttmNetBorrowing reportedOwnerCash=$ttmReportedOwnerCash mechanicalNormalizedNI=$ttmMechanicalNormalizedNi mechanicalNormalizedOwnerCash=$ttmMechanicalNormalizedOwnerCash"
"Shares gross=$grossPlanningShares noNvidia=$sharesWithoutNvidia nonConvertible=$nonConvertibleShares"
"O5 gross=$o5Gross costs=$o5Costs claims=$o5Claims equity=$o5Equity modelUnfloored=$(R6 $o5ModelUnfloored) correctedUnfloored=$(R6 $o5CorrectedUnfloored)"
"Results"
foreach($o in $outcomes){
    $id=$o.Id
    "$id model=$(R6 $model[$id].Reported) modelUnfloored=$(R6 $model[$id].Unfloored) noNvidia=$(R6 $noNvidia[$id].Reported) debtConvert=$(R6 $debtConvert[$id].Reported) corrected=$(R6 $corrected[$id].Reported) correctedUnfloored=$(R6 $corrected[$id].Unfloored) lowRate=$(R6 $lowRateModel[$id].Reported) highRate=$(R6 $highRateModel[$id].Reported) preFade=$(R6 $preFadeModel[$id].Reported) nolShield=$(R2 $corrected[$id].TerminalNolShield) maxCheck=$($corrected[$id].MaxCheck)"
}
"Weighted model=$(R6 $weightedModel) noNvidia=$(R6 $weightedNoNvidia) debtConvert=$(R6 $weightedDebtConvert) corrected=$(R6 $weightedCorrected)"

"Sequential effects"
foreach($o in $outcomes){
    $id=$o.Id
    "$id R1_Nvidia=$(R6 ($noNvidia[$id].Reported-$model[$id].Reported)) R2_Convert=$(R6 ($debtConvert[$id].Reported-$noNvidia[$id].Reported)) R3R4=$(R6 ($corrected[$id].Reported-$debtConvert[$id].Reported))"
}
"Weighted R1=$(R6 ($weightedNoNvidia-$weightedModel)) R2=$(R6 ($weightedDebtConvert-$weightedNoNvidia)) R3R4=$(R6 ($weightedCorrected-$weightedDebtConvert))"
