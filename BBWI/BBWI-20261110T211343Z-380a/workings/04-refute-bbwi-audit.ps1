# BBWI refute-stage independent arithmetic audit.
# Monetary amounts are USD millions except per-share amounts. Rates are decimals.
# Scenario driver arrays are loaded from the model-stage script, but every baseline,
# cash-flow, balance-sheet, discounting and terminal calculation below is independent.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function F([decimal]$x, [int]$n = 3) { $x.ToString("N$n") }

$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

# Load only the previously stated scenario-driver arrays and then independently
# recompute all model outputs. Suppress the model script's own output.
$null = . "$PSScriptRoot\03-model-bbwi-dcf.ps1"

# Primary-source baseline inputs, restated independently.
$fy = [ordered]@{
    Revenue=D '7291'; NetIncome=D '649'; DA=D '254'; Capex=D '237'; SBC=D '31'
    AR=D '25'; Inventory=D '37'; APAccrued=D '111'; OtherAL=D '-3'; NetBorrowing=D '0'
}
$cy = [ordered]@{
    Revenue=D '2892'; NetIncome=D '301'; DA=D '120'; Capex=D '98'; SBC=D '10'
    AR=D '26'; Inventory=D '-185'; APAccrued=D '191'; OtherAL=D '-37'; NetBorrowing=D '-289'
}
$py = [ordered]@{
    Revenue=D '2974'; NetIncome=D '169'; DA=D '128'; Capex=D '93'; SBC=D '18'
    AR=D '75'; Inventory=D '-241'; APAccrued=D '157'; OtherAL=D '-22'; NetBorrowing=D '0'
}
function WcInvestment($p) { -( $p.AR + $p.Inventory + $p.APAccrued + $p.OtherAL ) }
$ttmRevenue=$fy.Revenue+$cy.Revenue-$py.Revenue
$ttmNi=$fy.NetIncome+$cy.NetIncome-$py.NetIncome
$ttmDa=$fy.DA+$cy.DA-$py.DA
$ttmCapex=$fy.Capex+$cy.Capex-$py.Capex
$ttmSbc=$fy.SBC+$cy.SBC-$py.SBC
$ttmWc=(WcInvestment $fy)+(WcInvestment $cy)-(WcInvestment $py)
$ttmNetBorrow=$fy.NetBorrowing+$cy.NetBorrowing-$py.NetBorrowing
$ttmOwnerCash=$ttmNi+$ttmDa-$ttmCapex-$ttmWc+$ttmNetBorrow

# Rate, shares, assets, and opening operating balance sheet.
$audTreasury=D '0.0488'; $audErp=D '0.0441'; $audR=$audTreasury+$audErp
$audShares=D '202.645'; $audExcessAssets=D '225.671'; $audTax=D '0.268'
$audOpeningDebt=D '3366'; $audCash=D '350'; $audOpeningNwc=D '-57'; $audOpeningPpe=D '1106'; $audOtherNetOperating=D '602'
$audOpeningInvestedCapital=$audCash+$audOpeningNwc+$audOpeningPpe+$audOtherNetOperating
$audGrossOperatingAssets=D '4597'
$modelL=$audOpeningDebt/$audGrossOperatingAssets
$correctL=$audOpeningDebt/$audOpeningInvestedCapital
$audStore=D '5469'; $audDirect=D '1399'; $audOther=D '341'; $audBaseRevenue=$audStore+$audDirect+$audOther

function DiscountFactors([decimal]$rate,[int]$years) {
    $answer=@(); $factor=D '1'
    1..$years | ForEach-Object { $factor=$factor*((D '1')+$rate); $answer+=(D '1')/$factor }
    return ,$answer
}

function Audit-Outcome($o,[decimal]$financingShare) {
    $rows=@(); $store=$audStore; $direct=$audDirect; $other=$audOther
    $debt=$audOpeningDebt; $ppe=$audOpeningPpe; $previousNwc=$audOpeningNwc
    $dfs=DiscountFactors $audR 10; $pv=D '0'; $maxBridgeError=D '0'; $maxBalanceError=D '0'
    for($i=0;$i -lt 10;$i++) {
        $store=$store*((D '1')+$o.StoreGrowth[$i])
        $direct=$direct*((D '1')+$o.DirectGrowth[$i])
        $other=$other*((D '1')+$o.OtherGrowth[$i])
        $revenue=$store+$direct+$other
        $opIncome=$revenue*$o.OperatingMargin[$i]
        $interest=$debt*$o.InterestRate[$i]
        $pretax=$opIncome-$interest
        $tax=if($pretax -gt 0){$pretax*$audTax}else{D '0'}
        $ni=$pretax-$tax
        $da=$revenue*$o.DaRatio[$i]
        $capex=$revenue*$o.CapexRatio[$i]
        $nwc=$revenue*$o.NwcRatio[$i]-$o.SupplierFinance[$i]
        $wcInv=$nwc-$previousNwc
        $netInvestment=$capex-$da+$wcInv
        $netBorrow=$financingShare*$netInvestment
        $ownerCash=$ni+$da-$capex-$wcInv+$netBorrow
        $nextDebt=$debt+$netBorrow
        $nextPpe=$ppe+$capex-$da
        $ic=$audCash+$nwc+$nextPpe+$audOtherNetOperating
        $ownerCapital=$ic-$nextDebt
        $bridgeCheck=$ownerCash-($ni+$da-$capex-$wcInv+$netBorrow)
        $balanceCheck=$ic-($nextDebt+$ownerCapital)
        $bridgeAbs=if($bridgeCheck -lt 0){-$bridgeCheck}else{$bridgeCheck}
        $balanceAbs=if($balanceCheck -lt 0){-$balanceCheck}else{$balanceCheck}
        if($bridgeAbs -gt $maxBridgeError){$maxBridgeError=$bridgeAbs}
        if($balanceAbs -gt $maxBalanceError){$maxBalanceError=$balanceAbs}
        $pv+=$ownerCash*$dfs[$i]
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;OpIncome=$opIncome;Interest=$interest;Pretax=$pretax;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;Nwc=$nwc;WcInv=$wcInv;NetInvestment=$netInvestment;NetBorrow=$netBorrow;OwnerCash=$ownerCash;Debt=$nextDebt;Ppe=$nextPpe;IC=$ic;OwnerCapital=$ownerCapital}
        $debt=$nextDebt; $ppe=$nextPpe; $previousNwc=$nwc
    }
    $last=$rows[-1]; $g=$o.TerminalGrowth
    $termRevenue=$last.Revenue*((D '1')+$g)
    $termOpIncome=$termRevenue*$o.OperatingMargin[9]
    $termInterest=$last.Debt*$o.InterestRate[9]
    $termPretax=$termOpIncome-$termInterest
    $termTax=if($termPretax -gt 0){$termPretax*$audTax}else{D '0'}
    $termNi=$termPretax-$termTax
    $termDa=$termRevenue*$o.DaRatio[9]
    $termCapex=$termRevenue*$o.CapexRatio[9]
    $termNwc=$termRevenue*$o.NwcRatio[9]-$o.SupplierFinance[9]
    $termWc=$termNwc-$last.Nwc
    $termInvestment=$termCapex-$termDa+$termWc
    $termBorrow=$financingShare*$termInvestment
    $termOwnerCash=$termNi+$termDa-$termCapex-$termWc+$termBorrow
    $tv=$termOwnerCash/($audR-$g)
    $pvTerminal=$tv*$dfs[9]
    $equity=$pv+$pvTerminal+$audExcessAssets
    $value=if($equity -gt 0){$equity/$audShares}else{D '0'}

    # Independent P5-ratios-held terminal check.
    $preOpIncome=$termRevenue*$o.OperatingMargin[4]
    $preInterest=$last.Debt*$o.InterestRate[4]
    $prePretax=$preOpIncome-$preInterest
    $preTax=if($prePretax -gt 0){$prePretax*$audTax}else{D '0'}
    $preNi=$prePretax-$preTax
    $preDa=$termRevenue*$o.DaRatio[4]
    $preCapex=$termRevenue*$o.CapexRatio[4]
    $preWc=($termRevenue-$last.Revenue)*$o.NwcRatio[4]
    $preInvestment=$preCapex-$preDa+$preWc
    $preBorrow=$financingShare*$preInvestment
    $preOwnerCash=$preNi+$preDa-$preCapex-$preWc+$preBorrow
    $preValue=($pv+($preOwnerCash/($audR-$g))*$dfs[9]+$audExcessAssets)/$audShares
    return [pscustomobject]@{ID=$o.ID;Probability=$o.Probability;Rows=$rows;PV=$pv;PVTerminal=$pvTerminal;Equity=$equity;Value=$value;TV=$tv;TermOwnerCash=$termOwnerCash;TermPretax=$termPretax;PreFadeValue=$preValue;PreTermPretax=$prePretax;MaxBridgeError=$maxBridgeError;MaxBalanceError=$maxBalanceError}
}

$reported=@{O1=D '38.30';O2=D '27.78';O3=D '20.52';O4=D '2.88';O5=D '0'}
$oldAudit=@(); $corrected=@()
foreach($o in $outcomes){$oldAudit+=Audit-Outcome $o $modelL; $corrected+=Audit-Outcome $o $correctL}

# O5 is unchanged because the distress calculation assumes zero ordinary borrowing.
$correctedO5=D '0'
$weightedReported=(D '0'); $weightedCorrected=(D '0')
foreach($m in $corrected){$weightedReported+=$m.Probability*$reported[$m.ID];$weightedCorrected+=$m.Probability*$m.Value}
$weightedReported+=(D '0.03')*$reported.O5
$weightedCorrected+=(D '0.03')*$correctedO5

# The model retains $350m of operating cash but omitted its interest income.
# Use the valuation-date Treasury one-month par yield (4.04%) as a transparent
# estimate. The balance and yield remain constant, so the terminal increment is
# capitalized as a level perpetuity at r, not as a growing perpetuity.
$cashYield=D '0.0404';$operatingCashIncome=$audCash*$cashYield
$cashIncomeEffects=@();$weightedCashEffect=D '0'
foreach($m in $corrected){
    $dfs=DiscountFactors $audR 10;$pvExplicitDelta=D '0'
    for($i=0;$i -lt 10;$i++){
        $pretax=$m.Rows[$i].Pretax
        $oldTax=if($pretax -gt 0){$pretax*$audTax}else{D '0'}
        $newPretax=$pretax+$operatingCashIncome
        $newTax=if($newPretax -gt 0){$newPretax*$audTax}else{D '0'}
        $niDelta=$operatingCashIncome-($newTax-$oldTax)
        $pvExplicitDelta+=$niDelta*$dfs[$i]
    }
    $oldTermTax=if($m.TermPretax -gt 0){$m.TermPretax*$audTax}else{D '0'}
    $newTermPretax=$m.TermPretax+$operatingCashIncome
    $newTermTax=if($newTermPretax -gt 0){$newTermPretax*$audTax}else{D '0'}
    $termDelta=$operatingCashIncome-($newTermTax-$oldTermTax)
    $pvDelta=$pvExplicitDelta+($termDelta/$audR)*$dfs[9]
    $perShareDelta=$pvDelta/$audShares
    $oldPreTax=if($m.PreTermPretax -gt 0){$m.PreTermPretax*$audTax}else{D '0'}
    $newPrePretax=$m.PreTermPretax+$operatingCashIncome
    $newPreTax=if($newPrePretax -gt 0){$newPrePretax*$audTax}else{D '0'}
    $preTermDelta=$operatingCashIncome-($newPreTax-$oldPreTax)
    $preFadeDelta=($pvExplicitDelta+($preTermDelta/$audR)*$dfs[9])/$audShares
    $preFadeAfter=$m.PreFadeValue+$preFadeDelta
    if($preFadeAfter -lt 0){$preFadeAfter=D '0'}
    $cashIncomeEffects += [pscustomobject]@{ID=$m.ID;Effect=$perShareDelta;CorrectedValue=$m.Value+$perShareDelta;PreFadeAfter=$preFadeAfter}
    $weightedCashEffect+=$m.Probability*$perShareDelta
}

# Independent O5 reconstruction.
$o5Revenue=$audStore*(D '0.82')+$audDirect*(D '0.88')+$audOther
$o5OpIncome=$o5Revenue*(D '0.02');$o5Interest=$audOpeningDebt*(D '0.10');$o5Ni=$o5OpIncome-$o5Interest
$o5Da=$o5Revenue*(D '0.03');$o5Capex=$o5Revenue*(D '0.02')
$o5Nwc=$o5Revenue*(D '0.04')-(D '100');$o5Wc=$o5Nwc-$audOpeningNwc
$o5Owner=$o5Ni+$o5Da-$o5Capex-$o5Wc
$o5Assets=$audCash+(D '110.671')+(D '115')+(D '154')*(D '0.8')+(D '883')*(D '0.5')+(D '138')*(D '0.25')+(D '1106')*(D '0.25')+(D '53')*(D '0.25')
$o5Claims=$audOpeningDebt+(D '1130');$o5Residual=$o5Assets-$o5Claims;$o5Df=DiscountFactors $audR 2
$o5Unfloored=($o5Owner*$o5Df[0]+$o5Residual*$o5Df[1])/$audShares

Write-Output ("Known decimal check: {0}" -f $known)
Write-Output ("TTM revenue {0}; NI {1}; DA {2}; capex {3}; WC investment {4}; net borrowing {5}; owner cash {6}; SBC {7}" -f (F $ttmRevenue),(F $ttmNi),(F $ttmDa),(F $ttmCapex),(F $ttmWc),(F $ttmNetBorrow),(F $ttmOwnerCash),(F $ttmSbc))
Write-Output ("Rate {0}+{1}={2}; probabilities {3}" -f $audTreasury,$audErp,$audR,(($outcomes.Probability | Measure-Object -Sum).Sum+(D '0.03')))
Write-Output ("Opening operating IC {0}; debt {1}; correct L {2}; model gross-asset L {3}" -f (F $audOpeningInvestedCapital),(F $audOpeningDebt),(F $correctL 9),(F $modelL 9))
Write-Output 'Outcome|Published|Recomputed-old-L|Corrected-L|Signed effect|PV explicit|PV terminal|P5 held|Ending debt|Ending IC|Owner capital|Bridge error|Balance error'
foreach($m in $corrected){
    $old=$oldAudit | Where-Object ID -eq $m.ID
    $last=$m.Rows[-1]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f $m.ID,(F $reported[$m.ID] 2),(F $old.Value 6),(F $m.Value 6),(F ($m.Value-$reported[$m.ID]) 6),(F $m.PV),(F $m.PVTerminal),(F $m.PreFadeValue 6),(F $last.Debt),(F $last.IC),(F $last.OwnerCapital),(F $m.MaxBridgeError 9),(F $m.MaxBalanceError 9))
}
Write-Output ("O5|0.00|0.00|0.00|0.00")
Write-Output ("Weighted published from rounded outcomes {0}; weighted corrected {1}; signed effect {2}" -f (F $weightedReported 6),(F $weightedCorrected 6),(F ($weightedCorrected-$weightedReported) 6))
Write-Output ("Operating-cash income assumption: cash {0} x yield {1} = pretax income {2}" -f (F $audCash),(F $cashYield 6),(F $operatingCashIncome))
Write-Output 'Cash-income correction: ID|effect/share|value after L and cash-income corrections|P5-held after corrections'
foreach($x in $cashIncomeEffects){Write-Output ("{0}|{1}|{2}|{3}" -f $x.ID,(F $x.Effect 6),(F $x.CorrectedValue 6),(F $x.PreFadeAfter 6))}
Write-Output ("Weighted cash-income effect {0}; combined corrected weighted value {1}" -f (F $weightedCashEffect 6),(F ($weightedCorrected+$weightedCashEffect) 6))
Write-Output ("O5 revenue {0}; owner cash {1}; assets {2}; claims {3}; residual {4}; unfloored/share {5}; floored 0" -f (F $o5Revenue),(F $o5Owner),(F $o5Assets),(F $o5Claims),(F $o5Residual),(F $o5Unfloored 6))

$guideMid=((D '6999.360')+(D '7108.725'))/(D '2');$q2Annual=D '6056';$q2NormMargin=(D '145')/(D '1514')
Write-Output 'P1 audit: ID|Revenue|vs guide midpoint|vs Q2 annualized|OpMargin|vs Q2 normalized|Capex|DA|Owner cash|P10 owner-cash margin|P10 net borrowing'
foreach($m in $corrected){$first=$m.Rows[0];$last=$m.Rows[-1];Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f $m.ID,(F $first.Revenue),(F ($first.Revenue/$guideMid-(D '1')) 6),(F ($first.Revenue/$q2Annual-(D '1')) 6),(F ($first.OpIncome/$first.Revenue) 6),(F (($first.OpIncome/$first.Revenue)/$q2NormMargin-(D '1')) 6),(F $first.Capex),(F $first.DA),(F $first.OwnerCash),(F ($last.OwnerCash/$last.Revenue) 6),(F $last.NetBorrow))}

# Effects of unresolved excess-asset amounts, shown separately and not applied.
$excessCashEffect=-(D '110.671')/$audShares
$eastonEffect=-(D '115')/$audShares
$operatingOutcomeProbability=($outcomes.Probability | Measure-Object -Sum).Sum
Write-Output ("If provisional excess cash were zero, effect/share {0}, weighted {1}; if Easton carrying value were zero, effect/share {2}, weighted {3}" -f (F $excessCashEffect 6),(F ($excessCashEffect*$operatingOutcomeProbability) 6),(F $eastonEffect 6),(F ($eastonEffect*$operatingOutcomeProbability) 6))
