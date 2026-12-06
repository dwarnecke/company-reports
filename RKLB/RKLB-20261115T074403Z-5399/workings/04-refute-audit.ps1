$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent refute-stage reconstruction of the Rocket Lab DCF.
# USD millions except shares and per-share amounts. Valuation date 2026-11-15.
# Inputs are restated here rather than importing the model-stage script.

$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }

function DecArray([double[]]$Values) { @($Values | ForEach-Object { [decimal]$_ }) }

# Rate and valuation constants.
$treasury = [decimal]0.0515
$erp = [decimal]0.0441
$r = $treasury + $erp
$g = [decimal]0.025
$shares = [decimal]691.848784
$mergerShares = [decimal]41.259372
$existingOwnerShare = $shares / ($shares + $mergerShares)
$maxExchangeRatio = [decimal]0.4
$mergerSharesBound = [decimal]106.158479 * $maxExchangeRatio
$existingOwnerShareBound = $shares / ($shares + $mergerSharesBound)

# Independently re-entered Rocket Lab TTM filing inputs: FY25 + 9M26 - 9M25.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY25=[decimal]601.799; YTD26=[decimal]702.248; YTD25=[decimal]422.147},
    [pscustomobject]@{Line='Net income'; FY25=[decimal]-198.209; YTD26=[decimal]-173.957; YTD25=[decimal]-145.287},
    [pscustomobject]@{Line='D&A'; FY25=[decimal]43.935; YTD26=[decimal]57.651; YTD25=[decimal]29.191},
    [pscustomobject]@{Line='Capex'; FY25=[decimal]156.285; YTD26=[decimal]84.185; YTD25=[decimal]106.631},
    [pscustomobject]@{Line='Working-capital investment'; FY25=[decimal]63.327; YTD26=[decimal]60.638; YTD25=[decimal]15.947},
    [pscustomobject]@{Line='SBC'; FY25=[decimal]71.099; YTD26=[decimal]66.001; YTD25=[decimal]52.894}
)

Write-Output 'TTM RECOMPUTATION'
foreach ($x in $ttmInputs) {
    $ttm = $x.FY25 + $x.YTD26 - $x.YTD25
    '{0,-27} {1,9:N3} + {2,9:N3} - {3,9:N3} = {4,9:N3}' -f $x.Line,$x.FY25,$x.YTD26,$x.YTD25,$ttm
}
$ttmNI=[decimal]-226.879; $ttmDA=[decimal]72.395; $ttmCapex=[decimal]133.839
$ttmWC=[decimal]108.018; $ttmNetBorrow=[decimal]-73.120; $ttmAcquisitions=[decimal]44.271
$ttmOwnerBeforeOther=$ttmNI+$ttmDA-$ttmCapex-$ttmWC+$ttmNetBorrow
$ttmOwnerAfterOther=$ttmOwnerBeforeOther-$ttmAcquisitions
Write-Output ('TTM owner cash before acquisitions={0:N3}; after acquisitions={1:N3}' -f $ttmOwnerBeforeOther,$ttmOwnerAfterOther)

# Balance-sheet and transaction inputs.
$openingICStandalone = [decimal]1105.677
$debtStandalone = [decimal]17.379
$openingICDeal = [decimal]9495.280
$debtDealModeled = [decimal]2126.879
$baseL = $debtStandalone / $openingICStandalone
$dealLModeled = $debtDealModeled / $openingICDeal
$excessStandalone = [decimal]3941.849
$excessDealModeled = [decimal]941.849

# Corrected central closing-cash reconstruction. The S-4/A's closing cash table
# is updated for the later debt amendment, latest shares, and scheduled Aireon
# amortization through the model's 2027-06-30 central close.
$iridiumSharesSep = [decimal]106.158479
$cashPerShare = [decimal]27
$cashConsideration = $iridiumSharesSep * $cashPerShare
$aireonTermOriginal = [decimal]175
$aireonSepPayment = $aireonTermOriginal * [decimal]0.01875
$aireonTermSep = $aireonTermOriginal - $aireonSepPayment
$aireonThreePaymentsToClose = $aireonTermOriginal * [decimal]0.03125 * [decimal]3
$aireonTermAtClose = $aireonTermSep - $aireonThreePaymentsToClose
$aireonSellerLoan = [decimal]183.4
$equityIssuanceCost = [decimal]18
$closingTransactionCost = [decimal]229.236
$cashNeedCorrected = $cashConsideration + $aireonTermAtClose + $aireonSellerLoan + $equityIssuanceCost + $closingTransactionCost
$excessDealCorrected = $excessStandalone - $cashNeedCorrected

# Both Aireon loans leave opening debt. Pre-closing amortization is paid by
# Iridium and is not Rocket Lab debt; subtracting the 2026-09-30 balances from
# the model's 2026-09-30 combined debt gives retained post-close debt.
$debtDealCorrected = $debtDealModeled - $aireonTermSep - $aireonSellerLoan
$dealLCorrected = $debtDealCorrected / $openingICDeal
$retainedIridiumDebt = $debtDealCorrected - $debtStandalone

Write-Output "`nCONSTANT AND TRANSACTION CHECKS"
Write-Output ('r={0:P6} = Treasury {1:P6} + ERP {2:P6}; probability tolerance=1e-9' -f $r,$treasury,$erp)
Write-Output ('Modeled deal cash need={0:N3}; reconstructed={1:N6}; difference={2:N6}' -f ([decimal]3000),$cashNeedCorrected,($cashNeedCorrected-[decimal]3000))
Write-Output ('Cash consideration={0:N6}; Aireon term at close={1:N6}; seller loan={2:N3}; issuance={3:N3}; closing costs={4:N3}' -f $cashConsideration,$aireonTermAtClose,$aireonSellerLoan,$equityIssuanceCost,$closingTransactionCost)
Write-Output ('Deal excess modeled={0:N6}; corrected={1:N6}; debt modeled={2:N6}; corrected={3:N6}; L modeled={4:P6}; corrected={5:P6}' -f $excessDealModeled,$excessDealCorrected,$debtDealModeled,$debtDealCorrected,$dealLModeled,$dealLCorrected)
Write-Output ('Merger shares modeled={0:N6}; contractual maximum={1:N6}; owner share modeled={2:P6}; bound={3:P6}' -f $mergerShares,$mergerSharesBound,$existingOwnerShare,$existingOwnerShareBound)

# Common launch prices; outcome-level counts and segment revenue are the stated
# model drivers, not rounded total revenue copied from its output.
$ehPrice = DecArray @(10.8333333333,11,11.1,11.2,11.25,11.3,11.35,11.4,11.45,11.5)
$ehPriceRetrench = DecArray @(10.8333333333,10.8,10.7,10.6,10.5,10.5,10.5,10.5,10.5,10.5)
$nPrice = DecArray @(0,70,70,70,70,70,71,71,72,72)
$taxDeal = DecArray @(0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324,0.2324)
$taxStand = DecArray @(0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25)
$minTaxDeal = DecArray @(15,15,15,15,15,15,15,15,15,15)
$minTaxStand = DecArray @(5,5,5,5,5,5,5,5,5,5)
$ratesDeal = DecArray @(0.0725,0.07,0.068,0.065,0.0625,0.0625,0.0625,0.0625,0.0625,0.0625)
$ratesDistress = DecArray @(0.08,0.085,0.09,0.095,0.095,0.09,0.085,0.08,0.075,0.07)
$ratesRestructure = DecArray @(0.09,0.11,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14)
$ratesStand = DecArray @(0.05,0.0525,0.055,0.0575,0.06,0.06,0.06,0.06,0.06,0.06)

function New-Case {
    param([string]$ID,[string]$Name,[decimal]$P,[bool]$Deal,[int]$Stop,
        [decimal[]]$EH,[decimal[]]$NP,[decimal[]]$Space,[decimal[]]$Network,
        [decimal[]]$Margin,[decimal[]]$DA,[decimal[]]$Capex,[decimal[]]$WC,[decimal[]]$Tax,
        [decimal[]]$MinTax,[decimal[]]$DebtRate,[decimal[]]$L,[decimal[]]$EHPrice)
    [pscustomobject]@{ID=$ID;Name=$Name;P=$P;Deal=$Deal;Stop=$Stop;EH=$EH;NP=$NP;Space=$Space;Network=$Network;Margin=$Margin;DA=$DA;Capex=$Capex;WC=$WC;Tax=$Tax;MinTax=$MinTax;DebtRate=$DebtRate;L=$L;EHPrice=$EHPrice}
}

$modeledDealLPath = @(1..10 | ForEach-Object { $dealLModeled })
$modeledBaseLPath = @(1..10 | ForEach-Object { $baseL })
$i5LPath = @($baseL,[decimal]0.12,[decimal]0.10,[decimal]0.05,$baseL,$baseL,$baseL,$baseL,$baseL,$baseL)
$cases=@()
$cases += New-Case 'I1' 'Integrated Network' ([decimal]0.32) $true 0 (DecArray @(24,25,26,27,28,29,30,31,32,33)) (DecArray @(0,1,3,5,7,9,10,11,12,12)) (DecArray @(940,1100,1270,1430,1580,1720,1830,1920,1980,2020)) (DecArray @(390,1070,1135,1205,1275,1355,1430,1500,1594,1634)) (DecArray @(-0.08,-0.02,0.04,0.09,0.14,0.17,0.19,0.205,0.21,0.21)) (DecArray @(113,400,410,420,430,440,450,460,455,450)) (DecArray @(260,450,550,650,1000,900,800,750,700,650)) (DecArray @(90,80,60,50,50,40,30,20,15,10)) $taxDeal $minTaxDeal $ratesDeal $modeledDealLPath $ehPrice
$cases += New-Case 'I2' 'Network Anchor' ([decimal]0.28) $true 0 (DecArray @(24,25,26,27,28,29,29,30,30,30)) (DecArray @(0,0,1,1,0,0,0,0,0,0)) (DecArray @(940,1030,1100,1160,1210,1250,1280,1310,1330,1350)) (DecArray @(390,1070,1135,1205,1275,1355,1430,1500,1594,1634)) (DecArray @(-0.07,0.01,0.06,0.10,0.13,0.15,0.16,0.17,0.17,0.17)) (DecArray @(113,390,395,400,405,410,415,420,420,420)) (DecArray @(240,400,420,450,900,800,700,620,570,540)) (DecArray @(80,60,40,30,25,20,15,10,8,5)) $taxDeal $minTaxDeal $ratesDeal $modeledDealLPath $ehPrice
$cases += New-Case 'I3' 'Merger Overreach' ([decimal]0.15) $true 0 (DecArray @(24,24,24,23,23,22,22,21,21,20)) (DecArray @(0,0,1,1,0,0,0,0,0,0)) (DecArray @(900,940,950,950,950,960,970,980,990,1000)) (DecArray @(390,1000,1050,1100,1150,1200,1250,1300,1350,1400)) (DecArray @(-0.12,-0.08,-0.03,0.02,0.05,0.07,0.09,0.10,0.105,0.11)) (DecArray @(115,390,400,410,420,430,440,450,440,430)) (DecArray @(280,450,500,550,950,850,750,650,580,540)) (DecArray @(100,80,50,30,20,10,5,5,5,5)) $taxDeal $minTaxDeal $ratesDistress $modeledDealLPath $ehPrice
$cases += New-Case 'I4' 'Capital Restructuring' ([decimal]0.03) $true 3 (DecArray @(22,20,18,0,0,0,0,0,0,0)) (DecArray @(0,0,0,0,0,0,0,0,0,0)) (DecArray @(860,1030,1050,0,0,0,0,0,0,0)) (DecArray @(390,950,850,0,0,0,0,0,0,0)) (DecArray @(-0.15,-0.20,-0.25,0,0,0,0,0,0,0)) (DecArray @(120,400,420,0,0,0,0,0,0,0)) (DecArray @(350,900,1000,0,0,0,0,0,0,0)) (DecArray @(150,120,50,0,0,0,0,0,0,0)) $taxDeal $minTaxDeal $ratesRestructure $modeledDealLPath $ehPrice
$cases += New-Case 'I5' 'Launch Prime' ([decimal]0.12) $false 0 (DecArray @(24,25,26,27,28,29,30,31,32,33)) (DecArray @(0,1,3,5,7,9,10,11,12,12)) (DecArray @(940,1030,1160,1300,1440,1570,1670,1750,1810,1850)) (DecArray @(0,0,0,0,0,0,0,0,0,0)) (DecArray @(-0.12,-0.05,0.02,0.08,0.13,0.16,0.18,0.185,0.18,0.18)) (DecArray @(90,110,130,150,160,170,175,180,180,180)) (DecArray @(300,530,660,690,610,430,345,310,285,280)) (DecArray @(90,80,70,60,50,40,30,20,15,10)) $taxStand $minTaxStand $ratesStand $i5LPath $ehPrice
$cases += New-Case 'I6' 'Standalone Platform' ([decimal]0.08) $false 0 (DecArray @(24,24,25,25,26,26,27,27,28,28)) (DecArray @(0,0,0,0,0,0,0,0,0,0)) (DecArray @(940,1010,1080,1160,1240,1320,1390,1450,1500,1550)) (DecArray @(0,0,0,0,0,0,0,0,0,0)) (DecArray @(-0.10,-0.04,0.02,0.07,0.11,0.14,0.15,0.15,0.15,0.15)) (DecArray @(90,95,100,105,110,110,105,108,110,120)) (DecArray @(220,220,210,205,210,195,175,170,173,175)) (DecArray @(70,55,40,30,20,15,10,8,5,4)) $taxStand $minTaxStand $ratesStand $modeledBaseLPath $ehPrice
$cases += New-Case 'I7' 'Standalone Retrenchment' ([decimal]0.02) $false 0 (DecArray @(22,21,20,19,18,18,18,18,18,18)) (DecArray @(0,0,0,0,0,0,0,0,0,0)) (DecArray @(860,820,780,760,750,755,765,775,790,800)) (DecArray @(0,0,0,0,0,0,0,0,0,0)) (DecArray @(-0.18,-0.15,-0.12,-0.09,-0.06,-0.02,0.01,0.025,0.035,0.04)) (DecArray @(85,85,82,80,78,76,75,76,78,80)) (DecArray @(180,150,130,115,105,100,100,102,105,108)) (DecArray @(50,20,-10,-10,-5,-5,-3,-2,-1,2)) $taxStand $minTaxStand $ratesStand $modeledBaseLPath $ehPriceRetrench

function Run-Audit {
    param([object]$Case,[bool]$FixDA=$false,[bool]$FixDeal=$false,[bool]$FixInterest=$false,[bool]$FixTerminal=$false,[bool]$FixDilution=$false,[bool]$PreFade=$false)
    $deal=$Case.Deal
    $openingDebt=if($deal -and $FixDeal){$debtDealCorrected}elseif($deal){$debtDealModeled}else{$debtStandalone}
    $excess=if($deal -and $FixDeal){$excessDealCorrected}elseif($deal){$excessDealModeled}else{$excessStandalone}
    $lPath=@($Case.L)
    if($deal -and $FixDeal){$lPath=@(1..10 | ForEach-Object {$dealLCorrected})}
    $debt=$openingDebt; $discount=[decimal]1; $pv=[decimal]0; $rows=@()
    $rev4=$Case.EH[3]*$Case.EHPrice[3]+$Case.NP[3]*$nPrice[3]+$Case.Space[3]+$Case.Network[3]
    $rev5=$Case.EH[4]*$Case.EHPrice[4]+$Case.NP[4]*$nPrice[4]+$Case.Space[4]+$Case.Network[4]
    $preGrowth=if($rev4 -ne 0){$rev5/$rev4-[decimal]1}else{[decimal]0}
    for($i=0;$i -lt 10;$i++){
        if($Case.Stop -gt 0 -and ($i+1) -gt $Case.Stop){
            $discount=$discount*([decimal]1+$r)
            $rows += [pscustomobject]@{Revenue=[decimal]0;Margin=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;NetInvestment=[decimal]0;L=$lPath[$i];NetBorrowing=[decimal]0;ClosingDebt=$debt;OwnerCash=[decimal]0;DF=$discount}
            continue
        }
        $rev=$Case.EH[$i]*$Case.EHPrice[$i]+$Case.NP[$i]*$nPrice[$i]+$Case.Space[$i]+$Case.Network[$i]
        $margin=$Case.Margin[$i]; $da=$Case.DA[$i]; $capex=$Case.Capex[$i]; $wc=$Case.WC[$i]
        if($PreFade -and $i -ge 5 -and $Case.Stop -eq 0){
            $rev=$rows[$i-1].Revenue*([decimal]1+$preGrowth)
            $margin=$Case.Margin[4]
            $da=$rev*$Case.DA[4]/$rev5
            $capex=$rev*$Case.Capex[4]/$rev5
            if($rev5 -ne $rev4){$wc=($rev-$rows[$i-1].Revenue)*$Case.WC[4]/($rev5-$rev4)}
        }
        if($deal -and $FixDA -and $i -eq 0){
            # Model's standalone period-1 D&A plus 4.5/12 of Iridium Q3 annualized D&A.
            $da=[decimal]90 + [decimal]62.094*[decimal]4*[decimal]0.375
        }
        $ebit=$rev*$margin
        $interest=$debt*$Case.DebtRate[$i]
        if($deal -and $i -eq 0){
            if($FixInterest){
                $dealDebtOnly=$openingDebt-$debtStandalone
                $interest=$debtStandalone*$Case.DebtRate[$i]+$dealDebtOnly*$Case.DebtRate[$i]*[decimal]0.375
            }else{
                $interest=$openingDebt*$Case.DebtRate[$i]*[decimal]0.375
            }
        }
        $pretax=$ebit-$interest
        $tax=$Case.MinTax[$i]
        if($pretax -gt 0){$calc=$pretax*$Case.Tax[$i];if($calc -gt $tax){$tax=$calc}}
        $ni=$pretax-$tax
        $netInv=$capex-$da+$wc
        $netBorrow=$lPath[$i]*$netInv
        $owner=$ni+$da-$capex-$wc+$netBorrow
        $debt=$debt+$netBorrow
        $discount=$discount*([decimal]1+$r)
        $pv=$pv+$owner/$discount
        $rows += [pscustomobject]@{Revenue=$rev;Margin=$margin;DA=$da;Capex=$capex;WC=$wc;NetInvestment=$netInv;L=$lPath[$i];NetBorrowing=$netBorrow;ClosingDebt=$debt;OwnerCash=$owner;DF=$discount}
    }
    $tv=[decimal]0; $terminalOwner=[decimal]0
    if($Case.Stop -eq 0 -and $rows[9].OwnerCash -gt 0){
        if($FixTerminal){
            $rev11=$rows[9].Revenue*([decimal]1+$g)
            $ebit11=$rev11*$rows[9].Margin
            $da11=$rows[9].DA*([decimal]1+$g)
            $capex11=$rows[9].Capex*([decimal]1+$g)
            $wc11=$rows[9].WC*([decimal]1+$g)
            $netInv11=$capex11-$da11+$wc11
            $nb11=$rows[9].L*$netInv11
            $interest11=$rows[9].ClosingDebt*$Case.DebtRate[9]
            $pretax11=$ebit11-$interest11
            $tax11=$Case.MinTax[9]
            if($pretax11 -gt 0){$calc11=$pretax11*$Case.Tax[9];if($calc11 -gt $tax11){$tax11=$calc11}}
            $terminalOwner=$pretax11-$tax11+$da11-$capex11-$wc11+$nb11
        }else{
            $terminalOwner=$rows[9].OwnerCash*([decimal]1+$g)
        }
        if($terminalOwner -gt 0){$tv=$terminalOwner/($r-$g)}
    }
    $ownerValue=$pv+$tv/$rows[9].DF+$excess
    if($deal){
        $ownerShare=$existingOwnerShare
        if($FixDilution){$ownerShare=$existingOwnerShareBound}
        $ownerValue=$ownerValue*$ownerShare
    }
    $unfloored=$ownerValue/$shares
    $value=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    [pscustomobject]@{Value=$value;Unfloored=$unfloored;PVFlows=$pv;TV=$tv;PVTV=$tv/$rows[9].DF;TerminalOwner=$terminalOwner;Rows=$rows}
}

$prob=[decimal]0
$weighted=@{Original=[decimal]0;DA=[decimal]0;Deal=[decimal]0;Interest=[decimal]0;Terminal=[decimal]0;Final=[decimal]0}
Write-Output "`nOUTCOME RECOMPUTATION AND SEQUENTIAL CORRECTIONS"
Write-Output 'ID Original FixDA FixDeal FixInterest FixTerminal FixDilution/Final R1eff R2eff R3eff R4eff R5eff'
foreach($c in $cases){
    $a=Run-Audit $c
    $b=Run-Audit $c -FixDA $true
    $d=Run-Audit $c -FixDA $true -FixDeal $true
    $e=Run-Audit $c -FixDA $true -FixDeal $true -FixInterest $true
    $f=Run-Audit $c -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $true
    $h=Run-Audit $c -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $true -FixDilution $true
    $prob += $c.P
    $weighted.Original += $c.P*$a.Value; $weighted.DA += $c.P*$b.Value
    $weighted.Deal += $c.P*$d.Value; $weighted.Interest += $c.P*$e.Value; $weighted.Terminal += $c.P*$f.Value; $weighted.Final += $c.P*$h.Value
    '{0} {1,9:N6} {2,9:N6} {3,9:N6} {4,11:N6} {5,11:N6} {6,17:N6} {7,9:N6} {8,9:N6} {9,9:N6} {10,9:N6} {11,9:N6}' -f $c.ID,$a.Value,$b.Value,$d.Value,$e.Value,$f.Value,$h.Value,($b.Value-$a.Value),($d.Value-$b.Value),($e.Value-$d.Value),($f.Value-$e.Value),($h.Value-$f.Value)
}
if([math]::Abs([double]($prob-[decimal]1)) -gt 1e-9){throw "Probability sum failed: $prob"}
Write-Output ('Probability sum={0:N12}' -f $prob)
Write-Output ('Weighted original={0:N6}; FixDA={1:N6}; FixDeal={2:N6}; FixInterest={3:N6}; FixTerminal={4:N6}; Final={5:N6}' -f $weighted.Original,$weighted.DA,$weighted.Deal,$weighted.Interest,$weighted.Terminal,$weighted.Final)
Write-Output ('Weighted effects: D&A={0:N6}; deal={1:N6}; interest={2:N6}; terminal={3:N6}; dilution={4:N6}; total={5:N6}' -f ($weighted.DA-$weighted.Original),($weighted.Deal-$weighted.DA),($weighted.Interest-$weighted.Deal),($weighted.Terminal-$weighted.Interest),($weighted.Final-$weighted.Terminal),($weighted.Final-$weighted.Original))

Write-Output "`nUNFLOORED SEQUENTIAL EFFECTS"
Write-Output 'ID D&A Deal Interest Terminal Dilution Total'
foreach($c in $cases){
    $a=Run-Audit $c; $b=Run-Audit $c -FixDA $true
    $d=Run-Audit $c -FixDA $true -FixDeal $true
    $e=Run-Audit $c -FixDA $true -FixDeal $true -FixInterest $true
    $f=Run-Audit $c -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $true
    $h=Run-Audit $c -FixDA $true -FixDeal $true -FixInterest $true -FixTerminal $true -FixDilution $true
    '{0} {1,10:N6} {2,10:N6} {3,10:N6} {4,10:N6} {5,10:N6} {6,10:N6}' -f $c.ID,($b.Unfloored-$a.Unfloored),($d.Unfloored-$b.Unfloored),($e.Unfloored-$d.Unfloored),($f.Unfloored-$e.Unfloored),($h.Unfloored-$f.Unfloored),($h.Unfloored-$a.Unfloored)
}

Write-Output "`nPRE-FADE SENSITIVITY RECOMPUTATION (original model inputs)"
foreach($c in $cases){
    if($c.Stop -gt 0){Write-Output ("{0} NA (restructuring mechanism)" -f $c.ID)}
    else{$pf=Run-Audit $c -PreFade $true;Write-Output ('{0} {1:N6}' -f $c.ID,$pf.Value)}
}
