# Tesla refute-stage independent recomputation.
# Monetary inputs and outputs are USD millions except per-share amounts and
# operating driver units. Periods end each November 15; terminal cash is P11.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$v) { [decimal]$v }
function DA([string]$csv) { [decimal[]]($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function DF([decimal]$rate, [int]$period) {
    $f = [decimal]1
    1..$period | ForEach-Object { $f *= ([decimal]1 + $rate) }
    $f
}
function Close([decimal]$a, [decimal]$b, [decimal]$tol = [decimal]'0.000001') {
    [math]::Abs([double]($a - $b)) -le [double]$tol
}

$smoke = (D '1') / (D '4')
if ($smoke -ne (D '0.25')) { throw 'Decimal arithmetic smoke test failed' }

# Filing-derived TTM inputs: FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue      = DA '94827,78669,69926'
    NetIncome    = DA '3794,2378,2954'
    DA           = DA '6148,5061,4505'
    Capex        = DA '8527,13014,6134'
    WCInvestment = DA '-642,-4368,-856'
    SBC          = DA '2825,3346,1871'
    NetBorrowing = DA '40,880,-566'
}
$ttm = [ordered]@{}
foreach ($key in $ttmInputs.Keys) {
    $x = $ttmInputs[$key]
    $ttm[$key] = $x[0] + $x[1] - $x[2]
}
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment + $ttm.NetBorrowing

# Common inputs, independently transcribed from the stated model assumptions.
$valuationDate = [datetime]'2026-11-15'
$treasury = D '0.0515'
$erp = D '0.0441'
$r = $treasury + $erp
$modeledShares = D '3546.014042'
# 2026 proxy record-date shares 3,952.730153 less 423.743904 unearned CEO
# award shares plus the same 17.000 other potentially dilutive awards.
$shares = (D '3952.730153') - (D '423.743904') + (D '17.000')
$excessAssets = D '33457'
$openingIC = D '52761'
$financingDebt = D '6224'
$L = $financingDebt / $openingIC
$interestRates = DA '0.030,0.045,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060'

$baseAutoVol = D '1.946128'
$baseAutoAsp = D '42258.15455'
$baseEnergyVol = D '54.8'
$baseEnergyPrice = D '235.0364964'
$baseServices = D '18420'
$q4AutoVol = D '0.500'; $q4AutoAsp = D '42000'
$q4EnergyVol = D '15.0'; $q4EnergyPrice = D '220'
$q4Services = D '4800'; $q4DA = D '1900'; $q4Capex = D '6986'
$q4Remain = (D '46') / (D '92')
$fy27Remain = (D '319') / (D '365')

$openingPpe = D '65646'
$openingOther = $openingIC - $openingPpe

$outcomes = @(
    [pscustomobject]@{ID='O1';Name='Autonomous Network';P=D '0.30';g=D '0.03';Tax=D '0.22';
        DV=DA '0.08,0.12,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.02';AP=DA '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.01';
        EV=DA '0.20,0.20,0.18,0.16,0.14,0.12,0.10,0.08,0.06,0.03';EP=DA '0.00,-0.01,-0.01,-0.01,0,0,0,0,0,0';
        SG=DA '0.35,0.45,0.40,0.35,0.30,0.25,0.20,0.15,0.10,0.04';OM=DA '0.05,0.08,0.12,0.16,0.20,0.23,0.25,0.27,0.29,0.29';
        DA=DA '0.070,0.075,0.080,0.085,0.090,0.090,0.090,0.090,0.090,0.090';CX=DA '0.175,0.180,0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.115';
        WC=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01';OR=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01'}
    [pscustomobject]@{ID='O2';Name='Robotics Scale';P=D '0.08';g=D '0.03';Tax=D '0.22';
        DV=DA '0.05,0.06,0.05,0.04,0.04,0.035,0.03,0.03,0.03,0.02';AP=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01';
        EV=DA '0.15,0.15,0.14,0.12,0.10,0.09,0.08,0.07,0.05,0.03';EP=DA '0,-0.01,-0.01,-0.01,0,0,0,0,0,0';
        SG=DA '0.20,0.25,0.35,0.40,0.35,0.30,0.22,0.15,0.10,0.04';OM=DA '0.04,0.05,0.07,0.09,0.12,0.15,0.18,0.20,0.23,0.23';
        DA=DA '0.070,0.072,0.075,0.077,0.080,0.080,0.080,0.080,0.080,0.080';CX=DA '0.170,0.170,0.160,0.150,0.140,0.135,0.130,0.125,0.125,0.125';
        WC=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01';OR=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01'}
    [pscustomobject]@{ID='O3';Name='Industrial Expansion';P=D '0.37';g=D '0.03';Tax=D '0.22';
        DV=DA '0.04,0.04,0.04,0.035,0.035,0.03,0.03,0.03,0.03,0.025';AP=DA '0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.005';
        EV=DA '0.15,0.14,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.03';EP=DA '-0.01,-0.01,-0.01,-0.01,0,0,0,0,0,0';
        SG=DA '0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03';OM=DA '0.035,0.05,0.06,0.07,0.08,0.09,0.10,0.105,0.115,0.115';
        DA=DA '0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07';CX=DA '0.160,0.150,0.140,0.130,0.120,0.110,0.105,0.100,0.095,0.092';
        WC=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005';OR=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'}
    [pscustomobject]@{ID='O4';Name='Energy Pivot';P=D '0.13';g=D '0.03';Tax=D '0.23';
        DV=DA '-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.01,0.01';AP=DA '0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01';
        EV=DA '0.25,0.25,0.22,0.20,0.18,0.15,0.12,0.09,0.06,0.03';EP=DA '-0.01,-0.01,-0.01,-0.01,0,0,0,0,0,0';
        SG=DA '0.05,0.04,0.04,0.03,0.03,0.03,0.03,0.03,0.03,0.03';OM=DA '0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.10';
        DA=DA '0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07';CX=DA '0.160,0.150,0.140,0.130,0.120,0.110,0.100,0.095,0.090,0.085';
        WC=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01';OR=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'}
    [pscustomobject]@{ID='O5';Name='Capital Impairment';P=D '0.10';g=D '0.01';Tax=D '0.20';
        DV=DA '-0.10,-0.08,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.01';AP=DA '-0.02,-0.02,-0.01,0,0,0,0,0,0,0';
        EV=DA '0.05,0.05,0.04,0.03,0.03,0.02,0.02,0.02,0.02,0.02';EP=DA '-0.02,-0.01,-0.01,0,0,0,0,0,0,0';
        SG=DA '0,0,0.01,0.01,0.02,0.02,0.02,0.02,0.02,0.02';OM=DA '-0.01,-0.01,-0.005,0,0.005,0.01,0.015,0.02,0.025,0.025';
        DA=DA '0.07,0.075,0.08,0.08,0.08,0.08,0.08,0.075,0.07,0.07';CX=DA '0.15,0.14,0.13,0.12,0.11,0.10,0.095,0.09,0.085,0.08';
        WC=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005';OR=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.0025,0.0025'}
)

function Build-Dcf($o, [bool]$holdP7) {
    $fyAutoVol = $baseAutoVol * ((D '1') + $o.DV[0])
    $fyAutoAsp = $baseAutoAsp * ((D '1') + $o.AP[0])
    $fyEnergyVol = $baseEnergyVol * ((D '1') + $o.EV[0])
    $fyEnergyPrice = $baseEnergyPrice * ((D '1') + $o.EP[0])
    $fyServices = $baseServices * ((D '1') + $o.SG[0])
    $fyRevenue = $fyAutoVol*$fyAutoAsp + $fyEnergyVol*$fyEnergyPrice + $fyServices

    $autoVol = $q4Remain*$q4AutoVol + $fy27Remain*$fyAutoVol
    $autoRev = $q4Remain*($q4AutoVol*$q4AutoAsp) + $fy27Remain*($fyAutoVol*$fyAutoAsp)
    $autoAsp = $autoRev / $autoVol
    $energyVol = $q4Remain*$q4EnergyVol + $fy27Remain*$fyEnergyVol
    $energyRev = $q4Remain*($q4EnergyVol*$q4EnergyPrice) + $fy27Remain*($fyEnergyVol*$fyEnergyPrice)
    $energyPrice = $energyRev / $energyVol
    $services = $q4Remain*$q4Services + $fy27Remain*$fyServices

    $debt = $financingDebt; $ppe = $openingPpe; $otherCapital = $openingOther
    $rows = @(); $pv = D '0'; $pvNoNB = D '0'; $maxBalanceError = D '0'
    for ($year=1; $year -le 10; $year++) {
        $i = $year - 1
        if ($year -gt 1) {
            $autoVol *= ((D '1') + $o.DV[$i]); $autoAsp *= ((D '1') + $o.AP[$i]); $autoRev = $autoVol*$autoAsp
            $energyVol *= ((D '1') + $o.EV[$i]); $energyPrice *= ((D '1') + $o.EP[$i]); $energyRev = $energyVol*$energyPrice
            $services *= ((D '1') + $o.SG[$i])
        }
        $ri = if ($holdP7 -and $year -gt 7) { 6 } else { $i }
        $revenue = $autoRev + $energyRev + $services
        $opIncome = $revenue * $o.OM[$ri]
        $interest = $debt * $interestRates[$i]
        $pretax = $opIncome - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax*$o.Tax } else { D '0' }
        $ni = $pretax - $tax
        if ($year -eq 1) {
            $da = $q4Remain*$q4DA + $fy27Remain*($fyRevenue*$o.DA[$ri])
            $capex = $q4Remain*$q4Capex + $fy27Remain*($fyRevenue*$o.CX[$ri])
        } else {
            $da = $revenue*$o.DA[$ri]; $capex = $revenue*$o.CX[$ri]
        }
        $wc = $revenue*$o.WC[$ri]; $other = $revenue*$o.OR[$ri]
        $netInv = $capex - $da + $wc + $other
        $nb = $L*$netInv
        $ocf = $ni + $da - $capex - $wc - $other + $nb
        $ppeEnd = $ppe + $capex - $da; $otherEnd = $otherCapital + $wc + $other
        $icEnd = $ppeEnd + $otherEnd; $debtEnd = $debt + $nb

        $intNoNB = $financingDebt*$interestRates[$i]
        $ptNoNB = $opIncome - $intNoNB
        $taxNoNB = if ($ptNoNB -gt (D '0')) { $ptNoNB*$o.Tax } else { D '0' }
        $ocfNoNB = ($ptNoNB-$taxNoNB) + $da - $capex - $wc - $other

        $check1 = [decimal][math]::Abs([double](($ppe+$otherCapital+$netInv)-$icEnd))
        $check2 = [decimal][math]::Abs([double](($debt+$nb)-$debtEnd))
        if ($check1 -gt $maxBalanceError) { $maxBalanceError=$check1 }
        if ($check2 -gt $maxBalanceError) { $maxBalanceError=$check2 }
        $pv += $ocf/(DF $r $year); $pvNoNB += $ocfNoNB/(DF $r $year)
        $rows += [pscustomobject]@{P=$year;Revenue=$revenue;OM=$o.OM[$ri];OI=$opIncome;Interest=$interest;Tax=$tax;NI=$ni;
            DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;NB=$nb;OCF=$ocf;OCFNoNB=$ocfNoNB;
            PPE=$ppeEnd;OtherCapital=$otherEnd;IC=$icEnd;Debt=$debtEnd}
        $ppe=$ppeEnd; $otherCapital=$otherEnd; $debt=$debtEnd
    }

    # Correct terminal bridge: P11 revenue and operating ratios grow at g, but
    # interest is P10 ending debt times the terminal rate, not P10 interest*(1+g).
    $y10=$rows[9]; $ri10=if($holdP7){6}else{9}; $rev11=$y10.Revenue*((D '1')+$o.g)
    $oi11=$rev11*$o.OM[$ri10]; $int11=$y10.Debt*$interestRates[9]; $pt11=$oi11-$int11
    $tax11=if($pt11 -gt (D '0')){$pt11*$o.Tax}else{D '0'}; $ni11=$pt11-$tax11
    $da11=$rev11*$o.DA[$ri10]; $cx11=$rev11*$o.CX[$ri10]; $wc11=$rev11*$o.WC[$ri10]; $or11=$rev11*$o.OR[$ri10]
    $netInv11=$cx11-$da11+$wc11+$or11; $nb11=$L*$netInv11
    $ocf11=$ni11+$da11-$cx11-$wc11-$or11+$nb11

    $int11NoNB=$financingDebt*$interestRates[9]; $pt11NoNB=$oi11-$int11NoNB
    $tax11NoNB=if($pt11NoNB -gt (D '0')){$pt11NoNB*$o.Tax}else{D '0'}
    $ocf11NoNB=($pt11NoNB-$tax11NoNB)+$da11-$cx11-$wc11-$or11

    $tv=$ocf11/($r-$o.g); $tvNoNB=$ocf11NoNB/($r-$o.g)
    $valueTerminalOldShares=($pv+$tv/(DF $r 10)+$excessAssets)/$modeledShares
    $value=($pv+$tv/(DF $r 10)+$excessAssets)/$shares
    $valueNoNB=($pvNoNB+$tvNoNB/(DF $r 10)+$excessAssets)/$shares

    # Reproduce the model's central terminal shortcut for exact error isolation.
    $shortcutOcf11=$y10.OCF*((D '1')+$o.g)
    $shortcutValue=($pv+($shortcutOcf11/($r-$o.g))/(DF $r 10)+$excessAssets)/$modeledShares

    # Correct rate sensitivities use the corrected P11 cash flow.
    $low=$r-(D '0.01'); $high=$r+(D '0.01'); $pvLow=D '0'; $pvHigh=D '0'
    foreach($row in $rows){$pvLow+=$row.OCF/(DF $low $row.P);$pvHigh+=$row.OCF/(DF $high $row.P)}
    $valueLow=($pvLow+($ocf11/($low-$o.g))/(DF $low 10)+$excessAssets)/$shares
    $valueHigh=($pvHigh+($ocf11/($high-$o.g))/(DF $high 10)+$excessAssets)/$shares

    [pscustomobject]@{ID=$o.ID;Name=$o.Name;P=$o.P;Rows=$rows;Value=$value;TerminalOldShares=$valueTerminalOldShares;Shortcut=$shortcutValue;NoNB=$valueNoNB;
        Ocf11=$ocf11;ShortcutOcf11=$shortcutOcf11;Low=$valueLow;High=$valueHigh;BalanceError=$maxBalanceError}
}

function Reported-PreFade($o,$central) {
    # Exact reproduction of the old sensitivity: P7 ratios applied only to P10
    # revenue and P10 interest, while explicit P8-P10 cash flows remain faded.
    $y10=$central.Rows[9]; $i=6; $oi=$y10.Revenue*$o.OM[$i]; $pt=$oi-$y10.Interest
    $tax=if($pt -gt (D '0')){$pt*$o.Tax}else{D '0'}; $ni=$pt-$tax
    $da=$y10.Revenue*$o.DA[$i];$cx=$y10.Revenue*$o.CX[$i];$wc=$y10.Revenue*$o.WC[$i];$other=$y10.Revenue*$o.OR[$i]
    $niNet=$cx-$da+$wc+$other;$nb=$L*$niNet;$ocf=$ni+$da-$cx-$wc-$other+$nb
    $pv=D '0';foreach($row in $central.Rows){$pv+=$row.OCF/(DF $r $row.P)}
    ($pv+(($ocf*((D '1')+$o.g))/($r-$o.g))/(DF $r 10)+$excessAssets)/$modeledShares
}

$central=@();$preFade=@()
foreach($o in $outcomes){
    $c=Build-Dcf $o $false;$h=Build-Dcf $o $true
    $central+=$c
    $preFade+=[pscustomobject]@{ID=$o.ID;Reported=(Reported-PreFade $o $c);Correct=$h.TerminalOldShares;Difference=$h.TerminalOldShares-(Reported-PreFade $o $c)}
}

# O6 independent three-period recovery computation.
$o6Rows=@(
    [pscustomobject]@{P=1;Revenue=D '100000';OM=D '-0.03';DA=D '7000';CX=D '20000';WC=D '1000';Other=D '2500'},
    [pscustomobject]@{P=2;Revenue=D '85000';OM=D '-0.07';DA=D '6500';CX=D '15000';WC=D '500';Other=D '2000'},
    [pscustomobject]@{P=3;Revenue=D '65000';OM=D '-0.12';DA=D '5500';CX=D '9000';WC=D '-1000';Other=D '1000'}
)
$o6Pv=D '0';foreach($x in $o6Rows){$ni=$x.Revenue*$x.OM-$financingDebt*$interestRates[$x.P-1];$ocf=$ni+$x.DA-$x.CX-$x.WC-$x.Other;$o6Pv+=$ocf/(DF $r $x.P)}
$o6Unfloored=($o6Pv+$excessAssets)/$shares;$o6Value=if($o6Unfloored -lt (D '0')){D '0'}else{$o6Unfloored}

$modeled=[ordered]@{O1=D '178.93';O2=D '84.87';O3=D '29.02';O4=D '17.23';O5=D '1.09';O6=D '0'}
$weightedCorrect=D '0';$weightedTerminal=D '0';$weightedShortcut=D '0'
foreach($x in $central){$weightedCorrect+=$x.P*$x.Value;$weightedTerminal+=$x.P*$x.TerminalOldShares;$weightedShortcut+=$x.P*$x.Shortcut}
$weightedCorrect+=(D '0.02')*$o6Value;$weightedTerminal+=(D '0.02')*$o6Value;$weightedShortcut+=(D '0.02')*$o6Value
$probTotal=($outcomes|Measure-Object -Property P -Sum).Sum+(D '0.02')
if(-not (Close $probTotal (D '1') (D '0.000000001'))){throw "Probability total $probTotal"}
foreach($x in $central){if($x.BalanceError -gt (D '0.000001')){throw "Balance failure $($x.ID) $($x.BalanceError)"}}

Write-Output "Decimal smoke test: 1/4 = $smoke"
Write-Output "`nTTM RECOMPUTATION"
@(foreach($key in $ttmInputs.Keys){$x=$ttmInputs[$key];[pscustomobject]@{Line=$key;FY2025=$x[0];NineM2026=$x[1];NineM2025=$x[2];TTM=$ttm[$key]}}) | Format-Table -AutoSize
Write-Output "TTM owner cash = $ttmOwnerCash"

Write-Output "`nCONSTANTS AND CHECKS"
[pscustomobject]@{Treasury=$treasury;ERP=$erp;r=$r;Debt=$financingDebt;IC=$openingIC;L=$L;ModeledShares=$modeledShares;CorrectedShares=$shares;ExcessAssets=$excessAssets;ProbabilityTotal=$probTotal} | Format-List

Write-Output "`nCENTRAL RECOMPUTATION WITH CORRECT TERMINAL BRIDGE"
$central|ForEach-Object{[pscustomobject]@{ID=$_.ID;Modeled=$modeled[$_.ID];Shortcut=[math]::Round($_.Shortcut,6);TerminalFix=[math]::Round($_.TerminalOldShares,6);Final=[math]::Round($_.Value,6);TerminalEffect=[math]::Round($_.TerminalOldShares-$_.Shortcut,6);ShareEffect=[math]::Round($_.Value-$_.TerminalOldShares,6);NoNB=[math]::Round($_.NoNB,6);P11Ocf=[math]::Round($_.Ocf11,3);OldP11Ocf=[math]::Round($_.ShortcutOcf11,3);RateLow=[math]::Round($_.Low,4);RateHigh=[math]::Round($_.High,4);BalanceError=$_.BalanceError}}|Format-Table -AutoSize
[pscustomobject]@{ID='O6';Modeled=$modeled.O6;Shortcut=$o6Value;Correct=$o6Value;Effect=D '0';NoNB=$o6Value;P11Ocf='n/a';OldP11Ocf='n/a';RateLow='n/a';RateHigh='n/a';BalanceError=D '0'}|Format-Table -AutoSize
Write-Output "Weighted old shortcut = $weightedShortcut"
Write-Output "Weighted after terminal correction = $weightedTerminal"
Write-Output "Weighted corrected = $weightedCorrect"
Write-Output "Weighted terminal effect = $($weightedTerminal-$weightedShortcut)"
Write-Output "Weighted share effect = $($weightedCorrect-$weightedTerminal)"

Write-Output "`nPRE-FADE SENSITIVITY RECOMPUTATION"
$preFade|ForEach-Object{[pscustomobject]@{ID=$_.ID;Reported=[math]::Round($_.Reported,6);Correct=[math]::Round($_.Correct,6);Difference=[math]::Round($_.Difference,6)}}|Format-Table -AutoSize

Write-Output "`nPERIOD 1 AND TERMINAL CHECKS"
@(foreach($x in $central){$p1=$x.Rows[0];$p10=$x.Rows[9];[pscustomobject]@{ID=$x.ID;P1Revenue=[math]::Round($p1.Revenue,0);P1OM=[math]::Round($p1.OM*100,2);P1Capex=[math]::Round($p1.Capex,0);P1DA=[math]::Round($p1.DA,0);P10Revenue=[math]::Round($p10.Revenue,0);P10Debt=[math]::Round($p10.Debt,0)}})|Format-Table -AutoSize

Write-Output "`nOWNER-CASH BRIDGE CHECKS"
@(
    foreach($x in $central){
        foreach($p in @(1,10)){
            $z=$x.Rows[$p-1]
            [pscustomobject]@{ID=$x.ID;P=$p;NI=[math]::Round($z.NI,0);DA=[math]::Round($z.DA,0);Capex=[math]::Round($z.Capex,0);WC=[math]::Round($z.WC,0);Other=[math]::Round($z.Other,0);NB=[math]::Round($z.NB,0);OCF=[math]::Round($z.OCF,0)}
        }
    }
) | Format-Table -AutoSize

$cashSensitivity=(D '10000')/$shares
Write-Output "`nMinimum cash sensitivity: replacing 15,000 with 5,000 adds $cashSensitivity per share to every outcome and weighted value."
