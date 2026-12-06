# CRWV refute-stage independent recomputation
# Units: USD millions except per-share amounts, ratios, dates and GW/MW.
# Inputs are transcribed from the model-stage stated drivers and the November 10,
# 2026 Q3 earnings 8-K. This script does not consume model-stage schedule CSVs.

$ErrorActionPreference = 'Stop'
$inv = [System.Globalization.CultureInfo]::InvariantCulture

function D([object]$x) { [decimal]$x }
function Discount([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor *= ([decimal]1 + $rate) }
    $factor
}
function AbsD([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }

$smoke = ([decimal]9 / [decimal]4) - [decimal]0.25
if ($smoke -ne [decimal]2) { throw 'Decimal smoke test failed.' }

$valuationDate = [datetime]'2026-11-10'
$modelTreasury = [decimal]0.0488
$correctedTreasury = [decimal]0.0498
$erp = [decimal]0.0441
$modelR = $modelTreasury + $erp
$correctedR = $correctedTreasury + $erp
$r = $modelR
$shares = [decimal]616.370916
$federalRate = [decimal]0.21
$stateRate = [decimal]0.02
$initialNOL = [decimal]4300

# Independently re-derived TTM: FY2025 + 9M26 - 9M25.
$ttm = [ordered]@{
    Revenue = [decimal]5131 + [decimal]8314 - [decimal]3559
    NetIncomeCommon = [decimal]-1196 + [decimal]-2075 - [decimal]-744
    DA = [decimal]2454 + [decimal]4429 - [decimal]1633
    CashCapex = [decimal]10309 + [decimal]23558 - [decimal]6249
    WCSource = ([decimal]894) + (([decimal]-1134)+([decimal]-1053)+[decimal]613+[decimal]3492) - (([decimal]-1253)+([decimal]-516)+[decimal]333+[decimal]1402)
    SBC = [decimal]630 + [decimal]478 - [decimal]473
    NetBorrowing = ([decimal]11829-[decimal]3399) + ([decimal]27048-[decimal]7563) - ([decimal]7517-[decimal]2979)
}
$ttm.WCInvestment = -$ttm.WCSource
$ttm.OwnerCashBeforeBorrowingAndOther = $ttm.NetIncomeCommon + $ttm.DA - $ttm.CashCapex - $ttm.WCInvestment
$ttm.OwnerCashAfterBorrowingBeforeOther = $ttm.OwnerCashBeforeBorrowingAndOther + $ttm.NetBorrowing

# Original June start, solely to reproduce the model-stage result.
$juneStart = [pscustomobject]@{
    Name='June model start'; Debt=[decimal]35068; TotalAssets=[decimal]77070; Equity=[decimal]5024;
    ExcessAssets=[decimal]3539; NetPPE=[decimal]46736; NWC=[decimal]-16641
}
$juneStart | Add-Member -NotePropertyName InvestedCapital -NotePropertyValue ($juneStart.Equity+$juneStart.Debt-$juneStart.ExcessAssets)
$juneStart | Add-Member -NotePropertyName OtherNetAssets -NotePropertyValue ($juneStart.InvestedCapital-$juneStart.NetPPE-$juneStart.NWC)
$juneStart | Add-Member -NotePropertyName L -NotePropertyValue ($juneStart.Debt/$juneStart.InvestedCapital)

# Corrected September 30 start from the Q3 earnings 8-K.
$septCash = [decimal]4122
$septMarketable = [decimal]62
$minimumOperatingCash = [decimal]2000
$septExcess = $septCash + $septMarketable - $minimumOperatingCash
$septDebt = [decimal]9183+[decimal]1389+[decimal]32417+[decimal]3884
$septIC = [decimal]4025 + $septDebt - $septExcess
$septNWC = [decimal]4280+[decimal]937-[decimal]2928-[decimal]5641-[decimal]2269-[decimal]7733
$septStart = [pscustomobject]@{
    Name='September corrected start'; Debt=$septDebt; TotalAssets=[decimal]91481; Equity=[decimal]4025;
    ExcessAssets=$septExcess; NetPPE=[decimal]56778; NWC=$septNWC; InvestedCapital=$septIC;
    OtherNetAssets=$septIC-[decimal]56778-$septNWC; L=$septDebt/$septIC
}

function Outcome {
    param($ID,$Name,[decimal]$Probability,$GW,$Price,$Platform,$Top2,$EBIT,$DA,$Capex,$WC,$Other,$SBC,$Interest,$Impairment,[int]$DefaultPeriod,[decimal]$g,[decimal]$ronic,[int]$PreFade)
    [pscustomobject]@{ID=$ID;Name=$Name;Probability=$Probability;GW=[decimal[]]$GW;Price=[decimal[]]$Price;Platform=[decimal[]]$Platform;Top2=[decimal[]]$Top2;EBIT=[decimal[]]$EBIT;DA=[decimal[]]$DA;Capex=[decimal[]]$Capex;WC=[decimal[]]$WC;Other=[decimal[]]$Other;SBC=[decimal[]]$SBC;Interest=[decimal[]]$Interest;Impairment=[decimal[]]$Impairment;DefaultPeriod=$DefaultPeriod;g=$g;RONIC=$ronic;PreFade=$PreFade}
}

$outcomes = @(
    (Outcome 'O1' 'Platform compounding' 0.14 @(2.5,3.5,4.8,6.2,7.4,8.2,8.8,9.3,9.65,9.6) @(10.1,10.2,10.3,10.35,10.4,10.45,10.5,10.5,10.5,10.5) @(0.04,0.07,0.10,0.13,0.16,0.18,0.20,0.22,0.24,0.25) @(0.58,0.53,0.48,0.44,0.41,0.39,0.37,0.35,0.34,0.33) @(0.03,0.09,0.15,0.21,0.26,0.28,0.27,0.24,0.23,0.22) @(0.35,0.34,0.32,0.30,0.28,0.27,0.26,0.25,0.24,0.23) @(1.60,1.15,0.78,0.58,0.44,0.34,0.27,0.23,0.22,0.215) @(-0.25,-0.10,-0.03,0,0.01,0.015,0.015,0.01,0.01,0.01) @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005) @(0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.023,0.022,0.02) @(0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06) @(0,0,0,0,0,0,0,0,0,0) 0 0.01 $r 6),
    (Outcome 'O2' 'Contracted utility' 0.29 @(2.4,3.3,4.3,5.3,6.2,7,7.6,8,8.25,8.4) @(9.8,9.7,9.6,9.4,9.2,9,8.8,8.7,8.6,8.5) @(0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.11,0.115,0.12) @(0.60,0.57,0.54,0.51,0.49,0.47,0.45,0.44,0.43,0.42) @(0.01,0.07,0.13,0.18,0.22,0.22,0.18,0.17,0.16,0.15) @(0.36,0.35,0.34,0.33,0.32,0.31,0.31,0.31,0.30,0.30) @(1.50,1.05,0.70,0.52,0.42,0.35,0.32,0.29,0.28,0.275) @(-0.25,-0.08,-0.02,0,0.005,0.01,0.01,0.01,0.01,0.01) @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005) @(0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.023,0.022,0.02) @(0.095,0.09,0.085,0.08,0.075,0.07,0.0675,0.065,0.065,0.065) @(0,0,0,0,0,0,0,0,0,0) 0 0.005 0.08 6),
    (Outcome 'O3' 'Capital treadmill' 0.33 @(2.6,3.8,5.2,6.8,8.2,9.5,10.6,11.5,12.2,12.59) @(9.6,9.5,9.3,9,8.7,8.4,8.1,7.9,7.7,7.5) @(0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.11,0.115,0.12) @(0.60,0.56,0.52,0.49,0.47,0.45,0.44,0.43,0.42,0.41) @(0,0.06,0.12,0.18,0.18,0.20,0.20,0.19,0.19,0.19) @(0.36,0.36,0.37,0.37,0.37,0.37,0.37,0.36,0.36,0.35) @(1.80,1.50,1.10,0.85,0.65,0.55,0.50,0.47,0.45,0.43) @(-0.20,-0.05,0,0.01,0.01,0.01,0.01,0.01,0.01,0.01) @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005) @(0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.023,0.022,0.02) @(0.10,0.10,0.0975,0.095,0.095,0.0925,0.09,0.09,0.09,0.09) @(0,0,0,0,0,0,0,0,0,0) 0 0.005 0.008 6),
    (Outcome 'O4' 'Recontracting squeeze' 0.14 @(2.4,3.2,3.8,3.4,2.6,2.5,2.55,2.6,2.65,2.67) @(9.5,9.5,9.2,8.5,7.5,7,7,7,7,7) @(0.04,0.05,0.06,0.07,0.08,0.08,0.08,0.08,0.08,0.08) @(0.62,0.60,0.58,0.56,0.54,0.52,0.50,0.48,0.47,0.46) @(0,0.04,0.05,0,0.05,0.03,-0.02,0.12,0.095,0.085) @(0.38,0.40,0.42,0.45,0.50,0.50,0.45,0.40,0.36,0.32) @(0.90,0.55,0.35,0.15,0.10,0.10,0.15,0.25,0.275,0.30) @(-0.20,-0.05,0.02,0.08,0.10,0.06,0.02,0.01,0.01,0.01) @(0.01,0.01,0.01,0.02,0.02,0.02,0.01,0.01,0.01,0.01) @(0.05,0.05,0.045,0.04,0.035,0.03,0.03,0.025,0.025,0.02) @(0.10,0.11,0.12,0.13,0.14,0.14,0.12,0.11,0.10,0.10) @(0,0,0,0,0.12,0,0,0,0,0) 0 0 0.06 6),
    (Outcome 'O5' 'Balance-sheet break' 0.10 @(2.2,1,0,0,0,0,0,0,0,0) @(8.5,5,0,0,0,0,0,0,0,0) @(0.04,0.04,0,0,0,0,0,0,0,0) @(0.65,0.70,0,0,0,0,0,0,0,0) @(-0.09,-0.30,0,0,0,0,0,0,0,0) @(0.40,0.45,0,0,0,0,0,0,0,0) @(0.40,0.10,0,0,0,0,0,0,0,0) @(0.05,0.10,0,0,0,0,0,0,0,0) @(0.02,0.02,0,0,0,0,0,0,0,0) @(0.05,0.04,0,0,0,0,0,0,0,0) @(0.12,0.18,0,0,0,0,0,0,0,0) @(0,0.50,0,0,0,0,0,0,0,0) 2 0 0 0)
)

function TaxExpense([decimal]$revenue,[decimal]$pretax,[ref]$nol) {
    if ($pretax -le 0) { return $revenue*[decimal]0.01 }
    $use = MinD $nol.Value ($pretax*[decimal]0.80)
    $nol.Value -= $use
    (($pretax-$use)*$federalRate)+($pretax*$stateRate)
}

function RunValuation($start,[bool]$terminalNolFix,[bool]$includeDefaultPeriodCash,[decimal]$rate,[bool]$correctOtherReinvestment,[bool]$forceZeroBorrowing=$false) {
    $answers=@()
    foreach($o in $outcomes) {
        $debt=$start.Debt; $ppe=$start.NetPPE; $nwc=$start.NWC; $otherAssets=$start.OtherNetAssets; $nol=$initialNOL
        $priorGW=[decimal]1.7; $priorRevenue=[decimal]0; $peakGW=$priorGW; $peakRevenue=[decimal]0
        $rows=@(); $pv=[decimal]0; $maxBalanceError=[decimal]0
        for($i=0;$i-lt10;$i++) {
            $p=$i+1; $avgGW=($priorGW+$o.GW[$i])/[decimal]2
            $infra=$avgGW*[decimal]1000*$o.Price[$i]
            $platform=if($o.Platform[$i]-eq0){[decimal]0}else{$infra*$o.Platform[$i]/([decimal]1-$o.Platform[$i])}
            $revenue=$infra+$platform; $ebit=$revenue*$o.EBIT[$i]; $da=$revenue*$o.DA[$i]
            $interest=$debt*$o.Interest[$i]; $pretax=$ebit-$interest
            $tax=TaxExpense $revenue $pretax ([ref]$nol); $ni=$pretax-$tax
            $capex=$revenue*$o.Capex[$i]; $wc=$revenue*$o.WC[$i]
            $otherRate=$o.Other[$i]
            if($correctOtherReinvestment -and $o.ID-in @('O1','O2','O3')){$otherRate=([decimal[]]@(0.08,0.06,0.04,0.02,0.01,0.005,0.005,0.005,0.005,0.005))[$i]}
            $otherInv=$revenue*$otherRate
            $netInv=$capex-$da+$wc+$otherInv
            $lenderShare=if($o.DefaultPeriod-gt0 -and $p-ge$o.DefaultPeriod){[decimal]0}else{$start.L}
            $nb=if($forceZeroBorrowing){[decimal]0}else{$lenderShare*$netInv}; if($debt+$nb-lt0){$nb=-$debt}
            $impair=$ppe*$o.Impairment[$i]
            $endPPE=$ppe+$capex-$da-$impair; if($endPPE-lt0){$endPPE=0}
            $endNWC=$nwc+$wc; $endOther=$otherAssets+$otherInv; $endIC=$endPPE+$endNWC+$endOther; $endDebt=$debt+$nb
            $ocf=$ni+$da-$capex-$wc-$otherInv+$nb
            $receipt=if($o.DefaultPeriod-gt0 -and (($includeDefaultPeriodCash -and $p-gt$o.DefaultPeriod) -or (-not $includeDefaultPeriodCash -and $p-ge$o.DefaultPeriod))){[decimal]0}else{$ocf}
            $pv += $receipt/(Discount $rate $p)
            if($o.GW[$i]-gt$peakGW){$peakGW=$o.GW[$i]}; if($revenue-gt$peakRevenue){$peakRevenue=$revenue}
            $activeDrop=if($peakGW-eq0){0}else{1-($o.GW[$i]/$peakGW)}; $revDrop=if($peakRevenue-eq0){0}else{1-($revenue/$peakRevenue)}
            $balanceError=AbsD($endIC-($endPPE+$endNWC+$endOther)); if($balanceError-gt$maxBalanceError){$maxBalanceError=$balanceError}
            $rows += [pscustomobject]@{P=$p;Revenue=$revenue;EBIT=$ebit;DA=$da;Interest=$interest;Tax=$tax;NI=$ni;Capex=$capex;WC=$wc;Other=$otherInv;NB=$nb;OCF=$ocf;Debt=$endDebt;PPE=$endPPE;NWC=$endNWC;OtherAssets=$endOther;IC=$endIC;NOL=$nol;ActiveDrop=$activeDrop;RevenueDrop=$revDrop}
            $priorGW=$o.GW[$i];$priorRevenue=$revenue;$debt=$endDebt;$ppe=$endPPE;$nwc=$endNWC;$otherAssets=$endOther
        }
        $terminal=$null;$terminalValue=[decimal]0;$preFadeTV=[decimal]0
        if($o.DefaultPeriod-eq0){
            $p10=$rows[9];$termRev=$p10.Revenue*(1+$o.g);$termEBIT=$termRev*$o.EBIT[9];$nopat=$termEBIT*(1-$federalRate-$stateRate)
            $terminalRonic=if($o.ID-eq'O1'){$rate}else{$o.RONIC}
            $reinvRate=if($o.g-eq0){[decimal]0}else{$o.g/$terminalRonic};$netInv=$nopat*$reinvRate
            $termDA=$termRev*$o.DA[9];$termWC=$termRev*$o.WC[9];$termOther=$termRev*$o.Other[9];$termCapex=$termDA+$netInv-$termWC-$termOther
            $termNB=if($forceZeroBorrowing){[decimal]0}else{$start.L*$netInv};$termInterest=$p10.Debt*$o.Interest[9];$termPretax=$termEBIT-$termInterest
            if($terminalNolFix){$termNOL=[decimal]$nol;$termTax=TaxExpense $termRev $termPretax ([ref]$termNOL)}else{$termTax=if($termPretax-gt0){$termPretax*($federalRate+$stateRate)}else{$termRev*0.01}}
            $termNI=$termPretax-$termTax;$termOCF=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNB
            $terminalValue=$termOCF/($rate-$o.g)
            $reinvestmentRate=if($nopat-eq0){[decimal]0}else{$netInv/$nopat}
            $impliedRonic=if($reinvestmentRate-eq0){[decimal]0}else{$o.g/$reinvestmentRate}
            $terminalIC=$p10.IC+$netInv
            $p10Nopat=$p10.EBIT*(1-$federalRate-$stateRate)
            $balanceSheetRonic=if($netInv-eq0){[decimal]0}else{($nopat-$p10Nopat)/$netInv}
            $matureRoic=if($terminalIC-eq0){[decimal]0}else{$nopat/$terminalIC}
            $pf=$o.PreFade-1;$pfEBIT=$termRev*$o.EBIT[$pf];$pfDA=$termRev*$o.DA[$pf];$pfCapex=$termRev*$o.Capex[$pf];$pfWC=$termRev*$o.WC[$pf];$pfOther=$termRev*$o.Other[$pf]
            $pfNetInv=$pfCapex-$pfDA+$pfWC+$pfOther;$pfNB=$start.L*$pfNetInv;$pfPretax=$pfEBIT-($p10.Debt*$o.Interest[$pf])
            if($terminalNolFix){$pfNOL=[decimal]$nol;$pfTax=TaxExpense $termRev $pfPretax ([ref]$pfNOL)}else{$pfTax=if($pfPretax-gt0){$pfPretax*($federalRate+$stateRate)}else{$termRev*0.01}}
            $pfNI=$pfPretax-$pfTax;$pfOCF=$pfNI+$pfDA-$pfCapex-$pfWC-$pfOther+$pfNB;$preFadeTV=$pfOCF/($rate-$o.g)
            $terminal=[pscustomobject]@{Revenue=$termRev;NOPAT=$nopat;DA=$termDA;Capex=$termCapex;WC=$termWC;Other=$termOther;NetInvestment=$netInv;ReinvestmentRate=$reinvestmentRate;ImpliedRONIC=$impliedRonic;BalanceSheetRONIC=$balanceSheetRonic;MatureROIC=$matureRoic;NetBorrowing=$termNB;OCF=$termOCF;TV=$terminalValue;Tax=$termTax;RemainingNOL=$nol;PreFadeTV=$preFadeTV}
        }
        $pvTV=if($o.DefaultPeriod-eq0){$terminalValue/(Discount $rate 10)}else{0}
        $unfloored=$pv+$pvTV+$start.ExcessAssets;$perShare=if($unfloored-gt0){$unfloored/$shares}else{0}
        $prefadeUnfloored=if($o.DefaultPeriod-eq0){$pv+($preFadeTV/(Discount $rate 10))+$start.ExcessAssets}else{$unfloored}
        $prefadePerShare=if($prefadeUnfloored-gt0){$prefadeUnfloored/$shares}else{0}
        $answers += [pscustomobject]@{ID=$o.ID;Name=$o.Name;Rows=$rows;Terminal=$terminal;PVExplicit=$pv;PVTerminal=$pvTV;Unfloored=$unfloored;PerShare=$perShare;PreFadePerShare=$prefadePerShare;MaxBalanceError=$maxBalanceError}
    }
    $answers
}

$audit=RunValuation $juneStart $false $false $modelR $false
$q3Only=RunValuation $septStart $false $false $modelR $false
$rateOnly=RunValuation $septStart $false $false $correctedR $false
$formulaCorrected=RunValuation $septStart $true $true $correctedR $false
$corrected=RunValuation $septStart $true $true $correctedR $true
$correctedZeroBorrowing=RunValuation $septStart $true $true $correctedR $true $true

$modelValues=@{O1=[decimal]208.2138838590774896;O2=[decimal]49.9897725912857022;O3=0;O4=0;O5=0}
$originalProb=@{O1=[decimal]0.14;O2=[decimal]0.29;O3=[decimal]0.33;O4=[decimal]0.14;O5=[decimal]0.10}
$revisedProb=@{O1=[decimal]0.14;O2=[decimal]0.27;O3=[decimal]0.34;O4=[decimal]0.14;O5=[decimal]0.11}

Write-Output "Decimal smoke test: $smoke PASS"
Write-Output ("model r={0:P2}; corrected r={1:P2}; corrected excess={2:N1}; debt={3:N1}; IC={4:N1}; L={5:P6}" -f $modelR,$correctedR,$septStart.ExcessAssets,$septStart.Debt,$septStart.InvestedCapital,$septStart.L)
Write-Output ("TTM revenue={0:N1}; common NI={1:N1}; DA={2:N1}; cash capex={3:N1}; WC investment={4:N1}; SBC={5:N1}; net borrowing={6:N1}; OCF before borrowing/other={7:N1}; after borrowing before other={8:N1}" -f $ttm.Revenue,$ttm.NetIncomeCommon,$ttm.DA,$ttm.CashCapex,$ttm.WCInvestment,$ttm.SBC,$ttm.NetBorrowing,$ttm.OwnerCashBeforeBorrowingAndOther,$ttm.OwnerCashAfterBorrowingBeforeOther)
Write-Output 'ID | modeled | independent audit | Q3-start only | rate corrected | formula corrected | fully corrected | Q3 effect | rate effect | formula effect | reinvestment effect | prefade corrected | max balance error'
foreach($x in $corrected){
    $a=$audit|Where-Object ID -eq $x.ID;$q=$q3Only|Where-Object ID -eq $x.ID;$rr=$rateOnly|Where-Object ID -eq $x.ID;$fc=$formulaCorrected|Where-Object ID -eq $x.ID
    if((AbsD($a.PerShare-$modelValues[$x.ID]))-gt[decimal]0.0000001){throw "Independent audit failed for $($x.ID)"}
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6} | {9:N6} | {10:N6} | {11:N6} | {12:N9}" -f $x.ID,$modelValues[$x.ID],$a.PerShare,$q.PerShare,$rr.PerShare,$fc.PerShare,$x.PerShare,($q.PerShare-$a.PerShare),($rr.PerShare-$q.PerShare),($fc.PerShare-$rr.PerShare),($x.PerShare-$fc.PerShare),$x.PreFadePerShare,$x.MaxBalanceError)
}
$weightedOriginal=[decimal]0;$weightedCorrectedOldProb=[decimal]0;$weightedCorrectedNewProb=[decimal]0
foreach($x in $corrected){$weightedOriginal+=$originalProb[$x.ID]*$modelValues[$x.ID];$weightedCorrectedOldProb+=$originalProb[$x.ID]*$x.PerShare;$weightedCorrectedNewProb+=$revisedProb[$x.ID]*$x.PerShare}
Write-Output ("Weighted: modeled={0:N6}; corrected old probabilities={1:N6}; corrected revised probabilities={2:N6}" -f $weightedOriginal,$weightedCorrectedOldProb,$weightedCorrectedNewProb)
Write-Output 'Corrected value with forecast net borrowing set to zero:'
foreach($x in $correctedZeroBorrowing){Write-Output ("{0}: reported={1:N6}; unfloored={2:N1}" -f $x.ID,$x.PerShare,$x.Unfloored)}
Write-Output 'Corrected terminal audit:'
foreach($x in $corrected|Where-Object {$null-ne$_.Terminal}){Write-Output ("{0}: terminal revenue={1:N1}; NOPAT={2:N1}; net investment={3:N1}; reinvestment rate={4:P3}; implied RONIC={5:P3}; BS RONIC={6:P3}; mature ROIC={7:P3}; tax={8:N1}; OCF={9:N1}; TV={10:N1}; remaining NOL entering terminal={11:N1}" -f $x.ID,$x.Terminal.Revenue,$x.Terminal.NOPAT,$x.Terminal.NetInvestment,$x.Terminal.ReinvestmentRate,$x.Terminal.ImpliedRONIC,$x.Terminal.BalanceSheetRONIC,$x.Terminal.MatureROIC,$x.Terminal.Tax,$x.Terminal.OCF,$x.Terminal.TV,$x.Terminal.RemainingNOL)}
Write-Output 'Corrected P8-P10 partition cash tests:'
foreach($x in $corrected){
    $cum=[decimal]0
    foreach($row in $x.Rows|Where-Object {$_.P-ge8}){$cum+=$row.NB;$margin=if($row.Revenue-eq0){[decimal]0}else{$row.OCF/$row.Revenue};Write-Output ("{0} P{1}: OCF margin={2:P3}; NB={3:N1}" -f $x.ID,$row.P,$margin,$row.NB)}
    Write-Output ("{0} cumulative NB P8-P10={1:N1}" -f $x.ID,$cum)
}

$corrected | ForEach-Object {[pscustomobject]@{ID=$_.ID;Modeled=$modelValues[$_.ID];IndependentAudit=($audit|Where-Object ID -eq $_.ID).PerShare;Q3StartOnly=($q3Only|Where-Object ID -eq $_.ID).PerShare;RateCorrected=($rateOnly|Where-Object ID -eq $_.ID).PerShare;FormulaCorrected=($formulaCorrected|Where-Object ID -eq $_.ID).PerShare;Corrected=$_.PerShare;ZeroBorrowing=($correctedZeroBorrowing|Where-Object ID -eq $_.ID).PerShare;Unfloored=$_.Unfloored;PreFade=$_.PreFadePerShare}} | Export-Csv -LiteralPath '.\04-refute-valuations.csv' -NoTypeInformation
