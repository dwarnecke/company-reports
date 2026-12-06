$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent refute-stage reconstruction. Nothing is imported from 03-model-dcf.ps1.
# USD millions except per-share amounts.

function DA([double[]]$x) { [decimal[]]($x | ForEach-Object { [decimal]$_ }) }
function DF([decimal]$rate,[int]$n) {
    [decimal]$f=1
    for($i=1;$i -le $n;$i++){ $f=$f*(1+$rate) }
    $f
}
function Tax([decimal]$pretax,[bool]$lossBenefit){
    if($pretax -ge 0 -or $lossBenefit){ $pretax*[decimal]0.255 } else { [decimal]0 }
}
function InsGrowth([decimal]$m,[decimal]$p,[decimal]$o){
    [decimal]0.70*((1+$m)*(1+$p)-1)+[decimal]0.30*$o
}

# Re-derive the research-stage TTM baseline from filed statements.
$TTM = [ordered]@{
    Revenue = [decimal]129664 + [decimal]121670 - [decimal]97149
    NetIncomeCommon = [decimal]1188 + [decimal]2042 - [decimal]1984
    DandA = [decimal]824 + [decimal]569 - [decimal]630
    Capex = [decimal]546 + [decimal]390 - [decimal]344
    WCInvestment = [decimal]1797 - [decimal]2477 - [decimal]360
    SBC = [decimal]241 + [decimal]183 - [decimal]193
    AcquisitionReinvestment = [decimal]81 + [decimal]1007 - [decimal]5
    NetBorrowing = [decimal]528 + [decimal]779 - [decimal]705
}
$TTMOwnerCashBeforeAcq = $TTM.NetIncomeCommon+$TTM.DandA-$TTM.Capex-$TTM.WCInvestment+$TTM.NetBorrowing
$TTMOwnerCashAfterAcq = $TTMOwnerCashBeforeAcq-$TTM.AcquisitionReinvestment

[decimal]$Treasury=0.0486
[decimal]$ERP=0.0420
[decimal]$R=$Treasury+$ERP
[decimal]$CorrectTreasury=0.0488
[decimal]$CorrectERP=0.0441
[decimal]$CorrectR=$CorrectTreasury+$CorrectERP
[decimal]$Shares=121.83725
[decimal]$Excess=28
[decimal]$Debt0=12504
[decimal]$IC0=18825+12504-28
[decimal]$L=$Debt0/$IC0
[decimal]$NWC0=-8603
[decimal]$OtherAssets0=$IC0-$NWC0
[decimal]$InsRevenue0=147625
[decimal]$MA0=6.4569
[decimal]$Patients0=0.6379
[decimal]$Clinics0=399
[decimal]$EquityLossRate=0.0003
[decimal]$stub=52/92
[decimal]$next=313/365

# P1 filed/guided anchors, independently reconstructed.
[decimal]$stubRevenue=(160000-121670)*$stub
[decimal]$stubInsRevenue=(155000-116282)*$stub
[decimal]$stubCWRevenue=(25000-20047)*$stub
[decimal]$stubCapex=(650-390)*$stub
[decimal]$stubDandA=(760-569)*$stub
[decimal]$guidedPretax=(9.50*121)/(1-[decimal]0.255)
[decimal]$guidedOI=$guidedPretax+800
[decimal]$stubOI=($guidedOI-(2814+607))*$stub
[decimal]$stubInsOI=(0-1952)*$stub
[decimal]$stubCWOI=(1550-998)*$stub
[decimal]$stubCorpOI=$stubOI-$stubInsOI-$stubCWOI
[decimal]$stubInterest=(800-607)*$stub

$Cases=@(
 [pscustomobject]@{ID='O1';P=.15;g=.030;event=0;ext1=6500;reg=.098;lossTax=$true
  mg=DA @(0.030,0.030,0.030,0.025,0.025,0.020,0.020,0.018,0.015,0.015); pg=DA @(0.050,0.045,0.040,0.038,0.035,0.033,0.032,0.030,0.030,0.028); og=DA @(0.030,0.030,0.030,0.028,0.025,0.025,0.023,0.022,0.022,0.020)
  patg=DA @(0.120,0.100,0.080,0.070,0.060,0.050,0.040,0.040,0.035,0.030); clg=DA @(0.080,0.070,0.060,0.050,0.040,0.030,0.025,0.020,0.015,0.010); cwg=DA @(0.090,0.080,0.070,0.060,0.050,0.045,0.040,0.035,0.032,0.030); extg=DA @(0,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
  elim=DA @(0.780,0.760,0.740,0.720,0.700,0.685,0.675,0.665,0.655,0.650); im=DA @(0.020,0.036,0.032,0.031,0.030,0.030,0.030,0.030,0.030,0.030); cm=DA @(0.058,0.065,0.070,0.073,0.075,0.075,0.075,0.075,0.075,0.075); corp=DA @(-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002,-0.002)
  cap=DA @(0.0045,0.0055,0.0058,0.0060,0.0060,0.0060,0.0060,0.0060,0.0060,0.0060); da=DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005); nwc=DA @(-0.052,-0.052,-0.052,-0.0515,-0.051,-0.051,-0.0505,-0.0505,-0.050,-0.050); cwr=DA @(0.010,0.010,0.010,0.012,0.015,0.020,0.023,0.035,0.042,0.047); ir=DA @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)},
 [pscustomobject]@{ID='O2';P=.52;g=.025;event=0;ext1=6200;reg=.098;lossTax=$true
  mg=DA @(0.015,0.010,0.010,0.010,0.008,0.008,0.007,0.005,0.005,0.005); pg=DA @(0.045,0.040,0.035,0.032,0.030,0.028,0.027,0.025,0.025,0.023); og=DA @(0.025,0.025,0.023,0.022,0.020,0.020,0.020,0.018,0.018,0.018)
  patg=DA @(0.080,0.060,0.050,0.040,0.035,0.030,0.030,0.025,0.025,0.020); clg=DA @(0.040,0.030,0.025,0.020,0.015,0.015,0.010,0.010,0.005,0.005); cwg=DA @(0.060,0.050,0.040,0.035,0.030,0.028,0.025,0.025,0.023,0.020); extg=DA @(0,0.06,0.05,0.04,0.03,0.03,0.025,0.025,0.02,0.02)
  elim=DA @(0.790,0.780,0.770,0.760,0.750,0.740,0.735,0.730,0.725,0.720); im=DA @(0.016,0.031,0.028,0.028,0.028,0.028,0.0275,0.0275,0.027,0.027); cm=DA @(0.054,0.058,0.062,0.063,0.064,0.065,0.065,0.065,0.065,0.065); corp=DA @(-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025,-0.0025)
  cap=DA @(0.0042,0.0048,0.0050,0.0052,0.0053,0.0054,0.0055,0.0055,0.0055,0.0055); da=DA @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005); nwc=DA @(-0.052,-0.052,-0.052,-0.0515,-0.051,-0.051,-0.0505,-0.0505,-0.050,-0.050); cwr=DA @(0.005,0.005,0.005,0.007,0.010,0.015,0.020,0.025,0.030,0.035); ir=DA @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)},
 [pscustomobject]@{ID='O3';P=.23;g=.015;event=0;ext1=5800;reg=.098;lossTax=$true
  mg=DA @(0,-0.01,-0.01,-0.01,0,0,0,0,0,0); pg=DA @(0.04,0.03,0.025,0.02,0.02,0.018,0.018,0.015,0.015,0.015); og=DA @(0.01,0.01,0.01,0.01,0.012,0.012,0.012,0.012,0.012,0.012)
  patg=DA @(0.02,0.01,0,-0.01,0,0,0,0,0,0); clg=DA @(0,0,0,-0.01,0,0,0,0,0,0); cwg=DA @(0.02,0.02,0.015,0.01,0.01,0.012,0.012,0.012,0.012,0.012); extg=DA @(0,0.02,0.015,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
  elim=DA @(0.80,0.795,0.790,0.785,0.780,0.780,0.775,0.770,0.765,0.760); im=DA @(0.008,0.015,0.012,0.010,0.008,0.008,0.009,0.009,0.010,0.010); cm=DA @(0.045,0.050,0.048,0.045,0.043,0.043,0.045,0.045,0.045,0.045); corp=DA @(-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035,-0.0035)
  cap=DA @(0.004,0.004,0.0042,0.0043,0.0044,0.0045,0.0045,0.0045,0.0045,0.0045); da=DA @(0.005,0.0049,0.0048,0.0047,0.0046,0.0045,0.0045,0.0045,0.0045,0.0045); nwc=DA @(-0.050,-0.050,-0.049,-0.048,-0.047,-0.047,-0.046,-0.046,-0.045,-0.045); cwr=DA @(0.0025,0.0025,0.0025,0.0025,0.003,0.0035,0.004,0.0045,0.005,0.006); ir=DA @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)},
 [pscustomobject]@{ID='O4';P=.08;g=0;event=0;ext1=5200;reg=.098;lossTax=$false
  mg=DA @(-0.08,-0.08,-0.06,-0.05,-0.03,-0.02,-0.01,0,0,0); pg=DA @(0.03,0.02,0.02,0.015,0.015,0.01,0.01,0.01,0.01,0.01); og=DA @(-0.02,-0.02,-0.01,0,0,0.01,0.01,0.01,0.01,0.01)
  patg=DA @(-0.08,-0.10,-0.10,-0.08,-0.05,-0.03,-0.02,0,0,0); clg=DA @(-0.10,-0.10,-0.10,-0.05,-0.03,-0.02,-0.01,0,0,0); cwg=DA @(-0.03,-0.05,-0.05,-0.03,-0.01,0,0,0,0,0); extg=DA @(0,-0.08,-0.08,-0.05,-0.03,-0.02,-0.01,0,0,0)
  elim=DA @(0.82,0.82,0.815,0.81,0.805,0.80,0.80,0.80,0.80,0.80); im=DA @(-0.003,-0.005,-0.005,0,0.005,0.008,0.01,0.012,0.012,0.012); cm=DA @(0.02,0.01,-0.02,-0.02,0,0.01,0.02,0.03,0.03,0.03); corp=DA @(-0.006,-0.006,-0.006,-0.005,-0.005,-0.0045,-0.004,-0.004,-0.004,-0.004)
  cap=DA @(0.003,0.0025,0.0025,0.0025,0.003,0.0032,0.0035,0.0035,0.0035,0.0035); da=DA @(0.005,0.0048,0.0045,0.0042,0.004,0.0038,0.0037,0.0036,0.0035,0.0035); nwc=DA @(-0.048,-0.040,-0.030,-0.025,-0.022,-0.020,-0.020,-0.020,-0.020,-0.020); cwr=DA @(0,0,0,0,0,0,0,0,0,0); ir=DA @(0.075,0.075,0.075,0.075,0.075,0.075,0.075,0.075,0.075,0.075)},
 [pscustomobject]@{ID='O5';P=.02;g=0;event=2;ext1=5000;reg=.098;lossTax=$false
  mg=DA @(-0.10,-0.15,0,0,0,0,0,0,0,0); pg=DA @(0.02,0,0,0,0,0,0,0,0,0); og=DA @(-0.05,-0.10,0,0,0,0,0,0,0,0)
  patg=DA @(-0.10,-0.15,0,0,0,0,0,0,0,0); clg=DA @(-0.10,-0.15,0,0,0,0,0,0,0,0); cwg=DA @(-0.08,-0.15,0,0,0,0,0,0,0,0); extg=DA @(0,-0.15,0,0,0,0,0,0,0,0)
  elim=DA @(0.82,0.82,0,0,0,0,0,0,0,0); im=DA @(-0.015,-0.03,0,0,0,0,0,0,0,0); cm=DA @(0,-0.05,0,0,0,0,0,0,0,0); corp=DA @(-0.01,-0.015,0,0,0,0,0,0,0,0)
  cap=DA @(0.0025,0.0015,0,0,0,0,0,0,0,0); da=DA @(0.005,0.0045,0,0,0,0,0,0,0,0); nwc=DA @(-0.045,-0.020,0,0,0,0,0,0,0,0); cwr=DA @(0,0,0,0,0,0,0,0,0,0); ir=DA @(0.10,0.12,0,0,0,0,0,0,0,0)}
)

function Rebuild($c,[decimal]$financingShare,[decimal]$startingIC,[decimal]$hurdleRate){
    [decimal]$debt=$Debt0; [decimal]$nwc=$NWC0; [decimal]$other=$startingIC-$NWC0; [decimal]$equity=$startingIC-$Debt0
    [decimal]$ins=0;[decimal]$cw=0;[decimal]$rev=0;[decimal]$priorIns=$InsRevenue0
    [decimal]$ma=$MA0;[decimal]$patients=$Patients0;[decimal]$clinics=$Clinics0;[decimal]$external=$c.ext1
    $rows=@()
    for($i=0;$i -lt 10;$i++){
        $p=$i+1
        if($c.event -gt 0 -and $p -gt $c.event){
            $rows += [pscustomobject]@{P=$p;Rev=[decimal]0;Ins=[decimal]0;CW=[decimal]0;OI=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;Borrow=[decimal]0;OCF=[decimal]0;NWC=[decimal]0;IC=[decimal]0;Debt=[decimal]0;Equity=[decimal]0;BalanceError=[decimal]0;MA=[decimal]0;Patients=[decimal]0;Clinics=[decimal]0;External=[decimal]0;IM=[decimal]0;CM=[decimal]0}
            continue
        }
        [decimal]$ig=InsGrowth $c.mg[$i] $c.pg[$i] $c.og[$i]
        [decimal]$cg=.30*$c.patg[$i]+.70*$c.cwg[$i]
        if($p -eq 1){
            [decimal]$ins27=155000*(1+$ig);[decimal]$cw27=25000*(1+$cg);[decimal]$elim27=$cw27*$c.elim[$i];[decimal]$rev27=$ins27+$cw27-$elim27
            $ins=$stubInsRevenue+$ins27*$next;$cw=$stubCWRevenue+$cw27*$next;$rev=$stubRevenue+$rev27*$next
            [decimal]$insOI=$stubInsOI+$ins27*$c.im[$i]*$next;[decimal]$cwOI=$stubCWOI+$cw27*$c.cm[$i]*$next;[decimal]$corpOI=$stubCorpOI+$rev27*$c.corp[$i]*$next
            [decimal]$da=$stubDandA+$rev27*$c.da[$i]*$next;[decimal]$capex=$stubCapex+$rev27*$c.cap[$i]*$next
            $ma=$MA0*(1+$c.mg[$i]);$patients=$Patients0*(1+$c.patg[$i]);$clinics=$Clinics0*(1+$c.clg[$i])
        } else {
            $ins=$ins*(1+$ig);$cw=$cw*(1+$cg);$rev=$ins+$cw-$cw*$c.elim[$i]
            [decimal]$insOI=$ins*$c.im[$i];[decimal]$cwOI=$cw*$c.cm[$i];[decimal]$corpOI=$rev*$c.corp[$i]
            [decimal]$da=$rev*$c.da[$i];[decimal]$capex=$rev*$c.cap[$i]
            $ma=$ma*(1+$c.mg[$i]);$patients=$patients*(1+$c.patg[$i]);$clinics=$clinics*(1+$c.clg[$i]);$external=$external*(1+$c.extg[$i])
        }
        [decimal]$oi=$insOI+$cwOI+$corpOI
        [decimal]$interest=if($p -eq 1){$stubInterest+$debt*$c.ir[$i]*$next}else{$debt*$c.ir[$i]}
        [decimal]$pretax=$oi-$interest;[decimal]$tax=Tax $pretax $c.lossTax;[decimal]$ni=$pretax-$tax-$rev*$EquityLossRate
        [decimal]$endNWC=$rev*$c.nwc[$i];[decimal]$wcInv=$endNWC-$nwc
        [decimal]$otherInv=($ins-$priorIns)*$c.reg+$cw*$c.cwr[$i]
        [decimal]$netInv=$capex-$da+$wcInv+$otherInv;[decimal]$borrow=$financingShare*$netInv;[decimal]$ocf=$ni+$da-$capex-$wcInv-$otherInv+$borrow
        [decimal]$endOther=$other+$capex-$da+$otherInv;[decimal]$endIC=$endNWC+$endOther;[decimal]$endDebt=$debt+$borrow
        [decimal]$endEquity=$equity+$ni-$ocf;[decimal]$balanceError=$endIC-$endDebt-$endEquity
        $rows += [pscustomobject]@{P=$p;Rev=$rev;Ins=$ins;CW=$cw;OI=$oi;NI=$ni;DA=$da;Capex=$capex;WC=$wcInv;Other=$otherInv;Borrow=$borrow;OCF=$ocf;NWC=$endNWC;IC=$endIC;Debt=$endDebt;Equity=$endEquity;BalanceError=$balanceError;MA=$ma;Patients=$patients;Clinics=$clinics;External=$external;IM=$insOI/$ins;CM=$cwOI/$cw}
        $priorIns=$ins;$nwc=$endNWC;$other=$endOther;$debt=$endDebt;$equity=$endEquity
    }
    [decimal]$pv=0
    foreach($row in $rows){$pv += $row.OCF/(DF $hurdleRate $row.P)}
    [decimal]$terminalPV=0;[decimal]$terminalOCF=0
    if($c.event -eq 0){
        $last=$rows[9];[decimal]$tr=$last.Rev*(1+$c.g);[decimal]$ti=$last.Ins*(1+$c.g);[decimal]$tc=$last.CW*(1+$c.g)
        [decimal]$toi=$ti*$c.im[9]+$tc*$c.cm[9]+$tr*$c.corp[9];[decimal]$tpretax=$toi-$last.Debt*$c.ir[9];[decimal]$tni=$tpretax-(Tax $tpretax $c.lossTax)-$tr*$EquityLossRate
        [decimal]$tda=$tr*$c.da[9];[decimal]$tcap=$tr*$c.cap[9];[decimal]$tnwc=$tr*$c.nwc[9];[decimal]$twc=$tnwc-$last.NWC
        [decimal]$tother=($ti-$last.Ins)*$c.reg+$tc*$c.cwr[9];[decimal]$tnet=$tcap-$tda+$twc+$tother;[decimal]$tborrow=$financingShare*$tnet
        $terminalOCF=$tni+$tda-$tcap-$twc-$tother+$tborrow
        $terminalPV=($terminalOCF/($hurdleRate-$c.g))/(DF $hurdleRate 10)
    }
    [decimal]$unfloored=$pv+$terminalPV+$Excess;[decimal]$value=if($unfloored -gt 0){$unfloored}else{0}
    [pscustomobject]@{ID=$c.ID;P=$c.P;Rows=$rows;ExplicitPV=$pv;TerminalPV=$terminalPV;TerminalOCF=$terminalOCF;Unfloored=$unfloored;PerShare=$value/$Shares;UnflooredPS=$unfloored/$Shares}
}

$Rebuilt=@($Cases|ForEach-Object{Rebuild $_ $L $IC0 $R})
$Reported=@{O1=[decimal]512.08;O2=[decimal]378.35;O3=[decimal]72.84;O4=[decimal]0;O5=[decimal]0}

# Applied correction: the newest ERP published by the valuation date was the
# November 1 value of 4.41%, not the previous month's 4.20%.
$RateRebuilt=@($Cases|ForEach-Object{Rebuild $_ $L $IC0 $CorrectR})

# Applied correction: the BlackRock transaction closed after the September 30
# balance sheet but before the valuation date. Management said it would reduce
# GAAP debt-to-capital by approximately 130 bps, all else equal. Apply that
# sourced shift to the model's closest financing-share measure.
[decimal]$FiledDebtToCapital=.409
[decimal]$ProFormaDebtToCapital=$FiledDebtToCapital-.013
[decimal]$ProFormaCapitalIncrease=($Debt0/$ProFormaDebtToCapital)-($Debt0/$FiledDebtToCapital)
[decimal]$ProFormaIC=$IC0+$ProFormaCapitalIncrease
[decimal]$ProFormaL=$Debt0/$ProFormaIC
$ProFormaRebuilt=@($Cases|ForEach-Object{Rebuild $_ $ProFormaL $ProFormaIC $CorrectR})

# Refute the original fade sensitivity on its stated terms. The original code
# substituted P5 ratios only in the terminal year. Here P5 operating and
# reinvestment ratios are actually held for P6-P10 and the terminal year.
$HoldCases=@()
foreach($c in $Cases){
    $h=$c|Select-Object *
    foreach($name in @('im','cm','corp','cap','da','nwc','cwr')){
        [decimal[]]$copied=@($c.$name|ForEach-Object{[decimal]$_})
        for($j=5;$j -le 9;$j++){$copied[$j]=$copied[4]}
        $h.$name=$copied
    }
    $HoldCases += $h
}
$HoldRebuilt=@($HoldCases|ForEach-Object{Rebuild $_ $ProFormaL $ProFormaIC $CorrectR})

# Applied correction: the signed Gentiva divestiture was omitted from P1.
# Management stated approximately $900m of pre-tax proceeds.  The corrected
# central estimate applies the model's 25.5% tax rate to the whole amount,
# conservatively treating tax basis as zero; the gross-proceeds case is shown
# as an upper bound. Both are received at the P1 end under the annual timing rule.
[decimal]$GentivaPretax=900
[decimal]$GentivaTaxRate=.255
[decimal]$GentivaNet=$GentivaPretax*(1-$GentivaTaxRate)
[decimal]$GentivaPV=$GentivaNet/(DF $CorrectR 1)
[decimal]$GentivaGrossPV=$GentivaPretax/(DF $CorrectR 1)
$Corrected=@()
[decimal]$correctedWeighted=0
[decimal]$reportedWeighted=0
[decimal]$weightedRateEffect=0
[decimal]$weightedGentivaEffect=0
[decimal]$weightedBlackRockEffect=0
for($i=0;$i -lt $Cases.Count;$i++){
    $case=$Cases[$i];$result=$Rebuilt[$i];$rateResult=$RateRebuilt[$i];$proFormaResult=$ProFormaRebuilt[$i]
    [decimal]$newUnfloored=$proFormaResult.Unfloored+$GentivaPV
    [decimal]$newValue=if($newUnfloored -gt 0){$newUnfloored}else{0}
    [decimal]$newPerShare=$newValue/$Shares
    [decimal]$oldPerShare=$result.PerShare
    [decimal]$ratePerShare=$rateResult.PerShare
    [decimal]$rateEffect=$ratePerShare-$oldPerShare
    [decimal]$gentivaUnfloored=$rateResult.Unfloored+$GentivaPV
    [decimal]$gentivaValue=if($gentivaUnfloored -gt 0){$gentivaUnfloored}else{0}
    [decimal]$gentivaPerShare=$gentivaValue/$Shares
    [decimal]$gentivaEffect=$gentivaPerShare-$ratePerShare
    [decimal]$blackRockEffect=$newPerShare-$gentivaPerShare
    [decimal]$grossNewUnfloored=$rateResult.Unfloored+$GentivaGrossPV
    [decimal]$grossNewValue=0
    if($grossNewUnfloored -gt 0){$grossNewValue=$grossNewUnfloored}
    [decimal]$grossUpperEffect=($grossNewValue/$Shares)-$ratePerShare
    $reportedWeighted += $case.P*$oldPerShare
    $correctedWeighted += $case.P*$newPerShare
    $weightedRateEffect += $case.P*$rateEffect
    $weightedGentivaEffect += $case.P*$gentivaEffect
    $weightedBlackRockEffect += $case.P*$blackRockEffect
    $Corrected += [pscustomobject]@{ID=$case.ID;OldPS=$oldPerShare;RatePS=$ratePerShare;GentivaPS=$gentivaPerShare;NewPS=$newPerShare;RateEffectPS=$rateEffect;GentivaEffectPS=$gentivaEffect;BlackRockEffectPS=$blackRockEffect;GrossUpperEffectPS=$grossUpperEffect;FinalUnfloored=$newUnfloored}
}

# Full-cap cash-funded debt-tender sensitivity: $1.5bn P1 repayment on Nov. 18,
# $1.5bn less debt thereafter, after-tax interest saving, and no restoration to L.
function TenderEffect($case,$result,[decimal]$hurdleRate){
    [decimal]$repay=1500
    [decimal]$effect=-$repay/(DF $hurdleRate 1)
    [decimal]$daysAfterSettlement=356
    [decimal]$p1Saving=$repay*$case.ir[0]*($daysAfterSettlement/365)
    if($case.lossTax){$p1Saving=$p1Saving*(1-[decimal]0.255)}
    $effect += $p1Saving/(DF $hurdleRate 1)
    [int]$lastTenderPeriod = 10
    if($case.event -gt 0){$lastTenderPeriod = $case.event}
    for($p=2;$p -le [math]::Min(10,$lastTenderPeriod);$p++){
        [decimal]$save=$repay*$case.ir[$p-1]
        if($case.lossTax){$save=$save*(1-[decimal]0.255)}
        $effect += $save/(DF $hurdleRate $p)
    }
    if($case.event -eq 0){
        [decimal]$tsave=$repay*$case.ir[9]
        if($case.lossTax){$tsave=$tsave*(1-[decimal]0.255)}
        $effect += ($tsave/($hurdleRate-$case.g))/(DF $hurdleRate 10)
    }
    # Apply the common-equity floor to the sensitivity result.
    [decimal]$newUnfloored=$result.Unfloored+$effect
    [decimal]$oldFloor=if($result.Unfloored -gt 0){$result.Unfloored}else{0}
    [decimal]$newFloor=if($newUnfloored -gt 0){$newUnfloored}else{0}
    ($newFloor-$oldFloor)/$Shares
}

"TTM RECOMPUTATION"
[pscustomobject]@{Revenue=$TTM.Revenue;NetIncome=$TTM.NetIncomeCommon;DandA=$TTM.DandA;Capex=$TTM.Capex;WCInvestment=$TTM.WCInvestment;SBC=$TTM.SBC;AcquisitionReinvestment=$TTM.AcquisitionReinvestment;NetBorrowing=$TTM.NetBorrowing;OwnerCashBeforeAcq=$TTMOwnerCashBeforeAcq;OwnerCashAfterAcq=$TTMOwnerCashAfterAcq}|Format-List
"RATE AND FINANCING"
[pscustomobject]@{OriginalTreasury=$Treasury;OriginalERP=$ERP;OriginalR=$R;CorrectTreasury=$CorrectTreasury;CorrectERP=$CorrectERP;CorrectR=$CorrectR;Debt=$Debt0;InvestedCapital=$IC0;OriginalL=$L;ProFormaL=$ProFormaL}|Format-List
"OUTCOME RECOMPUTATION"
$Rebuilt|ForEach-Object{[pscustomobject]@{ID=$_.ID;Reported=$Reported[$_.ID];Recomputed=[math]::Round([double]$_.PerShare,2);Difference=[math]::Round([double]($_.PerShare-$Reported[$_.ID]),2);ExplicitPV=[math]::Round([double]$_.ExplicitPV,1);TerminalPV=[math]::Round([double]$_.TerminalPV,1);UnflooredPS=[math]::Round([double]$_.UnflooredPS,2)}}|Format-Table -AutoSize
"APPLIED RATE CORRECTION"
"Correct Treasury: $CorrectTreasury; correct ERP: $CorrectERP; corrected r: $CorrectR"
$Corrected|ForEach-Object{[pscustomobject]@{ID=$_.ID;OldPS=[math]::Round([double]$_.OldPS,2);CorrectRatePS=[math]::Round([double]$_.RatePS,2);RateEffectPS=[math]::Round([double]$_.RateEffectPS,2)}}|Format-Table -AutoSize
"APPLIED GENTIVA CORRECTION"
"Pretax proceeds: $GentivaPretax; conservative modeled net proceeds: $GentivaNet; P1 PV: $GentivaPV"
$Corrected|ForEach-Object{[pscustomobject]@{ID=$_.ID;CorrectRatePS=[math]::Round([double]$_.RatePS,2);AfterGentivaPS=[math]::Round([double]$_.GentivaPS,2);GentivaEffectPS=[math]::Round([double]$_.GentivaEffectPS,2);GrossUpperEffectPS=[math]::Round([double]$_.GrossUpperEffectPS,2)}}|Format-Table -AutoSize
"APPLIED BLACKROCK FINANCING-SHARE CORRECTION"
"Original L: $L; pro forma L: $ProFormaL; implied capital increase: $ProFormaCapitalIncrease; pro forma invested capital: $ProFormaIC"
$Corrected|ForEach-Object{[pscustomobject]@{ID=$_.ID;AfterGentivaPS=[math]::Round([double]$_.GentivaPS,2);FinalCorrectedPS=[math]::Round([double]$_.NewPS,2);BlackRockEffectPS=[math]::Round([double]$_.BlackRockEffectPS,2)}}|Format-Table -AutoSize
"FINAL CORRECTED PV COMPONENTS"
$finalPVRows = @(
for($i=0;$i -lt $Cases.Count;$i++){
    [pscustomobject]@{ID=$Cases[$i].ID;ExplicitPV=[math]::Round([double]($ProFormaRebuilt[$i].ExplicitPV+$GentivaPV),1);TerminalPV=[math]::Round([double]$ProFormaRebuilt[$i].TerminalPV,1);UnflooredPS=[math]::Round([double](($ProFormaRebuilt[$i].Unfloored+$GentivaPV)/$Shares),2);ReportedPS=[math]::Round([double]$Corrected[$i].NewPS,2)}
}
)
$finalPVRows|Format-Table -AutoSize
"FULL PRE-FADE-RATIO HOLD SENSITIVITY"
[decimal]$weightedHoldEffect=0
$holdRows=@(
for($i=0;$i -lt $Cases.Count;$i++){
    [decimal]$holdUnfloored=$HoldRebuilt[$i].Unfloored+$GentivaPV
    [decimal]$holdValue=if($holdUnfloored -gt 0){$holdUnfloored}else{0}
    [decimal]$holdPS=$holdValue/$Shares
    [decimal]$holdEffect=$holdPS-$Corrected[$i].NewPS
    $weightedHoldEffect += $Cases[$i].P*$holdEffect
    [pscustomobject]@{ID=$Cases[$i].ID;CorrectedPS=[math]::Round([double]$Corrected[$i].NewPS,2);HoldPS=[math]::Round([double]$holdPS,2);EffectPS=[math]::Round([double]$holdEffect,2);HoldUnflooredPS=[math]::Round([double]($holdUnfloored/$Shares),2)}
}
)
$holdRows|Format-Table -AutoSize
"Weighted full-hold sensitivity effect: $([math]::Round([double]$weightedHoldEffect,2))"
"Reported weighted value: $([math]::Round([double]$reportedWeighted,2))"
"Corrected weighted value: $([math]::Round([double]$correctedWeighted,2))"
"Weighted rate effect: $([math]::Round([double]$weightedRateEffect,2))"
"Weighted Gentiva effect: $([math]::Round([double]$weightedGentivaEffect,2))"
"Weighted BlackRock effect: $([math]::Round([double]$weightedBlackRockEffect,2))"
"Weighted signed effect: $([math]::Round([double]($correctedWeighted-$reportedWeighted),2))"
"TENDER SENSITIVITY"
[decimal]$weightedTender=0
$tenderRows = @(
for($i=0;$i -lt $Cases.Count;$i++){
    $finalBase=[pscustomobject]@{Unfloored=$Corrected[$i].FinalUnfloored}
    [decimal]$e=TenderEffect $Cases[$i] $finalBase $CorrectR
    $weightedTender += $Cases[$i].P*$e
    [pscustomobject]@{ID=$Cases[$i].ID;SignedPerShare=[math]::Round([double]$e,2)}
}
)
$tenderRows|Format-Table -AutoSize
"Tender weighted signed per-share estimate: $([math]::Round([double]$weightedTender,2))"
"Probability sum: $(($Cases|Measure-Object -Property P -Sum).Sum)"

# Independent integrity tests.
[decimal]$maxBalance=0;[decimal]$maxBridge=0
foreach($result in $Rebuilt){foreach($row in $result.Rows){if($row.Rev -eq 0){continue};[decimal]$bridge=$row.NI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.Borrow;[decimal]$be=[decimal][math]::Abs([double]($bridge-$row.OCF));if($be -gt $maxBridge){$maxBridge=$be};[decimal]$bse=[decimal][math]::Abs([double]$row.BalanceError);if($bse -gt $maxBalance){$maxBalance=$bse}}}
"Maximum owner-cash bridge error: $maxBridge"
"Maximum operating-balance-sheet identity error: $maxBalance"
"Known decimal test: $([decimal]1.10*[decimal]1.10)"
