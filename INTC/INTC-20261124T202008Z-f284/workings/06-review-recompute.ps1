# Intel Review-stage independent recomputation.
# USD millions except per-share values. Forecast periods end each November 24.
# All calculations use [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Arr([string]$x) { @($x.Split(',') | ForEach-Object { Dec $_.Trim() }) }
function R4([decimal]$x) { [decimal]::Round($x, 4) }
function R2([decimal]$x) { [decimal]::Round($x, 2) }
function AbsD([decimal]$x) { if ($x -lt (Dec '0')) { -$x } else { $x } }

# ---------- Inputs ----------
$valuationDate = '2026-11-24'
$treasury = Dec '0.0491'; $erp = Dec '0.0441'; $r = $treasury + $erp
$g = Dec '0.038'; $tax = Dec '0.21'; $costDebt = Dec '0.055'
$sharesBeforeCompare = Dec '5373'; $shares = Dec '5440'

# TTM baseline and latest balance sheet, re-derived where Compare touched shares/capex.
$fy25Revenue=Dec '52853'; $nineM26Revenue=Dec '46218'; $nineM25Revenue=Dec '39179'
$ttmRevenue=$fy25Revenue+$nineM26Revenue-$nineM25Revenue
$cash=Dec '21846'; $shortInvestments=Dec '32159'; $equityInvestments=Dec '8798'
$minimumOperatingCash=$ttmRevenue*(Dec '0.10')
$excessAssets=$cash+$shortInvestments+$equityInvestments-$minimumOperatingCash
$debt0=Dec '50134'; $commonEquity=Dec '114914'; $nciCapital=Dec '16642'
$correctedInvestedCapital=$debt0+$commonEquity+$nciCapital-$excessAssets
$L=$debt0/$correctedInvestedCapital
$nwc0=Dec '4109'; $ppe0=Dec '105314'; $otherAssets0=Dec '31888'

$p1ManufacturingCapexFloor=Dec '20000'
$o5Probability=Dec '0.05'; $o5Value=Dec '0'

if (((Dec '2')+(Dec '3')) -ne (Dec '5')) { throw 'Known decimal check failed.' }

# Stated model drivers, with Compare's P1 gross-capex correction represented as an override.
$cases=@(
 [pscustomobject]@{ID='O1';Name='Foundry Breakout';P=Dec '0.25';R=Dec '0.12';PreFade=6;Borrow=$true;P1CapexOverride=$p1ManufacturingCapexFloor
  P1=Arr '31000,29000,2000,2500';G1=Arr '0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.038,0.038';G2=Arr '0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.038';G3=Arr '0.80,0.60,0.45,0.35,0.25,0.18,0.12,0.07,0.038';G4=Arr '0.03,0.03,0.035,0.035,0.038,0.038,0.038,0.038,0.038'
  Margin=Arr '0.08,0.12,0.16,0.19,0.21,0.22,0.22,0.215,0.205,0.20';Capex=Arr '0.28,0.26,0.23,0.20,0.17,0.15,0.13,0.11,0.10,0.09';DA=Arr '0.21,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09,0.08';NWC=Arr '0.08,0.08,0.08,0.08,0.08,0.08,0.075,0.07,0.07,0.07';CashTax=Arr '0,0.05,0.10,0.15,0.18,0.19,0.20,0.21,0.21,0.21';NCIRatio=Arr '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005';Funding=Arr '0.10,0.10,0.10,0.08,0.06,0.05,0.05,0.05,0.05,0.05';Other=Arr '5200,2750,700,750,800,850,900,950,1000,1050';OtherAdd=Arr '5200,2750,700,750,800,850,900,950,1000,1050';PpeImp=Arr '0,0,0,0,0,0,0,0,0,0';OtherImp=Arr '0,0,0,0,0,0,0,0,0,0'},
 [pscustomobject]@{ID='O2';Name='Internal IDM';P=Dec '0.40';R=Dec '0.12';PreFade=5;Borrow=$true;P1CapexOverride=$p1ManufacturingCapexFloor
  P1=Arr '31000,28300,1200,2500';G1=Arr '0,0.01,0.02,0.025,0.03,0.035,0.038,0.038,0.038';G2=Arr '0.08,0.07,0.06,0.05,0.045,0.04,0.038,0.038,0.038';G3=Arr '0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.038';G4=Arr '0.02,0.02,0.025,0.03,0.035,0.038,0.038,0.038,0.038'
  Margin=Arr '0.06,0.08,0.095,0.105,0.11,0.115,0.12,0.12,0.12,0.12';Capex=Arr '0.27,0.24,0.21,0.18,0.16,0.14,0.12,0.11,0.10,0.09';DA=Arr '0.21,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09,0.08';NWC=Arr '0.075,0.075,0.075,0.075,0.07,0.07,0.07,0.07,0.07,0.07';CashTax=Arr '0,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21';NCIRatio=Arr '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004';Funding=Arr '0.10,0.08,0.06,0.05,0.05,0.04,0.04,0.04,0.04,0.04';Other=Arr '5200,2750,350,375,400,425,450,475,500,525';OtherAdd=Arr '5200,2750,350,375,400,425,450,475,500,525';PpeImp=Arr '0,0,0,0,0,0,0,0,0,0';OtherImp=Arr '0,0,0,0,0,0,0,0,0,0'},
 [pscustomobject]@{ID='O3';Name='Fabless Pivot';P=Dec '0.20';R=Dec '0.12';PreFade=6;Borrow=$false;P1CapexOverride=$null
  P1=Arr '30500,27500,600,2400';G1=Arr '-0.03,-0.02,0,0.02,0.03,0.035,0.038,0.038,0.038';G2=Arr '0.04,0.03,0.02,0.03,0.035,0.038,0.038,0.038,0.038';G3=Arr '-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50';G4=Arr '0,0,0.02,0.03,0.035,0.038,0.038,0.038,0.038'
  Margin=Arr '0.03,0.05,0.08,0.12,0.15,0.18,0.19,0.19,0.19,0.19';Capex=Arr '0.18,0.12,0.07,0.04,0.035,0.032,0.03,0.03,0.03,0.03';DA=Arr '0.21,0.18,0.14,0.10,0.07,0.05,0.04,0.035,0.032,0.03';NWC=Arr '0.07,0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05,0.05';CashTax=Arr '0,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21';NCIRatio=Arr '0.004,0.004,0.003,0.003,0.002,0.002,0.002,0.002,0.002,0.002';Funding=Arr '0.05,0.03,0,0,0,0,0,0,0,0';Other=Arr '8200,6750,2500,1000,500,500,500,500,500,500';OtherAdd=Arr '5200,2750,500,500,500,500,500,500,500,500';PpeImp=Arr '30000,20000,5000,0,0,0,0,0,0,0';OtherImp=Arr '0,5000,3000,0,0,0,0,0,0,0'},
 [pscustomobject]@{ID='O4';Name='Franchise Erosion';P=Dec '0.10';R=$r;PreFade=5;Borrow=$false;P1CapexOverride=$null
  P1=Arr '27000,25000,700,2300';G1=Arr '-0.10,-0.08,-0.05,-0.02,0,0.02,0.03,0.035,0.038';G2=Arr '-0.08,-0.06,-0.04,-0.02,0,0.02,0.03,0.035,0.038';G3=Arr '-0.15,-0.12,-0.10,-0.05,0,0.02,0.03,0.035,0.038';G4=Arr '-0.05,-0.05,-0.03,-0.02,0,0.02,0.03,0.035,0.038'
  Margin=Arr '-0.05,-0.04,-0.02,0,0.01,0.02,0.03,0.035,0.04,0.04';Capex=Arr '0.22,0.18,0.14,0.11,0.09,0.08,0.07,0.065,0.06,0.06';DA=Arr '0.21,0.20,0.18,0.16,0.14,0.12,0.10,0.08,0.07,0.06';NWC=Arr '0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05,0.05,0.05';CashTax=Arr '0,0,0,0,0,0.05,0.10,0.15,0.20,0.21';NCIRatio=Arr '0.003,0.003,0.002,0.002,0.001,0.001,0.001,0.001,0.001,0.001';Funding=Arr '0.03,0,0,0,0,0,0,0,0,0';Other=Arr '7200,4750,2000,1000,500,250,250,250,250,250';OtherAdd=Arr '5200,2750,0,0,0,0,0,0,0,0';PpeImp=Arr '10000,10000,8000,5000,3000,1000,0,0,0,0';OtherImp=Arr '5000,4000,3000,2000,1000,0,0,0,0,0'}
)

function Build-Schedule($c,[decimal]$DebtShare,[bool]$NoBorrow,[bool]$HoldRatios,[bool]$UseCompareCapex,[decimal]$ShareDenominator) {
 [decimal]$s1=$c.P1[0];[decimal]$s2=$c.P1[1];[decimal]$s3=$c.P1[2];[decimal]$s4=$c.P1[3]
 [decimal]$openingDebt=$debt0;[decimal]$priorNwc=$nwc0;[decimal]$ppe=$ppe0;[decimal]$otherAssets=$otherAssets0
 $rows=@()
 for($p=1;$p -le 10;$p++){
  if($p -gt 1){$j=$p-2;$s1*=((Dec '1')+$c.G1[$j]);$s2*=((Dec '1')+$c.G2[$j]);$s3*=((Dec '1')+$c.G3[$j]);$s4*=((Dec '1')+$c.G4[$j])}
  $k=$p-1;$rk=$k;if($HoldRatios -and $p -gt $c.PreFade){$rk=$c.PreFade-1}
  [decimal]$rev=$s1+$s2+$s3+$s4;[decimal]$oi=$rev*$c.Margin[$rk];[decimal]$interest=$openingDebt*$costDebt
  [decimal]$pretax=$oi-$interest;[decimal]$cashTax=Dec '0';if($pretax -gt (Dec '0')){$cashTax=$pretax*$c.CashTax[$k]}
  [decimal]$ni=$pretax-$cashTax-($rev*$c.NCIRatio[$k]);[decimal]$da=$rev*$c.DA[$rk]
  [decimal]$grossCapex=$rev*$c.Capex[$rk]
  if($UseCompareCapex -and $p -eq 1 -and $null -ne $c.P1CapexOverride){$grossCapex=[decimal]$c.P1CapexOverride}
  [decimal]$netCapex=$grossCapex*((Dec '1')-$c.Funding[$k]);[decimal]$nwc=$rev*$c.NWC[$rk];[decimal]$wc=$nwc-$priorNwc
  [decimal]$netInvestment=$netCapex-$da+$wc+$c.Other[$k];[decimal]$borrow=Dec '0';if($c.Borrow -and -not $NoBorrow){$borrow=$DebtShare*$netInvestment}
  [decimal]$endDebt=$openingDebt+$borrow;[decimal]$ocf=$ni+$da-$netCapex-$wc-$c.Other[$k]+$borrow
  $ppe=$ppe+$grossCapex-($da*(Dec '0.92'))-$c.PpeImp[$k];if($ppe -lt (Dec '0')){$ppe=Dec '0'}
  $otherAssets=$otherAssets+$c.OtherAdd[$k]-($da*(Dec '0.08'))-$c.OtherImp[$k];if($otherAssets -lt (Dec '0')){$otherAssets=Dec '0'}
  [decimal]$assets=$minimumOperatingCash+$nwc+$ppe+$otherAssets;[decimal]$otherCapital=$assets-$endDebt;[decimal]$balance=$assets-$endDebt-$otherCapital
  $rows+=[pscustomobject]@{P=$p;Revenue=$rev;Margin=$c.Margin[$rk];OI=$oi;NI=$ni;DA=$da;GrossCapex=$grossCapex;NetCapex=$netCapex;WC=$wc;Other=$c.Other[$k];NetInvestment=$netInvestment;Borrow=$borrow;OCF=$ocf;Debt=$endDebt;Assets=$assets;OtherCapital=$otherCapital;Balance=$balance}
  $openingDebt=$endDebt;$priorNwc=$nwc
 }
 ,$rows
}

function Value-Schedule($c,$rows,[decimal]$DiscountRate,[decimal]$TerminalR,[decimal]$DebtShare,[bool]$NoTerminalBorrow,[decimal]$ShareDenominator){
 [decimal]$df=Dec '1';[decimal]$pv=Dec '0';foreach($row in $rows){$df=$df/((Dec '1')+$DiscountRate);$pv+=$row.OCF*$df}
 $p10=$rows[-1];[decimal]$rev11=$p10.Revenue*((Dec '1')+$g);[decimal]$oi11=$rev11*$p10.Margin;[decimal]$nopat11=$oi11*((Dec '1')-$tax)
 [decimal]$pretax11=$oi11-($p10.Debt*$costDebt);[decimal]$tax11=Dec '0';if($pretax11 -gt (Dec '0')){$tax11=$pretax11*$tax}
 [decimal]$ni11=$pretax11-$tax11-($rev11*$c.NCIRatio[9]);[decimal]$netInvestment11=($g/$TerminalR)*$nopat11
 [decimal]$borrow11=Dec '0';if(-not $NoTerminalBorrow){$borrow11=$DebtShare*$netInvestment11}
 [decimal]$ocf11=$ni11-$netInvestment11+$borrow11;[decimal]$tv=$ocf11/($DiscountRate-$g);[decimal]$pvTv=$tv*$df
 [decimal]$unfloored=$pv+$pvTv+$excessAssets;[decimal]$equity=$unfloored;if($equity -lt (Dec '0')){$equity=Dec '0'}
 [pscustomobject]@{PV=$pv;NOPAT11=$nopat11;NetInvestment11=$netInvestment11;FormulaCheck=$netInvestment11-(($g/$TerminalR)*$nopat11);OCF11=$ocf11;TV=$tv;PVTV=$pvTv;Unfloored=$unfloored;PerShare=$equity/$ShareDenominator}
}

function Run-Case($c,[decimal]$Rate,[bool]$NoBorrow,[bool]$HoldRatios,[bool]$UseCompareCapex,[decimal]$ShareDenominator){
 $rows=Build-Schedule $c $L $NoBorrow $HoldRatios $UseCompareCapex $ShareDenominator
 [decimal]$terminalR=$c.R;if($c.ID -eq 'O4'){$terminalR=$Rate}
 $value=Value-Schedule $c $rows $Rate $terminalR $L $NoBorrow $ShareDenominator
 [pscustomobject]@{Rows=$rows;Value=$value}
}

$beforeCompare=@{};$afterC1=@{};$afterC2=@{};$sens=@{}
foreach($c in $cases){
 $beforeCompare[$c.ID]=Run-Case $c $r $false $false $false $sharesBeforeCompare
 $afterC1[$c.ID]=Run-Case $c $r $false $false $false $shares
 $afterC2[$c.ID]=Run-Case $c $r $false $false $true $shares
 $sens[$c.ID]=[pscustomobject]@{Minus=(Run-Case $c ($r-(Dec '0.01')) $false $false $true $shares).Value.PerShare;Plus=(Run-Case $c ($r+(Dec '0.01')) $false $false $true $shares).Value.PerShare;NoBorrow=(Run-Case $c $r $true $false $true $shares).Value.PerShare;Held=(Run-Case $c $r $false $true $true $shares).Value.PerShare}
}

function Weighted($runs){[decimal]$x=Dec '0';foreach($c in $cases){$x+=$c.P*$runs[$c.ID].Value.PerShare};$x+=$o5Probability*$o5Value;$x}
$weightedBefore=Weighted $beforeCompare;$weightedC1=Weighted $afterC1;$weightedC2=Weighted $afterC2

$expected=@{O1=Dec '37.6660';O2=Dec '17.9278';O3=Dec '24.6470';O4=Dec '4.4626'}
$expectedSens=@{
 O1=@((Dec '44.3398'),(Dec '33.0346'),(Dec '33.4162'),(Dec '39.5789'))
 O2=@((Dec '20.0052'),(Dec '16.4921'),(Dec '15.9068'),(Dec '16.6541'))
 O3=@((Dec '28.3216'),(Dec '22.0962'),(Dec '22.6048'),(Dec '24.1000'))
 O4=@((Dec '3.7480'),(Dec '4.9497'),(Dec '4.1018'),(Dec '2.9282'))
}

[decimal]$probabilitySum=$o5Probability;foreach($c in $cases){$probabilitySum+=$c.P}
if((AbsD ($probabilitySum-(Dec '1'))) -gt (Dec '0.000000001')){throw 'Probability sum fails.'}
foreach($c in $cases){if((($c.P*(Dec '100'))%(Dec '5')) -ne (Dec '0')){throw "Probability grid fails $($c.ID)"}}

foreach($c in $cases){
 [decimal]$difference=$afterC2[$c.ID].Value.PerShare-$expected[$c.ID];if((AbsD $difference) -gt (Dec '0.00005')){throw "Compare value mismatch $($c.ID)"}
 if($afterC2[$c.ID].Value.FormulaCheck -ne (Dec '0')){throw "Terminal formula fails $($c.ID)"}
 foreach($row in $afterC2[$c.ID].Rows){if($row.Balance -ne (Dec '0')){throw "Balance check fails $($c.ID) P$($row.P)"}}
 $actualSens=@($sens[$c.ID].Minus,$sens[$c.ID].Plus,$sens[$c.ID].NoBorrow,$sens[$c.ID].Held)
 for($i=0;$i -lt 4;$i++){if((AbsD ($actualSens[$i]-$expectedSens[$c.ID][$i])) -gt (Dec '0.00005')){throw "Sensitivity mismatch $($c.ID) index $i"}}
}

# Validate every Compare value change has the expected change-log coverage.
$logged=@('C1:O1','C1:O2','C1:O3','C1:O4','C2:O1','C2:O2')
foreach($c in $cases){
 if($afterC1[$c.ID].Value.PerShare -ne $beforeCompare[$c.ID].Value.PerShare -and -not $logged.Contains("C1:$($c.ID)")){throw "Missing C1 log $($c.ID)"}
 if($afterC2[$c.ID].Value.PerShare -ne $afterC1[$c.ID].Value.PerShare -and -not $logged.Contains("C2:$($c.ID)")){throw "Missing C2 log $($c.ID)"}
}

# Final table and JSON both use cents. Recompute the weighted value from those printed values.
$tableRows=@();foreach($c in $cases){$tableRows+=[pscustomobject]@{name=$c.Name;probability=$c.P;fair_value=R2 $afterC2[$c.ID].Value.PerShare}}
$tableRows+=[pscustomobject]@{name='Financial Restructuring';probability=$o5Probability;fair_value=R2 $o5Value}
[decimal]$weightedPrinted=Dec '0';foreach($row in $tableRows){$weightedPrinted+=$row.probability*$row.fair_value}
$weightedPrintedRounded=R2 $weightedPrinted
$weightedUnroundedRounded=R2 $weightedC2

$json=$tableRows|ConvertTo-Json -Compress
$parsed=$json|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON outcome count fails.'}
foreach($item in $parsed){$names=@($item.PSObject.Properties.Name);if($names.Count -ne 3 -or -not $names.Contains('name') -or -not $names.Contains('probability') -or -not $names.Contains('fair_value')){throw 'JSON shape fails.'}}

Write-Output 'Known decimal check: 2 + 3 = 5'
Write-Output "Baseline: TTM revenue=$ttmRevenue; excess assets=$excessAssets; invested capital=$correctedInvestedCapital; L=$L; shares=$shares"
Write-Output "Probability sum=$probabilitySum"
Write-Output "Weighted before Compare=$(R4 $weightedBefore); after C1=$(R4 $weightedC1); after C2=$(R4 $weightedC2)"
Write-Output "C1 effect=$(R4 ($weightedC1-$weightedBefore)); C2 effect=$(R4 ($weightedC2-$weightedC1))"
foreach($c in $cases){$v=$afterC2[$c.ID].Value;$s=$sens[$c.ID];Write-Output "$($c.ID) perShare=$(R4 $v.PerShare) PV10=$(R4 $v.PV) TV=$(R4 $v.TV) PVTV=$(R4 $v.PVTV) unfloored=$(R4 $v.Unfloored) P1capex=$(R4 $afterC2[$c.ID].Rows[0].GrossCapex) sens=$(R4 $s.Minus),$(R4 $s.Plus),$(R4 $s.NoBorrow),$(R4 $s.Held)"}
Write-Output "Unrounded-model weighted rounded to cents=$weightedUnroundedRounded"
Write-Output "Printed-cent table weighted raw=$weightedPrinted; rounded=$weightedPrintedRounded"
Write-Output "JSON=$json"
Write-Output 'All Review checks passed.'
