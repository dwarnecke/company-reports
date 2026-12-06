# SAP report-stage presentation calculations
# Inputs: final review rate 9.29%, corrected leverage 20.51638912%,
# corrected operating invested capital EUR 41,674m, 1,157m shares.
# Amounts are EUR millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]1 + [decimal]2 * [decimal]3
if ($known -ne [decimal]7) { throw 'Decimal arithmetic test failed' }

. .\06-review-final.ps1 | Out-Null

function RFmt([decimal]$x,[int]$n=6) { $x.ToString("N$n") }
function RPresentValue([decimal]$cash,[int]$period,[decimal]$rate) {
    [decimal]$factor=1
    1..$period | ForEach-Object { $factor *= ([decimal]1+$rate) }
    return $cash/$factor
}

$rateDown=$rvReviewR-(RVDec '0.01')
$rateUp=$rvReviewR+(RVDec '0.01')
$setDown=@(RVRun $rateDown $rvCorrectL $rvCorrectCapital)
$setUp=@(RVRun $rateUp $rvCorrectL $rvCorrectCapital)
$setZero=@(RVRun $rvReviewR ([decimal]0) $rvCorrectCapital)

Write-Output "KNOWN | $known"
Write-Output ("INPUTS | r={0} | L={1} | capital={2} | shares={3}" -f (RFmt $rvReviewR 4),(RFmt $rvCorrectL 10),$rvCorrectCapital,$rvShares)

foreach($x in $rvFinal){
    Write-Output ("OUTCOME | {0}" -f $x.Id)
    foreach($period in @(1,5,10)){
        $row=$x.Rows[$period-1]
        $pv=RPresentValue ([decimal]$row.OwnerCash) $period $rvReviewR
        Write-Output ("KEY | P{0} | revenue={1} | margin={2} | cash={3} | pv={4}" -f $period,(RFmt $row.Revenue),(RFmt $row.OwnerCashMargin 8),(RFmt $row.OwnerCash),(RFmt $pv))
    }
    if($null -eq $x.Terminal){
        Write-Output "KEY | terminal | revenue=0 | margin=0 | cash=0 | pv=0"
    } else {
        $terminalMargin=[decimal]$x.Terminal.OwnerCash/[decimal]$x.Terminal.Revenue
        Write-Output ("KEY | terminal | revenue={0} | margin={1} | cash={2} | pv={3}" -f (RFmt $x.Terminal.Revenue),(RFmt $terminalMargin 8),(RFmt $x.Terminal.OwnerCash),(RFmt $x.PV.PvTerminal))
    }
    $equity=if($x.Id -eq 'O5'){$x.PV.Total}else{$x.PV.Total+$rvExcessAssets}
    $down=@($setDown|Where-Object Id -eq $x.Id)[0]
    $up=@($setUp|Where-Object Id -eq $x.Id)[0]
    $zero=@($setZero|Where-Object Id -eq $x.Id)[0]
    $excessText=if($x.Id -eq 'O5'){'0'}else{RFmt $rvExcessAssets}
    Write-Output ("BRIDGE | explicit={0} | terminal={1} | excess={2} | equity={3} | share={4}" -f (RFmt $x.PV.Explicit),(RFmt $x.PV.PvTerminal),$excessText,(RFmt $equity),(RFmt $x.PerShare))
    Write-Output ("SENSITIVITY | down={0} | up={1} | zero={2}" -f (RFmt $down.PerShare),(RFmt $up.PerShare),(RFmt $zero.PerShare))
}

Write-Output ("WEIGHTED | {0}" -f (RFmt $rvFinalWeighted 9))
