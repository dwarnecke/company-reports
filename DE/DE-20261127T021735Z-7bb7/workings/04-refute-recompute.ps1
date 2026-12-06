# Independent recomputation of the Deere model-stage values.
# All monetary figures are USD millions except per-share values.
# The script re-enters reported baselines and stated forecast drivers; it does
# not import or execute 03-model-dcf.ps1 or use its forecast schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D {
    param([Parameter(Mandatory = $true)][string]$Value)
    return [decimal]::Parse($Value, [System.Globalization.CultureInfo]::InvariantCulture)
}

function DA {
    param([Parameter(Mandatory = $true)][string[]]$Values)
    $answer = [decimal[]]::new($Values.Count)
    for ($i = 0; $i -lt $Values.Count; $i++) { $answer[$i] = D $Values[$i] }
    return $answer
}

function F {
    param([decimal]$Value, [int]$Places = 2)
    return [decimal]::Round($Value, $Places).ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture)
}

# -------------------- Sourced and stated inputs --------------------
$treasury = D '0.0485'
$erp = D '0.0441'
$r = $treasury + $erp
$shares = D '270.6'
$excessAssets = D '3333'
$openingIndustrialDebt = D '9316'
$openingEquityIncludingNci = D '28255'
$openingInvestedCapital = $openingEquityIncludingNci - $excessAssets + $openingIndustrialDebt
$L = $openingIndustrialDebt / $openingInvestedCapital
$taxRate = D '0.24'
$industrialInterestRate = D '0.0425'
$otherPretaxRatio = D '0.0109'
$openingFsEquity = D '7077'

$opening = @{ PPA = D '15682'; SAT = D '11739'; CF = D '13871'; FS = D '5502'; Other = D '910' }

# Independent trailing baseline checks from the FY2026 release.
$baselineRevenue = $opening.PPA + $opening.SAT + $opening.CF + $opening.FS + $opening.Other
$baselineSegmentOp = (D '1778') + (D '1771') + (D '1473') + (D '1129')
$baselineNetIncome = $baselineSegmentOp + (D '293') - (D '1584')
$baselineIndustrialNetBorrowing = (D '63') + (D '529') - (D '341')
$baselineOwnerCashFlow = $baselineNetIncome + (D '1365') - (D '1141') - (D '382') - (D '455') - ((D '7077')-(D '7069')) + $baselineIndustrialNetBorrowing

$outcomes = @(
    @{
        ID='O1'; Probability=D '0.25'; G=D '0.030'; R=D '0.140'; PreFade=5
        PpaG=DA @('0.12','0.08','0.06','0.05','0.05','0.045','0.040','0.038','0.035','0.032')
        SatG=DA @('0.02','0.04','0.045','0.045','0.040','0.038','0.035','0.033','0.031','0.030')
        CfG=DA @('0.07','0.06','0.055','0.050','0.045','0.040','0.038','0.035','0.032','0.030')
        FsG=DA @('0.03','0.05','0.045','0.040','0.040','0.035','0.033','0.032','0.031','0.030')
        OtherG=DA @('0.03','0.04','0.04','0.035','0.035','0.033','0.032','0.031','0.030','0.030')
        PpaM=DA @('0.138','0.150','0.160','0.168','0.173','0.177','0.180','0.182','0.183','0.185')
        SatM=DA @('0.133','0.140','0.145','0.150','0.153','0.155','0.157','0.158','0.159','0.160')
        CfM=DA @('0.108','0.115','0.120','0.125','0.128','0.130','0.132','0.133','0.134','0.135')
        FsM=DA @('0.208','0.210','0.212','0.215','0.217','0.220','0.222','0.223','0.224','0.225')
        Capex=DA @('0.035','0.038','0.040','0.040','0.038','0.036','0.035','0.034','0.033','0.032')
        DA=DA @('0.032','0.0315','0.031','0.031','0.031','0.031','0.031','0.0305','0.030','0.030')
        WC=DA @('0.010','0.008','0.007','0.006','0.005','0.005','0.0045','0.004','0.004','0.004')
        Acquisition=DA @('350','300','250','200','200','150','150','150','150','150')
        FsEq=DA @('1.27','1.25','1.23','1.21','1.20','1.19','1.18','1.17','1.16','1.15')
        Borrow=DA @('1','1','1','1','1','1','1','1','1','1')
    },
    @{
        ID='O2'; Probability=D '0.50'; G=D '0.025'; R=D '0.120'; PreFade=5
        PpaG=DA @('0.10','0.08','0.05','0.03','0.025','0.025','0.025','0.025','0.025','0.025')
        SatG=DA @('0.00','0.02','0.03','0.03','0.028','0.027','0.026','0.025','0.025','0.025')
        CfG=DA @('0.05','0.04','0.035','0.03','0.028','0.027','0.026','0.025','0.025','0.025')
        FsG=DA @('0.02','0.03','0.03','0.028','0.027','0.026','0.025','0.025','0.025','0.025')
        OtherG=DA @('0.02','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025')
        PpaM=DA @('0.135','0.145','0.152','0.155','0.155','0.155','0.155','0.155','0.155','0.155')
        SatM=DA @('0.130','0.135','0.140','0.142','0.142','0.142','0.142','0.142','0.142','0.142')
        CfM=DA @('0.105','0.110','0.115','0.117','0.117','0.117','0.117','0.117','0.117','0.117')
        FsM=DA @('0.205','0.207','0.210','0.210','0.210','0.210','0.210','0.210','0.210','0.210')
        Capex=DA @('0.032','0.034','0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030')
        DA=DA @('0.0325','0.032','0.0315','0.031','0.0305','0.030','0.030','0.030','0.030','0.030')
        WC=DA @('0.009','0.007','0.006','0.005','0.004','0.004','0.0035','0.003','0.003','0.003')
        Acquisition=DA @('150','125','100','100','100','100','100','100','100','100')
        FsEq=DA @('1.286','1.286','1.286','1.286','1.286','1.286','1.286','1.286','1.286','1.286')
        Borrow=DA @('1','1','1','1','1','1','1','1','1','1')
    },
    @{
        ID='O3'; Probability=D '0.15'; G=D '0.015'; R=D '0.105'; PreFade=5
        PpaG=DA @('0.06','0.03','0.01','0.00','-0.01','0.00','0.01','0.015','0.015','0.015')
        SatG=DA @('-0.01','0.00','0.01','0.01','0.01','0.012','0.013','0.014','0.015','0.015')
        CfG=DA @('0.04','0.03','0.02','0.02','0.018','0.017','0.016','0.015','0.015','0.015')
        FsG=DA @('0.00','0.01','0.01','0.01','0.01','0.01','0.012','0.013','0.015','0.015')
        OtherG=DA @('0.00','0.01','0.01','0.01','0.01','0.012','0.013','0.014','0.015','0.015')
        PpaM=DA @('0.126','0.125','0.120','0.115','0.110','0.108','0.107','0.106','0.105','0.105')
        SatM=DA @('0.125','0.123','0.120','0.118','0.115','0.115','0.115','0.115','0.115','0.115')
        CfM=DA @('0.100','0.098','0.095','0.092','0.090','0.090','0.090','0.090','0.090','0.090')
        FsM=DA @('0.195','0.190','0.185','0.180','0.180','0.180','0.180','0.180','0.180','0.180')
        Capex=DA @('0.034','0.035','0.035','0.034','0.033','0.032','0.030','0.029','0.028','0.028')
        DA=DA @('0.0325','0.032','0.0315','0.031','0.0305','0.030','0.030','0.0295','0.029','0.028')
        WC=DA @('0.012','0.010','0.008','0.008','0.007','0.007','0.006','0.005','0.005','0.005')
        Acquisition=DA @('250','200','150','100','100','100','100','100','100','100')
        FsEq=DA @('1.30','1.31','1.32','1.33','1.34','1.35','1.35','1.35','1.35','1.35')
        Borrow=DA @('1','1','1','1','1','1','1','1','1','1')
    },
    @{
        ID='O4'; Probability=D '0.08'; G=D '0.020'; R=D '0.100'; PreFade=6
        PpaG=DA @('-0.05','-0.12','-0.05','0.05','0.08','0.06','0.04','0.03','0.025','0.020')
        SatG=DA @('-0.08','-0.10','-0.03','0.04','0.06','0.05','0.035','0.028','0.023','0.020')
        CfG=DA @('-0.10','-0.12','-0.04','0.05','0.07','0.05','0.035','0.028','0.023','0.020')
        FsG=DA @('-0.08','-0.15','-0.08','0.02','0.05','0.04','0.03','0.025','0.020','0.020')
        OtherG=DA @('-0.08','-0.10','-0.05','0.02','0.04','0.03','0.025','0.020','0.020','0.020')
        PpaM=DA @('0.080','0.050','0.060','0.080','0.100','0.110','0.115','0.120','0.122','0.125')
        SatM=DA @('0.090','0.060','0.070','0.090','0.110','0.120','0.125','0.128','0.130','0.130')
        CfM=DA @('0.070','0.040','0.050','0.070','0.090','0.100','0.105','0.108','0.110','0.110')
        FsM=DA @('0.120','0.050','0.080','0.120','0.150','0.170','0.180','0.185','0.190','0.190')
        Capex=DA @('0.022','0.018','0.017','0.020','0.025','0.028','0.028','0.028','0.028','0.028')
        DA=DA @('0.033','0.034','0.033','0.031','0.029','0.028','0.028','0.028','0.028','0.028')
        WC=DA @('-0.010','-0.015','-0.008','0.005','0.008','0.007','0.005','0.004','0.003','0.003')
        Acquisition=DA @('0','0','0','50','50','50','75','75','75','75')
        FsEq=DA @('1.50','1.765','1.92','1.80','1.65','1.55','1.50','1.45','1.40','1.35')
        Borrow=DA @('0','0','0','0.5','0.5','1','1','1','1','1')
    }
)

function Recompute-Outcome {
    param([hashtable]$S, [switch]$NoBorrowing, [switch]$HoldRatios)

    $ppa=$opening.PPA; $sat=$opening.SAT; $cf=$opening.CF; $fs=$opening.FS; $other=$opening.Other
    $debt=$openingIndustrialDebt; $fsEquity=$openingFsEquity
    $operatingCash=D '2000'; $nwc=D '-3790'; $netPpe=D '8130'; $otherNetOperatingAssets=D '20821'; $investedCapital=$openingInvestedCapital
    $ownerCashFlows=@(); $rows=@(); $maxBalanceError=D '0'

    for($i=0; $i -lt 10; $i++) {
        $ppa=$ppa*((D '1')+$S.PpaG[$i]); $sat=$sat*((D '1')+$S.SatG[$i]); $cf=$cf*((D '1')+$S.CfG[$i])
        $fs=$fs*((D '1')+$S.FsG[$i]); $other=$other*((D '1')+$S.OtherG[$i])
        $j=$i
        if($HoldRatios -and $i -ge $S.PreFade) { $j=$S.PreFade-1 }
        $equipmentRevenue=$ppa+$sat+$cf; $totalRevenue=$equipmentRevenue+$fs+$other
        $segmentOp=($ppa*$S.PpaM[$j])+($sat*$S.SatM[$j])+($cf*$S.CfM[$j])+($fs*$S.FsM[$j])
        $interest=$debt*$industrialInterestRate
        $pretax=$segmentOp+($totalRevenue*$otherPretaxRatio)-$interest
        if($pretax -gt (D '0')) { $tax=$pretax*$taxRate } else { $tax=D '0' }
        $netIncome=$pretax-$tax
        $da=$equipmentRevenue*$S.DA[$j]; $capex=$equipmentRevenue*$S.Capex[$j]; $wc=$equipmentRevenue*$S.WC[$j]
        $requiredFsEquity=$fs*$S.FsEq[$i]
        $otherReinvestment=$S.Acquisition[$i]+$requiredFsEquity-$fsEquity
        $netInvestment=$capex-$da+$wc+$otherReinvestment
        if($NoBorrowing) { $borrowing=D '0' } else { $borrowing=$S.Borrow[$i]*$L*$netInvestment }
        $ocf=$netIncome-$netInvestment+$borrowing

        $nwc+=$wc; $netPpe+=$capex-$da; $otherNetOperatingAssets+=$S.Acquisition[$i]; $fsEquity=$requiredFsEquity
        $endingInvestedCapital=$operatingCash+$nwc+$netPpe+$otherNetOperatingAssets+$fsEquity
        $balanceError=$endingInvestedCapital-($investedCapital+$netInvestment)
        if($balanceError -lt (D '0')) { $absoluteBalanceError=-$balanceError } else { $absoluteBalanceError=$balanceError }
        if($absoluteBalanceError -gt $maxBalanceError) { $maxBalanceError=$absoluteBalanceError }
        $debt=$debt+$borrowing; $operatingEquity=$endingInvestedCapital-$debt
        $balanceIdentity=$endingInvestedCapital-$debt-$operatingEquity
        if($balanceIdentity -ne (D '0')) { throw "Balance identity failed for $($S.ID), period $($i+1)." }
        $investedCapital=$endingInvestedCapital
        $ownerCashFlows += $ocf
        $rows += [pscustomobject]@{PPA=$ppa;SAT=$sat;CF=$cf;FS=$fs;Other=$other;PpaM=$S.PpaM[$j];SatM=$S.SatM[$j];CfM=$S.CfM[$j];FsM=$S.FsM[$j];Debt=$debt;OCF=$ocf;NI=$netIncome;NetInvestment=$netInvestment}
    }

    $last=$rows[-1]
    $p11Ppa=$last.PPA*((D '1')+$S.G); $p11Sat=$last.SAT*((D '1')+$S.G); $p11Cf=$last.CF*((D '1')+$S.G)
    $p11Fs=$last.FS*((D '1')+$S.G); $p11Other=$last.Other*((D '1')+$S.G)
    $p11Total=$p11Ppa+$p11Sat+$p11Cf+$p11Fs+$p11Other
    $p11SegmentOp=($p11Ppa*$last.PpaM)+($p11Sat*$last.SatM)+($p11Cf*$last.CfM)+($p11Fs*$last.FsM)
    $p11OperatingPretax=$p11SegmentOp+($p11Total*$otherPretaxRatio)
    $p11Nopat=$p11OperatingPretax*((D '1')-$taxRate)
    $p11Pretax=$p11OperatingPretax-($last.Debt*$industrialInterestRate)
    if($p11Pretax -gt (D '0')) { $p11Tax=$p11Pretax*$taxRate } else { $p11Tax=D '0' }
    $p11Ni=$p11Pretax-$p11Tax
    $p11NetInvestment=($S.G/$S.R)*$p11Nopat
    if($NoBorrowing) { $p11Borrowing=D '0' } else { $p11Borrowing=$L*$p11NetInvestment }
    $p11Ocf=$p11Ni-$p11NetInvestment+$p11Borrowing

    return [pscustomobject]@{Rows=$rows;CashFlows=$ownerCashFlows;P11Nopat=$p11Nopat;P11NetInvestment=$p11NetInvestment;P11Ocf=$p11Ocf;MaxBalanceError=$maxBalanceError}
}

function Value-Outcome {
    param($Model,[decimal]$Rate,[decimal]$G)
    $acc=D '1'; $pv=D '0'
    foreach($cf in $Model.CashFlows) { $acc=$acc*((D '1')+$Rate); $pv=$pv+($cf/$acc) }
    $tv=$Model.P11Ocf/($Rate-$G); $pvTv=$tv/$acc
    $perShare=($pv+$pvTv+$excessAssets)/$shares
    if($perShare -lt (D '0')) { $perShare=D '0' }
    return [pscustomobject]@{PerShare=$perShare;PV=$pv;TV=$tv;PVTV=$pvTv}
}

# Correct O5 waterfall: consolidated columns, not divisional columns before eliminations.
$o5Assets=@{
    Cash=D '8535'; Receivables=D '59317'; Leases=D '7517'; Inventory=D '7566'; PPE=D '8162';
    GoodwillIntangibles=D '5282'; Retirement=D '3438'; DeferredTax=D '2441'; Other=D '3310'
}
$o5Rates=@{Cash=D '1';Receivables=D '0.70';Leases=D '0.50';Inventory=D '0.40';PPE=D '0.35';GoodwillIntangibles=D '0';Retirement=D '0';DeferredTax=D '0';Other=D '0.10'}
$o5BookAssets=D '0'; $o5Recovered=D '0'
foreach($name in $o5Assets.Keys) { $o5BookAssets+=$o5Assets[$name]; $o5Recovered+=$o5Assets[$name]*$o5Rates[$name] }
$o5Liabilities=D '77313'; $o5Unfloored=$o5Recovered-$o5Liabilities; $o5PerShare=$o5Unfloored/$shares
if($o5PerShare -lt (D '0')) { $o5Floored=D '0' } else { $o5Floored=$o5PerShare }

$modelStageValues=@{O1=D '368.12';O2=D '291.58';O3=D '190.93';O4=D '177.38';O5=D '0'}
$probabilityTotal=D '0'; $weighted=D '0'; $results=@()
foreach($s in $outcomes) {
    $probabilityTotal+=$s.Probability
    $base=Recompute-Outcome $s; $value=Value-Outcome $base $r $s.G
    $minus=Value-Outcome $base ($r-(D '0.01')) $s.G; $plus=Value-Outcome $base ($r+(D '0.01')) $s.G
    $noBorrow=Recompute-Outcome $s -NoBorrowing; $noBorrowValue=Value-Outcome $noBorrow $r $s.G
    $held=Recompute-Outcome $s -HoldRatios; $heldValue=Value-Outcome $held $r $s.G
    $terminalCheck=$base.P11NetInvestment-(($s.G/$s.R)*$base.P11Nopat)
    $results += [pscustomobject]@{ID=$s.ID;Probability=$s.Probability;Base=$value;Minus=$minus;Plus=$plus;NoBorrow=$noBorrowValue;Held=$heldValue;TerminalCheck=$terminalCheck;BalanceCheck=$base.MaxBalanceError;Period1NI=$base.Rows[0].NI;Period10NetInvestment=$base.Rows[-1].NetInvestment;Period11NetInvestment=$base.P11NetInvestment}
    $weighted+=$s.Probability*$value.PerShare
}
$probabilityTotal+=(D '0.02'); $weighted+=(D '0.02')*$o5Floored

Write-Output "CHECK|r=$(F ($r*(D '100')) 2)%|probabilities=$(F $probabilityTotal 2)|O5BookAssets=$(F $o5BookAssets 1)|O5Liabilities=$(F $o5Liabilities 1)|O5Recovered=$(F $o5Recovered 1)|O5Unfloored=$(F $o5Unfloored 1)|O5UnflooredPS=$(F $o5PerShare 2)|O5FlooredPS=$(F $o5Floored 2)"
Write-Output "BASELINE|revenue=$(F $baselineRevenue 1)|segmentOP=$(F $baselineSegmentOp 1)|netIncome=$(F $baselineNetIncome 1)|industrialNetBorrowing=$(F $baselineIndustrialNetBorrowing 1)|ownerCashFlow=$(F $baselineOwnerCashFlow 1)"
foreach($result in $results) {
    Write-Output "VALUE|$($result.ID)|modeled=$(F $modelStageValues[$result.ID] 2)|recomputed=$(F $result.Base.PerShare 2)|minus100=$(F $result.Minus.PerShare 2)|plus100=$(F $result.Plus.PerShare 2)|noBorrow=$(F $result.NoBorrow.PerShare 2)|held=$(F $result.Held.PerShare 2)|P1NI=$(F $result.Period1NI 1)|P10NetInv=$(F $result.Period10NetInvestment 1)|P11NetInv=$(F $result.Period11NetInvestment 1)|terminalCheck=$(F $result.TerminalCheck 8)|balanceCheck=$(F $result.BalanceCheck 8)"
}
Write-Output "VALUE|O5|modeled=$(F $modelStageValues.O5 2)|recomputed=$(F $o5Floored 2)"
Write-Output "WEIGHTED|recomputed=$(F $weighted 2)"
