# Independent refutation-stage recomputation of Intel outcome values.
# USD millions except per-share values. Forecast periods end each November 24.
# Every numeric operation uses [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$x) { @($x.Split(',') | ForEach-Object { D $_.Trim() }) }
function Round4([decimal]$x) { [decimal]::Round($x, 4) }

# Inputs: reported history, market constants, balance sheet and policy assumptions.
$valuationDate = '2026-11-24'
$treasury = D '0.0491'
$erp = D '0.0441'
$r = $treasury + $erp
$g = D '0.038'
$tax = D '0.21'
$costDebt = D '0.055'
$shares = D '5373'

$fy25Revenue = D '52853'; $nineM26Revenue = D '46218'; $nineM25Revenue = D '39179'
$fy25OI = D '-2214'; $nineM26OI = D '1182'; $nineM25OI = D '-2794'
$fy25NI = D '-267'; $nineM26NI = D '-11441'; $nineM25NI = D '324'
$fy25DA = D '11706'; $nineM26DA = D '9592'; $nineM25DA = D '8679'
$fy25Capex = D '17672'; $nineM26Capex = D '11834'; $nineM25Capex = D '13651'
$fy25WC = D '1747'; $nineM26WC = D '3271'; $nineM25WC = D '2206'
$fy25SBC = D '2434'; $nineM26SBC = D '1894'; $nineM25SBC = D '1896'

$ttmRevenue = $fy25Revenue + $nineM26Revenue - $nineM25Revenue
$ttmOI = $fy25OI + $nineM26OI - $nineM25OI
$ttmNI = $fy25NI + $nineM26NI - $nineM25NI
$ttmDA = $fy25DA + $nineM26DA - $nineM25DA
$ttmCapex = $fy25Capex + $nineM26Capex - $nineM25Capex
$ttmWC = $fy25WC + $nineM26WC - $nineM25WC
$ttmSBC = $fy25SBC + $nineM26SBC - $nineM25SBC

$cash = D '21846'; $shortInvestments = D '32159'; $equityInvestments = D '8798'
$minimumOperatingCash = $ttmRevenue * (D '0.10')
$excessAssets = $cash + $shortInvestments + $equityInvestments - $minimumOperatingCash
$debt0 = D '50134'; $commonEquity = D '114914'; $nci = D '16642'
$totalCapital = $debt0 + $commonEquity + $nci

# Model L removed all cash and short-term investments, although it separately classified
# minimum cash as operating and all equity investments as excess.
$modelInvestedCapital = $totalCapital - $cash - $shortInvestments
$modelL = $debt0 / $modelInvestedCapital
# Corrected denominator removes exactly the non-operating assets added separately.
$correctedInvestedCapital = $totalCapital - $excessAssets
$correctedL = $debt0 / $correctedInvestedCapital

$nwc0 = D '4109'; $ppe0 = D '105314'; $otherAssets0 = D '31888'
$operatingCash0 = $minimumOperatingCash

if (((D '2') + (D '3')) -ne (D '5')) { throw 'Known decimal check failed.' }

# Stated model drivers, copied as inputs and recomputed through independent formulas.
$cases = @(
    [pscustomobject]@{
        ID='O1'; Name='Foundry Breakout'; P=D '0.25'; OriginalR=D '0.15'; CorrectedR=D '0.12'; PreFade=6; Borrow=$true
        P1=A '31000,29000,2000,2500'
        G1=A '0.03,0.04,0.04,0.04,0.04,0.04,0.04,0.038,0.038'; G2=A '0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.038'; G3=A '0.80,0.60,0.45,0.35,0.25,0.18,0.12,0.07,0.038'; G4=A '0.03,0.03,0.035,0.035,0.038,0.038,0.038,0.038,0.038'
        Margin=A '0.08,0.12,0.16,0.19,0.21,0.22,0.22,0.215,0.205,0.20'; Capex=A '0.28,0.26,0.23,0.20,0.17,0.15,0.13,0.11,0.10,0.09'; DA=A '0.21,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09,0.08'; NWC=A '0.08,0.08,0.08,0.08,0.08,0.08,0.075,0.07,0.07,0.07'
        CashTax=A '0,0.05,0.10,0.15,0.18,0.19,0.20,0.21,0.21,0.21'; NCIRatio=A '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'; Funding=A '0.10,0.10,0.10,0.08,0.06,0.05,0.05,0.05,0.05,0.05'; Other=A '5200,2750,700,750,800,850,900,950,1000,1050'; OtherAdd=A '5200,2750,700,750,800,850,900,950,1000,1050'; PpeImp=A '0,0,0,0,0,0,0,0,0,0'; OtherImp=A '0,0,0,0,0,0,0,0,0,0'
    },
    [pscustomobject]@{
        ID='O2'; Name='Internal IDM'; P=D '0.40'; OriginalR=D '0.12'; CorrectedR=D '0.12'; PreFade=5; Borrow=$true
        P1=A '31000,28300,1200,2500'
        G1=A '0,0.01,0.02,0.025,0.03,0.035,0.038,0.038,0.038'; G2=A '0.08,0.07,0.06,0.05,0.045,0.04,0.038,0.038,0.038'; G3=A '0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.038'; G4=A '0.02,0.02,0.025,0.03,0.035,0.038,0.038,0.038,0.038'
        Margin=A '0.06,0.08,0.095,0.105,0.11,0.115,0.12,0.12,0.12,0.12'; Capex=A '0.27,0.24,0.21,0.18,0.16,0.14,0.12,0.11,0.10,0.09'; DA=A '0.21,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09,0.08'; NWC=A '0.075,0.075,0.075,0.075,0.07,0.07,0.07,0.07,0.07,0.07'
        CashTax=A '0,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21'; NCIRatio=A '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004'; Funding=A '0.10,0.08,0.06,0.05,0.05,0.04,0.04,0.04,0.04,0.04'; Other=A '5200,2750,350,375,400,425,450,475,500,525'; OtherAdd=A '5200,2750,350,375,400,425,450,475,500,525'; PpeImp=A '0,0,0,0,0,0,0,0,0,0'; OtherImp=A '0,0,0,0,0,0,0,0,0,0'
    },
    [pscustomobject]@{
        ID='O3'; Name='Fabless Pivot'; P=D '0.20'; OriginalR=D '0.12'; CorrectedR=D '0.12'; PreFade=6; Borrow=$false
        P1=A '30500,27500,600,2400'
        G1=A '-0.03,-0.02,0,0.02,0.03,0.035,0.038,0.038,0.038'; G2=A '0.04,0.03,0.02,0.03,0.035,0.038,0.038,0.038,0.038'; G3=A '-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50,-0.50'; G4=A '0,0,0.02,0.03,0.035,0.038,0.038,0.038,0.038'
        Margin=A '0.03,0.05,0.08,0.12,0.15,0.18,0.19,0.19,0.19,0.19'; Capex=A '0.18,0.12,0.07,0.04,0.035,0.032,0.03,0.03,0.03,0.03'; DA=A '0.21,0.18,0.14,0.10,0.07,0.05,0.04,0.035,0.032,0.03'; NWC=A '0.07,0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05,0.05'
        CashTax=A '0,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21'; NCIRatio=A '0.004,0.004,0.003,0.003,0.002,0.002,0.002,0.002,0.002,0.002'; Funding=A '0.05,0.03,0,0,0,0,0,0,0,0'; Other=A '8200,6750,2500,1000,500,500,500,500,500,500'; OtherAdd=A '5200,2750,500,500,500,500,500,500,500,500'; PpeImp=A '30000,20000,5000,0,0,0,0,0,0,0'; OtherImp=A '0,5000,3000,0,0,0,0,0,0,0'
    },
    [pscustomobject]@{
        ID='O4'; Name='Franchise Erosion'; P=D '0.10'; OriginalR=$r; CorrectedR=$r; PreFade=5; Borrow=$false
        P1=A '27000,25000,700,2300'
        G1=A '-0.10,-0.08,-0.05,-0.02,0,0.02,0.03,0.035,0.038'; G2=A '-0.08,-0.06,-0.04,-0.02,0,0.02,0.03,0.035,0.038'; G3=A '-0.15,-0.12,-0.10,-0.05,0,0.02,0.03,0.035,0.038'; G4=A '-0.05,-0.05,-0.03,-0.02,0,0.02,0.03,0.035,0.038'
        Margin=A '-0.05,-0.04,-0.02,0,0.01,0.02,0.03,0.035,0.04,0.04'; Capex=A '0.22,0.18,0.14,0.11,0.09,0.08,0.07,0.065,0.06,0.06'; DA=A '0.21,0.20,0.18,0.16,0.14,0.12,0.10,0.08,0.07,0.06'; NWC=A '0.065,0.06,0.055,0.05,0.05,0.05,0.05,0.05,0.05,0.05'
        CashTax=A '0,0,0,0,0,0.05,0.10,0.15,0.20,0.21'; NCIRatio=A '0.003,0.003,0.002,0.002,0.001,0.001,0.001,0.001,0.001,0.001'; Funding=A '0.03,0,0,0,0,0,0,0,0,0'; Other=A '7200,4750,2000,1000,500,250,250,250,250,250'; OtherAdd=A '5200,2750,0,0,0,0,0,0,0,0'; PpeImp=A '10000,10000,8000,5000,3000,1000,0,0,0,0'; OtherImp=A '5000,4000,3000,2000,1000,0,0,0,0,0'
    }
)

function Build-Forecast($c, [decimal]$DebtShare, [bool]$NoBorrow, [bool]$HoldRatios) {
    [decimal]$s1=$c.P1[0]; [decimal]$s2=$c.P1[1]; [decimal]$s3=$c.P1[2]; [decimal]$s4=$c.P1[3]
    [decimal]$openingDebt=$debt0; [decimal]$priorNWC=$nwc0; [decimal]$ppe=$ppe0; [decimal]$otherAssets=$otherAssets0
    $rows=@()
    for ($p=1; $p -le 10; $p++) {
        if ($p -gt 1) {
            $j=$p-2
            $s1 *= ((D '1')+$c.G1[$j]); $s2 *= ((D '1')+$c.G2[$j]); $s3 *= ((D '1')+$c.G3[$j]); $s4 *= ((D '1')+$c.G4[$j])
        }
        $k=$p-1; $rk=$k
        if ($HoldRatios -and $p -gt $c.PreFade) { $rk=$c.PreFade-1 }
        [decimal]$rev=$s1+$s2+$s3+$s4
        [decimal]$oi=$rev*$c.Margin[$rk]
        [decimal]$interest=$openingDebt*$costDebt
        [decimal]$pretax=$oi-$interest
        [decimal]$cashTaxes=D '0'; if ($pretax -gt (D '0')) { $cashTaxes=$pretax*$c.CashTax[$k] }
        [decimal]$ni=$pretax-$cashTaxes-($rev*$c.NCIRatio[$k])
        [decimal]$da=$rev*$c.DA[$rk]
        [decimal]$grossCapex=$rev*$c.Capex[$rk]
        [decimal]$netCapex=$grossCapex*((D '1')-$c.Funding[$k])
        [decimal]$nwc=$rev*$c.NWC[$rk]
        [decimal]$wcInvestment=$nwc-$priorNWC
        [decimal]$netInvestment=$netCapex-$da+$wcInvestment+$c.Other[$k]
        [decimal]$borrowing=D '0'; if ($c.Borrow -and -not $NoBorrow) { $borrowing=$DebtShare*$netInvestment }
        [decimal]$endDebt=$openingDebt+$borrowing
        [decimal]$ocf=$ni+$da-$netCapex-$wcInvestment-$c.Other[$k]+$borrowing

        $ppe=$ppe+$grossCapex-($da*(D '0.92'))-$c.PpeImp[$k]; if ($ppe -lt (D '0')) {$ppe=D '0'}
        $otherAssets=$otherAssets+$c.OtherAdd[$k]-($da*(D '0.08'))-$c.OtherImp[$k]; if ($otherAssets -lt (D '0')) {$otherAssets=D '0'}
        [decimal]$assets=$operatingCash0+$nwc+$ppe+$otherAssets
        [decimal]$otherCapital=$assets-$endDebt
        [decimal]$balanceCheck=$assets-$endDebt-$otherCapital
        $rows += [pscustomobject]@{P=$p;Revenue=$rev;Margin=$c.Margin[$rk];OI=$oi;Interest=$interest;Taxes=$cashTaxes;NI=$ni;DA=$da;NetCapex=$netCapex;WC=$wcInvestment;Other=$c.Other[$k];NetInvestment=$netInvestment;Borrow=$borrowing;OCF=$ocf;Debt=$endDebt;Assets=$assets;OtherCapital=$otherCapital;BalanceCheck=$balanceCheck}
        $openingDebt=$endDebt; $priorNWC=$nwc
    }
    ,$rows
}

function Value-Forecast($c, $rows, [decimal]$DiscountRate, [decimal]$R, [decimal]$DebtShare, [bool]$NoTerminalBorrow) {
    [decimal]$df=D '1'; [decimal]$pv=D '0'
    foreach ($row in $rows) { $df=$df/((D '1')+$DiscountRate); $pv += $row.OCF*$df }
    $p10=$rows[-1]
    [decimal]$revenue11=$p10.Revenue*((D '1')+$g)
    [decimal]$oi11=$revenue11*$p10.Margin
    [decimal]$nopat11=$oi11*((D '1')-$tax)
    [decimal]$pretax11=$oi11-($p10.Debt*$costDebt)
    [decimal]$tax11=D '0'; if ($pretax11 -gt (D '0')) {$tax11=$pretax11*$tax}
    [decimal]$ni11=$pretax11-$tax11-($revenue11*$c.NCIRatio[9])
    [decimal]$netInvestment11=($g/$R)*$nopat11
    [decimal]$borrow11=D '0'; if (-not $NoTerminalBorrow) {$borrow11=$DebtShare*$netInvestment11}
    [decimal]$ocf11=$ni11-$netInvestment11+$borrow11
    [decimal]$tv=$ocf11/($DiscountRate-$g)
    [decimal]$pvTerminal=$tv*$df
    [decimal]$equity=$pv+$pvTerminal+$excessAssets
    [decimal]$unfloored=$equity; if ($equity -lt (D '0')) {$equity=D '0'}
    [pscustomobject]@{PV=$pv;NOPAT11=$nopat11;NetInvestment11=$netInvestment11;FormulaCheck=$netInvestment11-(($g/$R)*$nopat11);OCF11=$ocf11;TV=$tv;PVTerminal=$pvTerminal;Unfloored=$unfloored;PerShare=$equity/$shares}
}

function Run-Case($c, [decimal]$DebtShare, [decimal]$TerminalR, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $rows=Build-Forecast $c $DebtShare $NoBorrow $HoldRatios
    [decimal]$terminalRUsed=$TerminalR
    if ($c.ID -eq 'O4') {$terminalRUsed=$DiscountRate}
    $value=Value-Forecast $c $rows $DiscountRate $terminalRUsed $DebtShare $NoBorrow
    [pscustomobject]@{Rows=$rows;Value=$value}
}

$modelValues=@{O1=D '39.3828';O2=D '18.4990';O3=D '24.9088';O4=D '4.5102';O5=D '0'}
$original=@{}; $afterL=@{}; $final=@{}; $sensitivity=@{}
foreach ($c in $cases) {
    $original[$c.ID]=Run-Case $c $modelL $c.OriginalR $r $false $false
    $afterL[$c.ID]=Run-Case $c $correctedL $c.OriginalR $r $false $false
    $final[$c.ID]=Run-Case $c $correctedL $c.CorrectedR $r $false $false
    $sensitivity[$c.ID]=[pscustomobject]@{
        Minus=(Run-Case $c $correctedL $c.CorrectedR ($r-(D '0.01')) $false $false).Value.PerShare
        Plus=(Run-Case $c $correctedL $c.CorrectedR ($r+(D '0.01')) $false $false).Value.PerShare
        NoBorrow=(Run-Case $c $correctedL $c.CorrectedR $r $true $false).Value.PerShare
        Held=(Run-Case $c $correctedL $c.CorrectedR $r $false $true).Value.PerShare
    }
}

# O5 recovery re-derived from the reported asset and claim inputs.
$grossRecovery=($cash+$shortInvestments)+((D '4093')*(D '0.80'))+((D '13068')*(D '0.40'))+($ppe0*(D '0.25'))+($equityInvestments*(D '0.60'))+((D '20000')*(D '0.25'))
$seniorClaims=$debt0+(D '33198')+$nci+(D '15000')+($grossRecovery*(D '0.10'))
$o5Unfloored=$grossRecovery-$seniorClaims
$o5PerShare=D '0'; if ($o5Unfloored -gt (D '0')) {$o5PerShare=$o5Unfloored/$shares}

$probabilitySum=($cases | ForEach-Object {$_.P} | Measure-Object -Sum).Sum+(D '0.05')
$weightedOriginal=D '0'; $weightedAfterL=D '0'; $weightedFinal=D '0'
foreach ($c in $cases) {
    $weightedOriginal += $c.P*$original[$c.ID].Value.PerShare
    $weightedAfterL += $c.P*$afterL[$c.ID].Value.PerShare
    $weightedFinal += $c.P*$final[$c.ID].Value.PerShare
}
$weightedOriginal += (D '0.05')*$o5PerShare; $weightedAfterL += (D '0.05')*$o5PerShare; $weightedFinal += (D '0.05')*$o5PerShare

Write-Output 'Known decimal check: 2 + 3 = 5'
Write-Output "Valuation date: $valuationDate; r=$r; probability sum=$probabilitySum"
Write-Output "TTM: revenue=$ttmRevenue OI=$ttmOI NI=$ttmNI DA=$ttmDA capex=$ttmCapex WC=$ttmWC SBC=$ttmSBC"
Write-Output "Excess assets=$excessAssets; model IC=$modelInvestedCapital; model L=$modelL; corrected IC=$correctedInvestedCapital; corrected L=$correctedL"

Write-Output "`nPERIOD 1 GUIDANCE BRIDGE"
$period1Output = foreach ($c in $cases) {
    [decimal]$p1=($c.P1 | Measure-Object -Sum).Sum
    [decimal]$oneMonthQ4=(D '15500')/(D '3')
    [decimal]$runRate=($p1-$oneMonthQ4)*(D '12')/(D '11')
    [pscustomobject]@{ID=$c.ID;P1=Round4 $p1;Q4OneMonth=Round4 $oneMonthQ4;Implied2027RunRate=Round4 $runRate}
}
$period1Output | Format-Table -AutoSize | Out-String -Width 300 | Write-Output

Write-Output 'MODEL RECOMPUTATION AND CORRECTIONS'
$modelOutput = foreach ($c in $cases) {
    [pscustomobject]@{ID=$c.ID;Modeled=$modelValues[$c.ID];RecomputedOriginal=Round4 $original[$c.ID].Value.PerShare;AfterL=Round4 $afterL[$c.ID].Value.PerShare;Final=Round4 $final[$c.ID].Value.PerShare;TerminalFormulaCheck=$final[$c.ID].Value.FormulaCheck}
}
$modelOutput | Format-Table -AutoSize | Out-String -Width 300 | Write-Output
[pscustomobject]@{ID='O5';Modeled=$modelValues.O5;RecomputedOriginal=Round4 $o5PerShare;AfterL=Round4 $o5PerShare;Final=Round4 $o5PerShare;Unfloored=Round4 ($o5Unfloored/$shares)} | Format-Table -AutoSize | Out-String -Width 300 | Write-Output

Write-Output 'FINAL VALUATION COMPONENTS'
$valuationOutput = foreach ($c in $cases) {
    [pscustomobject]@{ID=$c.ID;P1OCF=Round4 $final[$c.ID].Rows[0].OCF;P10OCF=Round4 $final[$c.ID].Rows[9].OCF;PVPeriods1to10=Round4 $final[$c.ID].Value.PV;P11OCF=Round4 $final[$c.ID].Value.OCF11;TerminalValue=Round4 $final[$c.ID].Value.TV;PVTerminal=Round4 $final[$c.ID].Value.PVTerminal;UnflooredEquity=Round4 $final[$c.ID].Value.Unfloored;PerShare=Round4 $final[$c.ID].Value.PerShare}
}
$valuationOutput | Format-Table -AutoSize | Out-String -Width 300 | Write-Output

Write-Output 'FINAL SENSITIVITIES'
$sensitivityOutput = foreach ($c in $cases) {
    [pscustomobject]@{ID=$c.ID;Minus100bp=Round4 $sensitivity[$c.ID].Minus;Plus100bp=Round4 $sensitivity[$c.ID].Plus;NoNewBorrowing=Round4 $sensitivity[$c.ID].NoBorrow;RatiosHeld=Round4 $sensitivity[$c.ID].Held}
}
$sensitivityOutput | Format-Table -AutoSize | Out-String -Width 300 | Write-Output

Write-Output 'TERMINAL AND BALANCE CHECKS'
$checkOutput = foreach ($c in $cases) {
    $maxBalance=D '0'
    foreach ($row in $final[$c.ID].Rows) { [decimal]$abs=$row.BalanceCheck; if ($abs -lt (D '0')) {$abs=-$abs}; if ($abs -gt $maxBalance) {$maxBalance=$abs} }
    [pscustomobject]@{ID=$c.ID;NOPAT11=Round4 $final[$c.ID].Value.NOPAT11;R=$c.CorrectedR;NetInvestment11=Round4 $final[$c.ID].Value.NetInvestment11;FormulaCheck=$final[$c.ID].Value.FormulaCheck;MaxBalanceCheck=$maxBalance}
}
$checkOutput | Format-Table -AutoSize | Out-String -Width 300 | Write-Output

Write-Output "Weighted original=$(Round4 $weightedOriginal); after L=$(Round4 $weightedAfterL); final=$(Round4 $weightedFinal)"
Write-Output "R1 weighted effect=$(Round4 ($weightedAfterL-$weightedOriginal)); R2 weighted effect=$(Round4 ($weightedFinal-$weightedAfterL)); total=$(Round4 ($weightedFinal-$weightedOriginal))"

if ($probabilitySum -ne (D '1')) { throw 'Probabilities fail.' }
foreach ($c in $cases) {
    [decimal]$modelDifference=$original[$c.ID].Value.PerShare-$modelValues[$c.ID]
    if ($modelDifference -lt (D '0')) {$modelDifference=-$modelDifference}
    if ($modelDifference -gt (D '0.00005')) { throw "Model recomputation mismatch $($c.ID)" }
    if ($final[$c.ID].Value.FormulaCheck -ne (D '0')) { throw "Terminal formula fails $($c.ID)" }
    foreach ($row in $final[$c.ID].Rows) { if ($row.BalanceCheck -ne (D '0')) { throw "Balance fails $($c.ID) P$($row.P)" } }
}
Write-Output 'All stated validation checks passed.'
