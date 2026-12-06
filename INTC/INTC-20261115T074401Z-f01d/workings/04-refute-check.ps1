Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# INTC refute-stage independent check. USD millions except per-share amounts.
# This script restates the published segment drivers rather than reading the model output.
[decimal]$Treasury = 0.0515
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury + $ERP
[decimal]$Shares = 5378
[decimal]$ExcessAssets = 52803
[decimal]$Debt0 = 50134
[decimal]$NWC0 = 3590
[decimal]$PPE0 = 105314
[decimal]$Other0 = 33136
[decimal]$IC0 = $NWC0 + $PPE0 + $Other0
[decimal]$L = $Debt0 / $IC0
[decimal]$NciShare = 0.057

# Latest fiscal year + current YTD - prior YTD.
$TTM = [ordered]@{
    Revenue = [decimal]52853 + [decimal]46218 - [decimal]39179
    NetIncomeCommon = [decimal](-267) + [decimal](-11441) - [decimal]324
    DA = [decimal]11706 + [decimal]9592 - [decimal]8679
    GrossCapex = [decimal]17672 + [decimal]11834 - [decimal]13651
    CoreWCInvestment = [decimal](-498) + [decimal]1117 - [decimal](-413)
    TaxWCInvestment = [decimal]995 + [decimal]405 - [decimal]1196
    OtherAssetsLiabilitiesInvestment = [decimal]1250 + [decimal]1749 - [decimal]1423
    SBC = [decimal]2434 + [decimal]1894 - [decimal]1896
}

[decimal]$decimalTest = [decimal]0.1 + [decimal]0.2
if ($decimalTest -ne [decimal]0.3) { throw 'Decimal arithmetic test failed' }
if ($R -ne [decimal]0.0956) { throw 'Rate sum failed' }

function D([string[]]$x) { return [decimal[]]($x | ForEach-Object { [decimal]$_ }) }
function Grow([decimal]$start, [decimal[]]$g) {
    $v = [System.Collections.Generic.List[decimal]]::new()
    $v.Add($start)
    foreach ($rate in $g) { $v.Add($v[$v.Count-1] * (1 + $rate)) }
    return [decimal[]]$v.ToArray()
}

$InterestRates = D @('0.026','0.030','0.034','0.038','0.042','0.045','0.047','0.049','0.050','0.050')
$Cases = @(
    [ordered]@{ID='O1';Name='External scale';P=[decimal]0.18;g=[decimal]0.025
        C=Grow 28000 (D @('0.03','0.04','0.04','0.035','0.03','0.03','0.025','0.025','0.025'))
        D=Grow 35000 (D @('0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.03','0.025'))
        F=Grow 2000 (D @('0.80','0.60','0.40','0.30','0.20','0.15','0.10','0.05','0.025'))
        O=Grow 3000 (D @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.025'))
        GM=D @('0.40','0.43','0.45','0.47','0.485','0.495','0.505','0.510','0.515','0.520')
        Op=D @('0.310','0.305','0.300','0.300','0.300','0.300','0.300','0.300','0.300','0.300')
        Tax=D @('0.12','0.13','0.14','0.15','0.15','0.15','0.15','0.15','0.15','0.15')
        Cap=D @('0.4411764705882352941176470588','0.38','0.32','0.28','0.25','0.24','0.235','0.23','0.23','0.23')
        DA=D @('0.1911764705882352941176470588','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18','0.18')
        WC=D @('0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06')
        Other=D @('0.0330882352941176470588235294','0.020','0.015','0.012','0.010','0.010','0.010','0.010','0.010','0.010')
        Imp=D @('0','0','0','0','0','0','0','0','0','0')},
    [ordered]@{ID='O2';Name='Product engine';P=[decimal]0.32;g=[decimal]0.025
        C=Grow 28000 (D @('0.01','0.03','0.03','0.025','0.025','0.025','0.025','0.025','0.025'))
        D=Grow 35000 (D @('0.12','0.09','0.07','0.06','0.05','0.04','0.03','0.025','0.025'))
        F=Grow 1000 (D @('0.10','0.08','0.08','0.06','0.05','0.05','0.04','0.03','0.025'))
        O=Grow 3000 (D @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025'))
        GM=D @('0.390','0.420','0.440','0.450','0.460','0.465','0.470','0.470','0.475','0.480')
        Op=D @('0.315','0.315','0.315','0.315','0.315','0.315','0.315','0.315','0.315','0.315')
        Tax=D @('0.12','0.13','0.14','0.15','0.15','0.15','0.15','0.15','0.15','0.15')
        Cap=D @('0.4179104477611940298507462687','0.35','0.28','0.24','0.22','0.21','0.205','0.20','0.20','0.20')
        DA=D @('0.1940298507462686567164179104','0.19','0.19','0.19','0.19','0.19','0.19','0.19','0.19','0.19')
        WC=D @('0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06','0.06')
        Other=D @('0.0335820895522388059701492537','0.015','0.012','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        Imp=D @('0','0','0','0','0','0','0','0','0','0')},
    [ordered]@{ID='O3';Name='Fab-lite reset';P=[decimal]0.25;g=[decimal]0.025
        C=Grow 27000 (D @('-0.05','-0.03','0.01','0.02','0.02','0.02','0.02','0.02','0.02'))
        D=Grow 33000 (D @('0','0.02','0.04','0.04','0.04','0.03','0.03','0.025','0.025'))
        F=Grow 800 (D @('-0.75','0','0','0','0','0','0','0','0'))
        O=Grow 3000 (D @('0','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02'))
        GM=D @('0.380','0.360','0.400','0.440','0.460','0.470','0.475','0.480','0.480','0.480')
        Op=D @('0.320','0.340','0.330','0.320','0.315','0.310','0.310','0.310','0.310','0.310')
        Tax=D @('0.12','0.12','0.14','0.15','0.16','0.16','0.16','0.16','0.16','0.16')
        Cap=D @('0.3761755485893416927899686520','0.26','0.16','0.13','0.12','0.12','0.12','0.125','0.13','0.13')
        DA=D @('0.2037617554858934169278996865','0.19','0.16','0.13','0.12','0.12','0.12','0.12','0.12','0.12')
        WC=D @('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05')
        Other=D @('0.0626959247648902821316614420','0.10','0.04','0.015','0.0075','0.0075','0.0075','0.0075','0.0075','0.0075')
        Imp=D @('0','35104.666666666666666666666667','0','0','0','0','0','0','0','0')},
    [ordered]@{ID='O4';Name='Capital drag';P=[decimal]0.20;g=[decimal]0.020
        C=Grow 26000 (D @('-0.08','-0.05','-0.03','-0.02','-0.01','0','0.01','0.02','0.02'))
        D=Grow 31000 (D @('0.02','0','-0.02','-0.01','0','0.01','0.02','0.02','0.02'))
        F=Grow 700 (D @('0','0','0','0','0','0','0','0','0'))
        O=Grow 3000 (D @('0','0','0','0','0','0.01','0.01','0.01','0.01'))
        GM=D @('0.360','0.340','0.340','0.350','0.360','0.380','0.400','0.420','0.430','0.440')
        Op=D @('0.340','0.350','0.355','0.355','0.355','0.355','0.350','0.345','0.340','0.340')
        Tax=D @('0.12','0.12','0.12','0.12','0.13','0.14','0.15','0.15','0.15','0.15')
        Cap=D @('0.4942339373970345963756177924','0.48','0.43','0.38','0.33','0.30','0.27','0.25','0.24','0.24')
        DA=D @('0.2141680395387149917627677100','0.215','0.215','0.215','0.215','0.210','0.210','0.210','0.210','0.210')
        WC=D @('0.07','0.07','0.07','0.07','0.07','0.07','0.07','0.07','0.07','0.07')
        Other=D @('0.0494233937397034596375617792','0.030','0.020','0.015','0.010','0.010','0.010','0.010','0.010','0.010')
        Imp=D @('0','0','0','0','0','0','0','0','0','0')}
)

function Check-OperatingCase([System.Collections.IDictionary]$c, [int]$terminalIndex = 9) {
    [decimal]$debt = $Debt0; [decimal]$nwc = $NWC0; [decimal]$ppe = $PPE0; [decimal]$other = $Other0
    [decimal]$df = 1; [decimal]$pv = 0; [decimal]$cumNetInv = 0; [decimal]$cumImpair = 0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$rev = $c.C[$i] + $c.D[$i] + $c.F[$i] + $c.O[$i]
        [decimal]$ebit = $rev * ($c.GM[$i] - $c.Op[$i])
        [decimal]$interestExpense = $debt * $InterestRates[$i]
        [decimal]$pretax = $ebit - $interestExpense
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $c.Tax[$i] } else { 0 }
        [decimal]$conNI = $pretax - $tax
        [decimal]$nci = if ($conNI -gt 0) { $conNI * $NciShare } else { 0 }
        [decimal]$ni = $conNI - $nci
        [decimal]$da = $rev * $c.DA[$i]
        [decimal]$cap = $rev * $c.Cap[$i]
        [decimal]$endNwc = $rev * $c.WC[$i]
        [decimal]$dWc = $endNwc - $nwc
        [decimal]$otherInv = $rev * $c.Other[$i]
        [decimal]$netInv = $cap - $da + $dWc + $otherInv
        [decimal]$borrow = $L * $netInv
        [decimal]$fcfe = $ni + $da - $cap - $dWc - $otherInv + $borrow
        $debt += $borrow; $ppe += $cap - $da - $c.Imp[$i]; $other += $otherInv
        [decimal]$ic = $endNwc + $ppe + $other
        $cumNetInv += $netInv; $cumImpair += $c.Imp[$i]
        [decimal]$icCheck = $IC0 + $cumNetInv - $cumImpair
        [decimal]$balanceResidual = $ic - $icCheck
        $df *= (1 + $R); $pv += $fcfe / $df
        $rows.Add([pscustomobject]@{Period=$i+1;Revenue=$rev;EBIT=$ebit;NI=$ni;DA=$da;Capex=$cap;dWC=$dWc;Other=$otherInv;NetInv=$netInv;Borrow=$borrow;FCFE=$fcfe;Debt=$debt;IC=$ic;BalanceResidual=$balanceResidual})
        $nwc = $endNwc
    }
    $last = $rows[9]
    [decimal]$termRev = $last.Revenue * (1 + $c.g)
    [decimal]$termEbit = $termRev * ($c.GM[$terminalIndex] - $c.Op[$terminalIndex])
    [decimal]$termNopat = $termEbit * (1 - $c.Tax[$terminalIndex])
    [decimal]$termInterest = $last.Debt * $InterestRates[9]
    [decimal]$termPretax = $termEbit - $termInterest
    [decimal]$termTax = if ($termPretax -gt 0) { $termPretax * $c.Tax[$terminalIndex] } else { 0 }
    [decimal]$termConNI = $termPretax - $termTax
    [decimal]$termNI = $termConNI - ($(if ($termConNI -gt 0) { $termConNI*$NciShare } else { [decimal]0 }))
    [decimal]$termDA = $termRev * $c.DA[$terminalIndex]
    [decimal]$termCap = $termRev * $c.Cap[$terminalIndex]
    [decimal]$termDWc = $c.WC[$terminalIndex] * ($termRev - $last.Revenue)
    [decimal]$termOther = $termRev * $c.Other[$terminalIndex]
    [decimal]$termNetInv = $termCap - $termDA + $termDWc + $termOther
    [decimal]$termBorrow = $L * $termNetInv
    [decimal]$termFCFE = $termNI + $termDA - $termCap - $termDWc - $termOther + $termBorrow
    [decimal]$tv = $termFCFE / ($R - $c.g)
    [decimal]$equity = $pv + $tv/$df + $ExcessAssets
    [decimal]$perShare = if ($equity -gt 0) { $equity/$Shares } else { 0 }
    [decimal]$reinvRate = $termNetInv / $termNopat
    [decimal]$ronic = $c.g / $reinvRate
    [decimal]$bookNopatReturn = $last.EBIT * (1-$c.Tax[$terminalIndex]) / $last.IC
    return [pscustomobject]@{ID=$c.ID;Name=$c.Name;P=$c.P;G=$c.g;Rows=$rows;PV=$pv;TVPV=$tv/$df;Equity=$equity;PerShare=$perShare;Discount10=$df;TerminalRevenue=$termRev;TerminalEBIT=$termEbit;TerminalNOPAT=$termNopat;TerminalNetInv=$termNetInv;ReinvestmentRate=$reinvRate;RONIC=$ronic;BookNOPATReturn=$bookNopatReturn;MaxBalanceResidual=($rows | ForEach-Object {[math]::Abs([double]$_.BalanceResidual)} | Measure-Object -Maximum).Maximum}
}

function Check-O5([decimal]$period1Capex) {
    $rev = D @('58500','52000'); $gm=D @('0.32','0.25'); $op=D @('0.44773','0.37108')
    $cap=D @($period1Capex.ToString([cultureinfo]::InvariantCulture),'8320'); $da=D @('11700','10400'); $other=D @('1170','1040'); $nwcRatio=D @('0.0613675213675213675213675214','0.0690384615384615384615384615')
    [decimal]$nwc=$NWC0; [decimal]$df=1; [decimal]$pv=0
    for($i=0;$i -lt 2;$i++) {
        [decimal]$ebit=$rev[$i]*($gm[$i]-$op[$i]); [decimal]$interestExpense=$Debt0*$InterestRates[$i]
        [decimal]$ni=$ebit-$interestExpense; [decimal]$endNwc=$rev[$i]*$nwcRatio[$i]; [decimal]$dWc=$endNwc-$nwc
        [decimal]$fcfe=$ni+$da[$i]-$cap[$i]-$dWc-$other[$i]
        $df*=1+$R; $pv+=$fcfe/$df; $nwc=$endNwc
    }
    [decimal]$unfloored=$pv
    return [pscustomobject]@{PV=$pv;UnflooredPerShare=$unfloored/$Shares;PerShare=$(if($unfloored -gt 0){$unfloored/$Shares}else{[decimal]0})}
}

$Checks=[ordered]@{}
$PreFadeChecks=[ordered]@{}
foreach($c in $Cases){$Checks[$c.ID]=Check-OperatingCase $c;$PreFadeChecks[$c.ID]=Check-OperatingCase $c 4}
$O5Modeled=Check-O5 9360
$O5MinimumCommitment=Check-O5 9800
[decimal]$probSum=0;[decimal]$weighted=0
foreach($c in $Cases){$probSum+=$c.P;$weighted+=$c.P*$Checks[$c.ID].PerShare}
$probSum+=[decimal]0.05
if($probSum-ne[decimal]1){throw "Probability sum $probSum"}

$Published=[ordered]@{O1=[decimal]28.418597;O2=[decimal]21.892361;O3=[decimal]18.710389;O4=[decimal]0.589957;O5=[decimal]0}
Write-Output "DECIMAL=$decimalTest RATE=$R L=$L PROB=$probSum"
Write-Output "TTM line|FY2025|YTD2026|YTD2025|TTM"
Write-Output "Revenue|52853|46218|39179|$($TTM.Revenue)"
Write-Output "NI common|-267|-11441|324|$($TTM.NetIncomeCommon)"
Write-Output "D&A|11706|9592|8679|$($TTM.DA)"
Write-Output "Gross capex|17672|11834|13651|$($TTM.GrossCapex)"
Write-Output "Core WC investment|-498|1117|-413|$($TTM.CoreWCInvestment)"
Write-Output "Tax WC investment|995|405|1196|$($TTM.TaxWCInvestment)"
Write-Output "Other A&L investment|1250|1749|1423|$($TTM.OtherAssetsLiabilitiesInvestment)"
Write-Output "SBC|2434|1894|1896|$($TTM.SBC)"
[decimal]$ttmNetBorrowing=4000
[decimal]$ttmOwnerCash=$TTM.NetIncomeCommon+$TTM.DA-$TTM.GrossCapex-$TTM.CoreWCInvestment-$TTM.TaxWCInvestment-$TTM.OtherAssetsLiabilitiesInvestment+$ttmNetBorrowing
Write-Output ("TTM owner cash bridge|NI={0}|DA={1}|capex={2}|coreWC={3}|taxWC={4}|otherAL={5}|netBorrow={6}|ownerCash={7}" -f $TTM.NetIncomeCommon,$TTM.DA,$TTM.GrossCapex,$TTM.CoreWCInvestment,$TTM.TaxWCInvestment,$TTM.OtherAssetsLiabilitiesInvestment,$ttmNetBorrowing,$ttmOwnerCash)
Write-Output "Outcome|Published|Recomputed|Difference|PV10|PVterminal|Terminal NOPAT|Net investment|Reinvestment rate|RONIC|Book NOPAT return|Max BS residual"
foreach($c in $Cases){$z=$Checks[$c.ID];Write-Output ("{0}|{1:F6}|{2:F6}|{3:F9}|{4:F3}|{5:F3}|{6:F3}|{7:F3}|{8:P4}|{9:P4}|{10:P4}|{11:F9}" -f $c.ID,$Published[$c.ID],$z.PerShare,($z.PerShare-$Published[$c.ID]),$z.PV,$z.TVPV,$z.TerminalNOPAT,$z.TerminalNetInv,$z.ReinvestmentRate,$z.RONIC,$z.BookNOPATReturn,$z.MaxBalanceResidual)}
Write-Output "Pre-fade sensitivity|Base value|Year-5-ratios terminal value|Effect"
foreach($c in $Cases){$base=$Checks[$c.ID];$pf=$PreFadeChecks[$c.ID];Write-Output ("{0}|{1:F6}|{2:F6}|{3:F6}" -f $c.ID,$base.PerShare,$pf.PerShare,($pf.PerShare-$base.PerShare))}
Write-Output ("O5|{0:F6}|{1:F6}|difference={2:F9}|unfloored={3:F6}" -f $Published.O5,$O5Modeled.PerShare,($O5Modeled.PerShare-$Published.O5),$O5Modeled.UnflooredPerShare)
Write-Output ("O5 minimum supported capex|value={0:F6}|unfloored={1:F6}|unfloored effect={2:F6}|weighted floor effect={3:F6}" -f $O5MinimumCommitment.PerShare,$O5MinimumCommitment.UnflooredPerShare,($O5MinimumCommitment.UnflooredPerShare-$O5Modeled.UnflooredPerShare),([decimal]0.05*($O5MinimumCommitment.PerShare-$O5Modeled.PerShare)))
Write-Output "No-moat terminal correction|Required net investment|Owner-cash reduction|Per-share effect|Corrected value|Weighted effect"
[decimal]$correctedWeighted=$weighted
foreach($id in @('O2','O3')){
    $z=$Checks[$id]
    [decimal]$required=$z.TerminalNOPAT*$z.G/$R
    [decimal]$extra=$required-$z.TerminalNetInv
    [decimal]$ownerReduction=(1-$L)*$extra
    [decimal]$effect=-$ownerReduction/($R-$z.G)/$z.Discount10/$Shares
    [decimal]$p=$(if($id-eq'O2'){[decimal]0.32}else{[decimal]0.25})
    $correctedWeighted += $p*$effect
    Write-Output ("{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}" -f $id,$required,$ownerReduction,$effect,($z.PerShare+$effect),($p*$effect))
}
Write-Output ("WEIGHTED={0:F9}" -f $weighted)
Write-Output ("CORRECTED WEIGHTED={0:F9}" -f $correctedWeighted)
