# Salesforce (CRM) stage 04 refutation calculations.
# Independent re-derivation of the filed TTM bridge, the four stated DCFs,
# and the acquisition-economics corrections. USD millions except per share.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([object]$x) { [decimal]$x }
function F([decimal]$x, [int]$n = 2) { $x.ToString("N$n", [Globalization.CultureInfo]::InvariantCulture) }
function DF([decimal]$rate, [int]$period) {
    $factor = D '1'
    1..$period | ForEach-Object { $factor *= ((D '1') + $rate) }
    $factor
}

"DECIMAL CHECK: 0.1 + 0.2 = $((D '.1') + (D '.2'))"

# Filed TTM inputs: FY2026 + six months ended July 2026 - six months ended July 2025.
$fy = [ordered]@{Revenue=D '41525'; NI=D '7457'; DA=D '3631'; Capex=D '594'; SBC=D '3509'; Restructuring=D '586'; StrategicGain=D '1017'; WCCash=D '2030'; Commission=D '614'; Acquisitions=D '9268'; NetBorrowing=D '5416'}
$cy = [ordered]@{Revenue=D '22478'; NI=D '5633'; DA=D '1951'; Capex=D '316'; SBC=D '1763'; Restructuring=D '174'; StrategicGain=D '3171'; WCCash=D '1678'; Commission=D '-116'; Acquisitions=D '1504'; NetBorrowing=D '24536'}
$py = [ordered]@{Revenue=D '20065'; NI=D '3428'; DA=D '1660'; Capex=D '314'; SBC=D '1607'; Restructuring=D '40'; StrategicGain=D '-57'; WCCash=D '146'; Commission=D '-318'; Acquisitions=D '54'; NetBorrowing=D '-278'}
$ttm = [ordered]@{}
foreach ($line in $fy.Keys) { $ttm[$line] = $fy[$line] + $cy[$line] - $py[$line] }
$ttmWcInvestment = -$ttm.WCCash
$ttmOther = $ttm.Commission + $ttm.Acquisitions
$ttmOwnerCash = $ttm.NI + $ttm.DA - $ttm.Capex - $ttmWcInvestment - $ttmOther + $ttm.NetBorrowing
$normalizedNI = $ttm.NI - $ttm.StrategicGain * ((D '1') - (D '.235'))
$normalizedOwnerCash = $normalizedNI + $ttm.DA - $ttm.Capex - $ttm.Commission

"TTM RECOMPUTATION"
"Line | FY26 | CYTD | PYTD | TTM"
foreach ($line in $fy.Keys) { "$line | $($fy[$line]) | $($cy[$line]) | $($py[$line]) | $($ttm[$line])" }
"WC investment TTM=$ttmWcInvestment; other reinvestment TTM=$ttmOther; raw owner cash=$ttmOwnerCash"
"Normalized NI=$normalizedNI; normalized owner cash excluding acquisitions, borrowing and unusual WC=$normalizedOwnerCash"

# Common model inputs, re-entered rather than imported from the model-stage script.
$r = (D '.0515') + (D '.0441')
$shares = D '789.64'
$debt = D '39288'
$julyExcess = (D '8310') + (D '3093') - (D '6000') + (D '11324')
$julyIC = $debt + (D '38378') - $julyExcess
$L = $debt / $julyIC
$excess = $julyExcess - (D '5100')
$openingIC = $julyIC + (D '5100')
$fy27Mid = D '46250'
$q4Implied = $fy27Mid - (D '22478') - (D '11460')
$brazeEV = D '5660'
$brazeQuarterRevenue = D '227.230'
$brazeAnnualRevenue = $brazeQuarterRevenue * (D '4')
$brazeRevenueMultiple = $brazeEV / $brazeAnnualRevenue
$interest = @((D '.04816'),(D '.052'),(D '.053'),(D '.054'),(D '.055'),(D '.055'),(D '.055'),(D '.055'),(D '.055'),(D '.055'))

function O {
    param([string]$id,[string]$name,[decimal]$prob,[decimal]$fy28,[decimal[]]$growth,
        [decimal[]]$organic,[decimal[]]$margin,[decimal[]]$da,[decimal[]]$capex,
        [decimal[]]$wc,[decimal[]]$other,[decimal]$tax,[decimal]$tg,[decimal]$tr,
        [decimal]$tm,[decimal]$tda,[decimal]$tcap,[decimal]$twc)
    [pscustomobject]@{Id=$id;Name=$name;Prob=$prob;FY28=$fy28;Growth=$growth;Organic=$organic;
        Margin=$margin;DA=$da;Capex=$capex;WC=$wc;Other=$other;Tax=$tax;TG=$tg;TR=$tr;
        TM=$tm;TDA=$tda;TCap=$tcap;TWC=$twc}
}

$outcomes = @(
 O 'W1' 'Agentic Platform' (D '.27') (D '.125') @((D '.125'),(D '.13'),(D '.125'),(D '.12'),(D '.115'),(D '.10'),(D '.09'),(D '.075'),(D '.06'),(D '.055')) @((D '.105'),(D '.115'),(D '.11'),(D '.105'),(D '.10'),(D '.09'),(D '.08'),(D '.065'),(D '.055'),(D '.05')) @((D '.22'),(D '.23'),(D '.24'),(D '.25'),(D '.26'),(D '.265'),(D '.27'),(D '.27'),(D '.27'),(D '.27')) @((D '.095'),(D '.085'),(D '.075'),(D '.065'),(D '.055'),(D '.045'),(D '.04'),(D '.035'),(D '.03'),(D '.025')) @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) @((D '.015'),(D '.02'),(D '.02'),(D '.022'),(D '.025'),(D '.03'),(D '.035'),(D '.04'),(D '.046'),(D '.05')) (D '.223') (D '.04') (D '.20') (D '.27') (D '.025') (D '.015') (D '0')
 O 'W2' 'Installed Harvest' (D '.45') (D '.065') @((D '.065'),(D '.07'),(D '.065'),(D '.06'),(D '.055'),(D '.05'),(D '.048'),(D '.045'),(D '.042'),(D '.04')) @((D '.045'),(D '.055'),(D '.05'),(D '.045'),(D '.04'),(D '.04'),(D '.038'),(D '.035'),(D '.032'),(D '.03')) @((D '.21'),(D '.215'),(D '.22'),(D '.225'),(D '.23'),(D '.23'),(D '.23'),(D '.23'),(D '.23'),(D '.23')) @((D '.095'),(D '.09'),(D '.08'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03')) @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) @((D '.015'),(D '.025'),(D '.025'),(D '.028'),(D '.03'),(D '.035'),(D '.04'),(D '.045'),(D '.05'),(D '.054')) (D '.223') (D '.035') (D '.15') (D '.23') (D '.03') (D '.015') (D '0')
 O 'W3' 'Acquisition Treadmill' (D '.20') (D '.08') @((D '.08'),(D '.08'),(D '.08'),(D '.075'),(D '.07'),(D '.065'),(D '.06'),(D '.055'),(D '.045'),(D '.04')) @((D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.02'),(D '.015'),(D '.01'),(D '.01'),(D '.005'),(D '0')) @((D '.18'),(D '.18'),(D '.185'),(D '.19'),(D '.195'),(D '.20'),(D '.20'),(D '.20'),(D '.20'),(D '.20')) @((D '.105'),(D '.105'),(D '.10'),(D '.095'),(D '.09'),(D '.085'),(D '.08'),(D '.075'),(D '.07'),(D '.06')) @((D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015')) @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) @((D '.015'),(D '.075'),(D '.075'),(D '.08'),(D '.08'),(D '.085'),(D '.085'),(D '.09'),(D '.092'),(D '.095')) (D '.235') (D '.03') (D '.09') (D '.20') (D '.06') (D '.015') (D '0')
 O 'W4' 'Workflow Displacement' (D '.08') (D '-.015') @((D '-.015'),(D '-.02'),(D '-.03'),(D '-.04'),(D '-.045'),(D '-.05'),(D '-.045'),(D '-.035'),(D '-.02'),(D '-.01')) @((D '-.035'),(D '-.04'),(D '-.04'),(D '-.045'),(D '-.05'),(D '-.05'),(D '-.045'),(D '-.035'),(D '-.02'),(D '-.01')) @((D '.14'),(D '.12'),(D '.10'),(D '.09'),(D '.08'),(D '.07'),(D '.06'),(D '.06'),(D '.06'),(D '.06')) @((D '.095'),(D '.09'),(D '.08'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04'),(D '.035'),(D '.03')) @((D '.014'),(D '.014'),(D '.014'),(D '.013'),(D '.013'),(D '.013'),(D '.012'),(D '.012'),(D '.012'),(D '.012')) @((D '.02'),(D '.02'),(D '.015'),(D '.01'),(D '.005'),(D '.005'),(D '0'),(D '0'),(D '0'),(D '0')) @((D '.005'),(D '.005'),(D '.007'),(D '.01'),(D '.012'),(D '.015'),(D '.015'),(D '.017'),(D '.02'),(D '.021')) (D '.223') (D '.005') (D '.05') (D '.06') (D '.03') (D '.012') (D '0')
)

function Run-Dcf {
    param([object]$o,[bool]$CorrectAcquisitionGrowth=$false,[decimal]$TerminalROICOverride=(D '-1'))
    $rows = @(); $sumPV = D '0'; $discount = D '1'; $openDebt=$debt; $openIC=$openingIC
    $fy28Revenue = $fy27Mid * ((D '1') + $o.FY28)
    $p1Revenue = $q4Implied*(D '78')/(D '92') + $fy28Revenue*(D '287')/(D '365')
    $rev = D '0'
    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) { $rev=$p1Revenue; $growth=$o.Growth[$i] }
        elseif ($CorrectAcquisitionGrowth -and $o.Id -eq 'W3') {
            # Treat the 1.5% commission investment as non-acquisition spend and, favorably,
            # assume every remaining dollar of "other" buys revenue immediately at Braze's multiple.
            $acqSpendPct = $o.Other[$i] - (D '.015')
            $newRev = $rev*((D '1')+$o.Organic[$i]) / ((D '1')-$acqSpendPct/$brazeRevenueMultiple)
            $growth = $newRev/$rev-(D '1'); $rev=$newRev
        } else { $growth=$o.Growth[$i]; $rev *= ((D '1')+$growth) }
        $op=$rev*$o.Margin[$i]; $int=$openDebt*$interest[$i]; $pretax=$op-$int
        $ni=$pretax*((D '1')-$o.Tax); $daAmt=$rev*$o.DA[$i]; $cap=$rev*$o.Capex[$i]
        $wcAmt=$rev*$o.WC[$i]; $otherAmt=$rev*$o.Other[$i]
        if ($i -eq 0) { $otherAmt += $brazeEV }
        $netInv=$cap-$daAmt+$wcAmt+$otherAmt; $borrow=$L*$netInv
        $ocf=$ni+$daAmt-$cap-$wcAmt-$otherAmt+$borrow
        $closeIC=$openIC+$netInv; $closeDebt=$openDebt+$borrow
        $discount*=((D '1')+$r); $pv=$ocf/$discount; $sumPV+=$pv
        $rows += [pscustomobject]@{P=$i+1;Revenue=$rev;Growth=$growth;OpIncome=$op;Interest=$int;NI=$ni;DA=$daAmt;Capex=$cap;WC=$wcAmt;Other=$otherAmt;NetInvestment=$netInv;Borrowing=$borrow;OCF=$ocf;OpeningIC=$openIC;ClosingIC=$closeIC;OpeningDebt=$openDebt;ClosingDebt=$closeDebt;Discount=$discount;PV=$pv}
        $openIC=$closeIC; $openDebt=$closeDebt
    }
    $tr = if ($TerminalROICOverride -gt (D '0')) {$TerminalROICOverride} else {$o.TR}
    $last=$rows[-1]; $rev11=$last.Revenue*((D '1')+$o.TG); $op11=$rev11*$o.TM
    $int11=$last.ClosingDebt*$interest[-1]; $ni11=($op11-$int11)*((D '1')-$o.Tax)
    $nopat10=$last.OpIncome*((D '1')-$o.Tax); $netInv11=$nopat10*($o.TG/$tr)
    $da11=$rev11*$o.TDA; $cap11=$rev11*$o.TCap; $wc11=$rev11*$o.TWC
    $other11=$netInv11-$cap11+$da11-$wc11; $borrow11=$L*$netInv11
    $ocf11=$ni11+$da11-$cap11-$wc11-$other11+$borrow11
    $tv=$ocf11/($r-$o.TG); $pvTv=$tv/$last.Discount
    $equity=$sumPV+$pvTv+$excess; $perShare=$equity/$shares
    $pf=$rows[7]; $pfGrowth=$pf.Growth; $pfRevenue=$last.Revenue*((D '1')+$pfGrowth)
    $pfOp=$pfRevenue*$o.Margin[7]; $pfInt=$last.ClosingDebt*$interest[-1]
    $pfNI=($pfOp-$pfInt)*((D '1')-$o.Tax); $pfDA=$pfRevenue*$o.DA[7]
    $pfCap=$pfRevenue*$o.Capex[7]; $pfWC=$pfRevenue*$o.WC[7]; $pfOther=$pfRevenue*$o.Other[7]
    $pfNetInv=$pfCap-$pfDA+$pfWC+$pfOther; $pfBorrow=$L*$pfNetInv
    $pfOCF=$pfNI+$pfDA-$pfCap-$pfWC-$pfOther+$pfBorrow
    $pfValue=($sumPV+($pfOCF/($r-$pfGrowth))/$last.Discount+$excess)/$shares
    [pscustomobject]@{Id=$o.Id;Rows=$rows;SumPV=$sumPV;TV=$tv;PVTV=$pvTv;Equity=$equity;PerShare=$perShare;
        TerminalRevenue=$rev11;TerminalOpIncome=$op11;TerminalInterest=$int11;TerminalNI=$ni11;
        TerminalDA=$da11;TerminalCapex=$cap11;TerminalWC=$wc11;TerminalOther=$other11;
        OCF11=$ocf11;TerminalBorrowing=$borrow11;TerminalROIC=$tr;NetInv11=$netInv11;
        PreFadeGrowth=$pfGrowth;PreFadePerShare=$pfValue}
}

$original=@{}; foreach($o in $outcomes){$original[$o.Id]=Run-Dcf $o}
$w3=$outcomes | Where-Object Id -eq 'W3'
$w3GrowthCorrected=Run-Dcf $w3 $true
$terminalAcquisitionRONIC=($w3.TM*((D '1')-$w3.Tax))/$brazeRevenueMultiple
$w3FullyCorrected=Run-Dcf $w3 $true $terminalAcquisitionRONIC

"COMMON r=$r L=$L excess=$excess shares=$shares Braze annual revenue=$brazeAnnualRevenue Braze EV/revenue=$brazeRevenueMultiple"
"ORIGINAL RECOMPUTATION"
foreach($o in $outcomes){$x=$original[$o.Id]; "$($o.Id) value=$(F $x.PerShare) PV10=$(F $x.SumPV) PVTV=$(F $x.PVTV) prefade=$(F $x.PreFadePerShare) prefade-growth=$(F $x.PreFadeGrowth 4) balanceIC=$(F ($x.Rows[-1].ClosingIC-$openingIC-($x.Rows|ForEach-Object NetInvestment|Measure-Object -Sum).Sum)) balanceDebt=$(F ($x.Rows[-1].ClosingDebt-$debt-($x.Rows|ForEach-Object Borrowing|Measure-Object -Sum).Sum))"}
$probSum=($outcomes|ForEach-Object Prob|Measure-Object -Sum).Sum
$weighted=($outcomes|ForEach-Object {$_.Prob*$original[$_.Id].PerShare}|Measure-Object -Sum).Sum
"Probability sum=$probSum weighted=$(F $weighted)"

"W3 CORRECTION SEQUENCE"
"Original=$(F $original.W3.PerShare); growth-only=$(F $w3GrowthCorrected.PerShare); fully-corrected=$(F $w3FullyCorrected.PerShare); terminal acquisition RONIC=$terminalAcquisitionRONIC"
"P | Original growth | Corrected growth | Original revenue | Corrected revenue | Other reinvestment corrected"
for($i=0;$i -lt 10;$i++){"$($i+1) | $(F $original.W3.Rows[$i].Growth 4) | $(F $w3FullyCorrected.Rows[$i].Growth 4) | $(F $original.W3.Rows[$i].Revenue 1) | $(F $w3FullyCorrected.Rows[$i].Revenue 1) | $(F $w3FullyCorrected.Rows[$i].Other 1)"}
$r1Effect=$w3GrowthCorrected.PerShare-$original.W3.PerShare
$r2Effect=$w3FullyCorrected.PerShare-$w3GrowthCorrected.PerShare
$weightedCorrected=$weighted+(D '.20')*($w3FullyCorrected.PerShare-$original.W3.PerShare)
"R1 W3 effect=$(F $r1Effect) weighted=$(F ((D '.20')*$r1Effect))"
"R2 W3 incremental effect=$(F $r2Effect) weighted=$(F ((D '.20')*$r2Effect))"
"Corrected weighted=$(F $weightedCorrected)"

# Post-cover-date acquisition awards: Contentful RSUs 156,322; Fin RSUs
# 1,325,957; Merlin RSUs/restricted shares 254,560 + 37,933; and m3ter/Fin
# inducement RSUs 278,068. Options are
# excluded because their treasury-stock dilution needs exercise prices and the
# applicable average share price. Units below are millions of shares.
$postCoverRestrictedAndRSU = (D '0.156322')+(D '1.325957')+(D '0.254560')+(D '0.037933')+(D '0.278068')
$exactEstimatedPreAwardShares=(D '823')-((D '25000')/(D '182')-(D '103'))+(D '1')
$correctedShares=$exactEstimatedPreAwardShares+$postCoverRestrictedAndRSU
$optionSharesUpperBound=(D '0.444096')+(D '0.316625')
$afterAcquisitionCorrections=@{W1=$original.W1;W2=$original.W2;W3=$w3FullyCorrected;W4=$original.W4}
$weightedAfterShares=D '0'
"SHARE CORRECTION modeled=$shares exact pre-award=$exactEstimatedPreAwardShares added RSU/restricted=$postCoverRestrictedAndRSU corrected=$correctedShares options upper bound=$optionSharesUpperBound"
foreach($o in $outcomes){
    $base=$afterAcquisitionCorrections[$o.Id]
    $newValue=$base.Equity/$correctedShares
    $oldValue=$base.Equity/$shares
    $weightedAfterShares += $o.Prob*$newValue
    "$($o.Id) after-share-correction=$(F $newValue) share-effect=$(F ($newValue-$oldValue)) weighted-effect=$(F ($o.Prob*($newValue-$oldValue)))"
}
"Final corrected weighted=$(F $weightedAfterShares) share weighted effect=$(F ($weightedAfterShares-$weightedCorrected))"
$optionBoundWeighted=D '0'
foreach($o in $outcomes){
    $base=$afterAcquisitionCorrections[$o.Id]
    $vWithOptions=$base.Equity/($correctedShares+$optionSharesUpperBound)
    $vBeforeOptions=$base.Equity/$correctedShares
    $optionBoundWeighted += $o.Prob*($vWithOptions-$vBeforeOptions)
    "$($o.Id) option-share upper-bound effect=$(F ($vWithOptions-$vBeforeOptions))"
}
"Option-share weighted upper-bound effect=$(F $optionBoundWeighted)"

# Unapplied diagnostics: use FY26 rough ROIC for W1/W2 terminal-return sensitivity;
# and use the filed pre-final-ASR diluted reference of 824m shares.
$fy25IC=(D '8433')+(D '61173')-(D '14032')-(D '4852')
$fy26IC=(D '14439')+(D '59142')-(D '9565')-(D '7591')
$historyROIC=((D '8331')*((D '1')-(D '.22')))/(($fy25IC+$fy26IC)/(D '2'))
"UNAPPLIED DIAGNOSTICS history ROIC=$historyROIC"
foreach($id in @('W1','W2')){$o=$outcomes|Where-Object Id -eq $id;$s=Run-Dcf $o $false $historyROIC;"$id terminal ROIC sensitivity value=$(F $s.PerShare) effect=$(F ($s.PerShare-$original[$id].PerShare)) weighted=$(F ($o.Prob*($s.PerShare-$original[$id].PerShare)))"}
foreach($o in $outcomes){$base=if($o.Id -eq 'W3'){$w3FullyCorrected}else{$original[$o.Id]};$shareValue=$base.Equity/(D '824');"$($o.Id) pre-final-ASR share sensitivity value=$(F $shareValue) effect=$(F ($shareValue-$base.PerShare))"}

"CORRECTED W3 FULL SCHEDULE"
"P | Revenue | Growth | Op income | Interest | NI | DA | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Discount | PV | Closing IC | Closing debt"
foreach($x in $w3FullyCorrected.Rows){"$($x.P) | $(F $x.Revenue 1) | $(F $x.Growth 4) | $(F $x.OpIncome 1) | $(F $x.Interest 1) | $(F $x.NI 1) | $(F $x.DA 1) | $(F $x.Capex 1) | $(F $x.WC 1) | $(F $x.Other 1) | $(F $x.NetInvestment 1) | $(F $x.Borrowing 1) | $(F $x.OCF 1) | $(F $x.Discount 5) | $(F $x.PV 1) | $(F $x.ClosingIC 1) | $(F $x.ClosingDebt 1)"}
"W3 terminal revenue=$(F $w3FullyCorrected.TerminalRevenue 1) op income=$(F $w3FullyCorrected.TerminalOpIncome 1) interest=$(F $w3FullyCorrected.TerminalInterest 1) NI=$(F $w3FullyCorrected.TerminalNI 1) DA=$(F $w3FullyCorrected.TerminalDA 1) capex=$(F $w3FullyCorrected.TerminalCapex 1) other=$(F $w3FullyCorrected.TerminalOther 1) net investment=$(F $w3FullyCorrected.NetInv11 1) borrowing=$(F $w3FullyCorrected.TerminalBorrowing 1) OCF=$(F $w3FullyCorrected.OCF11 1)"
"W3 PV10=$(F $w3FullyCorrected.SumPV 1) TV=$(F $w3FullyCorrected.TV 1) PVTV=$(F $w3FullyCorrected.PVTV 1) equity=$(F $w3FullyCorrected.Equity 1) per-original-shares=$(F $w3FullyCorrected.PerShare) per-corrected-shares=$(F ($w3FullyCorrected.Equity/$correctedShares))"
