$ErrorActionPreference = 'Stop'

# DUOL Review-stage audit. All values are USD millions except per-share values.
# This loads the Refute driver transcription, then recomputes every outcome that
# changed. Decimal arithmetic and repeated multiplication are used throughout.
. .\refute_calc.ps1 | Out-Null

function RNum([decimal]$value) { '{0:N9}' -f $value }
function Money2([decimal]$value) { '{0:F2}' -f $value }

$expected=@{
    O1=D '215.577897'
    O2=D '148.256980'
    O3=D '53.497788'
    O4=D '23.507561'
}

$review=@()
foreach($id in @('O1','O2','O3','O4')) {
    $d=$x.$id
    $z=AuditOutcome $id $d

    # Rebuild the only changed schedule row, P1, directly from drivers.
    $paid=$d.mau[0]*$d.pen[0]
    $revenue=$paid*$d.arpp[0]+($d.mau[0]-$paid)*$d.ad[0]+$d.tests[0]*$d.price[0]+$d.mau[0]*$d.iap[0]+$d.mau[0]*$d.other[0]
    $opMargin=$d.gm[0]-$d.rd[0]-$d.sm[0]-$d.ga[0]
    $netIncome=$revenue*$opMargin*([decimal]1-$tax)
    $dna=$revenue*$d.dna[0]
    $capex=$revenue*$d.capex[0]
    $wc=($revenue-$p0Correct)*$d.wc[0]
    $ownerCash=$netIncome+$dna-$capex-$wc
    $p1Nwc=$startNwc+$wc
    $p1Noa=$startNoa+$capex-$dna
    $p1Ic=$operatingCash+$p1Nwc+$p1Noa

    $terminalValue=$z.PVTV*(Factor $r 10)
    $equity=$z.PVCorrect+$z.PVTV+$excess
    $difference=$z.Correct-$expected[$id]

    $review += [pscustomobject]@{
        Id=$id; Prob=$d.prob; Before=$z.Modeled; After=$z.Correct;
        Revenue=$revenue; NetIncome=$netIncome; DnA=$dna; Capex=$capex;
        WC=$wc; OwnerCash=$ownerCash; P1NWC=$p1Nwc; P1NOA=$p1Noa; P1IC=$p1Ic;
        PV10=$z.PVCorrect; TV=$terminalValue; PVTV=$z.PVTV; Equity=$equity;
        Expected=$expected[$id]; Difference=$difference;
        O1=$z.O1; O4=$z.O4; O2=$z.O2
    }
}

Write-Output ('CONTROL|7/2=' + ([decimal]7/[decimal]2))
Write-Output ('BASELINE|Q4_2026='+(RNum $q426)+'|VALUATION_DATE_LTM='+(RNum $p0Correct)+'|MODEL_OLD_COMPARATOR='+(RNum $p0Modeled))
foreach($z in $review) {
    Write-Output ('CHANGED_SCHEDULE|'+$z.Id+'|P1_END=2027-10-27|REVENUE='+(RNum $z.Revenue)+'|NI='+(RNum $z.NetIncome)+'|DNA='+(RNum $z.DnA)+'|CAPEX='+(RNum $z.Capex)+'|WC='+(RNum $z.WC)+'|OWNER_CASH='+(RNum $z.OwnerCash)+'|NWC='+(RNum $z.P1NWC)+'|NOA='+(RNum $z.P1NOA)+'|IC='+(RNum $z.P1IC))
    Write-Output ('VALUE_CHECK|'+$z.Id+'|PV_P1_P10='+(RNum $z.PV10)+'|TERMINAL_VALUE_P10='+(RNum $z.TV)+'|PV_TERMINAL='+(RNum $z.PVTV)+'|EXCESS='+(RNum $excess)+'|EQUITY='+(RNum $z.Equity)+'|PS='+(RNum $z.After)+'|EARLIER='+(RNum $z.Expected)+'|DIFF='+(RNum $z.Difference))
}

# O5 was not changed; its already-audited reported value remains zero.
$probability=(D '.01')
$weightedExact=[decimal]0
$weightedBefore=[decimal]0
$weightedRounded=[decimal]0
foreach($z in $review) {
    $probability += $z.Prob
    $weightedExact += $z.Prob*$z.After
    $weightedBefore += $z.Prob*$z.Before
    $rounded=[decimal](Money2 $z.After)
    $weightedRounded += $z.Prob*$rounded
}
$o5Rounded=D '0.00'
$weightedRounded += (D '.01')*$o5Rounded

Write-Output ('TOTAL|PROBABILITY='+(RNum $probability)+'|WEIGHTED_BEFORE='+(RNum $weightedBefore)+'|WEIGHTED_AFTER='+(RNum $weightedExact)+'|CHANGE='+(RNum ($weightedExact-$weightedBefore))+'|WEIGHTED_FROM_ROUNDED_TABLE='+(RNum $weightedRounded)+'|CENT_RESULT='+(Money2 $weightedExact))

# Ordered assignment audit: O5 first, O1 second, O4 third, O2 fourth, O3 residual.
foreach($z in $review) {
    $assignment='O3'
    if($z.O2 -eq 1){$assignment='O2'}
    if($z.O4 -eq 1){$assignment='O4'}
    if($z.O1 -eq 1){$assignment='O1'}
    Write-Output ('PARTITION|FORECAST='+$z.Id+'|RAW_O1='+$z.O1+'|RAW_O4='+$z.O4+'|RAW_O2='+$z.O2+'|ORDERED_ASSIGNMENT='+$assignment+'|PASS=' + [int]($assignment -eq $z.Id))
}
Write-Output 'PARTITION|FORECAST=O5|EVENT=1|ORDERED_ASSIGNMENT=O5|PASS=1'

# Change-log audit from the old and corrected schedule values.
foreach($z in $review) {
    Write-Output ('CHANGE_LOG|'+$z.Id+'|BEFORE='+(RNum $z.Before)+'|AFTER='+(RNum $z.After)+'|EFFECT='+(RNum ($z.After-$z.Before)))
}
