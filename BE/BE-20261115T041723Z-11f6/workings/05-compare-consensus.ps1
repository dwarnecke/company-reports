$ErrorActionPreference = 'Stop'

# Compare-stage consensus rebase and net-income gap decomposition for Bloom Energy.
# USD millions except per-share figures; periods end on November 14.

[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne [decimal]5) { throw 'Decimal control failed.' }

# Run constants and QDD Research consensus inputs retrieved 2026-11-14.
[decimal]$shares = [decimal]311.266689
$fy = @{
    2026 = [pscustomobject]@{Revenue=[decimal]4499; EPS=[decimal]3.26}
    2027 = [pscustomobject]@{Revenue=[decimal]7252; EPS=[decimal]5.39}
    2028 = [pscustomobject]@{Revenue=[decimal]10558; EPS=[decimal]8.60}
}

# Linear calendar-day accrual is only a date-alignment diagnostic. Bloom's
# acceptance-based revenue is lumpy, so the rebase is not a quarterly forecast.
$periods = @(
    [pscustomobject]@{Period='P1'; Parts=@(
        [pscustomobject]@{Year=2026; Numerator=[decimal]47; Denominator=[decimal]365},
        [pscustomobject]@{Year=2027; Numerator=[decimal]318; Denominator=[decimal]365}
    )},
    [pscustomobject]@{Period='P2'; Parts=@(
        [pscustomobject]@{Year=2027; Numerator=[decimal]47; Denominator=[decimal]365},
        [pscustomobject]@{Year=2028; Numerator=[decimal]319; Denominator=[decimal]366}
    )}
)

# Corrected Refute-stage outcome schedules and probabilities.
$model = @{
    O1 = @([pscustomobject]@{Revenue=[decimal]6271.00; NI=[decimal]1050.85},[pscustomobject]@{Revenue=[decimal]7644.68; NI=[decimal]1328.37})
    O2 = @([pscustomobject]@{Revenue=[decimal]5674.00; NI=[decimal]894.03}, [pscustomobject]@{Revenue=[decimal]6565.22; NI=[decimal]1091.74})
    O3 = @([pscustomobject]@{Revenue=[decimal]3638.95; NI=[decimal]224.20}, [pscustomobject]@{Revenue=[decimal]3082.03; NI=[decimal]75.46})
    O4 = @([pscustomobject]@{Revenue=[decimal]2623.40; NI=[decimal]-360.34},[pscustomobject]@{Revenue=[decimal]1864.80; NI=[decimal]-490.25})
    O5 = @([pscustomobject]@{Revenue=[decimal]2207.50; NI=[decimal]-496.42},[pscustomobject]@{Revenue=[decimal]1550.77; NI=[decimal]-589.02})
}
$prob = @{O1=[decimal]0.28;O2=[decimal]0.42;O3=[decimal]0.20;O4=[decimal]0.08;O5=[decimal]0.02}

# Named basis items separating normalized consensus EPS from the model's
# GAAP-like NI. SBC is the model forecast. Interest income is Q3 2026's
# $22.129m annualized; both are reduced by the model's 3% state-tax convention.
$o2SBC = @([decimal]295.0,[decimal]328.3)
[decimal]$annualizedInterestIncome = [decimal]22.129 * [decimal]4
[decimal]$stateAfterTax = [decimal]1 - [decimal]0.03

function R2([decimal]$x) { [math]::Round($x,2) }
function R3([decimal]$x) { [math]::Round($x,3) }

$consensus = @()
foreach ($period in $periods) {
    [decimal]$rev=0; [decimal]$eps=0
    foreach ($part in $period.Parts) {
        [decimal]$weight=$part.Numerator/$part.Denominator
        $rev += $fy[$part.Year].Revenue*$weight
        $eps += $fy[$part.Year].EPS*$weight
    }
    $consensus += [pscustomobject]@{Period=$period.Period;Revenue=$rev;EPS=$eps;NI=$eps*$shares}
}

$comparison=@()
$gaps=@()
for ($i=0;$i -lt 2;$i++) {
    [decimal]$weightedRevenue=0; [decimal]$weightedNI=0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $weightedRevenue += $prob[$id]*$model[$id][$i].Revenue
        $weightedNI += $prob[$id]*$model[$id][$i].NI
    }
    $comparison += [pscustomobject]@{Period="P$($i+1)";Series='Consensus, normalized/rebased';Revenue=$consensus[$i].Revenue;NI=$consensus[$i].NI;EPS=$consensus[$i].NI/$shares}
    $comparison += [pscustomobject]@{Period="P$($i+1)";Series='Probability-weighted model';Revenue=$weightedRevenue;NI=$weightedNI;EPS=$weightedNI/$shares}
    $comparison += [pscustomobject]@{Period="P$($i+1)";Series='O2 AI Bridge';Revenue=$model.O2[$i].Revenue;NI=$model.O2[$i].NI;EPS=$model.O2[$i].NI/$shares}

    [decimal]$gap=$consensus[$i].NI-$model.O2[$i].NI
    [decimal]$basisSBC=$o2SBC[$i]*$stateAfterTax
    [decimal]$basisInterest=$annualizedInterestIncome*$stateAfterTax
    [decimal]$basis=$basisSBC+$basisInterest
    [decimal]$o2NetMargin=$model.O2[$i].NI/$model.O2[$i].Revenue
    [decimal]$scale=($consensus[$i].Revenue-$model.O2[$i].Revenue)*$o2NetMargin
    [decimal]$margin=$gap-$basis-$scale
    if ([math]::Abs([double](($basis+$scale+$margin)-$gap)) -gt 0.000000001) { throw "Gap does not add in P$($i+1)" }
    $gaps += [pscustomobject]@{Period="P$($i+1)";Gap=$gap;BasisSBC=$basisSBC;BasisInterest=$basisInterest;Basis=$basis;Scale=$scale;MarginRemainder=$margin;O2NetMargin=$o2NetMargin}
}

Write-Output "Decimal test: $control"
Write-Output "CONSENSUS REBASE"
@($consensus | ForEach-Object {[pscustomobject]@{Period=$_.Period;Revenue=R2 $_.Revenue;NormalizedNI=R2 $_.NI;EPS=R3 $_.EPS}}) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "COMPARISON"
@($comparison | ForEach-Object {[pscustomobject]@{Period=$_.Period;Series=$_.Series;Revenue=R2 $_.Revenue;NI=R2 $_.NI;EPS=R3 $_.EPS}}) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "O2 NET-INCOME GAP DECOMPOSITION"
@($gaps | ForEach-Object {
    [decimal]$displayGap=R2 $_.Gap; [decimal]$displayBasis=R2 $_.Basis; [decimal]$displayScale=R2 $_.Scale
    [pscustomobject]@{Period=$_.Period;Gap=$displayGap;BasisSBC=R2 $_.BasisSBC;BasisInterest=R2 $_.BasisInterest;BasisTotal=$displayBasis;Scale=$displayScale;MarginRemainder=$displayGap-$displayBasis-$displayScale;O2NetMarginPct=R2 ([decimal]100*$_.O2NetMargin)}
}) | Format-Table -AutoSize | Out-String -Width 200 | Write-Output

# Unapplied customer-consideration diagnostic. Sonde assumes after-tax releases
# of $160m and $121m in P1/P2; primary filings establish only the $306.5m asset,
# not this timing. The model's aggregate operating-capital roll already starts
# with the asset, so adding this schedule could double count its release.
[decimal]$r=[decimal]0.0956
[decimal]$customerPV=[decimal]160/([decimal]1+$r)+[decimal]121/(([decimal]1+$r)*([decimal]1+$r))
[decimal]$customerPerShare=$customerPV/$shares
[decimal]$customerWeighted=$customerPerShare*([decimal]0.28+[decimal]0.42)
Write-Output "UNAPPLIED CUSTOMER-CONSIDERATION SCHEDULE DIAGNOSTIC"
[pscustomobject]@{PV=R2 $customerPV;O1PerShare=R2 $customerPerShare;O2PerShare=R2 $customerPerShare;WeightedO1O2=R2 $customerWeighted} | Format-List | Out-String | Write-Output
